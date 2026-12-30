/-
vir: content/lessons/MAT-SS-4/mesane-maturitetne-naloge.md
sha256: 6711fd514a929ef5d42018aa4504ecc614df0902e614f9d17738dbf78205e40c
Model: čas, višina, hitrost in pot so realna števila (enote so izpuščene). Rojstni dnevi n ljudi so preslikava `Fin n → Fin 365`, vseh 365ⁿ
je enako verjetnih; `vsajDva n` je delež tistih, pri katerih imata vsaj dva isti dan. Zaporedje n neodvisnih poskusov (meti, žarnice) je
zaporedje `Fin n → Bool` (`true` = dogodek z verjetnostjo p), `verj p A` je vsota produktov verjetnosti posameznih izidov po vseh
zaporedjih iz A; neodvisnost je torej del modela (množenje verjetnosti). Pri kroglicah so enako verjetne vse dvojice od 8 kroglic, tekme
v ligi so urejeni pari različnih ekip. Ploščina lika je ploščinska mera množice točk v ravnini. »≈« je dokazan kot
|vrednost − približek| ≤ pol enote zadnjega mesta, zapis »0,664832…« pa kot spodnja in zgornja meja na zapisano število decimalk.
Ni v Leanu: besedila nalog, vprašanja in navodila »Izračunajte …« (dane funkcije in podatki); štirje splošni koraki, analogija s trenerjem
in postopki (napotki za reševanje); iz seznama »ključna beseda → orodje« vrstice brez obrazca z relacijo (integral, kombinatorika, statistika,
vektorja, razdalja, kosinusni izrek); simulacija; trditvi »vsak par je nova priložnost« in »ljudje štejemo osebe, verjetnost pa šteje pare«;
pogosta napaka o integralu negativne hitrosti (ni konkretne funkcije); točkovanje; ponujeni odgovori v »Preveri se«; preglednica simbolov.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_4.MesaneMaturitetneNaloge

open Set Finset MeasureTheory ProbabilityTheory intervalIntegral

/-! ## Pomožne trditve -/

/-- Pomožna trditev: približek »≈ v« dokažemo z mejama `v − e ≤ x ≤ v + e`.
pomozno -/
theorem blizu {x v e : ℝ} (h1 : v - e ≤ x) (h2 : x ≤ v + e) : |x - v| ≤ e :=
  abs_le.mpr ⟨by linarith, by linarith⟩

/-- Pomožna trditev (Newton-Leibnizova formula): če je `F' = f` povsod in je `f` zvezna, je
`∫ₐᵇ f = F(b) − F(a)`.
pomozno -/
theorem newton_leibniz (F f : ℝ → ℝ) (a b : ℝ) (hF : ∀ x, HasDerivAt F (f x) x) (hf : Continuous f) :
    ∫ x in a..b, f x = F b - F a :=
  integral_eq_sub_of_hasDerivAt (fun x _ => hF x) (hf.intervalIntegrable a b)

/-- Pomožna trditev: meje za `ln(1 − x)` iz vrste `−(x + x²/2 + … + xⁿ/n)` z oceno ostanka
`|x|ⁿ⁺¹/(1 − |x|)`.
pomozno -/
theorem log_meje (x : ℝ) (n : ℕ) (hx : |x| < 1) (lo hi : ℝ)
    (h1 : lo ≤ -(∑ i ∈ range n, x ^ (i + 1) / (i + 1)) - |x| ^ (n + 1) / (1 - |x|))
    (h2 : -(∑ i ∈ range n, x ^ (i + 1) / (i + 1)) + |x| ^ (n + 1) / (1 - |x|) ≤ hi) :
    lo ≤ Real.log (1 - x) ∧ Real.log (1 - x) ≤ hi := by
  have := Real.abs_log_sub_add_sum_range_le hx n
  rw [abs_le] at this
  constructor <;> linarith [this.1, this.2]

/-- Predpostavke trditve `blizu` se dajo izpolniti. -/
example : (1:ℝ) - 0.5 ≤ 1 ∧ (1:ℝ) ≤ 1 + 0.5 := by norm_num

/-- Predpostavke trditve `newton_leibniz` se dajo izpolniti (`F(x) = x`, `f = 1`). -/
example : (∀ x : ℝ, HasDerivAt (fun x : ℝ => x) 1 x) ∧ Continuous (fun _ : ℝ => (1:ℝ)) :=
  ⟨fun x => hasDerivAt_id' x, continuous_const⟩

/-- Predpostavke trditve `log_meje` se dajo izpolniti (`x = 0`, `n = 1`, `lo = hi = 0`). -/
example : |(0:ℝ)| < 1 ∧
    (0:ℝ) ≤ -(∑ i ∈ Finset.range 1, (0:ℝ) ^ (i + 1) / (i + 1)) - |(0:ℝ)| ^ (1 + 1) / (1 - |(0:ℝ)|) ∧
    -(∑ i ∈ Finset.range 1, (0:ℝ) ^ (i + 1) / (i + 1)) + |(0:ℝ)| ^ (1 + 1) / (1 - |(0:ℝ)|) ≤ 0 := by
  norm_num

/-! ## Razlaga: paradoks rojstnih dni -/

/-- Verjetnost, da ima `n` ljudi različne rojstne dneve: `365/365 · 364/365 · … · (365 − n + 1)/365`. -/
noncomputable def razlicni (n : ℕ) : ℝ := ∏ i ∈ range n, ((365:ℝ) - i) / 365

/-- Verjetnost, da imata med n ljudmi vsaj dva isti rojstni dan: delež preslikav ljudi v 365 dni, ki niso injektivne. -/
noncomputable def vsajDva (n : ℕ) : ℝ := (Fintype.card {d : Fin n → Fin 365 // ¬ Function.Injective d} : ℝ) / 365 ^ n

open Classical in
/-- Verjetnost dogodka A v n neodvisnih poskusih, v katerih se opazovani izid (`true`) vsakič zgodi z verjetnostjo p. -/
noncomputable def verj (p : ℝ) {n : ℕ} (A : Set (Fin n → Bool)) : ℝ :=
  ∑ ω ∈ Finset.univ.filter (· ∈ A), ∏ i, (if ω i then p else 1 - p)

/-- Dogodek, določen z dovoljenimi izidi posameznih poskusov: verjetnost je produkt verjetnosti po poskusih.
pomozno -/
theorem verj_produkt (p : ℝ) {n : ℕ} (S : Fin n → Finset Bool) :
    verj p {ω | ∀ i, ω i ∈ S i} = ∏ i, ∑ b ∈ S i, (if b then p else 1 - p) := by
  classical
  rw [Finset.prod_univ_sum, verj]
  refine Finset.sum_congr ?_ fun _ _ => rfl
  ext ω; simp

/-- Verjetnost nasprotnega dogodka v n neodvisnih poskusih.
pomozno -/
theorem verj_nasprotni (p : ℝ) {n : ℕ} (A : Set (Fin n → Bool)) : verj p A = 1 - verj p Aᶜ := by
  classical
  have h1 : verj p (Set.univ : Set (Fin n → Bool)) = 1 := by
    have := verj_produkt p (fun _ : Fin n => (Finset.univ : Finset Bool))
    simpa using this
  have h2 := Finset.sum_filter_add_sum_filter_not (Finset.univ : Finset (Fin n → Bool)) (· ∈ A)
    (fun ω => ∏ i, (if ω i then p else 1 - p))
  have h3 : verj p Aᶜ = ∑ ω ∈ Finset.univ.filter (fun ω => ¬ ω ∈ A), ∏ i, (if ω i then p else 1 - p) :=
    Finset.sum_congr (by ext; simp) fun _ _ => rfl
  have h4 : verj p A = ∑ ω ∈ Finset.univ.filter (· ∈ A), ∏ i, (if ω i then p else 1 - p) :=
    Finset.sum_congr (by ext; simp) fun _ _ => rfl
  have h5 : verj p (Set.univ : Set (Fin n → Bool)) = ∑ ω : Fin n → Bool, ∏ i, (if ω i then p else 1 - p) :=
    Finset.sum_congr (by ext; simp) fun _ _ => rfl
  linarith

/-- Verjetnost, da se izid zgodi v vseh n poskusih, je pⁿ; da se ne zgodi v nobenem, (1 − p)ⁿ; da se vsaj enkrat, 1 − (1 − p)ⁿ.
pomozno -/
theorem verj_vsi (p : ℝ) (n : ℕ) : verj p {ω : Fin n → Bool | ∀ i, ω i = true} = p ^ n ∧
    verj p {ω : Fin n → Bool | ∀ i, ω i = false} = (1 - p) ^ n ∧
    verj p {ω : Fin n → Bool | ∃ i, ω i = true} = 1 - (1 - p) ^ n := by
  have h1 := verj_produkt p (fun _ : Fin n => {true})
  have h2 := verj_produkt p (fun _ : Fin n => {false})
  simp only [Finset.mem_singleton, Finset.sum_singleton, Finset.prod_const, Finset.card_univ, Fintype.card_fin, ite_true,
    Bool.false_eq_true, ite_false] at h1 h2
  refine ⟨h1, h2, ?_⟩
  rw [verj_nasprotni, ← h2]
  congr 2; ext ω; simp

/-- Razlaga, korak 3 in »Bolj natančno«: produkt ulomkov je isti račun kot `Vₙᵏ/nᵏ`
(`∏ (n − i)/n = Vₙᵏ / nᵏ` za `k ≤ n`).
trditev: MAT-SS-4/mesane-maturitetne-naloge#produkt-variacije
besedilo: »Produkt ulomkov je isti račun kot $\frac{V_{365}^{23}}{365^{23}}$, le po delih.« -/
theorem produkt_variacije (n k : ℕ) (hn : n ≠ 0) (hk : k ≤ n) :
    ∏ i ∈ range k, ((n:ℝ) - i) / n = (n.descFactorial k : ℝ) / (n:ℝ) ^ k := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [prod_range_succ, ih (by omega), Nat.descFactorial_succ, Nat.cast_mul,
      Nat.cast_sub (by omega), pow_succ]
    have : (n:ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hn
    field_simp

/-- Predpostavke trditve `produkt_variacije` se dajo izpolniti (`n = 365`, `k = 23`). -/
example : (365:ℕ) ≠ 0 ∧ 23 ≤ 365 := by norm_num

/-- Predpostavke trditve `produkt_variacije` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (365:ℕ) ≠ 0 ∧ 23 ≤ 365 := by norm_num
  produkt_variacije (hn := w.1) (hk := w.2)

/-- Ponovitev: `Vₙᵏ = n!/(n − k)!` za `k ≤ n`.
trditev: MAT-SS-4/mesane-maturitetne-naloge#variacije
besedilo: »$V_n^k = \frac{n!}{(n-k)!}$« -/
theorem variacije (n k : ℕ) (hk : k ≤ n) : n.descFactorial k = n.factorial / (n - k).factorial :=
  Nat.descFactorial_eq_div hk

/-- Predpostavka trditve `variacije` se da izpolniti. -/
example : 2 ≤ 10 := by norm_num

/-- Predpostavke trditve `variacije` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : 2 ≤ 10 := by norm_num
  variacije (hk := w)

/-- Drugače, bolj natančno: med 365ⁿ enako verjetnimi razporedi rojstnih dni je takih, v katerih imajo vsi različne dneve (Ā), natanko
V₃₆₅ⁿ, zato je P(Ā) = V₃₆₅ⁿ/365ⁿ; verjetnost, da imata vsaj dva isti dan, je 1 − P(Ā).
trditev: MAT-SS-4/mesane-maturitetne-naloge#dnevi-variacije
besedilo: »$$P(\overline{A}) = \frac{V_{365}^{n}}{365^{n}}$$« -/
theorem dnevi_variacije (n : ℕ) :
    Fintype.card (Fin n → Fin 365) = 365 ^ n ∧
    (Fintype.card {d : Fin n → Fin 365 // Function.Injective d} : ℝ) / 365 ^ n = (Nat.descFactorial 365 n : ℝ) / 365 ^ n ∧
    vsajDva n = 1 - (Nat.descFactorial 365 n : ℝ) / 365 ^ n := by
  have h1 : Fintype.card {d : Fin n → Fin 365 // Function.Injective d} = Nat.descFactorial 365 n := by
    rw [Fintype.card_congr (Equiv.subtypeInjectiveEquivEmbedding _ _), Fintype.card_embedding_eq, Fintype.card_fin,
      Fintype.card_fin]
  have h2 : Fintype.card (Fin n → Fin 365) = 365 ^ n := by simp
  refine ⟨h2, by rw [h1], ?_⟩
  have h3 := Fintype.card_subtype_compl (fun d : Fin n → Fin 365 => Function.Injective d)
  have h4 : Nat.descFactorial 365 n ≤ 365 ^ n := Nat.descFactorial_le_pow 365 n
  rw [h1, h2] at h3
  have h5 : ((365 : ℝ) ^ n) ≠ 0 := by positivity
  rw [vsajDva, h3, Nat.cast_sub h4, Nat.cast_pow, Nat.cast_ofNat]
  field_simp

/-- Verjetnost skupnega rojstnega dne iz produkta ulomkov (n ≤ 365).
pomozno -/
theorem vsajDva_razlicni (n : ℕ) (hn : n ≤ 365) : vsajDva n = 1 - razlicni n := by
  have := produkt_variacije 365 n (by norm_num) hn
  rw [(dnevi_variacije n).2.2, razlicni]; push_cast at this; rw [this]

/-- Razlaga: produkt `23` ulomkov je približno `0,493`, zato je `P(vsaj dva isti dan) ≈ 1 − 0,493 = 0,507`;
parov je `C(23, 2) = 253`.
trditev: MAT-SS-4/mesane-maturitetne-naloge#rojstni-dnevi
besedilo: »Produkt vseh $23$ ulomkov je približno $0{,}493$. Torej je $$P(\text{vsaj dva isti dan}) \approx 1 - 0{,}493 = 0{,}507$$« -/
theorem rojstni_dnevi :
    |razlicni 23 - 0.493| ≤ 0.0005 ∧ (1:ℝ) - 0.493 = 0.507 ∧ |1 - razlicni 23 - 0.507| ≤ 0.0005 ∧
      Nat.choose 23 2 = 253 := by
  have e : razlicni 23 = ∏ i ∈ range 23, ((365:ℝ) - i) / 365 := rfl
  simp only [prod_range_succ, prod_range_zero] at e
  norm_num at e
  refine ⟨blizu (by rw [e]; norm_num) (by rw [e]; norm_num), by norm_num,
    blizu (by rw [e]; norm_num) (by rw [e]; norm_num), by decide⟩

/-- Razlaga: verjetnost, da imata med 23 ljudmi vsaj dva isti rojstni dan, je 1 − (produkt 23 ulomkov) ≈ 0,507.
trditev: MAT-SS-4/mesane-maturitetne-naloge#vsaj-dva-23
besedilo: »$$P(\text{vsaj dva isti dan}) \approx 1 - 0{,}493 = 0{,}507$$« -/
theorem vsaj_dva_23 : vsajDva 23 = 1 - razlicni 23 ∧ |razlicni 23 - 0.493| ≤ 0.0005 ∧ (1:ℝ) - 0.493 = 0.507 ∧
    |vsajDva 23 - 0.507| ≤ 0.0005 := by
  obtain ⟨h1, h2, h3, _⟩ := rojstni_dnevi
  have h := vsajDva_razlicni 23 (by norm_num)
  exact ⟨h, h1, h2, by rw [h]; exact h3⟩

/-- Razlaga: parov med 23 ljudmi (dvoelementnih podmnožic) je 253.
trditev: MAT-SS-4/mesane-maturitetne-naloge#pari-23
besedilo: »Parov je $\binom{23}{2} = 253$« -/
theorem pari_23 : ((Finset.univ : Finset (Fin 23)).powersetCard 2).card = Nat.choose 23 2 ∧ Nat.choose 23 2 = 253 := by
  refine ⟨by simp, by decide⟩

/-- Razlaga, premisli: pri `24` ljudeh je verjetnost približno `54 %`; novi človek prinese `23` novih
parov, kar je dobrih `9 %` od `253`.
trditev: MAT-SS-4/mesane-maturitetne-naloge#rojstni-dnevi-24
besedilo: »Poveča se, a za malo (na približno $54\,\%$). Novi človek prinese $23$ novih parov, kar je le dobrih $9\,\%$ več parov kot prej ($253$).« -/
theorem rojstni_dnevi_24 :
    |1 - razlicni 24 - 0.54| ≤ 0.005 ∧ Nat.choose 24 2 = 253 + 23 ∧
      (0.09:ℝ) < 23 / 253 ∧ (23:ℝ) / 253 < 0.1 := by
  have e : razlicni 24 = ∏ i ∈ range 24, ((365:ℝ) - i) / 365 := rfl
  simp only [prod_range_succ, prod_range_zero] at e
  norm_num at e
  exact ⟨blizu (by rw [e]; norm_num) (by rw [e]; norm_num), by decide, by norm_num, by norm_num⟩

/-- Drugače, bolj natančno: preglednica `P(vsaj dva isti dan)` za `n = 10, 30, 50` je `0,117`, `0,706`,
`0,970`; pričakovano število parov z istim dnem pri `23` ljudeh je `253/365 ≈ 0,69`.
trditev: MAT-SS-4/mesane-maturitetne-naloge#rojstni-dnevi-tabela
besedilo: »| $10$ | $0{,}117$ | | $23$ | $0{,}507$ | | $30$ | $0{,}706$ | | $50$ | $0{,}970$ |« -/
theorem rojstni_dnevi_tabela :
    |1 - razlicni 10 - 0.117| ≤ 0.0005 ∧ |1 - razlicni 30 - 0.706| ≤ 0.0005 ∧
      |1 - razlicni 50 - 0.970| ≤ 0.0005 ∧ |(253:ℝ) / 365 - 0.69| ≤ 0.005 := by
  have e1 : razlicni 10 = ∏ i ∈ range 10, ((365:ℝ) - i) / 365 := rfl
  have e2 : razlicni 30 = ∏ i ∈ range 30, ((365:ℝ) - i) / 365 := rfl
  have e3 : razlicni 50 = ∏ i ∈ range 50, ((365:ℝ) - i) / 365 := rfl
  simp only [prod_range_succ, prod_range_zero] at e1 e2 e3
  norm_num at e1 e2 e3
  exact ⟨blizu (by rw [e1]; norm_num) (by rw [e1]; norm_num),
    blizu (by rw [e2]; norm_num) (by rw [e2]; norm_num),
    blizu (by rw [e3]; norm_num) (by rw [e3]; norm_num), blizu (by norm_num) (by norm_num)⟩

/-! ## Razlaga: seznam »ključna beseda → orodje« -/

/-- Seznam: v najvišji ali najnižji točki (lokalnem ekstremu) odvedljive funkcije je odvod 0.
trditev: MAT-SS-4/mesane-maturitetne-naloge#orodje-ekstrem
besedilo: »»največ, najmanj, najvišja točka« → odvod, $f'(x) = 0$« -/
theorem orodje_ekstrem (f : ℝ → ℝ) (x d : ℝ) (hf : HasDerivAt f d x) (hx : IsLocalMax f x ∨ IsLocalMin f x) : d = 0 :=
  hx.elim (fun h => h.hasDerivAt_eq_zero hf) (fun h => h.hasDerivAt_eq_zero hf)

/-- Predpostavke trditve `orodje_ekstrem` se dajo izpolniti: izrek, uporabljen na konkretni funkciji x². -/
example := orodje_ekstrem (fun x => x ^ 2) 0 0 (by simpa using hasDerivAt_pow 2 (0:ℝ))
  (Or.inr (Filter.Eventually.of_forall fun x => by simp; positivity))

/-- Seznam: naklon tangente v x₀ je limita naklonov sekant (f(x) − f(x₀))/(x − x₀) (hitrost spreminjanja), to pa je odvod f'(x₀).
trditev: MAT-SS-4/mesane-maturitetne-naloge#orodje-naklon
besedilo: »»naklon tangente, hitrost spreminjanja« → odvod v točki, $k = f'(x_0)$« -/
theorem orodje_naklon (f : ℝ → ℝ) (x₀ k : ℝ) :
    Filter.Tendsto (fun x => (f x - f x₀) / (x - x₀)) (nhdsWithin x₀ {x₀}ᶜ) (nhds k) ↔
      DifferentiableAt ℝ f x₀ ∧ k = deriv f x₀ := by
  have h : HasDerivAt f k x₀ ↔ Filter.Tendsto (fun x => (f x - f x₀) / (x - x₀)) (nhdsWithin x₀ {x₀}ᶜ) (nhds k) := by
    rw [hasDerivAt_iff_tendsto_slope, show slope f x₀ = fun x => (f x - f x₀) / (x - x₀) from
      funext fun x => slope_def_field f x₀ x]
  rw [← h]
  exact ⟨fun h => ⟨h.differentiableAt, h.deriv.symm⟩, fun h => h.2 ▸ h.1.hasDerivAt⟩

/-- Seznam: če se količina vsako leto poveča za p % (aₙ₊₁ = aₙ + aₙ·p/100, n ≥ 1), je geometrijsko zaporedje aₙ = a₁qⁿ⁻¹ s
q = 1 + p/100.
trditev: MAT-SS-4/mesane-maturitetne-naloge#orodje-rast
besedilo: »»vsako leto za $p\,\%$« → geometrijsko zaporedje, $a_n = a_1 q^{n-1}$« -/
theorem orodje_rast (a : ℕ → ℝ) (p : ℝ) (h : ∀ n, 1 ≤ n → a (n + 1) = a n + a n * p / 100) (n : ℕ) (hn : 1 ≤ n) :
    a n = a 1 * (1 + p / 100) ^ (n - 1) := by
  induction n, hn using Nat.le_induction with
  | base => simp
  | succ n hn ih =>
    obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hn
    rw [h _ hn, ih]; simp only [Nat.add_sub_cancel, pow_succ]; ring

/-- Predpostavke trditve `orodje_rast` se dajo izpolniti: izrek, uporabljen na zaporedju 1000 · 1,05ⁿ⁻¹ (rast 5 %). -/
example := orodje_rast (fun n => 1000 * 1.05 ^ (n - 1)) 5 (fun n hn => by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hn
  simp only [Nat.add_sub_cancel, pow_succ]; ring) 3 (by norm_num)

/-- Seznam: točka (x, y) je na obeh grafih natanko tedaj, ko je f(x) = g(x) in je y ta skupna vrednost.
trditev: MAT-SS-4/mesane-maturitetne-naloge#orodje-presecisce
besedilo: »»kje se grafa sekata« → sistem enačb, $f(x) = g(x)$« -/
theorem orodje_presecisce (f g : ℝ → ℝ) (x y : ℝ) : ((x, y) ∈ {P : ℝ × ℝ | P.2 = f P.1} ∩ {P : ℝ × ℝ | P.2 = g P.1}) ↔
    f x = g x ∧ y = f x := by
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨h1.symm.trans h2, h1⟩
  · rintro ⟨h1, h2⟩; exact ⟨h2, h2.trans h1⟩

/-- Seznam: količina a·qᵗ (a ≠ 0, q > 0, q ≠ 1) se podvoji natanko, ko je qᵗ = 2, torej t = ln 2/ln q, in razpolovi natanko, ko je
qᵗ = 1/2, torej t = ln(1/2)/ln q.
trditev: MAT-SS-4/mesane-maturitetne-naloge#orodje-podvojitev
besedilo: »»podvoji se, razpolovi se« → eksponentna enačba in logaritem, $q^t = 2$ ali $q^t = \frac{1}{2}$« -/
theorem orodje_podvojitev (a q t : ℝ) (ha : a ≠ 0) (hq : 0 < q) (hq1 : q ≠ 1) :
    (a * q ^ t = 2 * a ↔ q ^ t = 2) ∧ (q ^ t = 2 ↔ t = Real.log 2 / Real.log q) ∧
    (a * q ^ t = a / 2 ↔ q ^ t = 1 / 2) ∧ (q ^ t = 1 / 2 ↔ t = Real.log (1 / 2) / Real.log q) := by
  have hl : Real.log q ≠ 0 := Real.log_ne_zero_of_pos_of_ne_one hq hq1
  have h : ∀ y : ℝ, 0 < y → (q ^ t = y ↔ t = Real.log y / Real.log q) := fun y hy => by
    rw [eq_div_iff hl, ← Real.log_rpow hq]
    exact ⟨fun h => by rw [h], fun h => Real.log_injOn_pos (Real.rpow_pos_of_pos hq t) hy h⟩
  refine ⟨?_, h 2 (by norm_num), ?_, h _ (by norm_num)⟩
  · rw [mul_comm 2 a]; exact mul_right_inj' ha
  · rw [show a / 2 = a * (1 / 2) by ring]; exact mul_right_inj' ha

/-- Predpostavke trditve `orodje_podvojitev` se dajo izpolniti: izrek, uporabljen na konkretnih vrednostih. -/
example := orodje_podvojitev 2000 1.05 14 (by norm_num) (by norm_num) (by norm_num)

/-- Seznam: c je ničla polinoma p (p(c) = 0) natanko tedaj, ko se p razcepi na (x − c)·q; ostanek pri deljenju z x − c, ki ga da
Hornerjev algoritem, je p(c).
trditev: MAT-SS-4/mesane-maturitetne-naloge#orodje-nicle
besedilo: »»ničle polinoma« → razcep ali Hornerjev algoritem, $p(x) = 0$« -/
theorem orodje_nicle (p : Polynomial ℝ) (c : ℝ) :
    (p.eval c = 0 ↔ ∃ q, p = (Polynomial.X - Polynomial.C c) * q) ∧
    p %ₘ (Polynomial.X - Polynomial.C c) = Polynomial.C (p.eval c) :=
  ⟨Polynomial.dvd_iff_isRoot.symm, Polynomial.modByMonic_X_sub_C_eq_C_eval p c⟩

/-- Seznam: premica y = kx + n se dotika parabole y = ax² + bx + c (a ≠ 0), to je, v neki skupni točki imata isti naklon, natanko tedaj,
ko ima enačba za presečišča ax² + (b − k)x + (c − n) = 0 diskriminanto D = 0; tedaj je skupna točka ena sama.
trditev: MAT-SS-4/mesane-maturitetne-naloge#orodje-dotik
besedilo: »»se dotika« → diskriminanta, pogoj $D = 0$« -/
theorem orodje_dotik (a b c k n : ℝ) (ha : a ≠ 0) :
    ((∃ x : ℝ, a * x ^ 2 + b * x + c = k * x + n ∧ 2 * a * x + b = k) ↔ (b - k) ^ 2 - 4 * a * (c - n) = 0) ∧
    ((∃! x : ℝ, a * x ^ 2 + b * x + c = k * x + n) ↔ (b - k) ^ 2 - 4 * a * (c - n) = 0) := by
  have h4 : 4 * a ≠ 0 := by simpa using ha
  have e : ∀ x : ℝ, a * x ^ 2 + b * x + c = k * x + n ↔ (2 * a * x + (b - k)) ^ 2 = (b - k) ^ 2 - 4 * a * (c - n) := by
    intro x
    constructor
    · intro h; linear_combination 4 * a * h
    · intro h; apply mul_left_cancel₀ h4; linear_combination h
  have hx : ∀ s : ℝ, 2 * a * ((s - (b - k)) / (2 * a)) + (b - k) = s := by intro s; field_simp; ring
  refine ⟨⟨?_, fun h => ⟨(0 - (b - k)) / (2 * a), ?_, by linarith [hx 0]⟩⟩, ⟨?_, fun h => ⟨(0 - (b - k)) / (2 * a), ?_, ?_⟩⟩⟩
  · rintro ⟨x, h1, h2⟩; rw [← (e x).mp h1, show 2 * a * x + (b - k) = 0 by linarith]; norm_num
  · rw [e, hx, h]; norm_num
  · rintro ⟨x, h1, h2⟩
    have h3 := h2 ((-(2 * a * x + (b - k)) - (b - k)) / (2 * a)) ((e _).mpr (by rw [hx, neg_sq]; exact (e x).mp h1))
    have h5 := hx (-(2 * a * x + (b - k)))
    rw [h3] at h5
    rw [← (e x).mp h1, show 2 * a * x + (b - k) = 0 by linarith]; norm_num
  · simp only; rw [e, hx, h]; norm_num
  · intro y hy
    have h1 := (e y).mp hy
    rw [h] at h1
    have h2 : 2 * a * y + (b - k) = 0 := pow_eq_zero_iff (two_ne_zero) |>.mp h1
    field_simp; linarith

/-- Predpostavke trditve `orodje_dotik` se dajo izpolniti: izrek, uporabljen na konkretnih vrednostih. -/
example := orodje_dotik (-1) 4 0 2 1 (by norm_num)

/-- Razlaga, premisli: hitrost v, ki je v času c največja (v notranjosti intervala, v odvedljiva), ima v'(c) = 0; pot s z s' = v pa je na
[a, b] enaka ∫ v(t) dt, in ta je pri v ≥ 0 ploščina lika pod grafom hitrosti.
trditev: MAT-SS-4/mesane-maturitetne-naloge#premisli-kolesar
besedilo: »Za največjo hitrost odvod $v'(t) = 0$, ker iščemo maksimum funkcije $v$. Za pot integral $\int v(t)\,dt$, ker je pot ploščina pod grafom hitrosti.« -/
theorem premisli_kolesar (v v' s : ℝ → ℝ) (a b c : ℝ) (hab : a ≤ b) (hv : ∀ t, HasDerivAt v (v' t) t)
    (hs : ∀ t, HasDerivAt s (v t) t) (hc : c ∈ Set.Ioo a b) (hmax : IsMaxOn v (Set.Icc a b) c)
    (h0 : ∀ t ∈ Set.Ioc a b, 0 ≤ v t) :
    v' c = 0 ∧ s b - s a = ∫ t in a..b, v t ∧
    (volume (regionBetween (fun _ => 0) v (Set.Ioc a b))).toReal = ∫ t in a..b, v t := by
  have hcv : Continuous v := continuous_iff_continuousAt.mpr fun t => (hv t).continuousAt
  refine ⟨(hmax.isLocalMax (Icc_mem_nhds hc.1 hc.2)).hasDerivAt_eq_zero (hv c), (newton_leibniz s v a b hs hcv).symm, ?_⟩
  rw [Measure.volume_eq_prod, volume_regionBetween_eq_integral (integrableOn_const (by simp))
    (hcv.integrableOn_Ioc) measurableSet_Ioc h0, integral_of_le hab, ENNReal.toReal_ofReal]
  · simp
  · refine setIntegral_nonneg measurableSet_Ioc fun t ht => ?_
    simpa using h0 t ht

/-- Predpostavke trditve `premisli_kolesar` se dajo izpolniti: izrek, uporabljen na hitrosti v(t) = 1 − t² na [−1, 1]. -/
example := premisli_kolesar (fun t => 1 - t ^ 2) (fun t => -(2 * t)) (fun t => t - t ^ 3 / 3) (-1) 1 0 (by norm_num)
  (fun t => ((hasDerivAt_pow 2 t).const_sub 1).congr_deriv (by norm_num))
  (fun t => ((hasDerivAt_id' t).sub ((hasDerivAt_pow 3 t).div_const 3)).congr_deriv (by norm_num))
  ⟨by norm_num, by norm_num⟩ (fun t _ => by simp; positivity) (fun t ht => by nlinarith [ht.1, ht.2])

/-- Drugače, bolj natančno: število parov je `C(n, 2) = n(n − 1)/2`.
trditev: MAT-SS-4/mesane-maturitetne-naloge#pari
besedilo: »Razlog je število parov $\binom{n}{2} = \frac{n(n-1)}{2}$,« -/
theorem pari (n : ℕ) : Nat.choose n 2 = n * (n - 1) / 2 := Nat.choose_two_right n

/-! ## Formule: nasprotni dogodek in neodvisnost -/

/-- Ključna beseda »vsaj« in ponovitev: `P(A) = 1 − P(Ā)` (za merljiv dogodek v verjetnostnem prostoru).
trditev: MAT-SS-4/mesane-maturitetne-naloge#nasprotni-dogodek
besedilo: »»Vsaj« je skoraj vedno znak za nasprotni dogodek: $P(A) = 1 - P(\overline{A})$.« -/
theorem nasprotni_dogodek {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ]
    (A : Set Ω) (hA : MeasurableSet A) : μ A = 1 - μ Aᶜ := by
  rw [prob_compl_eq_one_sub hA, ENNReal.sub_sub_cancel ENNReal.one_ne_top prob_le_one]

/-- Predpostavke trditve `nasprotni_dogodek` se dajo izpolniti (Diracova mera na `Bool`). -/
example : IsProbabilityMeasure (Measure.dirac true : Measure Bool) ∧ MeasurableSet ({true} : Set Bool) :=
  ⟨inferInstance, measurableSet_singleton true⟩

/-- Primer 1, formula in ustno vprašanje 1: neodvisna dogodka imata `P(A·B) = P(A)·P(B)`; enakost je
tudi definicija neodvisnosti.
trditev: MAT-SS-4/mesane-maturitetne-naloge#neodvisna
besedilo: »Za neodvisna dogodka je verjetnost produkta enaka produktu verjetnosti: $P(A \cdot B) = P(A) \cdot P(B)$. To enakost lahko vzamemo tudi za definicijo neodvisnosti.« -/
theorem neodvisna {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ]
    (A B : Set Ω) (hA : MeasurableSet A) (hB : MeasurableSet B) :
    IndepSet A B μ ↔ μ (A ∩ B) = μ A * μ B :=
  indepSet_iff_measure_inter_eq_mul hA hB μ

/-- Predpostavke trditve `neodvisna` se dajo izpolniti. -/
example : IsProbabilityMeasure (Measure.dirac true : Measure Bool) ∧ MeasurableSet (Set.univ : Set Bool) :=
  ⟨inferInstance, MeasurableSet.univ⟩

/-- Predpostavke trditve `neodvisna` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  neodvisna (Measure.dirac true) Set.univ Set.univ MeasurableSet.univ MeasurableSet.univ

/-- Ponovitev: verjetnosti dogodka in nasprotnega dogodka se dopolnjujeta do 1, zato P(A) = 1 − P(Ā) (verjetnost kot realno število).
trditev: MAT-SS-4/mesane-maturitetne-naloge#nasprotni-ponovitev
besedilo: »$P(A) = 1 - P(\overline{A})$« -/
theorem nasprotni_ponovitev {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ]
    (A : Set Ω) (hA : MeasurableSet A) : μ.real A + μ.real Aᶜ = 1 ∧ μ.real A = 1 - μ.real Aᶜ := by
  rw [probReal_compl_eq_one_sub hA]; constructor <;> ring

/-- Predpostavke trditve `nasprotni_ponovitev` se dajo izpolniti: izrek, uporabljen na Diracovi meri. -/
example := nasprotni_ponovitev (Measure.dirac true) {true} (measurableSet_singleton true)

/-- Ustno vprašanje 1: dva neodvisna meta poštenega kovanca (`true` = grb), verjetnost dveh grbov je `1/2 · 1/2 = 1/4`.
trditev: MAT-SS-4/mesane-maturitetne-naloge#kovanec
besedilo: »Primer sta dva meta kovanca: verjetnost, da obakrat pade grb, je $\frac{1}{2} \cdot \frac{1}{2} = \frac{1}{4}$.« -/
theorem kovanec : verj (1 / 2) {ω : Fin 2 → Bool | ∀ i, ω i = true} = 1 / 2 * (1 / 2) ∧ (1:ℝ) / 2 * (1 / 2) = 1 / 4 := by
  rw [(verj_vsi (1 / 2) 2).1]; norm_num

/-! ## Primer 1: trije prosti meti -/

/-- Primer 1, korak 2: trije neodvisni meti z verjetnostjo zadetka 0,8; verjetnost, da so vsi zadetki, je 0,8³ = 0,512.
trditev: MAT-SS-4/mesane-maturitetne-naloge#primer1-zadetki
besedilo: »Meti so neodvisni, zato množimo: $0{,}8 \cdot 0{,}8 \cdot 0{,}8 = 0{,}512$.« -/
theorem primer1_zadetki : verj 0.8 {ω : Fin 3 → Bool | ∀ i, ω i = true} = 0.8 * 0.8 * 0.8 ∧
    (0.8:ℝ) * 0.8 * 0.8 = 0.512 := by
  rw [(verj_vsi 0.8 3).1]; norm_num

/-- Primer 1, koraka 2 in 3: verjetnost, da je v treh metih vsaj en zgrešen, je `1 − 0,8 · 0,8 · 0,8 = 1 − 0,512 = 0,488`.
trditev: MAT-SS-4/mesane-maturitetne-naloge#primer1
besedilo: »$P(\text{vsaj en zgrešen}) = 1 - 0{,}512 = 0{,}488$« -/
theorem primer1 : verj 0.8 {ω : Fin 3 → Bool | ∃ i, ω i = false} = 1 - 0.512 ∧ (0.8:ℝ) * 0.8 * 0.8 = 0.512 ∧
    (1:ℝ) - 0.512 = 0.488 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  rw [verj_nasprotni, show {ω : Fin 3 → Bool | ∃ i, ω i = false}ᶜ = {ω | ∀ i, ω i = true} by ext ω; simp,
    primer1_zadetki.1, primer1_zadetki.2]

/-- Pogoste napake: vsota `0,2 + 0,2 + 0,2 = 0,6` ni `0,488`; pri štirih metih z `0,3` bi vsota dala
`1,2 > 1`.
trditev: MAT-SS-4/mesane-maturitetne-naloge#napaka-vsota
besedilo: »Za »vsaj en zgrešen od treh metov« vsota $0{,}2 + 0{,}2 + 0{,}2$ ni prav, ker dogodki niso nezdružljivi (lahko zgreši dvakrat). Pri štirih metih z verjetnostjo zgrešitve $0{,}3$ bi dobil celo več kot $1$.« -/
theorem napaka_vsota : (0.2:ℝ) + 0.2 + 0.2 = 0.6 ∧ (0.6:ℝ) ≠ 0.488 ∧ 4 * (0.3:ℝ) = 1.2 ∧ (1.2:ℝ) > 1 := by
  norm_num

/-! ## Primer 2: let žoge -/

/-- Višina žoge iz primera 2. -/
noncomputable def h₂ (t : ℝ) : ℝ := -5 * t ^ 2 + 10 * t + 1

/-- Primer 2, korak 1: `h'(t) = −10t + 10`.
trditev: MAT-SS-4/mesane-maturitetne-naloge#primer2-odvod
besedilo: »Odvajamo: $h'(t) = -10t + 10$.« -/
theorem primer2_odvod (t : ℝ) : HasDerivAt h₂ (-10 * t + 10) t := by
  unfold h₂
  exact ((((hasDerivAt_pow 2 t).const_mul (-5)).add ((hasDerivAt_id' t).const_mul 10)).add_const 1)
    |>.congr_deriv (by norm_num; ring)

/-- Primer 2, korak 2: žoga se dviga (h strogo raste) natanko do t = 1, nato pada; h'(t) = −10t + 10 = 0 je natanko pri t = 1.
trditev: MAT-SS-4/mesane-maturitetne-naloge#primer2-cas-vrha
besedilo: »Vrh je tam, kjer se žoga neha dvigovati: $-10t + 10 = 0$, torej $t = 1\,\mathrm{s}$.« -/
theorem primer2_cas_vrha : (∀ t, deriv h₂ t = -10 * t + 10) ∧ (∀ t : ℝ, -10 * t + 10 = 0 ↔ t = 1) ∧
    StrictMonoOn h₂ (Set.Iic 1) ∧ StrictAntiOn h₂ (Set.Ici 1) := by
  refine ⟨fun t => (primer2_odvod t).deriv, fun t => ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩,
    fun x hx y hy hxy => ?_, fun x hx y hy hxy => ?_⟩
  · simp only [Set.mem_Iic] at hx hy; unfold h₂; nlinarith [mul_pos (sub_pos.mpr hxy) (show 0 < 2 - x - y by linarith)]
  · simp only [Set.mem_Ici] at hx hy; unfold h₂; nlinarith [mul_pos (sub_pos.mpr hxy) (show 0 < x + y - 2 by linarith)]

/-- Primer 2, koraka 2 in 3: `−10t + 10 = 0` natanko pri `t = 1`; višina vrha je
`−5·1² + 10·1 + 1 = 6` in je največja (`h(t) ≤ 6` za vsak `t`).
trditev: MAT-SS-4/mesane-maturitetne-naloge#primer2-vrh
besedilo: »Odgovor: žoga je najvišje po $1\,\mathrm{s}$, na višini $6\,\mathrm{m}$« -/
theorem primer2_vrh :
    (∀ t : ℝ, -10 * t + 10 = 0 ↔ t = 1) ∧ h₂ 1 = -5 * 1 ^ 2 + 10 * 1 + 1 ∧
      (-5:ℝ) * 1 ^ 2 + 10 * 1 + 1 = 6 ∧ ∀ t, h₂ t ≤ 6 := by
  refine ⟨fun t => ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, rfl, by norm_num,
    fun t => ?_⟩
  unfold h₂
  nlinarith [sq_nonneg (t - 1)]

/-- Formula iz primera 2 v splošni obliki: za `a ≠ 0` in `D = b² − 4ac ≥ 0` je `ax² + bx + c = 0`
natanko pri `x = (−b ± √D)/(2a)`; pri `D < 0` realne rešitve ni.
trditev: MAT-SS-4/mesane-maturitetne-naloge#kvadratna-formula
besedilo: »rešitev kvadratne enačbe $t = \dfrac{-b \pm \sqrt{b^2 - 4ac}}{2a}$« -/
theorem kvadratna_formula (a b c : ℝ) (ha : a ≠ 0) :
    discrim a b c = b ^ 2 - 4 * a * c ∧
    (0 ≤ b ^ 2 - 4 * a * c → ∀ x : ℝ, a * x ^ 2 + b * x + c = 0 ↔
      x = (-b + Real.sqrt (b ^ 2 - 4 * a * c)) / (2 * a) ∨
        x = (-b - Real.sqrt (b ^ 2 - 4 * a * c)) / (2 * a)) ∧
    (b ^ 2 - 4 * a * c < 0 → ∀ x : ℝ, a * x ^ 2 + b * x + c ≠ 0) := by
  refine ⟨rfl, fun hD x => ?_, fun hD x => ?_⟩
  · have h : discrim a b c = Real.sqrt (b ^ 2 - 4 * a * c) * Real.sqrt (b ^ 2 - 4 * a * c) := by
      rw [Real.mul_self_sqrt hD, discrim]
    rw [← quadratic_eq_zero_iff ha h x, show a * x ^ 2 = a * (x * x) by ring]
  · rw [show a * x ^ 2 = a * (x * x) by ring]
    exact quadratic_ne_zero_of_discrim_ne_sq (fun s hs => by
      rw [discrim] at hs; nlinarith [sq_nonneg s]) x

/-- Predpostavka trditve `kvadratna_formula` se da izpolniti (`a = 5` iz primera 2). -/
example : (5:ℝ) ≠ 0 := by norm_num

/-- Predpostavke trditve `kvadratna_formula` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (5:ℝ) ≠ 0 := by norm_num
  kvadratna_formula (ha := w)

/-- Primer 2, korak 3: višina vrha je h(1) = 6; vstavljanje v h' bi dalo h'(1) = 0, kar ni višina.
trditev: MAT-SS-4/mesane-maturitetne-naloge#primer2-visina
besedilo: »Višino dobimo z vstavljanjem v $h$, ne v $h'$: $-5 \cdot 1^2 + 10 \cdot 1 + 1 = 6$, torej $6\,\mathrm{m}$.« -/
theorem primer2_visina : h₂ 1 = -5 * 1 ^ 2 + 10 * 1 + 1 ∧ (-5:ℝ) * 1 ^ 2 + 10 * 1 + 1 = 6 ∧ deriv h₂ 1 = 0 := by
  refine ⟨rfl, by norm_num, ?_⟩
  rw [(primer2_odvod 1).deriv]; norm_num

/-- Primer 2, korak 4: enačba za padec na tla in enačba, pomnožena z −1, imata iste rešitve.
trditev: MAT-SS-4/mesane-maturitetne-naloge#primer2-enacba
besedilo: »Na tleh je $h(t) = 0$: $-5t^2 + 10t + 1 = 0$, kar pomnožimo z $-1$ v $5t^2 - 10t - 1 = 0$.« -/
theorem primer2_enacba (t : ℝ) : (h₂ t = 0 ↔ -5 * t ^ 2 + 10 * t + 1 = 0) ∧
    -1 * (-5 * t ^ 2 + 10 * t + 1) = 5 * t ^ 2 - 10 * t - 1 ∧
    (-5 * t ^ 2 + 10 * t + 1 = 0 ↔ 5 * t ^ 2 - 10 * t - 1 = 0) := by
  refine ⟨Iff.rfl, by ring, ?_⟩
  constructor <;> intro h <;> linarith

/-- Primer 2, koraki 4 in 5: `−5t² + 10t + 1 = 0` ⇔ `5t² − 10t − 1 = 0` ⇔ `t = (10 ± √120)/10`,
diskriminanta `D = 100 + 20 = 120`.
trditev: MAT-SS-4/mesane-maturitetne-naloge#primer2-tla
besedilo: »Diskriminanta: $D = 100 + 20 = 120$, torej $t = \dfrac{10 \pm \sqrt{120}}{10}$.« -/
theorem primer2_tla (t : ℝ) :
    (h₂ t = 0 ↔ 5 * t ^ 2 - 10 * t - 1 = 0) ∧ ((-10:ℝ) ^ 2 - 4 * 5 * (-1) = 100 + 20) ∧
      (100:ℝ) + 20 = 120 ∧
      (h₂ t = 0 ↔ t = (10 + Real.sqrt 120) / 10 ∨ t = (10 - Real.sqrt 120) / 10) := by
  have hs : Real.sqrt 120 ^ 2 = 120 := Real.sq_sqrt (by norm_num)
  refine ⟨by unfold h₂; constructor <;> intro h <;> linarith, by norm_num, by norm_num, ?_⟩
  have e : h₂ t = -5 * ((t - (10 + Real.sqrt 120) / 10) * (t - (10 - Real.sqrt 120) / 10)) := by
    unfold h₂; nlinarith [hs]
  rw [e]
  constructor
  · intro h
    have : (t - (10 + Real.sqrt 120) / 10) * (t - (10 - Real.sqrt 120) / 10) = 0 := by linarith
    rcases mul_eq_zero.mp this with h1 | h1
    · left; linarith
    · right; linarith
  · rintro (rfl | rfl) <;> ring

/-- Primer 2, koraka 6 in 7: negativna rešitev `(10 − √120)/10 < 0` ni smiselna, pozitivna je
`(10 + √120)/10 ≈ 2,10`, torej na tla pade po približno `2,1 s`.
trditev: MAT-SS-4/mesane-maturitetne-naloge#primer2-cas
besedilo: »Negativna rešitev ni smiselna (čas pred udarcem), ostane $t \approx 2{,}10\,\mathrm{s}$.« -/
theorem primer2_cas :
    (10 - Real.sqrt 120) / 10 < 0 ∧ |(10 + Real.sqrt 120) / 10 - 2.10| ≤ 0.005 ∧
      |(10 + Real.sqrt 120) / 10 - 2.1| ≤ 0.05 := by
  have h1 : (10.95:ℝ) < Real.sqrt 120 := by
    rw [Real.lt_sqrt (by norm_num)]; norm_num
  have h2 : Real.sqrt 120 < 10.96 := by
    rw [Real.sqrt_lt' (by norm_num)]; norm_num
  exact ⟨by linarith, blizu (by linarith) (by linarith), blizu (by linarith) (by linarith)⟩

/-! ## Primer 3: kolesarski šprint -/

/-- Hitrost kolesarja iz primera 3. -/
noncomputable def v₃ (t : ℝ) : ℝ := 3 * t - 0.25 * t ^ 2

/-- Primer 3, korak 1: `v'(t) = 3 − 0,5t`.
trditev: MAT-SS-4/mesane-maturitetne-naloge#primer3-odvod
besedilo: »Prvi člen verige je odvod: $v'(t) = 3 - 0{,}5t$.« -/
theorem primer3_odvod (t : ℝ) : HasDerivAt v₃ (3 - 0.5 * t) t := by
  unfold v₃
  exact (((hasDerivAt_id' t).const_mul 3).sub ((hasDerivAt_pow 2 t).const_mul 0.25)).congr_deriv
    (by norm_num; ring)

/-- Primer 3, koraka 2 in 3: `3 − 0,5t = 0` natanko pri `t = 6`; pred tem je `v' > 0`, po tem `v' < 0`;
`v_max = 3·6 − 0,25·36 = 9` in `v(t) ≤ 9` za vsak `t`.
trditev: MAT-SS-4/mesane-maturitetne-naloge#primer3-maksimum
besedilo: »Odgovor: največja hitrost je $9\,\mathrm{m/s}$ (po $6\,\mathrm{s}$)« -/
theorem primer3_maksimum :
    (∀ t : ℝ, 3 - 0.5 * t = 0 ↔ t = 6) ∧ (∀ t : ℝ, t < 6 → 0 < 3 - 0.5 * t) ∧
      (∀ t : ℝ, 6 < t → 3 - 0.5 * t < 0) ∧ v₃ 6 = 3 * 6 - 0.25 * 36 ∧ (3:ℝ) * 6 - 0.25 * 36 = 9 ∧
      ∀ t, v₃ t ≤ 9 := by
  refine ⟨fun t => ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, fun t h => by linarith,
    fun t h => by linarith, by unfold v₃; norm_num, by norm_num, fun t => ?_⟩
  unfold v₃
  nlinarith [sq_nonneg (t - 6)]

/-- Predpostavke trditve `primer3_maksimum` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := primer3_maksimum.2.1 5 (by norm_num)

/-- Predpostavke trditve `primer3_maksimum` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := primer3_maksimum.2.2.1 7 (by norm_num)

/-- Formula primera 3: čas z v'(t) = 0 je edini, v katerem je hitrost na [0, 12] največja; pot s z s' = v je s(12) − s(0) = ∫₀¹² v(t) dt.
trditev: MAT-SS-4/mesane-maturitetne-naloge#primer3-formula
besedilo: »maksimum: $v'(t) = 0$; pot: $s = \int_{0}^{12} v(t)\,dt$« -/
theorem primer3_formula : (∀ t ∈ Set.Icc (0:ℝ) 12, IsMaxOn v₃ (Set.Icc 0 12) t ↔ deriv v₃ t = 0) ∧
    ∀ s : ℝ → ℝ, (∀ t, HasDerivAt s (v₃ t) t) → s 12 - s 0 = ∫ t in (0:ℝ)..12, v₃ t := by
  refine ⟨fun t ht => ?_, fun s hs => (newton_leibniz s v₃ 0 12 hs (by unfold v₃; fun_prop)).symm⟩
  rw [(primer3_odvod t).deriv]
  constructor
  · intro h
    have h1 : v₃ 6 ≤ v₃ t := h (show (6:ℝ) ∈ Set.Icc 0 12 by constructor <;> norm_num)
    unfold v₃ at h1
    have : (t - 6) ^ 2 ≤ 0 := by nlinarith
    have : t - 6 = 0 := pow_eq_zero_iff (two_ne_zero) |>.mp (le_antisymm this (sq_nonneg _))
    linarith
  · intro h x _
    have : t = 6 := by linarith
    subst this
    show v₃ x ≤ v₃ 6
    unfold v₃; nlinarith [sq_nonneg (x - 6)]

/-- Predpostavke trditve `primer3_formula` se dajo izpolniti: izrek, uporabljen na poti s(t) = 1,5t² − t³/12. -/
example := primer3_formula.2 (fun t => 1.5 * t ^ 2 - t ^ 3 / 12) (fun t =>
  (((hasDerivAt_pow 2 t).const_mul 1.5).sub ((hasDerivAt_pow 3 t).div_const 12)).congr_deriv (by unfold v₃; norm_num; ring))

/-- Predpostavke trditve `primer3_formula` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := primer3_formula.1 6 ⟨by norm_num, by norm_num⟩

/-- Primer 3, korak 2: v'(t) = 0 natanko pri t = 6; pred tem je v' > 0 in hitrost strogo raste, po tem v' < 0 in strogo pada, zato je pri
t = 6 maksimum.
trditev: MAT-SS-4/mesane-maturitetne-naloge#primer3-predznak
besedilo: »$3 - 0{,}5t = 0$ da $t = 6\,\mathrm{s}$. Pred tem je $v' > 0$ (pospešuje), po tem $v' < 0$ (zavira), zato je to maksimum.« -/
theorem primer3_predznak : (∀ t : ℝ, 3 - 0.5 * t = 0 ↔ t = 6) ∧ (∀ t : ℝ, 0 < deriv v₃ t ↔ t < 6) ∧
    (∀ t : ℝ, deriv v₃ t < 0 ↔ 6 < t) ∧ StrictMonoOn v₃ (Set.Iic 6) ∧ StrictAntiOn v₃ (Set.Ici 6) ∧ ∀ t, v₃ t ≤ v₃ 6 := by
  have hd : ∀ t, deriv v₃ t = 3 - 0.5 * t := fun t => (primer3_odvod t).deriv
  refine ⟨primer3_maksimum.1, fun t => ?_, fun t => ?_, fun x hx y hy hxy => ?_, fun x hx y hy hxy => ?_, fun t => ?_⟩
  · rw [hd]; constructor <;> intro h <;> linarith
  · rw [hd]; constructor <;> intro h <;> linarith
  · simp only [Set.mem_Iic] at hx hy; unfold v₃; nlinarith [mul_pos (sub_pos.mpr hxy) (show 0 < 12 - x - y by linarith)]
  · simp only [Set.mem_Ici] at hx hy; unfold v₃; nlinarith [mul_pos (sub_pos.mpr hxy) (show 0 < x + y - 12 by linarith)]
  · unfold v₃; nlinarith [sq_nonneg (t - 6)]

/-- Primer 3, korak 3: največja hitrost je v(6) = 9.
trditev: MAT-SS-4/mesane-maturitetne-naloge#primer3-najvecja
besedilo: »$v_{\max} = 3 \cdot 6 - 0{,}25 \cdot 36 = 9$, torej $9\,\mathrm{m/s}$.« -/
theorem primer3_najvecja : IsGreatest (v₃ '' Set.Icc 0 12) (v₃ 6) ∧ v₃ 6 = 3 * 6 - 0.25 * 36 ∧
    (3:ℝ) * 6 - 0.25 * 36 = 9 := by
  refine ⟨⟨⟨6, ⟨by norm_num, by norm_num⟩, rfl⟩, ?_⟩, by unfold v₃; norm_num, by norm_num⟩
  rintro _ ⟨t, _, rfl⟩; exact primer3_predznak.2.2.2.2.2 t

/-- Primer 3, koraki 4 in 5: primitivna funkcija `1,5t² − t³/12`; pot je
`∫₀¹² v = 1,5·144 − 1728/12 = 216 − 144 = 72`.
trditev: MAT-SS-4/mesane-maturitetne-naloge#primer3-pot
besedilo: »Po Newton-Leibnizovi formuli: $1{,}5 \cdot 144 - \dfrac{1728}{12} = 216 - 144 = 72$, spodnja meja da $0$.« -/
theorem primer3_pot : ∫ t in (0:ℝ)..12, v₃ t = 72 := by
  have hF : ∀ t, HasDerivAt (fun t : ℝ => 1.5 * t ^ 2 - t ^ 3 / 12) (v₃ t) t := by
    intro t
    unfold v₃
    exact (((hasDerivAt_pow 2 t).const_mul 1.5).sub ((hasDerivAt_pow 3 t).div_const 12)).congr_deriv
      (by norm_num; ring)
  have hc : Continuous v₃ := by unfold v₃; fun_prop
  calc ∫ t in (0:ℝ)..12, v₃ t
      = (1.5 * 12 ^ 2 - 12 ^ 3 / 12) - (1.5 * 0 ^ 2 - 0 ^ 3 / 12) := newton_leibniz _ _ 0 12 hF hc
    _ = 1.5 * 144 - 1728 / 12 := by norm_num
    _ = 216 - 144 := by norm_num
    _ = 72 := by norm_num

/-- Primer 3, korak 6: `v(12) = 36 − 36 = 0`, kolesar se ustavi.
trditev: MAT-SS-4/mesane-maturitetne-naloge#primer3-ustavi
besedilo: »Preverimo smiselnost: $v(12) = 36 - 36 = 0$, kolesar se res ustavi.« -/
theorem primer3_ustavi : v₃ 12 = 36 - 36 ∧ (36:ℝ) - 36 = 0 := by unfold v₃; norm_num

/-! ## Primer 4: sezonske vstopnice -/

/-- Ponovitev: `n`-ti člen geometrijskega zaporedja `aₙ = a₁qⁿ⁻¹`. -/
noncomputable def clen (a₁ q : ℝ) (n : ℕ) : ℝ := a₁ * q ^ (n - 1)

/-- Ponovitev in ustno vprašanje 3: vsota prvih `n` členov `a₁ + a₁q + … + a₁qⁿ⁻¹ = a₁(qⁿ − 1)/(q − 1)`
za `q ≠ 1`; izpeljava: `qSₙ − Sₙ = a₁qⁿ − a₁`.
trditev: MAT-SS-4/mesane-maturitetne-naloge#geometrijska-vsota
besedilo: »Ko od druge enakosti odštejemo prvo, se vsi vmesni členi izničijo in ostane $q S_n - S_n = a_1 q^n - a_1$. Ker je $q \neq 1$, smemo deliti s $q - 1$ in dobimo $S_n = a_1 \frac{q^n - 1}{q - 1}$.« -/
theorem geometrijska_vsota (a₁ q : ℝ) (hq : q ≠ 1) (n : ℕ) :
    q * (∑ i ∈ range n, a₁ * q ^ i) - ∑ i ∈ range n, a₁ * q ^ i = a₁ * q ^ n - a₁ ∧
      ∑ i ∈ range n, a₁ * q ^ i = a₁ * (q ^ n - 1) / (q - 1) := by
  have g := geom_sum_mul q n
  rw [← mul_sum]
  constructor
  · linear_combination a₁ * g
  · rw [geom_sum_eq hq n]; ring

/-- Predpostavka trditve `geometrijska_vsota` se da izpolniti (`q = 1,05`). -/
example : (1.05:ℝ) ≠ 1 := by norm_num

/-- Predpostavke trditve `geometrijska_vsota` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (1.05:ℝ) ≠ 1 := by norm_num
  geometrijska_vsota (hq := w)

/-- Ponovitev, formula primera 4: zaporedje, v katerem se vsak člen pomnoži s q (aₙ₊₁ = aₙq za n ≥ 1), ima aₙ = a₁qⁿ⁻¹ za vsak n ≥ 1.
trditev: MAT-SS-4/mesane-maturitetne-naloge#clen-formula
besedilo: »$a_n = a_1 q^{n-1}$« -/
theorem clen_formula (a : ℕ → ℝ) (q : ℝ) (h : ∀ n, 1 ≤ n → a (n + 1) = a n * q) (n : ℕ) (hn : 1 ≤ n) :
    a n = clen (a 1) q n := by
  unfold clen
  induction n, hn using Nat.le_induction with
  | base => simp
  | succ n hn ih =>
    obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hn
    rw [h _ hn, ih]; simp only [Nat.add_sub_cancel, pow_succ]; ring

/-- Predpostavke trditve `clen_formula` se dajo izpolniti: izrek, uporabljen na zaporedju 2ⁿ. -/
example := clen_formula (fun n => 2 ^ n) 2 (fun n _ => pow_succ 2 n) 6 (by norm_num)

/-- Povzetek, Ponovitev: vsota prvih n členov a₁, …, aₙ geometrijskega zaporedja (q ≠ 1).
trditev: MAT-SS-4/mesane-maturitetne-naloge#vsota-formula
besedilo: »S_n = a_1 \frac{q^n - 1}{q - 1}« -/
theorem vsota_formula (a₁ q : ℝ) (hq : q ≠ 1) (n : ℕ) :
    ∑ k ∈ Finset.Icc 1 n, clen a₁ q k = a₁ * ((q ^ n - 1) / (q - 1)) := by
  rw [← geom_sum_eq hq, Finset.mul_sum, show Finset.Icc 1 n = Finset.Ico 1 (n + 1) from rfl,
    Finset.sum_Ico_eq_sum_range]
  exact Finset.sum_congr rfl fun i _ => by rw [clen, Nat.add_sub_cancel_left]

/-- Predpostavke trditve `vsota_formula` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := vsota_formula 2000 1.05 (by norm_num) 6

/-- Primer 4, korak 1: rast za 5 % na sezono je isto kot geometrijsko zaporedje s količnikom 1,05.
trditev: MAT-SS-4/mesane-maturitetne-naloge#primer4-kolicnik
besedilo: »»Vsako sezono za $5\,\%$« pomeni geometrijsko zaporedje s $q = 1{,}05$.« -/
theorem primer4_kolicnik (a : ℕ → ℝ) : (∀ n, a (n + 1) = a n + a n * 5 / 100) ↔ ∀ n, a (n + 1) = a n * 1.05 := by
  constructor <;> intro h n <;> rw [h n] <;> ring

/-- Primer 4, korak 2 in pogoste napake: `a₆ = 2000·1,05⁵ ≈ 2553` (eksponent `n − 1 = 5`, ne `6`).
trditev: MAT-SS-4/mesane-maturitetne-naloge#primer4-clen
besedilo: »$a_6 = 2000 \cdot 1{,}05^5 \approx 2553$ vstopnic (eksponent je $n - 1 = 5$).« -/
theorem primer4_clen :
    clen 2000 1.05 6 = 2000 * 1.05 ^ 5 ∧ |2000 * (1.05:ℝ) ^ 5 - 2553| ≤ 0.5 ∧
      clen 2000 1.05 6 ≠ 2000 * 1.05 ^ 6 := by
  refine ⟨by norm_num [clen], blizu (by norm_num) (by norm_num), by norm_num [clen]⟩

/-- Primer 4, premisli: `S₆ = 2000·(1,05⁶ − 1)/0,05 ≈ 13 604`, kar je vsota šestih sezon.
trditev: MAT-SS-4/mesane-maturitetne-naloge#primer4-vsota
besedilo: »$S_6 \approx 13\,604$ vstopnice v šestih sezonah.« -/
theorem primer4_vsota :
    ∑ i ∈ range 6, 2000 * (1.05:ℝ) ^ i = 2000 * ((1.05:ℝ) ^ 6 - 1) / 0.05 ∧
      |2000 * ((1.05:ℝ) ^ 6 - 1) / 0.05 - 13604| ≤ 0.5 := by
  refine ⟨?_, blizu (by norm_num) (by norm_num)⟩
  rw [(geometrijska_vsota 2000 1.05 (by norm_num) 6).2]
  norm_num

/-! ## Pogoste napake: liga -/

/-- Pogoste napake: iz h'(t) = 0 dobimo čas vrha t = 1, višina vrha h(1) = 6 pa je drugo število.
trditev: MAT-SS-4/mesane-maturitetne-naloge#napaka-cas
besedilo: »Iz $h'(t) = 0$ dobiš, *kdaj* je vrh. Vprašanje »kako visoko« zahteva še $h(t)$« -/
theorem napaka_cas : (∀ t, deriv h₂ t = 0 ↔ t = 1) ∧ (∀ t, IsMaxOn h₂ Set.univ t ↔ t = 1) ∧ h₂ 1 = 6 ∧ (6:ℝ) ≠ 1 := by
  refine ⟨fun t => by rw [(primer2_odvod t).deriv]; exact primer2_vrh.1 t, fun t => ⟨fun h => ?_, ?_⟩, by norm_num [h₂], by norm_num⟩
  · have h1 : h₂ 1 ≤ h₂ t := h (Set.mem_univ 1)
    unfold h₂ at h1
    have : t - 1 = 0 := pow_eq_zero_iff (two_ne_zero) |>.mp (le_antisymm (by nlinarith) (sq_nonneg (t - 1)))
    linarith
  · rintro rfl x _
    show h₂ x ≤ h₂ 1
    unfold h₂; nlinarith [sq_nonneg (x - 1)]

/-- Ponovitev: največ, najmanj: če je f'(c) = 0 ter f' pred c pozitiven in po c negativen, ima f v c največjo vrednost; če sta predznaka
obrnjena, najmanjšo. (Da je f'(c) = 0 nujno, pove `orodje_ekstrem`.)
trditev: MAT-SS-4/mesane-maturitetne-naloge#ekstrem-ponovitev
besedilo: »največ, najmanj: $f'(x) = 0$« -/
theorem ekstrem_ponovitev (f f' : ℝ → ℝ) (c : ℝ) (hf : ∀ x, HasDerivAt f (f' x) x) :
    ((IsLocalMax f c ∨ IsLocalMin f c) → f' c = 0) ∧
    ((∀ x < c, 0 < f' x) → (∀ x > c, f' x < 0) → ∀ x, f x ≤ f c) ∧
    ((∀ x < c, f' x < 0) → (∀ x > c, 0 < f' x) → ∀ x, f c ≤ f x) := by
  have hc : Continuous f := continuous_iff_continuousAt.mpr fun t => (hf t).continuousAt
  have hd : ∀ x, deriv f x = f' x := fun x => (hf x).deriv
  refine ⟨orodje_ekstrem f c _ (hf c), fun h1 h2 x => ?_, fun h1 h2 x => ?_⟩ <;> rcases le_total x c with h | h
  · exact (strictMonoOn_of_deriv_pos (convex_Iic c) hc.continuousOn (fun y hy => by
      rw [hd]; exact h1 y (by simpa using hy))).monotoneOn h (Set.mem_Iic.mpr le_rfl) h
  · exact (strictAntiOn_of_deriv_neg (convex_Ici c) hc.continuousOn (fun y hy => by
      rw [hd]; exact h2 y (by simpa using hy))).antitoneOn (Set.mem_Ici.mpr le_rfl) h h
  · exact (strictAntiOn_of_deriv_neg (convex_Iic c) hc.continuousOn (fun y hy => by
      rw [hd]; exact h1 y (by simpa using hy))).antitoneOn h (Set.mem_Iic.mpr le_rfl) h
  · exact (strictMonoOn_of_deriv_pos (convex_Ici c) hc.continuousOn (fun y hy => by
      rw [hd]; exact h2 y (by simpa using hy))).monotoneOn (Set.mem_Ici.mpr le_rfl) h h

/-- Predpostavke trditve `ekstrem_ponovitev` se dajo izpolniti: izrek, uporabljen na f(x) = −x². -/
example := (ekstrem_ponovitev (fun x => -x ^ 2) (fun x => -(2 * x)) 0 (fun x => (hasDerivAt_pow 2 x).neg.congr_deriv (by norm_num))).2.1
  (fun x hx => by linarith) (fun x hx => by linarith) 3

/-- Predpostavke trditve `ekstrem_ponovitev` se dajo izpolniti: izrek, uporabljen na f(x) = x². -/
example := (ekstrem_ponovitev (fun x => x ^ 2) (fun x => 2 * x) 0 (fun x => by simpa using hasDerivAt_pow 2 x)).2.2
  (fun x hx => by linarith) (fun x hx => by linarith) 3

/-- Predpostavke trditve `ekstrem_ponovitev` se dajo izpolniti: izrek, uporabljen na lokalnem minimumu f(x) = x². -/
example := (ekstrem_ponovitev (fun x => x ^ 2) (fun x => 2 * x) 0 (fun x => by simpa using hasDerivAt_pow 2 x)).1
  (Or.inr (Filter.Eventually.of_forall fun x => by simp; positivity))

/-- Pazi na: pri tiru h(t) = at² + bt + c (a < 0) da h'(t) = 0 čas vrha t = −b/(2a), višina vrha pa je h pri tem t, to je c − b²/(4a).
trditev: MAT-SS-4/mesane-maturitetne-naloge#pazi-visina
besedilo: »Iz $h'(t) = 0$ dobiš čas vrha; za višino izračunaj še $h(t)$.« -/
theorem pazi_visina (a b c t : ℝ) (ha : a < 0) :
    HasDerivAt (fun t : ℝ => a * t ^ 2 + b * t + c) (2 * a * t + b) t ∧ (2 * a * t + b = 0 ↔ t = -b / (2 * a)) ∧
    a * (-b / (2 * a)) ^ 2 + b * (-b / (2 * a)) + c = c - b ^ 2 / (4 * a) ∧
    a * t ^ 2 + b * t + c ≤ c - b ^ 2 / (4 * a) := by
  have ha' : a ≠ 0 := ha.ne
  refine ⟨((((hasDerivAt_pow 2 t).const_mul a).add ((hasDerivAt_id' t).const_mul b)).add_const c).congr_deriv
    (by norm_num; ring), ?_, by field_simp; ring, ?_⟩
  · rw [eq_div_iff (by simpa using ha')]; constructor <;> intro h <;> linarith
  · have : a * t ^ 2 + b * t + c = c - b ^ 2 / (4 * a) + a * (t + b / (2 * a)) ^ 2 := by field_simp; ring
    rw [this]; nlinarith [sq_nonneg (t + b / (2 * a))]

/-- Predpostavke trditve `pazi_visina` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := pazi_visina (-5) 10 1 1 (by norm_num)

/-- Pogoste napake in Preveri se 3: doma in v gosteh je `V₁₀² = 10·9 = 90` tekem, ne `C(10, 2) = 45`;
pri `20` ekipah `V₂₀² = 20·19 = 380`, kar je približno štirikrat več (`4 < 380/90 < 4,25`); deset novih
ekip, vsaka z `2·19 = 38` tekmami.
trditev: MAT-SS-4/mesane-maturitetne-naloge#liga
besedilo: »Če vsaka ekipa igra z vsako doma in v gosteh, je vrstni red pomemben: $V_{10}^2 = 90$ tekem, ne $\binom{10}{2} = 45$.« -/
theorem liga :
    Nat.descFactorial 10 2 = 10 * 9 ∧ 10 * 9 = 90 ∧ Nat.choose 10 2 = 45 ∧
      Nat.descFactorial 20 2 = 20 * 19 ∧ 20 * 19 = 380 ∧ (4:ℝ) < 380 / 90 ∧ (380:ℝ) / 90 < 4.25 ∧
      2 * 19 = 38 := by
  refine ⟨by decide, by norm_num, by decide, by decide, by norm_num, by norm_num, by norm_num,
    by norm_num⟩

/-! ## Za maturo, naloga 1 -/

/-- Rdeča kroglica: oznake `0, …, 4` so rdeče, `5, 6, 7` modre. -/
def rdeca (i : Fin 8) : Prop := i.val < 5

instance : DecidablePred rdeca := fun i => inferInstanceAs (Decidable (i.val < 5))

/-- Naloga 1, korak 1: izbir dveh od 8 kroglic (dvoelementnih podmnožic, vrstni red ni pomemben) je C(8, 2) = 28.
trditev: MAT-SS-4/mesane-maturitetne-naloge#naloga1-vsi
besedilo: »Vseh izidov je toliko, kot je načinov za izbiro $2$ od $8$ kroglic; vrstni red ni pomemben: $\binom{8}{2} = \dfrac{8 \cdot 7}{2} = 28$.« -/
theorem naloga1_vsi : ((Finset.univ : Finset (Fin 8)).powersetCard 2).card = Nat.choose 8 2 ∧
    Nat.choose 8 2 = 8 * 7 / 2 ∧ 8 * 7 / 2 = 28 := by
  refine ⟨by simp, by decide, by norm_num⟩

/-- Naloga 1, korak 2: rdečih kroglic je 5, modrih 3, parov (rdeča, modra) 5·3 = 15, toliko je tudi izvlečenih dvojic različnih barv.
trditev: MAT-SS-4/mesane-maturitetne-naloge#naloga1-ugodni
besedilo: »Ugodni izidi: rdečo kroglico izberemo na $5$ načinov, modro na $3$, po osnovnem izreku kombinatorike skupaj $5 \cdot 3 = 15$.« -/
theorem naloga1_ugodni : (Finset.univ.filter rdeca).card = 5 ∧ (Finset.univ.filter fun i => ¬ rdeca i).card = 3 ∧
    (Finset.univ.filter rdeca ×ˢ Finset.univ.filter fun i => ¬ rdeca i).card = 5 * 3 ∧ 5 * 3 = 15 ∧
    (((Finset.univ : Finset (Fin 8)).powersetCard 2).filter fun s => (s.filter rdeca).card = 1).card = 15 := by
  refine ⟨by decide, by decide, by decide, by norm_num, by decide⟩

/-- Naloga 1, korak 3: verjetnost je število ugodnih dvojic, deljeno s številom vseh dvojic.
trditev: MAT-SS-4/mesane-maturitetne-naloge#naloga1-verjetnost
besedilo: »$P = \dfrac{15}{28}$« -/
theorem naloga1_verjetnost :
    ((((Finset.univ : Finset (Fin 8)).powersetCard 2).filter fun s => (s.filter rdeca).card = 1).card : ℝ) /
      ((Finset.univ : Finset (Fin 8)).powersetCard 2).card = 15 / 28 := by
  rw [naloga1_ugodni.2.2.2.2, naloga1_vsi.1, naloga1_vsi.2.1]; norm_num

/-- Naloga 1: dveh od `8` kroglic je `C(8, 2) = 8·7/2 = 28` izbir, izbir z eno rdečo in eno modro je
`5·3 = 15`, zato je `P = 15/28`.
trditev: MAT-SS-4/mesane-maturitetne-naloge#naloga1
besedilo: »Odgovor: verjetnost, da sta kroglici različnih barv, je $\dfrac{15}{28}$.« -/
theorem naloga1 :
    ((univ : Finset (Fin 8)).powersetCard 2).card = 28 ∧ (8 * 7 / 2 : ℕ) = 28 ∧
      (((univ : Finset (Fin 8)).powersetCard 2).filter (fun s => (s.filter rdeca).card = 1)).card = 15 ∧
      5 * 3 = 15 ∧ ((15:ℝ) / 28 = 5 * 3 / 28) := by
  refine ⟨by decide, by norm_num, by decide, by norm_num, by norm_num⟩

/-! ## Za maturo, naloga 2 -/

/-- Funkcija iz naloge 2: `f(x) = −x² + 4x`. -/
noncomputable def f₂ (x : ℝ) : ℝ := -x ^ 2 + 4 * x

/-- Naloga 2 a): `−x² + 4x = −x(x − 4) = 0` natanko pri `x = 0` ali `x = 4`.
trditev: MAT-SS-4/mesane-maturitetne-naloge#naloga2-nicli
besedilo: »a) $-x^2 + 4x = -x(x - 4) = 0$, zato sta ničli $x_1 = 0$ in $x_2 = 4$.« -/
theorem naloga2_nicli (x : ℝ) : (f₂ x = -x * (x - 4)) ∧ (f₂ x = 0 ↔ x = 0 ∨ x = 4) := by
  refine ⟨by unfold f₂; ring, ?_⟩
  unfold f₂
  constructor
  · intro h
    have : x * (x - 4) = 0 := by linarith
    rcases mul_eq_zero.mp this with h1 | h1
    · left; exact h1
    · right; linarith
  · rintro (rfl | rfl) <;> norm_num

/-- Naloga 2 a): presečišča `−x² + 4x = x` ⇔ `x² − 3x = x(x − 3) = 0` ⇔ `x = 0` ali `x = 3`;
točki `A(0, 0)` in `B(3, 3)`.
trditev: MAT-SS-4/mesane-maturitetne-naloge#naloga2-presecisca
besedilo: »a) Presečišča: $-x^2 + 4x = x$ da $x^2 - 3x = 0$ oziroma $x(x - 3) = 0$, torej $x = 0$ ali $x = 3$. Presečišči sta $A(0, 0)$ in $B(3, 3)$.« -/
theorem naloga2_presecisca (x : ℝ) :
    (f₂ x = x ↔ x ^ 2 - 3 * x = 0) ∧ (f₂ x = x ↔ x = 0 ∨ x = 3) ∧ f₂ 0 = 0 ∧ f₂ 3 = 3 := by
  refine ⟨by unfold f₂; constructor <;> intro h <;> linarith, ?_, by norm_num [f₂], by norm_num [f₂]⟩
  unfold f₂
  constructor
  · intro h
    have : x * (x - 3) = 0 := by linarith
    rcases mul_eq_zero.mp this with h1 | h1
    · left; exact h1
    · right; linarith
  · rintro (rfl | rfl) <;> norm_num

/-- Naloga 2 b), prvi korak: f(1) = 3, f'(x) = −2x + 4 in naklon tangente f'(1) = 2.
trditev: MAT-SS-4/mesane-maturitetne-naloge#naloga2-naklon
besedilo: »b) $f(1) = -1 + 4 = 3$, $f'(x) = -2x + 4$, naklon tangente $k = f'(1) = 2$.« -/
theorem naloga2_naklon : f₂ 1 = -1 + 4 ∧ (-1:ℝ) + 4 = 3 ∧ (∀ x, deriv f₂ x = -2 * x + 4) ∧ deriv f₂ 1 = 2 := by
  have h : ∀ x, deriv f₂ x = -2 * x + 4 := fun x => by
    have : HasDerivAt f₂ (-2 * x + 4) x := by
      unfold f₂
      exact ((hasDerivAt_pow 2 x).neg.add ((hasDerivAt_id' x).const_mul 4)).congr_deriv (by norm_num)
    exact this.deriv
  exact ⟨by norm_num [f₂], by norm_num, h, by rw [h]; norm_num⟩

/-- Naloga 2 b): `f(1) = −1 + 4 = 3`, `f'(x) = −2x + 4`, `k = f'(1) = 2`; tangenta
`y − 3 = 2(x − 1)` je `y = 2x + 1`.
trditev: MAT-SS-4/mesane-maturitetne-naloge#naloga2-tangenta
besedilo: »b) Tangenta skozi $(1, 3)$: $y - 3 = 2(x - 1)$, torej $y = 2x + 1$.« -/
theorem naloga2_tangenta :
    f₂ 1 = -1 + 4 ∧ (-1:ℝ) + 4 = 3 ∧ (∀ x, HasDerivAt f₂ (-2 * x + 4) x) ∧ -2 * (1:ℝ) + 4 = 2 ∧
      ∀ x : ℝ, 3 + 2 * (x - 1) = 2 * x + 1 := by
  refine ⟨by norm_num [f₂], by norm_num, fun x => ?_, by norm_num, fun x => by ring⟩
  unfold f₂
  exact ((hasDerivAt_pow 2 x).neg.add ((hasDerivAt_id' x).const_mul 4)).congr_deriv
    (by norm_num)

/-- Naloga 2 c): na `[0, 3]` je graf nad premico (`x ≤ f(x)`, npr. `f(1) = 3 > 1`), ploščina je
`∫₀³ (−x² + 4x − x) dx = ∫₀³ (−x² + 3x) dx = [−x³/3 + 3x²/2]₀³ = −9 + 27/2 = 9/2`.
trditev: MAT-SS-4/mesane-maturitetne-naloge#naloga2-ploscina
besedilo: »c) $S = \left[-\dfrac{x^3}{3} + \dfrac{3x^2}{2}\right]_0^3 = -9 + \dfrac{27}{2} = \dfrac{9}{2}$.« -/
theorem naloga2_ploscina :
    (∀ x ∈ Icc (0:ℝ) 3, x ≤ f₂ x) ∧ f₂ 1 > 1 ∧
      ∫ x in (0:ℝ)..3, (f₂ x - x) = 9 / 2 := by
  refine ⟨fun x hx => ?_, by norm_num [f₂], ?_⟩
  · unfold f₂; nlinarith [hx.1, hx.2]
  · have hF : ∀ x, HasDerivAt (fun x : ℝ => -x ^ 3 / 3 + 3 * x ^ 2 / 2) (-x ^ 2 + 3 * x) x := by
      intro x
      exact (((hasDerivAt_pow 3 x).neg.div_const 3).add ((hasDerivAt_pow 2 x).const_mul 3
        |>.div_const 2)).congr_deriv (by norm_num; ring)
    calc ∫ x in (0:ℝ)..3, (f₂ x - x)
        = ∫ x in (0:ℝ)..3, (-x ^ 2 + 3 * x) := by
          congr 1; ext x; unfold f₂; ring
      _ = (-3 ^ 3 / 3 + 3 * 3 ^ 2 / 2) - (-0 ^ 3 / 3 + 3 * 0 ^ 2 / 2) :=
          newton_leibniz _ _ 0 3 hF (by fun_prop)
      _ = -9 + 27 / 2 := by norm_num
      _ = 9 / 2 := by norm_num

/-! ## Za maturo, naloga 3 -/

/-- Predpostavke trditve `naloga2_ploscina` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := naloga2_ploscina.1 1 ⟨by norm_num, by norm_num⟩

/-- Naloga 2 c), prvi korak: med x = 0 in x = 3 je graf f nad premico y = x (strogo znotraj), zato je ploščina lika med njima integral
razlike ∫₀³ (−x² + 4x − x) dx = ∫₀³ (−x² + 3x) dx.
trditev: MAT-SS-4/mesane-maturitetne-naloge#naloga2-lik
besedilo: »c) Med $x = 0$ in $x = 3$ je graf funkcije nad premico (na primer $f(1) = 3 > 1$), zato je $S = \int_0^3 \left(-x^2 + 4x - x\right) dx = \int_0^3 \left(-x^2 + 3x\right) dx$.« -/
theorem naloga2_lik : (∀ x ∈ Set.Ioo (0:ℝ) 3, x < f₂ x) ∧ f₂ 1 = 3 ∧ (3:ℝ) > 1 ∧
    (volume (regionBetween (fun x => x) f₂ (Set.Ioc 0 3))).toReal = ∫ x in (0:ℝ)..3, (-x ^ 2 + 4 * x - x) ∧
    ∫ x in (0:ℝ)..3, (-x ^ 2 + 4 * x - x) = ∫ x in (0:ℝ)..3, (-x ^ 2 + 3 * x) := by
  have hc : Continuous f₂ := by unfold f₂; fun_prop
  have h9 : (0:ℝ) ≤ ∫ x in (0:ℝ)..3, (f₂ x - x) := by rw [naloga2_ploscina.2.2]; norm_num
  refine ⟨fun x hx => ?_, by norm_num [f₂], by norm_num, ?_, integral_congr fun x _ => by ring⟩
  · unfold f₂; nlinarith [mul_pos hx.1 (sub_pos.mpr hx.2)]
  · rw [integral_of_le (by norm_num)] at h9
    rw [Measure.volume_eq_prod, volume_regionBetween_eq_integral (continuous_id'.integrableOn_Ioc) (hc.integrableOn_Ioc)
      measurableSet_Ioc fun x hx => naloga2_ploscina.1 x ⟨hx.1.le, hx.2⟩]
    rw [integral_of_le (by norm_num)]
    exact ENNReal.toReal_ofReal h9

/-- Predpostavke trditve `naloga2_lik` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := naloga2_lik.1 1 ⟨by norm_num, by norm_num⟩

/-- Naloga 2, odgovor: ničli 0 in 4; skupni točki grafa in premice y = x sta natanko A(0, 0) in B(3, 3); premica y = 2x + 1 gre skozi
(1, f(1)) z naklonom f'(1); ploščina lika med grafom in premico je 9/2.
trditev: MAT-SS-4/mesane-maturitetne-naloge#naloga2-odgovor
besedilo: »Odgovor: ničli sta $0$ in $4$, presečišči $A(0, 0)$ in $B(3, 3)$; tangenta ima enačbo $y = 2x + 1$; ploščina lika je $\dfrac{9}{2}$ kvadratne enote.« -/
theorem naloga2_odgovor : {x | f₂ x = 0} = {0, 4} ∧
    {P : ℝ × ℝ | P.2 = f₂ P.1} ∩ {P : ℝ × ℝ | P.2 = P.1} = {(0, 0), (3, 3)} ∧
    (∀ x, f₂ 1 + deriv f₂ 1 * (x - 1) = 2 * x + 1) ∧
    (volume (regionBetween (fun x => x) f₂ (Set.Ioc 0 3))).toReal = 9 / 2 := by
  refine ⟨?_, ?_, fun x => ?_, ?_⟩
  · ext x; exact (naloga2_nicli x).2
  · ext ⟨x, y⟩
    simp only [Set.mem_inter_iff, Set.mem_ofPred_eq, Set.mem_insert_iff, Set.mem_singleton_iff, Prod.mk.injEq]
    constructor
    · rintro ⟨h1, h2⟩
      rcases (naloga2_presecisca x).2.1.mp (h1.symm.trans h2) with h | h
      · exact Or.inl ⟨h, h2.trans h⟩
      · exact Or.inr ⟨h, h2.trans h⟩
    · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> norm_num [f₂]
  · rw [naloga2_naklon.1, naloga2_naklon.2.2.2]; ring
  · rw [naloga2_lik.2.2.2.1, ← naloga2_ploscina.2.2]
    exact integral_congr fun x _ => by simp only [f₂]

/-- Verjetnost, da se v n neodvisnih poskusih izid zgodi natanko enkrat: n·p·(1 − p)ⁿ⁻¹.
pomozno -/
theorem verj_natanko_ena (p : ℝ) (n : ℕ) :
    verj p {ω : Fin n → Bool | (Finset.univ.filter fun i => ω i = true).card = 1} = n * p * (1 - p) ^ (n - 1) := by
  classical
  have hA : (Finset.univ.filter (· ∈ {ω : Fin n → Bool | (Finset.univ.filter fun i => ω i = true).card = 1}))
      = Finset.univ.image fun i : Fin n => fun j => decide (j = i) := by
    ext ω
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Set.mem_ofPred_eq, Finset.mem_image, Finset.card_eq_one]
    refine exists_congr fun i => ?_
    constructor
    · intro h; funext j
      have := Finset.ext_iff.mp h j
      simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_singleton] at this
      by_cases hj : j = i
      · rw [this.mpr hj]; simp [hj]
      · have h2 : ω j ≠ true := fun h3 => hj (this.mp h3)
        simp [hj, h2]
    · rintro rfl; ext j; simp
  have hv : verj p {ω : Fin n → Bool | (Finset.univ.filter fun i => ω i = true).card = 1}
      = ∑ ω ∈ Finset.univ.image fun i : Fin n => fun j => decide (j = i), ∏ i, (if ω i then p else 1 - p) := by
    rw [← hA, verj]; exact Finset.sum_congr (by ext; simp) fun _ _ => rfl
  rw [hv, Finset.sum_image]
  · have : ∀ i : Fin n, ∏ j : Fin n, (if decide (j = i) = true then p else 1 - p) = p * (1 - p) ^ (n - 1) := by
      intro i
      rw [← Finset.mul_prod_erase _ _ (Finset.mem_univ i)]
      rw [Finset.prod_congr rfl (g := fun _ => 1 - p) fun j hj => by simp [Finset.ne_of_mem_erase hj]]
      simp
    rw [Finset.sum_congr rfl fun i _ => this i]; simp; ring
  · intro i _ j _ h
    have := congrFun h i
    simpa using this

/-- Naloga 3 a), nastavek: verjetnost, da je med 10 neodvisnimi žarnicami natanko ena pokvarjena.
trditev: MAT-SS-4/mesane-maturitetne-naloge#naloga3-a-nastavek
besedilo: »a) Gre za zaporedje $10$ neodvisnih poskusov z verjetnostjo $0{,}04$ za pokvarjeno žarnico: $P = \binom{10}{1} \cdot 0{,}04 \cdot 0{,}96^9$.« -/
theorem naloga3_a_nastavek :
    verj 0.04 {ω : Fin 10 → Bool | (Finset.univ.filter fun i => ω i = true).card = 1}
      = Nat.choose 10 1 * 0.04 * 0.96 ^ 9 := by
  rw [verj_natanko_ena]; norm_num

/-- Naloga 3 a): `P = C(10, 1)·0,04·0,96⁹ = 10·0,04·0,96⁹`; `0,96⁹ = 0,692533…`,
`P = 0,277013… ≈ 0,2770`.
trditev: MAT-SS-4/mesane-maturitetne-naloge#naloga3-a
besedilo: »$P = 10 \cdot 0{,}04 \cdot 0{,}692533\ldots = 0{,}277013\ldots \approx 0{,}2770$« -/
theorem naloga3_a :
    (Nat.choose 10 1 : ℝ) * 0.04 * 0.96 ^ 9 = 10 * 0.04 * 0.96 ^ 9 ∧
      (0.692533:ℝ) ≤ 0.96 ^ 9 ∧ (0.96:ℝ) ^ 9 < 0.692534 ∧ |(0.96:ℝ) ^ 9 - 0.692534| ≤ 0.0000005 ∧
      (0.277013:ℝ) ≤ 10 * 0.04 * 0.96 ^ 9 ∧ 10 * 0.04 * (0.96:ℝ) ^ 9 < 0.277014 ∧
      |10 * 0.04 * (0.96:ℝ) ^ 9 - 0.2770| ≤ 0.00005 := by
  refine ⟨by norm_num, by norm_num, by norm_num, blizu (by norm_num) (by norm_num), by norm_num,
    by norm_num, blizu (by norm_num) (by norm_num)⟩

/-- Naloga 3 b): nasprotni dogodek od »vsaj ena je pokvarjena« je »nobena ni pokvarjena«, njegova verjetnost je 0,96¹⁰ = 0,664832….
trditev: MAT-SS-4/mesane-maturitetne-naloge#naloga3-b-nobena
besedilo: »b) Nasprotni dogodek je »nobena žarnica ni pokvarjena«, njegova verjetnost je $0{,}96^{10} = 0{,}664832\ldots$.« -/
theorem naloga3_b_nobena : {ω : Fin 10 → Bool | ∃ i, ω i = true}ᶜ = {ω | ∀ i, ω i = false} ∧
    verj 0.04 {ω : Fin 10 → Bool | ∀ i, ω i = false} = 0.96 ^ 10 ∧ (0.664832:ℝ) ≤ 0.96 ^ 10 ∧ (0.96:ℝ) ^ 10 < 0.664833 := by
  refine ⟨by ext ω; simp, ?_, by norm_num, by norm_num⟩
  rw [(verj_vsi 0.04 10).2.1]; norm_num

/-- Naloga 3 b): `0,96¹⁰ = 0,664832…`, `P = 1 − 0,96¹⁰ = 0,335167… ≈ 0,3352`.
trditev: MAT-SS-4/mesane-maturitetne-naloge#naloga3-b
besedilo: »$P = 1 - 0{,}96^{10} = 0{,}335167\ldots \approx 0{,}3352$« -/
theorem naloga3_b :
    (0.664832:ℝ) ≤ 0.96 ^ 10 ∧ (0.96:ℝ) ^ 10 < 0.664833 ∧ (0.335167:ℝ) ≤ 1 - 0.96 ^ 10 ∧
      1 - (0.96:ℝ) ^ 10 < 0.335168 ∧ |1 - (0.96:ℝ) ^ 10 - 0.3352| ≤ 0.00005 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, blizu (by norm_num) (by norm_num)⟩

/-- Naloga 3 c): verjetnost, da je med n žarnicami vsaj ena pokvarjena, je 1 − 0,96ⁿ; večja od 0,5 je natanko tedaj, ko je 0,96ⁿ < 0,5.
trditev: MAT-SS-4/mesane-maturitetne-naloge#naloga3-c-pogoj
besedilo: »c) Za $n$ žarnic zahtevamo $1 - 0{,}96^n > 0{,}5$, torej $0{,}96^n < 0{,}5$.« -/
theorem naloga3_c_pogoj (n : ℕ) : verj 0.04 {ω : Fin n → Bool | ∃ i, ω i = true} = 1 - 0.96 ^ n ∧
    (1 - (0.96:ℝ) ^ n > 0.5 ↔ (0.96:ℝ) ^ n < 0.5) := by
  refine ⟨by rw [(verj_vsi 0.04 n).2.2]; norm_num, ?_⟩
  constructor <;> intro h <;> linarith

/-- Naloga 3 c), koraka 5 in 6: `1 − 0,96ⁿ > 0,5` ⇔ `0,96ⁿ < 0,5` ⇔ `n ln 0,96 < ln 0,5` ⇔
`n > ln 0,5 / ln 0,96` (ker je `ln 0,96 < 0`, se neenačaj obrne); velja za vsak realni `n`.
trditev: MAT-SS-4/mesane-maturitetne-naloge#naloga3-c-log
besedilo: »c) Logaritmiramo: $n \ln 0{,}96 < \ln 0{,}5$. Ker je $\ln 0{,}96 < 0$, se pri deljenju znak neenakosti obrne: $n > \dfrac{\ln 0{,}5}{\ln 0{,}96} = 16{,}979\ldots$.« -/
theorem naloga3_c_log (n : ℝ) :
    (1 - (0.96:ℝ) ^ n > 0.5 ↔ (0.96:ℝ) ^ n < 0.5) ∧
      ((0.96:ℝ) ^ n < 0.5 ↔ n * Real.log 0.96 < Real.log 0.5) ∧ Real.log 0.96 < 0 ∧
      (n * Real.log 0.96 < Real.log 0.5 ↔ n > Real.log 0.5 / Real.log 0.96) := by
  have hl : Real.log 0.96 < 0 := Real.log_neg (by norm_num) (by norm_num)
  refine ⟨by constructor <;> intro h <;> linarith, ?_, hl, ?_⟩
  · rw [← Real.log_lt_log_iff (Real.rpow_pos_of_pos (by norm_num) n) (by norm_num),
      Real.log_rpow (by norm_num)]
  · rw [gt_iff_lt, div_lt_iff_of_neg hl]

/-- Naloga 3 c), korak 6: `ln 0,5 / ln 0,96 = 16,979…` (meje za logaritma iz vrste za `ln(1 − x)`).
trditev: MAT-SS-4/mesane-maturitetne-naloge#naloga3-c-kvocient
besedilo: »$n > \dfrac{\ln 0{,}5}{\ln 0{,}96} = 16{,}979\ldots$« -/
theorem naloga3_c_kvocient :
    (16.979:ℝ) < Real.log 0.5 / Real.log 0.96 ∧ Real.log 0.5 / Real.log 0.96 < 16.98 := by
  obtain ⟨a1, a2⟩ := log_meje 0.5 40 (by norm_num [abs_of_pos]) (-0.6931471815) (-0.69314718)
    (by norm_num [sum_range_succ, abs_of_pos]) (by norm_num [sum_range_succ, abs_of_pos])
  obtain ⟨b1, b2⟩ := log_meje 0.04 10 (by norm_num [abs_of_pos]) (-0.0408219946) (-0.0408219945)
    (by norm_num [sum_range_succ, abs_of_pos]) (by norm_num [sum_range_succ, abs_of_pos])
  norm_num at a1 a2 b1 b2
  have hl : Real.log 0.96 < 0 := Real.log_neg (by norm_num) (by norm_num)
  constructor
  · rw [lt_div_iff_of_neg hl]; linarith
  · rw [div_lt_iff_of_neg hl]; linarith

/-- Naloga 3 c), korak 7: med naravnimi števili velja `0,96ⁿ < 0,5` natanko za `n ≥ 17`; preverba
`0,96¹⁶ ≈ 0,5204 > 0,5`, `0,96¹⁷ ≈ 0,4996 < 0,5`.
trditev: MAT-SS-4/mesane-maturitetne-naloge#naloga3-c
besedilo: »c) Najmanjše naravno število je $n = 17$. Preverba: $0{,}96^{16} \approx 0{,}5204 > 0{,}5$ in $0{,}96^{17} \approx 0{,}4996 < 0{,}5$.« -/
theorem naloga3_c :
    (∀ n : ℕ, 1 - (0.96:ℝ) ^ n > 0.5 ↔ 17 ≤ n) ∧ |(0.96:ℝ) ^ 16 - 0.5204| ≤ 0.00005 ∧
      |(0.96:ℝ) ^ 17 - 0.4996| ≤ 0.00005 ∧ (0.96:ℝ) ^ 16 > 0.5 ∧ (0.96:ℝ) ^ 17 < 0.5 := by
  refine ⟨fun n => ⟨fun h => ?_, fun h => ?_⟩, blizu (by norm_num) (by norm_num),
    blizu (by norm_num) (by norm_num), by norm_num, by norm_num⟩
  · by_contra hn
    push Not at hn
    have : (0.96:ℝ) ^ 16 ≤ 0.96 ^ n := pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
    have : (0.5:ℝ) < 0.96 ^ 16 := by norm_num
    linarith
  · have : (0.96:ℝ) ^ n ≤ 0.96 ^ 17 := pow_le_pow_of_le_one (by norm_num) (by norm_num) h
    have : (0.96:ℝ) ^ 17 < 0.5 := by norm_num
    linarith

/-- Dogodek »prva pokvarjena žarnica je (k + 1)-ta«: poskus k je `true`, vsi prejšnji so `false`. -/
def prvaPokvarjena {n : ℕ} (k : Fin n) : Set (Fin n → Bool) := {ω | ω k = true ∧ ∀ j < k, ω j = false}

/-- Verjetnost, da se izid prvič zgodi v (k + 1)-tem poskusu, je p(1 − p)ᵏ.
pomozno -/
theorem verj_prva (p : ℝ) {n : ℕ} (k : Fin n) : verj p (prvaPokvarjena k) = p * (1 - p) ^ (k : ℕ) := by
  classical
  have h := verj_produkt p (fun j : Fin n => if j < k then {false} else if j = k then {true} else Finset.univ)
  have hS : {ω : Fin n → Bool | ∀ i, ω i ∈ (if i < k then {false} else if i = k then {true} else Finset.univ : Finset Bool)}
      = prvaPokvarjena k := by
    ext ω
    simp only [prvaPokvarjena, Set.mem_ofPred_eq]
    constructor
    · intro h
      exact ⟨by simpa using h k, fun j hj => by simpa [hj] using h j⟩
    · rintro ⟨h1, h2⟩ i
      rcases lt_trichotomy i k with h | h | h
      · simp [h, h2 i h]
      · simp [h, h1]
      · simp [h.not_gt, h.ne']
  rw [hS] at h
  rw [h, ← Finset.mul_prod_erase _ _ (Finset.mem_univ k)]
  congr 1
  · simp
  · rw [Finset.prod_congr rfl (g := fun j => if j < k then 1 - p else 1) fun j hj => by
      have := Finset.ne_of_mem_erase hj
      by_cases h : j < k <;> simp [h, this], Finset.prod_ite, Finset.prod_const, Finset.prod_const_one, mul_one]
    congr 1
    rw [show (Finset.univ.erase k).filter (· < k) = Finset.Iio k from by
      ext j; simp only [Finset.mem_filter, Finset.mem_erase, Finset.mem_univ, and_true, Finset.mem_Iio]
      exact ⟨fun h => h.2, fun h => ⟨h.ne, h⟩⟩, Fin.card_Iio]

/-- Naloga 3 d), prvi korak: pₖ = 0,04·0,96ᵏ⁻¹ (k ≥ 1; tu k = j + 1) je zaporedje s p₁ = 0,04 in stalnim količnikom 0,96, torej
geometrijsko.
trditev: MAT-SS-4/mesane-maturitetne-naloge#naloga3-d-kolicnik
besedilo: »d) $\dfrac{p_{k+1}}{p_k} = \dfrac{0{,}04 \cdot 0{,}96^{k}}{0{,}04 \cdot 0{,}96^{k-1}} = 0{,}96$ za vsak $k$, zato je zaporedje geometrijsko s prvim členom $p_1 = 0{,}04$ in količnikom $q = 0{,}96$.« -/
theorem naloga3_d_kolicnik : clen 0.04 0.96 1 = 0.04 ∧ ∀ j : ℕ,
    clen 0.04 0.96 (j + 2) / clen 0.04 0.96 (j + 1) = 0.04 * (0.96:ℝ) ^ (j + 1) / (0.04 * 0.96 ^ (j + 1 - 1)) ∧
    0.04 * (0.96:ℝ) ^ (j + 1) / (0.04 * 0.96 ^ (j + 1 - 1)) = 0.96 := by
  refine ⟨by norm_num [clen], fun j => ⟨rfl, ?_⟩⟩
  have : (0.96:ℝ) ^ j ≠ 0 := by positivity
  rw [Nat.add_sub_cancel, pow_succ]; field_simp

/-- Naloga 3 d), drugi korak: vsota prvih desetih členov po obrazcu za geometrijsko vsoto.
trditev: MAT-SS-4/mesane-maturitetne-naloge#naloga3-d-vsota
besedilo: »d) $S_{10} = 0{,}04 \cdot \dfrac{0{,}96^{10} - 1}{0{,}96 - 1} = 0{,}04 \cdot \dfrac{1 - 0{,}96^{10}}{0{,}04} = 1 - 0{,}96^{10} \approx 0{,}3352$.« -/
theorem naloga3_d_vsota : ∑ k ∈ Finset.Icc 1 10, clen 0.04 0.96 k = 0.04 * (((0.96:ℝ) ^ 10 - 1) / (0.96 - 1)) ∧
    0.04 * (((0.96:ℝ) ^ 10 - 1) / (0.96 - 1)) = 0.04 * ((1 - 0.96 ^ 10) / 0.04) ∧
    0.04 * ((1 - (0.96:ℝ) ^ 10) / 0.04) = 1 - 0.96 ^ 10 ∧ |1 - (0.96:ℝ) ^ 10 - 0.3352| ≤ 0.00005 :=
  ⟨vsota_formula 0.04 0.96 (by norm_num) 10, by norm_num, by norm_num, blizu (by norm_num) (by norm_num)⟩

/-- Naloga 3 d), tretji korak: dogodki »prva pokvarjena je k-ta« (k = 1, …, 10) so paroma nezdružljivi, njihova unija je »med prvimi 10
je vsaj ena pokvarjena«, zato je vsota njihovih verjetnosti 0,04·0,96ᵏ⁻¹ enaka verjetnosti 1 − 0,96¹⁰ iz b).
trditev: MAT-SS-4/mesane-maturitetne-naloge#naloga3-d-dogodki
besedilo: »d) Dogodki »prva pokvarjena žarnica je $k$-ta« za $k = 1, 2, \ldots, 10$ so nezdružljivi, njihova vsota pa je dogodek »med prvimi $10$ žarnicami je vsaj ena pokvarjena«. Zato je vsota njihovih verjetnosti enaka verjetnosti iz b).« -/
theorem naloga3_d_dogodki :
    (∀ i j : Fin 10, i ≠ j → Disjoint (prvaPokvarjena i) (prvaPokvarjena j)) ∧
    (⋃ k : Fin 10, prvaPokvarjena k) = {ω | ∃ i, ω i = true} ∧
    (∀ k : Fin 10, verj 0.04 (prvaPokvarjena k) = clen 0.04 0.96 (k + 1)) ∧
    ∑ k : Fin 10, verj 0.04 (prvaPokvarjena k) = verj 0.04 {ω : Fin 10 → Bool | ∃ i, ω i = true} ∧
    verj 0.04 {ω : Fin 10 → Bool | ∃ i, ω i = true} = 1 - 0.96 ^ 10 := by
  have h3 : ∀ k : Fin 10, verj 0.04 (prvaPokvarjena k) = clen 0.04 0.96 (k + 1) := fun k => by
    rw [verj_prva, clen, Nat.add_sub_cancel]; norm_num
  have h5 := (naloga3_c_pogoj 10).1
  refine ⟨fun i j hij => ?_, ?_, h3, ?_, h5⟩
  · rw [Set.disjoint_left]
    rintro ω ⟨h1, h2⟩ ⟨h3, h4⟩
    rcases lt_or_gt_of_ne hij with h | h
    · rw [h4 i h] at h1; exact Bool.false_ne_true h1
    · rw [h2 j h] at h3; exact Bool.false_ne_true h3
  · ext ω
    simp only [Set.mem_iUnion, prvaPokvarjena, Set.mem_ofPred_eq]
    constructor
    · rintro ⟨k, h, _⟩; exact ⟨k, h⟩
    · intro h
      obtain ⟨k, hk, hmin⟩ := (wellFounded_lt (α := Fin 10)).has_min {i | ω i = true} h
      exact ⟨k, hk, fun j hj => by
        by_contra hc; exact hmin j (by simpa using hc) hj⟩
  · rw [Finset.sum_congr rfl fun k _ => h3 k, h5]
    simp only [Fin.sum_univ_succ, clen]; norm_num

/-- Predpostavke trditve `naloga3_d_dogodki` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := naloga3_d_dogodki.1 0 1 (by decide)

/-- Naloga 3 d): `pₖ = 0,04·0,96ᵏ⁻¹` ima količnik `pₖ₊₁/pₖ = 0,96` za vsak `k ≥ 1`; vsota
`p₁ + … + p₁₀ = 0,04·(0,96¹⁰ − 1)/(0,96 − 1) = 0,04·(1 − 0,96¹⁰)/0,04 = 1 − 0,96¹⁰ ≈ 0,3352`.
trditev: MAT-SS-4/mesane-maturitetne-naloge#naloga3-d
besedilo: »d) zaporedje je geometrijsko s $q = 0{,}96$, vsota prvih desetih členov je $1 - 0{,}96^{10} \approx 0{,}3352$« -/
theorem naloga3_d :
    (∀ k : ℕ, 1 ≤ k → (0.04 * (0.96:ℝ) ^ k) / (0.04 * 0.96 ^ (k - 1)) = 0.96) ∧
      ∑ k ∈ Finset.Icc 1 10, 0.04 * (0.96:ℝ) ^ (k - 1) = 1 - 0.96 ^ 10 ∧
      |1 - (0.96:ℝ) ^ 10 - 0.3352| ≤ 0.00005 := by
  refine ⟨fun k hk => ?_, ?_, blizu (by norm_num) (by norm_num)⟩
  · obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le' hk
    rw [Nat.add_sub_cancel, pow_succ]
    have : (0.96:ℝ) ^ j ≠ 0 := by positivity
    field_simp
  · calc ∑ k ∈ Finset.Icc 1 10, 0.04 * (0.96:ℝ) ^ (k - 1)
        = 0.04 * ((0.96:ℝ) ^ 10 - 1) / (0.96 - 1) := by
          rw [show Finset.Icc 1 10 = Finset.Ico 1 11 from rfl, Finset.sum_Ico_eq_sum_range]
          simp only [sum_range_succ, sum_range_zero]
          norm_num
      _ = 0.04 * (1 - (0.96:ℝ) ^ 10) / 0.04 := by norm_num
      _ = 1 - 0.96 ^ 10 := by norm_num

/-! ## Ustno vprašanje 2 -/

/-- Predpostavke trditve `naloga3_d` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := naloga3_d.1 1 le_rfl

/-- Ustno vprašanje 2: če ima funkcija največjo vrednost na `[a, b]` v notranji točki `c`, kjer je
odvedljiva, je `f'(c) = 0` (zato so kandidati stacionarne točke in krajišči).
trditev: MAT-SS-4/mesane-maturitetne-naloge#notranji-maksimum
besedilo: »Kandidati za največjo vrednost so te stacionarne točke, točke, kjer funkcija ni odvedljiva, in obe krajišči $a$ in $b$.« -/
theorem notranji_maksimum (f : ℝ → ℝ) (a b c f' : ℝ) (hc : c ∈ Ioo a b) (hmax : IsMaxOn f (Icc a b) c)
    (hf : HasDerivAt f f' c) : f' = 0 :=
  (hmax.isLocalMax (Icc_mem_nhds hc.1 hc.2)).hasDerivAt_eq_zero hf

/-- Predpostavke trditve `notranji_maksimum` se dajo izpolniti (`f(x) = −x²` na `[−1, 1]`, `c = 0`). -/
example : (0:ℝ) ∈ Set.Ioo (-1) 1 ∧ IsMaxOn (fun x : ℝ => -x ^ 2) (Set.Icc (-1) 1) 0 ∧
    HasDerivAt (fun x : ℝ => -x ^ 2) 0 0 := by
  refine ⟨⟨by norm_num, by norm_num⟩, fun x _ => by simp; positivity, ?_⟩
  exact (hasDerivAt_pow 2 (0:ℝ)).neg.congr_deriv (by norm_num)

/-- Predpostavke trditve `notranji_maksimum` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0:ℝ) ∈ Set.Ioo (-1) 1 ∧ IsMaxOn (fun x : ℝ => -x ^ 2) (Set.Icc (-1) 1) 0 ∧ HasDerivAt (fun x : ℝ => -x ^ 2) 0 0 := by
    refine ⟨⟨by norm_num, by norm_num⟩, fun x _ => by simp; positivity, ?_⟩
    exact (hasDerivAt_pow 2 (0:ℝ)).neg.congr_deriv (by norm_num)
  notranji_maksimum (hc := w.1) (hmax := w.2.1) (hf := w.2.2)

/-- Ustno vprašanje 2, obstoj: zvezna funkcija na `[a, b]` doseže največjo vrednost v neki točki `c`;
ta je krajišče `a` ali `b` ali pa notranja točka, kjer je (če je `f` tam odvedljiva) `f'(c) = 0`.
trditev: MAT-SS-4/mesane-maturitetne-naloge#maksimum-na-intervalu
besedilo: »Kandidati za največjo vrednost so te stacionarne točke, točke, kjer funkcija ni odvedljiva, in obe krajišči $a$ in $b$.« -/
theorem maksimum_na_intervalu (f : ℝ → ℝ) (a b : ℝ) (hab : a ≤ b) (hf : ContinuousOn f (Icc a b)) :
    ∃ c ∈ Icc a b, IsMaxOn f (Icc a b) c ∧
      (c = a ∨ c = b ∨ (c ∈ Ioo a b ∧ (DifferentiableAt ℝ f c → deriv f c = 0))) := by
  obtain ⟨c, hc, hmax⟩ := isCompact_Icc.exists_isMaxOn (nonempty_Icc.2 hab) hf
  refine ⟨c, hc, hmax, ?_⟩
  rcases eq_or_lt_of_le hc.1 with h1 | h1
  · exact Or.inl h1.symm
  rcases eq_or_lt_of_le hc.2 with h2 | h2
  · exact Or.inr (Or.inl h2)
  exact Or.inr (Or.inr ⟨⟨h1, h2⟩, fun hd => notranji_maksimum f a b c _ ⟨h1, h2⟩ hmax hd.hasDerivAt⟩)

/-- Predpostavke trditve `maksimum_na_intervalu` se dajo izpolniti (`f(x) = −x²` na `[−1, 1]`). -/
example : (-1:ℝ) ≤ 1 ∧ ContinuousOn (fun x : ℝ => -x ^ 2) (Set.Icc (-1) 1) :=
  ⟨by norm_num, by fun_prop⟩

/-! ## Preveri se -/

/-- Predpostavke trditve `maksimum_na_intervalu` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (-1:ℝ) ≤ 1 ∧ ContinuousOn (fun x : ℝ => -x ^ 2) (Set.Icc (-1) 1) :=
    ⟨by norm_num, by fun_prop⟩
  maksimum_na_intervalu (hab := w.1) (hf := w.2)

/-- Povzetek: funkcija, zvezna na [a, b], z eno samo stacionarno točko c v notranjosti: največja in najmanjša vrednost sta med f(a), f(b)
in f(c), torej med vrednostma v krajiščih in vrednostjo v točki z f'(x) = 0 (f odvedljiva v notranjosti).
trditev: MAT-SS-4/mesane-maturitetne-naloge#najvec-povzetek
besedilo: »»Največ, najmanj« → $f'(x) = 0$, nato vrednost funkcije v tej točki« -/
theorem najvec_povzetek (f : ℝ → ℝ) (a b c : ℝ) (hab : a ≤ b) (hf : ContinuousOn f (Set.Icc a b))
    (hd : ∀ x ∈ Set.Ioo a b, DifferentiableAt ℝ f x) (hc : c ∈ Set.Ioo a b) (h0 : ∀ x ∈ Set.Ioo a b, deriv f x = 0 ↔ x = c) :
    IsGreatest (f '' Set.Icc a b) (max (f c) (max (f a) (f b))) ∧ IsLeast (f '' Set.Icc a b) (min (f c) (min (f a) (f b))) := by
  have hm : ∀ x ∈ Set.Icc a b, f x ≤ max (f c) (max (f a) (f b)) := by
    obtain ⟨m, _, hmax, h⟩ := maksimum_na_intervalu f a b hab hf
    have : f m ≤ max (f c) (max (f a) (f b)) := by
      rcases h with rfl | rfl | ⟨h1, h2⟩
      · simp
      · simp
      · rw [(h0 m h1).mp (h2 (hd m h1))]; exact le_max_left _ _
    exact fun x hx => (hmax hx).trans this
  have hn : ∀ x ∈ Set.Icc a b, min (f c) (min (f a) (f b)) ≤ f x := by
    obtain ⟨m, hm, hmin⟩ := isCompact_Icc.exists_isMinOn (Set.nonempty_Icc.2 hab) hf
    have : min (f c) (min (f a) (f b)) ≤ f m := by
      rcases eq_or_lt_of_le hm.1 with rfl | h1
      · simp
      rcases eq_or_lt_of_le hm.2 with rfl | h2
      · simp
      rw [(h0 m ⟨h1, h2⟩).1 (hmin.isLocalMin (Icc_mem_nhds h1 h2)).deriv_eq_zero]; exact min_le_left _ _
    exact fun x hx => this.trans (hmin hx)
  have fa : f a ∈ f '' Set.Icc a b := ⟨a, ⟨le_rfl, hab⟩, rfl⟩
  have fb : f b ∈ f '' Set.Icc a b := ⟨b, ⟨hab, le_rfl⟩, rfl⟩
  have fc : f c ∈ f '' Set.Icc a b := ⟨c, ⟨hc.1.le, hc.2.le⟩, rfl⟩
  refine ⟨⟨?_, by rintro _ ⟨x, hx, rfl⟩; exact hm x hx⟩, ?_, by rintro _ ⟨x, hx, rfl⟩; exact hn x hx⟩
  · rcases max_choice (f c) (max (f a) (f b)) with h | h <;> rw [h]
    · exact fc
    · rcases max_choice (f a) (f b) with h | h <;> rw [h] <;> assumption
  · rcases min_choice (f c) (min (f a) (f b)) with h | h <;> rw [h]
    · exact fc
    · rcases min_choice (f a) (f b) with h | h <;> rw [h] <;> assumption

/-- Predpostavke trditve `najvec_povzetek` se dajo izpolniti: izrek, uporabljen na hitrosti v₃ na [0, 12]. -/
example := najvec_povzetek v₃ 0 12 6 (by norm_num) (by unfold v₃; fun_prop) (fun x _ => (primer3_odvod x).differentiableAt)
  ⟨by norm_num, by norm_num⟩ (fun x _ => by rw [(primer3_odvod x).deriv]; exact primer3_maksimum.1 x)

/-- Preveri se 1 (tir iz primera 2): `h'(t) = −10t + 10`, ničla odvoda je natanko `t = 1`, naklon tangente v `t = 1` je `h'(1) = 0`.
trditev: MAT-SS-4/mesane-maturitetne-naloge#kviz1
besedilo: »$-10t + 10 = 0$, torej $t = 1\,\mathrm{s}$.« -/
theorem kviz1 : HasDerivAt h₂ 0 1 ∧ (∀ t, HasDerivAt h₂ (-10 * t + 10) t) ∧ ∀ t : ℝ, -10 * t + 10 = 0 ↔ t = 1 :=
  ⟨by simpa using primer2_odvod 1, primer2_odvod, fun t => ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩⟩

/-- Preveri se 1: premica skozi (x₀, f(x₀)) z naklonom k se grafu v x₀ prilega kot tangenta (odmik je zanemarljiv v primerjavi z x − x₀)
natanko tedaj, ko je f v x₀ odvedljiva in k = f'(x₀).
trditev: MAT-SS-4/mesane-maturitetne-naloge#kviz1-naklon
besedilo: »Naklon tangente v točki $x_0$ je $k = f'(x_0)$« -/
theorem kviz1_naklon (f : ℝ → ℝ) (x₀ k : ℝ) :
    ((fun x => f x - (f x₀ + k * (x - x₀))) =o[nhds x₀] fun x => x - x₀) ↔ DifferentiableAt ℝ f x₀ ∧ k = deriv f x₀ := by
  have h : HasDerivAt f k x₀ ↔ ((fun x => f x - (f x₀ + k * (x - x₀))) =o[nhds x₀] fun x => x - x₀) := by
    rw [hasDerivAt_iff_isLittleO, show (fun x => f x - (f x₀ + k * (x - x₀))) = fun x => f x - f x₀ - (x - x₀) • k from
      funext fun x => by rw [smul_eq_mul]; ring]
  rw [← h]
  exact ⟨fun h => ⟨h.differentiableAt, h.deriv.symm⟩, fun h => h.2 ▸ h.1.hasDerivAt⟩

/-- Preveri se 2: čas vrha dobimo iz h'(t) = 0: za tir h(t) = at² + bt + c z a < 0 je h v t največja natanko tedaj, ko je h'(t) = 0.
trditev: MAT-SS-4/mesane-maturitetne-naloge#kviz2-cas
besedilo: »ta pride šele iz $h'(t) = 0$.« -/
theorem kviz2_cas (a b c t : ℝ) (ha : a < 0) :
    (∀ x : ℝ, a * x ^ 2 + b * x + c ≤ a * t ^ 2 + b * t + c) ↔ deriv (fun t : ℝ => a * t ^ 2 + b * t + c) t = 0 := by
  rw [(pazi_visina a b c t ha).1.deriv]
  constructor
  · intro h
    exact (IsLocalMax.hasDerivAt_eq_zero (Filter.Eventually.of_forall h) (pazi_visina a b c t ha).1)
  · intro h x
    have h1 := (pazi_visina a b c t ha).2.1.mp h
    have h2 := (pazi_visina a b c x ha).2.2
    rw [h1, h2.1]; exact h2.2

/-- Predpostavke trditve `kviz2_cas` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := kviz2_cas (-5) 10 1 1 (by norm_num)

/-- Preveri se 2: v trenutku, ko je h(t) = 0, je žoga iz primera 2 na tleh in ne v vrhu (v vrhu je t = 1 in višina 6).
trditev: MAT-SS-4/mesane-maturitetne-naloge#kviz2-tla
besedilo: »$h(t) = 0$ da trenutek, ko je žoga na tleh, ne vrh.« -/
theorem kviz2_tla (t : ℝ) (ht : h₂ t = 0) : t ≠ 1 ∧ h₂ t < h₂ 1 := by
  have h : h₂ 1 = 6 := napaka_cas.2.2.1
  exact ⟨fun h1 => by rw [h1, h] at ht; norm_num at ht, by rw [ht, h]; norm_num⟩

/-- Predpostavke trditve `kviz2_tla` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := kviz2_tla _ ((primer2_tla ((10 + Real.sqrt 120) / 10)).2.2.2.mpr (Or.inl rfl))

/-- Preveri se 2: v vrhu odvedljive funkcije h je odvod 0; če je t edini čas z h'(t) = 0 in ima h vrh, je vrh pri t in njegova višina h(t).
trditev: MAT-SS-4/mesane-maturitetne-naloge#kviz2-vrh
besedilo: »Odvod je na vrhu $0$, zato iz $h'(t) = 0$ dobiš čas vrha, iz $h(t)$ pa njegovo višino.« -/
theorem kviz2_vrh (h : ℝ → ℝ) (t : ℝ) (hd : Differentiable ℝ h) (h1 : ∀ s, deriv h s = 0 ↔ s = t) (h2 : ∃ s, ∀ x, h x ≤ h s) :
    HasDerivAt h 0 t ∧ IsGreatest (Set.range h) (h t) := by
  obtain ⟨s, hs⟩ := h2
  have h3 : s = t := (h1 s).mp (IsLocalMax.deriv_eq_zero (Filter.Eventually.of_forall hs))
  subst h3
  exact ⟨(h1 s).mpr rfl ▸ (hd s).hasDerivAt, ⟨s, rfl⟩, by rintro _ ⟨x, rfl⟩; exact hs x⟩

/-- Predpostavke trditve `kviz2_vrh` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := kviz2_vrh h₂ 1 (fun t => (primer2_odvod t).differentiableAt) napaka_cas.1
  ⟨1, fun x => by rw [napaka_cas.2.2.1]; exact primer2_vrh.2.2.2 x⟩

/-- Preveri se 3: v ligi z 20 ekipami (tekma je urejen par različnih ekip: domača, gostujoča) vsaka ekipa odigra 2·19 = 38 tekem.
trditev: MAT-SS-4/mesane-maturitetne-naloge#kviz3-ekipa
besedilo: »Vsaka od $10$ novih ekip odigra več kot eno tekmo, kar $2 \cdot 19 = 38$ tekem.« -/
theorem kviz3_ekipa (e : Fin 20) :
    ((Finset.univ : Finset (Fin 20)).offDiag.filter fun t => t.1 = e ∨ t.2 = e).card = 2 * 19 ∧ 2 * 19 = 38 ∧ 38 > 1 := by
  revert e; decide +kernel

/-- Preveri se 3: tekem (urejenih parov različnih ekip) je V₂₀² = 20·19 = 380 oziroma V₁₀² = 10·9 = 90; razmerje med številom tekem
n(n − 1) in n² gre pri velikem n proti 1, zato število tekem raste približno s kvadratom števila ekip.
trditev: MAT-SS-4/mesane-maturitetne-naloge#kviz3-tekme
besedilo: »$V_{20}^2 = 20 \cdot 19 = 380$, $V_{10}^2 = 10 \cdot 9 = 90$. Število tekem raste približno s kvadratom števila ekip.« -/
theorem kviz3_tekme : (∀ n, ((Finset.univ : Finset (Fin n)).offDiag).card = Nat.descFactorial n 2) ∧
    Nat.descFactorial 20 2 = 20 * 19 ∧ 20 * 19 = 380 ∧ Nat.descFactorial 10 2 = 10 * 9 ∧ 10 * 9 = 90 ∧
    Filter.Tendsto (fun n : ℕ => (Nat.descFactorial n 2 : ℝ) / (n:ℝ) ^ 2) Filter.atTop (nhds 1) := by
  refine ⟨fun n => ?_, by decide, by norm_num, by decide, by norm_num, ?_⟩
  · rw [Finset.offDiag_card, Finset.card_univ, Fintype.card_fin]
    rcases n with _ | n
    · rfl
    · simp [Nat.descFactorial]; ring_nf; omega
  · have h : Filter.Tendsto (fun n : ℕ => 1 - 1 / (n:ℝ)) Filter.atTop (nhds 1) := by
      simpa using tendsto_one_div_atTop_nhds_zero_nat.const_sub (1:ℝ)
    refine h.congr' ?_
    filter_upwards [Filter.eventually_ge_atTop 1] with n hn
    obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hn
    have : ((m + 1 : ℕ) : ℝ) ≠ 0 := by positivity
    rw [show Nat.descFactorial (m + 1) 2 = m * (m + 1) by simp [Nat.descFactorial]]
    push_cast at this ⊢; field_simp; ring

/-- Preveri se 4: verjetnost vsaj enega zadetka je `1 − 0,3·0,3 = 1 − 0,09 = 0,91`; `0,7 + 0,7 = 1,4 > 1`
in `0,7·0,7 = 0,49` (obe).
trditev: MAT-SS-4/mesane-maturitetne-naloge#kviz4
besedilo: »Nasprotni dogodek: zgreši obe, $0{,}3 \cdot 0{,}3 = 0{,}09$. Torej $1 - 0{,}09 = 0{,}91$.« -/
theorem kviz4 :
    (0.3:ℝ) * 0.3 = 0.09 ∧ (1:ℝ) - 0.09 = 0.91 ∧ (0.7:ℝ) + 0.7 = 1.4 ∧ (1.4:ℝ) > 1 ∧
      (0.7:ℝ) * 0.7 = 0.49 := by norm_num

/-- Višina žoge iz Preveri se 5: `h(t) = −5t² + 15t`. -/
noncomputable def h₅ (t : ℝ) : ℝ := -5 * t ^ 2 + 15 * t

/-- Preveri se 5: `h'(t) = −10t + 15 = 0` da `t = 1,5 s`; `h(1,5) = −11,25 + 22,5 = 11,25 m` je največja
višina; `15·1,5 = 22,5`.
trditev: MAT-SS-4/mesane-maturitetne-naloge#kviz5
besedilo: »$h'(t) = -10t + 15 = 0$ da $t = 1{,}5\,\mathrm{s}$; $h(1{,}5) = -11{,}25 + 22{,}5 = 11{,}25\,\mathrm{m}$.« -/
theorem kviz5 :
    (∀ t, HasDerivAt h₅ (-10 * t + 15) t) ∧ (∀ t : ℝ, -10 * t + 15 = 0 ↔ t = 1.5) ∧
      h₅ 1.5 = -11.25 + 22.5 ∧ (-11.25:ℝ) + 22.5 = 11.25 ∧ (∀ t, h₅ t ≤ 11.25) ∧
      (15:ℝ) * 1.5 = 22.5 := by
  refine ⟨fun t => ?_, fun t => ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩,
    by norm_num [h₅], by norm_num, fun t => ?_, by norm_num⟩
  · unfold h₅
    exact (((hasDerivAt_pow 2 t).const_mul (-5)).add ((hasDerivAt_id' t).const_mul 15)).congr_deriv
      (by norm_num; ring)
  · unfold h₅; nlinarith [sq_nonneg (t - 1.5)]

/-! ## Blok RACUN -/

/-- RACUN: `8·7/2 = 28`, `5·3/28 = 15/28`, `−1² + 4·1 = 3`, `0,04·(0,96¹⁰ − 1)/(0,96 − 1) ≈ 0,3352`,
`0,96¹⁰ ≈ 0,6648`, `ln 0,5/ln 0,96 ≈ 16,98`.
pomozno -/
theorem racun :
    (8:ℝ) * 7 / 2 = 28 ∧ (5:ℝ) * 3 / 28 = 15 / 28 ∧ -(1:ℝ) ^ 2 + 4 * 1 = 3 ∧
      |0.04 * ((0.96:ℝ) ^ 10 - 1) / (0.96 - 1) - 0.3352| ≤ 0.00005 ∧
      |(0.96:ℝ) ^ 10 - 0.6648| ≤ 0.00005 ∧ |Real.log 0.5 / Real.log 0.96 - 16.98| ≤ 0.005 := by
  obtain ⟨q1, q2⟩ := naloga3_c_kvocient
  exact ⟨by norm_num, by norm_num, by norm_num, blizu (by norm_num) (by norm_num),
    blizu (by norm_num) (by norm_num), blizu (by linarith) (by linarith)⟩

/-! ## Primeri izpolnljivosti (izrek, uporabljen na konkretnih vrednostih) -/

/-- Predpostavke trditve `nasprotni_dogodek` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  nasprotni_dogodek (Measure.dirac true) {true} (measurableSet_singleton true)

/-- Preveri se 5: iz h'(t) = −10t + 15 = 0 dobimo čas vrha 1,5 s; višina h(1,5) = 11,25 je drugo število, zato 1,5 ni odgovor.
trditev: MAT-SS-4/mesane-maturitetne-naloge#kviz5-cas
besedilo: »$1{,}5$ je čas vrha v sekundah iz $h'(t) = -10t + 15 = 0$. Vstavi ga še v $h(t)$.« -/
theorem kviz5_cas : (∀ t, deriv h₅ t = -10 * t + 15) ∧ (∀ t : ℝ, -10 * t + 15 = 0 ↔ t = 1.5) ∧
    (∀ t, h₅ t ≤ h₅ 1.5) ∧ h₅ 1.5 = 11.25 ∧ (11.25:ℝ) ≠ 1.5 := by
  obtain ⟨h1, h2, h3, h4, h5, _⟩ := kviz5
  have h6 : h₅ 1.5 = 11.25 := by rw [h3, h4]
  exact ⟨fun t => (h1 t).deriv, h2, fun t => by rw [h6]; exact h5 t, h6, by norm_num⟩

end Evklid.Lekcije.MAT_SS_4.MesaneMaturitetneNaloge
