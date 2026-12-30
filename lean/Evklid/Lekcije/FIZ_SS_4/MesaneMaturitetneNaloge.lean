/-
vir: content/lessons/FIZ-SS-4/mesane-maturitetne-naloge.md
sha256: cfb527358712d90e36bcb317c79b81e8f851d990f6ce22b4c657a4301396c70e
Model: količine so realna števila v enotah, ki jih navaja lekcija (SI, pri Keplerju tudi leta in a.e.); enote so izpuščene. Zakoni so definicije: `nihaj` (nitno
nihalo 2π√(l/g)), `sila` (gravitacijski zakon GmM/r²), `stefan` (σT⁴), `izsev` (4πR²σT⁴), `tok` (L/(4πd²)), `kepler` (2π√(a³/(GM))), `moc` (U²/R). Obrazec za
`kepler` je za krožno tirnico izpeljan iz gravitacijskega in 2. Newtonovega zakona. Pri prostem padu je izhodišče h = gt²/2. Sorazmernost y ∝ xⁿ pomeni y = k·xⁿ s stalnim k; ulomljena potenca je realna potenca. Vsa razmerja so izpeljana iz teh definicij za
vse pozitivne vrednosti. »≈«, »približno«, »okoli« so meje napake pol zadnjega zapisanega mesta; tabela meritev nihala je primerjana z enačbo pri g = 9,81.
Ni v Leanu: da zakoni veljajo za resnična telesa, same meritve (tudi izmerjenih 3,26 s in tabelni 3,71), potek reševanja in nasveti (skica, enote, red velikosti), zakaj
Celzijeva ničla ni prava ničla (dokazano je le, kaj da razmerje v kelvinih), zgodba o Maji, računalnik.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_SS_4.MesaneMaturitetneNaloge

open Real

/-- Nihajni čas nitnega nihala. -/
noncomputable def nihaj (l g : ℝ) : ℝ := 2 * π * √(l / g)

/-- Gravitacijska sila na razdalji r od središča. -/
noncomputable def sila (G m M r : ℝ) : ℝ := G * m * M / r ^ 2

/-- Stefanov zakon: gostota toka s površja pri absolutni temperaturi T. -/
def stefan (σ T : ℝ) : ℝ := σ * T ^ 4

/-- Izsev zvezde s polmerom R in temperaturo T. -/
noncomputable def izsev (σ R T : ℝ) : ℝ := 4 * π * R ^ 2 * σ * T ^ 4

/-- Gostota energijskega toka na razdalji d od zvezde z izsevom L. -/
noncomputable def tok (L d : ℝ) : ℝ := L / (4 * π * d ^ 2)

/-- Obhodni čas (3. Keplerjev zakon) okoli telesa z maso M. -/
noncomputable def kepler (G M a : ℝ) : ℝ := 2 * π * √(a ^ 3 / (G * M))

/-- Moč grelca z uporom R pri napetosti U. -/
noncomputable def moc (U R : ℝ) : ℝ := U ^ 2 / R

/-! ## Pomožni izreki -/

/-- Dolžina krat k, težni pospešek krat q.
pomozno -/
theorem nihaj_kq (l g k q : ℝ) (hk : 0 ≤ k) (hq : 0 < q) : nihaj (k * l) (q * g) = √(k / q) * nihaj l g := by
  rw [nihaj, nihaj, mul_div_mul_comm, sqrt_mul (div_nonneg hk hq.le)]; ring

/-- Samo dolžina krat k.
pomozno -/
theorem nihaj_k (l g k : ℝ) (hk : 0 ≤ k) : nihaj (k * l) g = √k * nihaj l g := by
  have := nihaj_kq l g k 1 hk one_pos
  rwa [one_mul, div_one] at this

/-- Isto nihalo pri dveh težnih pospeških.
pomozno -/
theorem nihaj_g (l g₁ g₂ : ℝ) (h₁ : 0 < g₁) (h₂ : 0 < g₂) : nihaj l g₂ = √(g₁ / g₂) * nihaj l g₁ := by
  have := nihaj_kq l g₁ 1 (g₂ / g₁) zero_le_one (div_pos h₂ h₁)
  rwa [one_mul, div_mul_cancel₀ _ h₁.ne', one_div_div] at this

/-- Nihajni čas je pri pozitivnih količinah pozitiven.
pomozno -/
theorem nihaj_poz {l g : ℝ} (hl : 0 < l) (hg : 0 < g) : 0 < nihaj l g := by
  rw [nihaj]; positivity

/-- Meji za koren.
pomozno -/
theorem koren {x a b : ℝ} (ha : 0 ≤ a) (hb : 0 < b) (h₁ : a ^ 2 < x) (h₂ : x < b ^ 2) : a < √x ∧ √x < b :=
  ⟨(lt_sqrt ha).mpr h₁, (sqrt_lt' hb).mpr h₂⟩

/-- Meji za 2π√x.
pomozno -/
theorem dvapi {x a b : ℝ} (ha : 0 ≤ a) (hb : 0 < b) (h₁ : a ^ 2 < x) (h₂ : x < b ^ 2) :
    2 * 3.1415 * a < 2 * π * √x ∧ 2 * π * √x < 2 * 3.1416 * b := by
  obtain ⟨k₁, k₂⟩ := koren ha hb h₁ h₂
  have p₁ : (3.1415 : ℝ) < π := pi_gt_d4
  have p₂ : π < (3.1416 : ℝ) := pi_lt_d4
  constructor
  · nlinarith [mul_lt_mul_of_pos_left k₁ pi_pos, mul_le_mul_of_nonneg_right p₁.le ha]
  · nlinarith [mul_lt_mul_of_pos_left k₂ pi_pos, mul_lt_mul_of_pos_right p₂ hb]

/-- Velika polos krat k.
pomozno -/
theorem kepler_k (G M a k : ℝ) (hk : 0 ≤ k) : kepler G M (k * a) = √(k ^ 3) * kepler G M a := by
  rw [kepler, kepler, show (k * a) ^ 3 / (G * M) = k ^ 3 * (a ^ 3 / (G * M)) by ring, sqrt_mul (pow_nonneg hk 3)]; ring

/-- Potenca 3/2 je koren kuba.
pomozno -/
theorem tri_polovice (x : ℝ) (hx : 0 ≤ x) : x ^ (3 / 2 : ℝ) = √(x ^ 3) := by
  rw [sqrt_eq_rpow, ← rpow_natCast, ← rpow_mul hx]; norm_num

/-- Koren popolnega kvadrata.
pomozno -/
theorem koren_kv {x y : ℝ} (hy : 0 ≤ y) (h : x = y ^ 2) : √x = y := by rw [h, sqrt_sq hy]

/-- Kub potence 2/3 je kvadrat.
pomozno -/
theorem dve_tretjini (T : ℝ) (hT : 0 ≤ T) : (T ^ (2 / 3 : ℝ)) ^ 3 = T ^ 2 := by
  rw [← rpow_natCast, ← rpow_mul hT, ← rpow_natCast]; norm_num

/-- Pri osnovi T > 0, T ≠ 1 sta različni potenci različni.
pomozno -/
theorem potenca_inj {T n m : ℝ} (hT : 0 < T) (h1 : T ≠ 1) (h : T ^ n = T ^ m) : n = m := by
  have e := congrArg Real.log h
  rw [log_rpow hT, log_rpow hT] at e
  exact mul_right_cancel₀ (log_ne_zero_of_pos_of_ne_one hT h1) e

/-- Obrat zakona T² = a³.
pomozno -/
theorem polos {a T : ℝ} (ha : 0 ≤ a) (hT : 0 ≤ T) : T ^ 2 = a ^ 3 ↔ a = T ^ (2 / 3 : ℝ) := by
  rw [← dve_tretjini T hT, eq_comm]
  exact pow_left_inj₀ ha (rpow_nonneg hT _) (by norm_num)

/-! ## Razlaga -/

/-- Uvod: štirikrat daljše nihalo ima pri vsaki dolžini in g natanko dvakrat daljši nihaj (0,25 m in 1 m).
trditev: FIZ-SS-4/mesane-maturitetne-naloge#uvod-nihalo
besedilo: »Nihalo je štirikrat daljše, nihaj pa le dvakrat daljši.« -/
theorem uvod_nihalo (l g : ℝ) : nihaj (4 * l) g = 2 * nihaj l g ∧ (4 : ℝ) * 0.25 = 1 := by
  rw [nihaj_k l g 4 (by norm_num), koren_kv (y := 2) (by norm_num) (by norm_num)]; norm_num

/-- Tabela: pri 0,25 m da enačba nihajni čas približno 1,0 s; razmerji s samim seboj sta 1.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#tabela-1
besedilo: »| $0{,}25\,\mathrm{m}$ | $1$-krat | $1{,}0\,\mathrm{s}$ | $1$-krat |« -/
theorem tabela_1 : |nihaj 0.25 9.81 - 1.0| < 0.05 ∧ (0.25 : ℝ) / 0.25 = 1 ∧ nihaj 0.25 9.81 / nihaj 0.25 9.81 = 1 := by
  have h := dvapi (x := 0.25 / 9.81) (a := 0.1596) (b := 0.1597) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨?_, by norm_num, div_self (nihaj_poz (by norm_num) (by norm_num)).ne'⟩
  rw [nihaj, abs_lt]; constructor <;> linarith [h.1, h.2]

/-- Tabela: 1,00 m je 4-krat 0,25 m, nihajni čas je približno 2,0 s, natanko 2-krat prvi.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#tabela-2
besedilo: »| $1{,}00\,\mathrm{m}$ | $4$-krat | $2{,}0\,\mathrm{s}$ | $2$-krat |« -/
theorem tabela_2 : (1 : ℝ) = 4 * 0.25 ∧ |nihaj 1 9.81 - 2.0| < 0.05 ∧ nihaj 1 9.81 = 2 * nihaj 0.25 9.81 := by
  have h := dvapi (x := 1 / 9.81) (a := 0.3192) (b := 0.3194) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h2 := uvod_nihalo 0.25 9.81
  rw [h2.2] at h2
  refine ⟨by norm_num, ?_, h2.1⟩
  rw [nihaj, abs_lt]; constructor <;> linarith [h.1, h.2]

/-- Tabela: 2,25 m je 9-krat 0,25 m, nihajni čas je približno 3,0 s, natanko 3-krat prvi.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#tabela-3
besedilo: »| $2{,}25\,\mathrm{m}$ | $9$-krat | $3{,}0\,\mathrm{s}$ | $3$-krat |« -/
theorem tabela_3 : (2.25 : ℝ) = 9 * 0.25 ∧ |nihaj 2.25 9.81 - 3.0| < 0.05 ∧ nihaj 2.25 9.81 = 3 * nihaj 0.25 9.81 := by
  have h := dvapi (x := 2.25 / 9.81) (a := 0.4789) (b := 0.479) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have e : (2.25 : ℝ) = 9 * 0.25 := by norm_num
  refine ⟨e, ?_, ?_⟩
  · rw [nihaj, abs_lt]; constructor <;> linarith [h.1, h.2]
  · rw [e, nihaj_k _ _ 9 (by norm_num), koren_kv (y := 3) (by norm_num) (by norm_num)]

/-- Razlaga: 4-krat daljša nit da 2-krat, 9-krat daljša 3-krat, k-krat daljša √k-krat daljši nihaj.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#koren-dolzine
besedilo: »Štirikrat daljša nit da dvakrat daljši nihaj, devetkrat daljša trikrat daljši. Nihajni čas raste s *korenom* dolžine.« -/
theorem koren_dolzine (l g : ℝ) : nihaj (4 * l) g = 2 * nihaj l g ∧ nihaj (9 * l) g = 3 * nihaj l g ∧
    ∀ k, 0 ≤ k → nihaj (k * l) g = √k * nihaj l g := by
  refine ⟨(uvod_nihalo l g).1, ?_, fun k hk => nihaj_k l g k hk⟩
  rw [nihaj_k l g 9 (by norm_num), koren_kv (y := 3) (by norm_num) (by norm_num)]

example := (koren_dolzine 1 9.81).2.2 2 (by norm_num)

/-- Premisli: 4 m = 16·0,25 m, √16 = 4, zato je nihajni čas natanko 4-krat daljši in približno 4 s.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#premisli-nit
besedilo: »$4\,\mathrm{m}$ je $16$-krat več kot $0{,}25\,\mathrm{m}$, $\sqrt{16} = 4$, zato je nihajni čas štirikrat daljši: približno $4\,\mathrm{s}$.« -/
theorem premisli_nit : (4 : ℝ) = 16 * 0.25 ∧ √16 = 4 ∧ nihaj 4 9.81 = 4 * nihaj 0.25 9.81 ∧ |nihaj 4 9.81 - 4| < 0.5 := by
  have h := dvapi (x := 4 / 9.81) (a := 0.6385) (b := 0.6386) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have e : (4 : ℝ) = 16 * 0.25 := by norm_num
  have k : √16 = 4 := koren_kv (by norm_num) (by norm_num)
  refine ⟨e, k, ?_, ?_⟩
  · have := nihaj_k 0.25 9.81 16 (by norm_num)
    rwa [k, ← e] at this
  · rw [nihaj, abs_lt]; constructor <;> linarith [h.1, h.2]

/-- Tabela zakonov, nihalo: T = (2π/√g)·l^(1/2); dvakrat daljša nit da √2 ≈ 1,41-krat, štirikrat daljša 2-krat daljši nihaj.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#zakon-nihalo
besedilo: »| nihalo | $T \propto l^{1/2}$ | $\approx 1{,}41$-krat | $2$-krat |« -/
theorem zakon_nihalo (l g : ℝ) (hl : 0 ≤ l) : nihaj l g = 2 * π / √g * l ^ (1 / 2 : ℝ) ∧ nihaj (2 * l) g = √2 * nihaj l g ∧
    |√2 - 1.41| < 0.005 ∧ nihaj (4 * l) g = 2 * nihaj l g := by
  refine ⟨?_, nihaj_k l g 2 (by norm_num), ?_, (uvod_nihalo l g).1⟩
  · rw [nihaj, sqrt_div hl, ← sqrt_eq_rpow]; ring
  · have := koren (x := 2) (a := 1.41) (b := 1.415) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    rw [abs_lt]; constructor <;> linarith [this.1, this.2]

example := zakon_nihalo 1 9.81 (by norm_num)

/-- Sila pri k-krat večji razdalji.
pomozno -/
theorem sila_k (G m M r k : ℝ) : sila G m M (k * r) = (1 / k) ^ 2 * sila G m M r := by
  rw [sila, sila, mul_pow, one_div, inv_pow, div_eq_mul_inv, div_eq_mul_inv, mul_inv]; ring

/-- Tabela zakonov, sila teže: F = GmM·r⁻²; na dvakratni razdalji od središča četrtina, na štirikratni šestnajstina.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#zakon-sila
besedilo: »| sila teže, $r$ od središča | $F \propto r^{-2}$ | $\tfrac14$ | $\tfrac{1}{16}$ |« -/
theorem zakon_sila (G m M r : ℝ) : sila G m M r = G * m * M * r ^ (-2 : ℤ) ∧ sila G m M (2 * r) = 1 / 4 * sila G m M r ∧
    sila G m M (4 * r) = 1 / 16 * sila G m M r := by
  refine ⟨?_, ?_, ?_⟩
  · rw [sila, div_eq_mul_inv, zpow_neg]; norm_cast
  · rw [sila_k]; norm_num
  · rw [sila_k]; norm_num

/-- Tabela zakonov, Stefanov zakon: dvakratna temperatura da 16-krat, štirikratna 256-krat večjo gostoto toka.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#zakon-stefan
besedilo: »| Stefanov zakon | $j \propto T^{4}$ | $16$-krat | $256$-krat |« -/
theorem zakon_stefan (σ T : ℝ) : (∀ k, stefan σ (k * T) = k ^ 4 * stefan σ T) ∧ stefan σ (2 * T) = 16 * stefan σ T ∧
    stefan σ (4 * T) = 256 * stefan σ T := by
  refine ⟨fun k => ?_, ?_, ?_⟩ <;> simp only [stefan] <;> ring

/-- Koren iz 8.
pomozno -/
theorem koren8 : |√(2 ^ 3) - 2.83| < 0.005 := by
  have := koren (x := 2 ^ 3) (a := 2.826) (b := 2.83) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [abs_lt]; constructor <;> linarith [this.1, this.2]

/-- Koren iz 64.
pomozno -/
theorem koren64 : √(4 ^ 3) = 8 := koren_kv (by norm_num) (by norm_num)

/-- Tabela zakonov, Kepler: T = (2π/√(GM))·a^(3/2); dvakratna polos da ≈ 2,83-krat, štirikratna 8-krat daljši obhodni čas.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#zakon-kepler
besedilo: »| 3. Keplerjev zakon | $T \propto a^{3/2}$ | $\approx 2{,}83$-krat | $8$-krat |« -/
theorem zakon_kepler (G M a : ℝ) (ha : 0 ≤ a) : kepler G M a = 2 * π / √(G * M) * a ^ (3 / 2 : ℝ) ∧
    kepler G M (2 * a) = 2 ^ (3 / 2 : ℝ) * kepler G M a ∧ |(2 : ℝ) ^ (3 / 2 : ℝ) - 2.83| < 0.005 ∧
    kepler G M (4 * a) = 8 * kepler G M a := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [tri_polovice a ha, kepler, sqrt_div (pow_nonneg ha 3)]; ring
  · rw [tri_polovice 2 (by norm_num), kepler_k _ _ _ 2 (by norm_num)]
  · rw [tri_polovice 2 (by norm_num)]; exact koren8
  · rw [kepler_k _ _ _ 4 (by norm_num), koren64]

example := zakon_kepler 1 1 1 (by norm_num)

/-- Metoda razmerij: pri y = k·xⁿ (k ≠ 0, x₁, x₂ > 0) se konstanta pokrajša.
pomozno -/
theorem metoda (k n x₁ x₂ : ℝ) (hk : k ≠ 0) (h₁ : 0 < x₁) (h₂ : 0 < x₂) : k * x₂ ^ n / (k * x₁ ^ n) = (x₂ / x₁) ^ n := by
  rw [mul_div_mul_left _ _ hk, div_rpow h₂.le h₁.le]

/-- Razlaga: razmerje je odvisno le od potence n in razmerja x, ne od konstante k (za dve različni konstanti je enako); 2⁻² = 1/4, 2⁴ = 16, 4^(3/2) = 8.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#samo-potenca
besedilo: »Prvič: kolikokrat se spremeni rezultat, določa samo **potenca**: $2^{-2} = \tfrac14$, $2^{4} = 16$, $4^{3/2} = 8$. Drugič: v nobenem stolpcu ne potrebuješ $G$, $\sigma$, $\pi$ ali mase Sonca. Konstante so pred podvojitvijo in po njej enake, zato se pri deljenju pokrajšajo.« -/
theorem samo_potenca (n x₁ x₂ k k' : ℝ) (h₁ : 0 < x₁) (h₂ : 0 < x₂) (hk : k ≠ 0) (hk' : k' ≠ 0) :
    k * x₂ ^ n / (k * x₁ ^ n) = (x₂ / x₁) ^ n ∧ k * x₂ ^ n / (k * x₁ ^ n) = k' * x₂ ^ n / (k' * x₁ ^ n) ∧
    (2 : ℝ) ^ (-2 : ℝ) = 1 / 4 ∧ (2 : ℝ) ^ (4 : ℝ) = 16 ∧ (4 : ℝ) ^ (3 / 2 : ℝ) = 8 := by
  refine ⟨metoda k n x₁ x₂ hk h₁ h₂, by rw [metoda k n x₁ x₂ hk h₁ h₂, metoda k' n x₁ x₂ hk' h₁ h₂], ?_, ?_, ?_⟩
  · rw [show (-2 : ℝ) = ((-2 : ℤ) : ℝ) by norm_num, rpow_intCast]; norm_num
  · rw [show (4 : ℝ) = ((4 : ℕ) : ℝ) by norm_num, rpow_natCast]; norm_num
  · rw [tri_polovice 4 (by norm_num), koren64]

example := samo_potenca 2 1 3 5 7 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Metoda razmerij: če je y sorazmeren z xⁿ (isti k ≠ 0, x₁, x₂ > 0), je y₂/y₁ = (x₂/x₁)ⁿ za vsak realen n.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#metoda-razmerij
besedilo: »$$\frac{y_2}{y_1} = \left(\frac{x_2}{x_1}\right)^{n}$$« -/
theorem metoda_razmerij (y₁ y₂ k n x₁ x₂ : ℝ) (hk : k ≠ 0) (h₁ : 0 < x₁) (h₂ : 0 < x₂) (e₁ : y₁ = k * x₁ ^ n)
    (e₂ : y₂ = k * x₂ ^ n) : y₂ / y₁ = (x₂ / x₁) ^ n := by rw [e₁, e₂, metoda k n x₁ x₂ hk h₁ h₂]

example := metoda_razmerij 3 12 3 2 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga: pri y = k·xⁿ·zᵐ je razmerje produkt razmerij posameznih količin.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#vec-kolicin
besedilo: »Če je $y$ odvisen od več količin, se razmerja zmnožijo.« -/
theorem vec_kolicin (k n m x₁ x₂ z₁ z₂ : ℝ) (hk : k ≠ 0) (h₁ : 0 < x₁) (h₂ : 0 < x₂) (j₁ : 0 < z₁) (j₂ : 0 < z₂) :
    k * x₂ ^ n * z₂ ^ m / (k * x₁ ^ n * z₁ ^ m) = (x₂ / x₁) ^ n * (z₂ / z₁) ^ m := by
  rw [mul_div_mul_comm, metoda k n x₁ x₂ hk h₁ h₂, div_rpow j₂.le j₁.le]

example := vec_kolicin 3 2 4 1 2 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga: razmerje izsevov dveh zvezd (σ ≠ 0).
trditev: FIZ-SS-4/mesane-maturitetne-naloge#razmerje-izsevov
besedilo: »$$\frac{L_2}{L_1} = \left(\frac{R_2}{R_1}\right)^{2} \cdot \left(\frac{T_2}{T_1}\right)^{4}$$« -/
theorem razmerje_izsevov (σ R₁ R₂ T₁ T₂ : ℝ) (hσ : σ ≠ 0) :
    izsev σ R₂ T₂ / izsev σ R₁ T₁ = (R₂ / R₁) ^ 2 * (T₂ / T₁) ^ 4 := by
  have hp : 4 * π * σ ≠ 0 := by have := pi_pos.ne'; positivity
  rw [izsev, izsev, show 4 * π * R₂ ^ 2 * σ * T₂ ^ 4 = 4 * π * σ * (R₂ ^ 2 * T₂ ^ 4) by ring,
    show 4 * π * R₁ ^ 2 * σ * T₁ ^ 4 = 4 * π * σ * (R₁ ^ 2 * T₁ ^ 4) by ring, mul_div_mul_left _ _ hp, mul_div_mul_comm, div_pow, div_pow]

example := razmerje_izsevov 1 1 2 1 2 (by norm_num)

/-- Kvadrat obhodnega časa.
pomozno -/
theorem kepler_kv (G M a : ℝ) (hG : 0 < G) (hM : 0 < M) (ha : 0 < a) : kepler G M a ^ 2 = 4 * π ^ 2 / (G * M) * a ^ 3 := by
  rw [kepler, mul_pow, mul_pow, sq_sqrt (by positivity)]; ring

/-- Premisli: T² = (4π²/(GM))·a³ s konstanto, ki vsebuje maso osrednjega telesa; pri isti masi se pokrajša, pri različnih masah M₁, M₂ pa razmerje
(T₂/T₁)² vsebuje še M₁/M₂.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#druga-masa
besedilo: »Pokrajša se le tisto, kar je v obeh primerih enako. Konstanta $\dfrac{4\pi^2}{GM}$ vsebuje maso osrednjega telesa, Jupiter pa ima drugačno maso kot Sonce. Razmerje bi moralo vsebovati tudi $\dfrac{M_\mathrm{J}}{M_\mathrm{S}}$.« -/
theorem druga_masa (G M₁ M₂ a₁ a₂ : ℝ) (hG : 0 < G) (h₁ : 0 < M₁) (h₂ : 0 < M₂) (ha₁ : 0 < a₁) (ha₂ : 0 < a₂) :
    kepler G M₁ a₁ ^ 2 = 4 * π ^ 2 / (G * M₁) * a₁ ^ 3 ∧ (kepler G M₁ a₂ / kepler G M₁ a₁) ^ 2 = (a₂ / a₁) ^ 3 ∧
    (kepler G M₂ a₂ / kepler G M₁ a₁) ^ 2 = (a₂ / a₁) ^ 3 * (M₁ / M₂) := by
  have hp := pi_pos
  refine ⟨kepler_kv G M₁ a₁ hG h₁ ha₁, ?_, ?_⟩
  · rw [div_pow, kepler_kv G M₁ a₂ hG h₁ ha₂, kepler_kv G M₁ a₁ hG h₁ ha₁]; field_simp
  · rw [div_pow, kepler_kv G M₂ a₂ hG h₂ ha₂, kepler_kv G M₁ a₁ hG h₁ ha₁]; field_simp

example := druga_masa 1 2 3 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Primer 1 -/

/-- Primer 1 (obrazec): iz gravitacijskega zakona je F₂/F₁ = (r₁/r₂)² (GmM ≠ 0).
trditev: FIZ-SS-4/mesane-maturitetne-naloge#primer1-obrazec
besedilo: »$F \propto r^{-2}$, torej $\dfrac{F_2}{F_1} = \left(\dfrac{r_1}{r_2}\right)^2$, kjer je $r$ razdalja od **središča** Zemlje« -/
theorem primer1_obrazec (G m M r₁ r₂ : ℝ) (h : G * m * M ≠ 0) :
    sila G m M r₂ / sila G m M r₁ = (r₁ / r₂) ^ 2 := by
  rw [sila, sila, div_div_div_eq, mul_comm (r₂ ^ 2), mul_div_mul_left _ _ h, div_pow]

example := primer1_obrazec 1 1 1 1 3 (by norm_num)

/-- Primer 1, korak 1: 80·9,81 = 784,8 ≈ 785 N.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#primer1-povrsje
besedilo: »Na površju: $F_1 = m g = 80 \cdot 9{,}81 = 784{,}8$, torej $F_1 \approx 785\,\mathrm{N}$.« -/
theorem primer1_povrsje : (80 : ℝ) * 9.81 = 784.8 ∧ |(784.8 : ℝ) - 785| < 0.5 := by norm_num [abs_lt]

/-- Primer 1, korak 2: razdalja od središča je polmer + višina h = 2R, torej 3R.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#primer1-razdalja
besedilo: »Razdalja od središča: $r_1 = R_Z$, $r_2 = R_Z + 2R_Z = 3R_Z$. Višino prištejemo polmeru, ker gravitacijski zakon meri razdaljo od središča.« -/
theorem primer1_razdalja (R h : ℝ) (hh : h = 2 * R) : R + h = R + 2 * R ∧ R + h = 3 * R := by
  subst hh; exact ⟨rfl, by ring⟩

example := primer1_razdalja 1 2 (by norm_num)

/-- Primer 1, korak 3: sila na razdalji 3R je (1/3)² = 1/9 sile na površju.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#primer1-razmerje
besedilo: »Razmerje: $\dfrac{F_2}{F_1} = \left(\dfrac{1}{3}\right)^2 = \dfrac{1}{9}$.« -/
theorem primer1_razmerje (G m M R : ℝ) (h : G * m * M ≠ 0) (hR : R ≠ 0) :
    sila G m M (R + 2 * R) / sila G m M R = (1 / 3) ^ 2 ∧ ((1 : ℝ) / 3) ^ 2 = 1 / 9 := by
  have h3 : R + 2 * R = 3 * R := by ring
  refine ⟨?_, by norm_num⟩
  rw [h3, primer1_obrazec G m M R (3 * R) h, div_mul_cancel_right₀ hR, one_div]

example := primer1_razmerje 1 1 1 1 (by norm_num) (by norm_num)

/-- Primer 1, korak 4: če je sila na površju 784,8 N, je na 3R 784,8/9 ≈ 87,2 N.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#primer1-sila
besedilo: »$F_2 = \dfrac{784{,}8\,\mathrm{N}}{9} \approx 87{,}2\,\mathrm{N}$.« -/
theorem primer1_sila (G M R : ℝ) (h : sila G 80 M R = 784.8) :
    sila G 80 M (R + 2 * R) = 784.8 / 9 ∧ |(784.8 / 9 : ℝ) - 87.2| < 0.05 := by
  refine ⟨?_, by norm_num [abs_lt]⟩
  rw [show R + 2 * R = 3 * R by ring, sila_k, h]; norm_num

example := primer1_sila 1 9.81 1 (by norm_num [sila])

/-- Primer 1, odgovor: sila na višini 2R je približno 87 N, devetina teže mg na površju, in ni nič.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#primer1-odgovor
besedilo: »Odgovor: sila teže je približno $87\,\mathrm{N}$, devetkrat manjša kot na površju, a še zdaleč ne nič.« -/
theorem primer1_odgovor (G M R : ℝ) (h : sila G 80 M R = 80 * 9.81) : |sila G 80 M (R + 2 * R) - 87| < 0.5 ∧
    sila G 80 M (R + 2 * R) = sila G 80 M R / 9 ∧ sila G 80 M (R + 2 * R) ≠ 0 := by
  have e := (primer1_sila G M R (by rw [h]; norm_num)).1
  rw [e, h]; norm_num [abs_lt]

example := primer1_odgovor 1 9.81 1 (by norm_num [sila])

/-! ## Primer 2 -/

/-- Primer 2 (obrazec): isto nihalo ima pri težnih pospeških g_Z in g_L razmerje nihajnih časov √(g_Z/g_L); T = 2π√l·g^(−1/2).
trditev: FIZ-SS-4/mesane-maturitetne-naloge#primer2-obrazec
besedilo: »$T = 2\pi\sqrt{\dfrac{l}{g}}$, torej $T \propto g^{-1/2}$ in $\dfrac{T_L}{T_Z} = \sqrt{\dfrac{g_Z}{g_L}}$« -/
theorem primer2_obrazec (l gZ gL : ℝ) (hl : 0 < l) (hZ : 0 < gZ) (hL : 0 < gL) : nihaj l gZ = 2 * π * √(l / gZ) ∧
    nihaj l gZ = 2 * π * √l * gZ ^ (-(1 / 2) : ℝ) ∧ nihaj l gL / nihaj l gZ = √(gZ / gL) := by
  refine ⟨by rw [nihaj], ?_, ?_⟩
  · rw [nihaj, sqrt_div hl.le, rpow_neg hZ.le, ← sqrt_eq_rpow, div_eq_mul_inv, mul_assoc (2 * π)]
  · rw [nihaj_g l gZ gL hZ hL, mul_div_cancel_right₀ _ (nihaj_poz hl hZ).ne']

example := primer2_obrazec 1 9.81 1.62 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 2, korak 1: razmerje je za vsako dolžino l > 0 enako, odvisno le od g.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#primer2-dolzina
besedilo: »Dolžina je ista, zato se $l$ in $2\pi$ pokrajšata; ostane le odvisnost od $g$.« -/
theorem primer2_dolzina (l l' gZ gL : ℝ) (hl : 0 < l) (hl' : 0 < l') (hZ : 0 < gZ) (hL : 0 < gL) :
    nihaj l gL / nihaj l gZ = √(gZ / gL) ∧ nihaj l gL / nihaj l gZ = nihaj l' gL / nihaj l' gZ := by
  rw [(primer2_obrazec l gZ gL hl hZ hL).2.2, (primer2_obrazec l' gZ gL hl' hZ hL).2.2]; exact ⟨rfl, rfl⟩

example := primer2_dolzina 1 2 9.81 1.62 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 2, korak 2: pri manjšem g je nihajni čas daljši; razmerje z g_Z v števcu je zato večje od 1.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#primer2-smer
besedilo: »Potenca je $-\tfrac12$: manjši $g$ pomeni *daljši* nihaj, zato je $g_Z$ v števcu.« -/
theorem primer2_smer (l gZ gL : ℝ) (hl : 0 < l) (hL : 0 < gL) (h : gL < gZ) : nihaj l gZ < nihaj l gL ∧ 1 < √(gZ / gL) := by
  have h1 : 1 < √(gZ / gL) := by rw [lt_sqrt zero_le_one, one_pow, one_lt_div hL]; exact h
  refine ⟨?_, h1⟩
  rw [nihaj_g l gZ gL (hL.trans h) hL]
  exact lt_mul_of_one_lt_left (nihaj_poz hl (hL.trans h)) h1

example := primer2_smer 1 9.81 1.62 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 2, korak 3: 9,81/1,62 ≈ 6,06 in √6,06 ≈ 2,46.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#primer2-koren
besedilo: »$\dfrac{g_Z}{g_L} = \dfrac{9{,}81}{1{,}62} \approx 6{,}06$ in $\sqrt{6{,}06} \approx 2{,}46$.« -/
theorem primer2_koren : |(9.81 / 1.62 : ℝ) - 6.06| < 0.005 ∧ |√6.06 - 2.46| < 0.005 := by
  have h := koren (x := 6.06) (a := 2.455) (b := 2.465) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨by norm_num [abs_lt], ?_⟩
  rw [abs_lt]; constructor <;> linarith [h.1, h.2]

/-- Primer 2, korak 4: 2,01·2,46 ≈ 4,94.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#primer2-cas
besedilo: »$T_L = 2{,}01\,\mathrm{s} \cdot 2{,}46 \approx 4{,}94\,\mathrm{s}$.« -/
theorem primer2_cas : |(2.01 * 2.46 : ℝ) - 4.94| < 0.005 := by norm_num [abs_lt]

/-- Primer 2, odgovor: nihalo z zemeljskim časom 2,01 s ima na Luni (brez vmesnega zaokroževanja) čas približno 4,9 s, približno 2,5-krat daljšega.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#primer2-odgovor
besedilo: »Odgovor: na Luni nihalo zaniha enkrat v približno $4{,}9\,\mathrm{s}$, dvakrat in pol počasneje kot na Zemlji.« -/
theorem primer2_odgovor (l : ℝ) (h : nihaj l 9.81 = 2.01) : |nihaj l 1.62 - 4.9| < 0.05 ∧
    nihaj l 1.62 = √(9.81 / 1.62) * nihaj l 9.81 ∧ |√(9.81 / 1.62) - 2.5| < 0.05 := by
  have e := nihaj_g l 9.81 1.62 (by norm_num) (by norm_num)
  have k := koren (x := 9.81 / 1.62) (a := 2.455) (b := 2.462) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨?_, e, ?_⟩
  · rw [e, h, abs_lt]; constructor <;> linarith [k.1, k.2]
  · rw [abs_lt]; constructor <;> linarith [k.1, k.2]

example := primer2_odgovor (9.81 * (2.01 / (2 * π)) ^ 2) (by
  have hp := pi_pos
  rw [nihaj, mul_div_cancel_left₀ _ (by norm_num), sqrt_sq (by positivity)]; field_simp)

/-! ## Primer 3 -/

/-- Primer 3 (obrazec): izsev je gostota toka σT⁴ krat ploščina krogle 4πR², tok na razdalji d ≠ 0 pa L, deljen s 4πd² (celotna moč skozi kroglo).
trditev: FIZ-SS-4/mesane-maturitetne-naloge#primer3-obrazec
besedilo: »$L = 4\pi R^2 \sigma T^4$ in $j = \dfrac{L}{4\pi d^2}$« -/
theorem primer3_obrazec (σ R T L j d : ℝ) (hd : d ≠ 0) (hL : L = stefan σ T * (4 * π * R ^ 2)) (hj : L = j * (4 * π * d ^ 2)) :
    L = 4 * π * R ^ 2 * σ * T ^ 4 ∧ j = L / (4 * π * d ^ 2) := by
  have hp := pi_pos
  refine ⟨by rw [hL, stefan]; ring, ?_⟩
  rw [eq_div_iff (by positivity), hj]

example := primer3_obrazec 1 1 1 (4 * π) 1 1 (by norm_num) (by norm_num [stefan]) (by norm_num)

/-- Primer 3, korak 1: zvezda z R = R_S/2 in T = 2T_S ima izsev (1/2)²·2⁴ = 4-krat Sončevega; manjši polmer prispeva faktor 1/4, temperatura 16.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#primer3-izsev
besedilo: »Razmerje izsevov: $\dfrac{L_\mathrm{z}}{L_S} = \left(\tfrac12\right)^2 \cdot 2^4 = \tfrac14 \cdot 16 = 4$. Manjši polmer izsev zmanjša, višja temperatura ga močno poveča.« -/
theorem primer3_izsev (σ R T : ℝ) (hσ : σ ≠ 0) (hR : R ≠ 0) (hT : T ≠ 0) :
    izsev σ (1 / 2 * R) (2 * T) / izsev σ R T = (1 / 2) ^ 2 * 2 ^ 4 ∧ ((1 : ℝ) / 2) ^ 2 * 2 ^ 4 = 1 / 4 * 16 ∧ (1 / 4 * 16 : ℝ) = 4 ∧
    izsev σ (1 / 2 * R) T = 1 / 4 * izsev σ R T ∧ izsev σ R (2 * T) = 16 * izsev σ R T := by
  refine ⟨?_, by norm_num, by norm_num, by simp only [izsev]; ring, by simp only [izsev]; ring⟩
  rw [razmerje_izsevov σ R _ T _ hσ, mul_div_cancel_right₀ _ hR, mul_div_cancel_right₀ _ hT]

example := primer3_izsev 1 1 1 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, korak 2: gostoti toka sta enaki natanko tedaj, ko sta enaka količnika L/d² (4π se krajša); tu 4L_S/d² = L_S/1².
trditev: FIZ-SS-4/mesane-maturitetne-naloge#primer3-tok
besedilo: »Gostota toka bo enaka, če je $\dfrac{L}{d^2}$ enak kot pri Soncu in Zemlji: $\dfrac{4\,L_S}{d^2} = \dfrac{L_S}{(1\,\mathrm{a.e.})^2}$.« -/
theorem primer3_tok (L d : ℝ) : (∀ L₁ d₁ L₂ d₂ : ℝ, tok L₁ d₁ = tok L₂ d₂ ↔ L₁ / d₁ ^ 2 = L₂ / d₂ ^ 2) ∧
    (tok (4 * L) d = tok L 1 ↔ 4 * L / d ^ 2 = L / 1 ^ 2) := by
  have k : ∀ L₁ d₁ L₂ d₂ : ℝ, tok L₁ d₁ = tok L₂ d₂ ↔ L₁ / d₁ ^ 2 = L₂ / d₂ ^ 2 := by
    intro L₁ d₁ L₂ d₂
    have hp : (4 * π)⁻¹ ≠ 0 := inv_ne_zero (mul_ne_zero (by norm_num) pi_pos.ne')
    have e : ∀ x y : ℝ, tok x y = (4 * π)⁻¹ * (x / y ^ 2) := fun x y => by
      rw [tok, div_eq_mul_inv, div_eq_mul_inv, mul_inv]; ring
    rw [e, e, mul_right_inj' hp]
  exact ⟨k, k _ _ _ _⟩

/-- Primer 3, korak 3: 4L/d² = L/1² (L ≠ 0, d > 0) velja natanko za d² = 4, torej d = 2.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#primer3-razdalja
besedilo: »Iz tega $d^2 = 4\,(\mathrm{a.e.})^2$, torej $d = 2\,\mathrm{a.e.}$« -/
theorem primer3_razdalja (L d : ℝ) (hL : L ≠ 0) (hd : 0 < d) : (4 * L / d ^ 2 = L / 1 ^ 2 ↔ d ^ 2 = 4) ∧ (d ^ 2 = 4 ↔ d = 2) := by
  constructor
  · rw [one_pow, div_one, div_eq_iff (by positivity), mul_comm 4 L, mul_right_inj' hL, eq_comm]
  · constructor
    · intro h; nlinarith
    · rintro rfl; norm_num

example := primer3_razdalja 1 2 (by norm_num) (by norm_num)

/-- Primer 3, odgovor: izsev zvezde je 4-kratni, gostota toka je enaka kot pri Zemlji natanko na razdalji 2 a.e.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#primer3-odgovor
besedilo: »Odgovor: zvezda seva štirikrat več kot Sonce, zato bi moral biti planet dvakrat dlje, $2\,\mathrm{a.e.}$« -/
theorem primer3_odgovor (σ R T d : ℝ) (hσ : 0 < σ) (hR : 0 < R) (hT : 0 < T) (hd : 0 < d) :
    izsev σ (1 / 2 * R) (2 * T) = 4 * izsev σ R T ∧ (tok (izsev σ (1 / 2 * R) (2 * T)) d = tok (izsev σ R T) 1 ↔ d = 2) := by
  have e : izsev σ (1 / 2 * R) (2 * T) = 4 * izsev σ R T := by simp only [izsev]; ring
  have hL : izsev σ R T ≠ 0 := by have := pi_pos; rw [izsev]; positivity
  refine ⟨e, ?_⟩
  rw [e, (primer3_tok (izsev σ R T) d).2, (primer3_razdalja _ d hL hd).1, (primer3_razdalja _ d hL hd).2]

example := primer3_odgovor 1 1 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Primer 4 -/

/-- Primer 4 (obrazec): za a, T ≥ 0 je T² = a³ natanko tedaj, ko je a = T^(2/3).
trditev: FIZ-SS-4/mesane-maturitetne-naloge#primer4-obrazec
besedilo: »$T^2 = a^3$ (v letih in a.e.), torej $a = T^{2/3}$« -/
theorem primer4_obrazec (a T : ℝ) (ha : 0 ≤ a) (hT : 0 ≤ T) : T ^ 2 = a ^ 3 ↔ a = T ^ (2 / 3 : ℝ) := polos ha hT

example := primer4_obrazec 16 64 (by norm_num) (by norm_num)

/-- Primer 4, korak 1: a³ = T² (a, T ≥ 0) rešimo tako, da T kvadriramo in vzamemo kubični koren.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#primer4-obrat
besedilo: »Obrnemo zakon: $a^3 = T^2$, zato najprej kvadriramo, nato vzamemo kubični koren.« -/
theorem primer4_obrat (a T : ℝ) (ha : 0 ≤ a) : a ^ 3 = T ^ 2 ↔ a = (T ^ 2) ^ (1 / 3 : ℝ) := by
  have h : ((T ^ 2) ^ (1 / 3 : ℝ)) ^ 3 = T ^ 2 := by
    rw [← rpow_natCast, ← rpow_mul (sq_nonneg T)]; norm_num
  conv_lhs => rw [← h]
  exact pow_left_inj₀ ha (rpow_nonneg (sq_nonneg T) _) (by norm_num)

example := primer4_obrat 16 64 (by norm_num)

/-- Primer 4, korak 2: 64² = 4096.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#primer4-kvadrat
besedilo: »$T^2 = 64^2 = 4096$.« -/
theorem primer4_kvadrat (T : ℝ) (h : T = 64) : T ^ 2 = 64 ^ 2 ∧ (64 : ℝ) ^ 2 = 4096 := by rw [h]; norm_num

example := primer4_kvadrat 64 rfl

/-- Kub določa pozitivno število.
pomozno -/
theorem kub {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) : a ^ 3 = b ^ 3 ↔ a = b := pow_left_inj₀ ha hb (by norm_num)

/-- Primer 4, rešitev: 64² = a³ (a ≥ 0) natanko za a = 16, ker je 16³ = 4096; za Zemljo je a = T = 1, zato je polos 16-krat, čas 64-krat večji.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#primer4-resitev
besedilo: »$a = 16\,\mathrm{a.e.}$, ker je $16^3 = 4096$. Komet ima polos šestnajstkrat večjo kot Zemlja, obhodni čas pa $64$-krat daljši, ne $16$-krat in ne $4096$-krat.« -/
theorem primer4_resitev (a : ℝ) (ha : 0 ≤ a) : (64 ^ 2 = a ^ 3 ↔ a = 16) ∧ (16 : ℝ) ^ 3 = 4096 ∧ (1 : ℝ) ^ 2 = 1 ^ 3 ∧
    (64 : ℝ) / 1 = 64 ∧ (64 : ℝ) ≠ 16 ∧ (64 : ℝ) ≠ 4096 := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩
  rw [show (64 : ℝ) ^ 2 = 16 ^ 3 by norm_num, eq_comm, kub ha (by norm_num)]

example := primer4_resitev 16 (by norm_num)

/-! ## Pogoste napake -/

/-- Pogoste napake: podvojitev x podvoji y = k·xⁿ natanko pri potenci n = 1; pri nihalu je faktor √2, ne 2.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#napaka-linearno
besedilo: »»Dvakrat daljša nit, dvakrat daljši nihaj« zveni naravno, a velja le pri potenci $n = 1$« -/
theorem napaka_linearno (n k x : ℝ) (hk : k ≠ 0) (hx : 0 < x) : (k * (2 * x) ^ n = 2 * (k * x ^ n) ↔ n = 1) ∧ √2 ≠ 2 := by
  constructor
  · have hxn := (rpow_pos_of_pos hx n).ne'
    rw [mul_rpow (by norm_num) hx.le, show k * (2 ^ n * x ^ n) = 2 ^ n * (k * x ^ n) by ring, mul_left_inj' (mul_ne_zero hk hxn)]
    constructor
    · intro h
      exact potenca_inj (T := 2) (by norm_num) (by norm_num) (by rw [h, rpow_one])
    · rintro rfl; exact rpow_one 2
  · intro h
    have := koren (x := 2) (a := 1.4) (b := 1.5) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    linarith [this.2]

example := napaka_linearno 1 1 1 (by norm_num) (by norm_num)

/-- Pogoste napake: z obrnjenim razmerjem dobimo 2,01·√(1,62/9,81) ≈ 0,82 s, manj kot na Zemlji; v resnici da večji g krajši čas.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#napaka-obrnjeno
besedilo: »Pri $T \propto g^{-1/2}$ učenec pomnoži s $\sqrt{1{,}62/9{,}81}$ in dobi, da nihalo na Luni niha hitreje (približno $0{,}82\,\mathrm{s}$). Negativna potenca pomeni: večji $g$, krajši čas.« -/
theorem napaka_obrnjeno : |2.01 * √(1.62 / 9.81) - 0.82| < 0.005 ∧ 2.01 * √(1.62 / 9.81) < 2.01 ∧
    ∀ l g g' : ℝ, 0 < l → 0 < g → g < g' → nihaj l g' < nihaj l g := by
  have h := koren (x := 1.62 / 9.81) (a := 0.4063) (b := 0.4065) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨?_, by linarith [h.2], fun l g g' hl hg h' => (primer2_smer l g' g hl hg h').1⟩
  rw [abs_lt]; constructor <;> linarith [h.1, h.2]

example := napaka_obrnjeno.2.2 1 1 2 (by norm_num) (by norm_num) (by norm_num)

/-- Pogoste napake: 60/30 = 2 ne pomeni 16-krat; v kelvinih (+273) je razmerje gostot toka (333/303)⁴ ≈ 1,46.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#napaka-celzij
besedilo: »Pri Stefanovem zakonu $\dfrac{60\,\mathrm{^\circ C}}{30\,\mathrm{^\circ C}} = 2$ ne pomeni $16$-krat več sevanja. Ničla Celzijeve lestvice ni prava ničla, zato razmerje nima pomena. V kelvinih je $\left(\tfrac{333}{303}\right)^4 \approx 1{,}46$« -/
theorem napaka_celzij (σ : ℝ) (hσ : σ ≠ 0) : (60 : ℝ) / 30 = 2 ∧ (2 : ℝ) ^ 4 = 16 ∧
    stefan σ (60 + 273) / stefan σ (30 + 273) = (333 / 303) ^ 4 ∧ |(333 / 303 : ℝ) ^ 4 - 1.46| < 0.005 ∧
    (333 / 303 : ℝ) ^ 4 ≠ 16 := by
  refine ⟨by norm_num, by norm_num, ?_, by norm_num [abs_lt], by norm_num⟩
  rw [stefan, stefan, mul_div_mul_left _ _ hσ]; norm_num

example := napaka_celzij 1 (by norm_num)

/-- Pogoste napake: na višini h = R je razdalja od središča 2R in sila četrtina tiste na površju; ker je ta F ≠ 0, ni nič in ni polovica.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#napaka-visina
besedilo: »Na višini $h = R_Z$ je $r = 2R_Z$, zato je sila teže četrtina, ne nič in ne polovica.« -/
theorem napaka_visina (G m M R h : ℝ) (hh : h = R) (hF : sila G m M R ≠ 0) : R + h = 2 * R ∧
    sila G m M (R + h) = sila G m M R / 4 ∧ sila G m M (R + h) ≠ 0 ∧ sila G m M (R + h) ≠ sila G m M R / 2 := by
  have e : R + h = 2 * R := by rw [hh]; ring
  have k : sila G m M (R + h) = sila G m M R / 4 := by rw [e, sila_k]; ring
  refine ⟨e, k, by rw [k]; positivity, fun h2 => hF ?_⟩
  rw [k] at h2; linarith

example := napaka_visina 1 1 1 1 1 rfl (by norm_num [sila])

/-- Pogoste napake: iz T² = a³ sledi a = T^(2/3); pri T > 0, T ≠ 1 to ni ne T^(3/2) ne T^(1/3).
trditev: FIZ-SS-4/mesane-maturitetne-naloge#napaka-potenca
besedilo: »Iz $T^2 = a^3$ sledi $a = T^{2/3}$, ne $T^{3/2}$ in ne $T^{1/3}$.« -/
theorem napaka_potenca (a T : ℝ) (ha : 0 ≤ a) (hT : 0 < T) (h1 : T ≠ 1) (h : T ^ 2 = a ^ 3) :
    a = T ^ (2 / 3 : ℝ) ∧ a ≠ T ^ (3 / 2 : ℝ) ∧ a ≠ T ^ (1 / 3 : ℝ) := by
  have e := (polos ha hT.le).mp h
  refine ⟨e, fun h2 => ?_, fun h2 => ?_⟩
  · have := potenca_inj hT h1 (e.symm.trans h2); norm_num at this
  · have := potenca_inj hT h1 (e.symm.trans h2); norm_num at this

example := napaka_potenca 16 64 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Povzetek -/

/-- Povzetek: metoda razmerij za vsako potenco, konstanta k ≠ 0 se pokrajša.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#povzetek-metoda
besedilo: »Če je $y \propto x^n$, velja $\dfrac{y_2}{y_1} = \left(\dfrac{x_2}{x_1}\right)^n$; konstante, ki so v obeh primerih enake, se pokrajšajo.« -/
theorem povzetek_metoda (y : ℝ → ℝ) (k n : ℝ) (hk : k ≠ 0) (hy : ∀ x, 0 < x → y x = k * x ^ n) :
    ∀ x₁ x₂, 0 < x₁ → 0 < x₂ → y x₂ / y x₁ = (x₂ / x₁) ^ n := fun x₁ x₂ h₁ h₂ => by
  rw [hy x₁ h₁, hy x₂ h₂, metoda k n x₁ x₂ hk h₁ h₂]

example := povzetek_metoda (fun x => 3 * x ^ (2 : ℝ)) 3 2 (by norm_num) (fun _ _ => rfl) 1 2 (by norm_num) (by norm_num)

/-- Povzetek, vse potence: učinek k-kratne spremembe (k > 0) za nihalo (l in g), silo, Stefanov zakon, izsev (R in T), tok, Keplerjev zakon, W = mv²/2.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#povzetek-potence
besedilo: »Potence iz vseh letnikov: nihalo $T \propto \sqrt{l}$ in $T \propto 1/\sqrt{g}$; gravitacija $F \propto 1/r^2$; Stefan $j \propto T^4$; izsev $L \propto R^2 T^4$; gostota toka $j \propto 1/d^2$; Kepler $T^2 \propto a^3$; kinetična energija $W_k \propto v^2$.« -/
theorem povzetek_potence (k : ℝ) (hk : 0 < k) : (∀ l g, nihaj (k * l) g = √k * nihaj l g) ∧
    (∀ l g, nihaj l (k * g) = 1 / √k * nihaj l g) ∧ (∀ G m M r, sila G m M (k * r) = 1 / k ^ 2 * sila G m M r) ∧
    (∀ σ T, stefan σ (k * T) = k ^ 4 * stefan σ T) ∧
    (∀ σ R T, izsev σ (k * R) T = k ^ 2 * izsev σ R T ∧ izsev σ R (k * T) = k ^ 4 * izsev σ R T) ∧
    (∀ L d, tok L (k * d) = 1 / k ^ 2 * tok L d) ∧ (∀ G M a, kepler G M (k * a) ^ 2 = k ^ 3 * kepler G M a ^ 2) ∧
    ∀ m v : ℝ, m * (k * v) ^ 2 / 2 = k ^ 2 * (m * v ^ 2 / 2) := by
  refine ⟨fun l g => nihaj_k l g k hk.le, fun l g => ?_, fun G m M r => ?_, fun σ T => (zakon_stefan σ T).1 k, fun σ R T => ⟨?_, ?_⟩,
    fun L d => ?_, fun G M a => ?_, fun m v => by ring⟩
  · have := nihaj_kq l g 1 k zero_le_one hk
    rwa [one_mul, sqrt_div zero_le_one, sqrt_one] at this
  · rw [sila_k, one_div, one_div, inv_pow]
  · simp only [izsev]; ring
  · simp only [izsev]; ring
  · rw [tok, tok, one_div_mul_eq_div, div_div]; congr 1; ring
  · rw [kepler_k G M a k hk.le, mul_pow, sq_sqrt (pow_nonneg hk.le 3)]

example := povzetek_potence 2 (by norm_num)

/-- Povzetek: pri več količinah (tu treh, vse pozitivne) se razmerja zmnožijo.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#povzetek-vec
besedilo: »Pri več količinah zmnoži razmerja vsake posebej.« -/
theorem povzetek_vec (k n m p x₁ x₂ y₁ y₂ z₁ z₂ : ℝ) (hk : k ≠ 0) (h₁ : 0 < x₁) (h₂ : 0 < x₂) (i₁ : 0 < y₁) (i₂ : 0 < y₂)
    (j₁ : 0 < z₁) (j₂ : 0 < z₂) : k * x₂ ^ n * y₂ ^ m * z₂ ^ p / (k * x₁ ^ n * y₁ ^ m * z₁ ^ p) =
      (x₂ / x₁) ^ n * (y₂ / y₁) ^ m * (z₂ / z₁) ^ p := by
  rw [mul_div_mul_comm, vec_kolicin k n m x₁ x₂ y₁ y₂ hk h₁ h₂ i₁ i₂, div_rpow j₂.le j₁.le]

example := povzetek_vec 1 1 1 1 1 2 1 2 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-! ## Drugače: Mars -/

/-- Polni račun, enačba: pri enakomernem kroženju s polmerom a in časom T je gravitacijska sila enaka m·(2π/T)²·a (2. Newtonov zakon) natanko tedaj,
ko je T = 2π√(a³/(GM)).
trditev: FIZ-SS-4/mesane-maturitetne-naloge#mars-enacba
besedilo: »**Polni račun** s $T = 2\pi\sqrt{\dfrac{a^3}{G M_S}}$:« -/
theorem mars_enacba (G M m a T : ℝ) (hG : 0 < G) (hM : 0 < M) (hm : 0 < m) (ha : 0 < a) (hT : 0 < T) :
    sila G m M a = m * (2 * π / T) ^ 2 * a ↔ T = 2 * π * √(a ^ 3 / (G * M)) := by
  have hp := pi_pos
  have k : T = kepler G M a ↔ T ^ 2 = kepler G M a ^ 2 :=
    (pow_left_inj₀ hT.le (by rw [kepler]; positivity) (by norm_num)).symm
  rw [← kepler, k, kepler_kv G M a hG hM ha, sila, div_pow, div_eq_iff (by positivity)]
  constructor
  · intro h
    field_simp at h ⊢
    linear_combination h
  · intro h
    field_simp at h ⊢
    linear_combination h

example := mars_enacba 1 1 1 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Polni račun, korak 1: polos Marsa je 2,28·10¹¹ m.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#mars-polos
besedilo: »$a = 1{,}52 \cdot 1{,}50\cdot10^{11}\,\mathrm{m} = 2{,}28\cdot10^{11}\,\mathrm{m}$.« -/
theorem mars_polos : (1.52 : ℝ) * (1.5 * 10 ^ 11) = 2.28 * 10 ^ 11 := by norm_num

/-- Polni račun, korak 2: a³ ≈ 1,185·10³⁴, GM ≈ 1,327·10²⁰.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#mars-kub
besedilo: »$a^3 \approx 1{,}185\cdot10^{34}\,\mathrm{m^3}$ in $G M_S \approx 1{,}327\cdot10^{20}\,\mathrm{m^3/s^2}$.« -/
theorem mars_kub : |((2.28 : ℝ) * 10 ^ 11) ^ 3 - 1.185 * 10 ^ 34| < 0.0005 * 10 ^ 34 ∧
    |(6.67 : ℝ) / 10 ^ 11 * (1.99 * 10 ^ 30) - 1.327 * 10 ^ 20| < 0.0005 * 10 ^ 20 := by norm_num [abs_lt]

/-- Polni račun, korak 3: količnik ≈ 8,93·10¹³, koren (zaokrožen) 9,45·10⁶.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#mars-koren
besedilo: »$\dfrac{a^3}{G M_S} \approx 8{,}93\cdot10^{13}\,\mathrm{s^2}$, koren je približno $9{,}45\cdot10^{6}\,\mathrm{s}$.« -/
theorem mars_koren : |((2.28 : ℝ) * 10 ^ 11) ^ 3 / (6.67 / 10 ^ 11 * (1.99 * 10 ^ 30)) - 8.93 * 10 ^ 13| < 0.005 * 10 ^ 13 ∧
    |√(((2.28 : ℝ) * 10 ^ 11) ^ 3 / (6.67 / 10 ^ 11 * (1.99 * 10 ^ 30))) - 9.45 * 10 ^ 6| < 0.005 * 10 ^ 6 := by
  have h := koren (x := ((2.28 : ℝ) * 10 ^ 11) ^ 3 / (6.67 / 10 ^ 11 * (1.99 * 10 ^ 30))) (a := 9449000) (b := 9450000)
    (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨by norm_num [abs_lt], ?_⟩
  rw [abs_lt]; constructor <;> linarith [h.1, h.2]

/-- Obhodni čas Marsa po polnem računu.
pomozno -/
theorem mars_t : 5.936 * 10 ^ 7 < kepler (6.67 / 10 ^ 11) (1.99 * 10 ^ 30) (2.28 * 10 ^ 11) ∧
    kepler (6.67 / 10 ^ 11) (1.99 * 10 ^ 30) (2.28 * 10 ^ 11) < 5.938 * 10 ^ 7 := by
  have h := dvapi (x := ((2.28 : ℝ) * 10 ^ 11) ^ 3 / (6.67 / 10 ^ 11 * (1.99 * 10 ^ 30))) (a := 9449000) (b := 9450000)
    (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [kepler]; constructor <;> linarith [h.1, h.2]

/-- Obhodni čas Zemlje po polnem računu.
pomozno -/
theorem zemlja_t : 3.167 * 10 ^ 7 < kepler (6.67 / 10 ^ 11) (1.99 * 10 ^ 30) (1.5 * 10 ^ 11) ∧
    kepler (6.67 / 10 ^ 11) (1.99 * 10 ^ 30) (1.5 * 10 ^ 11) < 3.169 * 10 ^ 7 := by
  have h := dvapi (x := ((1.5 : ℝ) * 10 ^ 11) ^ 3 / (6.67 / 10 ^ 11 * (1.99 * 10 ^ 30))) (a := 5042000) (b := 5043000)
    (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [kepler]; constructor <;> linarith [h.1, h.2]

/-- Polni račun, korak 4: 2π·9,45·10⁶ ≈ 5,94·10⁷; enako da račun brez vmesnega zaokroževanja.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#mars-cas
besedilo: »$T_M \approx 2\pi \cdot 9{,}45\cdot10^{6}\,\mathrm{s} \approx 5{,}94\cdot10^{7}\,\mathrm{s}$.« -/
theorem mars_cas : |2 * π * (9.45 * 10 ^ 6) - 5.94 * 10 ^ 7| < 0.005 * 10 ^ 7 ∧
    |kepler (6.67 / 10 ^ 11) (1.99 * 10 ^ 30) (2.28 * 10 ^ 11) - 5.94 * 10 ^ 7| < 0.005 * 10 ^ 7 := by
  have p₁ : (3.1415 : ℝ) < π := pi_gt_d4
  have p₂ : π < (3.1416 : ℝ) := pi_lt_d4
  constructor <;> rw [abs_lt] <;> constructor <;> linarith [mars_t.1, mars_t.2]

/-- Polni račun, korak 5: za Zemljo ≈ 3,17·10⁷ s.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#zemlja-cas
besedilo: »Enak račun za Zemljo ($a = 1{,}50\cdot10^{11}\,\mathrm{m}$) da $T_Z \approx 3{,}17\cdot10^{7}\,\mathrm{s}$.« -/
theorem zemlja_cas : |kepler (6.67 / 10 ^ 11) (1.99 * 10 ^ 30) (1.5 * 10 ^ 11) - 3.17 * 10 ^ 7| < 0.005 * 10 ^ 7 := by
  rw [abs_lt]; constructor <;> linarith [zemlja_t.1, zemlja_t.2]

/-- Potenca 1,52^(3/2).
pomozno -/
theorem mars_potenca : |(1.52 : ℝ) ^ (3 / 2 : ℝ) - 1.87| < 0.005 := by
  have h := koren (x := 1.52 ^ 3) (a := 1.87) (b := 1.875) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [tri_polovice _ (by norm_num), abs_lt]; constructor <;> linarith [h.1, h.2]

/-- Razmerje po polnem računu je natanko 1,52^(3/2).
pomozno -/
theorem mars_natanko : kepler (6.67 / 10 ^ 11) (1.99 * 10 ^ 30) (2.28 * 10 ^ 11) /
    kepler (6.67 / 10 ^ 11) (1.99 * 10 ^ 30) (1.5 * 10 ^ 11) = 1.52 ^ (3 / 2 : ℝ) := by
  rw [← mars_polos, kepler_k _ _ _ _ (by norm_num), ← tri_polovice _ (by norm_num)]
  exact mul_div_cancel_right₀ _ (by linarith [zemlja_t.1])

/-- Polni račun, korak 6: 5,94/3,17 ≈ 1,87; enako velja za nezaokroženo razmerje.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#mars-razmerje
besedilo: »$\dfrac{T_M}{T_Z} = \dfrac{5{,}94}{3{,}17} \approx 1{,}87$.« -/
theorem mars_razmerje : |(5.94 / 3.17 : ℝ) - 1.87| < 0.005 ∧
    |kepler (6.67 / 10 ^ 11) (1.99 * 10 ^ 30) (2.28 * 10 ^ 11) / kepler (6.67 / 10 ^ 11) (1.99 * 10 ^ 30) (1.5 * 10 ^ 11) - 1.87|
      < 0.005 := ⟨by norm_num [abs_lt], by rw [mars_natanko]; exact mars_potenca⟩

/-- Metoda razmerij: planet z a = 1,52 a.e. in T² = a³ (v letih, T ≥ 0) ima T = 1,52^(3/2) ≈ 1,87.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#mars-metoda
besedilo: »**Metoda razmerij** v eni vrstici: $T_M = 1{,}52^{3/2} \approx 1{,}87$ leta.« -/
theorem mars_metoda (T : ℝ) (hT : 0 ≤ T) (h : T ^ 2 = 1.52 ^ 3) : T = 1.52 ^ (3 / 2 : ℝ) ∧ |(1.52 : ℝ) ^ (3 / 2 : ℝ) - 1.87| < 0.005 := by
  refine ⟨?_, mars_potenca⟩
  rw [tri_polovice _ (by norm_num), ← h, sqrt_sq hT]

example := mars_metoda (√(1.52 ^ 3)) (sqrt_nonneg _) (sq_sqrt (by norm_num))

/-- Zgodba, merjenje: 32,6 s za deset nihajev je 3,26 s; 3,26/2,01 ≈ 1,62.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#maja-faktor
besedilo: »torej en nihaj traja $3{,}26\,\mathrm{s}$. Nihaj je daljši za faktor $\dfrac{3{,}26}{2{,}01} \approx 1{,}62$.« -/
theorem maja_faktor : (32.6 : ℝ) / 10 = 3.26 ∧ |(3.26 / 2.01 : ℝ) - 1.62| < 0.005 := by norm_num [abs_lt]

/-- Zgodba: če je nihaj pri istem nihalu f-krat daljši, je g natanko f²-krat manjši; 1,62² ≈ 2,62 in 9,81/2,62 ≈ 3,74.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#maja-pospesek
besedilo: »Ker je $T \propto g^{-1/2}$, je $g$ manjši za kvadrat tega faktorja: $1{,}62^2 \approx 2{,}62$. Torej je $g_M \approx \dfrac{9{,}81}{2{,}62} \approx 3{,}74\,\mathrm{m/s^2}$« -/
theorem maja_pospesek (l g gM f : ℝ) (hl : 0 < l) (hg : 0 < g) (hM : 0 < gM) (h : nihaj l gM = f * nihaj l g) :
    gM = g / f ^ 2 ∧ |(1.62 : ℝ) ^ 2 - 2.62| < 0.005 ∧ |(9.81 / 2.62 : ℝ) - 3.74| < 0.005 := by
  refine ⟨?_, by norm_num [abs_lt], by norm_num [abs_lt]⟩
  rw [nihaj_g l g gM hg hM] at h
  have e : √(g / gM) = f := mul_right_cancel₀ (nihaj_poz hl hg).ne' h
  rw [← e, sq_sqrt (by positivity)]; field_simp

example := maja_pospesek 1 4 1 2 (by norm_num) (by norm_num) (by norm_num) (by
  rw [nihaj_g 1 4 1 (by norm_num) (by norm_num), koren_kv (y := 2) (by norm_num) (by norm_num)])

/-! ## Preveri se -/

/-- Kviz 1, napačno: 1, 2, 3 pri T, 2T, 3T je premo sorazmerje; pri Stefanovem zakonu je potenca 4 (2T da 16-krat, ne 2-krat).
trditev: FIZ-SS-4/mesane-maturitetne-naloge#kviz1-premo
besedilo: »To bi veljalo za premo sorazmernost. Pri Stefanovem zakonu je temperatura na četrto potenco.« -/
theorem kviz1_premo (k T : ℝ) (σ : ℝ) (h : stefan σ T ≠ 0) : k * (2 * T) = 2 * (k * T) ∧ k * (3 * T) = 3 * (k * T) ∧
    stefan σ (2 * T) = 2 ^ 4 * stefan σ T ∧ stefan σ (2 * T) ≠ 2 * stefan σ T := by
  have e := (zakon_stefan σ T).1 2
  refine ⟨by ring, by ring, e, fun h2 => h ?_⟩
  rw [e] at h2; linarith

example := kviz1_premo 1 1 1 (by norm_num [stefan])

/-- Kviz 1, napačno: 1, 4, 9 da kvadrat: izsev pri R, 2R, 3R in kinetična energija pri v, 2v, 3v.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#kviz1-kvadrat
besedilo: »To je kvadrat, kot pri $L \propto R^2$ ali $W_k \propto v^2$, ne pri temperaturi.« -/
theorem kviz1_kvadrat (σ R T m v : ℝ) : izsev σ (2 * R) T = 4 * izsev σ R T ∧ izsev σ (3 * R) T = 9 * izsev σ R T ∧
    m * (2 * v) ^ 2 / 2 = 4 * (m * v ^ 2 / 2) ∧ m * (3 * v) ^ 2 / 2 = 9 * (m * v ^ 2 / 2) := by
  simp only [izsev]; refine ⟨?_, ?_, ?_, ?_⟩ <;> ring

/-- Kviz 1, napačno: 1, 8, 27 da kub, kot a³ = T² pri Keplerjevem zakonu.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#kviz1-kub
besedilo: »To je kub, kot $a^3$ pri Keplerjevem zakonu.« -/
theorem kviz1_kub (G M a : ℝ) : kepler G M (2 * a) ^ 2 = 8 * kepler G M a ^ 2 ∧ kepler G M (3 * a) ^ 2 = 27 * kepler G M a ^ 2 := by
  have h2 := (povzetek_potence 2 (by norm_num)).2.2.2.2.2.2.1 G M a
  have h3 := (povzetek_potence 3 (by norm_num)).2.2.2.2.2.2.1 G M a
  norm_num at h2 h3; exact ⟨h2, h3⟩

/-- Kviz 1: gostote toka pri 1000, 2000 in 3000 K so v razmerju 1 : 16 : 81.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#kviz1
besedilo: »$2^4 = 16$ in $3^4 = 81$: dvakrat višja temperatura da šestnajstkrat večjo gostoto toka.« -/
theorem kviz1 (σ : ℝ) : (2 : ℝ) ^ 4 = 16 ∧ (3 : ℝ) ^ 4 = 81 ∧ stefan σ 2000 = 16 * stefan σ 1000 ∧ stefan σ 3000 = 81 * stefan σ 1000 ∧
    ∀ T, stefan σ (2 * T) = 16 * stefan σ T := by
  refine ⟨by norm_num, by norm_num, by simp only [stefan]; ring, by simp only [stefan]; ring, fun T => (zakon_stefan σ T).2.1⟩

/-- Kviz 2: pri 0 °C je T = 273 K in gostota toka σT⁴ pozitivna (σ > 0).
trditev: FIZ-SS-4/mesane-maturitetne-naloge#kviz2
besedilo: »Pri $0\,\mathrm{^\circ C}$ telo še seva, saj je njegova temperatura $273\,\mathrm{K}$. Sorazmernost velja samo od absolutne ničle.« -/
theorem kviz2 (σ : ℝ) (hσ : 0 < σ) : (0 : ℝ) + 273 = 273 ∧ 0 < stefan σ (0 + 273) := by
  refine ⟨by norm_num, ?_⟩
  rw [stefan]; positivity

example := kviz2 1 (by norm_num)

/-- Čas padanja iz h = gt²/2.
pomozno -/
theorem padanje {h g t : ℝ} (hh : 0 ≤ h) (hg : 0 < g) (ht : 0 ≤ t) : h = g * t ^ 2 / 2 ↔ t = √(2 * h / g) := by
  constructor
  · intro e; rw [e, show 2 * (g * t ^ 2 / 2) / g = t ^ 2 by field_simp, sqrt_sq ht]
  · intro e
    rw [e, sq_sqrt (by positivity)]; field_simp

/-- Čas padanja z iste višine pri dveh težnih pospeških.
pomozno -/
theorem padanje_g {h g₁ g₂ t₁ t₂ : ℝ} (hg₁ : 0 < g₁) (hg₂ : 0 < g₂) (h₁ : 0 < t₁) (h₂ : 0 ≤ t₂) (e₁ : h = g₁ * t₁ ^ 2 / 2)
    (e₂ : h = g₂ * t₂ ^ 2 / 2) : t₂ = √(g₁ / g₂) * t₁ := by
  have hh : 0 ≤ h := by rw [e₁]; positivity
  rw [(padanje hh hg₂ h₂).mp e₂, (padanje hh hg₁ h₁.le).mp e₁, ← sqrt_mul (by positivity)]
  congr 1; field_simp

/-- Kviz 3, napačno: z iste višine pada telo pri manjšem g dlje časa.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#kviz3-obrnjeno
besedilo: »Manjši $g$ pomeni počasnejše padanje, torej daljši čas.« -/
theorem kviz3_obrnjeno (h g₁ g₂ t₁ t₂ : ℝ) (hg₂ : 0 < g₂) (hg : g₂ < g₁) (h₁ : 0 < t₁) (h₂ : 0 ≤ t₂) (e₁ : h = g₁ * t₁ ^ 2 / 2)
    (e₂ : h = g₂ * t₂ ^ 2 / 2) : t₁ < t₂ := by
  rw [padanje_g (hg₂.trans hg) hg₂ h₁ h₂ e₁ e₂]
  exact lt_mul_of_one_lt_left h₁ (by rw [lt_sqrt zero_le_one, one_pow, one_lt_div hg₂]; exact hg)

example := kviz3_obrnjeno 2 4 1 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 3, napačno: iz h = gt²/2 (h ≥ 0, g > 0, t ≥ 0) je t = √(2h/g), odvisen od g.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#kviz3-obrazec
besedilo: »Čas padanja je odvisen od $g$: $t = \sqrt{2h/g}$.« -/
theorem kviz3_obrazec (h g t : ℝ) (hh : 0 ≤ h) (hg : 0 < g) (ht : 0 ≤ t) : h = g * t ^ 2 / 2 ↔ t = √(2 * h / g) := padanje hh hg ht

example := kviz3_obrazec 2 4 1 (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 3, napačno: 9,81/1,6 je približno 6 (šestkrat manjši g), čas pa je pri šestkrat manjšem g natanko √6-krat daljši, kar je manj kot 6.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#kviz3-koren
besedilo: »$g$ je res šestkrat manjši, a čas je sorazmeren z $g^{-1/2}$, zato je daljši le za $\sqrt{6}$.« -/
theorem kviz3_koren (h g t₁ t₂ : ℝ) (hg : 0 < g) (h₁ : 0 < t₁) (h₂ : 0 ≤ t₂) (e₁ : h = g * t₁ ^ 2 / 2)
    (e₂ : h = g / 6 * t₂ ^ 2 / 2) : |(9.81 / 1.6 : ℝ) - 6| < 0.5 ∧ t₂ = √6 * t₁ ∧ √6 < 6 := by
  refine ⟨by norm_num [abs_lt], ?_, (koren (x := 6) (a := 2) (b := 6) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2⟩
  have := padanje_g hg (by positivity : 0 < g / 6) h₁ h₂ e₁ e₂
  rwa [show g / (g / 6) = 6 by field_simp] at this

example := kviz3_koren 3 6 1 (√6) (by norm_num) (by norm_num) (sqrt_nonneg _) (by norm_num)
  (by rw [sq_sqrt (by norm_num)]; norm_num)

/-- Kviz 3: √(9,81/1,6) ≈ 2,5 in 2·2,5 = 5; z 20 m pada kamen na Luni natanko √(2·20/1,6) = 5 s.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#kviz3
besedilo: »$t \propto g^{-1/2}$: $\sqrt{9{,}81/1{,}6} \approx 2{,}5$, zato $2\,\mathrm{s} \cdot 2{,}5 \approx 5\,\mathrm{s}$.« -/
theorem kviz3 : |√(9.81 / 1.6) - 2.5| < 0.05 ∧ (2 : ℝ) * 2.5 = 5 ∧ |2 * √(9.81 / 1.6) - 5| < 0.5 ∧ √(2 * 20 / 1.6) = 5 ∧
    ∀ h g₁ g₂ t₁ t₂ : ℝ, 0 < g₁ → 0 < g₂ → 0 < t₁ → 0 ≤ t₂ → h = g₁ * t₁ ^ 2 / 2 → h = g₂ * t₂ ^ 2 / 2 → t₂ = √(g₁ / g₂) * t₁ := by
  have k := koren (x := 9.81 / 1.6) (a := 2.47) (b := 2.48) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨?_, by norm_num, ?_, koren_kv (by norm_num) (by norm_num), fun h g₁ g₂ t₁ t₂ a b c d e f => padanje_g a b c d e f⟩ <;>
    rw [abs_lt] <;> constructor <;> linarith [k.1, k.2]

example := kviz3.2.2.2.2 2 4 1 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 4, napačno: linearno sklepanje da 27; po a³ = T² to ni rešitev.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#kviz4-linearno
besedilo: »To je linearno sklepanje. Po Keplerju je $a^3 = T^2$.« -/
theorem kviz4_linearno (a : ℝ) (h : a ^ 3 = 27 ^ 2) : a ≠ 27 := by
  rintro rfl; norm_num at h

example := kviz4_linearno 9 (by norm_num)

/-- Kviz 4, napačno: 3 je kubični koren iz 27, a 3³ ni 27².
trditev: FIZ-SS-4/mesane-maturitetne-naloge#kviz4-kubicni
besedilo: »To je le kubični koren iz $27$; pozabil si kvadrirati obhodni čas.« -/
theorem kviz4_kubicni : (27 : ℝ) ^ (1 / 3 : ℝ) = 3 ∧ (3 : ℝ) ^ 3 ≠ 27 ^ 2 := by
  refine ⟨?_, by norm_num⟩
  rw [← kub (rpow_nonneg (by norm_num) _) (by norm_num), ← rpow_natCast, ← rpow_mul (by norm_num)]; norm_num

/-- Kviz 4: 27^(2/3) = 9.
pomozno – potenca, ki jo uporabita dva izreka -/
theorem devet : (27 : ℝ) ^ (2 / 3 : ℝ) = 9 := ((polos (a := 9) (by norm_num) (by norm_num)).mp (by norm_num)).symm

/-- Kviz 4, napačno: 27^(3/2) ≈ 140 je obrnjena potenca; prava rešitev T² = a³ je a = T^(2/3).
trditev: FIZ-SS-4/mesane-maturitetne-naloge#kviz4-obrnjena
besedilo: »To je $27^{3/2}$, napačno obrnjena potenca. Prava je $a = T^{2/3}$.« -/
theorem kviz4_obrnjena : |(27 : ℝ) ^ (3 / 2 : ℝ) - 140| < 0.5 ∧ (27 : ℝ) ^ (2 / 3 : ℝ) ≠ 27 ^ (3 / 2 : ℝ) ∧
    ∀ a T : ℝ, 0 ≤ a → 0 ≤ T → (T ^ 2 = a ^ 3 ↔ a = T ^ (2 / 3 : ℝ)) := by
  have h := koren (x := 27 ^ 3) (a := 140) (b := 140.4) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [← tri_polovice 27 (by norm_num)] at h
  rw [devet]
  refine ⟨?_, by linarith [h.1], fun a T ha hT => polos ha hT⟩
  rw [abs_lt]; constructor <;> linarith [h.1, h.2]

example := kviz4_obrnjena.2.2 16 64 (by norm_num) (by norm_num)

/-- Kviz 4: 27² = a³ (a ≥ 0) natanko za a = 27^(2/3) = 9; 9³ = 729 = 27².
trditev: FIZ-SS-4/mesane-maturitetne-naloge#kviz4
besedilo: »$a = T^{2/3} = 27^{2/3} = 9$. Preverba: $9^3 = 729 = 27^2$.« -/
theorem kviz4 (a : ℝ) (ha : 0 ≤ a) : (27 ^ 2 = a ^ 3 ↔ a = 27 ^ (2 / 3 : ℝ)) ∧ (27 : ℝ) ^ (2 / 3 : ℝ) = 9 ∧ (9 : ℝ) ^ 3 = 729 ∧
    (729 : ℝ) = 27 ^ 2 := ⟨polos ha (by norm_num), devet, by norm_num, by norm_num⟩

example := kviz4 9 (by norm_num)

/-- Kviz 5, napačno: k-kratna napetost da k²-kratno moč, zato polovična napetost ne da polovične moči (moč ≠ 0).
trditev: FIZ-SS-4/mesane-maturitetne-naloge#kviz5-polovica
besedilo: »Moč je sorazmerna s kvadratom napetosti, ne z napetostjo.« -/
theorem kviz5_polovica (U R : ℝ) (h : moc U R ≠ 0) : (∀ k, moc (k * U) R = k ^ 2 * moc U R) ∧ moc (1 / 2 * U) R ≠ 1 / 2 * moc U R := by
  have e : ∀ k, moc (k * U) R = k ^ 2 * moc U R := fun k => by rw [moc, moc]; ring
  refine ⟨e, fun h2 => h ?_⟩
  rw [e] at h2; linarith

example := kviz5_polovica 1 1 (by norm_num [moc])

/-- Kviz 5, napačno: pri stalnem R > 0 da drugačna pozitivna napetost drugačno moč od nazivne.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#kviz5-nazivna
besedilo: »Pri drugi napetosti je drugačna.« -/
theorem kviz5_nazivna (U U' R : ℝ) (hR : 0 < R) (hU : 0 < U) (hU' : 0 < U') (h : U' ≠ U) : moc U' R ≠ moc U R := by
  intro e
  rw [moc, moc, div_left_inj₀ hR.ne'] at e
  exact h ((pow_left_inj₀ hU'.le hU.le (by norm_num)).mp e)

example := kviz5_nazivna 230 115 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 5, napačno: pri stalnem uporu R > 0 da manjša napetost manjši tok I = U/R.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#kviz5-tok
besedilo: »Pri stalnem uporu manjša napetost da manjši tok ($I = U/R$), ne večjega.« -/
theorem kviz5_tok (U U' R : ℝ) (hR : 0 < R) (h : U' < U) : U' / R < U / R := div_lt_div_of_pos_right h hR

example := kviz5_tok 230 115 10 (by norm_num) (by norm_num)

/-- Kviz 5: P = U²/R; pri polovični napetosti in istem uporu je moč (1/2)² = 1/4 prejšnje.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#kviz5
besedilo: »$P \propto U^2$, zato $\left(\tfrac12\right)^2 = \tfrac14$« -/
theorem kviz5 (U R : ℝ) : (∀ k, moc (k * U) R = k ^ 2 * moc U R) ∧ moc (1 / 2 * U) R = (1 / 2) ^ 2 * moc U R ∧
    ((1 : ℝ) / 2) ^ 2 = 1 / 4 := by
  refine ⟨fun k => ?_, ?_, by norm_num⟩ <;> rw [moc, moc] <;> ring

/-- Kviz 6, napačno: s faktorjem 1/1,5 namesto (1/1,5)² = 1/2,25 dobimo 588,6/1,5 ≈ 392.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#kviz6-linearno
besedilo: »Sila pada s kvadratom razdalje: $\left(\tfrac{1}{1{,}5}\right)^2 = \tfrac{1}{2{,}25}$, ne $\tfrac{1}{1{,}5}$.« -/
theorem kviz6_linearno (G m M r : ℝ) (h : sila G m M r ≠ 0) : ((1 : ℝ) / 1.5) ^ 2 = 1 / 2.25 ∧ (1 / 2.25 : ℝ) ≠ 1 / 1.5 ∧
    |(60 * 9.81 / 1.5 : ℝ) - 392| < 0.5 ∧ sila G m M (1.5 * r) = (1 / 1.5) ^ 2 * sila G m M r ∧
    sila G m M (1.5 * r) ≠ 1 / 1.5 * sila G m M r := by
  refine ⟨by norm_num, by norm_num, by norm_num [abs_lt], sila_k G m M r 1.5, fun h2 => h ?_⟩
  rw [sila_k] at h2; norm_num at h2; linarith

example := kviz6_linearno 1 1 1 1 (by norm_num [sila])

/-- Kviz 6, napačno: teža na površju je 588,6 ≈ 589 N; na višini R/2 je razdalja od središča 1,5R.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#kviz6-povrsje
besedilo: »To je teža na površju. Na višini $\tfrac12 R_Z$ je astronavt $1{,}5$-krat dlje od središča.« -/
theorem kviz6_povrsje (R : ℝ) : |(60 * 9.81 : ℝ) - 589| < 0.5 ∧ R + 1 / 2 * R = 1.5 * R := by
  refine ⟨by norm_num [abs_lt], by ring⟩

/-- Kviz 6, napačno: z razdaljo od površja r = R/2 dobimo 4·588,6 ≈ 2354 N, več kot na površju; prava razdalja je R + R/2.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#kviz6-od-povrsja
besedilo: »Razdaljo si meril od površja ($r = \tfrac12 R_Z$). Gravitacijski zakon meri od središča: $r = R_Z + \tfrac12 R_Z$.« -/
theorem kviz6_od_povrsja (G M R : ℝ) (h : sila G 60 M R = 60 * 9.81) : |sila G 60 M (1 / 2 * R) - 2354| < 0.5 ∧
    sila G 60 M R < sila G 60 M (1 / 2 * R) ∧ sila G 60 M (R + 1 / 2 * R) < sila G 60 M R := by
  have e : sila G 60 M (R + 1 / 2 * R) = (1 / 1.5) ^ 2 * sila G 60 M R := by
    rw [show R + 1 / 2 * R = 1.5 * R by ring, sila_k]
  rw [e, sila_k, h]; norm_num [abs_lt]

example := kviz6_od_povrsja 1 9.81 1 (by norm_num [sila])

/-- Kviz 6: r₂ = R + R/2 = 1,5R (R ≠ 0), zato je sila mg·(R/(1,5R))² = 60·9,81/2,25 ≈ 262 N.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#kviz6
besedilo: »$r_2 = R_Z + \tfrac12 R_Z = 1{,}5\,R_Z$, zato $F_2 = m g \left(\dfrac{R_Z}{1{,}5\,R_Z}\right)^2 = \dfrac{60\,\mathrm{kg} \cdot 9{,}81\,\mathrm{m/s^2}}{2{,}25} \approx 262\,\mathrm{N}$.« -/
theorem kviz6 (G M R : ℝ) (hR : R ≠ 0) (h : sila G 60 M R = 60 * 9.81) : R + 1 / 2 * R = 1.5 * R ∧
    sila G 60 M (R + 1 / 2 * R) = 60 * 9.81 * (R / (1.5 * R)) ^ 2 ∧ sila G 60 M (R + 1 / 2 * R) = 60 * 9.81 / 2.25 ∧
    |(60 * 9.81 / 2.25 : ℝ) - 262| < 0.5 := by
  have e : R + 1 / 2 * R = 1.5 * R := by ring
  have q : R / (1.5 * R) = 1 / 1.5 := by rw [div_mul_cancel_right₀ hR, one_div]
  refine ⟨e, ?_, ?_, by norm_num [abs_lt]⟩
  · rw [e, sila_k, h, q]; ring
  · rw [e, sila_k, h]; norm_num

example := kviz6 1 9.81 1 (by norm_num) (by norm_num [sila])

/-- Devetkratna dolžina in štirikratni g podaljšata nihaj za 1,5.
pomozno – skupni račun za naslednje štiri izreke -/
theorem stirje (l g : ℝ) : nihaj (9 * l) (4 * g) = 1.5 * nihaj l g := by
  rw [nihaj_kq l g 9 4 (by norm_num) (by norm_num), koren_kv (y := 1.5) (by norm_num) (by norm_num)]

/-- Kviz 7, napačno: brez korena dobimo 1,2·9/4 = 2,7; pravi faktor je √(9/4) = 1,5.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#kviz7-koren
besedilo: »Pozabil si koreniti: $T \propto \sqrt{\dfrac{l}{g}}$, zato je faktor $\sqrt{\dfrac{9}{4}} = 1{,}5$.« -/
theorem kviz7_koren (l g : ℝ) : (1.2 * (9 / 4) : ℝ) = 2.7 ∧ √(9 / 4) = 1.5 ∧ (∀ k q : ℝ, 0 ≤ k → 0 < q →
    nihaj (k * l) (q * g) = √(k / q) * nihaj l g) ∧ nihaj (9 * l) (4 * g) = 1.5 * nihaj l g :=
  ⟨by norm_num, koren_kv (by norm_num) (by norm_num), fun k q hk hq => nihaj_kq l g k q hk hq, stirje l g⟩

example := (kviz7_koren 1 1).2.2.1 9 4 (by norm_num) (by norm_num)

/-- Kviz 7, napačno: samo daljše nihalo da 3·1,2 = 3,6; štirikrat večji g čas skrajša na polovico.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#kviz7-samo-dolzina
besedilo: »Upošteval si le daljše nihalo. Večji $g$ nihajni čas skrajša.« -/
theorem kviz7_samo_dolzina (l g : ℝ) (h : nihaj l g = 1.2) : nihaj (9 * l) g = 3.6 ∧ nihaj (9 * l) (4 * g) < nihaj (9 * l) g := by
  have e : nihaj (9 * l) g = 3.6 := by rw [(koren_dolzine l g).2.1, h]; norm_num
  refine ⟨e, ?_⟩
  rw [e, stirje, h]; norm_num

/-- Nihalo z danim nihajnim časom t pri g = 1.
pomozno -/
theorem obstaja (t : ℝ) (ht : 0 ≤ t) : nihaj ((t / (2 * π)) ^ 2) 1 = t := by
  have hp := pi_pos
  rw [nihaj, div_one, sqrt_sq (by positivity)]; field_simp

example := kviz7_samo_dolzina _ 1 (obstaja 1.2 (by norm_num))

/-- Kviz 7, napačno: 1,2/1,5 = 0,8 je obrnjeno razmerje; daljše nihalo niha počasneje (daljši čas), pri večjem g hitreje (krajši čas).
trditev: FIZ-SS-4/mesane-maturitetne-naloge#kviz7-obrnjeno
besedilo: »Razmerje si obrnil: daljše nihalo niha počasneje, večji $g$ hitreje.« -/
theorem kviz7_obrnjeno (l g : ℝ) (hl : 0 < l) (hg : 0 < g) : (1.2 / 1.5 : ℝ) = 0.8 ∧ nihaj l g < nihaj (9 * l) g ∧
    ∀ g', g < g' → nihaj l g' < nihaj l g := by
  refine ⟨by norm_num, ?_, fun g' h => (primer2_smer l g' g hl hg h).1⟩
  rw [(koren_dolzine l g).2.1]; linarith [nihaj_poz hl hg]

example := (kviz7_obrnjeno 1 1 (by norm_num) (by norm_num)).2.2 2 (by norm_num)

/-- Kviz 7: razmerje časov je √(l₂/l₁)·√(g₁/g₂) = √9·√(1/4) = 1,5, zato 1,5·1,2 = 1,8 s.
trditev: FIZ-SS-4/mesane-maturitetne-naloge#kviz7
besedilo: »$\dfrac{T_2}{T_1} = \sqrt{\dfrac{l_2}{l_1}} \cdot \sqrt{\dfrac{g_1}{g_2}} = \sqrt{9} \cdot \sqrt{\tfrac14} = 1{,}5$, $T_2 = 1{,}5 \cdot 1{,}2\,\mathrm{s} = 1{,}8\,\mathrm{s}$.« -/
theorem kviz7 (l₁ g₁ l₂ g₂ : ℝ) (hl : 0 < l₁) (hg : 0 < g₁) (h₁ : nihaj l₁ g₁ = 1.2) (hl₂ : l₂ = 9 * l₁) (hg₂ : g₂ = 4 * g₁) :
    nihaj l₂ g₂ / nihaj l₁ g₁ = √(l₂ / l₁) * √(g₁ / g₂) ∧ √(l₂ / l₁) * √(g₁ / g₂) = √9 * √(1 / 4) ∧ √9 * √(1 / 4) = 1.5 ∧
    nihaj l₂ g₂ = 1.5 * 1.2 ∧ (1.5 : ℝ) * 1.2 = 1.8 := by
  subst hl₂ hg₂
  have a : 9 * l₁ / l₁ = 9 := mul_div_cancel_right₀ _ hl.ne'
  have b : g₁ / (4 * g₁) = 1 / 4 := by rw [div_mul_cancel_right₀ hg.ne', one_div]
  have c : √9 * √(1 / 4) = 1.5 := by
    rw [koren_kv (x := 9) (y := 3) (by norm_num) (by norm_num), koren_kv (x := 1 / 4) (y := 1 / 2) (by norm_num) (by norm_num)]
    norm_num
  refine ⟨?_, by rw [a, b], c, by rw [stirje, h₁], by norm_num⟩
  rw [a, b, c, stirje, mul_div_cancel_right₀ _ (nihaj_poz hl hg).ne']

example := kviz7 ((1.2 / (2 * π)) ^ 2) 1 _ _ (by have := pi_pos; positivity) (by norm_num) (obstaja 1.2 (by norm_num)) rfl rfl

end Evklid.Lekcije.FIZ_SS_4.MesaneMaturitetneNaloge
