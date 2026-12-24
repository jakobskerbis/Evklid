/-
vir: content/lessons/KEM-SS-1/plini.md
sha256: 53303dba3f49a1a0c3a65aacc2123ad66c58b9977acff45dbe89f5de3b59431d
Model: količine so realna števila v enotah lekcije (p v kPa, V v L, n v mol, T v K, m v g, M v g/mol); enote so izpuščene. Naravni
zakon v predpostavkah je splošna plinska enačba, `Plin p V n T` pomeni pV = nRT z R = 8,314 kPa·L/(mol·K). `kelvin t` = t + 273 (dogovor
lekcije). Reakcija butana: množine porabljenih in nastalih snovi zadoščajo ohranitvi atomov C, H in O.
Približki »≈« so dokazani z mejami, ki ustrezajo zapisanim mestom.
Ni v Leanu: da plini res sledijo plinski enačbi, meritve molskih prostornin, delčna slika (stisljivost, difuzija, trki), odstopanja
pravih plinov, vrednost R in pretvorba T = t + 273 kot dogovor (izkustvena dejstva in definicije); zato nista citirani sami vrstici
pV = nRT in T = t + 273; tekočine (18 mL na mol vode); analogija s telovadnico, risba brizge in simulacija; primerjave »skoraj deset veder«;
besedila nalog in kviz o risbi.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.KEM_SS_1.Plini

/-- Splošna plinska konstanta v kPa·L/(mol·K). -/
noncomputable def R : ℝ := 8.314

/-- Splošna plinska enačba pV = nRT. -/
def Plin (p V n T : ℝ) : Prop := p * V = n * R * T

/-- Temperatura v kelvinih iz stopinj Celzija. -/
noncomputable def kelvin (t : ℝ) : ℝ := t + 273

/-- Plinska konstanta je pozitivna.
pomozno -/
theorem R_poz : 0 < R := by norm_num [R]

/-- Prostornina iz plinske enačbe.
pomozno -/
theorem V_iz {p V n T : ℝ} (hp : p ≠ 0) (h : Plin p V n T) : V = n * R * T / p := by
  rw [Plin] at h
  rw [eq_div_iff hp, ← h, mul_comm]

/-- Množina iz plinske enačbe.
pomozno -/
theorem n_iz {p V n T : ℝ} (hT : T ≠ 0) (h : Plin p V n T) : n = p * V / (R * T) := by
  rw [Plin] at h
  rw [eq_div_iff (mul_ne_zero R_poz.ne' hT), h, mul_assoc]

/-- Tlak iz plinske enačbe.
pomozno -/
theorem p_iz {p V n T : ℝ} (hV : V ≠ 0) (h : Plin p V n T) : p = n * R * T / V := by
  rw [Plin] at h
  rw [eq_div_iff hV, h]

/-! ## Razlaga -/

/-- Uvodna tabela: mol CO₂ (44,0 g) je 22-krat težji od mola H₂ (2,0 g), prostornini 1 mol plina pa sta pri istih p in T enaki.
trditev: KEM-SS-1/plini#mase-prostornine
besedilo: »mol ogljikovega dioksida je $22$-krat težji od mola vodika. Prostornina pa je pri vseh enaka.« -/
theorem mase_prostornine (p T V₁ V₂ : ℝ) (hp : 0 < p) (h₁ : Plin p V₁ 1 T) (h₂ : Plin p V₂ 1 T) :
    (44.0 : ℝ) = 22 * 2.0 ∧ V₁ = V₂ :=
  ⟨by norm_num, by rw [V_iz hp.ne' h₁, V_iz hp.ne' h₂]⟩

example := mase_prostornine R 2 2 2 R_poz (by rw [Plin]; ring) (by rw [Plin]; ring)

/-- Razlaga, prvi korak: količnik V/n je pri danih p in T enak RT/p, torej za vse množine n > 0 enak (prostornina enega mola).
trditev: KEM-SS-1/plini#molska-prostornina
besedilo: »$$V_m = \frac{V}{n}$$« -/
theorem molska_prostornina (p V n T V₁ : ℝ) (hp : 0 < p) (hn : 0 < n) (h : Plin p V n T) (h₁ : Plin p V₁ 1 T) :
    V₁ = V / n ∧ V / n = R * T / p := by
  rw [V_iz hp.ne' h, V_iz hp.ne' h₁]
  constructor <;> field_simp

example := molska_prostornina R 6 3 2 2 R_poz (by norm_num) (by rw [Plin]; ring) (by rw [Plin]; ring)

/-- Razlaga, prvi korak: iz V/n = 22,4 sledi, da imata 2 mol 44,8 L, pol mola pa 11,2 L.
trditev: KEM-SS-1/plini#dva-mola
besedilo: »dva mola zavzameta $44{,}8\,\mathrm{L}$, pol mola pa $11{,}2\,\mathrm{L}$« -/
theorem dva_mola (V₁ V₂ : ℝ) (h₁ : V₁ / 2 = 22.4) (h₂ : V₂ / 0.5 = 22.4) : V₁ = 44.8 ∧ V₂ = 11.2 := by
  rw [div_eq_iff (by norm_num)] at h₁ h₂
  constructor <;> linarith

example := dva_mola 44.8 11.2 (by norm_num) (by norm_num)

/-- Razlaga, drugi korak: pri 25 °C in 101,3 kPa zavzame en mol približno 24,5 L, kar je več od 22,4 L.
trditev: KEM-SS-1/plini#sobna
besedilo: »Tam en mol plina zavzame več, približno $24{,}5\,\mathrm{L}$« -/
theorem sobna (V : ℝ) (h : Plin 101.3 V 1 (kelvin 25)) : |V - 24.5| < 0.05 ∧ 22.4 < V := by
  rw [V_iz (by norm_num) h, R, kelvin, abs_lt]
  norm_num

example := sobna (1 * R * kelvin 25 / 101.3) (by norm_num [Plin, R, kelvin])

/-- Razlaga, tretji korak: 0 °C je 273 K in 25 °C je 298 K.
trditev: KEM-SS-1/plini#kelvini
besedilo: »Pri $0\,^\circ\mathrm{C}$ je torej $T = 273\,\mathrm{K}$, pri $25\,^\circ\mathrm{C}$ pa $T = 298\,\mathrm{K}$.« -/
theorem kelvini (t : ℝ) : (kelvin 0 = 273 ∧ kelvin 25 = 298) ∧ (kelvin t = 273 ↔ t = 0) ∧ (kelvin t = 298 ↔ t = 25) := by
  refine ⟨by norm_num [kelvin], ?_, ?_⟩ <;> rw [kelvin] <;> constructor <;> intro h <;> linarith

/-- Razlaga: 1 mol pri 273 K in 101,3 kPa ima V = 8,314·273/101,3 ≈ 22,4 L.
trditev: KEM-SS-1/plini#preverba-vm
besedilo: »Pri $n = 1\,\mathrm{mol}$, $T = 273\,\mathrm{K}$ in $p = 101{,}3\,\mathrm{kPa}$ dobiš $V = \frac{8{,}314 \cdot 273}{101{,}3}\,\mathrm{L} \approx 22{,}4\,\mathrm{L}$.« -/
theorem preverba_vm (V : ℝ) (h : Plin 101.3 V 1 273) : V = 8.314 * 273 / 101.3 ∧ |V - 22.4| < 0.05 := by
  have e : V = 8.314 * 273 / 101.3 := by rw [V_iz (by norm_num) h, R, one_mul]
  refine ⟨e, ?_⟩
  rw [e, abs_lt]
  norm_num

example := preverba_vm (8.314 * 273 / 101.3) (by norm_num [Plin, R])

/-- Razlaga: pri istih n in V nižja temperatura pomeni nižji tlak (žoga); pri istih n in p višja temperatura pomeni večjo
prostornino (balon).
trditev: KEM-SS-1/plini#zoga-balon
besedilo: »Če se $T$ zniža in $V$ ostane enaka (žoga), se zniža tlak. Če se $T$ zviša in tlak ostane skoraj enak (raztegljiv balon), se poveča prostornina.« -/
theorem zoga_balon (n : ℝ) (hn : 0 < n) :
    (∀ V p₁ p₂ T₁ T₂ : ℝ, 0 < V → Plin p₁ V n T₁ → Plin p₂ V n T₂ → T₂ < T₁ → p₂ < p₁) ∧
      (∀ p V₁ V₂ T₁ T₂ : ℝ, 0 < p → Plin p V₁ n T₁ → Plin p V₂ n T₂ → T₁ < T₂ → V₁ < V₂) := by
  have hc := mul_pos hn R_poz
  constructor
  · intro V p₁ p₂ T₁ T₂ hV h₁ h₂ hT
    rw [p_iz hV.ne' h₁, p_iz hV.ne' h₂]
    exact div_lt_div_of_pos_right (mul_lt_mul_of_pos_left hT hc) hV
  · intro p V₁ V₂ T₁ T₂ hp h₁ h₂ hT
    rw [V_iz hp.ne' h₁, V_iz hp.ne' h₂]
    exact div_lt_div_of_pos_right (mul_lt_mul_of_pos_left hT hc) hp

example := (zoga_balon 1 (by norm_num)).1 1 (R * 2) R 2 1 (by norm_num) (by rw [Plin]; ring) (by rw [Plin]; ring)
  (by norm_num)

/-- Razlaga (žoga): z 22 °C na 2 °C pade T z 295 K na 275 K, to je na približno 93 %; tlak 180 kPa pade na približno 168 kPa.
trditev: KEM-SS-1/plini#zoga-kelvini
besedilo: »$T$ pade z $295\,\mathrm{K}$ na $275\,\mathrm{K}$, to je na približno $93\,\%$. Tlak pade le na okoli $168\,\mathrm{kPa}$.« -/
theorem zoga_kelvini (V n p₂ : ℝ) (hV : 0 < V) (h₁ : Plin 180 V n (kelvin 22)) (h₂ : Plin p₂ V n (kelvin 2)) :
    kelvin 22 = 295 ∧ kelvin 2 = 275 ∧ |(275 : ℝ) / 295 - 0.93| < 0.005 ∧ |p₂ - 168| < 0.5 := by
  have e : p₂ = 180 * (275 / 295) := by
    rw [Plin, kelvin] at h₁ h₂
    have h3 : (p₂ - 180 * (275 / 295)) * V = 0 := by
      linear_combination h₂ - (275 / 295) * h₁
    rcases mul_eq_zero.mp h3 with h | h
    · linarith
    · exact absurd h hV.ne'
  refine ⟨by norm_num [kelvin], by norm_num [kelvin], ?_, ?_⟩
  · rw [abs_lt]
    norm_num
  · rw [e, abs_lt]
    norm_num

example := zoga_kelvini (R * 295) 180 (180 * 275 / 295) (by have := R_poz; positivity) (by norm_num [Plin, kelvin]; ring)
  (by norm_num [Plin, kelvin]; ring)

/-! ## Primer 1 -/

/-- Primer 1, formula: iz V_m = V/n in M = m/n (n > 0, V > 0) sledita n = V/V_m in m = n·M.
trditev: KEM-SS-1/plini#formula-vm
besedilo: »$n = \dfrac{V}{V_m}$, nato $m = n \cdot M$« -/
theorem formula_vm (V n m Vm M : ℝ) (hn : 0 < n) (hV : 0 < V) (h : Vm = V / n) (hM : M = m / n) :
    n = V / Vm ∧ m = n * M := by
  subst h hM
  constructor <;> field_simp

example := formula_vm 11.2 0.5 2 22.4 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 1, 1. korak: 11,2 L pri V_m = 22,4 je natanko 0,5 mol.
trditev: KEM-SS-1/plini#helij-mnozina
besedilo: »$n = \dfrac{11{,}2\,\mathrm{L}}{22{,}4\,\mathrm{L/mol}} = 0{,}5\,\mathrm{mol}$« -/
theorem helij_mnozina (n : ℝ) (hn : 0 < n) : 22.4 = 11.2 / n ↔ n = 11.2 / 22.4 ∧ n = 0.5 := by
  rw [eq_div_iff hn.ne']
  constructor
  · intro h
    constructor <;> linarith
  · rintro ⟨-, rfl⟩
    norm_num

example := helij_mnozina 0.5 (by norm_num)

/-- Primer 1, 2. korak: 11,2 L helija (0,5 mol) ima maso 0,5·4,0 = 2,0 g.
trditev: KEM-SS-1/plini#helij-masa
besedilo: »Maso dobimo iz molske mase: $m = 0{,}5\,\mathrm{mol} \cdot 4{,}0\,\mathrm{g/mol} = 2{,}0\,\mathrm{g}$.« -/
theorem helij_masa (n m : ℝ) (hn : 0 < n) (hV : 22.4 = 11.2 / n) (hM : 4.0 = m / n) : m = 0.5 * 4.0 ∧ m = 2.0 := by
  have e := ((helij_mnozina n hn).1 hV).2
  subst e
  rw [eq_div_iff (by norm_num)] at hM
  constructor <;> linarith

example := helij_masa 0.5 2 (by norm_num) (by norm_num) (by norm_num)

/-! ## Primer 2 -/

/-- Primer 2, formula: iz pV = nRT (T > 0) in M = m/n (n > 0) sledita n = pV/(RT) in m = n·M.
trditev: KEM-SS-1/plini#formula-n
besedilo: »$n = \dfrac{pV}{RT}$, nato $m = n \cdot M$« -/
theorem formula_n (p V n T m M : ℝ) (hT : 0 < T) (hn : 0 < n) (h : Plin p V n T) (hM : M = m / n) :
    n = p * V / (R * T) ∧ m = n * M :=
  ⟨n_iz hT.ne' h, by rw [hM, mul_div_cancel₀ _ hn.ne']⟩

example := formula_n R 2 2 1 6 3 (by norm_num) (by norm_num) (by rw [Plin]; ring) (by norm_num)

/-- Primer 2, 1. korak: 20 °C je 293 K.
trditev: KEM-SS-1/plini#zoga-temperatura
besedilo: »$T = 20 + 273 = 293\,\mathrm{K}$.« -/
theorem zoga_T : kelvin 20 = 20 + 273 ∧ kelvin 20 = 293 := by norm_num [kelvin]

/-- Primer 2, 2. korak: pri 293 K in 180 kPa molska prostornina ni 22,4 L/mol; iz pV = nRT pa je n = pV/(RT).
trditev: KEM-SS-1/plini#zoga-ni-normalno
besedilo: »Pogoji niso normalni, zato $22{,}4\,\mathrm{L/mol}$ ne velja. Iz $pV = nRT$ izrazimo $n$« -/
theorem zoga_ni_normalno (V n : ℝ) (hn : 0 < n) (h : Plin 180 V n 293) :
    V / n ≠ 22.4 ∧ n = 180 * V / (R * 293) := by
  refine ⟨?_, n_iz (by norm_num) h⟩
  rw [V_iz (by norm_num) h, R]
  have e : n * 8.314 * 293 / 180 / n = 8.314 * 293 / 180 := by field_simp
  rw [e]
  norm_num

example := zoga_ni_normalno (R * 293 / 180) 1 (by norm_num) (by rw [Plin]; ring)

/-- Primer 2, 2. korak: v žogi (5,5 L, 180 kPa, 293 K) je n = 180·5,5/(8,314·293) ≈ 0,406 mol.
trditev: KEM-SS-1/plini#zoga-n
besedilo: »$$n = \frac{180 \cdot 5{,}5}{8{,}314 \cdot 293} \approx 0{,}406\,\mathrm{mol}$$« -/
theorem zoga_n (n : ℝ) (h : Plin 180 5.5 n (kelvin 20)) :
    n = 180 * 5.5 / (8.314 * 293) ∧ |n - 0.406| < 0.0005 := by
  have e : n = 180 * 5.5 / (8.314 * 293) := by
    rw [n_iz (by norm_num [kelvin]) h, zoga_T.2, R]
  refine ⟨e, ?_⟩
  rw [e, abs_lt]
  norm_num

example := zoga_n (180 * 5.5 / (8.314 * 293)) (by norm_num [Plin, R, kelvin])

/-- Primer 2, 3. korak: masa zraka je približno 11,8 g (tako iz 0,406 kot iz nezaokrožene množine).
trditev: KEM-SS-1/plini#zoga-masa
besedilo: »Masa: $m = 0{,}406\,\mathrm{mol} \cdot 29\,\mathrm{g/mol} \approx 11{,}8\,\mathrm{g}$.« -/
theorem zoga_masa (n m : ℝ) (h : Plin 180 5.5 n (kelvin 20)) (hm : m = n * 29) :
    |(0.406 : ℝ) * 29 - 11.8| < 0.05 ∧ |m - 11.8| < 0.05 := by
  rw [hm, (zoga_n n h).1]
  constructor <;> rw [abs_lt] <;> norm_num

example := zoga_masa (180 * 5.5 / (8.314 * 293)) _ (by norm_num [Plin, R, kelvin]) rfl

/-- Primer 2, odgovor: približno 0,41 mol in okoli 12 g.
trditev: KEM-SS-1/plini#zoga-odgovor
besedilo: »v žogi je približno $0{,}41\,\mathrm{mol}$ zraka z maso okoli $12\,\mathrm{g}$« -/
theorem zoga_odgovor (n m : ℝ) (h : Plin 180 5.5 n (kelvin 20)) (hm : m = n * 29) :
    |n - 0.41| < 0.005 ∧ |m - 12| < 0.5 := by
  rw [hm, (zoga_n n h).1]
  constructor <;> rw [abs_lt] <;> norm_num

example := zoga_odgovor (180 * 5.5 / (8.314 * 293)) _ (by norm_num [Plin, R, kelvin]) rfl

/-! ## Primer 3 -/

/-- Primer 3, enačba: naravna števila a, b, c, d uredijo a C₄H₁₀ + b O₂ → c CO₂ + d H₂O (atomi C, H, O) natanko tedaj, ko so
večkratnik (2, 13, 8, 10); to so torej najmanjši koeficienti.
trditev: KEM-SS-1/plini#butan-enacba
besedilo: »$$\mathrm{2\,C_4H_{10} + 13\,O_2 \rightarrow 8\,CO_2 + 10\,H_2O}$$« -/
theorem butan_enacba (a b c d : ℕ) : (4 * a = c ∧ 10 * a = 2 * d ∧ 2 * b = 2 * c + d) ↔
    ∃ k, a = 2 * k ∧ b = 13 * k ∧ c = 8 * k ∧ d = 10 * k := by
  constructor
  · rintro ⟨h1, h2, h3⟩
    exact ⟨a / 2, by omega, by omega, by omega, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl, rfl⟩
    omega

/-- Primer 3, formula: n = m/M, iz ohranitve ogljika je n(C₄H₁₀) : n(CO₂) = 2 : 8, prostornina CO₂ je V = nRT/p.
trditev: KEM-SS-1/plini#formula-butan
besedilo: »$n = \dfrac{m}{M}$, razmerje koeficientov $2 : 8$, nato $V = \dfrac{nRT}{p}$« -/
theorem formula_butan (m M n x w c V p T : ℝ) (hM : 0 < M) (hn : 0 < n) (hp : 0 < p) (hm : m = n * M)
    (hC : 4 * n = c) (_ : 10 * n = 2 * w) (_ : 2 * x = 2 * c + w) (h : Plin p V c T) :
    n = m / M ∧ n / c = 2 / 8 ∧ V = c * R * T / p := by
  refine ⟨by rw [hm, mul_div_cancel_right₀ _ hM.ne'], ?_, V_iz hp.ne' h⟩
  rw [← hC]
  field_simp
  norm_num

example := formula_butan 58 58 1 6.5 5 4 4 R 1 (by norm_num) (by norm_num) R_poz (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by rw [Plin]; ring)

/-- Primer 3, 1. korak: 58 g butana (M = 4·12 + 10·1 = 58) je natanko 1 mol.
trditev: KEM-SS-1/plini#butan-mnozina
besedilo: »Množina butana: $n(\mathrm{C_4H_{10}}) = \dfrac{58\,\mathrm{g}}{58\,\mathrm{g/mol}} = 1\,\mathrm{mol}$.« -/
theorem butan_mnozina (n : ℝ) : 58 = n * 58 ↔ n = 58 / 58 ∧ n = 1 := by
  constructor
  · intro h
    constructor <;> linarith
  · rintro ⟨-, rfl⟩
    norm_num

/-- Primer 3, 2. korak: iz ohranitve atomov C, H in O nastane štirikrat več CO₂ kot zgori butana; iz 1 mol nastanejo 4 mol.
trditev: KEM-SS-1/plini#butan-co2
besedilo: »Koeficienta $2$ in $8$ povesta, da nastane štirikrat več $\mathrm{CO_2}$ kot zgori butana: $n(\mathrm{CO_2}) = 4 \cdot 1\,\mathrm{mol} = 4\,\mathrm{mol}$.« -/
theorem butan_co2 (n x c w : ℝ) (hC : 4 * n = c) (_ : 10 * n = 2 * w) (_ : 2 * x = 2 * c + w) :
    c = 4 * n ∧ c = 8 / 2 * n ∧ (n = 1 → c = 4 * 1 ∧ c = 4) := by
  refine ⟨hC.symm, by linarith, ?_⟩
  rintro rfl
  constructor <;> linarith

example := (butan_co2 1 6.5 4 5 (by norm_num) (by norm_num) (by norm_num)).2.2 rfl

/-- Primer 3, 3. korak: 25 °C je 298 K.
trditev: KEM-SS-1/plini#butan-temperatura
besedilo: »$T = 25 + 273 = 298\,\mathrm{K}$.« -/
theorem butan_temperatura : kelvin 25 = 25 + 273 ∧ kelvin 25 = 298 := by norm_num [kelvin]

/-- Primer 3, 4. korak: iz 1 mol butana nastali CO₂ ima pri 25 °C in 101,3 kPa V = 4·8,314·298/101,3 ≈ 97,8 L.
trditev: KEM-SS-1/plini#butan-prostornina
besedilo: »$$V = \frac{4 \cdot 8{,}314 \cdot 298}{101{,}3} \approx 97{,}8\,\mathrm{L}$$« -/
theorem butan_prostornina (n c V : ℝ) (hm : 58 = n * 58) (hC : 4 * n = c) (h : Plin 101.3 V c (kelvin 25)) :
    V = 4 * 8.314 * 298 / 101.3 ∧ |V - 97.8| < 0.05 := by
  have hc : c = 4 := by linarith
  have e : V = 4 * 8.314 * 298 / 101.3 := by rw [V_iz (by norm_num) h, hc, butan_temperatura.2, R]
  refine ⟨e, ?_⟩
  rw [e, abs_lt]
  norm_num

example := butan_prostornina 1 4 (4 * 8.314 * 298 / 101.3) (by norm_num) (by norm_num) (by norm_num [Plin, R, kelvin])

/-- Primer 3, preverba: V_m = RT/p ≈ 24,5 L/mol pri 25 °C in 4·24,5 = 98.
trditev: KEM-SS-1/plini#butan-preverba
besedilo: »Preverba: pri $25\,^\circ\mathrm{C}$ je $V_m \approx 24{,}5\,\mathrm{L/mol}$, in $4 \cdot 24{,}5 = 98$.« -/
theorem butan_preverba : |R * kelvin 25 / 101.3 - 24.5| < 0.05 ∧ (4 : ℝ) * 24.5 = 98 := by
  rw [R, kelvin, abs_lt]
  norm_num

/-! ## Primer 4 -/

/-- Primer 4, formula: pri T > 0 je pV = nRT enakovredno n = pV/(RT).
trditev: KEM-SS-1/plini#formula-jeklenka
besedilo: »$n = \dfrac{pV}{RT}$« -/
theorem formula_jeklenka (p V n T : ℝ) (hT : 0 < T) : Plin p V n T ↔ n = p * V / (R * T) := by
  refine ⟨n_iz hT.ne', ?_⟩
  rintro rfl
  rw [Plin, mul_assoc, div_mul_cancel₀ _ (mul_ne_zero R_poz.ne' hT.ne')]

example := formula_jeklenka 180 5.5 0.4 293 (by norm_num)

/-- Primer 4: v jeklenki (12 L, 20 000 kPa, 15 °C) je n = 20 000·12/(8,314·288) ≈ 100 mol; pri 101,3 kPa in isti temperaturi bi ta
zrak zavzel približno 2400 L.
trditev: KEM-SS-1/plini#jeklenka
besedilo: »$T = 15 + 273 = 288\,\mathrm{K}$, $n = \dfrac{20\,000 \cdot 12}{8{,}314 \cdot 288} \approx 100\,\mathrm{mol}$. To je toliko zraka, kot bi ga bilo v približno $2400\,\mathrm{L}$ pri navadnem tlaku.« -/
theorem jeklenka (n V : ℝ) (h : Plin 20000 12 n (kelvin 15)) (hV : Plin 101.3 V n (kelvin 15)) :
    kelvin 15 = 288 ∧ n = 20000 * 12 / (8.314 * 288) ∧ |n - 100| < 0.5 ∧ |V - 2400| < 50 := by
  have e0 : kelvin 15 = 288 := by norm_num [kelvin]
  have e : n = 20000 * 12 / (8.314 * 288) := by rw [n_iz (by rw [e0]; norm_num) h, e0, R]
  have eV : V = 20000 * 12 / 101.3 := by
    rw [V_iz (by norm_num) hV, show n * R * kelvin 15 = 20000 * 12 from h.symm]
  refine ⟨e0, e, ?_, ?_⟩
  · rw [e, abs_lt]
    norm_num
  · rw [eV, abs_lt]
    norm_num

example := jeklenka (20000 * 12 / (8.314 * 288)) (20000 * 12 / 101.3) (by norm_num [Plin, R, kelvin])
  (by norm_num [Plin, R, kelvin])

/-! ## Pogoste napake -/

/-- Pogosta napaka: s t = 20 namesto T = 293 je množina 293/20 = 14,65-krat prevelika (skoraj 15-krat), za vsaka p, V > 0. Pri 0 °C je
imenovalec R·t enak 0, R·T pa ne.
trditev: KEM-SS-1/plini#celzij
besedilo: »Kdor vstavi $t = 20$ namesto $T = 293\,\mathrm{K}$, dobi skoraj $15$-krat preveliko množino. Pri $0\,^\circ\mathrm{C}$ bi delil celo z nič.« -/
theorem celzij (p V : ℝ) : p * V / (R * 20) = 14.65 * (p * V / (R * kelvin 20)) ∧ R * 0 = 0 ∧ R * kelvin 0 ≠ 0 := by
  have := R_poz
  refine ⟨?_, mul_zero R, ?_⟩
  · rw [zoga_T.2]
    field_simp
    ring
  · rw [(kelvini 0).1.1]
    positivity

/-- Pogosta napaka: pri 25 °C in 101,3 kPa je V/n ≈ 24,5 L/mol, v jeklenki iz Primera 4 (20 000 kPa, 15 °C) pa manj kot 0,2 L/mol.
trditev: KEM-SS-1/plini#vm-ni-stalna
besedilo: »V sobi je $V_m \approx 24{,}5\,\mathrm{L/mol}$, v jeklenki pod visokim tlakom je mnogo manjša.« -/
theorem vm_ni_stalna (V₁ V₂ n : ℝ) (hn : 0 < n) (h₁ : Plin 101.3 V₁ n (kelvin 25)) (h₂ : Plin 20000 V₂ n (kelvin 15)) :
    |V₁ / n - 24.5| < 0.05 ∧ V₂ / n < 0.2 := by
  have e : ∀ T p : ℝ, n * R * T / p / n = R * T / p := fun T p => by field_simp
  rw [V_iz (by norm_num) h₁, V_iz (by norm_num) h₂, e, e, R, kelvin, kelvin, abs_lt]
  norm_num

example := vm_ni_stalna (1 * R * kelvin 25 / 101.3) (1 * R * kelvin 15 / 20000) 1 (by norm_num)
  (by norm_num [Plin, R, kelvin]) (by norm_num [Plin, R, kelvin])

/-- Pogosta napaka: tlak v Pa je številsko 1000-krat večji, zato je izračunana množina 1000-krat prevelika.
trditev: KEM-SS-1/plini#enote-pa
besedilo: »**Neujemanje enot.** Kdor vstavi tlak v Pa, prostornino pa v L, z $R = 8{,}314$ dobi $1000$-krat preveliko množino.« -/
theorem enote_pa (p V n T : ℝ) (hT : 0 < T) (h : Plin p V n T) : 1000 * p * V / (R * T) = 1000 * n := by
  rw [n_iz hT.ne' h]
  ring

example := enote_pa R 2 2 1 (by norm_num) (by rw [Plin]; ring)

/-! ## Povzetek in bolj natančno -/

/-- Povzetek: V/n je pri 0 °C in 101,3 kPa približno 22,4, pri 25 °C pa približno 24,5 L/mol, za vsako množino n > 0.
trditev: KEM-SS-1/plini#povzetek-vm
besedilo: »Molska prostornina: $V_m = \dfrac{V}{n}$, enota $\mathrm{L/mol}$. Pri normalnih pogojih ($0\,^\circ\mathrm{C}$; $101{,}3\,\mathrm{kPa}$) je $22{,}4\,\mathrm{L/mol}$, pri $25\,^\circ\mathrm{C}$ približno $24{,}5\,\mathrm{L/mol}$.« -/
theorem povzetek_vm (V₁ V₂ n : ℝ) (hn : 0 < n) (h₁ : Plin 101.3 V₁ n (kelvin 0)) (h₂ : Plin 101.3 V₂ n (kelvin 25)) :
    |V₁ / n - 22.4| < 0.05 ∧ |V₂ / n - 24.5| < 0.05 := by
  have e : ∀ T p : ℝ, n * R * T / p / n = R * T / p := fun T p => by field_simp
  rw [V_iz (by norm_num) h₁, V_iz (by norm_num) h₂, e, e, R, kelvin, kelvin, abs_lt, abs_lt]
  norm_num

example := povzetek_vm (1 * R * kelvin 0 / 101.3) (1 * R * kelvin 25 / 101.3) 1 (by norm_num)
  (by norm_num [Plin, R, kelvin]) (by norm_num [Plin, R, kelvin])

/-- Povzetek: pri stalnih V in n je nižja temperatura enakovredna nižjemu tlaku; pri stalnih p in n je višja temperatura
enakovredna večji prostornini.
trditev: KEM-SS-1/plini#povzetek-smeri
besedilo: »Pri stalni prostornini nižja temperatura pomeni nižji tlak; pri stalnem tlaku višja temperatura pomeni večjo prostornino.« -/
theorem povzetek_smeri (n k p₁ p₂ V₁ V₂ T₁ T₂ : ℝ) (hn : 0 < n) (hk : 0 < k) :
    (Plin p₁ k n T₁ → Plin p₂ k n T₂ → (T₂ < T₁ ↔ p₂ < p₁)) ∧
      (Plin k V₁ n T₁ → Plin k V₂ n T₂ → (T₁ < T₂ ↔ V₁ < V₂)) := by
  have hc := mul_pos hn R_poz
  constructor
  · intro h₁ h₂
    rw [p_iz hk.ne' h₁, p_iz hk.ne' h₂, div_lt_div_iff_of_pos_right hk, mul_lt_mul_iff_right₀ hc]
  · intro h₁ h₂
    rw [V_iz hk.ne' h₁, V_iz hk.ne' h₂, div_lt_div_iff_of_pos_right hk, mul_lt_mul_iff_right₀ hc]

example := (povzetek_smeri 1 1 (R * 2) R 1 1 2 1 (by norm_num) (by norm_num)).1 (by rw [Plin]; ring) (by rw [Plin]; ring)

/-- Bolj natančno: pri t ≥ 0 °C se 273 namesto 273,15 pozna za manj kot 0,06 % temperature v kelvinih.
trditev: KEM-SS-1/plini#natancna-pretvorba
besedilo: »Za šolske račune zadostuje $273$.« -/
theorem natancna_pretvorba (t : ℝ) (ht : 0 ≤ t) : |(t + 273.15) - kelvin t| < 0.0006 * (t + 273.15) := by
  rw [kelvin, abs_lt]
  constructor <;> linarith

example := natancna_pretvorba 25 (by norm_num)

/-- Bolj natančno: 1 kPa = 1000 Pa in 1 L = 0,001 m³, zato je 1 kPa·L = 1 Pa·m³ = 1 J in produkt pV ima v obeh sistemih isto
številko; enaka je zato tudi številka R = pV/(nT).
trditev: KEM-SS-1/plini#kpa-l
besedilo: »Ker je $1\,\mathrm{kPa \cdot L} = 1\,\mathrm{J}$, je to ista številka kot pri kPa in L.« -/
theorem kpa_l (p V n T : ℝ) : (1000 : ℝ) * 0.001 = 1 ∧ (1000 * p) * (0.001 * V) = p * V ∧
    (1000 * p) * (0.001 * V) / (n * T) = p * V / (n * T) := by
  have e : (1000 * p) * (0.001 * V) = p * V := by ring
  exact ⟨by norm_num, e, by rw [e]⟩

/-- Bolj natančno: pri 0 °C je V/n pri 101,3 kPa približno 22,4, pri 100 kPa pa približno 22,7 L/mol.
trditev: KEM-SS-1/plini#standardni
besedilo: »Starejši »normalni pogoji« so $0\,^\circ\mathrm{C}$ in $101{,}3\,\mathrm{kPa}$ ($V_m = 22{,}4\,\mathrm{L/mol}$). Mednarodna zveza za kemijo (IUPAC) za **standardne pogoje** danes uporablja $0\,^\circ\mathrm{C}$ in $100\,\mathrm{kPa}$, kar da $V_m \approx 22{,}7\,\mathrm{L/mol}$« -/
theorem standardni (V₁ V₂ : ℝ) (h₁ : Plin 101.3 V₁ 1 (kelvin 0)) (h₂ : Plin 100 V₂ 1 (kelvin 0)) :
    |V₁ - 22.4| < 0.05 ∧ |V₂ - 22.7| < 0.05 := by
  rw [V_iz (by norm_num) h₁, V_iz (by norm_num) h₂, R, kelvin, abs_lt, abs_lt]
  norm_num

example := standardni (1 * R * kelvin 0 / 101.3) (1 * R * kelvin 0 / 100) (by norm_num [Plin, R, kelvin])
  (by norm_num [Plin, R, kelvin])

/-! ## Preveri se -/

/-- Kviz 1: V/n je prostornina enega mola pri istih pogojih, pri 25 °C (in 101,3 kPa) približno 24,5 L/mol.
trditev: KEM-SS-1/plini#kviz-dvorana
besedilo: »$V_m = \dfrac{V}{n}$ je prostornina enega mola plina pri danih pogojih. Pri $25\,^\circ\mathrm{C}$ je približno $24{,}5\,\mathrm{L/mol}$.« -/
theorem kviz_dvorana (V n V₁ : ℝ) (hn : 0 < n) (h : Plin 101.3 V n (kelvin 25)) (h₁ : Plin 101.3 V₁ 1 (kelvin 25)) :
    V / n = V₁ ∧ |V / n - 24.5| < 0.05 := by
  have e := (molska_prostornina 101.3 V n (kelvin 25) V₁ (by norm_num) hn h h₁).1
  rw [← e]
  exact ⟨rfl, (sobna V₁ h₁).1⟩

example := kviz_dvorana (1 * R * kelvin 25 / 101.3) 1 (1 * R * kelvin 25 / 101.3) (by norm_num)
  (by norm_num [Plin, R, kelvin]) (by norm_num [Plin, R, kelvin])

/-- Kviz 2: množine 16/32 = 0,5, 2/2 = 1, 44/44 = 1 in 8/4 = 2 mol; pri istih p in T je zato V(O₂) < V(H₂) = V(CO₂) < V(He).
trditev: KEM-SS-1/plini#kviz-razvrsti
besedilo: »Množine so $0{,}5\,\mathrm{mol}$ $\mathrm{O_2}$, $1\,\mathrm{mol}$ $\mathrm{H_2}$, $1\,\mathrm{mol}$ $\mathrm{CO_2}$ in $2\,\mathrm{mol}$ $\mathrm{He}$. Večja množina, večja prostornina.« -/
theorem kviz_razvrsti (p T a b c d : ℝ) (hp : 0 < p) (hT : 0 < T) (ha : Plin p a (16 / 32) T) (hb : Plin p b (2 / 2) T)
    (hc : Plin p c (44 / 44) T) (hd : Plin p d (8 / 4) T) :
    ((16 : ℝ) / 32 = 0.5 ∧ (2 : ℝ) / 2 = 1 ∧ (44 : ℝ) / 44 = 1 ∧ (8 : ℝ) / 4 = 2) ∧ a < b ∧ b = c ∧ c < d := by
  have := R_poz
  refine ⟨by norm_num, ?_, ?_, ?_⟩
  · rw [V_iz hp.ne' ha, V_iz hp.ne' hb]
    exact div_lt_div_of_pos_right (mul_lt_mul_of_pos_right (mul_lt_mul_of_pos_right (by norm_num) this) hT) hp
  · rw [V_iz hp.ne' hb, V_iz hp.ne' hc]
    norm_num
  · rw [V_iz hp.ne' hc, V_iz hp.ne' hd]
    exact div_lt_div_of_pos_right (mul_lt_mul_of_pos_right (mul_lt_mul_of_pos_right (by norm_num) this) hT) hp

example := kviz_razvrsti R 2 1 2 2 4 R_poz (by norm_num) (by rw [Plin]; ring) (by rw [Plin]; ring) (by rw [Plin]; ring)
  (by rw [Plin]; ring)

/-- Kviz 3: s 27 °C na 327 °C naraste T s 300 K na 600 K; pri stalnih n in V je p₂/p₁ = T₂/T₁, torej se tlak podvoji.
trditev: KEM-SS-1/plini#kviz-podvoji
besedilo: »$T$ naraste s $300\,\mathrm{K}$ na $600\,\mathrm{K}$, torej na dvojno vrednost. Pri stalnih $n$ in $V$ je tlak sorazmeren s $T$.« -/
theorem kviz_podvoji (V n p₁ p₂ : ℝ) (hV : 0 < V) (h₁ : Plin p₁ V n (kelvin 27)) (h₂ : Plin p₂ V n (kelvin 327)) :
    kelvin 27 = 300 ∧ kelvin 327 = 600 ∧ p₂ = 2 * p₁ ∧ ∀ k T p p' : ℝ, Plin p V n T → Plin p' V n (k * T) → p' = k * p := by
  have g : ∀ k T p p' : ℝ, Plin p V n T → Plin p' V n (k * T) → p' = k * p := by
    intro k T p p' h h'
    rw [p_iz hV.ne' h, p_iz hV.ne' h']
    ring
  have e1 : kelvin 27 = 300 := by norm_num [kelvin]
  have e2 : kelvin 327 = 2 * kelvin 27 := by norm_num [kelvin]
  exact ⟨e1, by rw [e2, e1]; norm_num, g 2 _ _ _ h₁ (by rw [← e2]; exact h₂), g⟩

example := (kviz_podvoji R 1 300 600 R_poz (by norm_num [Plin, kelvin]; ring) (by norm_num [Plin, kelvin]; ring)).2.2.2
  3 300 300 900 (by rw [Plin]; ring) (by rw [Plin]; ring)

/-- Kviz 4, napačen odgovor 89,6: 22,4 : 0,25; pravilno je množenje.
trditev: KEM-SS-1/plini#kviz-kisik-deljeno
besedilo: »To je $22{,}4 : 0{,}25$. Množino moraš z molsko prostornino pomnožiti, ne deliti.« -/
theorem kviz_kisik_deljeno : (22.4 : ℝ) / 0.25 = 89.6 ∧ (0.25 : ℝ) * 22.4 ≠ 89.6 ∧
    ∀ V : ℝ, V / 0.25 = 22.4 ↔ V = 0.25 * 22.4 := by
  refine ⟨by norm_num, by norm_num, fun V => ?_⟩
  rw [div_eq_iff (by norm_num), mul_comm]

/-- Kviz 4, napačen odgovor 8: masa 0,25 mol kisika (M = 32).
trditev: KEM-SS-1/plini#kviz-kisik-masa
besedilo: »To je masa v gramih ($0{,}25 \cdot 32$), ne prostornina.« -/
theorem kviz_kisik_masa (m : ℝ) : (0.25 = m / 32 ↔ m = 0.25 * 32) ∧ (0.25 : ℝ) * 32 = 8 := by
  refine ⟨?_, by norm_num⟩
  rw [eq_div_iff (by norm_num), eq_comm]

/-- Kviz 4: V = 0,25·22,4 = 5,6 L.
trditev: KEM-SS-1/plini#kviz-kisik
besedilo: »$V = n \cdot V_m = 0{,}25\,\mathrm{mol} \cdot 22{,}4\,\mathrm{L/mol} = 5{,}6\,\mathrm{L}$.« -/
theorem kviz_kisik (V : ℝ) : 22.4 = V / 0.25 ↔ V = 0.25 * 22.4 ∧ V = 5.6 := by
  rw [eq_div_iff (by norm_num)]
  constructor
  · intro h
    constructor <;> linarith
  · rintro ⟨-, rfl⟩
    norm_num

/-- Kviz 5, napačen odgovor 1,83: v obrazcu stoji 20 namesto T = 293 K.
trditev: KEM-SS-1/plini#kviz-zogica-celzij
besedilo: »Tu je temperatura vstavljena v stopinjah Celzija ($20$). Potrebuješ $T = 293\,\mathrm{K}$.« -/
theorem kviz_zogica_celzij : |101.3 * 3.0 / (R * 20) - 1.83| < 0.005 ∧ kelvin 20 = 293 := by
  rw [R, kelvin, abs_lt]
  norm_num

/-- Kviz 5, napačen odgovor 125: tlak je vstavljen v Pa (101 300); s kPa dobiš 1000-krat manj.
trditev: KEM-SS-1/plini#kviz-zogica-pa
besedilo: »Tlak je vstavljen v Pa. Z $R = 8{,}314$ in prostornino v L mora biti tlak v kPa.« -/
theorem kviz_zogica_pa : |101300 * 3.0 / (R * kelvin 20) - 125| < 0.5 ∧
    101300 * 3.0 / (R * kelvin 20) = 1000 * (101.3 * 3.0 / (R * kelvin 20)) := by
  constructor
  · rw [R, kelvin, abs_lt]
    norm_num
  · have g : ∀ a b c : ℝ, 1000 * a * b / c = 1000 * (a * b / c) := fun a b c => by ring
    rw [← g, show (1000 : ℝ) * 101.3 = 101300 by norm_num]

/-- Kviz 5, napačen odgovor 0,134 = 3,0 : 22,4; RT/p je približno 22,4 pri 0 °C, pri 20 °C pa več kot 24.
trditev: KEM-SS-1/plini#kviz-zogica-vm
besedilo: »To je $3{,}0 : 22{,}4$, a $22{,}4\,\mathrm{L/mol}$ velja pri $0\,^\circ\mathrm{C}$, ne pri $20\,^\circ\mathrm{C}$.« -/
theorem kviz_zogica_vm : |(3.0 : ℝ) / 22.4 - 0.134| < 0.0005 ∧ |R * kelvin 0 / 101.3 - 22.4| < 0.05 ∧
    24 < R * kelvin 20 / 101.3 := by
  rw [R, kelvin, kelvin, abs_lt, abs_lt]
  norm_num

/-- Kviz 5: v žogici je n = 101,3·3,0/(8,314·293) ≈ 0,125 mol.
trditev: KEM-SS-1/plini#kviz-zogica
besedilo: »$n = \dfrac{pV}{RT} = \dfrac{101{,}3 \cdot 3{,}0}{8{,}314 \cdot 293} \approx 0{,}125\,\mathrm{mol}$.« -/
theorem kviz_zogica (n : ℝ) (h : Plin 101.3 3.0 n (kelvin 20)) :
    n = 101.3 * 3.0 / (8.314 * 293) ∧ |n - 0.125| < 0.0005 := by
  have e : n = 101.3 * 3.0 / (8.314 * 293) := by rw [n_iz (by norm_num [kelvin]) h, zoga_T.2, R]
  refine ⟨e, ?_⟩
  rw [e, abs_lt]
  norm_num

example := kviz_zogica (101.3 * 3.0 / (8.314 * 293)) (by norm_num [Plin, R, kelvin])

/-- Kviz 6, napačen odgovor 98,6: prostornina · molska masa; množina je V/V_m.
trditev: KEM-SS-1/plini#kviz-co2-krat
besedilo: »Prostornine ne množiš z molsko maso. Najprej izračunaj množino $n = \dfrac{V}{V_m}$.« -/
theorem kviz_co2_krat : |(2.24 : ℝ) * 44 - 98.6| < 0.05 ∧ (2.24 : ℝ) / 22.4 * 44 ≠ 2.24 * 44 ∧
    ∀ n : ℝ, 2.24 = n * 22.4 ↔ n = 2.24 / 22.4 := by
  refine ⟨by rw [abs_lt]; norm_num, by norm_num, fun n => ?_⟩
  rw [eq_div_iff (by norm_num), eq_comm]

/-- Kviz 6, napačen odgovor 0,1: to je množina 2,24/22,4; masa je 0,1·44 = 4,4.
trditev: KEM-SS-1/plini#kviz-co2-mnozina
besedilo: »To je množina v molih. Pomnoži jo še z molsko maso.« -/
theorem kviz_co2_mnozina : (2.24 : ℝ) / 22.4 = 0.1 ∧ (0.1 : ℝ) * 44 = 4.4 := by norm_num

/-- Kviz 6: 2,24 L CO₂ je 0,100 mol z maso 4,4 g.
trditev: KEM-SS-1/plini#kviz-co2
besedilo: »$n = \dfrac{V}{V_m} = \dfrac{2{,}24\,\mathrm{L}}{22{,}4\,\mathrm{L/mol}} = 0{,}100\,\mathrm{mol}$, $m = n \cdot M = 0{,}100\,\mathrm{mol} \cdot 44\,\mathrm{g/mol} = 4{,}4\,\mathrm{g}$.« -/
theorem kviz_co2 (n m : ℝ) (hV : 2.24 = n * 22.4) (hM : m = n * 44) :
    n = 2.24 / 22.4 ∧ n = 0.100 ∧ m = 0.100 * 44 ∧ m = 4.4 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

example := kviz_co2 0.1 4.4 (by norm_num) (by norm_num)

/-- Kviz 7, napačen odgovor 44,9: s 27 namesto 300 K.
trditev: KEM-SS-1/plini#kviz-tlak-celzij
besedilo: »Temperatura mora biti v kelvinih: $T = 27 + 273 = 300\,\mathrm{K}$.« -/
theorem kviz_tlak_celzij : |2.0 * R * 27 / 10 - 44.9| < 0.05 ∧ kelvin 27 = 27 + 273 ∧ kelvin 27 = 300 := by
  rw [R, kelvin, abs_lt]
  norm_num

/-- Kviz 7: tlak v jeklenki je 2,0·8,314·300/10 ≈ 499 kPa, približno petkratnik 101,3 kPa.
trditev: KEM-SS-1/plini#kviz-tlak
besedilo: »$p = \dfrac{nRT}{V} = \dfrac{2{,}0\,\mathrm{mol} \cdot 8{,}314\,\mathrm{kPa \cdot L/(mol \cdot K)} \cdot 300\,\mathrm{K}}{10\,\mathrm{L}} \approx 499\,\mathrm{kPa}$, približno petkrat več od zračnega tlaka.« -/
theorem kviz_tlak (p : ℝ) (h : Plin p 10 2.0 (kelvin 27)) :
    p = 2.0 * 8.314 * 300 / 10 ∧ |p - 499| < 0.5 ∧ |p / 101.3 - 5| < 0.5 := by
  have e : p = 2.0 * 8.314 * 300 / 10 := by rw [p_iz (by norm_num) h, kviz_tlak_celzij.2.2, R]
  refine ⟨e, ?_, ?_⟩ <;> rw [e, abs_lt] <;> norm_num

example := kviz_tlak (2.0 * 8.314 * 300 / 10) (by norm_num [Plin, R, kelvin])

end Evklid.Lekcije.KEM_SS_1.Plini
