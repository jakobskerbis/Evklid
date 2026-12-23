/-
vir: content/lessons/KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu.md
sha256: 369e2f9d7fe151920be3c6c8194361df83dcf7d21f17850b05e1164e27cb0836
Model: mase, množine, koncentracije so realna števila v enotah lekcije (g, mol, L, mol/L); enote so izpuščene. pOH = −log₁₀[OH⁻],
pH = 14 − pOH (ionski produkt vode pri 25 °C je predpostavka lekcije), kislina pH = −log₁₀[H₃O⁺]; oksid v celoti preide v hidroksid
ali kislino, ta pa v ione. Število nastalih enot hidroksida sledi iz ohranitve atomov kovine. Tabela 3. periode je podatek
lekcije (`Tab`); trendi v periodi in skupini so za kalij in kalcij predpostavka (polmer r(perioda, skupina) pada v desno in raste
navzdol), v tabeli pa so preverjeni. Približki so dokazani z mejami, ki ustrezajo zapisanim mestom (tudi pri »=«: 1,40; 12,60).
Ni v Leanu: lastnosti kovin, nekovin in polkovin; kateri oksidi so kisli, bazični ali amfoterni in da reakcije potečejo (izkustvo);
razlaga trendov z nabojem jedra, senčenjem in podlupinami; nasvet za vrt in akvarij; aluminijasta posoda; analogija s tržnico;
simulacija, risbe, vprašanja nalog in razdelek s simboli.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.KEM_SS_2.LastnostiElementovVPeriodnemSistemu

open Real

/-! ## Model -/

/-- Elementi iz lekcije. -/
inductive El | H | C | O | S | Li | Na | Mg | Al | Ca | Cl
  deriving DecidableEq

/-- Število atomov elementa e na eni strani enačbe: seznam (koeficient, formula). -/
def atomi (stran : List (ℕ × List (El × ℕ))) (e : El) : ℕ :=
  (stran.map fun p => p.1 * ((p.2.filter fun q => q.1 = e).map Prod.snd).sum).sum

/-- pOH = −log₁₀[OH⁻]. -/
noncomputable def pOH (c : ℝ) : ℝ := -logb 10 c

/-- pH bazične raztopine z dano [OH⁻] pri 25 °C. -/
noncomputable def pHb (c : ℝ) : ℝ := 14 - pOH c

/-- pH kisle raztopine z dano [H₃O⁺]. -/
noncomputable def pHk (c : ℝ) : ℝ := -logb 10 c

/-- 0,3 < log₁₀ 2 < 0,3011 (iz 10³ < 2¹⁰ in 2⁹³ < 10²⁸).
pomozno -/
theorem log2_meje : 0.3 < logb 10 2 ∧ logb 10 2 < 0.3011 := by
  have h10 : logb (10 : ℝ) 10 = 1 := Real.logb_self_eq_one (by norm_num)
  constructor
  · have h := Real.logb_lt_logb (b := 10) (by norm_num) (by norm_num : (0 : ℝ) < 10 ^ 3) (by norm_num : (10 : ℝ) ^ 3 < 2 ^ 10)
    rw [Real.logb_pow, Real.logb_pow, h10] at h
    push_cast at h; linarith
  · have h := Real.logb_lt_logb (b := 10) (by norm_num) (by norm_num : (0 : ℝ) < 2 ^ 93) (by norm_num : (2 : ℝ) ^ 93 < 10 ^ 28)
    rw [Real.logb_pow, Real.logb_pow, h10] at h
    push_cast at h; linarith

/-- Logaritem cele potence.
pomozno -/
theorem logb_cela (x : ℝ) (n : ℤ) : logb 10 (x ^ n) = n * logb 10 x := by
  rw [Real.logb, Real.log_zpow, Real.logb, mul_div_assoc]

/-- pOH koncentracije 2ᵃ·10⁻ᵇ je b − a·log₁₀ 2.
pomozno -/
theorem pOH_potenca (a b : ℤ) : pOH (2 ^ a / 10 ^ b) = b - a * logb 10 2 := by
  unfold pOH
  rw [Real.logb_div (by positivity) (by positivity), logb_cela, logb_cela, Real.logb_self_eq_one (by norm_num)]
  ring

/-- pomozno -/
theorem pOH_001 : pOH 0.01 = 2 := by
  have h := pOH_potenca 0 2
  rw [show ((2 : ℝ) ^ (0 : ℤ) / 10 ^ (2 : ℤ)) = 0.01 by norm_num] at h
  rw [h]; norm_num

/-- pomozno -/
theorem pOH_002 : pOH 0.02 = 2 - logb 10 2 := by
  have h := pOH_potenca 1 2
  rw [show ((2 : ℝ) ^ (1 : ℤ) / 10 ^ (2 : ℤ)) = 0.02 by norm_num] at h
  rw [h]; push_cast; ring

/-- pomozno -/
theorem pOH_0002 : pOH 0.002 = 3 - logb 10 2 := by
  have h := pOH_potenca 1 3
  rw [show ((2 : ℝ) ^ (1 : ℤ) / 10 ^ (3 : ℤ)) = 0.002 by norm_num] at h
  rw [h]; push_cast; ring

/-- pomozno -/
theorem pOH_004 : pOH 0.04 = 2 - 2 * logb 10 2 := by
  have h := pOH_potenca 2 2
  rw [show ((2 : ℝ) ^ (2 : ℤ) / 10 ^ (2 : ℤ)) = 0.04 by norm_num] at h
  rw [h]; push_cast; ring

/-- pomozno -/
theorem pOH_0005 : pOH 0.005 = 2 + logb 10 2 := by
  have h := pOH_potenca (-1) 2
  rw [show ((2 : ℝ) ^ (-1 : ℤ) / 10 ^ (2 : ℤ)) = 0.005 by norm_num] at h
  rw [h]; push_cast; ring

/-! ## Enačbe reakcij: ohranitev atomov -/

/-- CaO + H₂O → Ca(OH)₂.
trditev: KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu#cao
besedilo: »$$\mathrm{CaO + H_2O \rightarrow Ca(OH)_2}$$« -/
theorem cao : ∀ e, atomi [(1, [(.Ca, 1), (.O, 1)]), (1, [(.H, 2), (.O, 1)])] e = atomi [(1, [(.Ca, 1), (.O, 2), (.H, 2)])] e := by
  intro e; cases e <;> decide

/-- SO₂ + H₂O → H₂SO₃.
trditev: KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu#so2
besedilo: »$$\mathrm{SO_2 + H_2O \rightarrow H_2SO_3}$$« -/
theorem so2 : ∀ e, atomi [(1, [(.S, 1), (.O, 2)]), (1, [(.H, 2), (.O, 1)])] e = atomi [(1, [(.H, 2), (.S, 1), (.O, 3)])] e := by
  intro e; cases e <;> decide

/-- Na₂O + H₂O → 2 NaOH.
trditev: KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu#na2o
besedilo: »$\mathrm{Na_2O + H_2O \rightarrow 2\,NaOH}$.« -/
theorem na2o : ∀ e, atomi [(1, [(.Na, 2), (.O, 1)]), (1, [(.H, 2), (.O, 1)])] e = atomi [(2, [(.Na, 1), (.O, 1), (.H, 1)])] e := by
  intro e; cases e <;> decide

/-- SO₃ + H₂O → H₂SO₄.
trditev: KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu#so3
besedilo: »$\mathrm{SO_3 + H_2O \rightarrow H_2SO_4}$.« -/
theorem so3 : ∀ e, atomi [(1, [(.S, 1), (.O, 3)]), (1, [(.H, 2), (.O, 1)])] e = atomi [(1, [(.H, 2), (.S, 1), (.O, 4)])] e := by
  intro e; cases e <;> decide

/-- Al₂O₃ + 6 HCl → 2 AlCl₃ + 3 H₂O.
trditev: KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu#al2o3-hcl
besedilo: »$$\mathrm{Al_2O_3 + 6\,HCl \rightarrow 2\,AlCl_3 + 3\,H_2O}$$« -/
theorem al2o3_hcl : ∀ e, atomi [(1, [(.Al, 2), (.O, 3)]), (6, [(.H, 1), (.Cl, 1)])] e =
    atomi [(2, [(.Al, 1), (.Cl, 3)]), (3, [(.H, 2), (.O, 1)])] e := by
  intro e; cases e <;> decide

/-- Al₂O₃ + 2 NaOH + 3 H₂O → 2 Na[Al(OH)₄].
trditev: KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu#al2o3-naoh
besedilo: »$$\mathrm{Al_2O_3 + 2\,NaOH + 3\,H_2O \rightarrow 2\,Na[Al(OH)_4]}$$« -/
theorem al2o3_naoh : ∀ e, atomi [(1, [(.Al, 2), (.O, 3)]), (2, [(.Na, 1), (.O, 1), (.H, 1)]), (3, [(.H, 2), (.O, 1)])] e =
    atomi [(2, [(.Na, 1), (.Al, 1), (.O, 4), (.H, 4)])] e := by
  intro e; cases e <;> decide

/-- MgO + H₂O → Mg(OH)₂.
trditev: KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu#mgo
besedilo: »$\mathrm{MgO + H_2O \rightarrow Mg(OH)_2}$« -/
theorem mgo : ∀ e, atomi [(1, [(.Mg, 1), (.O, 1)]), (1, [(.H, 2), (.O, 1)])] e = atomi [(1, [(.Mg, 1), (.O, 2), (.H, 2)])] e := by
  intro e; cases e <;> decide

/-- CO₂ + H₂O ⇌ H₂CO₃.
trditev: KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu#co2
besedilo: »$\mathrm{CO_2 + H_2O \rightleftharpoons H_2CO_3}$« -/
theorem co2 : ∀ e, atomi [(1, [(.C, 1), (.O, 2)]), (1, [(.H, 2), (.O, 1)])] e = atomi [(1, [(.H, 2), (.C, 1), (.O, 3)])] e := by
  intro e; cases e <;> decide

/-! ## Trendi -/

/-- Vrstica tabele 3. periode: polmer (pm), 1. ionizacijska energija (kJ/mol), elektronegativnost (v desetinkah). -/
structure Tab where
  /-- polmer -/
  r : ℕ
  /-- ionizacijska energija -/
  ie : ℕ
  /-- elektronegativnost · 10 -/
  en : ℕ

/-- Tabela 3. periode: Na, Mg, Al, Si, P, S, Cl. -/
def tab : Fin 7 → Tab :=
  ![⟨186, 496, 9⟩, ⟨160, 738, 13⟩, ⟨143, 578, 16⟩, ⟨117, 787, 19⟩, ⟨110, 1012, 22⟩, ⟨104, 1000, 26⟩, ⟨99, 1251, 32⟩]

/-- V tabeli polmer od Na do Cl strogo pada, elektronegativnost strogo raste, ionizacijska energija pa raste z izjemama (Al, S).
trditev: KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu#perioda
besedilo: »V periodi od leve proti desni polmer pada, ionizacijska energija in elektronegativnost pa (z manjšimi izjemami) naraščata.« -/
theorem perioda : (∀ i j, i < j → (tab j).r < (tab i).r) ∧ (∀ i j, i < j → (tab i).en < (tab j).en) ∧
    (∀ i j, i < j → ((tab i).ie < (tab j).ie ∨ (i = 1 ∧ j = 2) ∨ (i = 4 ∧ j = 5))) := by
  decide

example := perioda.1 0 1 (by decide)

/-- Natanko dve izjemi: Al (578) pod Mg (738) in S (1000) pod P (1012).
trditev: KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu#izjemi
besedilo: »Tabela ionizacijskih energij ima dve izjemi: aluminij ($578\,\text{kJ/mol}$) je pod magnezijem ($738\,\text{kJ/mol}$), žveplo ($1000\,\text{kJ/mol}$) pod fosforjem ($1012\,\text{kJ/mol}$)« -/
theorem izjemi : (∀ i j, i < j → ((tab j).ie ≤ (tab i).ie ↔ (i = 1 ∧ j = 2) ∨ (i = 4 ∧ j = 5))) ∧
    (tab 2).ie = 578 ∧ (tab 1).ie = 738 ∧ (tab 5).ie = 1000 ∧ (tab 4).ie = 1012 := by
  decide

example := izjemi.1 1 2 (by decide)

/-- pomozno -/
theorem zgled_pada (p : ℕ) : StrictAnti fun s : ℕ => (p : ℝ) - s := by
  intro a b h
  have : (a : ℝ) < b := by exact_mod_cast h
  simp only; linarith

/-- pomozno -/
theorem zgled_raste (s : ℕ) : StrictMono fun p : ℕ => (p : ℝ) - s := by
  intro a b h
  have : (a : ℝ) < b := by exact_mod_cast h
  simp only; linarith

/-- Polmer r(perioda, skupina) v periodi v desno pada, v skupini navzdol raste: Ca (4, 2) je večji od S (3, 16).
trditev: KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu#ca-s
besedilo: »Kalcij. Oba trenda kažeta isto: kalcij je bolj levo (v periodi so atomi na levi večji) in nižje (ima štiri lupine, žveplo tri)« -/
theorem ca_s (r : ℕ → ℕ → ℝ) (hp : ∀ p, StrictAnti (r p)) (hs : ∀ s, StrictMono fun p => r p s) : r 3 16 < r 4 2 :=
  ((hp 3) (by norm_num : 2 < 16)).trans ((hs 2) (by norm_num : 3 < 4))

example := ca_s (fun p s => (p : ℝ) - s) zgled_pada zgled_raste

/-- Na (3, 1) in Mg (3, 2) sta v isti periodi; Mg je manjši (tudi po tabeli: 160 < 186).
trditev: KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu#p1-mg-na
besedilo: »Na in Mg sta v isti periodi, Mg je desno, zato je manjši: $r(\mathrm{Mg}) < r(\mathrm{Na})$.« -/
theorem p1_mg_na (r : ℕ → ℕ → ℝ) (hp : ∀ p, StrictAnti (r p)) : r 3 2 < r 3 1 ∧ (tab 1).r < (tab 0).r :=
  ⟨(hp 3) (by norm_num), by decide⟩

example := p1_mg_na (fun p s => (p : ℝ) - s) zgled_pada

/-- Na (3, 1) in K (4, 1) sta v isti skupini; K je večji.
trditev: KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu#p1-na-k
besedilo: »Na in K sta v isti skupini, K je nižje in ima lupino več, zato je večji: $r(\mathrm{Na}) < r(\mathrm{K})$.« -/
theorem p1_na_k (r : ℕ → ℕ → ℝ) (hs : ∀ s, StrictMono fun p => r p s) : r 3 1 < r 4 1 := (hs 1) (by norm_num : 3 < 4)

example := p1_na_k (fun p s => (p : ℝ) - s) zgled_raste

/-- Vrstni red polmerov Mg < Na < K iz obeh trendov.
trditev: KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu#p1-vrstni-red
besedilo: »Vrstni red: $r(\mathrm{Mg}) < r(\mathrm{Na}) < r(\mathrm{K})$.« -/
theorem p1_vrstni_red (r : ℕ → ℕ → ℝ) (hp : ∀ p, StrictAnti (r p)) (hs : ∀ s, StrictMono fun p => r p s) :
    r 3 2 < r 3 1 ∧ r 3 1 < r 4 1 := ⟨(p1_mg_na r hp).1, p1_na_k r hs⟩

example := p1_vrstni_red (fun p s => (p : ℝ) - s) zgled_pada zgled_raste

/-- Odgovor: polmer Mg < Na < K; ionizacijska energija (trenda ravno obratna) je najmanjša pri kaliju.
trditev: KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu#p1-odgovor
besedilo: »Odgovor: polmer narašča v vrstnem redu Mg, Na, K; elektron najlažje odda kalij.« -/
theorem p1_odgovor (r I : ℕ → ℕ → ℝ) (hp : ∀ p, StrictAnti (r p)) (hs : ∀ s, StrictMono fun p => r p s)
    (hIp : ∀ p, StrictMono (I p)) (hIs : ∀ s, StrictAnti fun p => I p s) :
    (r 3 2 < r 3 1 ∧ r 3 1 < r 4 1) ∧ I 4 1 < I 3 1 ∧ I 4 1 < I 3 2 := by
  have h1 : I 4 1 < I 3 1 := (hIs 1) (by norm_num : 3 < 4)
  have h2 : I 3 1 < I 3 2 := (hIp 3) (by norm_num)
  exact ⟨p1_vrstni_red r hp hs, h1, h1.trans h2⟩

example := p1_odgovor (fun p s => (p : ℝ) - s) (fun p s => (s : ℝ) - p) zgled_pada zgled_raste zgled_raste zgled_pada

/-- MnO in Mn₂O₇ (O −2, vsota 0): mangan ima +2 (II) in +7 (VII).
trditev: KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu#mangan
besedilo: »manganov(VII) oksid $\mathrm{Mn_2O_7}$« -/
theorem mangan (x y : ℚ) : (x + (-2) = 0 ↔ x = 2) ∧ (2 * y + 7 * (-2) = 0 ↔ y = 7) := by
  constructor <;> constructor <;> intro h <;> linarith

/-! ## Primer 3: CaO -/

/-- Raztopina baze: n = m/M molov oksida v prostornini V, iz vsake enote k ionov OH⁻: [OH⁻] = k·m/(M·V).
trditev: KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu#povzetek-ph
besedilo: »pH raztopine bazičnega oksida: $n = \dfrac{m}{M}$, upoštevaj število ionov $\mathrm{OH^-}$, nato $\mathrm{pOH}$ in $\mathrm{pH} = 14 - \mathrm{pOH}$.« -/
theorem povzetek_ph (m M n V k c OH : ℝ) (hM : 0 < M) (hm : m = n * M) (hc : c = n / V) (hOH : OH = k * c) :
    n = m / M ∧ OH = k * (m / M) / V ∧ pHb OH = 14 - pOH (k * (m / M) / V) := by
  have h : n = m / M := by rw [hm]; field_simp
  have h2 : OH = k * (m / M) / V := by rw [hOH, hc, h]; ring
  exact ⟨h, h2, by rw [pHb, h2]⟩

example := povzetek_ph 0.28 56 0.005 1 2 0.005 0.01 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Ca(OH)₂ → Ca²⁺ + 2 OH⁻: iz nevtralnosti raztopine (2·[Ca²⁺] = [OH⁻]) in [Ca²⁺] = c sledi [OH⁻] = 2c.
trditev: KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu#p3-obrazec
besedilo: »$n = \dfrac{m}{M}$, $c = \dfrac{n}{V}$; za $\mathrm{Ca(OH)_2}$ velja $[\mathrm{OH^-}] = 2c$« -/
theorem p3_obrazec (m M n V c Ca OH : ℝ) (hM : 0 < M) (hm : m = n * M) (hc : c * V = n) (hV : 0 < V) (hCa : Ca = c)
    (hq : 2 * Ca - OH = 0) : n = m / M ∧ c = n / V ∧ OH = 2 * c := by
  refine ⟨by rw [hm]; field_simp, by rw [← hc]; field_simp, by linarith⟩

example := p3_obrazec 0.28 56 0.005 1 0.005 0.005 0.01 (by norm_num) (by norm_num) (by norm_num) (by norm_num) rfl (by norm_num)

/-- n = 0,28/56 = 0,005.
trditev: KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu#p3-mnozina
besedilo: »Množina oksida: $n = \dfrac{0{,}28\,\text{g}}{56\,\text{g/mol}} = 0{,}005\,\text{mol}$.« -/
theorem p3_mnozina (n : ℝ) (h : 0.28 = n * 56) : n = 0.28 / 56 ∧ n = 0.005 := by constructor <;> linarith

example := p3_mnozina 0.005 (by norm_num)

/-- Ohranitev kalcija: x mol CaO da x mol Ca(OH)₂; c = 0,005/1,0.
trditev: KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu#p3-koncentracija
besedilo: »Iz enačbe $\mathrm{CaO + H_2O \rightarrow Ca(OH)_2}$ sledi, da nastane enaka množina hidroksida, $0{,}005\,\text{mol}$, v $1{,}0\,\text{L}$: $c = 0{,}005\,\text{mol/L}$.« -/
theorem p3_koncentracija (x y c : ℝ) (hCa : 1 * x = 1 * y) (hx : x = 0.005) (hc : c = y / 1.0) : y = 0.005 ∧ c = 0.005 := by
  have h : y = 0.005 := by linarith
  exact ⟨h, by rw [hc, h]; norm_num⟩

example := p3_koncentracija 0.005 0.005 0.005 rfl rfl (by norm_num)

/-- Ca(OH)₂ ima dve skupini OH; [OH⁻] = 2·0,005 = 0,01.
trditev: KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu#p3-oh
besedilo: »Vsaka formulska enota $\mathrm{Ca(OH)_2}$ da dva iona $\mathrm{OH^-}$: $[\mathrm{OH^-}] = 2 \cdot 0{,}005 = 0{,}01\,\text{mol/L}$.« -/
theorem p3_oh (Ca OH : ℝ) (hq : 2 * Ca - 1 * OH = 0) (hc : Ca = 0.005) : OH = 2 * 0.005 ∧ OH = 0.01 := by
  constructor <;> linarith

example := p3_oh 0.005 0.01 (by norm_num) rfl

/-- pOH = −log 0,01 = 2, ker je 0,01 = 10⁻².
trditev: KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu#p3-poh
besedilo: »$\mathrm{pOH} = -\log 0{,}01 = 2$, ker je $0{,}01 = 10^{-2}$.« -/
theorem p3_poh : pOH 0.01 = 2 ∧ (0.01 : ℝ) = 10 ^ (-2 : ℤ) := ⟨pOH_001, by norm_num⟩

/-- pH = 14 − 2 = 12.
trditev: KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu#p3-ph
besedilo: »$\mathrm{pH} = 14 - 2 = 12$.« -/
theorem p3_ph : pHb 0.01 = 14 - 2 ∧ pHb 0.01 = 12 := by rw [pHb, pOH_001]; norm_num

/-- Odgovor: 0,28 g CaO (M = 56) v 1,0 L da pH 12, kar je nad 7.
trditev: KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu#p3-odgovor
besedilo: »raztopina ima pH $12$« -/
theorem p3_odgovor : pHb (2 * (0.28 / 56) / 1.0) = 12 ∧ (7 : ℝ) < 12 := by
  rw [show (2 * (0.28 / 56) / 1.0 : ℝ) = 0.01 by norm_num]; exact ⟨p3_ph.2, by norm_num⟩

/-! ## Primer 4: Na₂O -/

/-- Enačba je urejena; n = m/M, c = n/V, pH = 14 − pOH.
trditev: KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu#p4-obrazec
besedilo: »$\mathrm{Na_2O + H_2O \rightarrow 2\,NaOH}$; $n = \dfrac{m}{M}$, $c = \dfrac{n}{V}$, $\mathrm{pOH} = -\log[\mathrm{OH^-}]$, $\mathrm{pH} = 14 - \mathrm{pOH}$« -/
theorem p4_obrazec (m M n V x OH : ℝ) (hM : 0 < M) (hV : 0 < V) (hm : m = n * M) (hNa : 2 * n = 1 * x) (hOH : OH * V = x) :
    n = m / M ∧ x = 2 * n ∧ OH = x / V ∧ pHb OH = 14 - -logb 10 OH ∧
    ∀ e, atomi [(1, [(.Na, 2), (.O, 1)]), (1, [(.H, 2), (.O, 1)])] e = atomi [(2, [(.Na, 1), (.O, 1), (.H, 1)])] e :=
  ⟨by rw [hm]; field_simp, by linarith, by rw [← hOH]; field_simp, rfl, na2o⟩

example := p4_obrazec 0.124 62 0.002 2 0.004 0.002 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- n = 0,124/62 = 0,002.
trditev: KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu#p4-mnozina
besedilo: »$n = \dfrac{0{,}124\,\text{g}}{62\,\text{g/mol}} = 0{,}002\,\text{mol}$ oksida.« -/
theorem p4_mnozina (n : ℝ) (h : 0.124 = n * 62) : n = 0.124 / 62 ∧ n = 0.002 := by constructor <;> linarith

example := p4_mnozina 0.002 (by norm_num)

/-- Ohranitev natrija: iz x mol Na₂O nastane y = 2x mol NaOH; 2·0,002 = 0,004.
trditev: KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu#p4-naoh
besedilo: »Iz ene formulske enote $\mathrm{Na_2O}$ nastaneta dve $\mathrm{NaOH}$: $2 \cdot 0{,}002 = 0{,}004\,\text{mol}$.« -/
theorem p4_naoh (x y : ℝ) (hNa : 2 * x = 1 * y) (hx : x = 0.002) : y = 2 * 0.002 ∧ y = 0.004 := by constructor <;> linarith

example := p4_naoh 0.002 0.004 (by norm_num) rfl

/-- [OH⁻] = 0,004/2,0 = 0,002.
trditev: KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu#p4-oh
besedilo: »$[\mathrm{OH^-}] = \dfrac{0{,}004\,\text{mol}}{2{,}0\,\text{L}} = 0{,}002\,\text{mol/L}$.« -/
theorem p4_oh (OH : ℝ) (h : OH * 2.0 = 0.004) : OH = 0.004 / 2.0 ∧ OH = 0.002 := by constructor <;> linarith

example := p4_oh 0.002 (by norm_num)

/-- pOH ≈ 2,70, pH na dve decimalki 11,30.
trditev: KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu#p4-ph
besedilo: »$\mathrm{pOH} = -\log 0{,}002 \approx 2{,}70$, zato $\mathrm{pH} = 14 - 2{,}70 = 11{,}30$.« -/
theorem p4_ph : |pOH 0.002 - 2.70| < 0.005 ∧ (14 - 2.70 : ℝ) = 11.30 ∧ |pHb (2 * (0.124 / 62) / 2.0) - 11.30| < 0.005 := by
  rw [show (2 * (0.124 / 62) / 2.0 : ℝ) = 0.002 by norm_num, pHb, pOH_0002]
  obtain ⟨h1, h2⟩ := log2_meje
  refine ⟨?_, by norm_num, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith

/-- Pogosta napaka: brez faktorja 2 je [OH⁻] dvakrat premajhna, pH pa za log 2 prenizek.
trditev: KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu#napaka-na2o
besedilo: »Formula ima dva atoma natrija, zato iz ene formulske enote nastaneta dve $\mathrm{NaOH}$. Kdor to pozabi, dobi dvakrat premajhno koncentracijo $\mathrm{OH^-}$.« -/
theorem napaka_na2o (n y V : ℝ) (hn : 0 < n) (hV : 0 < V) (hNa : 2 * n = 1 * y) :
    atomi [(1, [(.Na, 2), (.O, 1)])] .Na = 2 ∧ y = 2 * n ∧ n / V = y / V / 2 ∧ pHb (y / V) = pHb (n / V) + logb 10 2 := by
  have h : y = 2 * n := by linarith
  refine ⟨by decide, h, by rw [h]; ring, ?_⟩
  unfold pHb pOH
  rw [h, mul_div_assoc, Real.logb_mul (by norm_num) (by positivity)]; ring

example := napaka_na2o 1 2 1 (by norm_num) (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Kviz CaO: z [OH⁻] = 0,01 dobiš pH 12; pravilna je 2·0,56/56 = 0,02.
trditev: KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu#k-cao-12
besedilo: »Tako dobiš, če vzameš $[\mathrm{OH^-}] = 0{,}01\,\text{mol/L}$. $\mathrm{Ca(OH)_2}$ da dva iona $\mathrm{OH^-}$, zato je $[\mathrm{OH^-}] = 0{,}02\,\text{mol/L}$.« -/
theorem k_cao_12 : pHb 0.01 = 12 ∧ (2 * (0.56 / 56) / 1.0 : ℝ) = 0.02 ∧ pHb 0.02 ≠ 12 := by
  refine ⟨p3_ph.2, by norm_num, ?_⟩
  rw [pHb, pOH_002]; have := log2_meje.1
  intro h; linarith

/-- Kviz CaO: 1,70 je pOH, pH = 14 − pOH.
trditev: KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu#k-cao-poh
besedilo: »To je pOH. Pri bazi moraš še izračunati $\mathrm{pH} = 14 - \mathrm{pOH}$.« -/
theorem k_cao_poh : |pOH 0.02 - 1.70| < 0.005 ∧ pHb 0.02 = 14 - pOH 0.02 ∧ pHb 0.02 ≠ pOH 0.02 := by
  obtain ⟨h1, h2⟩ := log2_meje
  unfold pHb; rw [pOH_002]
  refine ⟨by rw [abs_lt]; constructor <;> linarith, rfl, ?_⟩
  intro h; linarith

/-- Kviz CaO: 2,00 je pOH pri [OH⁻] = 0,01; za bazično raztopino ([OH⁻] > 10⁻⁷) je pH vedno nad 7.
trditev: KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu#k-cao-2
besedilo: »To je pOH brez faktorja $2$ in brez odštevanja od $14$; bazična raztopina ne more imeti pH pod $7$.« -/
theorem k_cao_2 : pOH 0.01 = 2.00 ∧ ∀ c : ℝ, 10 ^ (-7 : ℤ) < c → 7 < pHb c := by
  refine ⟨by rw [pOH_001]; norm_num, ?_⟩
  intro c hc
  have h := Real.logb_lt_logb (b := 10) (by norm_num) (by positivity) hc
  rw [logb_cela, Real.logb_self_eq_one (by norm_num)] at h
  push_cast at h
  unfold pHb pOH; linarith

example := k_cao_2.2 0.01 (by norm_num)

/-- Kviz CaO: n = 0,01, [OH⁻] = 0,02, pOH ≈ 1,70, pH ≈ 12,30.
trditev: KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu#k-cao
besedilo: »$n = 0{,}01\,\text{mol}$, $[\mathrm{OH^-}] = 0{,}02\,\text{mol/L}$, $\mathrm{pOH} \approx 1{,}70$, $\mathrm{pH} \approx 12{,}30$.« -/
theorem k_cao : (0.56 / 56 : ℝ) = 0.01 ∧ (2 * 0.01 / 1.0 : ℝ) = 0.02 ∧ |pOH 0.02 - 1.70| < 0.005 ∧ |pHb 0.02 - 12.30| < 0.005 := by
  obtain ⟨h1, h2⟩ := log2_meje
  unfold pHb; rw [pOH_002]
  refine ⟨by norm_num, by norm_num, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith

/-- Kviz Luka: 0,31/62 = 0,005.
trditev: KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu#k-luka-1
besedilo: »$\dfrac{0{,}31}{62} = 0{,}005$, ta korak je pravilen.« -/
theorem k_luka_1 : (0.31 / 62 : ℝ) = 0.005 := by norm_num

/-- Kviz Luka: pOH iz (napačne) 0,005 je res ≈ 2,30.
trditev: KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu#k-luka-3
besedilo: »Korak (3) je pravilno izračunan iz koraka (2); napaka se je zgodila že prej.« -/
theorem k_luka_3 : |pOH 0.005 - 2.30| < 0.005 ∧ pOH 0.005 ≠ pOH 0.01 := by
  obtain ⟨h1, h2⟩ := log2_meje
  rw [pOH_0005, pOH_001]
  refine ⟨by rw [abs_lt]; constructor <;> linarith, ?_⟩
  intro h; linarith

/-- Kviz Luka: 14 − 2,30 = 11,70.
trditev: KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu#k-luka-4
besedilo: »$14 - 2{,}30 = 11{,}70$ je pravilno odštevanje; napačen je podatek, ki ga Luka nosi naprej.« -/
theorem k_luka_4 : (14 - 2.30 : ℝ) = 11.70 ∧ pHb 0.01 ≠ 11.70 := by
  rw [p3_ph.2]; norm_num

/-- Kviz Luka: iz 0,005 mol Na₂O nastane 0,01 mol NaOH; pOH = 2, pH = 12.
trditev: KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu#k-luka
besedilo: »Iz enega $\mathrm{Na_2O}$ nastaneta dva $\mathrm{NaOH}$, torej $0{,}01\,\text{mol}$. Potem je $\mathrm{pOH} = 2$ in $\mathrm{pH} = 12$.« -/
theorem k_luka (x y : ℝ) (hx : x = 0.31 / 62) (hNa : 2 * x = 1 * y) : y = 0.01 ∧ pOH (y / 1.0) = 2 ∧ pHb (y / 1.0) = 12 := by
  have h : y = 0.01 := by rw [hx] at hNa; linarith
  rw [h, show (0.01 / 1.0 : ℝ) = 0.01 by norm_num]
  exact ⟨rfl, pOH_001, p3_ph.2⟩

example := k_luka (0.31 / 62) 0.01 rfl (by norm_num)

/-- Kviz SO₃: z enim protonom bi bil pH ≈ 2,30; z dvema je [H₃O⁺] = 0,010.
trditev: KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu#k-so3-en
besedilo: »Žveplova kislina odda dva protona: $[\mathrm{H_3O^+}] = 2 \cdot 0{,}0050 = 0{,}010\,\text{mol/L}$.« -/
theorem k_so3_en : atomi [(1, [(.H, 2), (.S, 1), (.O, 4)])] .H = 2 ∧ (2 * 0.0050 : ℝ) = 0.010 ∧ |pHk 0.0050 - 2.30| < 0.005 := by
  obtain ⟨h1, h2⟩ := log2_meje
  refine ⟨by decide, by norm_num, ?_⟩
  have h : pHk 0.0050 = 2 + logb 10 2 := by rw [← pOH_0005, pHk, pOH]; norm_num
  rw [h, abs_lt]; constructor <;> linarith

/-- Kviz SO₃: urejena enačba, [H₃O⁺] = 0,010, pH = 2,00.
trditev: KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu#k-so3
besedilo: »$\mathrm{SO_3 + H_2O \rightarrow H_2SO_4}$, $[\mathrm{H_3O^+}] = 2 \cdot 0{,}0050\,\text{mol/L} = 0{,}010\,\text{mol/L}$, $\mathrm{pH} = -\log 0{,}010 = 2{,}00$.« -/
theorem k_so3 : (∀ e, atomi [(1, [(.S, 1), (.O, 3)]), (1, [(.H, 2), (.O, 1)])] e = atomi [(1, [(.H, 2), (.S, 1), (.O, 4)])] e) ∧
    (2 * 0.0050 : ℝ) = 0.010 ∧ pHk (2 * 0.0050) = 2.00 := by
  refine ⟨so3, by norm_num, ?_⟩
  rw [show (2 * 0.0050 : ℝ) = 0.01 by norm_num, show pHk 0.01 = pOH 0.01 from rfl, pOH_001]; norm_num

/-- Kviz Li₂O: ena od napak (brez faktorja 2 ali V = 1 L) da obakrat [OH⁻] = 0,02 in pH ≈ 12,30.
trditev: KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu#k-li-ena
besedilo: »Ena od dveh napak: iz enega $\mathrm{Li_2O}$ nastaneta dva $\mathrm{LiOH}$, prostornina pa je $0{,}500\,\text{L}$, ne $1\,\text{L}$.« -/
theorem k_li_ena : (0.30 / 30 / 0.500 : ℝ) = 0.02 ∧ (2 * (0.30 / 30) / 1 : ℝ) = 0.02 ∧ |pHb 0.02 - 12.30| < 0.005 ∧
    (500 / 1000 : ℝ) = 0.500 := ⟨by norm_num, by norm_num, k_cao.2.2.2, by norm_num⟩

/-- Kviz Li₂O: obe napaki dasta [OH⁻] = 0,01 in pH 12,00.
trditev: KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu#k-li-obe
besedilo: »Upoštevaj oboje: iz enega $\mathrm{Li_2O}$ nastaneta dva $\mathrm{LiOH}$, prostornina je $0{,}500\,\text{L}$.« -/
theorem k_li_obe : pHb (0.30 / 30 / 1) = 12 ∧ (2 * (0.30 / 30) / 0.500 : ℝ) = 0.04 := by
  rw [show (0.30 / 30 / 1 : ℝ) = 0.01 by norm_num]; exact ⟨p3_ph.2, by norm_num⟩

/-- Kviz Li₂O: 1,40 je pOH; pH je 14 − pOH.
trditev: KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu#k-li-poh
besedilo: »To je pOH. pH je $14 - \mathrm{pOH}$.« -/
theorem k_li_poh : |pOH 0.04 - 1.40| < 0.005 ∧ pHb 0.04 = 14 - pOH 0.04 := by
  obtain ⟨h1, h2⟩ := log2_meje
  refine ⟨?_, rfl⟩
  rw [pOH_004, abs_lt]; constructor <;> linarith

/-- Kviz Li₂O: n = 0,010, LiOH 0,020 mol, [OH⁻] = 0,040, pOH na dve decimalki 1,40, pH 12,60.
trditev: KEM-SS-2/lastnosti-elementov-v-periodnem-sistemu#k-li
besedilo: »$n(\mathrm{Li_2O}) = 0{,}010\,\text{mol}$, iz $\mathrm{Li_2O + H_2O \rightarrow 2\,LiOH}$ nastane $0{,}020\,\text{mol}$ $\mathrm{LiOH}$. $[\mathrm{OH^-}] = \dfrac{0{,}020\,\text{mol}}{0{,}500\,\text{L}} = 0{,}040\,\text{mol/L}$, $\mathrm{pOH} = 1{,}40$, $\mathrm{pH} = 12{,}60$.« -/
theorem k_li (x y OH : ℝ) (hx : 0.30 = x * 30) (hLi : 2 * x = 1 * y) (hOH : OH = y / 0.500) :
    x = 0.010 ∧ y = 0.020 ∧ OH = 0.040 ∧ |pOH OH - 1.40| < 0.005 ∧ |pHb OH - 12.60| < 0.005 ∧
    ∀ e, atomi [(1, [(.Li, 2), (.O, 1)]), (1, [(.H, 2), (.O, 1)])] e = atomi [(2, [(.Li, 1), (.O, 1), (.H, 1)])] e := by
  have h1 : x = 0.010 := by linarith
  have h2 : y = 0.020 := by linarith
  have h3 : OH = 0.040 := by rw [hOH, h2]; norm_num
  have h4 : pOH OH = 2 - 2 * logb 10 2 := by rw [h3, ← pOH_004]; norm_num
  obtain ⟨l1, l2⟩ := log2_meje
  refine ⟨h1, h2, h3, ?_, ?_, ?_⟩
  · rw [h4, abs_lt]; constructor <;> linarith
  · rw [pHb, h4, abs_lt]; constructor <;> linarith
  · intro e; cases e <;> decide

example := k_li 0.010 0.020 0.040 (by norm_num) (by norm_num) (by norm_num)

end Evklid.Lekcije.KEM_SS_2.LastnostiElementovVPeriodnemSistemu
