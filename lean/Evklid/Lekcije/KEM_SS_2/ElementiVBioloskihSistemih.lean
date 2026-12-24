/-
vir: content/lessons/KEM-SS-2/elementi-v-bioloskih-sistemih.md
sha256: 3f56e7bf5a8533b1fd128dbd8ab485fed9bfce85a04cb76fd52e4032dcb5df23
Model: mase, množine in molske mase so realna števila v enotah lekcije (kg, g, mg, mol, mmol, g/mol); enote so izpuščene,
pretvorbe (kg → g, % → število) so faktorji. `odst p m` je p % od mase m. Molske mase in masni deleži v telesu so podatki
lekcije. Oksidacijska števila: snov je seznam (število atomov, oksidacijsko število), `vsota` je enaka naboju. Enačba
reakcije je urejena, ko sta na obeh straneh enaka število atomov vsakega elementa in skupni naboj.
Zaokroženi rezultati (0,4004; 2,28; 0,00998; 0,877; 0,421; 4,21; 0,467; 46,7 %) so
dokazani z mejami, ki ustrezajo zapisanim mestom.
Ni v Leanu: kateri elementi gradijo katere spojine in njihove naloge (beljakovine, DNA, ATP, hem, kosti), odstotki v telesu in
v hrani (podatki), vsrkavanje železa, zelen obroč in redoks značaj kot dejstva o resničnih snoveh, analogija s hišo,
simulacija, vprašanja nalog in razdelek s simboli.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.KEM_SS_2.ElementiVBioloskihSistemih

/-- p odstotkov mase m. -/
noncomputable def odst (p m : ℝ) : ℝ := p / 100 * m

/-- Vsota oksidacijskih števil: Σ (število atomov · oksidacijsko število). -/
def vsota (l : List (ℕ × ℚ)) : ℚ := (l.map fun p => (p.1 : ℚ) * p.2).sum

/-- Elementi iz lekcije. -/
inductive El | H | C | N | O | P | S | Ca | Fe
  deriving DecidableEq

/-- Delec: atomi in naboj. -/
abbrev Delec := List (El × ℕ) × ℤ

/-- Število atomov elementa e na eni strani enačbe. -/
def atomi (stran : List (ℕ × Delec)) (e : El) : ℕ :=
  (stran.map fun p => p.1 * ((p.2.1.filter fun q => q.1 = e).map Prod.snd).sum).sum

/-- Skupni naboj ene strani enačbe. -/
def naboj (stran : List (ℕ × Delec)) : ℤ := (stran.map fun p => (p.1 : ℤ) * p.2.2).sum

/-! ## Mleko in elementi v telesu -/

/-- 100 mL mleka ima 120 mg kalcija; za 1200 mg je potrebnih 1000 mL.
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#mleko
besedilo: »$1200\,\mathrm{mg}$ je desetkrat po $120\,\mathrm{mg}$, torej $1000\,\mathrm{mL}$« -/
theorem mleko (V : ℝ) : (1200 : ℝ) = 10 * 120 ∧ (120 / 100 * V = 1200 ↔ V = 1000) := by
  refine ⟨by norm_num, ?_⟩
  constructor <;> intro h <;> linarith

/-- O: 65 % od 60 kg je 39 kg.
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#telo-o
besedilo: »| O | $65\,\%$ | $39\,\mathrm{kg}$ |« -/
theorem telo_o : odst 65 60 = 39 := by norm_num [odst]

/-- C: 18 % od 60 kg je 10,8 kg.
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#telo-c
besedilo: »| C | $18\,\%$ | $10{,}8\,\mathrm{kg}$ |« -/
theorem telo_c : odst 18 60 = 10.8 := by norm_num [odst]

/-- H: 10 % od 60 kg je 6 kg.
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#telo-h
besedilo: »| H | $10\,\%$ | $6\,\mathrm{kg}$ |« -/
theorem telo_h : odst 10 60 = 6 := by norm_num [odst]

/-- N: 3 % od 60 kg je 1,8 kg.
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#telo-n
besedilo: »| N | $3\,\%$ | $1{,}8\,\mathrm{kg}$ |« -/
theorem telo_n : odst 3 60 = 1.8 := by norm_num [odst]

/-- Ca: 1,5 % od 60 kg je 0,9 kg.
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#telo-ca
besedilo: »| Ca | $1{,}5\,\%$ | $0{,}9\,\mathrm{kg}$ |« -/
theorem telo_ca : odst 1.5 60 = 0.9 := by norm_num [odst]

/-- P: 1 % od 60 kg je 0,6 kg.
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#telo-p
besedilo: »| P | $1\,\%$ | $0{,}6\,\mathrm{kg}$ |« -/
theorem telo_p : odst 1 60 = 0.6 := by norm_num [odst]

/-- S: 0,25 % od 60 kg je 0,15 kg.
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#telo-s
besedilo: »| S | $0{,}25\,\%$ | $0{,}15\,\mathrm{kg}$ |« -/
theorem telo_s : odst 0.25 60 = 0.15 := by norm_num [odst]

/-- Fe: 0,006 % od 60 000 g je 3,6 g, na cel gram 4 g.
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#telo-fe
besedilo: »| Fe | $0{,}006\,\%$ | približno $4\,\mathrm{g}$ |« -/
theorem telo_fe : |odst 0.006 (60 * 1000) - 4| < 0.5 := by norm_num [odst, abs_lt]

/-- 65 + 18 + 10 + 3 = 96 (%).
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#stirje
besedilo: »Štirje elementi (O, C, H, N) dajo skupaj okoli $96\,\%$ mase« -/
theorem stirje (m : ℝ) : odst 65 m + odst 18 m + odst 10 m + odst 3 m = odst 96 m := by unfold odst; ring

/-- Železo je pod mejo 0,01 %, vsi drugi elementi iz tabele so nad njo.
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#zelezo-mikro
besedilo: »Mikroelement: $0{,}006\,\%$ je manj kot $0{,}01\,\%$.)« -/
theorem zelezo_mikro : (0.006 : ℝ) < 0.01 ∧ ∀ p ∈ [(65 : ℝ), 18, 10, 3, 1.5, 1, 0.25], 0.01 < p := by
  refine ⟨by norm_num, ?_⟩
  intro p hp
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
  rcases hp with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> norm_num

example := zelezo_mikro.2 65 (by simp)

/-- Voda: 1 kisik po 16 u in 2 vodika po 1 u; kisika je 16 u, vodika 2 u.
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#voda-masi
besedilo: »Ker je atom kisika $16$-krat težji od atoma vodika. V eni molekuli vode je $16\,\mathrm{u}$ kisika in le $2\,\mathrm{u}$ vodika,« -/
theorem voda_masi (aO aH : ℝ) (hH : aH = 1) (hO : aO = 16 * aH) : 1 * aO = 16 ∧ 2 * aH = 2 := by
  subst hH; constructor <;> linarith

example := voda_masi 16 1 rfl (by norm_num)

/-- Dušik: v NO₃⁻ ima +5, v NH₄⁺ −3 (O −2, H +1).
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#dusik-ox
besedilo: »nitratni ion $\mathrm{NO_3^-}$ (oksidacijsko število dušika $+5$) ali amonijev ion $\mathrm{NH_4^+}$ ($-3$)« -/
theorem dusik_ox (x : ℚ) : (vsota [(1, x), (3, -2)] = -1 ↔ x = 5) ∧ (vsota [(1, x), (4, 1)] = 1 ↔ x = -3) := by
  simp only [vsota, List.map, List.sum_cons, List.sum_nil]; push_cast
  constructor <;> constructor <;> intro h <;> linarith

/-- Fe³⁺ + e⁻ → Fe²⁺: naboj se ohrani, oksidacijsko število enoatomnega iona je naboj, pade s 3 na 2.
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#vitamin-c
besedilo: »odda elektron ionu $\mathrm{Fe^{3+}}$ in ga reducira v $\mathrm{Fe^{2+}}$. Oksidacijsko število železa pade s $+3$ na $+2$« -/
theorem vitamin_c (x : ℤ) (h : naboj [(1, ([(.Fe, 1)], 3)), (1, ([], -1))] = naboj [(1, ([(.Fe, 1)], x))]) : x = 2 ∧ x < 3 := by
  simp [naboj] at h; omega

example := vitamin_c 2 (by decide)

/-! ## Primer 1 -/

/-- Iz masnega deleža w = m(N)/m(beljakovine) sledi m(N) = w·m(beljakovine).
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#p1-obrazec
besedilo: »$m(\mathrm{N}) = w(\mathrm{N}) \cdot m(\text{beljakovine})$« -/
theorem p1_obrazec (w mN mB : ℝ) (hB : 0 < mB) : w = mN / mB ↔ mN = w * mB := by
  rw [eq_div_iff hB.ne', eq_comm]

example := p1_obrazec 0.16 3.52 22 (by norm_num)

/-- 16 % = 0,16.
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#p1-delez
besedilo: »Masni delež zapišemo kot decimalno število, ker z odstotki ne množimo neposredno: $16\,\% = 0{,}16$.« -/
theorem p1_delez : (16 / 100 : ℝ) = 0.16 ∧ ∀ m : ℝ, odst 16 m = 0.16 * m := by
  refine ⟨by norm_num, ?_⟩
  intro m; unfold odst; ring

/-- 16 % dušika v 22 g beljakovin je 3,52 g.
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#p1-masa
besedilo: »$m(\mathrm{N}) = 0{,}16 \cdot 22\,\mathrm{g} = 3{,}52\,\mathrm{g}$.« -/
theorem p1_masa : odst 16 22 = 0.16 * 22 ∧ odst 16 22 = 3.52 := by norm_num [odst]

/-- Odgovor: v 100 g fižola (22 % beljakovin) je na desetinko 3,5 g dušika.
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#p1-odgovor
besedilo: »Odgovor: v $100\,\mathrm{g}$ suhega fižola je približno $3{,}5\,\mathrm{g}$ dušika.« -/
theorem p1_odgovor : |odst 16 (odst 22 100) - 3.5| < 0.05 := by norm_num [odst, abs_lt]

/-! ## Masni delež elementa v spojini -/

/-- Spojina: n molov s po N atomi elementa; masa elementa N·n·Mₑ, masa snovi n·M. Delež je w = N·Mₑ/M in mₑ = w·m.
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#masni-delez
besedilo: »Masa elementa v snovi: $m(\text{element}) = w \cdot m(\text{snov})$, pri spojini $w = \dfrac{N \cdot M(\text{element})}{M(\text{spojina})}$, kjer je $N$ število atomov elementa v formuli.« -/
theorem masni_delez (n N Me M m me w : ℝ) (hn : 0 < n) (hM : 0 < M) (hm : m = n * M) (he : me = N * n * Me) (hw : w = me / m) :
    me = w * m ∧ w = N * Me / M := by
  subst hm he hw
  constructor <;> field_simp

example := masni_delez 1 2 14 60 60 28 (28 / 60) (by norm_num) (by norm_num) (by norm_num) (by norm_num) rfl

/-! ## Primer 2 -/

/-- Lupina m, delež karbonata wK: karbonata je wK·m, v njem kalcija (1 atom na CaCO₃) Mₑ/M·mK.
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#p2-obrazec
besedilo: »$m(\mathrm{CaCO_3}) = w(\mathrm{CaCO_3}) \cdot m(\text{lupina})$, nato $w(\mathrm{Ca}) = \dfrac{M(\mathrm{Ca})}{M(\mathrm{CaCO_3})}$ in $m(\mathrm{Ca}) = w(\mathrm{Ca}) \cdot m(\mathrm{CaCO_3})$« -/
theorem p2_obrazec (m wK mK n MCa MK mCa : ℝ) (hm : 0 < m) (hn : 0 < n) (hM : 0 < MK) (hw : wK = mK / m)
    (hK : mK = n * MK) (hC : mCa = 1 * n * MCa) : mK = wK * m ∧ mCa / mK = MCa / MK ∧ mCa = MCa / MK * mK := by
  have h := masni_delez n 1 MCa MK mK mCa (mCa / mK) hn hM hK hC rfl
  rw [one_mul] at h
  refine ⟨by rw [hw]; field_simp, h.2, ?_⟩
  rw [← h.2]; exact h.1

example := p2_obrazec 2 0.5 1 1 0.4 1 0.4 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- 0,95·6,0 = 5,7.
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#p2-karbonat
besedilo: »Najprej izračunamo maso karbonata, ker kalcij vsebuje samo ta del lupine: $m(\mathrm{CaCO_3}) = 0{,}95 \cdot 6{,}0\,\mathrm{g} = 5{,}7\,\mathrm{g}$.« -/
theorem p2_karbonat : odst 95 6.0 = 0.95 * 6.0 ∧ odst 95 6.0 = 5.7 := by norm_num [odst]

/-- 40,08/100,09 je na štiri decimalke 0,4004.
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#p2-delez
besedilo: »V formuli $\mathrm{CaCO_3}$ je en atom kalcija, zato je masni delež kalcija $w(\mathrm{Ca}) = \dfrac{40{,}08}{100{,}09} \approx 0{,}4004$.« -/
theorem p2_delez (n : ℝ) (hn : 0 < n) : 1 * n * 40.08 / (n * 100.09) = 40.08 / 100.09 ∧ |(40.08 / 100.09 : ℝ) - 0.4004| < 0.00005 := by
  refine ⟨by field_simp, by norm_num [abs_lt]⟩

example := p2_delez 1 (by norm_num)

/-- 0,4004·5,7 je na dve decimalki 2,28; enako da nezaokrožen račun.
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#p2-kalcij
besedilo: »$m(\mathrm{Ca}) = 0{,}4004 \cdot 5{,}7\,\mathrm{g} \approx 2{,}28\,\mathrm{g}$.« -/
theorem p2_kalcij : |(0.4004 * 5.7 : ℝ) - 2.28| < 0.005 ∧ |(40.08 / 100.09 * odst 95 6.0 : ℝ) - 2.28| < 0.005 := by
  constructor <;> norm_num [abs_lt, odst]

/-- Odgovor: približno 2,3 g, nekaj manj kot dvakrat 1200 mg.
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#p2-odgovor
besedilo: »v lupini je približno $2{,}3\,\mathrm{g}$ kalcija, kar je skoraj dvodnevna potreba najstnika.« -/
theorem p2_odgovor : |(40.08 / 100.09 * odst 95 6.0 : ℝ) - 2.3| < 0.05 ∧ 40.08 / 100.09 * odst 95 6.0 * 1000 < 2 * 1200 ∧
    1.9 * 1200 < 40.08 / 100.09 * odst 95 6.0 * 1000 := by
  refine ⟨?_, ?_, ?_⟩ <;> norm_num [abs_lt, odst]

/-! ## Primer 3 -/

/-- Fe²⁺ + H₂S → FeS + 2 H⁺: ohranijo se atomi vsakega elementa in naboj.
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#p3-enacba
besedilo: »$$\mathrm{Fe^{2+} + H_2S \rightarrow FeS + 2\,H^+}$$« -/
theorem p3_enacba : (∀ e, atomi [(1, ([(.Fe, 1)], 2)), (1, ([(.H, 2), (.S, 1)], 0))] e =
    atomi [(1, ([(.Fe, 1), (.S, 1)], 0)), (2, ([(.H, 1)], 1))] e) ∧
    naboj [(1, ([(.Fe, 1)], 2)), (1, ([(.H, 2), (.S, 1)], 0))] = naboj [(1, ([(.Fe, 1), (.S, 1)], 0)), (2, ([(.H, 1)], 1))] := by
  refine ⟨?_, by decide⟩
  intro e; cases e <;> decide

/-- Iz M = m/n in ohranitve žvepla (1·n(H₂S) = 1·n(FeS)).
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#p3-obrazec
besedilo: »$n = \dfrac{m}{M}$; po enačbi $n(\mathrm{FeS}) = n(\mathrm{H_2S})$; $m(\mathrm{FeS}) = n(\mathrm{FeS}) \cdot M(\mathrm{FeS})$« -/
theorem p3_obrazec (m₁ M₁ n₁ m₂ M₂ n₂ : ℝ) (hn₁ : 0 < n₁) (hM₁ : 0 < M₁) (h₁ : M₁ = m₁ / n₁) (hS : 1 * n₁ = 1 * n₂)
    (h₂ : M₂ = m₂ / n₂) : n₁ = m₁ / M₁ ∧ n₂ = n₁ ∧ m₂ = n₂ * M₂ := by
  have h3 : n₂ = n₁ := by linarith
  have h4 : 0 < n₂ := by linarith
  refine ⟨?_, h3, by rw [h₂]; field_simp⟩
  rw [eq_div_iff hM₁.ne', h₁]; field_simp

example := p3_obrazec 34 34 1 88 88 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- 1 g/mol = 1 mg/mmol; 0,34/34,08 je na pet decimalk 0,00998.
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#p3-mnozina
besedilo: »Ker je masa v miligramih, računamo v milimolih ($1\,\mathrm{g/mol} = 1\,\mathrm{mg/mmol}$): $n(\mathrm{H_2S}) = \dfrac{0{,}34}{34{,}08} \approx 0{,}00998\,\mathrm{mmol}$.« -/
theorem p3_mnozina : (∀ m n : ℝ, m * 1000 / (n * 1000) = m / n) ∧ |(0.34 / 34.08 : ℝ) - 0.00998| < 0.000005 := by
  refine ⟨?_, by norm_num [abs_lt]⟩
  intro m n; exact mul_div_mul_right m n (by norm_num)

/-- Razmerje 1 : 1 (ohranitev žvepla), zato je n(FeS) = n(H₂S), na pet decimalk 0,00998.
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#p3-razmerje
besedilo: »Razmerje v enačbi je $1 : 1$, zato je $n(\mathrm{FeS}) \approx 0{,}00998\,\mathrm{mmol}$.« -/
theorem p3_razmerje (n₁ n₂ : ℝ) (h1 : n₁ = 0.34 / 34.08) (hS : 1 * n₁ = 1 * n₂) : n₂ = n₁ ∧ |n₂ - 0.00998| < 0.000005 := by
  have h : n₂ = n₁ := by linarith
  rw [h, h1]; exact ⟨rfl, p3_mnozina.2⟩

example := p3_razmerje (0.34 / 34.08) (0.34 / 34.08) rfl rfl

/-- 0,00998·87,91 je na tri decimalke 0,877; enako da nezaokrožen račun.
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#p3-masa
besedilo: »$m(\mathrm{FeS}) = 0{,}00998 \cdot 87{,}91 \approx 0{,}877\,\mathrm{mg}$.« -/
theorem p3_masa : |(0.00998 * 87.91 : ℝ) - 0.877| < 0.0005 ∧ |(0.34 / 34.08 * 87.91 : ℝ) - 0.877| < 0.0005 := by
  constructor <;> norm_num [abs_lt]

/-- Oksidacijska števila: v H₂S (H +1) je žveplo −2, z žveplom −2 je železo v FeS +2 (kot v Fe²⁺), vodik v H₂S +1 (kot v H⁺).
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#p3-oksidacijska
besedilo: »železo je $+2$ v $\mathrm{Fe^{2+}}$ in v $\mathrm{FeS}$, žveplo je $-2$ v $\mathrm{H_2S}$ in v $\mathrm{FeS}$, vodik ostane $+1$.« -/
theorem p3_oksidacijska (x y z : ℚ) : (vsota [(2, 1), (1, x)] = 0 ↔ x = -2) ∧ (vsota [(1, y), (1, -2)] = 0 ↔ y = 2) ∧
    (vsota [(2, z), (1, -2)] = 0 ↔ z = 1) := by
  simp only [vsota, List.map, List.sum_cons, List.sum_nil]; push_cast
  refine ⟨?_, ?_, ?_⟩ <;> constructor <;> intro h <;> linarith

/-- Odgovor: na dve decimalki 0,88 mg.
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#p3-odgovor
besedilo: »nastane največ približno $0{,}88\,\mathrm{mg}$ $\mathrm{FeS}$. To ni redoks reakcija, ampak obarjanje: nastane netopna trdna snov $\mathrm{FeS}$. Obroč je neškodljiv, pokaže pa, da sta v jajcu oba biogena elementa, železo in žveplo.« -/
theorem p3_odgovor (nS nFeS : ℝ) (h : nS = 0.34 / 34.08) (hS : nFeS ≤ nS) : nFeS * 87.91 ≤ 0.34 / 34.08 * 87.91 ∧
    |(0.34 / 34.08 * 87.91 : ℝ) - 0.88| < 0.005 := by
  refine ⟨by rw [← h]; linarith, by norm_num [abs_lt]⟩

example := p3_odgovor (0.34 / 34.08) 0.001 rfl (by norm_num)

/-! ## Primer 4 -/

/-- Saharoza C₁₂H₂₂O₁₁: v formuli je 12 atomov ogljika; delež ogljika je 12·M(C)/M, masa ogljika w·m.
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#p4-obrazec
besedilo: »$w(\mathrm{C}) = \dfrac{12 \cdot M(\mathrm{C})}{M(\mathrm{C_{12}H_{22}O_{11}})}$, nato $m(\mathrm{C}) = w(\mathrm{C}) \cdot m(\text{saharoza})$« -/
theorem p4_obrazec (n MC M m mC : ℝ) (hn : 0 < n) (hM : 0 < M) (hm : m = n * M)
    (hC : mC = (atomi [(1, ([(.C, 12), (.H, 22), (.O, 11)], 0))] .C : ℝ) * n * MC) :
    mC / m = 12 * MC / M ∧ mC = 12 * MC / M * m := by
  have e : atomi [(1, ([(.C, 12), (.H, 22), (.O, 11)], 0))] .C = 12 := by decide
  rw [e] at hC
  have h := masni_delez n 12 MC M m mC (mC / m) hn hM hm (by rw [hC]; norm_num) rfl
  exact ⟨h.2, by rw [← h.2]; exact h.1⟩

example := p4_obrazec 1 12 342 342 144 (by norm_num) (by norm_num) (by norm_num) (by
  rw [show atomi [(1, ([(.C, 12), (.H, 22), (.O, 11)], 0))] .C = 12 by decide]; norm_num)

/-- 12·12,01 = 144,12.
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#p4-ogljik
besedilo: »V molekuli je $12$ atomov ogljika: $12 \cdot 12{,}01 = 144{,}12$.« -/
theorem p4_ogljik : atomi [(1, ([(.C, 12), (.H, 22), (.O, 11)], 0))] .C = 12 ∧ (12 * 12.01 : ℝ) = 144.12 :=
  ⟨by decide, by norm_num⟩

/-- Delež 0,421, masa 4,21 g, približno 4,2 g.
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#p4-rezultat
besedilo: »$w(\mathrm{C}) = \dfrac{144{,}12}{342{,}30} \approx 0{,}421$, torej $m(\mathrm{C}) = 0{,}421 \cdot 10\,\mathrm{g} = 4{,}21\,\mathrm{g}$. V $10\,\mathrm{g}$ sladkorja je okoli $4{,}2\,\mathrm{g}$ ogljika.« -/
theorem p4_rezultat : |(144.12 / 342.30 : ℝ) - 0.421| < 0.0005 ∧ (0.421 * 10 : ℝ) = 4.21 ∧
    |(12 * 12.01 / 342.30 * 10 : ℝ) - 4.21| < 0.005 ∧ |(12 * 12.01 / 342.30 * 10 : ℝ) - 4.2| < 0.05 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> norm_num [abs_lt]

/-! ## Pogoste napake in povzetek -/

/-- Število atomov je sorazmerno (masni delež)/(atomska masa) (O 16, C 12, H 1, N 14, Ca 40, P 31, S 32, Fe 56): največ je vodika, po masi pa kisika
(65 %), ogljik je drugi.
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#najvec-vodika
besedilo: »Po številu atomov je največ vodika, po masi pa kisika ($65\,\%$)« -/
theorem najvec_vodika (m : ℝ) (hm : 0 < m) :
    (odst 65 m / 16 < odst 10 m / 1 ∧ odst 18 m / 12 < odst 10 m / 1 ∧ odst 3 m / 14 < odst 10 m / 1 ∧
      odst 1.5 m / 40 < odst 10 m / 1 ∧ odst 1 m / 31 < odst 10 m / 1 ∧ odst 0.25 m / 32 < odst 10 m / 1 ∧ odst 0.006 m / 56 < odst 10 m / 1) ∧
    (odst 18 m < odst 65 m ∧ odst 10 m < odst 18 m ∧ odst 3 m < odst 10 m) := by
  unfold odst
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩, ?_, ?_, ?_⟩ <;> linarith

example := najvec_vodika 60 (by norm_num)

/-- 16·22 = 352 g je več kot 100 g fižola; prav je 0,16·22 = 3,52.
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#napaka-odstotek
besedilo: »Kdor računa $16 \cdot 22$ namesto $0{,}16 \cdot 22$, dobi $352\,\mathrm{g}$ dušika v $100\,\mathrm{g}$ fižola, kar je nemogoče« -/
theorem napaka_odstotek : (16 * 22 : ℝ) = 352 ∧ (100 : ℝ) < 352 ∧ (0.16 * 22 : ℝ) = 3.52 := by norm_num

/-- Povzetek: O, C, H in N skupaj 96 % mase telesa.
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#povzetek-stirje
besedilo: »O, C, H in N dajo okoli $96\,\%$ mase telesa.« -/
theorem povzetek_stirje (m : ℝ) (hm : 0 < m) : (odst 65 m + odst 18 m + odst 10 m + odst 3 m) / m = 96 / 100 := by
  unfold odst; field_simp; norm_num

example := povzetek_stirje 60 (by norm_num)

/-- Po masi: O, nato C, H, N; v vodi (60 % telesa, 16/18 mase vode je kisik) je več kot polovica kisika.
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#povzetek-vrstni-red
besedilo: »Po masi je največ kisika ($65\,\%$, predvsem v vodi), sledijo ogljik, vodik in dušik.« -/
theorem povzetek_vrstni_red (m : ℝ) (hm : 0 < m) :
    odst 18 m < odst 65 m ∧ odst 10 m < odst 18 m ∧ odst 3 m < odst 10 m ∧ odst 1.5 m < odst 3 m ∧
    odst 65 m / 2 < 16 / 18 * odst 60 m := by
  unfold odst
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> linarith

example := povzetek_vrstni_red 60 (by norm_num)

/-! ## Preveri se -/

/-- Kviz kisik: ogljika (18 %) je v 50 kg 9 kg, blizu 10 kg; kisika je več.
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#k-ogljik
besedilo: »To bi bilo blizu ogljika ($18\,\%$)« -/
theorem k_ogljik : odst 18 50 = 9 ∧ |odst 18 50 - 10| ≤ 1 ∧ 10 < odst 65 50 := by norm_num [odst]

/-- Kviz kisik: ostane 100 − 65 = 35 %, približno tretjina.
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#k-tretjina
besedilo: »okoli tretjine mase odpade na ogljik, vodik, dušik in druge elemente.« -/
theorem k_tretjina (m : ℝ) : m - odst 65 m = odst 35 m ∧ |(35 / 100 : ℝ) - 1 / 3| < 0.02 := by
  refine ⟨by unfold odst; ring, by norm_num [abs_lt]⟩

/-- Kviz kisik: 0,65·50 = 32,5, na desetice 30.
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#k-kisik
besedilo: »Kisika je okoli $65\,\%$: $0{,}65 \cdot 50\,\mathrm{kg} = 32{,}5\,\mathrm{kg}$, torej približno $30\,\mathrm{kg}$.« -/
theorem k_kisik : odst 65 50 = 0.65 * 50 ∧ odst 65 50 = 32.5 ∧ |odst 65 50 - 30| < 5 := by norm_num [odst, abs_lt]

/-- Kviz kosmiči: obrnjen ulomek da na cel gram 57, manj kot 100.
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#k-kosmici-obrnjen
besedilo: »To je $\dfrac{8}{14} \cdot 100$, ulomek je obrnjen. Za več železa potrebuješ več kot $100\,\mathrm{g}$.« -/
theorem k_kosmici_obrnjen : |(8 / 14 * 100 : ℝ) - 57| < 0.5 ∧ (8 / 14 * 100 : ℝ) < 100 ∧ ∀ m : ℝ, 8 / 100 * m = 14 → 100 < m := by
  refine ⟨by norm_num [abs_lt], by norm_num, ?_⟩
  intro m h; linarith

example := k_kosmici_obrnjen.2.2 175 (by norm_num)

/-- Kviz kosmiči: 8·14 = 112 ni prava masa.
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#k-kosmici-zmnozek
besedilo: »To je zmnožek $8 \cdot 14$, ki nima pomena mase kosmičev. Deli potrebo z vsebnostjo na $100\,\mathrm{g}$.« -/
theorem k_kosmici_zmnozek : (8 * 14 : ℝ) = 112 ∧ (8 / 100 * 112 : ℝ) ≠ 14 := by norm_num

/-- Kviz kosmiči: 14·100 = 1400 brez deljenja z 8; z deljenjem 175.
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#k-kosmici-brez
besedilo: »Tu je $14\,\mathrm{mg}$ pomnoženo s $100$ brez deljenja z $8\,\mathrm{mg}$.« -/
theorem k_kosmici_brez : (14 * 100 : ℝ) = 1400 ∧ (1400 / 8 : ℝ) = 175 ∧ (8 / 100 * 1400 : ℝ) ≠ 14 := by norm_num

/-- Kviz kosmiči: pri 8 mg na 100 g je 14 mg natanko v 175 g.
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#k-kosmici
besedilo: »$m = \dfrac{14\,\mathrm{mg}}{8\,\mathrm{mg}} \cdot 100\,\mathrm{g} = 175\,\mathrm{g}$, kar je veliko. Železo zato dobimo iz več živil.« -/
theorem k_kosmici (m : ℝ) : (14 / 8 * 100 : ℝ) = 175 ∧ (8 / 100 * m = 14 ↔ m = 175) := by
  refine ⟨by norm_num, ?_⟩
  constructor <;> intro h <;> linarith

/-- Kviz zrezek: s +2 na +3 naraste za 1, zato je oddan en elektron (ohranitev naboja).
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#k-zrezek
besedilo: »Oksidacijsko število železa naraste s $+2$ na $+3$, torej je to oksidacija.« -/
theorem k_zrezek (n : ℕ) : naboj [(1, ([(.Fe, 1)], 2))] = naboj [(1, ([(.Fe, 1)], 3)), (n, ([], -1))] ↔ n = 1 := by
  simp [naboj]; omega

/-- Kviz sečnina: z enim dušikom dobiš 23,3 %; v CO(NH₂)₂ sta dva.
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#k-secnina-en
besedilo: »V molekuli sečnine sta dva atoma dušika: v števec spada $2 \cdot 14$.« -/
theorem k_secnina_en : atomi [(1, ([(.C, 1), (.O, 1), (.N, 2), (.H, 4)], 0))] .N = 2 ∧ |(14 / 60 * 100 : ℝ) - 23.3| < 0.05 :=
  ⟨by decide, by norm_num [abs_lt]⟩

/-- Kviz sečnina: M = 60, delež dušika 28/60, na tri decimalke 0,467, 46,7 %.
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#k-secnina
besedilo: »$M = 12 + 16 + 2 \cdot (14 + 2 \cdot 1) = 60\,\mathrm{g/mol}$, $w(\mathrm{N}) = \dfrac{2 \cdot 14}{60} \approx 0{,}467 = 46{,}7\,\%$.« -/
theorem k_secnina : (12 + 16 + 2 * (14 + 2 * 1) : ℝ) = 60 ∧ |(2 * 14 / 60 : ℝ) - 0.467| < 0.0005 ∧
    |(2 * 14 / 60 * 100 : ℝ) - 46.7| < 0.05 := by
  refine ⟨?_, ?_, ?_⟩ <;> norm_num [abs_lt]

/-- Kviz tableta: obrnjen ulomek da 1250 mg, kar je več od cele tablete.
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#k-tableta-obrnjen
besedilo: »Ulomek si obrnil. Kalcij je le del $\mathrm{CaCO_3}$, zato mora biti njegova masa manjša od $500\,\mathrm{mg}$.« -/
theorem k_tableta_obrnjen : (500 * (100 / 40) : ℝ) = 1250 ∧ (500 : ℝ) < 1250 ∧ (500 * (40 / 100) : ℝ) < 500 := by norm_num

/-- Kviz tableta: kalcija je 40 % mase.
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#k-tableta-delez
besedilo: »Kalcij je le $40\,\%$ njegove mase.« -/
theorem k_tableta_delez (n : ℝ) (hn : 0 < n) : 1 * n * 40 / (n * 100) = 40 / 100 := by field_simp

example := k_tableta_delez 1 (by norm_num)

/-- Kviz tableta: n mol CaCO₃ (500 mg) vsebuje n mol Ca, torej 500·40/100 = 200 mg.
trditev: KEM-SS-2/elementi-v-bioloskih-sistemih#k-tableta
besedilo: »En mol $\mathrm{CaCO_3}$ vsebuje en mol kalcija: $m(\mathrm{Ca}) = 500\,\mathrm{mg} \cdot \dfrac{40}{100} = 200\,\mathrm{mg}$.« -/
theorem k_tableta (n mCa : ℝ) (h : 500 = n * 100) (hC : mCa = 1 * n * 40) : mCa = 500 * (40 / 100) ∧ mCa = 200 := by
  constructor <;> linarith

example := k_tableta 5 200 (by norm_num) (by norm_num)

end Evklid.Lekcije.KEM_SS_2.ElementiVBioloskihSistemih
