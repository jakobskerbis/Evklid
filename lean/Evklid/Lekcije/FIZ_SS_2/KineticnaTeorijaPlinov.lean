/-
vir: content/lessons/FIZ-SS-2/kineticna-teorija-plinov.md
sha256: 537e2f9479dd6f7b66557a55a6e08868dddc012fc637c3e281e6feb0193e6acb
Model: količine so realna števila v osnovnih enotah SI, količina snovi v kmol, M v kg/kmol (enote so izpuščene). Konstante
iz lekcije: N_A = 6,02·10²⁶, R = 8310, k = 1,38·10⁻²³. Zakoni so predpostavke: plinska enačba `Plin` (pV = (m/M)RT), prvi zakon
`Prvi` (A + Q = ΔW_n), enakomerna porazdelitev energije (kT/2 na prostostno stopnjo). `Wn f m M R T` je notranja energija
f/2·(m/M)·R·T (f = 3 enoatomni, f = 5 dvoatomni plin); iz energij molekul je izpeljana v `notranja_energija` in `dvoatomni`.
Spremembe so strukture `Izohorna`, `Izobarna`, `Izotermna`. Delo pri izotermni spremembi je `Aiz` = −∫p dV z p = c/V.
Tretji koren je `k3 x` = x^(1/3). »≈« je dokazan z mejami na zapisana mesta; kjer je v lekciji »=« za zaokroženo vrednost (vode
V₀, W_k pri 300 K, k = R/N_A v številkah), je prav tako dokazana meja.
Ni v Leanu: da resnični plini in snovi ubogajo te zakone (izkustvo), da se atomi v trdnini skoraj dotikajo in molekule ne
delujejo ena na drugo, starost vesolja kot podatek, izmerjena toplota zraka 718 in 1005, nihanje atomov, primerjava »hitreje
od zvoka« je dokazana za hitrost zvoka 340 m/s, nasveti, risbe, simulacija, besedila nalog (podatki so v izrekih), definicije.
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false

namespace Evklid.Lekcije.FIZ_SS_2.KineticnaTeorijaPlinov

/-- Avogadrova konstanta (na kmol). -/
noncomputable def NAv : ℝ := 6.02 * 10 ^ 26
/-- Splošna plinska konstanta, J/(kmol K). -/
noncomputable def Ro : ℝ := 8.31 * 10 ^ 3
/-- Boltzmannova konstanta, J/K. -/
noncomputable def kB : ℝ := 1.38 * 10 ^ (-23 : ℤ)
/-- Tretji koren. -/
noncomputable def k3 (x : ℝ) : ℝ := x ^ (1 / 3 : ℝ)
/-- Notranja energija idealnega plina, katerega molekule imajo f prostostnih stopenj. -/
noncomputable def Wn (f m M R T : ℝ) : ℝ := f / 2 * (m / M) * R * T
/-- Specifična toplota pri stalni prostornini za f prostostnih stopenj. -/
noncomputable def cv (f M R : ℝ) : ℝ := f * R / (2 * M)
/-- Specifična toplota pri stalnem tlaku za f prostostnih stopenj. -/
noncomputable def cp (f M R : ℝ) : ℝ := (f + 2) * R / (2 * M)
/-- Plinska enačba pV = (m/M)RT. -/
def Plin (p V m M R T : ℝ) : Prop := p * V = m / M * R * T
/-- Prvi zakon termodinamike: A + Q = W₂ − W₁. -/
def Prvi (A Q W₁ W₂ : ℝ) : Prop := A + Q = W₂ - W₁
/-- Kinetična energija telesa. -/
noncomputable def Wk (m v : ℝ) : ℝ := m * v ^ 2 / 2

/-- Izohorna sprememba: prostornina stalna, zato plin ne prejme dela. -/
structure Izohorna (f m M R V p₁ p₂ T₁ T₂ A Q : ℝ) : Prop where
  z : Plin p₁ V m M R T₁
  k : Plin p₂ V m M R T₂
  delo : A = 0
  prvi : Prvi A Q (Wn f m M R T₁) (Wn f m M R T₂)

/-- Izobarna sprememba: tlak stalen, prejeto delo je −p(V₂ − V₁). -/
structure Izobarna (f m M R p V₁ V₂ T₁ T₂ A Q : ℝ) : Prop where
  z : Plin p V₁ m M R T₁
  k : Plin p V₂ m M R T₂
  delo : A = -(p * (V₂ - V₁))
  prvi : Prvi A Q (Wn f m M R T₁) (Wn f m M R T₂)

/-- Izotermna sprememba: temperatura stalna. -/
structure Izotermna (f m M R T p₁ V₁ p₂ V₂ A Q : ℝ) : Prop where
  z : Plin p₁ V₁ m M R T
  k : Plin p₂ V₂ m M R T
  prvi : Prvi A Q (Wn f m M R T) (Wn f m M R T)

/-- Delo, ki ga plin prejme pri izotermni spremembi od V₁ do V₂ po krivulji p = c/V. -/
noncomputable def Aiz (c V₁ V₂ : ℝ) : ℝ := -∫ V in V₁..V₂, c / V

/-! ## Pomožno -/

/-- pomozno -/
theorem k3_kub {x : ℝ} (hx : 0 ≤ x) : k3 x ^ 3 = x := by
  rw [k3, ← Real.rpow_natCast, ← Real.rpow_mul hx]; norm_num

/-- pomozno -/
theorem k3_meji {a x b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (h1 : a ^ 3 < x) (h2 : x < b ^ 3) : a < k3 x ∧ k3 x < b := by
  have hx : 0 ≤ x := le_trans (by positivity) h1.le
  have hk := k3_kub hx
  have h0 : 0 ≤ k3 x := Real.rpow_nonneg hx _
  exact ⟨lt_of_pow_lt_pow_left₀ 3 h0 (by rw [hk]; exact h1), lt_of_pow_lt_pow_left₀ 3 hb (by rw [hk]; exact h2)⟩

/-- pomozno -/
theorem k3_meja {x : ℝ} (b d : ℝ) (hd : 0 < d) (hb : 0 ≤ b - d) (h1 : (b - d) ^ 3 < x) (h2 : x < (b + d) ^ 3) :
    |k3 x - b| < d := by
  have := k3_meji hb (by linarith) h1 h2
  rw [abs_lt]; constructor <;> linarith [this.1, this.2]

/-- pomozno -/
theorem koren_meja {x : ℝ} (b d : ℝ) (hd : 0 < d) (hb : 0 ≤ b - d) (h1 : (b - d) ^ 2 < x) (h2 : x < (b + d) ^ 2) :
    |√x - b| < d := by
  have h3 := (Real.lt_sqrt hb).2 h1
  have h4 := (Real.sqrt_lt' (by linarith : 0 < b + d)).2 h2
  rw [abs_lt]; constructor <;> linarith

/-- Hitrost iz kinetične energije.
pomozno -/
theorem hitrost {m v W : ℝ} (hm : 0 < m) (hv : 0 ≤ v) (h : W = Wk m v) : v = √(2 * W / m) := by
  rw [h, Wk, show 2 * (m * v ^ 2 / 2) / m = v ^ 2 by field_simp, Real.sqrt_sq hv]

/-- Hitrost iz kinetične energije, obe smeri (energija ni negativna).
pomozno -/
theorem hitrost_iff {m v W : ℝ} (hm : 0 < m) (hv : 0 ≤ v) (hW : 0 ≤ W) : W = Wk m v ↔ v = √(2 * W / m) := by
  refine ⟨hitrost hm hv, fun h => ?_⟩
  rw [h, Wk, Real.sq_sqrt (by positivity)]; field_simp

/-- Delo pri izotermi.
pomozno -/
theorem Aiz_ln {c V₁ V₂ : ℝ} (h1 : 0 < V₁) (h2 : 0 < V₂) : Aiz c V₁ V₂ = c * Real.log (V₁ / V₂) := by
  unfold Aiz
  simp only [div_eq_mul_inv]
  rw [intervalIntegral.integral_const_mul, integral_inv_of_pos h1 h2, ← div_eq_mul_inv,
    Real.log_div h1.ne' h2.ne', Real.log_div h2.ne' h1.ne']
  ring

/-- Pri izobarni spremembi: delo in toplota.
pomozno -/
theorem izobarna_delo {f m M R p V₁ V₂ T₁ T₂ A Q : ℝ} (h : Izobarna f m M R p V₁ V₂ T₁ T₂ A Q) :
    A = -(m / M * R * (T₂ - T₁)) ∧ Q = f / 2 * (m / M) * R * (T₂ - T₁) + m / M * R * (T₂ - T₁) := by
  obtain ⟨a, b, c, d⟩ := h
  unfold Plin at a b
  unfold Prvi Wn at d
  have e : A = -(m / M * R * (T₂ - T₁)) := by rw [c]; linear_combination a - b
  exact ⟨e, by rw [e] at d; linear_combination d⟩

/-- Helij v balonu: 0,40 kg, segretje z 220 K na 240 K pri 1000 Pa.
pomozno -/
theorem balon : Izobarna 3 0.4 4 8310 1000 182.82 199.44 220 240 (-16620) 41550 := by
  constructor <;> norm_num [Plin, Prvi, Wn]

/-- Izohorno segretje iste množine helija.
pomozno -/
theorem jeklenka : Izohorna 3 0.4 4 8310 1 182820 199440 220 240 0 24930 := by
  constructor <;> norm_num [Plin, Prvi, Wn]

/-- Stiskanje 2 L zraka na 1 L pri 300 K.
pomozno -/
theorem crpalka : Izotermna 5 (0.1 * 29 / 1246.5) 29 8310 300 100000 0.002 200000 0.001 139 (-139) := by
  constructor <;> norm_num [Plin, Prvi, Wn]

/-! ## Uvod -/

/-- Uvod: pol litra zraka pri 10⁵ Pa in 300 K; n iz plinske enačbe pV = nRT, število molekul n·N_A.
trditev: FIZ-SS-2/kineticna-teorija-plinov#vdih
besedilo: »S plinsko enačbo dobiš $n = pV/(RT) \approx 2{,}0 \cdot 10^{-5}\,\mathrm{kmol}$, kar je približno $1{,}2 \cdot 10^{22}$ molekul.« -/
theorem vdih (n : ℝ) (h : 1.0 * 10 ^ 5 * (0.5 / 1000) = n * Ro * 300) :
    n = 1.0 * 10 ^ 5 * (0.5 / 1000) / (Ro * 300) ∧ |n - 2.0 * 10 ^ (-5 : ℤ)| < 0.05 * 10 ^ (-5 : ℤ) ∧
      |n * NAv - 1.2 * 10 ^ 22| < 0.05 * 10 ^ 22 := by
  have e : n = 1.0 * 10 ^ 5 * (0.5 / 1000) / (Ro * 300) := by
    rw [eq_div_iff (by norm_num [Ro])]; linarith
  refine ⟨e, ?_, ?_⟩ <;> rw [e, abs_lt] <;> norm_num [Ro, NAv]

example := vdih (1.0 * 10 ^ 5 * (0.5 / 1000) / (Ro * 300)) (by norm_num [Ro])

/-- Uvod: v 4,4·10¹⁷ s z eno molekulo na sekundo preštejemo manj kot desettisočinko od n·N_A molekul.
trditev: FIZ-SS-2/kineticna-teorija-plinov#stetje
besedilo: »Če bi od velikega poka štel eno molekulo na sekundo, bi do danes preštel manj kot desettisočinko molekul iz enega samega vdiha.« -/
theorem stetje : (4.4 * 10 ^ 17 : ℝ) < 1 / 10000 * (1.0 * 10 ^ 5 * (0.5 / 1000) / (Ro * 300) * NAv) := by
  norm_num [Ro, NAv]

/-! ## Razlaga 1: število delcev -/

/-- Razlaga 1: kilomol ima maso M, n kilomolov maso nM.
trditev: FIZ-SS-2/kineticna-teorija-plinov#kilomoli
besedilo: »Telo z maso $m$ iz snovi z molsko maso $M$ ima $n = m/M$ kilomolov« -/
theorem kilomoli {m M : ℝ} (hM : 0 < M) (n : ℝ) : m = n * M ↔ n = m / M := by
  rw [eq_div_iff hM.ne', eq_comm]

example := kilomoli (m := 0.018) (M := 18) (by norm_num) 0.001

/-- Razlaga 1: iz m = nM in N = n·N_A.
trditev: FIZ-SS-2/kineticna-teorija-plinov#stevilo-delcev
besedilo: »$$N = \frac{m N_A}{M}$$« -/
theorem stevilo_delcev {m M n N NA : ℝ} (hM : 0 < M) (h1 : m = n * M) (h2 : N = n * NA) : N = m * NA / M := by
  rw [h1, h2]; field_simp

example := stevilo_delcev (m := 0.018) (M := 18) (n := 0.001) (NA := NAv) (by norm_num) (by norm_num) rfl

/-- Razlaga 1: 18 g vode.
trditev: FIZ-SS-2/kineticna-teorija-plinov#pozirek
besedilo: »Požirek z $18\,\mathrm{g} = 0{,}018\,\mathrm{kg}$ vode ima $0{,}001\,\mathrm{kmol}$, torej $6{,}02 \cdot 10^{23}$ molekul.« -/
theorem pozirek : (18 / 1000 : ℝ) = 0.018 ∧ (0.018 / 18 : ℝ) = 0.001 ∧ 0.018 * NAv / 18 = 6.02 * 10 ^ 23 := by
  norm_num [NAv]

/-- Razlaga 1: 12 g ogljika.
trditev: FIZ-SS-2/kineticna-teorija-plinov#ogljik
besedilo: »Odgovor: $6{,}02 \cdot 10^{23}$, ker je to spet tisočinka kilomola.« -/
theorem ogljik : 0.012 * NAv / 12 = 6.02 * 10 ^ 23 ∧ (0.012 / 12 : ℝ) = 1 / 1000 := by norm_num [NAv]

/-! ## Razlaga 2: velikost atoma -/

/-- Razlaga 2: iz definicije gostote ρ = M/V.
trditev: FIZ-SS-2/kineticna-teorija-plinov#prostornina-kilomola
besedilo: »En kilomol ima maso $M$ (v kilogramih), zato zavzame prostornino $M/\rho$, kjer je $\rho$ gostota« -/
theorem prostornina_kilomola {ρ M V : ℝ} (hr : 0 < ρ) (hV : 0 < V) (h : ρ = M / V) : V = M / ρ := by
  rw [eq_div_iff hr.ne', h]; field_simp

example := prostornina_kilomola (ρ := 1000) (M := 18) (V := 0.018) (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 2: N_A atomov s prostornino V₀ skupaj zavzame V = M/ρ.
trditev: FIZ-SS-2/kineticna-teorija-plinov#prostornina-atoma
besedilo: »$$V_0 = \frac{M}{\rho N_A}$$« -/
theorem prostornina_atoma {ρ M V V₀ NA : ℝ} (hr : 0 < ρ) (hN : 0 < NA) (hV : V = M / ρ) (h0 : NA * V₀ = V) :
    V₀ = M / (ρ * NA) := by
  rw [eq_div_iff (by positivity)]
  rw [eq_div_iff hr.ne'] at hV
  rw [← hV, ← h0]; ring

example := prostornina_atoma (ρ := 1000) (M := 18) (V := 0.018) (V₀ := 0.009) (NA := 2) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-- Razlaga 2: rob kocke s prostornino V₀ je natanko tretji koren.
trditev: FIZ-SS-2/kineticna-teorija-plinov#rob-kocke
besedilo: »Potem je $V_0 = d^3$, premer atoma pa je približno $d = \sqrt[3]{V_0}$.« -/
theorem rob_kocke {V₀ d : ℝ} (hV : 0 ≤ V₀) (hd : 0 ≤ d) : V₀ = d ^ 3 ↔ d = k3 V₀ := by
  constructor
  · rintro rfl
    rw [k3, ← Real.rpow_natCast, ← Real.rpow_mul hd]; norm_num
  · rintro rfl; exact (k3_kub hV).symm

example := rob_kocke (V₀ := 8) (d := 2) (by norm_num) (by norm_num)

/-- Razlaga 2: voda, V₀ ≈ 3,0·10⁻²⁹ m³ (v lekciji »=«) in d ≈ 3·10⁻¹⁰ m.
trditev: FIZ-SS-2/kineticna-teorija-plinov#voda
besedilo: »Za vodo ($M = 18\,\mathrm{kg/kmol}$, $\rho = 1000\,\mathrm{kg/m^3}$) dobimo $V_0 = 3{,}0 \cdot 10^{-29}\,\mathrm{m^3}$ in $d \approx 3 \cdot 10^{-10}\,\mathrm{m}$.« -/
theorem voda : |18 / (1000 * NAv) - 3.0 * 10 ^ (-29 : ℤ)| < 0.05 * 10 ^ (-29 : ℤ) ∧
    |k3 (18 / (1000 * NAv)) - 3 * 10 ^ (-10 : ℤ)| < 0.5 * 10 ^ (-10 : ℤ) := by
  refine ⟨by rw [abs_lt]; norm_num [NAv], k3_meja _ _ ?_ ?_ ?_ ?_⟩ <;> norm_num [NAv]

/-- Razlaga 2: kilomol plina pri 300 K in 10⁵ Pa zavzame RT/p ≈ 25 m³, kilomol vode 18/1000 m³; razmerje prostornin je na
stotice zaokroženo 1400, razdalja je njegov tretji koren, 11.
trditev: FIZ-SS-2/kineticna-teorija-plinov#plin-voda
besedilo: »V plinu pri sobnih pogojih zavzame kilomol okoli $25\,\mathrm{m^3}$, voda pa le $0{,}018\,\mathrm{m^3}$. Prostornina na molekulo je okoli $1400$-krat večja, razdalje pa okoli $\sqrt[3]{1400} \approx 11$-krat.« -/
theorem plin_voda : |Ro * 300 / 10 ^ 5 - 25| < 0.5 ∧ (18 / 1000 : ℝ) = 0.018 ∧
    |Ro * 300 / 10 ^ 5 / 0.018 - 1400| < 50 ∧ |k3 1400 - 11| < 0.5 ∧ |k3 (Ro * 300 / 10 ^ 5 / 0.018) - 11| < 0.5 := by
  refine ⟨by rw [abs_lt]; norm_num [Ro], by norm_num, by rw [abs_lt]; norm_num [Ro], k3_meja _ _ ?_ ?_ ?_ ?_,
    k3_meja _ _ ?_ ?_ ?_ ?_⟩ <;> norm_num [Ro]

/-- Premisli, zlato: N_A atomov prostornine V₀ ima gostoto 19 300 in maso 197 kg.
trditev: FIZ-SS-2/kineticna-teorija-plinov#zlato
besedilo: »$$V_0 = \frac{197\,\mathrm{m^3}}{19\,300 \cdot 6{,}02 \cdot 10^{26}}$$« -/
theorem zlato (V₀ : ℝ) : 19300 * (NAv * V₀) = 197 ↔ V₀ = 197 / (19300 * NAv) := by
  rw [eq_div_iff (by norm_num [NAv])]; constructor <;> intro h <;> linarith

/-- Premisli, zlato.
trditev: FIZ-SS-2/kineticna-teorija-plinov#zlato-priblizno
besedilo: »$$V_0 \approx 1{,}7 \cdot 10^{-29}\,\mathrm{m^3}$$« -/
theorem zlato_priblizno : |197 / (19300 * NAv) - 1.7 * 10 ^ (-29 : ℤ)| < 0.05 * 10 ^ (-29 : ℤ) := by
  rw [abs_lt]; norm_num [NAv]

/-- Premisli: železo ima manjšo prostornino na atom in manjši premer kot zlato.
trditev: FIZ-SS-2/kineticna-teorija-plinov#zlato-zelezo
besedilo: »za železo pa $1{,}2 \cdot 10^{-29}\,\mathrm{m^3}$. Atom zlata je celo nekoliko večji ($d \approx 2{,}6 \cdot 10^{-10}\,\mathrm{m}$ proti $2{,}3 \cdot 10^{-10}\,\mathrm{m}$)« -/
theorem zlato_zelezo : |56 / (7870 * NAv) - 1.2 * 10 ^ (-29 : ℤ)| < 0.05 * 10 ^ (-29 : ℤ) ∧
    k3 (56 / (7870 * NAv)) < k3 (197 / (19300 * NAv)) ∧
    |k3 (197 / (19300 * NAv)) - 2.6 * 10 ^ (-10 : ℤ)| < 0.05 * 10 ^ (-10 : ℤ) ∧
    |k3 (56 / (7870 * NAv)) - 2.3 * 10 ^ (-10 : ℤ)| < 0.05 * 10 ^ (-10 : ℤ) := by
  refine ⟨by rw [abs_lt]; norm_num [NAv], ?_, k3_meja _ _ ?_ ?_ ?_ ?_, k3_meja _ _ ?_ ?_ ?_ ?_⟩
  · exact Real.rpow_lt_rpow (by norm_num [NAv]) (by norm_num [NAv]) (by norm_num)
  all_goals norm_num [NAv]

/-! ## Razlaga 3: povprečna kinetična energija -/

/-- Razlaga 3: če je tlak posledica trkov (pV = 2NW̄/3), je plinska enačba pV = NkT enakovredna W̄ = 3kT/2.
trditev: FIZ-SS-2/kineticna-teorija-plinov#povprecna-energija
besedilo: »$$\overline{W}_k = \frac{3}{2} k T$$« -/
theorem povprecna_energija {p V N W : ℝ} (hN : 0 < N) (h : p * V = 2 * N * W / 3) (k T : ℝ) :
    p * V = N * k * T ↔ W = 3 / 2 * k * T := by
  rw [h]
  constructor
  · intro e
    refine mul_left_cancel₀ hN.ne' ?_
    linear_combination 3 / 2 * e
  · rintro rfl; ring

example := povprecna_energija (p := 2) (V := 1) (N := 1) (W := 3) (by norm_num) (by norm_num) 1 2

/-- Razlaga 3: k = R/N_A (iz Nk = nR, N = nN_A) in vrednosti; 6,2·10⁻²¹ J je zaokroženo.
trditev: FIZ-SS-2/kineticna-teorija-plinov#boltzmann
besedilo: »To je plinska konstanta, preračunana na eno molekulo: $k = R/N_A$. Pri $300\,\mathrm{K}$ je $\overline{W}_k = 6{,}2 \cdot 10^{-21}\,\mathrm{J}$« -/
theorem boltzmann : (∀ n k R NA : ℝ, 0 < n → 0 < NA → n * NA * k = n * R → k = R / NA) ∧
    |Ro / NAv - kB| < 0.005 * 10 ^ (-23 : ℤ) ∧ |3 / 2 * kB * 300 - 6.2 * 10 ^ (-21 : ℤ)| < 0.05 * 10 ^ (-21 : ℤ) := by
  refine ⟨fun n k R NA hn hNA h => ?_, by rw [abs_lt]; norm_num [Ro, NAv, kB], by rw [abs_lt]; norm_num [kB]⟩
  rw [eq_div_iff hNA.ne']
  exact mul_left_cancel₀ hn.ne' (by linear_combination h)

example := boltzmann.1 1 2 4 2 (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 3: pri isti energiji W ima lažja molekula večjo hitrost; dušik (M = 28) pri 300 K.
trditev: FIZ-SS-2/kineticna-teorija-plinov#dusik
besedilo: »Lažje molekule so zato hitrejše. Iz $\overline{W}_k = m_0 v^2/2$, kjer je $m_0 = M/N_A$ masa ene molekule, dobiš značilno hitrost molekule. Za dušik pri $300\,\mathrm{K}$ je okoli $520\,\mathrm{m/s}$, hitreje od zvoka« -/
theorem dusik : (∀ m₁ m₂ v₁ v₂ : ℝ, 0 < m₁ → m₁ < m₂ → 0 < v₂ → 0 ≤ v₁ → Wk m₁ v₁ = Wk m₂ v₂ → v₂ < v₁) ∧
    (∀ v : ℝ, 0 ≤ v → 3 / 2 * kB * 300 = Wk (28 / NAv) v → |v - 520| < 5 ∧ 340 < v) := by
  refine ⟨fun m₁ m₂ v₁ v₂ h1 h2 h3 h4 h => ?_, fun v hv h => ?_⟩
  · unfold Wk at h
    refine lt_of_pow_lt_pow_left₀ 2 h4 ?_
    by_contra hc
    push Not at hc
    nlinarith [mul_pos (sub_pos.2 h2) (pow_pos h3 2), mul_le_mul_of_nonneg_left hc h1.le]
  · have hm : (0 : ℝ) < 28 / NAv := by norm_num [NAv]
    have e := hitrost hm hv h
    have := koren_meja (x := 2 * (3 / 2 * kB * 300) / (28 / NAv)) 520 5 (by norm_num) (by norm_num)
      (by norm_num [kB, NAv]) (by norm_num [kB, NAv])
    rw [← e] at this
    exact ⟨this, by linarith [(abs_lt.1 this).1]⟩

example := dusik.1 1 4 2 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num [Wk])
example := dusik.2 (√(2 * (3 / 2 * kB * 300) / (28 / NAv))) (by positivity)
  ((hitrost_iff (by norm_num [NAv]) (by positivity) (by norm_num [kB])).2 rfl)

/-- Razlaga 3: energija raste kot T, hitrost kot √T; od −200 °C do 200 °C.
trditev: FIZ-SS-2/kineticna-teorija-plinov#ohladi-segrej
besedilo: »Absolutna temperatura naraste s $73\,\mathrm{K}$ na $473\,\mathrm{K}$, okoli $6{,}5$-krat. Račun pokaže, da za toliko naraste povprečna kinetična energija, značilna hitrost pa le okoli $2{,}5$-krat ($\sqrt{6{,}5}$).« -/
theorem ohladi_segrej : (-200 + 273 : ℝ) = 73 ∧ (200 + 273 : ℝ) = 473 ∧ |(473 / 73 : ℝ) - 6.5| < 0.05 ∧
    |√(473 / 73 : ℝ) - 2.5| < 0.05 ∧ |√(6.5 : ℝ) - 2.5| < 0.05 ∧
    ∀ k m v₁ v₂ T₁ T₂ : ℝ, 0 < k → 0 < m → 0 < T₁ → 0 < T₂ → 0 ≤ v₁ → 0 ≤ v₂ → 3 / 2 * k * T₁ = Wk m v₁ →
      3 / 2 * k * T₂ = Wk m v₂ → Wk m v₂ / Wk m v₁ = T₂ / T₁ ∧ v₂ / v₁ = √(T₂ / T₁) := by
  refine ⟨by norm_num, by norm_num, by rw [abs_lt]; norm_num, ?_, ?_, ?_⟩
  · refine koren_meja _ _ ?_ ?_ ?_ ?_ <;> norm_num
  · refine koren_meja _ _ ?_ ?_ ?_ ?_ <;> norm_num
  · intro k m v₁ v₂ T₁ T₂ hk hm h1 h2 hv1 hv2 e1 e2
    refine ⟨by rw [← e1, ← e2]; field_simp, ?_⟩
    rw [hitrost hm hv1 e1, hitrost hm hv2 e2, ← Real.sqrt_div (by positivity)]
    congr 1; field_simp

example := ohladi_segrej.2.2.2.2.2 2 6 1 2 1 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num [Wk]) (by norm_num [Wk])

/-- Razlaga 3: 27 °C → 327 °C; napačno razmerje s Celzijevimi stopinjami je več kot 12, torej ni 2.
trditev: FIZ-SS-2/kineticna-teorija-plinov#dvakrat
besedilo: »Odgovor: dvakrat ($300\,\mathrm{K} \to 600\,\mathrm{K}$), ne dvanajstkrat.« -/
theorem dvakrat (k : ℝ) : 3 / 2 * k * (327 + 273) = 2 * (3 / 2 * k * (27 + 273)) ∧ (27 + 273 : ℝ) = 300 ∧
    (327 + 273 : ℝ) = 600 ∧ |(327 / 27 : ℝ) - 12| < 0.5 ∧ (327 / 27 : ℝ) ≠ 600 / 300 := by
  refine ⟨by ring, by norm_num, by norm_num, by rw [abs_lt]; norm_num, by norm_num⟩

/-! ## Razlaga 4: notranja energija -/

/-- Razlaga 4: vsota energij N molekul, katerih povprečje je 3kT/2.
trditev: FIZ-SS-2/kineticna-teorija-plinov#notranja-energija
besedilo: »$$W_n = \frac{3}{2} N k T$$« -/
theorem notranja_energija {N : ℕ} (hN : 0 < N) (W : Fin N → ℝ) (k T : ℝ) (h : (∑ i, W i) / N = 3 / 2 * k * T) :
    ∑ i, W i = 3 / 2 * N * k * T := by
  have : (N : ℝ) ≠ 0 := by positivity
  rw [div_eq_iff this] at h
  rw [h]; ring

example := notranja_energija (N := 2) (by norm_num) (![1, 5]) 1 2 (by norm_num [Fin.sum_univ_two])

/-- Razlaga 4: Nk = nR.
trditev: FIZ-SS-2/kineticna-teorija-plinov#nk-nr
besedilo: »Ker je $N = n N_A$ in $k = R/N_A$, je $Nk = nR$« -/
theorem nk_nr {N n NA k R : ℝ} (hNA : 0 < NA) (h1 : N = n * NA) (h2 : k = R / NA) : N * k = n * R := by
  rw [h1, h2]; field_simp

example := nk_nr (N := 6) (n := 3) (NA := 2) (k := 4) (R := 8) (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 4: enoatomni plin; `Wn 3` je prav izraz iz lekcije.
trditev: FIZ-SS-2/kineticna-teorija-plinov#notranja-m
besedilo: »$$W_n = \frac{3}{2}\,\frac{m}{M}\,R T$$« -/
theorem notranja_m {N n m M NA k R T : ℝ} (hNA : 0 < NA) (h1 : N = n * NA) (h2 : k = R / NA) (h3 : n = m / M) :
    3 / 2 * N * k * T = 3 / 2 * (m / M) * R * T ∧ Wn 3 m M R T = 3 / 2 * (m / M) * R * T := by
  refine ⟨?_, rfl⟩
  have := nk_nr hNA h1 h2
  rw [← h3]; linear_combination 3 / 2 * T * this

example := notranja_m (N := 6) (n := 3) (NA := 2) (k := 4) (R := 8) (m := 12) (M := 4) (T := 1) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-- Razlaga 4: pri isti količini plina imata stanji (p₁,V₁), (p₂,V₂) enako notranjo energijo natanko pri enaki temperaturi.
trditev: FIZ-SS-2/kineticna-teorija-plinov#le-temperatura
besedilo: »Odvisna je samo od temperature in količine plina, ne od tlaka ali prostornine.« -/
theorem le_temperatura {f m M R p₁ V₁ T₁ p₂ V₂ T₂ : ℝ} (hf : 0 < f) (hm : 0 < m) (hM : 0 < M) (hR : 0 < R)
    (h1 : Plin p₁ V₁ m M R T₁) (h2 : Plin p₂ V₂ m M R T₂) :
    (Wn f m M R T₁ = Wn f m M R T₂ ↔ T₁ = T₂) ∧ (Wn f m M R T₁ = Wn f m M R T₂ ↔ p₁ * V₁ = p₂ * V₂) := by
  have hc : f / 2 * (m / M) * R ≠ 0 := by positivity
  have hd : m / M * R ≠ 0 := by positivity
  have a : Wn f m M R T₁ = Wn f m M R T₂ ↔ T₁ = T₂ := by unfold Wn; exact mul_right_inj' hc
  refine ⟨a, a.trans ?_⟩
  unfold Plin at h1 h2
  rw [h1, h2]; exact (mul_right_inj' hd).symm

example := le_temperatura (f := 3) (by norm_num) (by norm_num) (by norm_num) (by norm_num) crpalka.z crpalka.k

/-- Razlaga 4: dvoatomna molekula ima 3 smeri gibanja in 2 osi vrtenja po kT/2; pri istem N, T več kot enoatomna.
trditev: FIZ-SS-2/kineticna-teorija-plinov#dvoatomni
besedilo: »$$W_n = \frac{5}{2}\,\frac{m}{M}\,R T$$« -/
theorem dvoatomni {N n m M NA k R T : ℝ} (hNA : 0 < NA) (h1 : N = n * NA) (h2 : k = R / NA) (h3 : n = m / M) :
    N * (3 * (k * T / 2) + 2 * (k * T / 2)) = 5 / 2 * (m / M) * R * T ∧ Wn 5 m M R T = 5 / 2 * (m / M) * R * T := by
  refine ⟨?_, rfl⟩
  have := nk_nr hNA h1 h2
  rw [← h3]; linear_combination 5 / 2 * T * this

example := dvoatomni (N := 6) (n := 3) (NA := 2) (k := 4) (R := 8) (m := 12) (M := 4) (T := 1) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-- Razlaga 4: energija premega gibanja je celotna energija 5kT/2 brez dveh vrtenj.
trditev: FIZ-SS-2/kineticna-teorija-plinov#premo-gibanje
besedilo: »Povprečna kinetična energija premega gibanja je še vedno $3kT/2$.« -/
theorem premo_gibanje (k T Wp : ℝ) : Wp + 2 * (k * T / 2) = 5 * (k * T / 2) ↔ Wp = 3 * k * T / 2 := by
  constructor <;> intro h <;> linarith

/-- Premisli: pri stalni temperaturi prejeto delo A > 0 odteče kot toplota.
trditev: FIZ-SS-2/kineticna-teorija-plinov#stisnemo
besedilo: »Notranja energija idealnega plina je odvisna samo od temperature, ta pa se ni spremenila, zato je $\Delta W_n = 0$. Energija, ki smo jo plinu dali z delom, je odtekla v okolico kot toplota.« -/
theorem stisnemo {f m M R T p₁ V₁ p₂ V₂ A Q : ℝ} (h : Izotermna f m M R T p₁ V₁ p₂ V₂ A Q) (hA : 0 < A) :
    Wn f m M R T - Wn f m M R T = 0 ∧ Q < 0 ∧ |Q| = A := by
  have := h.prvi
  unfold Prvi at this
  have e : Q = -A := by linarith
  exact ⟨sub_self _, by linarith, by rw [e, abs_neg, abs_of_pos hA]⟩

example := stisnemo crpalka (by norm_num)

/-! ## Razlaga 5: izotermna sprememba -/

/-- Razlaga 5: pri T₁ = T₂ je pV stalen in ΔW_n = 0.
trditev: FIZ-SS-2/kineticna-teorija-plinov#izotermna
besedilo: »Pri **izotermni spremembi** je temperatura stalna, zato je $\Delta W_n = 0$« -/
theorem izotermna {f m M R T₁ T₂ p₁ V₁ p₂ V₂ : ℝ} (h1 : Plin p₁ V₁ m M R T₁) (h2 : Plin p₂ V₂ m M R T₂) (hT : T₁ = T₂) :
    p₁ * V₁ = p₂ * V₂ ∧ Wn f m M R T₂ - Wn f m M R T₁ = 0 := by
  subst hT
  exact ⟨h1.trans h2.symm, sub_self _⟩

example := izotermna (f := 5) crpalka.z crpalka.k rfl

/-- Razlaga 5: iz prvega zakona A + Q = ΔW; Q = −A velja natanko, ko je ΔW = 0.
trditev: FIZ-SS-2/kineticna-teorija-plinov#q-minus-a
besedilo-kratko: Q = −A je ves obrazec v svoji vrstici
besedilo: »$$Q = -A$$« -/
theorem q_minus_a {A Q W₁ W₂ : ℝ} (h : Prvi A Q W₁ W₂) : Q = -A ↔ W₂ - W₁ = 0 := by
  unfold Prvi at h
  constructor <;> intro e <;> linarith

example := q_minus_a (A := 139) (Q := -139) (W₁ := 1) (W₂ := 1) (by norm_num [Prvi])

/-- Razlaga 5: delo po izotermi c = p₁V₁ > 0 in Q = −A.
trditev: FIZ-SS-2/kineticna-teorija-plinov#predznaki
besedilo: »Ko se plin izotermno razširi, opravi delo ($A < 0$) in prav toliko toplote prejme iz okolice ($Q > 0$). Ko ga izotermno stisnemo, je $A > 0$ in plin odda toploto ($Q < 0$).« -/
theorem predznaki {c V₁ V₂ Q : ℝ} (hc : 0 < c) (h1 : 0 < V₁) (h2 : 0 < V₂) (hQ : Aiz c V₁ V₂ + Q = 0) :
    (V₁ < V₂ ↔ Aiz c V₁ V₂ < 0) ∧ (V₁ < V₂ ↔ 0 < Q) ∧ (V₂ < V₁ ↔ 0 < Aiz c V₁ V₂) ∧ (V₂ < V₁ ↔ Q < 0) ∧
      Q = -Aiz c V₁ V₂ := by
  have a : V₁ < V₂ ↔ Aiz c V₁ V₂ < 0 := by
    rw [Aiz_ln h1 h2, ← neg_pos, ← mul_neg, mul_pos_iff_of_pos_left hc, neg_pos, Real.log_neg_iff (by positivity), div_lt_one h2]
  have b : V₂ < V₁ ↔ 0 < Aiz c V₁ V₂ := by
    rw [Aiz_ln h1 h2, mul_pos_iff_of_pos_left hc, Real.log_pos_iff (by positivity), one_lt_div h2]
  refine ⟨a, a.trans ?_, b, b.trans ?_, by linarith⟩ <;> constructor <;> intro h <;> linarith

example := predznaki (c := 200) (V₁ := 2) (V₂ := 1) (Q := -Aiz 200 2 1) (by norm_num) (by norm_num) (by norm_num) (by ring)

/-- Razlaga 5: na izotermi pV = c: 2V → p/2; pri višji temperaturi je pri istem V večji tlak; velikost dela je ploščina
(integral p = c/V).
trditev: FIZ-SS-2/kineticna-teorija-plinov#izoterma
besedilo: »V diagramu $p$–$V$ je izoterma krivulja $pV = \text{konst.}$: dvakrat večja prostornina, pol manjši tlak. Pri višji temperaturi leži izoterma višje. Velikost dela je ploščina pod krivuljo.« -/
theorem izoterma {n R T : ℝ} (hn : 0 < n) (hR : 0 < R) (hT : 0 < T) :
    (∀ p V p' : ℝ, 0 < V → p * V = n * R * T → p' * (2 * V) = n * R * T → p' = p / 2) ∧
    (∀ p p' V T' : ℝ, 0 < V → T < T' → p * V = n * R * T → p' * V = n * R * T' → p < p') ∧
    (∀ V₁ V₂ : ℝ, 0 < V₁ → V₁ ≤ V₂ → |Aiz (n * R * T) V₁ V₂| = ∫ V in V₁..V₂, n * R * T / V) := by
  refine ⟨fun p V p' hV h1 h2 => ?_, fun p p' V T' hV hTT h1 h2 => ?_, fun V₁ V₂ h1 h12 => ?_⟩
  · refine mul_right_cancel₀ hV.ne' ?_
    linear_combination 1 / 2 * h2 - 1 / 2 * h1
  · refine lt_of_mul_lt_mul_right ?_ hV.le
    rw [h1, h2]; exact mul_lt_mul_of_pos_left hTT (by positivity)
  · rw [Aiz, abs_neg, abs_of_nonneg]
    refine intervalIntegral.integral_nonneg h12 fun x hx => ?_
    have : 0 < x := lt_of_lt_of_le h1 hx.1
    positivity

example := (izoterma (n := 1) (R := 1) (T := 2) (by norm_num) (by norm_num) (by norm_num)).1 2 1 1 (by norm_num)
  (by norm_num) (by norm_num)
example := (izoterma (n := 1) (R := 1) (T := 2) (by norm_num) (by norm_num) (by norm_num)).2.1 2 4 1 4 (by norm_num)
  (by norm_num) (by norm_num) (by norm_num)
example := (izoterma (n := 1) (R := 1) (T := 2) (by norm_num) (by norm_num) (by norm_num)).2.2 1 2 (by norm_num) (by norm_num)

/-- Tabela: stalna prostornina.
trditev: FIZ-SS-2/kineticna-teorija-plinov#tabela-v
besedilo: »| $V$ | $0$ | $m c_v \Delta T$ |« -/
theorem tabela_v {f m M R V p₁ p₂ T₁ T₂ A Q : ℝ} (h : Izohorna f m M R V p₁ p₂ T₁ T₂ A Q) :
    A = 0 ∧ Q = m * cv f M R * (T₂ - T₁) := by
  refine ⟨h.delo, ?_⟩
  have := h.prvi
  unfold Prvi Wn at this
  rw [h.delo] at this
  unfold cv
  rw [show m * (f * R / (2 * M)) * (T₂ - T₁) = f / 2 * (m / M) * R * (T₂ - T₁) by ring]
  linear_combination this

example := tabela_v jeklenka

/-- Tabela: stalni tlak.
trditev: FIZ-SS-2/kineticna-teorija-plinov#tabela-p
besedilo: »| $p$ | $-p\,\Delta V$ | $m c_p \Delta T$ |« -/
theorem tabela_p {f m M R p V₁ V₂ T₁ T₂ A Q : ℝ} (h : Izobarna f m M R p V₁ V₂ T₁ T₂ A Q) :
    A = -p * (V₂ - V₁) ∧ Q = m * cp f M R * (T₂ - T₁) := by
  refine ⟨by rw [h.delo]; ring, ?_⟩
  rw [(izobarna_delo h).2, cp]; ring

example := tabela_p balon

/-- Tabela: stalna temperatura.
trditev: FIZ-SS-2/kineticna-teorija-plinov#tabela-t
besedilo: »| $T$ | $-Q$ | $-A$ |« -/
theorem tabela_t {f m M R T p₁ V₁ p₂ V₂ A Q : ℝ} (h : Izotermna f m M R T p₁ V₁ p₂ V₂ A Q) : A = -Q ∧ Q = -A := by
  have := h.prvi
  unfold Prvi at this
  constructor <;> linarith

example := tabela_t crpalka

/-- Pod tabelo: ΔW_n = m·c_v·ΔT za poljubni temperaturi, pri ΔT = 0 nič.
trditev: FIZ-SS-2/kineticna-teorija-plinov#vse-tri
besedilo: »Pri vseh treh je $\Delta W_n = m c_v \Delta T$ (točka 6), pri izotermni torej $0$.« -/
theorem vse_tri (f m M R T₁ T₂ : ℝ) : Wn f m M R T₂ - Wn f m M R T₁ = m * cv f M R * (T₂ - T₁) ∧
    Wn f m M R T₁ - Wn f m M R T₁ = 0 := by
  refine ⟨by unfold Wn cv; ring, sub_self _⟩

/-! ## Razlaga 6: specifični toploti -/

/-- Razlaga 6: stalna prostornina, vsa toplota v notranjo energijo.
trditev: FIZ-SS-2/kineticna-teorija-plinov#brez-dela
besedilo: »Plin ne opravi dela ($A = 0$), vsa toplota gre v notranjo energijo.« -/
theorem brez_dela {f m M R V p₁ p₂ T₁ T₂ A Q : ℝ} (h : Izohorna f m M R V p₁ p₂ T₁ T₂ A Q) :
    A = 0 ∧ Q = Wn f m M R T₂ - Wn f m M R T₁ := by
  have := h.prvi
  unfold Prvi at this
  exact ⟨h.delo, by rw [h.delo] at this; linarith⟩

example := brez_dela jeklenka

/-- Razlaga 6: enoatomni plin (f = 3).
trditev: FIZ-SS-2/kineticna-teorija-plinov#izohorna-toplota
besedilo: »$$Q = \Delta W_n = \frac{3}{2}\,\frac{m}{M}\,R\,\Delta T$$« -/
theorem izohorna_toplota {m M R V p₁ p₂ T₁ T₂ A Q : ℝ} (h : Izohorna 3 m M R V p₁ p₂ T₁ T₂ A Q) :
    Q = Wn 3 m M R T₂ - Wn 3 m M R T₁ ∧ Q = 3 / 2 * (m / M) * R * (T₂ - T₁) := by
  refine ⟨(brez_dela h).2, ?_⟩
  rw [(brez_dela h).2, Wn, Wn]; ring

example := izohorna_toplota jeklenka

/-- Razlaga 6: c v zapisu Q = m·c·ΔT je natanko 3R/(2M).
trditev: FIZ-SS-2/kineticna-teorija-plinov#cv-enoatomni
besedilo: »$$c_v = \frac{3R}{2M}$$« -/
theorem cv_enoatomni {m M R V p₁ p₂ T₁ T₂ A Q : ℝ} (h : Izohorna 3 m M R V p₁ p₂ T₁ T₂ A Q) (hm : 0 < m) (hT : T₁ ≠ T₂)
    (c : ℝ) : Q = m * c * (T₂ - T₁) ↔ c = 3 * R / (2 * M) := by
  have hd : m * (T₂ - T₁) ≠ 0 := mul_ne_zero hm.ne' (sub_ne_zero.2 hT.symm)
  have e := (tabela_v h).2
  rw [cv] at e
  constructor
  · intro hc; exact mul_left_cancel₀ hd (by linear_combination e - hc)
  · rintro rfl; exact e

example := cv_enoatomni jeklenka (by norm_num) (by norm_num) 1

/-- Razlaga 6: stalni tlak.
trditev: FIZ-SS-2/kineticna-teorija-plinov#stalni-tlak
besedilo: »Iz $pV = nRT$ z $n = m/M$ pri stalnem $p$ sledi $p\,\Delta V = nR\,\Delta T$, zato je $A = -nR\,\Delta T$. Notranja energija je odvisna le od temperature, zato je tudi tu $\Delta W_n = m c_v \Delta T$. Toplota mora pokriti še delo, $Q = \Delta W_n - A$:« -/
theorem stalni_tlak {f m M R p V₁ V₂ T₁ T₂ A Q : ℝ} (h : Izobarna f m M R p V₁ V₂ T₁ T₂ A Q) :
    p * (V₂ - V₁) = m / M * R * (T₂ - T₁) ∧ A = -(m / M * R * (T₂ - T₁)) ∧
      Wn f m M R T₂ - Wn f m M R T₁ = m * cv f M R * (T₂ - T₁) ∧ Q = Wn f m M R T₂ - Wn f m M R T₁ - A := by
  have a := (izobarna_delo h).1
  have b := h.prvi
  unfold Prvi at b
  exact ⟨by linarith [h.delo], a, (vse_tri f m M R T₁ T₂).1, by linarith⟩

example := stalni_tlak balon

/-- Razlaga 6: toplota pri stalnem tlaku.
trditev: FIZ-SS-2/kineticna-teorija-plinov#toplota-p
besedilo: »$$Q = m c_v \Delta T + \frac{m}{M} R\,\Delta T$$« -/
theorem toplota_p {f m M R p V₁ V₂ T₁ T₂ A Q : ℝ} (h : Izobarna f m M R p V₁ V₂ T₁ T₂ A Q) :
    Q = m * cv f M R * (T₂ - T₁) + m / M * R * (T₂ - T₁) := by
  rw [(izobarna_delo h).2, cv]; ring

example := toplota_p balon

/-- Razlaga 6: zapis Q = m·c_p·ΔT je mogoč z natanko eno vrednostjo, c_p = (f+2)R/(2M).
trditev: FIZ-SS-2/kineticna-teorija-plinov#cp-zapis
besedilo: »To zapišemo kot $Q = m c_p \Delta T$, kjer je **specifična toplota pri stalnem tlaku** $c_p$. Ko zgornjo vrstico deliš z $m\,\Delta T$« -/
theorem cp_zapis {f m M R p V₁ V₂ T₁ T₂ A Q : ℝ} (h : Izobarna f m M R p V₁ V₂ T₁ T₂ A Q) (hm : 0 < m) (hT : T₁ ≠ T₂)
    (c : ℝ) : Q = m * c * (T₂ - T₁) ↔ c = cp f M R := by
  have hd : m * (T₂ - T₁) ≠ 0 := mul_ne_zero hm.ne' (sub_ne_zero.2 hT.symm)
  have e := (tabela_p h).2
  constructor
  · intro hc; exact mul_left_cancel₀ hd (by linear_combination e - hc)
  · rintro rfl; exact e

example := cp_zapis balon (by norm_num) (by norm_num) 1

/-- Razlaga 6: c_p, določen s Q = m·c_p·ΔT, je natanko c_v + R/M (m > 0, ΔT ≠ 0).
trditev: FIZ-SS-2/kineticna-teorija-plinov#mayer
besedilo: »$$c_p - c_v = \frac{R}{M}$$« -/
theorem mayer {f m M R p V₁ V₂ T₁ T₂ A Q : ℝ} (h : Izobarna f m M R p V₁ V₂ T₁ T₂ A Q) (hm : 0 < m) (hT : T₁ ≠ T₂)
    (c : ℝ) : Q = m * c * (T₂ - T₁) ↔ c - cv f M R = R / M := by
  have hd : m * (T₂ - T₁) ≠ 0 := mul_ne_zero hm.ne' (sub_ne_zero.2 hT.symm)
  have e := toplota_p h
  constructor
  · intro hc; exact mul_left_cancel₀ hd (by linear_combination e - hc)
  · intro hc
    rw [eq_add_of_sub_eq hc, e]; ring

example := mayer balon (by norm_num) (by norm_num) 1

/-- Razlaga 6: c_p = c_v + R/M za f = 3 in f = 5; helij (M = 4) in zrak (M = 29).
trditev: FIZ-SS-2/kineticna-teorija-plinov#specificne-toplote
besedilo: »Za enoatomni plin je $c_p = 5R/(2M)$. Za helij to da $c_v \approx 3120\,\mathrm{J/(kg\,K)}$ in $c_p \approx 5190\,\mathrm{J/(kg\,K)}$. Za dvoatomni plin je $c_v = 5R/(2M)$ in $c_p = 7R/(2M)$; za zrak ($M = 29\,\mathrm{kg/kmol}$) to da $716$ in $1003\,\mathrm{J/(kg\,K)}$« -/
theorem specificne_toplote (M R : ℝ) : cv 3 M R + R / M = 5 * R / (2 * M) ∧ |cv 3 4 Ro - 3120| < 5 ∧
    |cv 3 4 Ro + Ro / 4 - 5190| < 5 ∧ cv 5 M R = 5 * R / (2 * M) ∧ cv 5 M R + R / M = 7 * R / (2 * M) ∧
    |cv 5 29 Ro - 716| < 0.5 ∧ |cv 5 29 Ro + Ro / 29 - 1003| < 0.5 := by
  refine ⟨by unfold cv; ring, by rw [abs_lt]; norm_num [cv, Ro], by rw [abs_lt]; norm_num [cv, Ro], rfl,
    by unfold cv; ring, by rw [abs_lt]; norm_num [cv, Ro], by rw [abs_lt]; norm_num [cv, Ro]⟩

/-- Razlaga 6: ΔW_n = m·c_v·ΔT za poljubni stanji, posebej pri stalnem tlaku.
trditev: FIZ-SS-2/kineticna-teorija-plinov#vsaka-sprememba
besedilo: »velja $\Delta W_n = m c_v \Delta T$ pri vsaki spremembi idealnega plina, tudi pri izobarni.« -/
theorem vsaka_sprememba (f m M R : ℝ) : (∀ T₁ T₂, Wn f m M R T₂ - Wn f m M R T₁ = m * cv f M R * (T₂ - T₁)) ∧
    ∀ p V₁ V₂ T₁ T₂ A Q, Izobarna f m M R p V₁ V₂ T₁ T₂ A Q → A + Q = m * cv f M R * (T₂ - T₁) :=
  ⟨fun T₁ T₂ => (vse_tri f m M R T₁ T₂).1, fun _ _ _ T₁ T₂ _ _ h => h.prvi.trans (vse_tri f m M R T₁ T₂).1⟩

example := (vsaka_sprememba 3 0.4 4 8310).2 1000 182.82 199.44 220 240 (-16620) 41550 balon

/-! ## Primer 1 -/

/-- Primer 1, obrazci: N atomov z maso m, vsak s prostornino V₀ v kocki z robom d.
trditev: FIZ-SS-2/kineticna-teorija-plinov#p1-obrazci
besedilo: »$N = \dfrac{m N_A}{M}$, $V_0 = \dfrac{M}{\rho N_A}$« -/
theorem p1_obrazci {m M ρ n N NA V₀ : ℝ} (hM : 0 < M) (hr : 0 < ρ) (hNA : 0 < NA) (h1 : m = n * M) (h2 : N = n * NA)
    (h3 : ρ * (NA * V₀) = M) : N = m * NA / M ∧ V₀ = M / (ρ * NA) := by
  refine ⟨stevilo_delcev hM h1 h2, ?_⟩
  rw [eq_div_iff (by positivity)]; linarith

example := p1_obrazci (m := 1) (M := 2) (ρ := 1) (n := 0.5) (N := 1) (NA := 2) (V₀ := 1) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 1: 56 g v kilogramih.
trditev: FIZ-SS-2/kineticna-teorija-plinov#p1-masa
besedilo: »$m = 0{,}056\,\mathrm{kg}$.« -/
theorem p1_masa (m : ℝ) (h : m = 56 / 1000) : m = 0.056 := by rw [h]; norm_num

example := p1_masa (56 / 1000) rfl

/-- Primer 1: N iz m = nM, N = nN_A s podatki železa.
trditev: FIZ-SS-2/kineticna-teorija-plinov#p1-n
besedilo: »$$N = \frac{0{,}056 \cdot 6{,}02 \cdot 10^{26}}{56}$$« -/
theorem p1_n (n N : ℝ) (h1 : 0.056 = n * 56) (h2 : N = n * NAv) : N = 0.056 * (6.02 * 10 ^ 26) / 56 :=
  stevilo_delcev (by norm_num) h1 h2

example := p1_n 0.001 (0.001 * NAv) (by norm_num) rfl

/-- Primer 1: izid.
trditev: FIZ-SS-2/kineticna-teorija-plinov#p1-izid
besedilo: »$$N = 6{,}02 \cdot 10^{23}$$« -/
theorem p1_izid (n N : ℝ) (h1 : 0.056 = n * 56) (h2 : N = n * NAv) : N = 6.02 * 10 ^ 23 := by
  rw [p1_n n N h1 h2]; norm_num

example := p1_izid 0.001 (0.001 * NAv) (by norm_num) rfl

/-- Primer 1: prostornina na atom.
trditev: FIZ-SS-2/kineticna-teorija-plinov#p1-v
besedilo: »$$V_0 = \frac{56\,\mathrm{m^3}}{7870 \cdot 6{,}02 \cdot 10^{26}}$$« -/
theorem p1_v (V₀ : ℝ) : 7870 * (NAv * V₀) = 56 ↔ V₀ = 56 / (7870 * (6.02 * 10 ^ 26)) := by
  rw [eq_div_iff (by norm_num), NAv]; constructor <;> intro h <;> linarith

/-- Primer 1: prostornina na atom, približno.
trditev: FIZ-SS-2/kineticna-teorija-plinov#p1-v-izid
besedilo: »$$V_0 \approx 1{,}18 \cdot 10^{-29}\,\mathrm{m^3}$$« -/
theorem p1_v_izid : |56 / (7870 * NAv) - 1.18 * 10 ^ (-29 : ℤ)| < 0.005 * 10 ^ (-29 : ℤ) := by
  rw [abs_lt]; norm_num [NAv]

/-- Primer 1: tretji koren.
trditev: FIZ-SS-2/kineticna-teorija-plinov#p1-koren
besedilo: »$1{,}18 \cdot 10^{-29} = 11{,}8 \cdot 10^{-30}$, $\sqrt[3]{11{,}8} \approx 2{,}28$ in $\sqrt[3]{10^{-30}} = 10^{-10}$.« -/
theorem p1_koren : (1.18 * 10 ^ (-29 : ℤ) : ℝ) = 11.8 * 10 ^ (-30 : ℤ) ∧ |k3 11.8 - 2.28| < 0.005 ∧
    k3 (10 ^ (-30 : ℤ)) = 10 ^ (-10 : ℤ) := by
  refine ⟨by norm_num, k3_meja _ _ ?_ ?_ ?_ ?_, ((rob_kocke (by positivity) (by positivity)).1 ?_).symm⟩ <;> norm_num

/-- Primer 1: odgovor.
trditev: FIZ-SS-2/kineticna-teorija-plinov#p1-odgovor
besedilo: »košček ima $6{,}02 \cdot 10^{23}$ atomov, premer atoma železa je približno $2{,}3 \cdot 10^{-10}\,\mathrm{m}$.« -/
theorem p1_odgovor : 0.056 * NAv / 56 = 6.02 * 10 ^ 23 ∧
    |k3 (56 / (7870 * NAv)) - 2.3 * 10 ^ (-10 : ℤ)| < 0.05 * 10 ^ (-10 : ℤ) :=
  ⟨by norm_num [NAv], zlato_zelezo.2.2.2⟩

/-! ## Primer 2 -/

/-- Primer 2, obrazci: N_A molekul z maso m₀ ima maso M; hitrost iz W̄ = m₀v²/2.
trditev: FIZ-SS-2/kineticna-teorija-plinov#p2-obrazci
besedilo: »$m_0 = \dfrac{M}{N_A}$, $v = \sqrt{\dfrac{2 \overline{W}_k}{m_0}}$« -/
theorem p2_obrazci {M NA m₀ v W : ℝ} (hM : 0 < M) (hNA : 0 < NA) (hv : 0 ≤ v) (h : NA * m₀ = M) (hW : W = Wk m₀ v) :
    m₀ = M / NA ∧ v = √(2 * W / m₀) := by
  have e : m₀ = M / NA := by rw [eq_div_iff hNA.ne']; linarith
  exact ⟨e, hitrost (by rw [e]; positivity) hv hW⟩

example := p2_obrazci (M := 4) (NA := 2) (m₀ := 2) (v := 3) (W := 9) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num [Wk])

/-- Primer 2: iz plinske enačbe in pV = 2NW̄/3 pri T = 210 K.
trditev: FIZ-SS-2/kineticna-teorija-plinov#p2-w
besedilo: »$$\overline{W}_k = 1{,}5 \cdot 1{,}38 \cdot 10^{-23} \cdot 210$$« -/
theorem p2_w {p V N W : ℝ} (hN : 0 < N) (h : p * V = 2 * N * W / 3) (h2 : p * V = N * kB * 210) :
    W = 1.5 * (1.38 * 10 ^ (-23 : ℤ)) * 210 := by
  rw [(povprecna_energija hN h kB 210).1 h2, kB]; norm_num

example := p2_w (p := kB * 210) (V := 1) (N := 1) (W := 3 / 2 * kB * 210) (by norm_num) (by ring) (by ring)

/-- Primer 2: povprečna energija.
trditev: FIZ-SS-2/kineticna-teorija-plinov#p2-w-izid
besedilo: »$$\overline{W}_k \approx 4{,}35 \cdot 10^{-21}\,\mathrm{J}$$« -/
theorem p2_w_izid : |3 / 2 * kB * 210 - 4.35 * 10 ^ (-21 : ℤ)| < 0.005 * 10 ^ (-21 : ℤ) := by
  rw [abs_lt]; norm_num [kB]

/-- Primer 2: masa molekule CO₂.
trditev: FIZ-SS-2/kineticna-teorija-plinov#p2-m
besedilo: »$$m_0 = \frac{44\,\mathrm{kg}}{6{,}02 \cdot 10^{26}}$$« -/
theorem p2_m (m₀ : ℝ) : NAv * m₀ = 44 ↔ m₀ = 44 / (6.02 * 10 ^ 26) := by
  rw [eq_div_iff (by norm_num), NAv, mul_comm]

/-- Primer 2: masa molekule, približno.
trditev: FIZ-SS-2/kineticna-teorija-plinov#p2-m-izid
besedilo: »$$m_0 \approx 7{,}31 \cdot 10^{-26}\,\mathrm{kg}$$« -/
theorem p2_m_izid : |44 / NAv - 7.31 * 10 ^ (-26 : ℤ)| < 0.005 * 10 ^ (-26 : ℤ) := by
  rw [abs_lt]; norm_num [NAv]

/-- Primer 2: splošno izražena hitrost.
trditev: FIZ-SS-2/kineticna-teorija-plinov#p2-izrazi
besedilo: »Iz $\overline{W}_k = \frac{1}{2} m_0 v^2$ izrazimo hitrost:« -/
theorem p2_izrazi {m₀ v W : ℝ} (hm : 0 < m₀) (hv : 0 ≤ v) (hW : 0 ≤ W) : W = 1 / 2 * m₀ * v ^ 2 ↔ v = √(2 * W / m₀) := by
  rw [← hitrost_iff hm hv hW, Wk, show 1 / 2 * m₀ * v ^ 2 = m₀ * v ^ 2 / 2 by ring]

example := p2_izrazi (m₀ := 2) (v := 3) (W := 9) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 2: hitrost iz zaokroženih vmesnih vrednosti.
trditev: FIZ-SS-2/kineticna-teorija-plinov#p2-v
besedilo: »$$v = \sqrt{\frac{2 \cdot 4{,}35 \cdot 10^{-21}}{7{,}31 \cdot 10^{-26}}}\,\mathrm{m/s}$$« -/
theorem p2_v (v : ℝ) (hv : 0 ≤ v) : 4.35 * 10 ^ (-21 : ℤ) = 1 / 2 * (7.31 * 10 ^ (-26 : ℤ)) * v ^ 2 ↔
    v = √(2 * (4.35 * 10 ^ (-21 : ℤ)) / (7.31 * 10 ^ (-26 : ℤ))) := by
  rw [← hitrost_iff (by norm_num) hv (by norm_num), Wk]
  constructor <;> intro h <;> rw [h] <;> ring

example := p2_v 1 (by norm_num)

/-- Primer 2: hitrost 345 m/s iz zaokroženih in iz natančnih vmesnih vrednosti.
trditev: FIZ-SS-2/kineticna-teorija-plinov#p2-v-izid
besedilo: »$$v \approx 345\,\mathrm{m/s}$$« -/
theorem p2_v_izid : |√(2 * (4.35 * 10 ^ (-21 : ℤ)) / (7.31 * 10 ^ (-26 : ℤ))) - 345| < 0.5 ∧
    |√(2 * (3 / 2 * kB * 210) / (44 / NAv)) - 345| < 0.5 := by
  constructor <;> refine koren_meja _ _ ?_ ?_ ?_ ?_ <;> norm_num [kB, NAv]

/-- Primer 2: odgovor za molekulo CO₂ pri 210 K.
trditev: FIZ-SS-2/kineticna-teorija-plinov#p2-odgovor
besedilo: »molekula ima v povprečju $4{,}35 \cdot 10^{-21}\,\mathrm{J}$ kinetične energije in se giblje s hitrostjo okoli $345\,\mathrm{m/s}$.« -/
theorem p2_odgovor (v : ℝ) (hv : 0 ≤ v) (h : 3 / 2 * kB * 210 = Wk (44 / NAv) v) :
    |Wk (44 / NAv) v - 4.35 * 10 ^ (-21 : ℤ)| < 0.005 * 10 ^ (-21 : ℤ) ∧ |v - 345| < 0.5 := by
  refine ⟨by rw [← h]; exact p2_w_izid, ?_⟩
  rw [hitrost (by norm_num [NAv]) hv h]; exact p2_v_izid.2

example := p2_odgovor (√(2 * (3 / 2 * kB * 210) / (44 / NAv))) (by positivity)
  ((hitrost_iff (by norm_num [NAv]) (by positivity) (by norm_num [kB])).2 rfl)

/-! ## Primer 3 -/

/-- Primer 3, obrazci za enoatomni plin pri stalnem tlaku.
trditev: FIZ-SS-2/kineticna-teorija-plinov#p3-obrazci
besedilo: »$\Delta W_n = \dfrac{3}{2}\,\dfrac{m}{M}\,R\,\Delta T$, $A = -\dfrac{m}{M}R\,\Delta T$, $Q = \Delta W_n - A$« -/
theorem p3_obrazci {m M R p V₁ V₂ T₁ T₂ A Q : ℝ} (h : Izobarna 3 m M R p V₁ V₂ T₁ T₂ A Q) :
    Wn 3 m M R T₂ - Wn 3 m M R T₁ = 3 / 2 * (m / M) * R * (T₂ - T₁) ∧ A = -(m / M) * R * (T₂ - T₁) ∧
      Q = Wn 3 m M R T₂ - Wn 3 m M R T₁ - A :=
  ⟨by unfold Wn; ring, by rw [(izobarna_delo h).1]; ring, (stalni_tlak h).2.2.2⟩

example := p3_obrazci balon

/-- Primer 3: količina helija.
trditev: FIZ-SS-2/kineticna-teorija-plinov#p3-n
besedilo: »Količina helija: $n = m/M = 0{,}10\,\mathrm{kmol}$.« -/
theorem p3_n (n : ℝ) : 0.40 = n * 4 ↔ n = 0.10 := by constructor <;> intro h <;> linarith

/-- Primer 3: sprememba notranje energije pri ΔT = 20 K.
trditev: FIZ-SS-2/kineticna-teorija-plinov#p3-w
besedilo: »$$\Delta W_n = 1{,}5 \cdot 0{,}10 \cdot 8310 \cdot 20$$« -/
theorem p3_w (T₁ T₂ : ℝ) (h : T₂ - T₁ = 20) : Wn 3 0.40 4 Ro T₂ - Wn 3 0.40 4 Ro T₁ = 1.5 * 0.10 * 8310 * 20 := by
  rw [(vse_tri 3 0.40 4 Ro T₁ T₂).1, h]; norm_num [cv, Ro]

example := p3_w 220 240 (by norm_num)

/-- Primer 3: ΔW_n = 24 930 J.
trditev: FIZ-SS-2/kineticna-teorija-plinov#p3-w-izid
besedilo: »$$\Delta W_n = 24\,930\,\mathrm{J} \approx 24{,}9\,\mathrm{kJ}$$« -/
theorem p3_w_izid (T₁ T₂ : ℝ) (h : T₂ - T₁ = 20) : Wn 3 0.40 4 Ro T₂ - Wn 3 0.40 4 Ro T₁ = 24930 ∧
    |(24930 / 1000 : ℝ) - 24.9| < 0.05 := by
  refine ⟨by rw [p3_w T₁ T₂ h]; norm_num, by rw [abs_lt]; norm_num⟩

example := p3_w_izid 220 240 (by norm_num)

/-- Primer 3: prejeto delo pri kateremkoli stalnem tlaku.
trditev: FIZ-SS-2/kineticna-teorija-plinov#p3-a
besedilo: »$$A = -0{,}10 \cdot 8310 \cdot 20\,\mathrm{J}$$« -/
theorem p3_a {p V₁ V₂ T₁ T₂ A Q : ℝ} (h : Izobarna 3 0.4 4 8310 p V₁ V₂ T₁ T₂ A Q) (hT : T₂ - T₁ = 20) :
    A = -0.10 * 8310 * 20 := by
  rw [(izobarna_delo h).1, hT]; norm_num

example := p3_a balon (by norm_num)

/-- Primer 3: izid za delo.
trditev: FIZ-SS-2/kineticna-teorija-plinov#p3-a-izid
besedilo: »$$A = -16\,620\,\mathrm{J}$$« -/
theorem p3_a_izid {p V₁ V₂ T₁ T₂ A Q : ℝ} (h : Izobarna 3 0.4 4 8310 p V₁ V₂ T₁ T₂ A Q) (hT : T₂ - T₁ = 20) :
    A = -16620 := by
  rw [p3_a h hT]; norm_num

example := p3_a_izid balon (by norm_num)

/-- Primer 3: prvi zakon, razrešen za Q.
trditev: FIZ-SS-2/kineticna-teorija-plinov#p3-prvi
besedilo: »Prvi zakon, $Q = \Delta W_n - A$:« -/
theorem p3_prvi (A Q W₁ W₂ : ℝ) : Prvi A Q W₁ W₂ ↔ Q = W₂ - W₁ - A := by
  unfold Prvi; constructor <;> intro h <;> linarith

/-- Primer 3: toplota iz prvega zakona.
trditev: FIZ-SS-2/kineticna-teorija-plinov#p3-q
besedilo: »$$Q = 24\,930\,\mathrm{J} + 16\,620\,\mathrm{J}$$« -/
theorem p3_q {p V₁ V₂ T₁ T₂ A Q : ℝ} (h : Izobarna 3 0.4 4 8310 p V₁ V₂ T₁ T₂ A Q) (hT : T₂ - T₁ = 20) :
    Q = Wn 3 0.4 4 8310 T₂ - Wn 3 0.4 4 8310 T₁ - A ∧ Q = 24930 + 16620 := by
  refine ⟨(stalni_tlak h).2.2.2, ?_⟩
  rw [(izobarna_delo h).2, hT]; norm_num

example := p3_q balon (by norm_num)

/-- Primer 3: Q = 41 550 J.
trditev: FIZ-SS-2/kineticna-teorija-plinov#p3-q-izid
besedilo: »$$Q = 41\,550\,\mathrm{J} \approx 41{,}6\,\mathrm{kJ}$$« -/
theorem p3_q_izid {p V₁ V₂ T₁ T₂ A Q : ℝ} (h : Izobarna 3 0.4 4 8310 p V₁ V₂ T₁ T₂ A Q) (hT : T₂ - T₁ = 20) :
    Q = 41550 ∧ |Q / 1000 - 41.6| ≤ 0.05 := by
  have e : Q = 41550 := by rw [(p3_q h hT).2]; norm_num
  refine ⟨e, by rw [e, abs_le]; norm_num⟩

example := p3_q_izid balon (by norm_num)

/-- Primer 3: preverba s c_p (41,55 je natanko na polovici, zaokroženo navzgor).
trditev: FIZ-SS-2/kineticna-teorija-plinov#p3-preverba
besedilo: »$c_p = 5R/(2M)$ je približno $5194\,\mathrm{J/(kg\,K)}$, zato je $Q = m c_p \Delta T \approx 41{,}6\,\mathrm{kJ}$.« -/
theorem p3_preverba : cp 3 4 Ro = 5 * Ro / (2 * 4) ∧ |cp 3 4 Ro - 5194| < 0.5 ∧
    |0.40 * cp 3 4 Ro * 20 / 1000 - 41.6| ≤ 0.05 := by
  refine ⟨by norm_num [cp], by rw [abs_lt]; norm_num [cp, Ro], by rw [abs_le]; norm_num [cp, Ro]⟩

/-- Primer 3: odgovor; v togi jeklenki (izohorno) zadošča 24,9 kJ.
trditev: FIZ-SS-2/kineticna-teorija-plinov#p3-odgovor
besedilo: »notranja energija naraste za $24{,}9\,\mathrm{kJ}$, helij prejme delo $A \approx -16{,}6\,\mathrm{kJ}$ (to pomeni, da $16{,}6\,\mathrm{kJ}$ dela odda), Sonce mu da $41{,}6\,\mathrm{kJ}$ toplote. V togi jeklenki bi za isto segrevanje zadoščalo $24{,}9\,\mathrm{kJ}$.« -/
theorem p3_odgovor {p V₁ V₂ T₁ T₂ A Q : ℝ} (h : Izobarna 3 0.4 4 8310 p V₁ V₂ T₁ T₂ A Q) (hT : T₂ - T₁ = 20)
    {V p₁ p₂ A' Q' : ℝ} (h' : Izohorna 3 0.4 4 8310 V p₁ p₂ T₁ T₂ A' Q') :
    |(Wn 3 0.4 4 8310 T₂ - Wn 3 0.4 4 8310 T₁) / 1000 - 24.9| < 0.05 ∧ |A / 1000 - -16.6| < 0.05 ∧
      |Q / 1000 - 41.6| ≤ 0.05 ∧ |Q' / 1000 - 24.9| < 0.05 := by
  have e := (p3_obrazci h).1
  have e' := (izohorna_toplota h').2
  rw [hT] at e e'
  refine ⟨by rw [e, abs_lt]; norm_num, by rw [p3_a_izid h hT, abs_lt]; norm_num, (p3_q_izid h hT).2,
    by rw [e', abs_lt]; norm_num⟩

example := p3_odgovor balon (by norm_num) jeklenka

/-! ## Primer 4 -/

/-- Primer 4: zveza pri stalni temperaturi in prvi zakon.
trditev: FIZ-SS-2/kineticna-teorija-plinov#p4-obrazci
besedilo: »$p_1 V_1 = p_2 V_2$, $A + Q = \Delta W_n$ z $\Delta W_n = 0$« -/
theorem p4_obrazci {f m M R T p₁ V₁ p₂ V₂ A Q : ℝ} (h : Izotermna f m M R T p₁ V₁ p₂ V₂ A Q) :
    p₁ * V₁ = p₂ * V₂ ∧ A + Q = 0 := by
  have := h.prvi
  unfold Prvi at this
  exact ⟨(izotermna (f := f) h.z h.k rfl).1, by linarith⟩

example := p4_obrazci crpalka

/-- Primer 4: končni tlak (V₂ > 0).
trditev: FIZ-SS-2/kineticna-teorija-plinov#p4-tlak
besedilo: »Izotermna sprememba, $p_2 = p_1 V_1/V_2$:« -/
theorem p4_tlak {f m M R T p₁ V₁ p₂ V₂ A Q : ℝ} (h : Izotermna f m M R T p₁ V₁ p₂ V₂ A Q) (hV : 0 < V₂) :
    p₂ = p₁ * V₁ / V₂ := by
  rw [eq_div_iff hV.ne', (p4_obrazci h).1]

example := p4_tlak crpalka (by norm_num)

/-- Primer 4: 2,0 L na 1,0 L od 10⁵ Pa; faktor 1/1000 (litri) se krajša.
trditev: FIZ-SS-2/kineticna-teorija-plinov#p4-vstavi
besedilo: »$$p_2 = \frac{1{,}0 \cdot 10^5 \cdot 2{,}0}{1{,}0}\,\mathrm{Pa}$$« -/
theorem p4_vstavi {f m M R T p₂ A Q : ℝ}
    (h : Izotermna f m M R T (1.0 * 10 ^ 5) (2.0 / 1000) p₂ (1.0 / 1000) A Q) : p₂ = 1.0 * 10 ^ 5 * 2.0 / 1.0 := by
  rw [p4_tlak h (by norm_num)]; norm_num

/-- Črpalka z zapisom podatkov v litrih.
pomozno -/
theorem crpalka' : Izotermna 5 (0.1 * 29 / 1246.5) 29 8310 300 (1.0 * 10 ^ 5) (2.0 / 1000) 200000 (1.0 / 1000) 139 (-139) := by
  constructor <;> norm_num [Plin, Prvi, Wn]

example := p4_vstavi crpalka'

/-- Primer 4: p₂ = 2,0·10⁵ Pa.
trditev: FIZ-SS-2/kineticna-teorija-plinov#p4-izid
besedilo: »$$p_2 = 2{,}0 \cdot 10^5\,\mathrm{Pa}$$« -/
theorem p4_izid {f m M R T p₂ A Q : ℝ}
    (h : Izotermna f m M R T (1.0 * 10 ^ 5) (2.0 / 1000) p₂ (1.0 / 1000) A Q) : p₂ = 2.0 * 10 ^ 5 := by
  rw [p4_vstavi h]; norm_num

example := p4_izid crpalka'

/-- Primer 4: stalna temperatura.
trditev: FIZ-SS-2/kineticna-teorija-plinov#p4-dw
besedilo: »Temperatura je stalna, zato je $\Delta W_n = 0$.« -/
theorem p4_dw (f m M R T₁ T₂ : ℝ) (h : T₁ = T₂) : Wn f m M R T₂ - Wn f m M R T₁ = 0 := by rw [h, sub_self]

example := p4_dw 5 1 29 8310 300 300 rfl

/-- Primer 4: toplota pri A = 139 J; predznak minus pomeni, da jo zrak odda.
trditev: FIZ-SS-2/kineticna-teorija-plinov#p4-toplota
besedilo: »$Q = -A = -139\,\mathrm{J}$. Zrak odda okolici $139\,\mathrm{J}$ toplote, prav toliko, kot je prejel dela; zato se ne segreje.« -/
theorem p4_toplota {f m M R T p₁ V₁ p₂ V₂ Q : ℝ} (h : Izotermna f m M R T p₁ V₁ p₂ V₂ 139 Q) :
    Q = -139 ∧ Q < 0 ∧ |Q| = 139 := by
  have e := (tabela_t h).2
  refine ⟨e, by rw [e]; norm_num, by rw [e]; norm_num⟩

example := p4_toplota crpalka

/-! ## Pogoste napake in povzetek -/

/-- Pogoste napake: enaka energija 3kT/2, težja molekula počasnejša.
trditev: FIZ-SS-2/kineticna-teorija-plinov#tezje
besedilo: »Pri isti temperaturi imajo vse molekule enako povprečno kinetično energijo $3kT/2$. Težja molekula ima enako energijo pri manjši hitrosti.« -/
theorem tezje {k T m₁ m₂ v₁ v₂ : ℝ} (hk : 0 < k) (hT : 0 < T) (hm : 0 < m₁) (hmm : m₁ < m₂) (h1 : 0 ≤ v₁) (h2 : 0 ≤ v₂)
    (e1 : Wk m₁ v₁ = 3 * k * T / 2) (e2 : Wk m₂ v₂ = 3 * k * T / 2) : Wk m₁ v₁ = Wk m₂ v₂ ∧ v₂ < v₁ := by
  have e := e1.trans e2.symm
  refine ⟨e, dusik.1 m₁ m₂ v₁ v₂ hm hmm (lt_of_le_of_ne h2 ?_) h1 e⟩
  rintro rfl
  have : 0 < 3 * k * T / 2 := by positivity
  rw [← e2, Wk] at this
  norm_num at this

example := tezje (k := 2) (T := 1) (m₁ := 6) (m₂ := 24) (v₁ := 1) (v₂ := 1 / 2) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num [Wk]) (by norm_num [Wk])

/-- Pogoste napake: s 27 namesto 300 dobiš v obeh obrazcih 300/27 ≈ 11-krat manjšo vrednost.
trditev: FIZ-SS-2/kineticna-teorija-plinov#celzij
besedilo: »Z $27\,^\circ\mathrm{C}$ namesto $300\,\mathrm{K}$ dobiš enajstkrat premalo.« -/
theorem celzij (k m M R : ℝ) : 3 * k * 300 / 2 = 300 / 27 * (3 * k * 27 / 2) ∧ Wn 3 m M R 300 = 300 / 27 * Wn 3 m M R 27 ∧
    |(300 / 27 : ℝ) - 11| < 0.5 := by
  refine ⟨by ring, by unfold Wn; ring, by rw [abs_lt]; norm_num⟩

/-- Pogoste napake: pri izotermni spremembi z delom A ≠ 0 je Q = −A ≠ 0, torej ni adiabatna.
trditev: FIZ-SS-2/kineticna-teorija-plinov#ni-brez-toplote
besedilo: »Pri izotermni se ne spremeni notranja energija, toplota pa teče: $Q = -A$.« -/
theorem ni_brez_toplote {f m M R T p₁ V₁ p₂ V₂ A Q : ℝ} (h : Izotermna f m M R T p₁ V₁ p₂ V₂ A Q) (hA : A ≠ 0) :
    Wn f m M R T - Wn f m M R T = 0 ∧ Q = -A ∧ Q ≠ 0 := by
  have e := (tabela_t h).2
  exact ⟨sub_self _, e, by rw [e]; exact neg_ne_zero.2 hA⟩

example := ni_brez_toplote crpalka (by norm_num)

/-- Pogoste napake: na mol je N_A in R tisočkrat manjši; mešanje enot zato da tisočkrat napačen N oziroma W_n.
trditev: FIZ-SS-2/kineticna-teorija-plinov#mesanje
besedilo: »**Kilomoli in moli skupaj.** $M$ v $\mathrm{kg/kmol}$ zahteva $N_A = 6{,}02 \cdot 10^{26}\,\mathrm{kmol^{-1}}$ in $R = 8{,}31 \cdot 10^3\,\mathrm{J/(kmol\,K)}$. Mešanje da rezultat, ki je tisočkrat napačen.« -/
theorem mesanje (m M T : ℝ) : 6.02 * 10 ^ 26 = 1000 * (6.02 * 10 ^ 23 : ℝ) ∧ Ro = 1000 * 8.31 ∧
    m * NAv / M = 1000 * (m * (6.02 * 10 ^ 23) / M) ∧ Wn 3 m M Ro T = 1000 * Wn 3 m M 8.31 T := by
  refine ⟨by norm_num, by norm_num [Ro], ?_, ?_⟩
  · rw [NAv, show (6.02 * 10 ^ 26 : ℝ) = 1000 * (6.02 * 10 ^ 23) by norm_num]; ring
  · rw [Wn, Wn, show Ro = 1000 * 8.31 by norm_num [Ro]]; ring

/-- Pogoste napake: m·c_p·ΔT je toplota; ΔW_n je m·c_v·ΔT, razlika Q − ΔW_n je oddano delo −A.
trditev: FIZ-SS-2/kineticna-teorija-plinov#cp-ni-dw
besedilo: »S $c_p$ izračunaš toploto. Notranja energija se pri vsaki spremembi spremeni za $m c_v \Delta T$; razlika je delo.« -/
theorem cp_ni_dw {f m M R p V₁ V₂ T₁ T₂ A Q : ℝ} (h : Izobarna f m M R p V₁ V₂ T₁ T₂ A Q) :
    Q = m * cp f M R * (T₂ - T₁) ∧ Wn f m M R T₂ - Wn f m M R T₁ = m * cv f M R * (T₂ - T₁) ∧
      m * cp f M R * (T₂ - T₁) - m * cv f M R * (T₂ - T₁) = -A := by
  have a := (tabela_p h).2
  have b := (vse_tri f m M R T₁ T₂).1
  exact ⟨a, b, by rw [← a, ← b]; linarith [(stalni_tlak h).2.2.2]⟩

example := cp_ni_dw balon

/-- Povzetek: število delcev z vrednostjo N_A.
trditev: FIZ-SS-2/kineticna-teorija-plinov#povzetek-n
besedilo: »**Število delcev** v masi $m$: $N = m N_A/M$, kjer je $N_A = 6{,}02 \cdot 10^{26}\,\mathrm{kmol^{-1}}$, $M$ v $\mathrm{kg/kmol}$.« -/
theorem povzetek_n {m M n N : ℝ} (hM : 0 < M) (h1 : m = n * M) (h2 : N = n * NAv) : N = m * (6.02 * 10 ^ 26) / M :=
  stevilo_delcev hM h1 h2

example := povzetek_n (m := 0.018) (M := 18) (n := 0.001) (by norm_num) (by norm_num) rfl

/-- Povzetek: d je rob kocke s prostornino V₀ = M/(ρN_A).
trditev: FIZ-SS-2/kineticna-teorija-plinov#povzetek-atom
besedilo: »**Velikost atoma** oceniš iz $V_0 = M/(\rho N_A)$ in $d \approx \sqrt[3]{V_0}$« -/
theorem povzetek_atom {ρ M NA V₀ d : ℝ} (hr : 0 < ρ) (hNA : 0 < NA) (hd : 0 ≤ d) (h : ρ * (NA * V₀) = M)
    (h3 : V₀ = d ^ 3) : V₀ = M / (ρ * NA) ∧ d = k3 V₀ :=
  ⟨by rw [eq_div_iff (by positivity)]; linarith, (rob_kocke (by rw [h3]; positivity) hd).1 h3⟩

example := povzetek_atom (ρ := 1) (M := 16) (NA := 2) (V₀ := 8) (d := 2) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Povzetek: iz pV = 2NW̄/3 in pV = NkT.
trditev: FIZ-SS-2/kineticna-teorija-plinov#povzetek-energija
besedilo: »**Povprečna kinetična energija** molekule: $\overline{W}_k = 3kT/2$, kjer je $k = 1{,}38 \cdot 10^{-23}\,\mathrm{J/K}$, $T$ v kelvinih.« -/
theorem povzetek_energija {p V N W T : ℝ} (hN : 0 < N) (h : p * V = 2 * N * W / 3) (h2 : p * V = N * kB * T) :
    W = 3 * (1.38 * 10 ^ (-23 : ℤ)) * T / 2 := by
  rw [(povprecna_energija hN h kB T).1 h2, kB]; ring

example := povzetek_energija (p := kB * 210) (V := 1) (N := 1) (W := 3 / 2 * kB * 210) (T := 210) (by norm_num) (by ring)
  (by ring)

/-- Povzetek: vsota energij N molekul v obeh zapisih; enaka je natanko pri enaki temperaturi.
trditev: FIZ-SS-2/kineticna-teorija-plinov#povzetek-notranja
besedilo: »**Notranja energija** enoatomnega idealnega plina: $W_n = 3NkT/2$ ali $W_n = 3mRT/(2M)$; odvisna je le od temperature.« -/
theorem povzetek_notranja {N : ℕ} (hN : 0 < N) (W : Fin N → ℝ) {k T n m M NA R : ℝ} (hNA : 0 < NA) (hR : 0 < R)
    (h : (∑ i, W i) / N = 3 / 2 * k * T) (h1 : (N : ℝ) = n * NA) (h2 : k = R / NA) (h3 : n = m / M) :
    ∑ i, W i = 3 * N * k * T / 2 ∧ ∑ i, W i = 3 * m * R * T / (2 * M) ∧
      ∀ T', Wn 3 m M R T = Wn 3 m M R T' ↔ T = T' := by
  have a := notranja_energija hN W k T h
  have b := (notranja_m (T := T) hNA h1 h2 h3).1
  have hn : m / M ≠ 0 := by
    rw [← h3]; rintro rfl
    have : (0 : ℝ) < N := by positivity
    rw [h1, zero_mul] at this; exact lt_irrefl _ this
  refine ⟨by rw [a]; ring, by rw [a, b]; ring, fun T' => ?_⟩
  unfold Wn
  exact mul_right_inj' (mul_ne_zero (mul_ne_zero (by norm_num) hn) hR.ne')

example := povzetek_notranja (N := 2) (by norm_num) (![1, 5]) (k := 1) (T := 2) (n := 1) (m := 4) (M := 4) (NA := 2) (R := 2)
  (by norm_num) (by norm_num) (by norm_num [Fin.sum_univ_two]) (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: izotermna sprememba.
trditev: FIZ-SS-2/kineticna-teorija-plinov#povzetek-izotermna
besedilo: »**Izotermna sprememba:** $\Delta W_n = 0$, zato $Q = -A$.« -/
theorem povzetek_izotermna {f m M R T₁ T₂ A Q : ℝ} (h : Prvi A Q (Wn f m M R T₁) (Wn f m M R T₂)) (hT : T₁ = T₂) :
    Wn f m M R T₂ - Wn f m M R T₁ = 0 ∧ Q = -A := by
  subst hT
  exact ⟨sub_self _, (q_minus_a h).2 (sub_self _)⟩

example := povzetek_izotermna crpalka.prvi rfl

/-- Povzetek: c_v iz Q = ΔW_n pri stalni prostornini, c_p iz stalnega tlaka.
trditev: FIZ-SS-2/kineticna-teorija-plinov#povzetek-toploti
besedilo: »**Specifični toploti:** $c_p - c_v = R/M$; enoatomni plin $c_v = 3R/(2M)$, dvoatomni $5R/(2M)$.« -/
theorem povzetek_toploti {f m M R p V₁ V₂ T₁ T₂ A Q : ℝ} (h : Izobarna f m M R p V₁ V₂ T₁ T₂ A Q) (hm : 0 < m)
    (hT : T₁ ≠ T₂) {c c' : ℝ} (hc : Q = m * c * (T₂ - T₁))
    (hc' : Wn f m M R T₂ - Wn f m M R T₁ = m * c' * (T₂ - T₁)) :
    c - c' = R / M ∧ (f = 3 → c' = 3 * R / (2 * M)) ∧ (f = 5 → c' = 5 * R / (2 * M)) := by
  have hd : m * (T₂ - T₁) ≠ 0 := mul_ne_zero hm.ne' (sub_ne_zero.2 hT.symm)
  have e : c' = cv f M R := mul_left_cancel₀ hd (by linear_combination (vse_tri f m M R T₁ T₂).1 - hc')
  refine ⟨by rw [e]; exact (mayer h hm hT c).1 hc, ?_, ?_⟩ <;> rintro rfl <;> rw [e, cv]

example := (povzetek_toploti (c := 5193.75) (c' := 3116.25) balon (by norm_num) (by norm_num) (by norm_num)
  (by norm_num [Wn])).2.1 rfl

/-- Povzetek: ΔW_n = m·c_v·ΔT, kjer je c_v toplota na maso in kelvin pri stalni prostornini iste količine plina.
trditev: FIZ-SS-2/kineticna-teorija-plinov#povzetek-dw
besedilo: »Pri vsaki spremembi: $\Delta W_n = m c_v \Delta T$.« -/
theorem povzetek_dw {f m M R V p₁ p₂ T₁ T₂ A Q c : ℝ} (h : Izohorna f m M R V p₁ p₂ T₁ T₂ A Q) (hm : 0 < m) (hT : T₁ ≠ T₂)
    (hc : Q = m * c * (T₂ - T₁)) (T T' : ℝ) : Wn f m M R T' - Wn f m M R T = m * c * (T' - T) := by
  have hd : m * (T₂ - T₁) ≠ 0 := mul_ne_zero hm.ne' (sub_ne_zero.2 hT.symm)
  have e : c = cv f M R := mul_left_cancel₀ hd (by linear_combination (tabela_v h).2 - hc)
  rw [e]; exact (vse_tri f m M R T T').1

example := povzetek_dw (c := 3116.25) jeklenka (by norm_num) (by norm_num) (by norm_num) 100 300

/-! ## Drugače -/

/-- Drugače, na sliki: dvakratna hitrost ↔ štirikratna energija ↔ štirikratna temperatura, notranja energija štirikratna.
trditev: FIZ-SS-2/kineticna-teorija-plinov#puscice
besedilo: »Ko so puščice dvakrat daljše, je kinetična energija ($\propto v^2$) štirikrat večja, zato je tudi absolutna temperatura štirikrat višja. Notranja energija, vsota energij vseh molekul, je v desni posodi štirikrat večja.« -/
theorem puscice {m k v v' T T' : ℝ} (hk : 0 < k) (hv : v' = 2 * v) (h : Wk m v = 3 / 2 * k * T)
    (h' : Wk m v' = 3 / 2 * k * T') : Wk m v' = 4 * Wk m v ∧ T' = 4 * T ∧ ∀ f μ M R, Wn f μ M R T' = 4 * Wn f μ M R T := by
  have a : Wk m v' = 4 * Wk m v := by rw [hv, Wk, Wk]; ring
  have b : T' = 4 * T := by
    rw [h, h'] at a
    exact mul_left_cancel₀ (by positivity : 3 / 2 * k ≠ 0) (by linear_combination a)
  exact ⟨a, b, fun f μ M R => by rw [b, Wn, Wn]; ring⟩

example := puscice (m := 6) (k := 2) (v := 1) (v' := 2) (T := 1) (T' := 4) (by norm_num) (by norm_num)
  (by norm_num [Wk]) (by norm_num [Wk])

/-- Drugače, na sliki: pri segretju in razširitvi pri stalnem tlaku plin odda delo (A < 0), zato je c_p > c_v.
trditev: FIZ-SS-2/kineticna-teorija-plinov#cp-vecji
besedilo: »Če se posoda pri stalnem tlaku razširi, molekule potiskajo steno in del energije oddajo kot delo. Zato je $c_p > c_v$.« -/
theorem cp_vecji {f m M R p V₁ V₂ T₁ T₂ A Q : ℝ} (h : Izobarna f m M R p V₁ V₂ T₁ T₂ A Q) (hm : 0 < m) (hT : T₁ < T₂)
    (hp : 0 < p) (hV : V₁ < V₂) {c c' : ℝ} (hc : Q = m * c * (T₂ - T₁))
    (hc' : Wn f m M R T₂ - Wn f m M R T₁ = m * c' * (T₂ - T₁)) : A < 0 ∧ c' < c := by
  have a : A < 0 := by rw [h.delo]; nlinarith [mul_pos hp (sub_pos.2 hV)]
  refine ⟨a, ?_⟩
  have b := (stalni_tlak h).2.2.2
  rw [hc, hc'] at b
  have hd : 0 < m * (T₂ - T₁) := mul_pos hm (sub_pos.2 hT)
  exact lt_of_mul_lt_mul_left (by linarith : m * (T₂ - T₁) * c' < m * (T₂ - T₁) * c) hd.le

example := cp_vecji (c := 5193.75) (c' := 3116.25) balon (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num [Wn])

/-- Drugače, natančno: kocka z robom L, N molekul z maso m₀. Molekula v smeri i ob vsakem trku s steno prenese sunek 2m₀|vᵢ|
na čas 2L/|vᵢ|, torej povprečno silo m₀vᵢ²/L; tlak je sila na L², smeri so enakovredne (enake vsote kvadratov). Od tod
pV = 2NW̄/3 in s pV = NkT še W̄ = 3kT/2.
trditev: FIZ-SS-2/kineticna-teorija-plinov#od-kod
besedilo: »Ko seštejemo sunke molekul, ki se odbijajo od sten posode, dobimo $pV = 2N\overline{W}_k/3$. Plinska enačba v obliki $pV = NkT$ pove isto stvar z merljivo temperaturo. Primerjava obeh zapisov da $\overline{W}_k = 3kT/2$.« -/
theorem od_kod {N : ℕ} (hN : 0 < N) {L m₀ p k T W F : ℝ} (hL : 0 < L) (vx vy vz : Fin N → ℝ) (h0 : ∀ i, vx i ≠ 0)
    (hF : F = ∑ i, 2 * m₀ * |vx i| / (2 * L / |vx i|)) (hp : p = F / L ^ 2)
    (hy : ∑ i, vy i ^ 2 = ∑ i, vx i ^ 2) (hz : ∑ i, vz i ^ 2 = ∑ i, vx i ^ 2)
    (hW : W = (∑ i, m₀ * (vx i ^ 2 + vy i ^ 2 + vz i ^ 2) / 2) / N) (hG : p * L ^ 3 = N * k * T) :
    p * L ^ 3 = 2 * N * W / 3 ∧ W = 3 * k * T / 2 := by
  have hN' : (0 : ℝ) < N := by positivity
  have e1 : F = m₀ / L * ∑ i, vx i ^ 2 := by
    rw [hF, Finset.mul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    have := abs_pos.2 (h0 i)
    rw [← sq_abs (vx i)]; field_simp
  have e2 : N * W = 3 * m₀ / 2 * ∑ i, vx i ^ 2 := by
    rw [hW, mul_div_cancel₀ _ hN'.ne', ← Finset.sum_div, ← Finset.mul_sum, Finset.sum_add_distrib, Finset.sum_add_distrib,
      hy, hz]
    ring
  have a : p * L ^ 3 = 2 * N * W / 3 := by
    rw [mul_assoc 2, e2, hp, e1]; field_simp
  refine ⟨a, ?_⟩
  rw [(povprecna_energija hN' a k T).1 hG]; ring

example := od_kod (N := 1) (by norm_num) (L := 1) (m₀ := 2) (p := 2) (k := 1) (T := 2) (W := 3) (F := 2) (by norm_num)
  (fun _ => 1) (fun _ => 1) (fun _ => 1) (fun _ => one_ne_zero) (by norm_num) (by norm_num) rfl rfl (by norm_num) (by norm_num)

/-- Drugače, natančno: vsaka od f prostostnih stopenj ima kT/2; 3 smeri, z dvema osema vrtenja 5.
trditev: FIZ-SS-2/kineticna-teorija-plinov#smeri
besedilo: »Premo gibanje v treh smereh da $3kT/2$. Dvoatomna molekula se lahko vrti še okoli dveh osi, zato ima $5kT/2$« -/
theorem smeri (k T : ℝ) (W : Fin 3 ⊕ Fin 2 → ℝ) (h : ∀ i, W i = k * T / 2) :
    ∑ i : Fin 3, W (Sum.inl i) = 3 * k * T / 2 ∧ ∑ i, W i = 5 * k * T / 2 := by
  constructor <;> simp only [h, Finset.sum_const, Finset.card_univ, Fintype.card_sum, Fintype.card_fin, nsmul_eq_mul] <;>
    push_cast <;> ring

example := smeri 1 2 (fun _ => 1) (fun _ => by norm_num)

/-- Drugače, natančno: 3 smeri in 2 osi po kT/2; razmerje c_p/c_v = (f+2)/f (R, M > 0).
trditev: FIZ-SS-2/kineticna-teorija-plinov#prostostne
besedilo: »Razmerje $\kappa = c_p/c_v$ je za enoatomni plin $5/3$, za dvoatomni $7/5$.« -/
theorem prostostne {M R : ℝ} (hM : 0 < M) (hR : 0 < R) (k T : ℝ) : 3 * (k * T / 2) = 3 * k * T / 2 ∧
    (3 + 2) * (k * T / 2) = 5 * k * T / 2 ∧ cp 3 M R / cv 3 M R = 5 / 3 ∧ cp 5 M R / cv 5 M R = 7 / 5 := by
  refine ⟨by ring, by ring, ?_, ?_⟩ <;> unfold cp cv <;> field_simp <;> norm_num

example := prostostne (M := 4) (R := 8310) (by norm_num) (by norm_num) 1 1

/-- Drugače, natančno: delo −∫p dV po izotermi pV = p₁V₁; Primer 4 da 200·ln 2 ≈ 139 J.
trditev: FIZ-SS-2/kineticna-teorija-plinov#delo-izoterma
besedilo: »Z višjo matematiko dobimo $A = p_1 V_1 \ln(V_1/V_2)$: pri stiskanju ($V_2 < V_1$) je $A > 0$, pri razširitvi $A < 0$. V Primeru 4 je $A = 200\,\mathrm{J} \cdot \ln 2 \approx 139\,\mathrm{J}$« -/
theorem delo_izoterma {p₁ V₁ V₂ : ℝ} (hp : 0 < p₁) (h1 : 0 < V₁) (h2 : 0 < V₂) :
    Aiz (p₁ * V₁) V₁ V₂ = p₁ * V₁ * Real.log (V₁ / V₂) ∧ (V₂ < V₁ → 0 < Aiz (p₁ * V₁) V₁ V₂) ∧
      (V₁ < V₂ → Aiz (p₁ * V₁) V₁ V₂ < 0) ∧ Aiz (10 ^ 5 * 0.002) 0.002 0.001 = 200 * Real.log 2 ∧
      |200 * Real.log 2 - 139| < 0.5 := by
  have := predznaki (c := p₁ * V₁) (Q := -Aiz (p₁ * V₁) V₁ V₂) (by positivity) h1 h2 (by ring)
  refine ⟨Aiz_ln h1 h2, this.2.2.1.1, this.1.1, ?_, ?_⟩
  · rw [Aiz_ln (by norm_num) (by norm_num)]; norm_num
  · rw [abs_lt]; constructor <;> linarith [Real.log_two_gt_d9, Real.log_two_lt_d9]

example := (delo_izoterma (p₁ := 10 ^ 5) (V₁ := 0.002) (V₂ := 0.001) (by norm_num) (by norm_num) (by norm_num)).2.1 (by norm_num)
example := (delo_izoterma (p₁ := 10 ^ 5) (V₁ := 0.001) (V₂ := 0.002) (by norm_num) (by norm_num) (by norm_num)).2.2.1
  (by norm_num)

/-! ## Preveri se -/

/-- Preveri se 1, napačen račun: z N_A za mol dobiš 2000, kar ni 2.
trditev: FIZ-SS-2/kineticna-teorija-plinov#kviz1-mol
besedilo: »Delil si z $N_A$ za mol ($6{,}02 \cdot 10^{23}$), $M$ pa vzel v $\mathrm{kg/kmol}$. S kilomoli: $N_A = 6{,}02 \cdot 10^{26}\,\mathrm{kmol^{-1}}$.« -/
theorem kviz1_mol : (3.01 * 10 ^ 26 / (6.02 * 10 ^ 23) * 4 : ℝ) = 2000 ∧ 3.01 * 10 ^ 26 / NAv * 4 = 2 := by
  norm_num [NAv]

/-- Preveri se 1, napačen račun n/M = 0,125.
trditev: FIZ-SS-2/kineticna-teorija-plinov#kviz1-deli
besedilo: »Količino $n = 0{,}5\,\mathrm{kmol}$ si delil z $M$. Masa je $m = nM$.« -/
theorem kviz1_deli (m : ℝ) : 3.01 * 10 ^ 26 / NAv = 0.5 ∧ (0.5 / 4 : ℝ) = 0.125 ∧ (0.5 = m / 4 ↔ m = 0.5 * 4) ∧
    (0.5 * 4 : ℝ) ≠ 0.125 := by
  refine ⟨by norm_num [NAv], by norm_num, by constructor <;> intro h <;> linarith, by norm_num⟩

/-- Preveri se 1: iz N = nN_A in m = nM.
trditev: FIZ-SS-2/kineticna-teorija-plinov#kviz1
besedilo: »$n = N/N_A = 0{,}5\,\mathrm{kmol}$, $m = nM = 0{,}5 \cdot 4\,\mathrm{kg} = 2\,\mathrm{kg}$.« -/
theorem kviz1 (n m : ℝ) (h : 3.01 * 10 ^ 26 = n * NAv) (hm : m = n * 4) : n = 0.5 ∧ m = 2 := by
  have e : n = 0.5 := by unfold NAv at h; linarith
  exact ⟨e, by rw [hm, e]; norm_num⟩

example := kviz1 0.5 2 (by norm_num [NAv]) (by norm_num)

/-- Preveri se 2, napačen račun z M = 0,027: prostornina tisočkrat manjša, premer 0,026 nm.
trditev: FIZ-SS-2/kineticna-teorija-plinov#kviz2-mol
besedilo: »$M$ si vzel v $\mathrm{kg/mol}$ ($0{,}027$), $N_A$ pa na kilomol. Prostornina je zato tisočkrat premajhna.« -/
theorem kviz2_mol : (27 / 1000 : ℝ) = 0.027 ∧ 0.027 / (2700 * NAv) = 27 / (2700 * NAv) / 1000 ∧
    |k3 (0.027 / (2700 * NAv)) - 0.026 * 10 ^ (-9 : ℤ)| < 0.0005 * 10 ^ (-9 : ℤ) := by
  refine ⟨by norm_num, by norm_num [NAv], k3_meja _ _ ?_ ?_ ?_ ?_⟩ <;> norm_num [NAv]

/-- Preveri se 2, napačen odgovor 0,017 je prostornina v nm³ (1 nm³ = (10⁻⁹)³ m³).
trditev: FIZ-SS-2/kineticna-teorija-plinov#kviz2-prostornina
besedilo: »To je prostornina na atom v $\mathrm{nm^3}$. Premer je tretji koren te prostornine.« -/
theorem kviz2_prostornina : |27 / (2700 * NAv) / (10 ^ (-9 : ℤ)) ^ 3 - 0.017| < 0.0005 ∧
    k3 (27 / (2700 * NAv)) ^ 3 = 27 / (2700 * NAv) := by
  refine ⟨by rw [abs_lt]; norm_num [NAv], k3_kub (by norm_num [NAv])⟩

/-- Preveri se 2: aluminij.
trditev: FIZ-SS-2/kineticna-teorija-plinov#kviz2
besedilo: »$V_0 = M/(\rho N_A) = 27/(2700 \cdot 6{,}02 \cdot 10^{26})\,\mathrm{m^3} \approx 1{,}66 \cdot 10^{-29}\,\mathrm{m^3}$, $d \approx \sqrt[3]{V_0} \approx 2{,}6 \cdot 10^{-10}\,\mathrm{m} = 0{,}26\,\mathrm{nm}$.« -/
theorem kviz2 : 27 / (2700 * NAv) = 27 / (2700 * (6.02 * 10 ^ 26)) ∧
    |27 / (2700 * NAv) - 1.66 * 10 ^ (-29 : ℤ)| < 0.005 * 10 ^ (-29 : ℤ) ∧
    |k3 (27 / (2700 * NAv)) - 2.6 * 10 ^ (-10 : ℤ)| < 0.05 * 10 ^ (-10 : ℤ) ∧
    (2.6 * 10 ^ (-10 : ℤ) : ℝ) = 0.26 * 10 ^ (-9 : ℤ) := by
  refine ⟨rfl, by rw [abs_lt]; norm_num [NAv], k3_meja _ _ ?_ ?_ ?_ ?_, by norm_num⟩ <;> norm_num [NAv]

/-- Preveri se 3: pri isti energiji W > 0 ima večja masa manjšo hitrost.
trditev: FIZ-SS-2/kineticna-teorija-plinov#kviz3-masa
besedilo: »Večja masa pri isti energiji pomeni manjšo hitrost.« -/
theorem kviz3_masa {m₁ m₂ v₁ v₂ : ℝ} (h1 : 0 < m₁) (h2 : m₁ < m₂) (h3 : 0 < v₂) (h4 : 0 ≤ v₁) (h : Wk m₁ v₁ = Wk m₂ v₂) :
    v₂ < v₁ := dusik.1 m₁ m₂ v₁ v₂ h1 h2 h3 h4 h

example := kviz3_masa (m₁ := 1) (m₂ := 4) (v₁ := 2) (v₂ := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num [Wk])

/-- Preveri se 3: helij (M = 4) in dušik (M = 28) pri isti temperaturi T > 0.
trditev: FIZ-SS-2/kineticna-teorija-plinov#kviz3-helij
besedilo: »Helij je res hitrejši, a njegove molekule so lažje. Pri isti temperaturi je $m_0 v^2/2$ enak.« -/
theorem kviz3_helij {T v₁ v₂ : ℝ} (hT : 0 < T) (h1 : 0 ≤ v₁) (h2 : 0 ≤ v₂) (e1 : Wk (4 / NAv) v₁ = 3 * kB * T / 2)
    (e2 : Wk (28 / NAv) v₂ = 3 * kB * T / 2) : v₂ < v₁ ∧ 4 / NAv < 28 / NAv ∧ Wk (4 / NAv) v₁ = Wk (28 / NAv) v₂ := by
  have := tezje (by norm_num [kB]) hT (by norm_num [NAv]) (by norm_num [NAv]) h1 h2 e1 e2
  exact ⟨this.2, by norm_num [NAv], this.1⟩

example := kviz3_helij (T := 300) (v₁ := √(2 * (3 * kB * 300 / 2) / (4 / NAv))) (v₂ := √(2 * (3 * kB * 300 / 2) / (28 / NAv)))
  (by norm_num) (by positivity) (by positivity) (((hitrost_iff (by norm_num [NAv]) (by positivity) (by norm_num [kB])).2 rfl).symm)
  (((hitrost_iff (by norm_num [NAv]) (by positivity) (by norm_num [kB])).2 rfl).symm)

/-- Preveri se 3: hitrost v = √(3kT/m₀) pada z maso, energija je enaka.
trditev: FIZ-SS-2/kineticna-teorija-plinov#kviz3
besedilo: »$\overline{W}_k = 3kT/2$ je odvisna le od temperature. Lažja molekula ima pri enaki energiji večjo hitrost.« -/
theorem kviz3 {k T : ℝ} (hk : 0 < k) (hT : 0 < T) : (∀ m v : ℝ, 0 < m → 0 ≤ v → (Wk m v = 3 * k * T / 2 ↔ v = √(3 * k * T / m))) ∧
    ∀ m₁ m₂ : ℝ, 0 < m₁ → m₁ < m₂ → √(3 * k * T / m₂) < √(3 * k * T / m₁) := by
  refine ⟨fun m v hm hv => ?_, fun m₁ m₂ h1 h2 => ?_⟩
  · rw [show 3 * k * T / m = 2 * (3 * k * T / 2) / m by ring, ← hitrost_iff hm hv (by positivity)]; exact eq_comm
  · have h3 := h1.trans h2
    exact Real.sqrt_lt_sqrt (by positivity) (div_lt_div_of_pos_left (by positivity) h1 h2)

example := (kviz3 (k := 1) (T := 1) (by norm_num) (by norm_num)).1 3 1 (by norm_num) (by norm_num)
example := (kviz3 (k := 1) (T := 1) (by norm_num) (by norm_num)).2 3 4 (by norm_num) (by norm_num)

/-- Preveri se 4, napačen račun nRT = 623 kJ.
trditev: FIZ-SS-2/kineticna-teorija-plinov#kviz4-nrt
besedilo: »To je $nRT$. Kinetična energija enoatomnega plina je $3nRT/2$.« -/
theorem kviz4_nrt (n R T : ℝ) : |1 / 4 * Ro * 300 / 1000 - 623| < 0.5 ∧ Wn 3 1 4 Ro 300 = 3 / 2 * (1 / 4 * Ro * 300) ∧
    3 / 2 * (n * R * T) = 3 * n * R * T / 2 ∧ ¬ |1 / 4 * Ro * 300 / 1000 - 935| < 5 := by
  refine ⟨by rw [abs_lt]; norm_num [Ro], by unfold Wn; ring, by ring, by rw [abs_lt]; norm_num [Ro]⟩

/-- Preveri se 4, napačen račun s 5/2.
trditev: FIZ-SS-2/kineticna-teorija-plinov#kviz4-dvoatomni
besedilo: »Uporabil si $5/2$, ki velja za dvoatomne molekule. Helij je enoatomen.« -/
theorem kviz4_dvoatomni : |Wn 5 1 4 Ro 300 / 1000 - 1558| < 0.5 ∧ Wn 5 1 4 Ro 300 = 5 / 2 * (1 / 4) * Ro * 300 ∧
    Wn 5 1 4 Ro 300 ≠ Wn 3 1 4 Ro 300 := by
  refine ⟨by rw [abs_lt]; norm_num [Wn, Ro], rfl, by norm_num [Wn, Ro]⟩

/-- Preveri se 4, napačen račun z R = 8,31.
trditev: FIZ-SS-2/kineticna-teorija-plinov#kviz4-mol
besedilo: »$R$ si vzel za mol, $M$ pa v $\mathrm{kg/kmol}$. Vzemi $R = 8{,}31 \cdot 10^3\,\mathrm{J/(kmol\,K)}$.« -/
theorem kviz4_mol : |Wn 3 1 4 8.31 300 / 1000 - 0.935| < 0.0005 ∧ Wn 3 1 4 (8.31 * 10 ^ 3) 300 = 1000 * Wn 3 1 4 8.31 300 := by
  refine ⟨by rw [abs_lt]; norm_num [Wn], by norm_num [Wn]⟩

/-- Preveri se 4: notranja energija 1 kg helija pri 300 K.
trditev: FIZ-SS-2/kineticna-teorija-plinov#kviz4
besedilo: »$W_n = 1{,}5\,(m/M)\,RT = 1{,}5 \cdot 0{,}25 \cdot 8{,}31 \cdot 10^3 \cdot 300\,\mathrm{J} \approx 935\,\mathrm{kJ}$.« -/
theorem kviz4 : Wn 3 1.0 4 Ro 300 = 1.5 * 0.25 * (8.31 * 10 ^ 3) * 300 ∧ |Wn 3 1.0 4 Ro 300 / 1000 - 935| < 0.5 := by
  refine ⟨by norm_num [Wn, Ro], by rw [abs_lt]; norm_num [Wn, Ro]⟩

/-- Preveri se 5, črta 1: stalni tlak, V z 1 L na 3 L (vsaka razširitev).
trditev: FIZ-SS-2/kineticna-teorija-plinov#kviz5-izobara
besedilo: »Pri stalnem tlaku se prostornina poveča, zato se plin segreje: $\Delta W_n > 0$.« -/
theorem kviz5_izobara {f m M R p V₁ V₂ T₁ T₂ : ℝ} (hf : 0 < f) (hm : 0 < m) (hM : 0 < M) (hR : 0 < R) (hp : 0 < p)
    (h1 : Plin p V₁ m M R T₁) (h2 : Plin p V₂ m M R T₂) (hV : V₁ < V₂) : T₁ < T₂ ∧ 0 < Wn f m M R T₂ - Wn f m M R T₁ := by
  unfold Plin at h1 h2
  have hc : 0 < m / M * R := by positivity
  have hT : T₁ < T₂ := lt_of_mul_lt_mul_left (by rw [← h1, ← h2]; exact mul_lt_mul_of_pos_left hV hp) hc.le
  refine ⟨hT, ?_⟩
  rw [(vse_tri f m M R T₁ T₂).1, cv]
  have := sub_pos.2 hT
  positivity

example := kviz5_izobara (f := 3) (m := 4) (M := 4) (R := 1) (p := 3) (V₁ := 1) (V₂ := 3) (T₁ := 3) (T₂ := 9) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num [Plin]) (by norm_num [Plin]) (by norm_num)

/-- Preveri se 5, črta 2: stalna prostornina, tlak pade.
trditev: FIZ-SS-2/kineticna-teorija-plinov#kviz5-izohora
besedilo: »Pri stalni prostornini tlak pade, ker se plin ohladi: $\Delta W_n < 0$ in $A = 0$.« -/
theorem kviz5_izohora {f m M R V p₁ p₂ T₁ T₂ A Q : ℝ} (hf : 0 < f) (hm : 0 < m) (hM : 0 < M) (hR : 0 < R) (hV : 0 < V)
    (h : Izohorna f m M R V p₁ p₂ T₁ T₂ A Q) (hp : p₂ < p₁) :
    T₂ < T₁ ∧ Wn f m M R T₂ - Wn f m M R T₁ < 0 ∧ A = 0 := by
  have h1 := h.z
  have h2 := h.k
  unfold Plin at h1 h2
  have hc : 0 < m / M * R := by positivity
  have hT : T₂ < T₁ := lt_of_mul_lt_mul_left (by rw [← h1, ← h2]; exact mul_lt_mul_of_pos_right hp hV) hc.le
  refine ⟨hT, ?_, h.delo⟩
  have hd := sub_pos.2 hT
  have : 0 < f / 2 * (m / M) * R * (T₁ - T₂) := by positivity
  unfold Wn; linarith

example := kviz5_izohora (f := 3) (m := 4) (M := 4) (R := 1) (V := 1) (p₁ := 3) (p₂ := 1) (T₁ := 3) (T₂ := 1) (A := 0) (Q := -3)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by constructor <;> norm_num [Plin, Prvi, Wn]) (by norm_num)

/-- Preveri se 5, krivulja 3: od (1; 3) do (3; 1); enak pV pomeni enako temperaturo, zato Q = −A.
trditev: FIZ-SS-2/kineticna-teorija-plinov#kviz5
besedilo: »Na krivulji 3 je $pV$ stalen ($3 \cdot 1 = 1 \cdot 3$), torej tudi temperatura. Notranja energija se ne spremeni, zato $Q = -A$: plin prejme toliko toplote, kolikor dela odda.« -/
theorem kviz5 {f m M R T₁ T₂ A Q : ℝ} (hm : 0 < m) (hM : 0 < M) (hR : 0 < R) (h1 : Plin 3 1 m M R T₁) (h2 : Plin 1 3 m M R T₂)
    (h : Prvi A Q (Wn f m M R T₁) (Wn f m M R T₂)) :
    (3 * 1 : ℝ) = 1 * 3 ∧ T₁ = T₂ ∧ Wn f m M R T₂ - Wn f m M R T₁ = 0 ∧ Q = -A := by
  unfold Plin at h1 h2
  have hT : T₁ = T₂ := mul_left_cancel₀ (by positivity : m / M * R ≠ 0) (by rw [← h1, ← h2]; norm_num)
  exact ⟨by norm_num, hT, povzetek_izotermna h hT⟩

example := kviz5 (f := 3) (m := 4) (M := 4) (R := 1) (T₁ := 3) (T₂ := 3) (A := -2) (Q := 2) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num [Plin]) (by norm_num [Plin]) (by norm_num [Prvi, Wn])

/-- Preveri se 6, napačen račun R/c_p; pravi obrazec sledi iz c_p − c_v = R/M.
trditev: FIZ-SS-2/kineticna-teorija-plinov#kviz6-cp
besedilo: »Delil si $R$ s $c_p$. Molsko maso da razlika: $M = R/(c_p - c_v)$.« -/
theorem kviz6_cp : |Ro / 5190 - 1.6| < 0.05 ∧ (∀ R M c c' : ℝ, 0 < M → c' < c → (c - c' = R / M ↔ M = R / (c - c'))) ∧
    ¬ |Ro / 5190 - 4.0| < 0.1 := by
  refine ⟨by rw [abs_lt]; norm_num [Ro], fun R M c c' hM hc => ?_, by rw [abs_lt]; norm_num [Ro]⟩
  rw [eq_div_iff hM.ne', eq_div_iff (sub_pos.2 hc).ne', mul_comm]

example := kviz6_cp.2.1 2 1 5 3 (by norm_num) (by norm_num)

/-- Preveri se 6, napačen račun R/c_v.
trditev: FIZ-SS-2/kineticna-teorija-plinov#kviz6-cv
besedilo: »Delil si $R$ s $c_v$. Uporabi razliko obeh specifičnih toplot.« -/
theorem kviz6_cv : |Ro / 3120 - 2.7| < 0.05 ∧ ¬ |Ro / 3120 - 4.0| < 0.1 := by
  refine ⟨by rw [abs_lt]; norm_num [Ro], by rw [abs_lt]; norm_num [Ro]⟩

/-- Preveri se 6, napačen račun z R = 8,31.
trditev: FIZ-SS-2/kineticna-teorija-plinov#kviz6-mol
besedilo: »Vzel si $R$ za mol. Z $R = 8{,}31 \cdot 10^3\,\mathrm{J/(kmol\,K)}$ dobiš $M$ v $\mathrm{kg/kmol}$.« -/
theorem kviz6_mol : |(8.31 / (5190 - 3120) : ℝ) - 0.004| < 0.0005 ∧ |8.31 * 10 ^ 3 / (5190 - 3120 : ℝ) - 4.0| < 0.05 := by
  constructor <;> rw [abs_lt] <;> norm_num

/-- Preveri se 6: molska masa, ujema se s helijem (M = 4).
trditev: FIZ-SS-2/kineticna-teorija-plinov#kviz6
besedilo: »$M = R/(c_p - c_v) = (8{,}31 \cdot 10^3 / 2070)\,\mathrm{kg/kmol} \approx 4{,}0\,\mathrm{kg/kmol}$. To je helij.« -/
theorem kviz6 (M : ℝ) (hM : 0 < M) (h : 5190 - 3120 = Ro / M) : M = 8.31 * 10 ^ 3 / 2070 ∧ |M - 4.0| < 0.05 := by
  have e : M = 8.31 * 10 ^ 3 / 2070 := by
    rw [eq_div_iff hM.ne'] at h
    rw [eq_div_iff (by norm_num)]; unfold Ro at h; linarith
  exact ⟨e, by rw [e, abs_lt]; norm_num⟩

example := kviz6 (8310 / 2070) (by norm_num) (by norm_num [Ro])

/-- Preveri se 7: pri stalnem tlaku (sprememba tlaka je 0) je delo −pΔV, različno od 0, ko se prostornina spremeni.
trditev: FIZ-SS-2/kineticna-teorija-plinov#kviz7-delo
besedilo: »Delo ni odvisno od spremembe tlaka, ampak od spremembe prostornine: $A = -p\,\Delta V$.« -/
theorem kviz7_delo {f m M R p V₁ V₂ T₁ T₂ A Q : ℝ} (h : Izobarna f m M R p V₁ V₂ T₁ T₂ A Q) (hp : 0 < p) :
    A = -p * (V₂ - V₁) ∧ (A = 0 ↔ V₁ = V₂) := by
  have e := (tabela_p h).1
  refine ⟨e, ?_⟩
  rw [e, mul_eq_zero, neg_eq_zero, sub_eq_zero]
  exact ⟨fun h => (h.resolve_left hp.ne').symm, fun h => Or.inr h.symm⟩

example := kviz7_delo balon (by norm_num)

/-- Preveri se 7: delež ΔW_n/Q pri stalnem tlaku za enoatomni plin.
trditev: FIZ-SS-2/kineticna-teorija-plinov#kviz7-delez
besedilo: »To je delež, ki ostane v notranji energiji: $c_v/c_p = 3/5$.« -/
theorem kviz7_delez {m M R p V₁ V₂ T₁ T₂ A Q : ℝ} (hM : 0 < M) (hR : 0 < R) (h : Izobarna 3 m M R p V₁ V₂ T₁ T₂ A Q) :
    cv 3 M R / cp 3 M R = 3 / 5 ∧ Wn 3 m M R T₂ - Wn 3 m M R T₁ = 3 / 5 * Q := by
  refine ⟨by unfold cv cp; field_simp; norm_num, ?_⟩
  rw [(izobarna_delo h).2, Wn, Wn]; ring

example := kviz7_delez (by norm_num) (by norm_num) balon

/-- Preveri se 7: vsa toplota gre v delo (Q = −A) natanko, ko se temperatura ne spremeni; pri segrevanju ΔW_n > 0.
trditev: FIZ-SS-2/kineticna-teorija-plinov#kviz7-izotermna
besedilo: »Vsa toplota gre v delo le pri izotermni spremembi. Tu se helij segreva, zato mu notranja energija naraste.« -/
theorem kviz7_izotermna {f m M R T₁ T₂ A Q : ℝ} (hf : 0 < f) (hm : 0 < m) (hM : 0 < M) (hR : 0 < R)
    (h : Prvi A Q (Wn f m M R T₁) (Wn f m M R T₂)) :
    (Q = -A ↔ T₁ = T₂) ∧ (T₁ < T₂ → 0 < Wn f m M R T₂ - Wn f m M R T₁) := by
  have hc : 0 < m * cv f M R := by unfold cv; positivity
  rw [q_minus_a h, (vse_tri f m M R T₁ T₂).1]
  refine ⟨?_, fun hT => mul_pos hc (sub_pos.2 hT)⟩
  rw [mul_eq_zero, sub_eq_zero]
  exact ⟨fun h => (h.resolve_left hc.ne').symm, fun h => Or.inr h.symm⟩

example := (kviz7_izotermna (by norm_num) (by norm_num) (by norm_num) (by norm_num) balon.prvi).2 (by norm_num)

/-- Preveri se 7: oddano delo −A je 2/5 dovedene toplote.
trditev: FIZ-SS-2/kineticna-teorija-plinov#kviz7
besedilo: »$Q = 5nR\,\Delta T/2$, delo, ki ga plin odda, je $nR\,\Delta T$, torej $2/5 = 40\,\%$ toplote. Ostalih $60\,\%$ poveča notranjo energijo (Primer 3: $16{,}6$ od $41{,}6\,\mathrm{kJ}$).« -/
theorem kviz7 {m M R p V₁ V₂ T₁ T₂ A Q : ℝ} (h : Izobarna 3 m M R p V₁ V₂ T₁ T₂ A Q) :
    Q = 5 * (m / M) * R * (T₂ - T₁) / 2 ∧ -A = m / M * R * (T₂ - T₁) ∧ -A = 2 / 5 * Q ∧ (2 / 5 : ℝ) = 40 / 100 ∧
      Wn 3 m M R T₂ - Wn 3 m M R T₁ = 60 / 100 * Q ∧ |(16620 / 1000 : ℝ) - 16.6| < 0.05 ∧ |(41550 / 1000 : ℝ) - 41.6| ≤ 0.05 := by
  have a := izobarna_delo h
  refine ⟨by rw [a.2]; ring, by rw [a.1]; ring, by rw [a.1, a.2]; ring, by norm_num, by rw [a.2, Wn, Wn]; ring,
    by rw [abs_lt]; norm_num, by rw [abs_le]; norm_num⟩

example := kviz7 balon

end Evklid.Lekcije.FIZ_SS_2.KineticnaTeorijaPlinov
