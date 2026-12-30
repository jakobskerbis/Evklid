/-
vir: content/lessons/FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza.md
sha256: 3dfe738117472705de052e0cd497e87031492272d5fe6f78fabb3992e2b1de61
Model: dimenzija je trojica realnih eksponentov (L, M, T) (`Dim`); zmnožek količin sešteje eksponente, potenca jih pomnoži, brezdimenzijsko
število ima 0. `faktor d x y z` = x^L·y^M·z^T je faktor, s katerim se spremeni številska vrednost količine z dimenzijo d, če enote za dolžino,
maso in čas zamenjamo z x-, y- in z-krat manjšimi. Enačba je dimenzijsko pravilna, če velja v vseh enotah; to je v izrekih `nastavek-…`
dokazano enakovredno enačbam za eksponente. Red velikosti (`Red x k`): x = a·10ⁿ, 1 ≤ a < 10, k = n pri a < √10, sicer n + 1.
Ostalo so realna števila v enotah iz lekcije. Zaokrožene vrednosti so meje na zapisana mesta.
Ni v Leanu: ocene kot podatki (utripni volumen, krvni tlak, gostote), da se napake ocen delno izničijo, Poiseuillova konstanta π/8 in konstanta
2π nihala (teorija), pravilo o seštevanju količin kot dogovor, primerjava s krvnim tlakom, zgodbe, risbe, simulacija, postopki. Meja 3,16 v pravilu
za red velikosti je zaokrožen √10; dokazano je pravilo z √10.
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false

namespace Evklid.Lekcije.FIZ_TEK_SS.OcenjevanjeInDimenzijskaAnaliza

open Real Filter Topology

/-! ## Osnove -/

/-- Dimenzija: eksponenti pri L, M in T. -/
abbrev Dim := ℝ × ℝ × ℝ
/-- Dolžina. -/
def dL : Dim := (1, 0, 0)
/-- Masa. -/
def dM : Dim := (0, 1, 0)
/-- Čas. -/
def dT : Dim := (0, 0, 1)
/-- Hitrost: pot, deljena s časom. -/
def dv : Dim := dL - dT
/-- Pospešek: hitrost, deljena s časom. -/
def da : Dim := dv - dT
/-- Sila: masa krat pospešek. -/
def dF : Dim := dM + da
/-- Tlak: sila, deljena s ploščino. -/
def dp : Dim := dF - (2 : ℝ) • dL
/-- Delo ali energija: sila krat pot. -/
def dW : Dim := dF + dL
/-- Gostota: masa, deljena s prostornino. -/
def drho : Dim := dM - (3 : ℝ) • dL
/-- Viskoznost: tlak krat čas. -/
def deta : Dim := dp + dT
/-- Pretok: prostornina, deljena s časom. -/
def dQ : Dim := (3 : ℝ) • dL - dT

/-- Dimenzije iz definicij količin.
pomozno -/
theorem dim : dv = (1, 0, -1) ∧ da = (1, 0, -2) ∧ dF = (1, 1, -2) ∧ dp = (-1, 1, -2) ∧ dW = (2, 1, -2) ∧ drho = (-3, 1, 0) ∧
    deta = (-1, 1, -1) ∧ dQ = (3, 0, -1) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    simp only [dv, da, dF, dp, dW, drho, deta, dQ, dL, dM, dT, Prod.mk_add_mk, Prod.mk_sub_mk, Prod.smul_mk, smul_eq_mul, Prod.mk.injEq] <;> norm_num

/-- Faktor, s katerim se pri zamenjavi enot spremeni vrednost količine z dimenzijo d. -/
noncomputable def faktor (d : Dim) (x y z : ℝ) : ℝ := x ^ d.1 * y ^ d.2.1 * z ^ d.2.2

/-- pomozno -/
theorem faktor_poz (d : Dim) {x y z : ℝ} (hx : 0 < x) (hy : 0 < y) (hz : 0 < z) : 0 < faktor d x y z := by unfold faktor; positivity
/-- pomozno -/
theorem faktor_pot (d : Dim) {x y z : ℝ} (a : ℝ) (hx : 0 < x) (hy : 0 < y) (hz : 0 < z) : faktor d x y z ^ a = faktor (a • d) x y z := by
  unfold faktor
  rw [Real.mul_rpow (by positivity) (by positivity), Real.mul_rpow (by positivity) (by positivity), ← Real.rpow_mul hx.le, ← Real.rpow_mul hy.le,
    ← Real.rpow_mul hz.le]
  simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul, mul_comm a]
/-- pomozno -/
theorem faktor_zmn (d e : Dim) {x y z : ℝ} (hx : 0 < x) (hy : 0 < y) (hz : 0 < z) :
    faktor d x y z * faktor e x y z = faktor (d + e) x y z := by
  unfold faktor
  simp only [Prod.fst_add, Prod.snd_add, Real.rpow_add hx, Real.rpow_add hy, Real.rpow_add hz]; ring

/-- pomozno -/
theorem faktor_enak (d e : Dim) : (∀ x y z : ℝ, 0 < x → 0 < y → 0 < z → faktor d x y z = faktor e x y z) ↔ d = e := by
  constructor
  · intro h
    have k : ∀ p q : ℝ, (2 : ℝ) ^ p = 2 ^ q → p = q := fun p q hh => by
      have := congrArg (Real.logb 2) hh
      rwa [Real.logb_rpow (by norm_num) (by norm_num), Real.logb_rpow (by norm_num) (by norm_num)] at this
    have a := h 2 1 1 (by norm_num) one_pos one_pos
    have b := h 1 2 1 one_pos (by norm_num) one_pos
    have c := h 1 1 2 one_pos one_pos (by norm_num)
    simp only [faktor, Real.one_rpow, one_mul, mul_one] at a b c
    exact Prod.ext (k _ _ a) (Prod.ext (k _ _ b) (k _ _ c))
  · rintro rfl x y z _ _ _; rfl

/-- Nastavek C·u^a·v^b·w^c za količino z dimenzijo d velja v vseh enotah natanko tedaj, ko se ujemajo eksponenti.
pomozno -/
theorem nastavek (d d₁ d₂ d₃ : Dim) (C u v w a b c : ℝ) (hC : C ≠ 0) (hu : 0 < u) (hv : 0 < v) (hw : 0 < w) :
    (∀ x y z : ℝ, 0 < x → 0 < y → 0 < z → C * (faktor d₁ x y z * u) ^ a * (faktor d₂ x y z * v) ^ b * (faktor d₃ x y z * w) ^ c =
      faktor d x y z * (C * u ^ a * v ^ b * w ^ c)) ↔ a • d₁ + b • d₂ + c • d₃ = d := by
  rw [← faktor_enak]
  have hm : C * u ^ a * v ^ b * w ^ c ≠ 0 := by
    have : 0 < u ^ a * v ^ b * w ^ c := by positivity
    rw [mul_assoc, mul_assoc, ← mul_assoc (u ^ a)]; exact mul_ne_zero hC this.ne'
  refine forall_congr' fun x => forall_congr' fun y => forall_congr' fun z => forall_congr' fun hx => forall_congr' fun hy => forall_congr' fun hz => ?_
  have e : C * (faktor d₁ x y z * u) ^ a * (faktor d₂ x y z * v) ^ b * (faktor d₃ x y z * w) ^ c =
      faktor (a • d₁ + b • d₂ + c • d₃) x y z * (C * u ^ a * v ^ b * w ^ c) := by
    rw [Real.mul_rpow (faktor_poz _ hx hy hz).le hu.le, Real.mul_rpow (faktor_poz _ hx hy hz).le hv.le,
      Real.mul_rpow (faktor_poz _ hx hy hz).le hw.le, faktor_pot _ _ hx hy hz, faktor_pot _ _ hx hy hz, faktor_pot _ _ hx hy hz,
      ← faktor_zmn _ _ hx hy hz, ← faktor_zmn _ _ hx hy hz]; ring
  rw [e]
  exact mul_left_inj' hm

/-- Red velikosti pozitivnega števila x je 10^k. -/
def Red (x : ℝ) (k : ℤ) : Prop :=
  ∃ (a : ℝ) (n : ℤ), 1 ≤ a ∧ a < 10 ∧ x = a * 10 ^ n ∧ ((a < √10 ∧ k = n) ∨ (√10 ≤ a ∧ k = n + 1))

/-- pomozno -/
theorem koren10 : 3.162 < √10 ∧ √10 < 3.163 :=
  ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).2 (by norm_num)⟩

/-- pomozno -/
theorem red_meje {x : ℝ} {k : ℤ} (h : Red x k) : (10 : ℝ) ^ k ≤ √10 * x ∧ x < √10 * 10 ^ k := by
  obtain ⟨a, n, h1, h2, rfl, h | h⟩ := h
  · obtain ⟨h3, rfl⟩ := h
    have p : (0 : ℝ) < 10 ^ k := by positivity
    have := koren10.1
    constructor
    · nlinarith [mul_pos (show (0 : ℝ) < √10 * a - 1 by nlinarith) p]
    · exact mul_lt_mul_of_pos_right h3 p
  · obtain ⟨h3, rfl⟩ := h
    have p : (0 : ℝ) < 10 ^ n := by positivity
    have q := Real.mul_self_sqrt (show (0 : ℝ) ≤ 10 by norm_num)
    rw [zpow_add_one₀ (by norm_num)]
    constructor
    · have : (10 : ℝ) ≤ √10 * a := by rw [← q]; gcongr; rw [q]
      nlinarith
    · nlinarith [koren10.1]

/-- pomozno -/
theorem red_enolicen {x : ℝ} {j k : ℤ} (h : Red x j) (h' : Red x k) : j = k := by
  have key : ∀ {j k : ℤ}, Red x j → Red x k → j ≤ k := fun {j k} h h' => by
    have a := (red_meje h).1
    have b := (red_meje h').2
    have q := Real.mul_self_sqrt (show (0 : ℝ) ≤ 10 by norm_num)
    have : (10 : ℝ) ^ j < 10 ^ (k + 1) := by
      rw [zpow_add_one₀ (by norm_num)]
      calc (10 : ℝ) ^ j ≤ √10 * x := a
        _ < √10 * (√10 * 10 ^ k) := by gcongr
        _ = 10 ^ k * 10 := by rw [← mul_assoc, q]; ring
    have := (zpow_lt_zpow_iff_right₀ (by norm_num : (1 : ℝ) < 10)).1 this
    omega
  exact le_antisymm (key h h') (key h' h)

/-- pomozno -/
theorem red_spodaj (a : ℝ) (n : ℤ) (h1 : 1 ≤ a) (h2 : a ≤ 3.162) : Red (a * 10 ^ n) n :=
  ⟨a, n, h1, by linarith, rfl, Or.inl ⟨by linarith [koren10.1], rfl⟩⟩
/-- pomozno -/
theorem red_zgoraj (a : ℝ) (n : ℤ) (h1 : 3.163 ≤ a) (h2 : a < 10) : Red (a * 10 ^ n) (n + 1) :=
  ⟨a, n, by linarith, h2, rfl, Or.inr ⟨by linarith [koren10.2], rfl⟩⟩

/-- Red velikosti obstaja za vsak x > 0.
pomozno -/
theorem red_obstaja (x : ℝ) (hx : 0 < x) : ∃ k, Red x k := by
  obtain ⟨n, h1, h2⟩ := exists_mem_Ico_zpow hx (by norm_num : (1 : ℝ) < 10)
  have p : (0 : ℝ) < 10 ^ n := by positivity
  rw [zpow_add_one₀ (by norm_num)] at h2
  have a1 : 1 ≤ x / 10 ^ n := by rwa [one_le_div p]
  have a2 : x / 10 ^ n < 10 := by rw [div_lt_iff₀ p]; linarith
  have e : x = x / 10 ^ n * 10 ^ n := by field_simp
  rcases lt_or_ge (x / 10 ^ n) √10 with h | h
  · exact ⟨n, _, n, a1, a2, e, Or.inl ⟨h, rfl⟩⟩
  · exact ⟨n + 1, _, n, a1, a2, e, Or.inr ⟨h, rfl⟩⟩

/-- pomozno -/
theorem red7000 : Red (7 * 10 ^ 3) 4 := by
  have := red_zgoraj 7 3 (by norm_num) (by norm_num)
  norm_num at this ⊢; exact this

/-! ## Razlaga 1 in 2: ocena in red velikosti -/

/-- Razlaga 1: 70 mL na utrip, 70 utripov na minuto, 1440 minut na dan (volumen v mL, 1 L = 1000 mL): na minuto 4900 mL ≈ 5 L, torej približno enkrat
5 L krvi; na dan 7056 L ≈ 7·10³ L z redom velikosti 10⁴, ne 10².
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#srce-ocena
besedilo: »Na minuto srce prečrpa $70 \cdot 70 = 4900\,\mathrm{mL}$, kar je približno $5\,\mathrm{L}$. Toliko krvi ima odrasel v telesu, torej srce vso kri prečrpa približno enkrat na minuto. Ta znani podatek potrdi oceno. V dnevu je to $4{,}9 \cdot 1440 \approx 7 \cdot 10^3\,\mathrm{L}$. Odgovor je »deset tisoč«, ne »sto«.« -/
theorem srce_ocena (Vmin Vdan : ℝ) (h1 : Vmin = 70 * 70) (h2 : Vdan = Vmin / 1000 * 1440) : Vmin = 4900 ∧ |Vmin / 1000 - 5| < 0.5 ∧
    |Vmin / 1000 / 5 - 1| < 0.05 ∧ Vdan = 4.9 * 1440 ∧ |Vdan - 7 * 10 ^ 3| < 0.5 * 10 ^ 3 ∧ Red Vdan 4 ∧ ¬ Red Vdan 2 := by
  have e : Vdan = 7056 := by rw [h2, h1]; norm_num
  have r : Red Vdan 4 := by
    have := red_zgoraj 7.056 3 (by norm_num) (by norm_num)
    rw [e]; norm_num at this ⊢; exact this
  refine ⟨by rw [h1]; norm_num, by rw [h1, abs_lt]; norm_num, by rw [h1, abs_lt]; norm_num, by rw [e]; norm_num, by rw [e, abs_lt]; norm_num, r, fun h => ?_⟩
  have := red_enolicen r h; norm_num at this

example := srce_ocena _ _ rfl rfl

/-- Razlaga 2: vsak x > 0 ima natanko en red velikosti; √10 ≈ 3,16 ni 5 in leži na logaritemski lestvici na sredini med 1 in 10; 7·10³ ima red 10⁴ in mu je
na tej lestvici bližje kot 10³.
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#red-velikosti
besedilo: »Število zapišeš kot $a \cdot 10^n$ z $1 \le a < 10$. Če je $a < \sqrt{10} \approx 3{,}16$, je red velikosti $10^n$, sicer $10^{n+1}$. Meja ni $5$, ker so redi velikosti enakomerno razporejeni na logaritemski lestvici: $\sqrt{10}$ leži natanko na sredini med $1$ in $10$. Zato je $7 \cdot 10^3$ bližje $10^4$ kot $10^3$.« -/
theorem red_velikosti : (∀ x : ℝ, 0 < x → ∃! k, Red x k) ∧ |√10 - 3.16| < 0.005 ∧ √10 ≠ 5 ∧
    logb 10 √10 = (logb 10 1 + logb 10 10) / 2 ∧ Red (7 * 10 ^ 3) 4 ∧
    |logb 10 (7 * 10 ^ 3) - logb 10 (10 ^ 4)| < |logb 10 (7 * 10 ^ 3) - logb 10 (10 ^ 3)| := by
  have k := koren10
  have p : ∀ n : ℕ, logb 10 ((10 : ℝ) ^ n) = n := fun n => by rw [← Real.rpow_natCast, Real.logb_rpow (by norm_num) (by norm_num)]
  have s : logb 10 √10 = 1 / 2 := by rw [Real.sqrt_eq_rpow, Real.logb_rpow (by norm_num) (by norm_num)]
  have s7 : 1 / 2 < logb 10 7 := by rw [← s]; exact Real.logb_lt_logb (by norm_num) (by positivity) (by linarith [k.2])
  have s8 : logb 10 7 < 1 := by
    have := Real.logb_lt_logb (b := 10) (by norm_num) (by norm_num : (0 : ℝ) < 7) (by norm_num : (7 : ℝ) < 10)
    rwa [Real.logb_self_eq_one (by norm_num)] at this
  refine ⟨fun x hx => ?_, by rw [abs_lt]; constructor <;> linarith [k.1, k.2], fun h => by linarith [k.2], ?_, red7000, ?_⟩
  · obtain ⟨n, hn⟩ := red_obstaja x hx
    exact ⟨n, hn, fun m hm => red_enolicen hm hn⟩
  · rw [s, Real.logb_one, Real.logb_self_eq_one (by norm_num)]; norm_num
  · rw [Real.logb_mul (by norm_num) (by norm_num), p, p]
    push_cast
    rw [abs_of_neg (by linarith), abs_of_pos (by linarith)]; linarith

example := red_velikosti.1 7 (by norm_num)

/-- Razlaga 2: geometrijska sredina je od obeh mej oddaljena za isti faktor; med 10 in 1000 je 100, 500 pa ne.
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#geometrijska-sredina
besedilo: »Med $10$ in $1000$ je dobra ocena $100$, ne $500$.« -/
theorem geometrijska_sredina (a b : ℝ) (ha : 0 < a) (hb : 0 < b) : √(a * b) / a = b / √(a * b) ∧ √(10 * 1000) = 100 ∧
    (100 / 10 : ℝ) = 1000 / 100 ∧ (500 / 10 : ℝ) ≠ 1000 / 500 := by
  refine ⟨?_, ?_, by norm_num, by norm_num⟩
  · rw [div_eq_div_iff ha.ne' (by positivity), Real.mul_self_sqrt (by positivity)]; ring
  · rw [show (10 * 1000 : ℝ) = 100 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

example := geometrijska_sredina 10 1000 (by norm_num) (by norm_num)

/-- Razlaga 2 (premica eksponentov): točki n in n + 3 pomenita razmerje 1000; aorta 10⁻² in krvnička 10⁻⁵.
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#premica-razmerje
besedilo: »Med dvema točkama, ki sta tri enote narazen, je razmerje dolžin $10^3 = 1000$. Premer aorte je po redu velikosti tisočkrat večji od krvničke.« -/
theorem premica_razmerje (n : ℤ) : (10 : ℝ) ^ (n + 3) / 10 ^ n = 10 ^ 3 ∧ (10 ^ 3 : ℝ) = 1000 ∧ (10 : ℝ) ^ (-2 : ℤ) / 10 ^ (-5 : ℤ) = 1000 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  rw [zpow_add₀ (by norm_num), mul_comm, mul_div_assoc, div_self (by positivity)]; norm_num

/-- Premisli o kapljicah: 5 L = 5000 mL.
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#kapljice
besedilo: »$\dfrac{5000\,\mathrm{mL}}{0{,}05\,\mathrm{mL}} = 10^5$. Red velikosti je sto tisoč« -/
theorem kapljice : (5 * 1000 : ℝ) = 5000 ∧ (5000 / 0.05 : ℝ) = 10 ^ 5 ∧ Red (5000 / 0.05) 5 ∧ (10 ^ 5 : ℝ) = 100000 := by
  refine ⟨by norm_num, by norm_num, ?_, by norm_num⟩
  have := red_spodaj 1 5 (by norm_num) (by norm_num)
  norm_num at this ⊢; exact this

/-! ## Razlaga 3 in 4: dimenzije -/

/-- Razlaga 3: hitrost je pot, deljena s časom.
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#dimenzija-hitrosti
besedilo: »Hitrost ima dimenzijo $[v] = \mathrm{L\,T^{-1}}$, ker je pot deljena s časom.« -/
theorem dimenzija_hitrosti : dL - dT = (1 : ℝ) • dL + (-1 : ℝ) • dT := by
  simp only [dL, dT, Prod.mk_add_mk, Prod.mk_sub_mk, Prod.smul_mk, smul_eq_mul, Prod.mk.injEq]; norm_num

/-- Razlaga 3, preglednica: sila je masa krat pospešek (hitrost na čas).
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#dimenzija-sile
besedilo: »| sila $F$ | $\mathrm{N} = \mathrm{kg\,m\,s^{-2}}$ | $\mathrm{M\,L\,T^{-2}}$ |« -/
theorem dimenzija_sile : dM + (dL - dT - dT) = (1 : ℝ) • dM + (1 : ℝ) • dL + (-2 : ℝ) • dT := by
  simp only [dL, dM, dT, Prod.mk_add_mk, Prod.mk_sub_mk, Prod.smul_mk, smul_eq_mul, Prod.mk.injEq]; norm_num

/-- Razlaga 3, preglednica: tlak je sila na ploščino.
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#dimenzija-tlaka
besedilo: »| tlak $p$ | $\mathrm{Pa} = \mathrm{N/m^2}$ | $\mathrm{M\,L^{-1}\,T^{-2}}$ |« -/
theorem dimenzija_tlaka : dF - (2 : ℝ) • dL = (1 : ℝ) • dM + (-1 : ℝ) • dL + (-2 : ℝ) • dT := by
  rw [dim.2.2.1]; simp only [dL, dM, dT, Prod.mk_add_mk, Prod.mk_sub_mk, Prod.smul_mk, smul_eq_mul, Prod.mk.injEq]; norm_num

/-- Razlaga 3, preglednica: energija je sila krat pot.
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#dimenzija-energije
besedilo: »| energija $W$ | $\mathrm{J} = \mathrm{N\,m}$ | $\mathrm{M\,L^2\,T^{-2}}$ |« -/
theorem dimenzija_energije : dF + dL = (1 : ℝ) • dM + (2 : ℝ) • dL + (-2 : ℝ) • dT := by
  rw [dim.2.2.1]; simp only [dL, dM, dT, Prod.mk_add_mk, Prod.mk_sub_mk, Prod.smul_mk, smul_eq_mul, Prod.mk.injEq]; norm_num

/-- Razlaga 3: krožna frekvenca (1/čas) krat čas je brez dimenzije, sam čas pa ne.
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#omega-t
besedilo: »krožna frekvenca $\omega$ ima enoto $\mathrm{s^{-1}}$, zato je $\omega t$ brez dimenzije.« -/
theorem omega_t : -dT + dT = 0 ∧ dT ≠ 0 := by
  refine ⟨neg_add_cancel _, fun h => ?_⟩
  have := congrArg (fun d : Dim => d.2.2) h
  simp [dT] at this

/-- Razlaga 4: a·t² ima dimenzijo L (število 1/2 je ne spremeni); pri gibanju iz mirovanja s stalnim pospeškom a ≠ 0 je pot ob t ≠ 0 enaka at²/2 in ne at².
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#polovica
besedilo: »Formuli $s = a t^2$ in $s = \frac{1}{2} a t^2$ imata obe na desni dimenzijo L. Le druga je pravilna.« -/
theorem polovica (a : ℝ) (s v : ℝ → ℝ) (hs : ∀ t, HasDerivAt s (v t) t) (hv : ∀ t, HasDerivAt v a t) (s0 : s 0 = 0) (v0 : v 0 = 0) (ha : a ≠ 0)
    (t : ℝ) (ht : t ≠ 0) : da + (2 : ℝ) • dT = dL ∧ (0 : Dim) + (da + (2 : ℝ) • dT) = dL ∧ s t = 1 / 2 * a * t ^ 2 ∧ s t ≠ a * t ^ 2 := by
  have k : ∀ f : ℝ → ℝ, (∀ t, HasDerivAt f 0 t) → ∀ t, f t = f 0 := fun f h t =>
    is_const_of_deriv_eq_zero (fun t => (h t).differentiableAt) (fun t => (h t).deriv) t 0
  have e1 : ∀ t, v t = a * t := fun t => by
    have := k (fun t => v t - a * t) (fun t => ((hv t).sub ((hasDerivAt_id' t).const_mul a)).congr_deriv (by ring)) t
    simp only [v0] at this; linarith
  have e2 : s t = 1 / 2 * a * t ^ 2 := by
    have := k (fun t => s t - 1 / 2 * a * t ^ 2) (fun t => ((hs t).sub ((hasDerivAt_pow 2 t).const_mul (1 / 2 * a))).congr_deriv
      (by rw [e1]; push_cast; ring)) t
    simp only [s0] at this; linarith
  have d : da + (2 : ℝ) • dT = dL := by
    rw [dim.2.1]; simp only [dL, dT, Prod.mk_add_mk, Prod.smul_mk, smul_eq_mul, Prod.mk.injEq]; norm_num
  refine ⟨d, by rw [zero_add, d], e2, fun h => ?_⟩
  have : a * t ^ 2 ≠ 0 := by positivity
  exact this (by linarith)

example := polovica 2 (fun t => t ^ 2) (fun t => 2 * t) (fun t => (hasDerivAt_pow 2 t).congr_deriv (by push_cast; ring))
  (fun t => ((hasDerivAt_id' t).const_mul 2).congr_deriv (by ring)) (by norm_num) (by norm_num) (by norm_num) 1 (by norm_num)

/-- pomozno -/
theorem nihalo (a b c : ℝ) : a • dL + b • dM + c • da = dT ↔ a = 1 / 2 ∧ b = 0 ∧ c = -1 / 2 := by
  rw [dim.2.1]
  simp only [dL, dM, dT, Prod.mk_add_mk, Prod.smul_mk, smul_eq_mul, Prod.mk.injEq]
  constructor
  · rintro ⟨h1, h2, h3⟩; refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨rfl, rfl, rfl⟩; norm_num

/-- pomozno -/
theorem koren_kol (l g : ℝ) (hl : 0 < l) (hg : 0 < g) : l ^ (1 / 2 : ℝ) * g ^ (-1 / 2 : ℝ) = √(l / g) := by
  rw [show (-1 / 2 : ℝ) = -(1 / 2) by norm_num, Real.rpow_neg hg.le, ← Real.sqrt_eq_rpow, ← Real.sqrt_eq_rpow, Real.sqrt_div hl.le]; rfl

/-- Razlaga 4: enačba t₀ = C l^a m^b g^c velja v vseh enotah (števila se ob zamenjavi enot pomnožijo s svojimi faktorji) natanko pri a = 1/2, b = 0, c = −1/2.
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#nastavek-nihalo
besedilo: »$$t_0 = C\,l^a m^b g^c$$« -/
theorem nastavek_nihalo (C l m g a b c : ℝ) (hC : C ≠ 0) (hl : 0 < l) (hm : 0 < m) (hg : 0 < g) :
    (∀ x y z : ℝ, 0 < x → 0 < y → 0 < z → C * (faktor dL x y z * l) ^ a * (faktor dM x y z * m) ^ b * (faktor da x y z * g) ^ c =
      faktor dT x y z * (C * l ^ a * m ^ b * g ^ c)) ↔ a = 1 / 2 ∧ b = 0 ∧ c = -1 / 2 := by
  rw [nastavek dT dL dM da C l m g a b c hC hl hm hg, nihalo]

example := nastavek_nihalo 1 1 1 10 (1 / 2) 0 (-1 / 2) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 4: sistem za eksponente in rezultat C√(l/g), v katerem mase ni.
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#eksponenti-nihalo
besedilo: »Dimenzije: $\mathrm{T} = \mathrm{L}^a\,\mathrm{M}^b\,(\mathrm{L\,T^{-2}})^c$. Eksponenti morajo biti na obeh straneh enaki. Pri M: $b = 0$. Pri T: $-2c = 1$, torej $c = -\frac{1}{2}$. Pri L: $a + c = 0$, torej $a = \frac{1}{2}$. Dobiš $t_0 = C\sqrt{l/g}$, kjer je $C$ brezdimenzijska konstanta. Masa ne vpliva.« -/
theorem eksponenti_nihalo (a b c C l m g : ℝ) (hl : 0 < l) (hg : 0 < g) (h : dT = a • dL + b • dM + c • (dL + (-2 : ℝ) • dT)) :
    b = 0 ∧ -2 * c = 1 ∧ c = -1 / 2 ∧ a + c = 0 ∧ a = 1 / 2 ∧ C * l ^ a * m ^ b * g ^ c = C * √(l / g) := by
  have e : dL + (-2 : ℝ) • dT = da := by
    rw [dim.2.1]; simp only [dL, dT, Prod.mk_add_mk, Prod.smul_mk, smul_eq_mul, Prod.mk.injEq]; norm_num
  rw [e] at h
  obtain ⟨rfl, rfl, rfl⟩ := (nihalo a b c).1 h.symm
  refine ⟨rfl, by norm_num, rfl, by norm_num, rfl, ?_⟩
  rw [Real.rpow_zero, mul_one, mul_assoc, koren_kol l g hl hg]

example := eksponenti_nihalo (1 / 2) 0 (-1 / 2) 1 1 1 10 (by norm_num) (by norm_num)
  (by simp only [dL, dM, dT, Prod.mk_add_mk, Prod.smul_mk, smul_eq_mul, Prod.mk.injEq]; norm_num)

/-- Razlaga 4 (simulacija): z neničelnim eksponentom mase se dimenziji ne ujemata pri nobenih a in c.
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#masa-nic
besedilo: »ujemanje pokvari pri vsakem eksponentu mase razen $0$.« -/
theorem masa_nic (b : ℝ) (hb : b ≠ 0) (a c : ℝ) : a • dL + b • dM + c • da ≠ dT := fun h => hb ((nihalo a b c).1 h).2.1

example := masa_nic 1 (by norm_num) 0 0

/-- pomozno -/
theorem valovi (a b : ℝ) : a • dL + b • da = dv ↔ a = 1 / 2 ∧ b = 1 / 2 := by
  rw [dim.2.1, dim.1]
  simp only [dL, Prod.mk_add_mk, Prod.smul_mk, smul_eq_mul, Prod.mk.injEq]
  constructor
  · rintro ⟨h1, h2, h3⟩; constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; norm_num

/-- Premisli o valovih: iz dimenzij sledita a = b = 1/2; dvakratna valovna dolžina da hitrost, večjo za faktor √2 ≈ 1,4 (ne 2).
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#valovi-voda
besedilo: »Ne. Iz $v = C\,\lambda^a g^b$ dobiš pri T $b = \frac{1}{2}$, pri L $a = \frac{1}{2}$. Hitrost je sorazmerna s $\sqrt{\lambda}$, zato se pri dvakrat daljših valovih poveča le za faktor $\sqrt{2} \approx 1{,}4$.« -/
theorem valovi_voda (a b C lam g : ℝ) (hC : 0 < C) (hl : 0 < lam) (hg : 0 < g) (h : a • dL + b • da = dv) : b = 1 / 2 ∧ a = 1 / 2 ∧
    C * lam ^ a * g ^ b = C * √g * √lam ∧ C * (2 * lam) ^ a * g ^ b = √2 * (C * lam ^ a * g ^ b) ∧
    C * (2 * lam) ^ a * g ^ b ≠ 2 * (C * lam ^ a * g ^ b) ∧ |√2 - 1.4| < 0.05 := by
  obtain ⟨rfl, rfl⟩ := (valovi a b).1 h
  have s1 : (1.41 : ℝ) < √2 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have s2 : √2 < 1.42 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  have e : C * (2 * lam) ^ (1 / 2 : ℝ) * g ^ (1 / 2 : ℝ) = √2 * (C * lam ^ (1 / 2 : ℝ) * g ^ (1 / 2 : ℝ)) := by
    rw [Real.mul_rpow (by norm_num) hl.le, ← Real.sqrt_eq_rpow 2]; ring
  refine ⟨rfl, rfl, ?_, e, fun h => ?_, by rw [abs_lt]; constructor <;> linarith⟩
  · rw [← Real.sqrt_eq_rpow, ← Real.sqrt_eq_rpow]; ring
  · rw [e] at h
    have : 0 < C * lam ^ (1 / 2 : ℝ) * g ^ (1 / 2 : ℝ) := by positivity
    have := mul_right_cancel₀ this.ne' h
    linarith

example := valovi_voda (1 / 2) (1 / 2) 1 1 10 (by norm_num) (by norm_num) (by norm_num) ((valovi _ _).2 ⟨rfl, rfl⟩)

/-- Razlaga 5: mejna primera moči na porabniku (Ri > 0): pri R → 0 in pri R → ∞ gre P proti 0.
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#mejni-primeri
besedilo: »Moč na porabniku $P = \frac{U_g^2 R}{(R + R_i)^2}$ mora iti proti $0$ pri $R \to 0$ (kratek stik, na porabniku ni napetosti) in pri $R \to \infty$ (ni toka). Formula oboje izpolni« -/
theorem mejni_primeri (Ug Ri : ℝ) (hi : 0 < Ri) : Tendsto (fun R => Ug ^ 2 * R / (R + Ri) ^ 2) (𝓝 0) (𝓝 0) ∧
    Tendsto (fun R => Ug ^ 2 * R / (R + Ri) ^ 2) atTop (𝓝 0) := by
  constructor
  · have c : ContinuousAt (fun R => Ug ^ 2 * R / (R + Ri) ^ 2) 0 := by
      refine ContinuousAt.div (by fun_prop) (by fun_prop) (by simpa using hi.ne')
    simpa [ContinuousAt] using c
  · have b : Tendsto (fun R => Ug ^ 2 / (R + Ri)) atTop (𝓝 0) :=
      Tendsto.const_div_atTop (tendsto_atTop_add_const_right _ Ri tendsto_id) _
    refine squeeze_zero' ?_ ?_ b
    · filter_upwards [eventually_gt_atTop 0] with R hR; positivity
    · filter_upwards [eventually_gt_atTop 0] with R hR
      rw [div_le_div_iff₀ (by positivity) (by positivity)]
      have : 0 ≤ Ug ^ 2 * (R + Ri) * Ri := by positivity
      nlinarith

example := mejni_primeri 12 4 (by norm_num)

/-- Razlaga 5: pri t₀ = C√(l/g), C > 0, ima daljše nihalo daljši nihajni čas (niha počasneje).
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#daljse-nihalo
besedilo: »Daljše nihalo mora nihati počasneje. Če ti iz rezultata sledi obratno, si se zmotil.« -/
theorem daljse_nihalo (C l l' g : ℝ) (hC : 0 < C) (hl : 0 < l) (hg : 0 < g) (h : l < l') : C * √(l / g) < C * √(l' / g) := by
  have : √(l / g) < √(l' / g) := Real.sqrt_lt_sqrt (by positivity) (by gcongr)
  gcongr

example := daljse_nihalo 6 1 2 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Primer 1: srce -/

/-- Primer 1, korak 1.
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#primer1-leto
besedilo: »Čas pretvorimo v minute, ker je frekvenca na minuto: $1$ leto ima $60 \cdot 24 \cdot 365 = 525\,600$ minut.« -/
theorem primer1_leto : 60 * 24 * 365 = 525600 := by norm_num

/-- Primer 1, korak 2.
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#primer1-dan
besedilo: »Vmesne vrednosti so uporabne za preizkus: v eni uri je $70 \cdot 60 = 4200$ utripov, v enem dnevu $4200 \cdot 24 = 100\,800 \approx 10^5$.« -/
theorem primer1_dan : 70 * 60 = 4200 ∧ 4200 * 24 = 100800 ∧ |(100800 : ℝ) - 10 ^ 5| < 0.05 * 10 ^ 5 := by
  refine ⟨by norm_num, by norm_num, by rw [abs_lt]; norm_num⟩

/-- Primer 1, korak 3.
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#primer1-v-letu
besedilo: »V enem letu: $100\,800 \cdot 365 \approx 3{,}7 \cdot 10^7$.« -/
theorem primer1_v_letu : |(100800 * 365 : ℝ) - 3.7 * 10 ^ 7| < 0.05 * 10 ^ 7 := by rw [abs_lt]; norm_num

/-- Primer 1, korak 4: f = 70 na minuto, t = 80 let v minutah.
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#primer1-utripi
besedilo: »V $80$ letih je $80 \cdot 525\,600$ minut, zato $N = 70 \cdot 60 \cdot 24 \cdot 365 \cdot 80$, kar je $2\,943\,360\,000 \approx 2{,}9 \cdot 10^9$.« -/
theorem primer1_utripi (N t : ℝ) (ht : t = 80 * 525600) (hN : N = 70 * t) :
    N = 70 * 60 * 24 * 365 * 80 ∧ N = 2943360000 ∧ |N - 2.9 * 10 ^ 9| < 0.05 * 10 ^ 9 := by
  rw [hN, ht, abs_lt]; norm_num

example := primer1_utripi _ _ rfl rfl

/-- pomozno -/
theorem red_N : Red 2943360000 9 := by
  have := red_spodaj 2.94336 9 (by norm_num) (by norm_num)
  norm_num at this ⊢; exact this

/-- Primer 1, korak 5: red velikosti števila 2 943 360 000 (a = 2,94… < √10).
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#primer1-red
besedilo: »Ker je $2{,}9 < 3{,}16$, je red velikosti $10^9$.« -/
theorem primer1_red : (2.9 : ℝ) < 3.16 ∧ (2.94336 : ℝ) < √10 ∧ Red 2943360000 9 ∧ ∀ k, Red 2943360000 k → k = 9 :=
  ⟨by norm_num, by linarith [koren10.1], red_N, fun _ h => red_enolicen h red_N⟩

example := primer1_red.2.2.2 9 red_N

/-- Primer 1, odgovor: približno tri milijarde (na milijardo).
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#primer1-odgovor
besedilo: »srce v življenju utripne približno tri milijarde krat, red velikosti je $10^9$.« -/
theorem primer1_odgovor (N : ℝ) (hN : N = 70 * (80 * 525600)) : |N - 3 * 10 ^ 9| < 0.5 * 10 ^ 9 ∧ Red N 9 := by
  have e : N = 2943360000 := by rw [hN]; norm_num
  rw [e]; exact ⟨by rw [abs_lt]; norm_num, red_N⟩

example := primer1_odgovor _ rfl

/-! ## Primer 2: tlak -/

/-- Primer 2: dimenzija tlaka; od obeh kandidatov jo ima ρgh, ρh/g pa ne.
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#primer2-kandidata
besedilo: »Tlak ima dimenzijo $\mathrm{M\,L^{-1}\,T^{-2}}$; kandidata: $\Delta p = \rho g h$ ali $\Delta p = \dfrac{\rho h}{g}$« -/
theorem primer2_kandidata : dp = (1 : ℝ) • dM + (-1 : ℝ) • dL + (-2 : ℝ) • dT ∧ drho + da + dL = dp ∧ drho + dL - da ≠ dp := by
  rw [dim.2.2.2.1, dim.2.2.2.2.2.1, dim.2.1]
  simp only [dL, dM, dT, Prod.mk_add_mk, Prod.mk_sub_mk, Prod.smul_mk, smul_eq_mul, Prod.mk.injEq, ne_eq]; norm_num

/-- Primer 2, korak 1.
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#primer2-prvi
besedilo: »Prvi kandidat: $\left[\frac{\rho h}{g}\right] = \frac{\mathrm{M\,L^{-3}} \cdot \mathrm{L}}{\mathrm{L\,T^{-2}}} = \mathrm{M\,L^{-3}\,T^{2}}$. To ni tlak, zato sošolec nima prav.« -/
theorem primer2_prvi : drho = dM + (-3 : ℝ) • dL ∧ drho + dL - (dL + (-2 : ℝ) • dT) = dM + (-3 : ℝ) • dL + (2 : ℝ) • dT ∧
    dM + (-3 : ℝ) • dL + (2 : ℝ) • dT ≠ dp := by
  rw [dim.2.2.2.1, dim.2.2.2.2.2.1]
  simp only [dL, dM, dT, Prod.mk_add_mk, Prod.mk_sub_mk, Prod.smul_mk, smul_eq_mul, Prod.mk.injEq, ne_eq]; norm_num

/-- Primer 2, korak 2.
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#primer2-drugi
besedilo: »Drugi kandidat: $[\rho g h] = \mathrm{M\,L^{-3}} \cdot \mathrm{L\,T^{-2}} \cdot \mathrm{L} = \mathrm{M\,L^{-1}\,T^{-2}}$. Dimenzija je prava.« -/
theorem primer2_drugi : drho + da + dL = (dM + (-3 : ℝ) • dL) + (dL + (-2 : ℝ) • dT) + dL ∧
    (dM + (-3 : ℝ) • dL) + (dL + (-2 : ℝ) • dT) + dL = dM + (-1 : ℝ) • dL + (-2 : ℝ) • dT ∧ dM + (-1 : ℝ) • dL + (-2 : ℝ) • dT = dp := by
  rw [dim.2.2.2.1, dim.2.2.2.2.2.1, dim.2.1]
  simp only [dL, dM, dT, Prod.mk_add_mk, Prod.mk_sub_mk, Prod.smul_mk, smul_eq_mul, Prod.mk.injEq]; norm_num

/-- Primer 2, korak 3.
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#primer2-vrednost
besedilo: »Vrednost: $\Delta p = 1060 \cdot 9{,}81 \cdot 1{,}3\,\mathrm{Pa} \approx 1{,}35 \cdot 10^4\,\mathrm{Pa}$.« -/
theorem primer2_vrednost : |(1060 * 9.81 * 1.3 : ℝ) - 1.35 * 10 ^ 4| < 0.005 * 10 ^ 4 := by rw [abs_lt]; norm_num

/-- Primer 2, korak 4 (1 mmHg = 133,3 Pa); 13 518 je tlak v Pa, zaokrožen na enoto.
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#primer2-mmhg
besedilo: »V milimetrih živega srebra: $\frac{13\,518}{133{,}3} \approx 101\,\mathrm{mmHg}$.« -/
theorem primer2_mmhg : |(1060 * 9.81 * 1.3 : ℝ) - 13518| < 0.5 ∧ |(13518 / 133.3 : ℝ) - 101| < 0.5 := by
  rw [abs_lt, abs_lt]; norm_num

/-- Primer 2, odgovor: dimenzijsko je pravilna formula ρgh; vrednost na dve mesti in približno 100 mmHg (na 5 mmHg).
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#primer2-odgovor
besedilo: »prav ima sošolka. V stopalih je tlak za približno $1{,}4 \cdot 10^4\,\mathrm{Pa}$ oziroma $100\,\mathrm{mmHg}$ večji kot v višini srca.« -/
theorem primer2_odgovor (p : ℝ) (h : p = 1060 * 9.81 * 1.3) : drho + da + dL = dp ∧ drho + dL - da ≠ dp ∧ |p - 1.4 * 10 ^ 4| < 0.05 * 10 ^ 4 ∧
    |p / 133.3 - 100| < 5 := by
  refine ⟨primer2_kandidata.2.1, primer2_kandidata.2.2, ?_, ?_⟩ <;> rw [h, abs_lt] <;> norm_num

example := primer2_odgovor _ rfl

/-! ## Primer 3: žila -/

/-- pomozno -/
theorem zila (a b c : ℝ) : a • (dp - dL) + b • deta + c • dL = dQ ↔ a = 1 ∧ b = -1 ∧ c = 4 := by
  rw [dim.2.2.2.1, dim.2.2.2.2.2.2.1, dim.2.2.2.2.2.2.2]
  simp only [dL, Prod.mk_add_mk, Prod.mk_sub_mk, Prod.smul_mk, smul_eq_mul, Prod.mk.injEq]
  constructor
  · rintro ⟨h1, h2, h3⟩; refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨rfl, rfl, rfl⟩; norm_num

/-- Primer 3, nastavek: enačba velja v vseh enotah natanko pri a = 1, b = −1, c = 4 (G je padec tlaka na dolžino).
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#primer3-nastavek
besedilo: »$Q = C\left(\dfrac{\Delta p}{l}\right)^{a} \eta^{b} r^{c}$« -/
theorem primer3_nastavek (C G eta r a b c : ℝ) (hC : C ≠ 0) (hG : 0 < G) (he : 0 < eta) (hr : 0 < r) :
    (∀ x y z : ℝ, 0 < x → 0 < y → 0 < z → C * (faktor (dp - dL) x y z * G) ^ a * (faktor deta x y z * eta) ^ b * (faktor dL x y z * r) ^ c =
      faktor dQ x y z * (C * G ^ a * eta ^ b * r ^ c)) ↔ a = 1 ∧ b = -1 ∧ c = 4 := by
  rw [nastavek dQ (dp - dL) deta dL C G eta r a b c hC hG he hr, zila]

example := primer3_nastavek 1 1 1 1 1 (-1) 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, korak 1: enakost eksponentov pri M; pretok mase nima.
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#primer3-masa
besedilo: »Primerjamo eksponente pri M: $a + b = 0$, ker $Q$ mase ne vsebuje.« -/
theorem primer3_masa (a b c : ℝ) (h : a • (dp - dL) + b • deta + c • dL = dQ) : a + b = 0 ∧ dQ.2.1 = 0 := by
  obtain ⟨rfl, rfl, rfl⟩ := (zila a b c).1 h
  exact ⟨by norm_num, by rw [dim.2.2.2.2.2.2.2]⟩

example := primer3_masa 1 (-1) 4 ((zila _ _ _).2 ⟨rfl, rfl, rfl⟩)

/-- Primer 3, korak 2: enakost eksponentov pri T.
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#primer3-cas
besedilo: »Pri T: $-2a - b = -1$. Iz prve enačbe je $b = -a$, torej $-a = -1$ in $a = 1$, $b = -1$.« -/
theorem primer3_cas (a b c : ℝ) (h : a • (dp - dL) + b • deta + c • dL = dQ) : -2 * a - b = -1 ∧ b = -a ∧ -a = -1 ∧ a = 1 ∧ b = -1 := by
  obtain ⟨rfl, rfl, rfl⟩ := (zila a b c).1 h; norm_num

example := primer3_cas 1 (-1) 4 ((zila _ _ _).2 ⟨rfl, rfl, rfl⟩)

/-- Primer 3, korak 3: enakost eksponentov pri L.
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#primer3-dolzina
besedilo: »Pri L: $-2a - b + c = 3$, torej $-2 + 1 + c = 3$ in $c = 4$.« -/
theorem primer3_dolzina (a b c : ℝ) (h : a • (dp - dL) + b • deta + c • dL = dQ) : -2 * a - b + c = 3 ∧ -2 + 1 + c = 3 ∧ c = 4 := by
  obtain ⟨rfl, rfl, rfl⟩ := (zila a b c).1 h; norm_num

example := primer3_dolzina 1 (-1) 4 ((zila _ _ _).2 ⟨rfl, rfl, rfl⟩)

/-- Pretok po dimenzijski analizi.
pomozno -/
theorem pretok (a b c C p l eta r : ℝ) (h : a • (dp - dL) + b • deta + c • dL = dQ) :
    C * (p / l) ^ a * eta ^ b * r ^ c = C * (p * r ^ 4 / (eta * l)) := by
  obtain ⟨rfl, rfl, rfl⟩ := (zila a b c).1 h
  rw [Real.rpow_one, Real.rpow_neg_one, show (4 : ℝ) = ((4 : ℕ) : ℝ) by norm_num, Real.rpow_natCast, div_eq_mul_inv, div_eq_mul_inv, mul_inv]
  ring

/-- Primer 3, korak 4: nastavek z najdenimi eksponenti.
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#primer3-pretok
besedilo: »Dobili smo $Q = C\,\frac{\Delta p\, r^4}{\eta\, l}$« -/
theorem primer3_pretok (a b c C p l eta r : ℝ) (h : a • (dp - dL) + b • deta + c • dL = dQ) :
    C * (p / l) ^ a * eta ^ b * r ^ c = C * (p * r ^ 4 / (eta * l)) := pretok a b c C p l eta r h

example := primer3_pretok 1 (-1) 4 1 1 1 1 1 ((zila _ _ _).2 ⟨rfl, rfl, rfl⟩)

/-- pomozno -/
theorem pretok_razmerje (C p l eta r q : ℝ) (hC : 0 < C) (hp : 0 < p) (hl : 0 < l) (he : 0 < eta) (hr : 0 < r) :
    C * (p * (q * r) ^ 4 / (eta * l)) / (C * (p * r ^ 4 / (eta * l))) = q ^ 4 := by field_simp

/-- Primer 3, korak 5: r₂ = 0,8 r₁ pri istem padcu tlaka.
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#primer3-razmerje
besedilo: »Razmerje pretokov: $\frac{Q_2}{Q_1} = 0{,}8^4 \approx 0{,}41$.« -/
theorem primer3_razmerje (C p l eta r Q₁ Q₂ : ℝ) (hC : 0 < C) (hp : 0 < p) (hl : 0 < l) (he : 0 < eta) (hr : 0 < r)
    (h1 : Q₁ = C * (p * r ^ 4 / (eta * l))) (h2 : Q₂ = C * (p * (0.8 * r) ^ 4 / (eta * l))) : Q₂ / Q₁ = 0.8 ^ 4 ∧ |(0.8 ^ 4 : ℝ) - 0.41| < 0.005 := by
  rw [h1, h2]; exact ⟨pretok_razmerje C p l eta r 0.8 hC hp hl he hr, by rw [abs_lt]; norm_num⟩

example := primer3_razmerje 1 1 1 1 1 _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) rfl rfl

/-- Primer 3, korak 6: ožja žila (r′ < r) prepušča manj.
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#primer3-smer
besedilo: »ožja žila mora prepuščati manj krvi. Ustreza.« -/
theorem primer3_smer (C p l eta r r' : ℝ) (hC : 0 < C) (hp : 0 < p) (hl : 0 < l) (he : 0 < eta) (hr : 0 < r') (h : r' < r) :
    C * (p * r' ^ 4 / (eta * l)) < C * (p * r ^ 4 / (eta * l)) := by gcongr

example := primer3_smer 1 1 1 1 2 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, odgovor: Q je C p/(ηl) krat r⁴; pri 0,8 r pade na 0,4096 (41 %), torej za približno 59 %; za isti pretok pri 0,8 r mora biti padec tlaka večji
za faktor 1/0,4096 ≈ 2,4.
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#primer3-odgovor
besedilo: »pretok je sorazmeren z $r^4$. Pri $20\,\%$ ožji žili pade na $41\,\%$, torej se zmanjša za približno $59\,\%$. Če hoče telo pretok ohraniti, mora padec tlaka narasti za faktor $\frac{1}{0{,}4096} \approx 2{,}4$.« -/
theorem primer3_odgovor (C p p' l eta r : ℝ) (hC : 0 < C) (hp : 0 < p) (hl : 0 < l) (he : 0 < eta) (hr : 0 < r) :
    C * (p * r ^ 4 / (eta * l)) = C * p / (eta * l) * r ^ 4 ∧
      C * (p * (0.8 * r) ^ 4 / (eta * l)) / (C * (p * r ^ 4 / (eta * l))) = 0.4096 ∧ |(0.4096 : ℝ) - 0.41| < 0.005 ∧ |(1 - 0.4096 : ℝ) - 0.59| < 0.005 ∧
      (C * (p' * (0.8 * r) ^ 4 / (eta * l)) = C * (p * r ^ 4 / (eta * l)) ↔ p' = 1 / 0.4096 * p) ∧ |(1 / 0.4096 : ℝ) - 2.4| < 0.05 := by
  refine ⟨by ring, by rw [pretok_razmerje C p l eta r 0.8 hC hp hl he hr]; norm_num, by rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num, ?_,
    by rw [abs_lt]; norm_num⟩
  rw [mul_right_inj' hC.ne', div_left_inj₀ (by positivity), mul_pow, ← mul_assoc, mul_left_inj' (by positivity)]
  constructor <;> intro h <;> norm_num at h ⊢ <;> linarith

example := primer3_odgovor 1 1 1 1 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Primer 4: zrak -/

/-- Primer 4, obrazec: v t minutah je n·t vdihov, vsak s prostornino V₁.
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#primer4-obrazec
besedilo: »$V = n \cdot V_1 \cdot t$« -/
theorem primer4_obrazec (n t : ℕ) (V₁ : ℝ) : ∑ _i ∈ Finset.range (n * t), V₁ = n * V₁ * t := by
  rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul]; push_cast; ring

/-- Primer 4, korak 1.
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#primer4-minuta
besedilo: »V minuti vdihneš $15 \cdot 0{,}5 = 7{,}5\,\mathrm{L}$.« -/
theorem primer4_minuta : ∑ _i ∈ Finset.range 15, (0.5 : ℝ) = 15 * 0.5 ∧ (15 * 0.5 : ℝ) = 7.5 := by
  refine ⟨by rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul]; norm_num, by norm_num⟩

/-- Primer 4, odgovor: dnevna prostornina, red velikosti, m³ (1000 L) in masa pri 1,2 kg/m³.
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#primer4-odgovor
besedilo: »$V = 7{,}5 \cdot 1440 = 10\,800\,\mathrm{L} \approx 1{,}1 \cdot 10^4\,\mathrm{L}$, red velikosti $10^4$. To je okoli $11\,\mathrm{m^3}$; pri gostoti zraka $1{,}2\,\mathrm{kg/m^3}$ približno $13\,\mathrm{kg}$ zraka na dan« -/
theorem primer4_odgovor (V : ℝ) (h : V = ∑ _i ∈ Finset.range (15 * 1440), (0.5 : ℝ)) : V = 7.5 * 1440 ∧ V = 10800 ∧
    |V - 1.1 * 10 ^ 4| < 0.05 * 10 ^ 4 ∧ Red V 4 ∧ |V / 1000 - 11| < 0.5 ∧ |1.2 * (V / 1000) - 13| < 0.5 := by
  have e : V = 10800 := by rw [h, primer4_obrazec 15 1440]; norm_num
  have r : Red V 4 := by
    have := red_spodaj 1.08 4 (by norm_num) (by norm_num)
    rw [e]; norm_num at this ⊢; exact this
  refine ⟨by rw [e]; norm_num, e, ?_, r, ?_, ?_⟩ <;> rw [e, abs_lt] <;> norm_num

example := primer4_odgovor _ rfl

/-! ## Pogoste napake in povzetek -/

/-- Pogosta napaka: red velikosti števila 7·10³ je 10⁴ in ne 10³.
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#napaka-red
besedilo: »Kdor $7 \cdot 10^3$ zaokroži na $10^3$, pogleda le eksponent.« -/
theorem napaka_red : Red (7 * 10 ^ 3) 4 ∧ ¬ Red (7 * 10 ^ 3) 3 :=
  ⟨red7000, fun h => by have := red_enolicen red7000 h; norm_num at this⟩

/-- Pogosta napaka: dva reda velikosti sta faktor 10² = 100.
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#napaka-dva-reda
besedilo: »»dva reda velikosti« pomeni stokrat, ne dvakrat.« -/
theorem napaka_dva_reda (n : ℤ) : (10 : ℝ) ^ (n + 2) = 100 * 10 ^ n ∧ (10 : ℝ) ^ (n + 2) ≠ 2 * 10 ^ n := by
  have p : (0 : ℝ) < 10 ^ n := by positivity
  have e : (10 : ℝ) ^ (n + 2) = 100 * 10 ^ n := by rw [zpow_add₀ (by norm_num)]; norm_num; ring
  exact ⟨e, fun h => by rw [e] at h; linarith⟩

/-- Pogosta napaka: pri 20 % ožji žili pade pretok na 0,8⁴ ≈ 41 % in ne na 80 %.
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#napaka-linearno
besedilo: »»Žila je za $20\,\%$ ožja, torej je pretok za $20\,\%$ manjši.« Narobe: $Q \propto r^4$, zato pade na $41\,\%$. Ko eksponent dobiš, ga vedno uporabi na razmerju.« -/
theorem napaka_linearno (C p l eta r : ℝ) (hC : 0 < C) (hp : 0 < p) (hl : 0 < l) (he : 0 < eta) (hr : 0 < r) :
    C * (p * ((1 - 20 / 100) * r) ^ 4 / (eta * l)) / (C * (p * r ^ 4 / (eta * l))) = 0.4096 ∧ |(0.4096 : ℝ) - 41 / 100| < 0.005 ∧ (0.4096 : ℝ) ≠ 1 - 20 / 100 := by
  refine ⟨by rw [pretok_razmerje C p l eta r _ hC hp hl he hr]; norm_num, by rw [abs_lt]; norm_num, by norm_num⟩

example := napaka_linearno 1 1 1 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek 1: pravilo za red velikosti (natančna meja je √10).
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#povzetek-red
besedilo: »Red velikosti: število $a \cdot 10^n$ ima red $10^n$, če je $a < \sqrt{10} \approx 3{,}16$, sicer $10^{n+1}$.« -/
theorem povzetek_red (a : ℝ) (n : ℤ) (h1 : 1 ≤ a) (h2 : a < 10) : (a < √10 → Red (a * 10 ^ n) n) ∧ (√10 ≤ a → Red (a * 10 ^ n) (n + 1)) ∧
    |√10 - 3.16| < 0.005 :=
  ⟨fun h => ⟨a, n, h1, h2, rfl, Or.inl ⟨h, rfl⟩⟩, fun h => ⟨a, n, h1, h2, rfl, Or.inr ⟨h, rfl⟩⟩, red_velikosti.2.1⟩

example := (povzetek_red 2 5 (by norm_num) (by norm_num)).1 (by linarith [koren10.1])
example := (povzetek_red 7 3 (by norm_num) (by norm_num)).2.1 (by linarith [koren10.2])

/-- Povzetek zgled: eksponenti iz dimenzij dajo t₀ = C√(l/g) in Q = C (Δp/(ηl)) r⁴.
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#povzetek-zgled
besedilo: »Zgled: nihalo $t_0 \propto \sqrt{l/g}$; pretok skozi žilo $Q \propto r^4$.« -/
theorem povzetek_zgled (a b c C l m g a' b' c' C' p s eta r : ℝ) (hl : 0 < l) (hg : 0 < g) (h : a • dL + b • dM + c • da = dT)
    (h' : a' • (dp - dL) + b' • deta + c' • dL = dQ) : C * l ^ a * m ^ b * g ^ c = C * √(l / g) ∧
      C' * (p / s) ^ a' * eta ^ b' * r ^ c' = C' * p / (eta * s) * r ^ 4 := by
  constructor
  · obtain ⟨rfl, rfl, rfl⟩ := (nihalo a b c).1 h
    rw [Real.rpow_zero, mul_one, mul_assoc, koren_kol l g hl hg]
  · rw [pretok a' b' c' C' p s eta r h']; ring

example := povzetek_zgled (1 / 2) 0 (-1 / 2) 1 1 1 10 1 (-1) 4 1 1 1 1 1 (by norm_num) (by norm_num) ((nihalo _ _ _).2 ⟨rfl, rfl, rfl⟩)
  ((zila _ _ _).2 ⟨rfl, rfl, rfl⟩)

/-! ## Drugače: Korak za korakom -/

/-- pomozno -/
theorem pad (a b d : ℝ) : a • dL + b • da + d • dM = dT ↔ a = 1 / 2 ∧ b = -1 / 2 ∧ d = 0 := by
  rw [add_right_comm, nihalo]; tauto

/-- Prosti pad, nastavek: enačba velja v vseh enotah natanko pri a = 1/2, b = −1/2, d = 0.
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#pad-nastavek
besedilo: »Nastavek: $t = C\,h^a g^b m^d$.« -/
theorem pad_nastavek (C h g m a b d : ℝ) (hC : C ≠ 0) (hh : 0 < h) (hg : 0 < g) (hm : 0 < m) :
    (∀ x y z : ℝ, 0 < x → 0 < y → 0 < z → C * (faktor dL x y z * h) ^ a * (faktor da x y z * g) ^ b * (faktor dM x y z * m) ^ d =
      faktor dT x y z * (C * h ^ a * g ^ b * m ^ d)) ↔ a = 1 / 2 ∧ b = -1 / 2 ∧ d = 0 := by
  rw [nastavek dT dL da dM C h g m a b d hC hh hg hm, pad]

example := pad_nastavek 1 5 10 1 (1 / 2) (-1 / 2) 0 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Prosti pad: enačba dimenzij je sistem treh enačb za eksponente pri L, M in T.
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#pad-dimenzije
besedilo: »Dimenzije: $\mathrm{T} = \mathrm{L}^a\,(\mathrm{L\,T^{-2}})^b\,\mathrm{M}^d$.« -/
theorem pad_dimenzije (a b d : ℝ) : dT = a • dL + b • (dL + (-2 : ℝ) • dT) + d • dM ↔ a + b = 0 ∧ d = 0 ∧ -2 * b = 1 := by
  simp only [dL, dM, dT, Prod.mk_add_mk, Prod.smul_mk, smul_eq_mul, Prod.mk.injEq]
  constructor
  · rintro ⟨h1, h2, h3⟩; refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨h1, h2, h3⟩; refine ⟨?_, ?_, ?_⟩ <;> linarith

/-- Prosti pad: rešitev sistema.
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#pad-eksponenti
besedilo: »Pri M: $d = 0$. Pri T: $-2b = 1$, $b = -\frac{1}{2}$. Pri L: $a + b = 0$, $a = \frac{1}{2}$.« -/
theorem pad_eksponenti (a b d : ℝ) (h : a • dL + b • da + d • dM = dT) : d = 0 ∧ -2 * b = 1 ∧ b = -(1 / 2) ∧ a + b = 0 ∧ a = 1 / 2 := by
  obtain ⟨rfl, rfl, rfl⟩ := (pad a b d).1 h; norm_num

example := pad_eksponenti (1 / 2) (-1 / 2) 0 ((pad _ _ _).2 ⟨rfl, rfl, rfl⟩)

/-- Prosti pad, rezultat: C√(h/g); iz h = gt²/2 (padec iz mirovanja, t > 0) sledi C = √2.
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#pad-rezultat
besedilo: »Rezultat: $t = C\sqrt{h/g}$. Teorija da $C = \sqrt{2}$.« -/
theorem pad_rezultat (a b d C h g m t : ℝ) (hh : 0 < h) (hg : 0 < g) (ht : 0 < t) (e : a • dL + b • da + d • dM = dT) (hN : h = g * t ^ 2 / 2) :
    C * h ^ a * g ^ b * m ^ d = C * √(h / g) ∧ (t = C * √(h / g) ↔ C = √2) := by
  obtain ⟨rfl, rfl, rfl⟩ := (pad a b d).1 e
  have k : t = √2 * √(h / g) := by
    rw [← Real.sqrt_mul (by norm_num), show 2 * (h / g) = t ^ 2 by rw [hN]; field_simp, Real.sqrt_sq ht.le]
  have p : 0 < √(h / g) := by positivity
  refine ⟨by rw [Real.rpow_zero, mul_one, mul_assoc, koren_kol h g hh hg], ?_⟩
  constructor
  · intro q; rw [k] at q; exact (mul_right_cancel₀ p.ne' q).symm
  · rintro rfl; exact k

example := pad_rezultat (1 / 2) (-1 / 2) 0 1 5 10 1 1 (by norm_num) (by norm_num) (by norm_num) ((pad _ _ _).2 ⟨rfl, rfl, rfl⟩) (by norm_num)

/-- Prosti pad, smer: večja višina da daljši, večji g pa krajši čas C√(h/g).
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#pad-smer
besedilo: »večja višina, daljši padec. Večji $g$, krajši padec. Oboje drži.« -/
theorem pad_smer (C h h' g g' : ℝ) (hC : 0 < C) (hh : 0 < h) (hg : 0 < g) (h1 : h < h') (h2 : g < g') :
    C * √(h / g) < C * √(h' / g) ∧ C * √(h / g') < C * √(h / g) := by
  have g0 : 0 < g' := hg.trans h2
  have a : √(h / g) < √(h' / g) := Real.sqrt_lt_sqrt (by positivity) (by gcongr)
  have b : √(h / g') < √(h / g) := Real.sqrt_lt_sqrt (by positivity) (by gcongr)
  constructor <;> gcongr

example := pad_smer 1 1 2 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Prosti pad, red velikosti pri h = 5 m in g = 9,81 m/s².
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#pad-ocena
besedilo: »pri $h = 5\,\mathrm{m}$ je $\sqrt{h/g} \approx 0{,}7\,\mathrm{s}$« -/
theorem pad_ocena : |√(5 / 9.81) - 0.7| < 0.05 := by
  have a : 0.71 < √(5 / 9.81) := Real.lt_sqrt_of_sq_lt (by norm_num)
  have b : √(5 / 9.81) < 0.72 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  rw [abs_lt]; constructor <;> linarith

/-! ## Preveri se -/

/-- Kviz o dimenzijah: navor (sila krat ročica) ima isto dimenzijo kot energija.
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#kviz-navor
besedilo: »Navor merimo v $\mathrm{N\,m}$, kar je dimenzijsko isto kot joule: $\mathrm{M\,L^2\,T^{-2}}$. Ime enote je drugačno, dimenzija ne.« -/
theorem kviz_navor : dF + dL = dW ∧ dW = dM + (2 : ℝ) • dL + (-2 : ℝ) • dT := by
  refine ⟨rfl, ?_⟩
  rw [dim.2.2.2.2.1]; simp only [dL, dM, dT, Prod.mk_add_mk, Prod.smul_mk, smul_eq_mul, Prod.mk.injEq]; norm_num

/-- Kviz o dimenzijah: m v²/2 ima dimenzijo M L² T⁻², kot delo in navor (sila krat dolžina).
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#kviz-kineticna
besedilo: »Kinetična energija ima dimenzijo $\mathrm{M\,L^2\,T^{-2}}$, enako kot delo in navor.« -/
theorem kviz_kineticna : dM + (2 : ℝ) • dv = dM + (2 : ℝ) • dL + (-2 : ℝ) • dT ∧ dM + (2 : ℝ) • dv = dF + dL := by
  rw [dim.1, dim.2.2.1]; simp only [dL, dM, dT, Prod.mk_add_mk, Prod.smul_mk, smul_eq_mul, Prod.mk.injEq]; norm_num

/-- Kviz o dimenzijah: moč (energija na čas) ima drugačno dimenzijo kot delo, navor in kinetična energija.
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#kviz-moc
besedilo: »Moč je energija na čas: $\mathrm{M\,L^2\,T^{-3}}$. Ostale tri imajo $\mathrm{M\,L^2\,T^{-2}}$.« -/
theorem kviz_moc : dW - dT = dM + (2 : ℝ) • dL + (-3 : ℝ) • dT ∧ dW = dM + (2 : ℝ) • dL + (-2 : ℝ) • dT ∧ dM + (2 : ℝ) • dv = dW ∧ dF + dL = dW ∧
    dW - dT ≠ dW := by
  rw [dim.2.2.2.2.1, dim.1, dim.2.2.1]
  simp only [dL, dM, dT, Prod.mk_add_mk, Prod.mk_sub_mk, Prod.smul_mk, smul_eq_mul, Prod.mk.injEq, ne_eq]; norm_num

/-- Vprašanje o krvničkah: 5 je razlika eksponentov, število pa 10⁵ = 100 000.
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#kviz-krvnicke-razlika
besedilo: »To je razlika eksponentov. Število krvničk je $10^5$, torej sto tisoč.« -/
theorem kviz_krvnicke_razlika : (0 : ℤ) - (-5) = 5 ∧ (10 : ℝ) ^ (0 : ℤ) / 10 ^ (-5 : ℤ) = 10 ^ 5 ∧ (10 ^ 5 : ℝ) = 100000 ∧ (10 ^ 5 : ℝ) ≠ 5 := by norm_num

/-- Vprašanje o krvničkah: obrnjeno razmerje da 10⁻⁵, pravo je 10⁵.
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#kviz-krvnicke-obrnjeno
besedilo: »Razmerje si obrnil: deliti moraš višino človeka s premerom krvničke, ne obratno.« -/
theorem kviz_krvnicke_obrnjeno : (10 : ℝ) ^ (-5 : ℤ) / 10 ^ (0 : ℤ) = 1 * 10 ^ (-5 : ℤ) ∧ (10 : ℝ) ^ (0 : ℤ) / 10 ^ (-5 : ℤ) = 10 ^ 5 ∧
    (10 : ℝ) ^ (-5 : ℤ) ≠ 10 ^ 5 := by norm_num

/-- Vprašanje o krvničkah, odgovor: razmerje dolžin 10⁰ in 10⁻⁵ (splošno 10^(m−n)).
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#kviz-krvnicke
besedilo: »Razlika eksponentov je $0 - (-5) = 5$, zato je razmerje $10^5 = 100\,000$.« -/
theorem kviz_krvnicke (m n : ℤ) : (10 : ℝ) ^ m / 10 ^ n = 10 ^ (m - n) ∧ (0 : ℤ) - (-5) = 5 ∧ (10 : ℝ) ^ (0 : ℤ) / 10 ^ (-5 : ℤ) = 10 ^ 5 ∧ (10 ^ 5 : ℝ) = 100000 :=
  ⟨(zpow_sub₀ (by norm_num) m n).symm, by norm_num, by norm_num, by norm_num⟩

/-- Kviz o pretoku: polovica bi veljala pri sorazmernosti z r, pri r⁴ je razmerje drugačno.
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#kviz-pretok-pol
besedilo: »To bi veljalo, če bi bil pretok sorazmeren z $r$. Dimenzijska analiza da $Q \propto r^4$.« -/
theorem kviz_pretok_pol (C p l eta r : ℝ) (hC : 0 < C) (hp : 0 < p) (hl : 0 < l) (he : 0 < eta) (hr : 0 < r) :
    C * (1 / 2 * r) / (C * r) = 1 / 2 ∧ C * (p * (1 / 2 * r) ^ 4 / (eta * l)) / (C * (p * r ^ 4 / (eta * l))) ≠ 1 / 2 ∧
      ∀ a b c : ℝ, a • (dp - dL) + b • deta + c • dL = dQ → c = 4 := by
  refine ⟨by field_simp, by rw [pretok_razmerje C p l eta r _ hC hp hl he hr]; norm_num, fun a b c h => ((zila a b c).1 h).2.2⟩

example := (kviz_pretok_pol 1 1 1 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.2 1 (-1) 4 ((zila _ _ _).2 ⟨rfl, rfl, rfl⟩)

/-- Kviz o pretoku, odgovor.
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#kviz-pretok
besedilo: »$\left(\frac{1}{2}\right)^4 = \frac{1}{16}$. Zato že majhno zoženje žile močno zmanjša pretok.« -/
theorem kviz_pretok (C p l eta r : ℝ) (hC : 0 < C) (hp : 0 < p) (hl : 0 < l) (he : 0 < eta) (hr : 0 < r) :
    C * (p * (1 / 2 * r) ^ 4 / (eta * l)) / (C * (p * r ^ 4 / (eta * l))) = (1 / 2) ^ 4 ∧ ((1 / 2) ^ 4 : ℝ) = 1 / 16 :=
  ⟨pretok_razmerje C p l eta r _ hC hp hl he hr, by norm_num⟩

example := kviz_pretok 1 1 1 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Kviz o Maksu, korak 1: [g^b] = L^b T^(−2b).
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#kviz-maks-prvi
besedilo: »Dimenzija $g$ je $\mathrm{L\,T^{-2}}$, zato je zapis $\mathrm{L}^b\,\mathrm{T}^{-2b}$ pravilen.« -/
theorem kviz_maks_prvi (b : ℝ) : da = dL + (-2 : ℝ) • dT ∧ b • da = b • dL + (-2 * b) • dT := by
  rw [dim.2.1]; simp only [dL, dT, Prod.mk_add_mk, Prod.smul_mk, smul_eq_mul, Prod.mk.injEq]
  refine ⟨by norm_num, ?_, ?_, ?_⟩ <;> ring

/-- pomozno -/
theorem maks (a b : ℝ) : a • dL + b • da = dT ↔ a = 1 / 2 ∧ b = -1 / 2 := by
  have := nihalo a 0 b
  rw [zero_smul, add_zero] at this
  rw [this]; tauto

/-- Kviz o Maksu, korak 2: eksponent časa.
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#kviz-maks-drugi
besedilo: »Na levi je čas na prvo potenco, zato je $-2b = 1$ in $b = -\frac{1}{2}$ pravilno.« -/
theorem kviz_maks_drugi (a b : ℝ) (h : a • dL + b • da = dT) : -2 * b = 1 ∧ b = -(1 / 2) := by
  obtain ⟨rfl, rfl⟩ := (maks a b).1 h; norm_num

example := kviz_maks_drugi (1 / 2) (-1 / 2) ((maks _ _).2 ⟨rfl, rfl⟩)

/-- Kviz o Maksu: z a = −1/2 bi čas C h^a g^b z višino padal.
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#kviz-maks-smer
besedilo: »Iz $a = -\frac{1}{2}$ bi sledilo, da z večje višine padaš krajši čas. Preizkus smeri razkrije napako.« -/
theorem kviz_maks_smer (C h h' g b : ℝ) (hC : 0 < C) (hg : 0 < g) (hh : 0 < h) (h1 : h < h') :
    C * h' ^ (-(1 / 2) : ℝ) * g ^ b < C * h ^ (-(1 / 2) : ℝ) * g ^ b := by
  have : h' ^ (-(1 / 2) : ℝ) < h ^ (-(1 / 2) : ℝ) := Real.rpow_lt_rpow_of_neg hh h1 (by norm_num)
  gcongr

example := kviz_maks_smer 1 1 2 10 (-1 / 2) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Kviz o Maksu, odgovor: a + b = 0, a = 1/2 in čas je C√(h/g).
trditev: FIZ-TEK-SS/ocenjevanje-in-dimenzijska-analiza#kviz-maks
besedilo: »Eksponenta pri L se seštejeta: $a + b = 0$, torej $a = \frac{1}{2}$ in $t \propto \sqrt{h/g}$.« -/
theorem kviz_maks (a b C h g : ℝ) (hh : 0 < h) (hg : 0 < g) (e : a • dL + b • da = dT) : a + b = 0 ∧ a = 1 / 2 ∧ C * h ^ a * g ^ b = C * √(h / g) := by
  obtain ⟨rfl, rfl⟩ := (maks a b).1 e
  exact ⟨by norm_num, rfl, by rw [mul_assoc, koren_kol h g hh hg]⟩

example := kviz_maks (1 / 2) (-1 / 2) 1 5 10 (by norm_num) (by norm_num) ((maks _ _).2 ⟨rfl, rfl⟩)

end Evklid.Lekcije.FIZ_TEK_SS.OcenjevanjeInDimenzijskaAnaliza
