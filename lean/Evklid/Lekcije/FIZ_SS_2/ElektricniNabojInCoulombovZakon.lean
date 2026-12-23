/-
vir: content/lessons/FIZ-SS-2/elektricni-naboj-in-coulombov-zakon.md
sha256: 7cf952b4510932f3e3eb3cd4c4ce65e099e94906f0f04a608ef5026dda477b6a
Model: naboji (As), razdalje (m), sile (N), mase (kg) so realna števila, enote so izpuščene; cm, mm, mg in mN so faktorji.
Coulombov zakon je naravni zakon (predpostavka): `coulomb ε e₁ e₂ r` = e₁e₂/(4πε r²), računska oblika `coulombK K e₁ e₂ r`
= K·e₁e₂/r² s K = 1/(4πε) in v računih K = 9,0·10⁹ (`K9`), kot v lekciji. Sila s predznakom na premici je
`silaV K q₁ q₂ x₁ x₂` (sila na naboj q₁ v x₁ zaradi q₂ v x₂). Osnovni naboj je `e0` = 1,6·10⁻¹⁹. »≈« je dokazan z mejo pol enote
zadnjega zapisanega mesta. x/0 = 0 v Leanu: kjer je to pomembno, je predpostavljeno r ≠ 0.
Ni v Leanu: da zakon velja za resnična telesa, zgradba atoma, naelektritev ob drgnjenju, trakovi in lasje (izkustvo); meritve v
tabeli (dokazana so razmerja zapisanih števil); točkastost kroglic in prerazporeditev naboja v bližini; Coulombova tehtnica
in zgodovina; stabilnost lebdenja vstran; vektorski seštevek več sil, sila v vodi, kvarki; besedila nalog in vprašanja (podatki so v
izrekih); risbe, simulacija, odčitavanje z grafa (izid 4 mN pri 3 cm je podatek); tabela oznak na koncu.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_SS_2.ElektricniNabojInCoulombovZakon

open Real

/-- Velikost sile po Coulombovem zakonu: F = e₁e₂/(4πε₀r²). -/
noncomputable def coulomb (ε e₁ e₂ r : ℝ) : ℝ := e₁ * e₂ / (4 * π * ε * r ^ 2)

/-- Coulombov zakon s konstanto K = 1/(4πε₀): F = K·e₁e₂/r². -/
noncomputable def coulombK (K e₁ e₂ r : ℝ) : ℝ := K * (e₁ * e₂ / r ^ 2)

/-- Računska vrednost 1/(4πε₀) iz lekcije: 9,0·10⁹ N m²/(As)². -/
noncomputable def K9 : ℝ := 9.0 * 10 ^ 9

/-- Osnovni naboj 1,6·10⁻¹⁹ As. -/
noncomputable def e0 : ℝ := 1.6 * 10 ^ (-19 : ℤ)

/-- Influenčna konstanta 8,85·10⁻¹² (As)²/(N m²). -/
noncomputable def eps0 : ℝ := 8.85 * 10 ^ (-12 : ℤ)

/-- Sila na naboj q₁ v točki x₁ na premici zaradi naboja q₂ v točki x₂ (s predznakom smeri). -/
noncomputable def silaV (K q₁ q₂ x₁ x₂ : ℝ) : ℝ := K * (q₁ * q₂) * (x₁ - x₂) / |x₁ - x₂| ^ 3

/-- Obe obliki zakona se ujemata za K = 1/(4πε).
pomozno -/
theorem coulomb_eq (ε e₁ e₂ r : ℝ) : coulomb ε e₁ e₂ r = coulombK (1 / (4 * π * ε)) e₁ e₂ r := by
  simp only [coulomb, coulombK, div_eq_mul_inv, mul_inv]; ring

/-- Velikost sile s predznakom je Coulombova sila velikosti nabojev.
pomozno -/
theorem silaV_abs (K q₁ q₂ x₁ x₂ : ℝ) (hK : 0 < K) (hx : x₁ ≠ x₂) :
    |silaV K q₁ q₂ x₁ x₂| = coulombK K |q₁| |q₂| |x₁ - x₂| := by
  have h : 0 < |x₁ - x₂| := abs_pos.mpr (sub_ne_zero.mpr hx)
  rw [silaV, coulombK, abs_div, abs_mul, abs_mul, abs_mul, abs_of_pos hK, abs_pow, abs_abs]
  field_simp

/-! ## Razlaga 1 in 2: naboj -/

/-- Razlaga 1: enoimenska naboja (q₁q₂ > 0): sila na prvi naboj kaže stran od drugega (q₁ je desno od q₂ → v desno,
levo → v levo).
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#enoimenska
besedilo: »enoimenska naboja (oba $+$ ali oba $-$) se **odbijata**,« -/
theorem enoimenska (K q₁ q₂ x₁ x₂ : ℝ) (hK : 0 < K) (hx : x₁ ≠ x₂) (hq : (0 < q₁ ∧ 0 < q₂) ∨ (q₁ < 0 ∧ q₂ < 0)) :
    0 < silaV K q₁ q₂ x₁ x₂ * (x₁ - x₂) := by
  have h : 0 < |x₁ - x₂| := abs_pos.mpr (sub_ne_zero.mpr hx)
  have hp : 0 < q₁ * q₂ := by
    rcases hq with ⟨a, b⟩ | ⟨a, b⟩
    · exact mul_pos a b
    · exact mul_pos_of_neg_of_neg a b
  have h2 : 0 < (x₁ - x₂) ^ 2 := by have := sub_ne_zero.mpr hx; positivity
  have : silaV K q₁ q₂ x₁ x₂ * (x₁ - x₂) = K * (q₁ * q₂) * (x₁ - x₂) ^ 2 / |x₁ - x₂| ^ 3 := by rw [silaV]; ring
  rw [this]; positivity

example := enoimenska 1 (-1) (-1) 0 1 (by norm_num) (by norm_num) (Or.inr ⟨by norm_num, by norm_num⟩)

/-- Razlaga 1: raznoimenska naboja: sila na prvi naboj kaže proti drugemu.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#raznoimenska
besedilo: »raznoimenska naboja ($+$ in $-$) se **privlačita**.« -/
theorem raznoimenska (K q₁ q₂ x₁ x₂ : ℝ) (hK : 0 < K) (hx : x₁ ≠ x₂) (hq : (0 < q₁ ∧ q₂ < 0) ∨ (q₁ < 0 ∧ 0 < q₂)) :
    silaV K q₁ q₂ x₁ x₂ * (x₁ - x₂) < 0 := by
  have h := enoimenska K q₁ (-q₂) x₁ x₂ hK hx (by
    rcases hq with ⟨a, b⟩ | ⟨a, b⟩
    · exact Or.inl ⟨a, by linarith⟩
    · exact Or.inr ⟨a, by linarith⟩)
  have : silaV K q₁ (-q₂) x₁ x₂ = -silaV K q₁ q₂ x₁ x₂ := by simp only [silaV]; ring
  rw [this] at h; linarith

example := raznoimenska 1 1 (-1) 0 1 (by norm_num) (by norm_num) (Or.inl ⟨by norm_num, by norm_num⟩)

/-- Razlaga 2: telo s p protoni (+e₀) in n elektroni (−e₀) ima naboj N·e₀ s celim N (N = p − n).
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#celo-stevilo-nabojev
besedilo: »proton ima naboj $+e_0$, elektron $-e_0$. Vsak naboj je celo število osnovnih nabojev, $e = N e_0$.« -/
theorem celo_stevilo_nabojev (p n : ℕ) : ∃ N : ℤ, p * e0 + n * (-e0) = N * e0 :=
  ⟨p - n, by push_cast; ring⟩

/-! ## Razlaga 3: merjenje sile -/

/-- Tabela, druga vrstica: izmerjeno razmerje 0,57/2,24 je približno 1/4 (razlika pod 0,005).
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#tabela-20
besedilo: »| $20$ | $0{,}57$ | $\approx \frac{1}{4}$ |« -/
theorem tabela_20 : |(0.57 / 2.24 : ℝ) - 1 / 4| < 0.005 := by rw [abs_lt]; norm_num

/-- Tabela, tretja vrstica: izmerjeno razmerje 0,24/2,24 je približno 1/9 (razlika pod 0,005).
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#tabela-30
besedilo: »| $30$ | $0{,}24$ | $\approx \frac{1}{9}$ |« -/
theorem tabela_30 : |(0.24 / 2.24 : ℝ) - 1 / 9| < 0.005 := by rw [abs_lt]; norm_num

/-- Razlaga 3: pri n-kratni razdalji je sila n²-krat manjša, zato pri 2-kratni 4-krat, pri 3-kratni 9-krat.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#kvadrat-razdalje
besedilo: »Pri dvakratni razdalji je sila štirikrat manjša, pri trikratni devetkrat. Sila je **obratno sorazmerna s kvadratom razdalje**« -/
theorem kvadrat_razdalje (K e₁ e₂ r : ℝ) : (∀ c : ℝ, coulombK K e₁ e₂ (c * r) = coulombK K e₁ e₂ r / c ^ 2) ∧
    coulombK K e₁ e₂ (2 * r) = coulombK K e₁ e₂ r / 4 ∧ coulombK K e₁ e₂ (3 * r) = coulombK K e₁ e₂ r / 9 := by
  have h : ∀ c : ℝ, coulombK K e₁ e₂ (c * r) = coulombK K e₁ e₂ r / c ^ 2 := fun c => by
    simp only [coulombK, mul_pow, div_eq_mul_inv, mul_inv]; ring
  exact ⟨h, by rw [h]; norm_num, by rw [h]; norm_num⟩

/-- Razlaga 3: naboj ene žogice razpolovljen → pol sile, podvojen → dvakratna sila; pri 10 cm in 5,0·10⁻⁸ As ≈ 1,1 mN in
4,5 mN (F v N, 1 mN = 0,001 N).
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#polovicni-naboj
besedilo: »Ko pri $10\,\mathrm{cm}$ eni žogici tako naboj razpolovimo, izmerimo približno pol manjšo silo, $1{,}1\,\mathrm{mN}$; dvakratni naboj bi dal dvakratno silo, $4{,}5\,\mathrm{mN}$. Sila je **sorazmerna z vsakim od nabojev**« -/
theorem polovicni_naboj (K e₁ e₂ r : ℝ) :
    (∀ c : ℝ, coulombK K (c * e₁) e₂ r = c * coulombK K e₁ e₂ r ∧ coulombK K e₁ (c * e₂) r = c * coulombK K e₁ e₂ r) ∧
    |coulombK K9 (5.0 * 10 ^ (-8 : ℤ) / 2) (5.0 * 10 ^ (-8 : ℤ)) 0.10 - 1.1 * 0.001| < 0.05 * 0.001 ∧
    coulombK K9 (2 * (5.0 * 10 ^ (-8 : ℤ))) (5.0 * 10 ^ (-8 : ℤ)) 0.10 = 4.5 * 0.001 := by
  refine ⟨fun c => ⟨by simp only [coulombK]; ring, by simp only [coulombK]; ring⟩, ?_, ?_⟩
  · rw [abs_lt]; norm_num [coulombK, K9]
  · norm_num [coulombK, K9]

/-- Razlaga 3, krivulja na grafu (naboja 5,0·10⁻⁸ As): 2,25 mN pri 10 cm, ≈ 0,56 mN (natanko četrtina) pri 20 cm.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#graf-20
besedilo: »Točka z napisom F na krivulji je pri $10\,\mathrm{cm}$ in $2{,}25\,\mathrm{mN}$. V aplikaciji premakni drsnik za razdaljo na $20\,\mathrm{cm}$: točka pade na $0{,}56\,\mathrm{mN}$, na četrtino.« -/
theorem graf_20 : coulombK K9 (5.0 * 10 ^ (-8 : ℤ)) (5.0 * 10 ^ (-8 : ℤ)) 0.10 = 2.25 * 0.001 ∧
    coulombK K9 (5.0 * 10 ^ (-8 : ℤ)) (5.0 * 10 ^ (-8 : ℤ)) 0.20 = 2.25 * 0.001 / 4 ∧
    |coulombK K9 (5.0 * 10 ^ (-8 : ℤ)) (5.0 * 10 ^ (-8 : ℤ)) 0.20 - 0.56 * 0.001| < 0.005 * 0.001 := by
  refine ⟨by norm_num [coulombK, K9], by norm_num [coulombK, K9], ?_⟩
  rw [abs_lt]; norm_num [coulombK, K9]

/-- Razlaga 3, krivulja na grafu: 0,25 mN (devetina) pri 30 cm.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#graf-30
besedilo: »Pri $30\,\mathrm{cm}$ pade na $0{,}25\,\mathrm{mN}$, na devetino.« -/
theorem graf_30 : coulombK K9 (5.0 * 10 ^ (-8 : ℤ)) (5.0 * 10 ^ (-8 : ℤ)) 0.30 = 0.25 * 0.001 ∧
    (0.25 * 0.001 : ℝ) = 2.25 * 0.001 / 9 := by
  norm_num [coulombK, K9]

/-- Premisli: štirikratna razdalja, 16-krat manjša sila (splošno), 2,24/16 = 0,14.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#stirikratna-razdalja
besedilo: »Razdalja je štirikrat večja kot pri $10\,\mathrm{cm}$, zato je sila $4^2 = 16$-krat manjša: $\dfrac{2{,}24}{16} \approx 0{,}14\,\mathrm{mN}$.« -/
theorem stirikratna_razdalja (K e₁ e₂ r : ℝ) : (40 : ℝ) = 4 * 10 ∧ (4 ^ 2 : ℝ) = 16 ∧
    coulombK K e₁ e₂ (4 * r) = coulombK K e₁ e₂ r / 16 ∧ (2.24 / 16 : ℝ) = 0.14 := by
  refine ⟨by norm_num, by norm_num, ?_, by norm_num⟩
  rw [(kvadrat_razdalje K e₁ e₂ r).1]; norm_num

/-! ## Razlaga 4: Coulombov zakon -/

/-- Razlaga 4: če je sila sorazmerna z vsakim od nabojev in obratno sorazmerna s kvadratom razdalje (ugotovitvi meritev) in je
med enotskima nabojema na enotski razdalji pozitivna, obstaja konstanta ε₀ > 0, da je F = e₁e₂/(4πε₀r²).
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#coulombov-zakon
besedilo: »$$F = \frac{e_1 e_2}{4\pi\varepsilon_0 r^2}$$« -/
theorem coulombov_zakon (F : ℝ → ℝ → ℝ → ℝ) (h₁ : ∀ c a b r, F (c * a) b r = c * F a b r)
    (h₂ : ∀ c a b r, F a (c * b) r = c * F a b r) (h₃ : ∀ c a b r, c ≠ 0 → r ≠ 0 → F a b (c * r) = F a b r / c ^ 2)
    (hp : 0 < F 1 1 1) : ∃ ε : ℝ, 0 < ε ∧ ∀ e₁ e₂ r, r ≠ 0 → F e₁ e₂ r = e₁ * e₂ / (4 * π * ε * r ^ 2) := by
  have hpi := Real.pi_pos
  refine ⟨1 / (4 * π * F 1 1 1), by positivity, fun a b r hr => ?_⟩
  have e : F a b r = a * (b * (F 1 1 1 / r ^ 2)) := by
    have := h₃ r 1 1 1 hr one_ne_zero
    rw [mul_one] at this
    rw [← this, ← h₂, ← h₁, mul_one, mul_one]
  rw [e]
  field_simp

example := coulombov_zakon (fun a b r => a * b / r ^ 2) (fun _ _ _ _ => by ring) (fun _ _ _ _ => by ring)
  (fun c a b r _ _ => by simp only [mul_pow, div_eq_mul_inv, mul_inv]; ring) (by norm_num)

/-- Ostrejša meja: 1/(4πε₀) se od 9,0·10⁹ razlikuje za manj kot 0,1 %.
pomozno -/
theorem konstanta_meja : |1 / (4 * π * eps0) - 9.0 * 10 ^ 9| < 0.009 * 10 ^ 9 := by
  have h1 := Real.pi_gt_d4
  have h2 := Real.pi_lt_d4
  have he : 4 * π * eps0 = 35.4 * 10 ^ (-12 : ℤ) * π := by rw [eps0]; ring
  have hp : 0 < 35.4 * 10 ^ (-12 : ℤ) * π := by positivity
  have a : 8.991 * 10 ^ 9 < 1 / (35.4 * 10 ^ (-12 : ℤ) * π) := by
    rw [lt_div_iff₀ hp]; norm_num at h2 ⊢; linarith
  have b : 1 / (35.4 * 10 ^ (-12 : ℤ) * π) < 9.0 * 10 ^ 9 := by
    rw [div_lt_iff₀ hp]; norm_num at h1 ⊢; linarith
  rw [he, abs_lt]
  constructor <;> linarith

/-- Razlaga 4: za ε₀ = 8,85·10⁻¹² je 1/(4πε₀) ≈ 9,0·10⁹ (na zapisani mesti).
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#konstanta
besedilo: »Konstanta $\varepsilon_0 = 8{,}85 \cdot 10^{-12}\,\mathrm{(As)^2/(N\,m^2)}$ je **influenčna konstanta**. Za račun je priročno, da je $\dfrac{1}{4\pi\varepsilon_0} \approx 9{,}0 \cdot 10^9\,\mathrm{N\,m^2/(As)^2}$.« -/
theorem konstanta : |1 / (4 * π * eps0) - 9.0 * 10 ^ 9| < 0.05 * 10 ^ 9 := by
  have := konstanta_meja
  rw [abs_lt] at this ⊢
  constructor <;> linarith [this.1, this.2]

/-- Razlaga 4, prva vrstica tabele: vstavljeni podatki (5,0·10⁻⁸ As, 0,10 m) v zakon.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#preverimo-vstavi
besedilo: »$$F = 9{,}0 \cdot 10^9 \cdot \frac{5{,}0 \cdot 10^{-8} \cdot 5{,}0 \cdot 10^{-8}}{0{,}10^2}$$« -/
theorem preverimo_vstavi : coulombK K9 (5.0 * 10 ^ (-8 : ℤ)) (5.0 * 10 ^ (-8 : ℤ)) (10 * 0.01) =
    9.0 * 10 ^ 9 * ((5.0 * 10 ^ (-8 : ℤ)) * (5.0 * 10 ^ (-8 : ℤ)) / 0.10 ^ 2) := by
  norm_num [coulombK, K9]

/-- Razlaga 4: vrednost je natanko 2,25·10⁻³ N, na dve mesti 2,3·10⁻³ N; od izmerjenih 2,24 mN se razlikuje za 0,01 mN.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#preverimo-izid
besedilo: »$$F \approx 2{,}3 \cdot 10^{-3}\,\mathrm{N}$$  Iz tabele: $2{,}24\,\mathrm{mN}$, kar se s formulo ujema.« -/
theorem preverimo_izid : coulombK K9 (5.0 * 10 ^ (-8 : ℤ)) (5.0 * 10 ^ (-8 : ℤ)) 0.10 = 2.25 * 10 ^ (-3 : ℤ) ∧
    |(2.25 * 10 ^ (-3 : ℤ) : ℝ) - 2.3 * 10 ^ (-3 : ℤ)| ≤ 0.05 * 10 ^ (-3 : ℤ) ∧
    |(2.25 * 10 ^ (-3 : ℤ) : ℝ) - 2.24 * 0.001| ≤ 0.01 * 0.001 := by
  refine ⟨by norm_num [coulombK, K9], by rw [abs_le]; norm_num, by rw [abs_le]; norm_num⟩

/-- Razlaga 4: smer sile iz predznakov (produkt s smerjo od drugega naboja k prvemu).
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#smer-sile
besedilo: »Pri enoimenskih nabojih je odbojna, pri raznoimenskih privlačna« -/
theorem smer_sile (K q₁ q₂ x₁ x₂ : ℝ) (hK : 0 < K) (hx : x₁ ≠ x₂) (h₁ : q₁ ≠ 0) (h₂ : q₂ ≠ 0) :
    (0 < silaV K q₁ q₂ x₁ x₂ * (x₁ - x₂) ↔ (0 < q₁ ∧ 0 < q₂) ∨ (q₁ < 0 ∧ q₂ < 0)) ∧
    (silaV K q₁ q₂ x₁ x₂ * (x₁ - x₂) < 0 ↔ (0 < q₁ ∧ q₂ < 0) ∨ (q₁ < 0 ∧ 0 < q₂)) := by
  refine ⟨⟨fun h => ?_, enoimenska K q₁ q₂ x₁ x₂ hK hx⟩, ⟨fun h => ?_, raznoimenska K q₁ q₂ x₁ x₂ hK hx⟩⟩ <;> by_contra hc
  · have := raznoimenska K q₁ q₂ x₁ x₂ hK hx (by
      rcases lt_or_gt_of_ne h₁ with a | a <;> rcases lt_or_gt_of_ne h₂ with b | b
      · exact absurd (Or.inr ⟨a, b⟩) hc
      · exact Or.inr ⟨a, b⟩
      · exact Or.inl ⟨a, b⟩
      · exact absurd (Or.inl ⟨a, b⟩) hc)
    linarith
  · have := enoimenska K q₁ q₂ x₁ x₂ hK hx (by
      rcases lt_or_gt_of_ne h₁ with a | a <;> rcases lt_or_gt_of_ne h₂ with b | b
      · exact Or.inr ⟨a, b⟩
      · exact absurd (Or.inr ⟨a, b⟩) hc
      · exact absurd (Or.inl ⟨a, b⟩) hc
      · exact Or.inl ⟨a, b⟩)
    linarith

example := smer_sile 1 1 (-1) 0 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 4: sili na oba naboja sta nasprotni (enako veliki) za poljubna, tudi zelo različna naboja.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#tretji-newtonov
besedilo: »Na oba naboja deluje **enako velika** sila v nasprotnih smereh (tretji Newtonov zakon), tudi če je en naboj veliko večji.« -/
theorem tretji_newtonov (K q₁ q₂ x₁ x₂ : ℝ) : silaV K q₂ q₁ x₂ x₁ = -silaV K q₁ q₂ x₁ x₂ ∧
    |silaV K q₂ q₁ x₂ x₁| = |silaV K q₁ q₂ x₁ x₂| := by
  have h : silaV K q₂ q₁ x₂ x₁ = -silaV K q₁ q₂ x₁ x₂ := by
    simp only [silaV, abs_sub_comm x₂ x₁]; ring
  exact ⟨h, by rw [h, abs_neg]⟩

/-- Razlaga 4: velikost sile je Coulombova formula z velikostmi nabojev; smer določi predznak produkta nabojev.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#velikosti-v-formulo
besedilo: »V formulo vstavljamo velikosti nabojev, smer sile pa določimo iz predznakov posebej.« -/
theorem velikosti_v_formulo (K q₁ q₂ x₁ x₂ : ℝ) (hK : 0 < K) (hx : x₁ ≠ x₂) :
    |silaV K q₁ q₂ x₁ x₂| = coulombK K |q₁| |q₂| |x₁ - x₂| ∧
    silaV K q₁ q₂ x₁ x₂ * (x₁ - x₂) = q₁ * q₂ * (K * (x₁ - x₂) ^ 2 / |x₁ - x₂| ^ 3) :=
  ⟨silaV_abs K q₁ q₂ x₁ x₂ hK hx, by rw [silaV]; ring⟩

example := velikosti_v_formulo 1 1 (-1) 0 1 (by norm_num) (by norm_num)

/-- Hitro preverjanje: oba naboja podvojena, ista razdalja: sila se poveča štirikrat.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#oba-podvojena
besedilo: »(Poveča se štirikrat.)« -/
theorem oba_podvojena (K e₁ e₂ r : ℝ) : coulombK K (2 * e₁) (2 * e₂) r = 4 * coulombK K e₁ e₂ r := by
  simp only [coulombK]; ring

/-! ## Primer 1 -/

/-- Primer 1, zakon: iz naboja e₁ izhaja e₁/ε₀ silnic, ki se na razdalji r enakomerno porazdelijo po krogli s površino 4πr²
(gostota E, »Na sliki«); sila na e₂ je e₂·E.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#zakon-iz-silnic
besedilo: »$F = \dfrac{e_1 e_2}{4\pi\varepsilon_0 r^2}$« -/
theorem zakon_iz_silnic (e₁ e₂ ε r E F : ℝ) (hE : E = e₁ / ε / (4 * π * r ^ 2)) (hF : F = e₂ * E) :
    F = e₁ * e₂ / (4 * π * ε * r ^ 2) := by
  rw [hF, hE]; simp only [div_eq_mul_inv, mul_inv]; ring

example := zakon_iz_silnic 1 1 1 1 _ _ rfl rfl

/-- Primer 1, korak 2: 12,0 cm v metrih (1 cm = 0,01 m) in kvadrat.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#primer1-razdalja
besedilo: »$r = 0{,}120\,\mathrm{m}$, $r^2 = 0{,}0144\,\mathrm{m^2}$.« -/
theorem primer1_razdalja (r : ℝ) (hr : r = 12.0 * 0.01) : r = 0.120 ∧ r ^ 2 = 0.0144 := by
  subst hr; norm_num

example := primer1_razdalja 0.12 (by norm_num)

/-- Primer 1, korak 3: sila med nabojema velikosti 4,0·10⁻⁸ As na 0,120 m.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#primer1-sila
besedilo: »Vstavimo velikosti nabojev: $F = 9{,}0 \cdot 10^9 \cdot \dfrac{4{,}0 \cdot 10^{-8} \cdot 4{,}0 \cdot 10^{-8}}{0{,}0144} = 1{,}0 \cdot 10^{-3}\,\mathrm{N}$.« -/
theorem primer1_sila : coulombK K9 (4.0 * 10 ^ (-8 : ℤ)) (4.0 * 10 ^ (-8 : ℤ)) 0.120 =
      9.0 * 10 ^ 9 * ((4.0 * 10 ^ (-8 : ℤ)) * (4.0 * 10 ^ (-8 : ℤ)) / 0.0144) ∧
    (9.0 * 10 ^ 9 * ((4.0 * 10 ^ (-8 : ℤ)) * (4.0 * 10 ^ (-8 : ℤ)) / 0.0144) : ℝ) = 1.0 * 10 ^ (-3 : ℤ) := by
  norm_num [coulombK, K9]

/-- Primer 1, odgovor: naboja +4,0·10⁻⁸ in −4,0·10⁻⁸ na premici, 0,12 m narazen (drugi je desno): sila na prvega kaže proti
drugemu (v desno, pozitivna) in meri 1,0 mN.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#primer1-odgovor
besedilo: »Odgovor: žogici se privlačita s silo $1{,}0\,\mathrm{mN}$.« -/
theorem primer1_odgovor (x : ℝ) :
    silaV K9 (4.0 * 10 ^ (-8 : ℤ)) (-(4.0 * 10 ^ (-8 : ℤ))) x (x + 0.12) = 1.0 * 0.001 ∧
    silaV K9 (-(4.0 * 10 ^ (-8 : ℤ))) (4.0 * 10 ^ (-8 : ℤ)) (x + 0.12) x = -(1.0 * 0.001) := by
  have h1 : x - (x + 0.12) = -0.12 := by ring
  have h2 : x + 0.12 - x = 0.12 := by ring
  have h3 : |(-0.12 : ℝ)| = 0.12 := by rw [abs_neg, abs_of_pos (by norm_num)]
  have h4 : |(0.12 : ℝ)| = 0.12 := abs_of_pos (by norm_num)
  simp only [silaV, h1, h2, h3, h4, K9]
  norm_num

/-! ## Primer 2 -/

/-- Primer 2, obrazec: sila med nabojema +e₀ in −e₀ na razdalji r ima velikost e₀²/(4πε₀r²).
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#primer2-obrazec
besedilo: »$F_e = \dfrac{e_0^2}{4\pi\varepsilon_0 r^2}$« -/
theorem primer2_obrazec (ε q r : ℝ) (hε : 0 < ε) (hr : 0 < r) :
    |silaV (1 / (4 * π * ε)) q (-q) 0 r| = q ^ 2 / (4 * π * ε * r ^ 2) := by
  have hpi := Real.pi_pos
  rw [silaV_abs _ _ _ _ _ (by positivity) hr.ne, zero_sub, abs_neg, abs_neg, abs_of_pos hr, ← coulomb_eq, coulomb,
    abs_mul_abs_self, pow_two q]

example := primer2_obrazec 1 1 1 one_pos one_pos

/-- Primer 2, korak 1: kvadrat razdalje.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#primer2-kvadrat
besedilo: »Kvadrat razdalje: $r^2 = (5{,}3 \cdot 10^{-11})^2 = 2{,}809 \cdot 10^{-21}\,\mathrm{m^2}$.« -/
theorem primer2_kvadrat : (5.3 * 10 ^ (-11 : ℤ) : ℝ) ^ 2 = 2.809 * 10 ^ (-21 : ℤ) := by norm_num

/-- Primer 2, korak 2: električna sila na 5,3·10⁻¹¹ m.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#primer2-elektricna
besedilo: »Električna sila: $F_e = 9{,}0 \cdot 10^9 \cdot \dfrac{(1{,}6 \cdot 10^{-19})^2}{2{,}809 \cdot 10^{-21}} \approx 8{,}2 \cdot 10^{-8}\,\mathrm{N}$.« -/
theorem primer2_elektricna : coulombK K9 e0 e0 (5.3 * 10 ^ (-11 : ℤ)) =
      9.0 * 10 ^ 9 * ((1.6 * 10 ^ (-19 : ℤ)) ^ 2 / (2.809 * 10 ^ (-21 : ℤ))) ∧
    |(9.0 * 10 ^ 9 * ((1.6 * 10 ^ (-19 : ℤ)) ^ 2 / (2.809 * 10 ^ (-21 : ℤ))) : ℝ) - 8.2 * 10 ^ (-8 : ℤ)| <
      0.05 * 10 ^ (-8 : ℤ) := by
  refine ⟨by norm_num [coulombK, K9, e0], by rw [abs_lt]; norm_num⟩

/-- Gravitacijska sila G·m₁m₂/r². -/
noncomputable def gravitacija (G m₁ m₂ r : ℝ) : ℝ := G * (m₁ * m₂ / r ^ 2)

/-- Primer 2, korak 3: gravitacijska sila med elektronom in protonom.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#primer2-gravitacijska
besedilo: »Gravitacijska sila: $F_g = 6{,}67 \cdot 10^{-11} \cdot \dfrac{9{,}1 \cdot 10^{-31} \cdot 1{,}67 \cdot 10^{-27}}{2{,}809 \cdot 10^{-21}} \approx 3{,}6 \cdot 10^{-47}\,\mathrm{N}$.« -/
theorem primer2_gravitacijska :
    gravitacija (6.67 * 10 ^ (-11 : ℤ)) (9.1 * 10 ^ (-31 : ℤ)) (1.67 * 10 ^ (-27 : ℤ)) (5.3 * 10 ^ (-11 : ℤ)) =
      6.67 * 10 ^ (-11 : ℤ) * ((9.1 * 10 ^ (-31 : ℤ)) * (1.67 * 10 ^ (-27 : ℤ)) / (2.809 * 10 ^ (-21 : ℤ))) ∧
    |(6.67 * 10 ^ (-11 : ℤ) * ((9.1 * 10 ^ (-31 : ℤ)) * (1.67 * 10 ^ (-27 : ℤ)) / (2.809 * 10 ^ (-21 : ℤ))) : ℝ) -
      3.6 * 10 ^ (-47 : ℤ)| < 0.05 * 10 ^ (-47 : ℤ) := by
  refine ⟨by norm_num [gravitacija], by rw [abs_lt]; norm_num⟩

/-- Primer 2, korak 4: razmerje sil je pri vsaki razdalji r ≠ 0 enako K·e₀²/(G·m_e·m_p) ≈ 2,3·10³⁹; tudi količnik zaokroženih
sil da 2,3·10³⁹.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#primer2-razmerje
besedilo: »Razmerje: $\dfrac{F_e}{F_g} \approx \dfrac{8{,}2 \cdot 10^{-8}}{3{,}6 \cdot 10^{-47}} \approx 2{,}3 \cdot 10^{39}$. Razdalja se pri deljenju pokrajša, zato razmerje velja pri vsaki razdalji.« -/
theorem primer2_razmerje (r : ℝ) (hr : r ≠ 0) :
    |coulombK K9 e0 e0 r / gravitacija (6.67 * 10 ^ (-11 : ℤ)) (9.1 * 10 ^ (-31 : ℤ)) (1.67 * 10 ^ (-27 : ℤ)) r -
      2.3 * 10 ^ 39| < 0.05 * 10 ^ 39 ∧
    |(8.2 * 10 ^ (-8 : ℤ) / (3.6 * 10 ^ (-47 : ℤ)) : ℝ) - 2.3 * 10 ^ 39| < 0.05 * 10 ^ 39 := by
  have gen : ∀ K q G m M : ℝ, coulombK K q q r / gravitacija G m M r = K * (q * q) / (G * (m * M)) := by
    intro K q G m M
    rw [coulombK, gravitacija, ← mul_div_assoc, ← mul_div_assoc, div_div_div_cancel_right₀ (pow_ne_zero 2 hr)]
  refine ⟨?_, by rw [abs_lt]; norm_num⟩
  rw [gen, abs_lt]; norm_num [K9, e0]

example := primer2_razmerje 1 one_ne_zero

/-- Razlaga 5 in Primer 2, odgovor: sila ≈ 8,2·10⁻⁸ N, razmerje med 2,25·10³⁹ in 2,35·10³⁹.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#primer2-odgovor
besedilo: »Odgovor: električna sila je okoli $8{,}2 \cdot 10^{-8}\,\mathrm{N}$, približno $2{,}3 \cdot 10^{39}$-krat večja od gravitacijske.« -/
theorem primer2_odgovor : |coulombK K9 e0 e0 (5.3 * 10 ^ (-11 : ℤ)) - 8.2 * 10 ^ (-8 : ℤ)| < 0.05 * 10 ^ (-8 : ℤ) ∧
    |coulombK K9 e0 e0 (5.3 * 10 ^ (-11 : ℤ)) / gravitacija (6.67 * 10 ^ (-11 : ℤ)) (9.1 * 10 ^ (-31 : ℤ))
      (1.67 * 10 ^ (-27 : ℤ)) (5.3 * 10 ^ (-11 : ℤ)) - 2.3 * 10 ^ 39| < 0.05 * 10 ^ 39 :=
  ⟨by rw [primer2_elektricna.1]; exact primer2_elektricna.2, (primer2_razmerje _ (by norm_num)).1⟩

/-! ## Primer 3 -/

/-- Primer 3: ravnovesje odbojne sile in teže ↔ r² (K = 1/(4πε₀), mg ≠ 0, r ≠ 0).
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#primer3-pogoj
besedilo: »Pogoj za lebdenje (enačba): $\dfrac{e^2}{4\pi\varepsilon_0 r^2} = mg$, od tod $r^2 = \dfrac{e^2}{4\pi\varepsilon_0\, mg}$« -/
theorem primer3_pogoj (ε e m g r : ℝ) (hε : 0 < ε) (hm : 0 < m) (hg : 0 < g) (hr : r ≠ 0) :
    e ^ 2 / (4 * π * ε * r ^ 2) = m * g ↔ r ^ 2 = e ^ 2 / (4 * π * ε * (m * g)) := by
  have hpi := Real.pi_pos
  rw [div_eq_iff (by positivity), eq_div_iff (by positivity)]
  constructor <;> intro h <;> linarith

example := primer3_pogoj 1 1 1 1 1 one_pos one_pos one_pos one_ne_zero

/-- Primer 3, korak 1: 1 mg = 10⁻⁶ kg.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#primer3-masa
besedilo: »$m = 0{,}30\,\mathrm{mg} = 3{,}0 \cdot 10^{-7}\,\mathrm{kg}$.« -/
theorem primer3_masa (mg : ℝ) (h : mg = 10 ^ (-6 : ℤ)) : 0.30 * mg = 3.0 * 10 ^ (-7 : ℤ) := by subst h; norm_num

example := primer3_masa _ rfl

/-- Primer 3, korak 2: teža.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#primer3-teza
besedilo: »Teža zgornje kroglice: $F_g = mg = 3{,}0 \cdot 10^{-7} \cdot 9{,}8 = 2{,}94 \cdot 10^{-6}\,\mathrm{N}$.« -/
theorem primer3_teza (m g : ℝ) (hm : m = 0.30 * 10 ^ (-6 : ℤ)) (hg : g = 9.8) :
    m * g = 3.0 * 10 ^ (-7 : ℤ) * 9.8 ∧ (3.0 * 10 ^ (-7 : ℤ) * 9.8 : ℝ) = 2.94 * 10 ^ (-6 : ℤ) := by
  subst hm hg; norm_num

example := primer3_teza _ _ rfl rfl

/-- Primer 3, korak 4: iz ravnovesja K·e²/r² = mg je r² ≈ 1,22·10⁻⁴.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#primer3-kvadrat
besedilo: »Iz pogoja izrazimo $r^2$: $r^2 = \dfrac{9{,}0 \cdot 10^9 \cdot (2{,}0 \cdot 10^{-10})^2}{2{,}94 \cdot 10^{-6}} \approx 1{,}22 \cdot 10^{-4}\,\mathrm{m^2}$.« -/
theorem primer3_kvadrat (r : ℝ) (hr : 0 < r)
    (h : coulombK K9 (2.0 * 10 ^ (-10 : ℤ)) (2.0 * 10 ^ (-10 : ℤ)) r = 2.94 * 10 ^ (-6 : ℤ)) :
    r ^ 2 = 9.0 * 10 ^ 9 * (2.0 * 10 ^ (-10 : ℤ)) ^ 2 / (2.94 * 10 ^ (-6 : ℤ)) ∧
    |(9.0 * 10 ^ 9 * (2.0 * 10 ^ (-10 : ℤ)) ^ 2 / (2.94 * 10 ^ (-6 : ℤ)) : ℝ) - 1.22 * 10 ^ (-4 : ℤ)| <
      0.005 * 10 ^ (-4 : ℤ) := by
  refine ⟨?_, by rw [abs_lt]; norm_num⟩
  rw [coulombK, K9, ← mul_div_assoc, div_eq_iff (by positivity)] at h
  rw [eq_div_iff (by norm_num)]
  linarith

/-- Lega ravnovesja za naboj q (v enotah 10⁻¹⁰ As) in težo 2,94·10⁻⁶ N.
pomozno -/
theorem ravnovesje (q r : ℝ) (hr : 0 < r)
    (h : coulombK K9 (q * 10 ^ (-10 : ℤ)) (q * 10 ^ (-10 : ℤ)) r = 2.94 * 10 ^ (-6 : ℤ)) :
    (100 * r) ^ 2 = 90 * q ^ 2 / 294 := by
  rw [coulombK, K9, ← mul_div_assoc, div_eq_iff (by positivity)] at h
  norm_num at h ⊢
  linarith

/-- Ravnovesna razdalja za naboj q ≥ 0 res obstaja: r = q·√(90/294)/100.
pomozno -/
theorem ravnovesje_obstaja (q : ℝ) (hq : 0 < q) :
    coulombK K9 (q * 10 ^ (-10 : ℤ)) (q * 10 ^ (-10 : ℤ)) (q * √(90 / 294) / 100) = 2.94 * 10 ^ (-6 : ℤ) := by
  have hs : √(90 / 294 : ℝ) ^ 2 = 90 / 294 := Real.sq_sqrt (by norm_num)
  have : (q * √(90 / 294) / 100) ^ 2 = q ^ 2 * (90 / 294) / 10000 := by rw [div_pow, mul_pow, hs]; norm_num
  rw [coulombK, this, K9]
  field_simp
  norm_num

/-- Meje za razdaljo iz kvadrata.
pomozno -/
theorem meje {x c d : ℝ} (hx : 0 < x) (hd : 0 < d) (h1 : (c - d) ^ 2 < x ^ 2) (h2 : x ^ 2 < (c + d) ^ 2) (hc : d < c) :
    |x - c| < d := by
  rw [abs_lt]
  exact ⟨by linarith [lt_of_pow_lt_pow_left₀ 2 hx.le h1], by linarith [lt_of_pow_lt_pow_left₀ 2 (by linarith) h2]⟩

example := primer3_kvadrat (2.0 * √(90 / 294) / 100) (by positivity) (ravnovesje_obstaja 2.0 (by norm_num))

/-- Primer 3, korak 5: r ≈ 0,011 m.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#primer3-koren
besedilo: »Korenimo: $r \approx 0{,}011\,\mathrm{m}$.« -/
theorem primer3_koren (r : ℝ) (hr : 0 < r)
    (h : coulombK K9 (2.0 * 10 ^ (-10 : ℤ)) (2.0 * 10 ^ (-10 : ℤ)) r = 2.94 * 10 ^ (-6 : ℤ)) : |r - 0.011| < 0.0005 := by
  have := ravnovesje 2.0 r hr h
  refine meje hr (by norm_num) ?_ ?_ (by norm_num) <;> norm_num at this ⊢ <;> nlinarith

example := primer3_koren (2.0 * √(90 / 294) / 100) (by positivity) (ravnovesje_obstaja 2.0 (by norm_num))

/-- Primer 3, odgovor: 100·r ≈ 1,1 (v cm).
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#primer3-odgovor
besedilo: »Odgovor: središče zgornje kroglice lebdi približno $1{,}1\,\mathrm{cm}$ nad središčem spodnje.« -/
theorem primer3_odgovor (r : ℝ) (hr : 0 < r)
    (h : coulombK K9 (2.0 * 10 ^ (-10 : ℤ)) (2.0 * 10 ^ (-10 : ℤ)) r = 2.94 * 10 ^ (-6 : ℤ)) : |100 * r - 1.1| < 0.05 := by
  have := ravnovesje 2.0 r hr h
  refine meje (by positivity) (by norm_num) ?_ ?_ (by norm_num) <;> rw [this] <;> norm_num

example := primer3_odgovor (2.0 * √(90 / 294) / 100) (by positivity) (ravnovesje_obstaja 2.0 (by norm_num))

/-- Primer 3, graf: ravnovesje pri 1,11 cm; bliže je električna sila večja od teže, dlje manjša.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#primer3-graf
besedilo: »Kroglica lebdi tam, kjer se črti sekata, pri $1{,}11\,\mathrm{cm}$. Bližje bi jo električna sila potisnila navzgor, višje bi jo teža povlekla nazaj.« -/
theorem primer3_graf (r : ℝ) (hr : 0 < r)
    (h : coulombK K9 (2.0 * 10 ^ (-10 : ℤ)) (2.0 * 10 ^ (-10 : ℤ)) r = 2.94 * 10 ^ (-6 : ℤ)) :
    |100 * r - 1.11| < 0.005 ∧ (∀ s, 0 < s → s < r →
      2.94 * 10 ^ (-6 : ℤ) < coulombK K9 (2.0 * 10 ^ (-10 : ℤ)) (2.0 * 10 ^ (-10 : ℤ)) s) ∧
    (∀ s, r < s → coulombK K9 (2.0 * 10 ^ (-10 : ℤ)) (2.0 * 10 ^ (-10 : ℤ)) s < 2.94 * 10 ^ (-6 : ℤ)) := by
  refine ⟨?_, fun s hs hsr => ?_, fun s hsr => ?_⟩
  · have := ravnovesje 2.0 r hr h
    refine meje (by positivity) (by norm_num) ?_ ?_ (by norm_num) <;> rw [this] <;> norm_num
  · rw [← h, coulombK, coulombK]
    have : s ^ 2 < r ^ 2 := pow_lt_pow_left₀ hsr hs.le two_ne_zero
    have hK : 0 < K9 := by norm_num [K9]
    gcongr
  · rw [← h, coulombK, coulombK]
    have : r ^ 2 < s ^ 2 := pow_lt_pow_left₀ hsr hr.le two_ne_zero
    have hK : 0 < K9 := by norm_num [K9]
    gcongr

example := (primer3_graf (2.0 * √(90 / 294) / 100) (by positivity) (ravnovesje_obstaja 2.0 (by norm_num))).2.1
  (√(90 / 294) / 100) (by positivity) (by have : 0 < √(90 / 294 : ℝ) := by positivity
                                          linarith)

/-- Primer 3, graf: naboj 4,0·10⁻¹⁰ As → 2,21 cm, natanko dvakrat višje kot pri 2,0·10⁻¹⁰ As; 1,5·10⁻¹⁰ As → 0,83 cm.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#primer3-dvojni-naboj
besedilo: »podvoji naboj na $4{,}0 \cdot 10^{-10}\,\mathrm{As}$: presečišče se pomakne na $2{,}21\,\mathrm{cm}$, dvakrat višje. Pri najmanjšem naboju, $1{,}5 \cdot 10^{-10}\,\mathrm{As}$, je presečišče pri $0{,}83\,\mathrm{cm}$« -/
theorem primer3_dvojni_naboj (r r₂ r₃ : ℝ) (hr : 0 < r) (hr₂ : 0 < r₂) (hr₃ : 0 < r₃)
    (h : coulombK K9 (2.0 * 10 ^ (-10 : ℤ)) (2.0 * 10 ^ (-10 : ℤ)) r = 2.94 * 10 ^ (-6 : ℤ))
    (h₂ : coulombK K9 (4.0 * 10 ^ (-10 : ℤ)) (4.0 * 10 ^ (-10 : ℤ)) r₂ = 2.94 * 10 ^ (-6 : ℤ))
    (h₃ : coulombK K9 (1.5 * 10 ^ (-10 : ℤ)) (1.5 * 10 ^ (-10 : ℤ)) r₃ = 2.94 * 10 ^ (-6 : ℤ)) :
    |100 * r₂ - 2.21| < 0.005 ∧ r₂ = 2 * r ∧ |100 * r₃ - 0.83| < 0.005 := by
  have e := ravnovesje 2.0 r hr h
  have e2 := ravnovesje 4.0 r₂ hr₂ h₂
  have e3 := ravnovesje 1.5 r₃ hr₃ h₃
  refine ⟨?_, ?_, ?_⟩
  · refine meje (by positivity) (by norm_num) ?_ ?_ (by norm_num) <;> rw [e2] <;> norm_num
  · refine (pow_left_inj₀ hr₂.le (by positivity) two_ne_zero).mp ?_
    norm_num at e e2 ⊢
    nlinarith
  · refine meje (by positivity) (by norm_num) ?_ ?_ (by norm_num) <;> rw [e3] <;> norm_num

example := primer3_dvojni_naboj (2.0 * √(90 / 294) / 100) (4.0 * √(90 / 294) / 100) (1.5 * √(90 / 294) / 100)
  (by positivity) (by positivity) (by positivity) (ravnovesje_obstaja 2.0 (by norm_num))
  (ravnovesje_obstaja 4.0 (by norm_num)) (ravnovesje_obstaja 1.5 (by norm_num))

/-- Primer 3, graf: če naboj in razdaljo povečamo za isti faktor c ≠ 0, ostane sila enaka (splošno).
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#primer3-zakaj
besedilo: »Sila raste z $e^2$ in pada z $r^2$, zato se ujemata, ko se $r$ poveča toliko kot $e$.« -/
theorem primer3_zakaj (K e r c : ℝ) (hc : c ≠ 0) : coulombK K (c * e) (c * e) r = c ^ 2 * coulombK K e e r ∧
    coulombK K e e (c * r) = coulombK K e e r / c ^ 2 ∧ coulombK K (c * e) (c * e) (c * r) = coulombK K e e r := by
  have h1 : ∀ r, coulombK K (c * e) (c * e) r = c ^ 2 * coulombK K e e r := fun r => by simp only [coulombK]; ring
  refine ⟨h1 r, (kvadrat_razdalje K e e r).1 c, ?_⟩
  rw [h1, (kvadrat_razdalje K e e r).1 c, mul_div_cancel₀ _ (pow_ne_zero 2 hc)]

example := primer3_zakaj 1 1 1 2 two_ne_zero

/-! ## Primer 4 -/

/-- Primer 4, zakon: F je sorazmerna z e₁ in obratno sorazmerna z r² (poljubna faktorja).
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#primer4-sorazmernost
besedilo: »$F = \dfrac{e_1 e_2}{4\pi\varepsilon_0 r^2}$: $F$ je sorazmerna z $e_1$ in obratno sorazmerna z $r^2$« -/
theorem primer4_sorazmernost (ε e₁ e₂ r c : ℝ) : coulomb ε (c * e₁) e₂ r = c * coulomb ε e₁ e₂ r ∧
    coulomb ε e₁ e₂ (c * r) = coulomb ε e₁ e₂ r / c ^ 2 := by
  constructor <;> simp only [coulomb, mul_pow, div_eq_mul_inv, mul_inv] <;> ring

/-- Primer 4, korak 1.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#primer4-naboj
besedilo: »Podvojeni naboj podvoji silo (faktor $2$).« -/
theorem primer4_naboj (K e₁ e₂ r : ℝ) : coulombK K (2 * e₁) e₂ r = 2 * coulombK K e₁ e₂ r :=
  ((polovicni_naboj K e₁ e₂ r).1 2).1

/-- Primer 4, korak 2: 24 cm = 2·12 cm, r² štirikrat večji, sila štirikrat manjša.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#primer4-razdalja
besedilo: »Razdalja je dvakrat večja, $r^2$ je zato štirikrat večji, sila štirikrat manjša (faktor $\frac{1}{4}$).« -/
theorem primer4_razdalja (K e₁ e₂ r : ℝ) : (24 : ℝ) = 2 * 12 ∧ (2 * r) ^ 2 = 4 * r ^ 2 ∧
    coulombK K e₁ e₂ (2 * r) = 1 / 4 * coulombK K e₁ e₂ r :=
  ⟨by norm_num, by ring, by rw [(kvadrat_razdalje K e₁ e₂ r).2.1]; ring⟩

/-- Primer 4, rešitev: iz sile 1,0 mN pri r dobimo pri dvojnem naboju in dvojni razdalji 0,50 mN, v katerih koli enotah razdalje.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#primer4-resitev
besedilo: »$F' = 1{,}0\,\mathrm{mN} \cdot 2 \cdot \dfrac{1}{4} = 0{,}50\,\mathrm{mN}$. Pretvarjati v metre ni bilo treba, ker smo primerjali razmerja.« -/
theorem primer4_resitev (K e₁ e₂ r : ℝ) (h : coulombK K e₁ e₂ r = 1.0) :
    coulombK K (2 * e₁) e₂ (2 * r) = 1.0 * 2 * (1 / 4) ∧ (1.0 * 2 * (1 / 4) : ℝ) = 0.50 := by
  rw [primer4_naboj, (primer4_razdalja K e₁ e₂ r).2.2, h]; norm_num

example := primer4_resitev 1 1 1 1 (by norm_num [coulombK])

/-! ## Pogoste napake -/

/-- Pogosta napaka: pri dvakratni razdalji sila ni pol manjša (F ≠ 0), ampak četrtina, pri trikratni devetina.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#brez-kvadrata
besedilo: »Kdor misli, da je pri dvakratni razdalji sila pol manjša, je pozabil na $r^2$. Sila pade na četrtino, pri trikratni razdalji na devetino.« -/
theorem brez_kvadrata (K e₁ e₂ r : ℝ) (h : coulombK K e₁ e₂ r ≠ 0) :
    coulombK K e₁ e₂ (2 * r) ≠ coulombK K e₁ e₂ r / 2 ∧ coulombK K e₁ e₂ (2 * r) = coulombK K e₁ e₂ r / 4 ∧
      coulombK K e₁ e₂ (3 * r) = coulombK K e₁ e₂ r / 9 := by
  obtain ⟨-, a, b⟩ := kvadrat_razdalje K e₁ e₂ r
  refine ⟨fun hc => h ?_, a, b⟩
  rw [a] at hc; linarith

example := brez_kvadrata 1 1 1 1 (by norm_num [coulombK])

/-- Pogosta napaka: r = 12 namesto 0,12 da 10 000-krat manjšo silo (za vsaka naboja in K).
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#centimetri
besedilo: »Če vstaviš $r = 12$ namesto $0{,}12\,\mathrm{m}$, dobiš $10\,000$-krat premajhno silo, ker se razdalja kvadrira.« -/
theorem centimetri (K e₁ e₂ : ℝ) : coulombK K e₁ e₂ 0.12 = 10000 * coulombK K e₁ e₂ 12 := by
  have : (12 : ℝ) = 100 * 0.12 := by norm_num
  rw [this, (kvadrat_razdalje K e₁ e₂ 0.12).1]; ring

/-- Pogosta napaka: z nabojem −4,0·10⁻⁸ v formuli (drugi 4,0·10⁻⁸, r ≠ 0) je rezultat negativen, velikost pa ista.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#predznak-v-formuli
besedilo: »Če vstaviš $-4{,}0 \cdot 10^{-8}$, dobiš negativno »silo«« -/
theorem predznak_v_formuli (r : ℝ) (hr : r ≠ 0) :
    coulombK K9 (4.0 * 10 ^ (-8 : ℤ)) (-(4.0 * 10 ^ (-8 : ℤ))) r < 0 ∧
    |coulombK K9 (4.0 * 10 ^ (-8 : ℤ)) (-(4.0 * 10 ^ (-8 : ℤ))) r| =
      coulombK K9 (4.0 * 10 ^ (-8 : ℤ)) (4.0 * 10 ^ (-8 : ℤ)) r := by
  have hp : 0 < coulombK K9 (4.0 * 10 ^ (-8 : ℤ)) (4.0 * 10 ^ (-8 : ℤ)) r := by
    have hq : (0 : ℝ) < 4.0 * 10 ^ (-8 : ℤ) := by norm_num
    have hK : 0 < K9 := by norm_num [K9]
    exact mul_pos hK (div_pos (mul_pos hq hq) (by positivity))
  have hn : coulombK K9 (4.0 * 10 ^ (-8 : ℤ)) (-(4.0 * 10 ^ (-8 : ℤ))) r =
      -coulombK K9 (4.0 * 10 ^ (-8 : ℤ)) (4.0 * 10 ^ (-8 : ℤ)) r := by
    rw [coulombK, coulombK, mul_neg, neg_div, mul_neg]
  rw [hn, abs_neg, abs_of_pos hp]
  exact ⟨by linarith, rfl⟩

example := predznak_v_formuli 0.12 (by norm_num)

/-- Pogosta napaka: skupni naboj se ohrani; prej nevtralni telesi (0 + 0) imata po drgnjenju nasprotna naboja.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#drgnjenje
besedilo: »Telesi dobita enako velika naboja nasprotnih predznakov, skupni naboj ostane nič.« -/
theorem drgnjenje (a₁ a₂ b₁ b₂ : ℝ) (ha₁ : a₁ = 0) (ha₂ : a₂ = 0) (h : b₁ + b₂ = a₁ + a₂) :
    b₂ = -b₁ ∧ |b₂| = |b₁| ∧ b₁ + b₂ = 0 := by
  have : b₂ = -b₁ := by linarith
  exact ⟨this, by rw [this, abs_neg], by linarith⟩

example := drgnjenje 0 0 1 (-1) rfl rfl (by norm_num)

/-! ## Povzetek -/

/-- Povzetek: N elektronov (naboj −e₀) preide z enega telesa na drugo: prvo dobi N·e₀, drugo −N·e₀, skupni naboj je enak.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#povzetek-ohranitev
besedilo: »Naboj se ohranja; ob drgnjenju se elektroni le prenesejo.« -/
theorem povzetek_ohranitev (p₁ n₁ p₂ n₂ N : ℤ) (Q : ℤ → ℤ → ℝ) (hQ : ∀ p n, Q p n = p * e0 + n * (-e0)) :
    Q p₁ (n₁ - N) = Q p₁ n₁ + N * e0 ∧ Q p₂ (n₂ + N) = Q p₂ n₂ - N * e0 ∧
      Q p₁ (n₁ - N) + Q p₂ (n₂ + N) = Q p₁ n₁ + Q p₂ n₂ := by
  simp only [hQ]; push_cast
  refine ⟨by ring, by ring, by ring⟩

example := povzetek_ohranitev 5 5 5 5 1 (fun p n => p * e0 + n * (-e0)) (fun _ _ => rfl)

/-- Povzetek: zakon z 1/(4πε₀) ≈ 9,0·10⁹; za vse pozitivne naboje se izida razlikujeta za manj kot 0,1 %.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#povzetek-zakon
besedilo: »Coulombov zakon: $F = \dfrac{e_1 e_2}{4\pi\varepsilon_0 r^2}$, $\dfrac{1}{4\pi\varepsilon_0} \approx 9{,}0 \cdot 10^9\,\mathrm{N\,m^2/(As)^2}$, $r$ v metrih.« -/
theorem povzetek_zakon (e₁ e₂ r : ℝ) (h₁ : 0 < e₁) (h₂ : 0 < e₂) (hr : 0 < r) :
    |1 / (4 * π * eps0) - 9.0 * 10 ^ 9| < 0.05 * 10 ^ 9 ∧
    |coulomb eps0 e₁ e₂ r - coulombK K9 e₁ e₂ r| < 0.001 * coulombK K9 e₁ e₂ r := by
  refine ⟨konstanta, ?_⟩
  have hx : 0 < e₁ * e₂ / r ^ 2 := by positivity
  have hk : |1 / (4 * π * eps0) - K9| < 0.001 * K9 := by
    have := konstanta_meja
    rw [K9]; linarith
  rw [coulomb_eq, coulombK, coulombK, ← sub_mul, abs_mul, abs_of_pos hx, ← mul_assoc]
  exact mul_lt_mul_of_pos_right hk hx

example := povzetek_zakon 1 1 1 one_pos one_pos one_pos

/-- Povzetek: razdalja in naboj.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#povzetek-razmerja
besedilo: »Dvakrat večja razdalja da štirikrat manjšo silo; dvakrat večji naboj dvakrat večjo silo.« -/
theorem povzetek_razmerja (K e₁ e₂ r : ℝ) : coulombK K e₁ e₂ (2 * r) = coulombK K e₁ e₂ r / 4 ∧
    coulombK K (2 * e₁) e₂ r = 2 * coulombK K e₁ e₂ r ∧ coulombK K e₁ (2 * e₂) r = 2 * coulombK K e₁ e₂ r :=
  ⟨(kvadrat_razdalje K e₁ e₂ r).2.1, (polovicni_naboj K e₁ e₂ r).1 2⟩

/-! ## Na sliki, Bolj natančno -/

/-- Na sliki: osem črt na obsegu 2πr in na obsegu 2π(2r) = 4πr: na zunanji krožnici je gostota pol manjša.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#crte-v-ravnini
besedilo: »Na notranji krožnici je osem črt razporejenih po obsegu $2\pi r$, na zunanji po obsegu $4\pi r$, zato so tam dvakrat redkejše.« -/
theorem crte_v_ravnini (r : ℝ) : 2 * π * (2 * r) = 4 * π * r ∧ 8 / (4 * π * r) = 8 / (2 * π * r) / 2 := by
  refine ⟨by ring, ?_⟩
  rw [div_div]; congr 1; ring

/-- Na sliki: krogla s polmerom 2r ima štirikrat večjo površino 4π(2r)², zato je gostota n črt četrtina.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#crte-v-prostoru
besedilo: »Krogla s polmerom $2r$ ima štirikrat večjo površino kot krogla s polmerom $r$, zato pride na vsak kvadratni centimeter le četrtina črt.« -/
theorem crte_v_prostoru (n r : ℝ) : 4 * π * (2 * r) ^ 2 = 4 * (4 * π * r ^ 2) ∧
    n / (4 * π * (2 * r) ^ 2) = 1 / 4 * (n / (4 * π * r ^ 2)) := by
  have h : 4 * π * (2 * r) ^ 2 = 4 * (4 * π * r ^ 2) := by ring
  refine ⟨h, ?_⟩
  rw [h, mul_comm (4 : ℝ) (4 * π * r ^ 2), ← div_div]; ring

/-- Bolj natančno: dva naboja 1 As na 1 m: 9·10⁹ N; to je teža mase F/g (g = 9,8), ki je med 0,9 in 1 milijonom ton.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#velikost-enote
besedilo: »Dve telesi s tem nabojem bi se na razdalji $1\,\mathrm{m}$ odbijali s silo okoli $9 \cdot 10^9\,\mathrm{N}$, kar je teža skoraj milijona ton.« -/
theorem velikost_enote : coulombK K9 1 1 1 = 9 * 10 ^ 9 ∧
    ∀ m : ℝ, m * 9.8 = coulombK K9 1 1 1 → 0.9 * 10 ^ 6 < m / 1000 ∧ m / 1000 < 1 * 10 ^ 6 := by
  have h : coulombK K9 1 1 1 = 9 * 10 ^ 9 := by norm_num [coulombK, K9]
  refine ⟨h, fun m hm => ?_⟩
  rw [h] at hm
  constructor <;> linarith

example := velikost_enote.2 (9 * 10 ^ 9 / 9.8) (by norm_num [coulombK, K9])

/-! ## Preveri se -/

/-- Kviz: 0,8·10⁻¹⁹ As je pol osnovnega naboja in ni celi mnogokratnik e₀.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#kviz-pol-naboja
besedilo: »To je pol osnovnega naboja. Vsak naboj je celo število osnovnih nabojev $1{,}6 \cdot 10^{-19}\,\mathrm{As}$.« -/
theorem kviz_pol_naboja : (0.8 * 10 ^ (-19 : ℤ) : ℝ) = e0 / 2 ∧ ¬ ∃ N : ℤ, (0.8 * 10 ^ (-19 : ℤ) : ℝ) = N * e0 := by
  refine ⟨by norm_num [e0], ?_⟩
  rintro ⟨N, h⟩
  have h' : (2 * N : ℝ) = 1 := by norm_num [e0] at h; linarith
  have : 2 * N = 1 := by exact_mod_cast h'
  omega

/-- Kviz: oba naboja in razdalja podvojeni: sila enaka.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#kviz-oba-in-razdalja
besedilo: »Zmnožek nabojev se poveča $2 \cdot 2 = 4$-krat, $r^2$ pa tudi $4$-krat, zato se sila ne spremeni.« -/
theorem kviz_oba_in_razdalja (K e₁ e₂ r : ℝ) : 2 * e₁ * (2 * e₂) = 4 * (e₁ * e₂) ∧ (2 * r) ^ 2 = 4 * r ^ 2 ∧
    coulombK K (2 * e₁) (2 * e₂) (2 * r) = coulombK K e₁ e₂ r := by
  refine ⟨by ring, by ring, ?_⟩
  rw [oba_podvojena, (kvadrat_razdalje K e₁ e₂ r).2.1]; ring

/-- Kviz (razvrsti pare): sile v primerjavi s parom e, e na r in njihov vrstni red.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#kviz-razvrsti
besedilo: »V primerjavi s parom $e$, $e$ na razdalji $r$ so sile: $9$; $4$; $\frac{16}{9} \approx 1{,}78$ in $\frac{1}{9}$.« -/
theorem kviz_razvrsti (K e r F : ℝ) (hF : F = coulombK K e e r) :
    coulombK K (3 * e) (3 * e) r = 9 * F ∧ coulombK K (4 * e) e r = 4 * F ∧
    coulombK K (4 * e) (4 * e) (3 * r) = 16 / 9 * F ∧ coulombK K e e (3 * r) = 1 / 9 * F ∧
    |(16 / 9 : ℝ) - 1.78| < 0.005 ∧ (9 : ℝ) > 4 ∧ (4 : ℝ) > 16 / 9 ∧ (16 / 9 : ℝ) > 1 / 9 := by
  subst hF
  refine ⟨by simp only [coulombK]; ring, by simp only [coulombK]; ring, ?_, ?_, by rw [abs_lt]; norm_num, by norm_num,
    by norm_num, by norm_num⟩
  · rw [(kvadrat_razdalje K _ _ r).2.2]; simp only [coulombK]; ring
  · rw [(kvadrat_razdalje K _ _ r).2.2]; ring

example := kviz_razvrsti 1 1 1 _ rfl

/-- Kviz (balon), rešitev: N·(−e₀) = −4,8·10⁻⁸ ↔ N = 3,0·10¹¹.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#kviz-balon
besedilo: »$N = \dfrac{4{,}8 \cdot 10^{-8}}{1{,}6 \cdot 10^{-19}} = 3{,}0 \cdot 10^{11}$ elektronov.« -/
theorem kviz_balon (N : ℝ) : (N * (-e0) = -(4.8 * 10 ^ (-8 : ℤ)) ↔ N = 4.8 * 10 ^ (-8 : ℤ) / (1.6 * 10 ^ (-19 : ℤ))) ∧
    (4.8 * 10 ^ (-8 : ℤ) / (1.6 * 10 ^ (-19 : ℤ)) : ℝ) = 3.0 * 10 ^ 11 := by
  refine ⟨?_, by norm_num⟩
  rw [eq_div_iff (by norm_num), e0]
  constructor <;> intro h <;> linarith

/-- Kviz (balon), napačni odgovor 3,3·10⁻¹²: obratni količnik e₀/e.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#kviz-balon-obratno
besedilo: »Delil si v napačni smeri: $N = \dfrac{e}{e_0}$, naboj balona deliš z osnovnim nabojem.« -/
theorem kviz_balon_obratno : |e0 / (4.8 * 10 ^ (-8 : ℤ)) - 3.3 * 10 ^ (-12 : ℤ)| < 0.05 * 10 ^ (-12 : ℤ) ∧
    e0 / (4.8 * 10 ^ (-8 : ℤ)) ≠ 4.8 * 10 ^ (-8 : ℤ) / e0 := by
  refine ⟨by rw [abs_lt]; norm_num [e0], by norm_num [e0]⟩

/-- Kviz (balon), napačni odgovor 7,7·10⁻²⁷: zmnožek.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#kviz-balon-zmnozek
besedilo: »Naboja si zmnožil. Število elektronov dobiš z deljenjem $N = \dfrac{e}{e_0}$.« -/
theorem kviz_balon_zmnozek : |(4.8 * 10 ^ (-8 : ℤ)) * e0 - 7.7 * 10 ^ (-27 : ℤ)| < 0.05 * 10 ^ (-27 : ℤ) ∧
    (4.8 * 10 ^ (-8 : ℤ)) * e0 ≠ 4.8 * 10 ^ (-8 : ℤ) / e0 := by
  refine ⟨by rw [abs_lt]; norm_num [e0], by norm_num [e0]⟩

/-- Kviz (sila 0,90 N), rešitev; naboja +2,0·10⁻⁶ in −2,0·10⁻⁶ se privlačita (sila na levega kaže v desno, k drugemu).
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#kviz-sila
besedilo: »$F = 9{,}0 \cdot 10^9 \cdot \dfrac{2{,}0 \cdot 10^{-6} \cdot 2{,}0 \cdot 10^{-6}}{0{,}20^2} = 0{,}90\,\mathrm{N}$. Naboja sta raznoimenska, zato je sila privlačna.« -/
theorem kviz_sila : coulombK K9 (2.0 * 10 ^ (-6 : ℤ)) (2.0 * 10 ^ (-6 : ℤ)) (20 * 0.01) =
      9.0 * 10 ^ 9 * ((2.0 * 10 ^ (-6 : ℤ)) * (2.0 * 10 ^ (-6 : ℤ)) / 0.20 ^ 2) ∧
    (9.0 * 10 ^ 9 * ((2.0 * 10 ^ (-6 : ℤ)) * (2.0 * 10 ^ (-6 : ℤ)) / 0.20 ^ 2) : ℝ) = 0.90 ∧
    silaV K9 (2.0 * 10 ^ (-6 : ℤ)) (-(2.0 * 10 ^ (-6 : ℤ))) 0 0.20 * (0 - 0.20) < 0 := by
  refine ⟨by norm_num [coulombK, K9], by norm_num, ?_⟩
  exact raznoimenska _ _ _ _ _ (by norm_num [K9]) (by norm_num) (Or.inl ⟨by norm_num, by norm_num⟩)

/-- Kviz (sila), napačni odgovor −0,90: z vstavljenim predznakom.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#kviz-sila-predznak
besedilo: »Vstavil si predznak naboja. Velikost sile je pozitivna« -/
theorem kviz_sila_predznak : coulombK K9 (2.0 * 10 ^ (-6 : ℤ)) (-(2.0 * 10 ^ (-6 : ℤ))) 0.20 = -0.90 ∧
    0 < coulombK K9 (2.0 * 10 ^ (-6 : ℤ)) (2.0 * 10 ^ (-6 : ℤ)) 0.20 := by norm_num [coulombK, K9]

/-- Kviz (sila), napačni odgovor 0,18: deljenje z r namesto z r².
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#kviz-sila-brez-kvadrata
besedilo: »Razdalje nisi kvadriral. V imenovalcu je $r^2$.« -/
theorem kviz_sila_brez_kvadrata : K9 * ((2.0 * 10 ^ (-6 : ℤ)) * (2.0 * 10 ^ (-6 : ℤ)) / 0.20) = 0.18 ∧
    coulombK K9 (2.0 * 10 ^ (-6 : ℤ)) (2.0 * 10 ^ (-6 : ℤ)) 0.20 ≠ 0.18 := by norm_num [coulombK, K9]

/-- Kviz (sila), napačni odgovor 9·10⁻⁵: r = 20 namesto 0,20.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#kviz-sila-centimetri
besedilo: »Vstavil si $r = 20$ namesto $0{,}20\,\mathrm{m}$.« -/
theorem kviz_sila_centimetri : coulombK K9 (2.0 * 10 ^ (-6 : ℤ)) (2.0 * 10 ^ (-6 : ℤ)) 20 = 9 * 10 ^ (-5 : ℤ) ∧
    coulombK K9 (2.0 * 10 ^ (-6 : ℤ)) (2.0 * 10 ^ (-6 : ℤ)) 0.20 ≠ 9 * 10 ^ (-5 : ℤ) := by norm_num [coulombK, K9]

/-- Kviz (graf), rešitev: iz sile 4 mN pri 3 cm sledi 0,25 mN pri 12 cm (za vsaka naboja, ki dasta 4 pri r = 3).
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#kviz-graf
besedilo: »Pri $12\,\mathrm{cm}$ je razdalja štirikrat večja, sila pa $16$-krat manjša: $\dfrac{4}{16} = 0{,}25\,\mathrm{mN}$.« -/
theorem kviz_graf (K e₁ e₂ : ℝ) (h : coulombK K e₁ e₂ 3 = 4) : (12 : ℝ) = 4 * 3 ∧
    coulombK K e₁ e₂ 12 = 4 / 16 ∧ (4 / 16 : ℝ) = 0.25 := by
  refine ⟨by norm_num, ?_, by norm_num⟩
  have : (12 : ℝ) = 4 * 3 := by norm_num
  rw [this, (kvadrat_razdalje K e₁ e₂ 3).1, h]; norm_num

example := kviz_graf 36 1 1 (by norm_num [coulombK])

/-- Kviz (graf), napačni odgovor 1,0 = 4/4: sila je 16-krat manjša, ne štirikrat.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#kviz-graf-napaka
besedilo: »Razdalja je štirikrat večja, zato je sila $4^2 = 16$-krat manjša, ne le štirikrat.« -/
theorem kviz_graf_napaka (K e₁ e₂ : ℝ) (h : coulombK K e₁ e₂ 3 = 4) : (4 ^ 2 : ℝ) = 16 ∧ (4 / 4 : ℝ) = 1.0 ∧
    coulombK K e₁ e₂ 12 = coulombK K e₁ e₂ 3 / 16 ∧ coulombK K e₁ e₂ 12 ≠ 1.0 := by
  have := (kviz_graf K e₁ e₂ h).2.1
  refine ⟨by norm_num, by norm_num, by rw [this, h], by rw [this]; norm_num⟩

example := kviz_graf_napaka 36 1 1 (by norm_num [coulombK])

/-- Kviz (Nik), korak 1: 1 cm = 0,01 m.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#kviz-nik-pretvorba
besedilo: »Pretvorba $3{,}0\,\mathrm{cm} = 0{,}030\,\mathrm{m}$ je pravilna.« -/
theorem kviz_nik_pretvorba (cm : ℝ) (h : cm = 0.01) : 3.0 * cm = 0.030 := by subst h; norm_num

example := kviz_nik_pretvorba _ rfl

/-- Kviz (Nik), rešitev: pravilno s kvadratom 40 N; Nikov izid brez kvadrata je 1,2 N.
trditev: FIZ-SS-2/elektricni-naboj-in-coulombov-zakon#kviz-nik
besedilo: »V imenovalcu manjka kvadrat: $r^2 = 9{,}0 \cdot 10^{-4}\,\mathrm{m^2}$, zato je $F = 9{,}0 \cdot 10^9 \cdot \dfrac{4{,}0 \cdot 10^{-12}}{9{,}0 \cdot 10^{-4}} = 40\,\mathrm{N}$.« -/
theorem kviz_nik : (0.030 ^ 2 : ℝ) = 9.0 * 10 ^ (-4 : ℤ) ∧
    coulombK K9 (1.0 * 10 ^ (-6 : ℤ)) (4.0 * 10 ^ (-6 : ℤ)) 0.030 =
      9.0 * 10 ^ 9 * (4.0 * 10 ^ (-12 : ℤ) / (9.0 * 10 ^ (-4 : ℤ))) ∧
    (9.0 * 10 ^ 9 * (4.0 * 10 ^ (-12 : ℤ) / (9.0 * 10 ^ (-4 : ℤ))) : ℝ) = 40 ∧
    (9.0 * 10 ^ 9 * (4.0 * 10 ^ (-12 : ℤ) / 0.030) : ℝ) = 1.2 := by
  norm_num [coulombK, K9]

end Evklid.Lekcije.FIZ_SS_2.ElektricniNabojInCoulombovZakon
