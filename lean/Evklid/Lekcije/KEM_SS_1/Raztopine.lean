/-
vir: content/lessons/KEM-SS-1/raztopine.md
sha256: 8380b6f470ada76060f2e9d995c38a4769d897e71dc48bce1eea98ff43ce86a5
Model: količine so realna števila v enotah lekcije (mase v g, množine v mol, prostornine v L, molske mase v g/mol); enote so
izpuščene, mililiter je faktor `mL = 1/1000` (litra), odstotek je stotina. `delez t r = t / r` je masni delež, `konc n V = n / V`
množinska koncentracija. Raztopina je končna množica delcev z masami, vsak delec pripada topljencu ali topilu. Pri redčenju je
množina topljenca pred njim in po njem ista (predpostavka lekcije: dodamo samo vodo). Zaokrožene vrednosti (≈ ali »0,17«) so
dokazane z mejo pol enote zadnjega zapisanega mesta.
Ni v Leanu: definicije topljenca, topila in raztopine; barva v simulaciji; navodila za delo z bučko; da se prostornine ne seštevajo
natančno (merjeno dejstvo); okus sirupa; besedila nalog.
-/
module

public import Mathlib

@[expose] public section

namespace Evklid.Lekcije.KEM_SS_1.Raztopine

/-- Masni delež: masa topljenca `t`, deljena z maso raztopine `r`. -/
noncomputable def delez (t r : ℝ) : ℝ := t / r

/-- Množinska koncentracija: množina topljenca `n` na prostornino raztopine `V` (v litrih). -/
noncomputable def konc (n V : ℝ) : ℝ := n / V

/-- Mililiter v litrih. -/
noncomputable def mL : ℝ := 1 / 1000

/-- Delež in masa topljenca: `w = t / r` natanko tedaj, ko je `t = w · r`.
pomozno -/
theorem delez_iff (w t r : ℝ) (hr : 0 < r) : w = delez t r ↔ t = w * r := by
  rw [delez, eq_div_iff hr.ne', eq_comm]

/-- Koncentracija in množina: `c = n / V` natanko tedaj, ko je `n = c · V`.
pomozno -/
theorem konc_iff (c n V : ℝ) (hV : 0 < V) : c = konc n V ↔ n = c * V := by
  rw [konc, eq_div_iff hV.ne', eq_comm]

/-! ## Razlaga -/

/-- Masa raztopine kot vsota mas vseh delcev je vsota mase delcev topljenca in mase delcev topila.
trditev: KEM-SS-1/raztopine#masa-raztopine
besedilo: »$m(\text{raztopina}) = m(\text{topljenec}) + m(\text{topilo})$« -/
theorem masa_raztopine {ι : Type} (delci : Finset ι) (m : ι → ℝ) (topljenec : ι → Prop) [DecidablePred topljenec] :
    ∑ i ∈ delci, m i = ∑ i ∈ delci with topljenec i, m i + ∑ i ∈ delci with ¬ topljenec i, m i :=
  (Finset.sum_filter_add_sum_filter_not delci topljenec m).symm

/-- Če je v vsakem gramu raztopine `w` gramov topljenca (v `x` gramih raztopine torej `w · x`), je `w` količnik mase topljenca v celi
raztopini in mase raztopine `r`.
trditev: KEM-SS-1/raztopine#masni-delez
besedilo: »$$w = \frac{m(\text{topljenec})}{m(\text{raztopina})}$$« -/
theorem masni_delez (topljenec : ℝ → ℝ) (w t r : ℝ) (hr : 0 < r) (h : ∀ x, topljenec x = w * x) (ht : topljenec r = t) :
    w = t / r := (delez_iff w t r hr).2 (by rw [← ht, h])

example := masni_delez (fun x => 0.1 * x) 0.1 20 200 (by norm_num) (fun _ => rfl) (by norm_num)

/-- 10 g soli v 100 g vode: raztopine je 110 g, delež je približno 0,091 = 9,1 % in ni 10 %.
trditev: KEM-SS-1/raztopine#ni-deset-odstotkov
besedilo: »Ne. Masa raztopine je $110\,\text{g}$, zato je $w = \dfrac{10\,\text{g}}{110\,\text{g}} \approx 0{,}091 = 9{,}1\,\%$. Deliš z maso cele raztopine, ne z maso vode.« -/
theorem ni_deset_odstotkov : (10 + 100 : ℝ) = 110 ∧ delez 10 (10 + 100) = 10 / 110 ∧
    |delez 10 (10 + 100) - 0.091| ≤ 0.0005 ∧ (0.091 : ℝ) = 9.1 / 100 ∧ delez 10 (10 + 100) ≠ 10 / 100 := by
  refine ⟨by norm_num, by norm_num [delez], ?_, by norm_num, by norm_num [delez]⟩
  rw [abs_le]; constructor <;> norm_num [delez]

/-- Če je v vsakem litru raztopine `c` molov topljenca (v prostornini `v` torej `c · v`), je `c = n / V`, in `c` je množina v 1 L.
trditev: KEM-SS-1/raztopine#koncentracija
besedilo: »$$c = \frac{n}{V}$$« -/
theorem koncentracija (mnozina : ℝ → ℝ) (c n V : ℝ) (hV : 0 < V) (h : ∀ v, mnozina v = c * v) (hn : mnozina V = n) :
    c = n / V ∧ mnozina 1 = c := by
  refine ⟨(konc_iff c n V hV).2 (by rw [← hn, h]), by rw [h, mul_one]⟩

example := koncentracija (fun v => 0.4 * v) 0.4 0.2 0.5 (by norm_num) (fun _ => rfl) (by norm_num)

/-- Množino v `c = n / V` nadomestimo z `m / M`.
trditev: KEM-SS-1/raztopine#koncentracija-iz-mase
besedilo: »Ker je $n = \dfrac{m}{M}$, lahko zapišemo tudi:« -/
theorem koncentracija_iz_mase (n m M V : ℝ) (hn : n = m / M) : konc n V = m / (M * V) := by
  rw [konc, hn, div_div]

example := koncentracija_iz_mase 0.2 11.7 58.5 0.5 (by norm_num)

/-- `c = m / (M V)` natanko tedaj, ko je masa topljenca `m = c · V · M`.
trditev: KEM-SS-1/raztopine#koncentracija-masa
besedilo: »$$c = \frac{m}{M \cdot V}$$« -/
theorem koncentracija_masa (c m M V : ℝ) (hM : 0 < M) (hV : 0 < V) :
    (c = m / (M * V) ↔ m = c * V * M) ∧ m / (M * V) = konc (m / M) V := by
  refine ⟨?_, by rw [konc, div_div]⟩
  rw [eq_div_iff (by positivity)]
  constructor <;> intro h <;> linarith

example := koncentracija_masa 0.4 11.7 58.5 0.5 (by norm_num) (by norm_num)

/-- Enaka množina topljenca pred redčenjem in po njem da `c₁ V₁ = c₂ V₂` (in obratno).
trditev: KEM-SS-1/raztopine#redcenje
besedilo: »$$n_1 = n_2 \quad\Rightarrow\quad c_1 \cdot V_1 = c_2 \cdot V_2$$« -/
theorem redcenje (n₁ n₂ c₁ c₂ V₁ V₂ : ℝ) (h₁ : 0 < V₁) (h₂ : 0 < V₂) (hc₁ : c₁ = konc n₁ V₁) (hc₂ : c₂ = konc n₂ V₂) :
    n₁ = n₂ ↔ c₁ * V₁ = c₂ * V₂ := by
  rw [← (konc_iff _ _ _ h₁).1 hc₁, ← (konc_iff _ _ _ h₂).1 hc₂]

example := redcenje 0.5 0.5 2 0.5 0.25 1 (by norm_num) (by norm_num) (by norm_num [konc]) (by norm_num [konc])

/-- Obe prostornini smeta biti v istih drugih enotah (faktor `k ≠ 0`, npr. mililiter).
trditev: KEM-SS-1/raztopine#iste-enote
besedilo: »Enota za $V$ je na obeh straneh enaka, zato lahko tu uporabiš tudi $\text{mL}$, če sta obe prostornini v istih enotah.« -/
theorem iste_enote (k c₁ c₂ V₁ V₂ : ℝ) (hk : k ≠ 0) :
    (c₁ * (V₁ * k) = c₂ * (V₂ * k) ↔ c₁ * V₁ = c₂ * V₂) ∧ mL ≠ 0 := by
  refine ⟨?_, by norm_num [mL]⟩
  rw [← mul_assoc, ← mul_assoc, mul_left_inj' hk]

example := iste_enote mL 2 0.5 62.5 250 (by norm_num [mL])

/-- S 100 mL na 400 mL pri isti množini `n`: prostornina je štirikrat večja, koncentracija četrtina, `c₂ = c₁ · 100/400`.
trditev: KEM-SS-1/raztopine#na-cetrtino
besedilo: »Množina topljenca ostane enaka, ker smo dodali samo vodo. Koncentracija se zmanjša na četrtino, ker je prostornina štirikrat večja: $c_2 = c_1 \cdot \dfrac{100}{400}$.« -/
theorem na_cetrtino (n c₁ c₂ : ℝ) (h₁ : c₁ = konc n (100 * mL)) (h₂ : c₂ = konc n (400 * mL)) :
    c₂ = c₁ * (100 / 400) ∧ c₂ = c₁ / 4 ∧ 400 * mL = 4 * (100 * mL) := by
  subst h₁; subst h₂
  refine ⟨?_, ?_, by ring⟩ <;> norm_num [konc, mL] <;> ring

example := na_cetrtino 0.1 1 0.25 (by norm_num [konc, mL]) (by norm_num [konc, mL])

/-- Simulacija: 0,050 mol v 250 mL da 0,20 mol/L; pri 500 mL (ista množina) je koncentracija polovična.
trditev: KEM-SS-1/raztopine#simulacija
besedilo: »Napovej koncentracijo, nato preveri ($0{,}20\,\text{mol/L}$). Potem prostornino povečaj na $500\,\text{mL}$ in opazuj: množina ostane enaka, koncentracija se prepolovi« -/
theorem simulacija : konc 0.050 (250 * mL) = 0.20 ∧ konc 0.050 (500 * mL) = konc 0.050 (250 * mL) / 2 := by
  norm_num [konc, mL]

/-! ## Rešeni primeri -/

/-- Primer 1, obrazec: delež topljenca `t > 0` v raztopini iz `t` in topila `v > 0` leži med 0 in 1.
trditev: KEM-SS-1/raztopine#primer1-obrazec
besedilo: »masni delež mora biti med $0$ in $1$, ker topljenec ne more biti težji od cele raztopine.« -/
theorem primer1_obrazec (t v : ℝ) (ht : 0 ≤ t) (hv : 0 ≤ v) (hs : 0 < t + v) :
    t ≤ t + v ∧ 0 ≤ delez t (t + v) ∧ delez t (t + v) ≤ 1 := by
  refine ⟨by linarith, by unfold delez; positivity, ?_⟩
  rw [delez, div_le_one hs]; linarith

example := primer1_obrazec 20 180 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 1, obrazec: v raztopini iz `t` topljenca in `v` topila je `w = t / (t + v)` rešitev enačbe `t = w · (t + v)`.
trditev: KEM-SS-1/raztopine#primer1-delez-obrazec
besedilo: »$w = \dfrac{m(\text{topljenec})}{m(\text{raztopina})}$« -/
theorem primer1_delez_obrazec (w t v r : ℝ) (hr : 0 < r) (h : r = t + v) : (w = t / r ↔ t = w * r) ∧ t / r = t / (t + v) :=
  ⟨delez_iff w t r hr, by rw [h]⟩

example := primer1_delez_obrazec 0.1 20 180 200 (by norm_num) (by norm_num)

/-- Primer 1, korak 1: 20 g soli in 180 g vode je 200 g raztopine (in ne 180 g).
trditev: KEM-SS-1/raztopine#primer1-masa
besedilo: »Najprej izračunamo maso raztopine, ker v imenovalcu ni mase vode, ampak masa *cele raztopine*: $m(\text{raztopina}) = 20\,\text{g} + 180\,\text{g} = 200\,\text{g}$.« -/
theorem primer1_masa (t v r : ℝ) (ht : t = 20) (hv : v = 180) (hr : r = t + v) : r = 20 + 180 ∧ r = 200 ∧ r ≠ v := by
  subst ht; subst hv; subst hr; norm_num

example := primer1_masa 20 180 200 rfl rfl (by norm_num)

/-- Primer 1, korak 2: masni delež je 20/200 = 0,10.
trditev: KEM-SS-1/raztopine#primer1-delez
besedilo: »Vstavimo v enačbo: $w = \dfrac{20\,\text{g}}{200\,\text{g}} = 0{,}10$.« -/
theorem primer1_delez : delez 20 (20 + 180) = 20 / 200 ∧ delez 20 (20 + 180) = 0.10 := by norm_num [delez]

/-- Primer 1, korak 3: `w` v odstotkih je `100 · w`, tu 10.
trditev: KEM-SS-1/raztopine#primer1-odstotki
besedilo: »V odstotke pretvorimo z množenjem s $100$: $w = 10\,\%$.« -/
theorem primer1_odstotki (p : ℝ) : delez 20 (20 + 180) = p / 100 ↔ p = 10 := by
  norm_num [delez]
  constructor <;> intro h <;> linarith

/-- Primer 1, odgovor: delež soli je 0,10 oziroma 10 %.
trditev: KEM-SS-1/raztopine#primer1-odgovor
besedilo: »masni delež soli je $0{,}10$ oziroma $10\,\%$.« -/
theorem primer1_odgovor : delez 20 (20 + 180) = 0.10 ∧ delez 20 (20 + 180) = 10 / 100 := by norm_num [delez]

/-- Primer 2, obrazec: množina `n` snovi z molsko maso `M > 0` in maso `m = n · M` je `m / M`.
trditev: KEM-SS-1/raztopine#mnozina-iz-mase
besedilo: »$n = \dfrac{m}{M}$« -/
theorem mnozina_iz_mase (n m M : ℝ) (hM : 0 < M) : m = n * M ↔ n = m / M := by rw [eq_div_iff hM.ne', eq_comm]

example := mnozina_iz_mase 0.2 11.7 58.5 (by norm_num)

/-- Primer 2, obrazec: `c = n / V` natanko tedaj, ko je `n = c · V` in (za `c ≠ 0`) `V = n / c`.
trditev: KEM-SS-1/raztopine#primer2-obrazec
besedilo: »$c = \dfrac{n}{V}$« -/
theorem primer2_obrazec (c n V : ℝ) (hc : 0 < c) (hV : 0 < V) : (c = n / V ↔ n = c * V) ∧ (c = n / V ↔ V = n / c) := by
  refine ⟨konc_iff c n V hV, ?_⟩
  rw [eq_div_iff hV.ne', eq_div_iff hc.ne', mul_comm]

example := primer2_obrazec 0.4 0.2 0.5 (by norm_num) (by norm_num)

/-- Relativne atomske mase, zaokrožene kot v lekciji: Na, Cl, O, H. -/
noncomputable def ArNa : ℝ := 23
/-- Relativna atomska masa klora. -/
noncomputable def ArCl : ℝ := 35.5
/-- Relativna atomska masa kisika. -/
noncomputable def ArO : ℝ := 16
/-- Relativna atomska masa vodika. -/
noncomputable def ArH : ℝ := 1
/-- Molska masa NaCl: en Na in en Cl. -/
noncomputable def MNaCl : ℝ := ArNa + ArCl
/-- Molska masa NaOH: en Na, en O in en H. -/
noncomputable def MNaOH : ℝ := ArNa + ArO + ArH

/-- Primer 2, korak 1: `M(NaCl) = 23 + 35,5 = 58,5`.
trditev: KEM-SS-1/raztopine#primer2-molska
besedilo: »Molska masa je vsota relativnih atomskih mas: $M(\mathrm{NaCl}) = 23 + 35{,}5 = 58{,}5\,\text{g/mol}$.« -/
theorem primer2_molska : MNaCl = 23 + 35.5 ∧ MNaCl = 58.5 := by norm_num [MNaCl, ArNa, ArCl]

/-- Primer 2, korak 2: 11,7 g NaCl je 0,20 mol.
trditev: KEM-SS-1/raztopine#primer2-mnozina
besedilo: »Maso pretvorimo v množino, ker koncentracija šteje mole: $n = \dfrac{11{,}7\,\text{g}}{58{,}5\,\text{g/mol}} = 0{,}20\,\text{mol}$.« -/
theorem primer2_mnozina (n : ℝ) (h : 11.7 = n * MNaCl) : n = 11.7 / 58.5 ∧ n = 0.20 := by
  rw [primer2_molska.2] at h
  constructor <;> linarith

example := primer2_mnozina 0.2 (by norm_num [MNaCl, ArNa, ArCl])

/-- Primer 2, korak 3: 500 mL = 0,500 L.
trditev: KEM-SS-1/raztopine#primer2-prostornina
besedilo: »Prostornino pretvorimo v litre, ker je koncentracija v $\text{mol/L}$: $V = 500\,\text{mL} = 0{,}500\,\text{L}$.« -/
theorem primer2_prostornina : 500 * mL = 0.500 := by norm_num [mL]

/-- Primer 2, korak 4: koncentracija iz mase 11,7 g in 500 mL raztopine je 0,40 mol/L.
trditev: KEM-SS-1/raztopine#primer2-koncentracija
besedilo: »Koncentracija: $c = \dfrac{0{,}20\,\text{mol}}{0{,}500\,\text{L}} = 0{,}40\,\text{mol/L}$.« -/
theorem primer2_koncentracija : konc (11.7 / MNaCl) (500 * mL) = 0.20 / 0.500 ∧ konc (11.7 / MNaCl) (500 * mL) = 0.40 := by
  norm_num [konc, mL, MNaCl, ArNa, ArCl]

/-- Primer 2, preizkus: raztopina s koncentracijo 0,40 mol/L ima v 1 L 0,40 mol, v pol litra polovico, 0,20 mol.
trditev: KEM-SS-1/raztopine#primer2-preizkus
besedilo: »Preverimo: v $1\,\text{L}$ bi bilo $0{,}40\,\text{mol}$ NaCl, v pol litra pa polovica, $0{,}20\,\text{mol}$. ✓« -/
theorem primer2_preizkus (n₁ n₂ : ℝ) (h₁ : 0.40 = konc n₁ 1) (h₂ : 0.40 = konc n₂ (1 / 2)) :
    n₁ = 0.40 ∧ n₂ = n₁ / 2 ∧ n₂ = 0.20 := by
  rw [konc_iff _ _ _ (by norm_num)] at h₁ h₂
  refine ⟨?_, ?_, ?_⟩ <;> linarith

example := primer2_preizkus 0.4 0.2 (by norm_num [konc]) (by norm_num [konc])

/-- Primer 3, obrazec: v isti množini topljenca `n` je `c₁ V₁ = c₂ V₂`.
trditev: KEM-SS-1/raztopine#primer3-obrazec
besedilo: »$c_1 \cdot V_1 = c_2 \cdot V_2$« -/
theorem primer3_obrazec (n V₁ V₂ : ℝ) (h₁ : 0 < V₁) (h₂ : 0 < V₂) : konc n V₁ * V₁ = konc n V₂ * V₂ :=
  (redcenje n n _ _ V₁ V₂ h₁ h₂ rfl rfl).1 rfl

example := primer3_obrazec 0.125 0.0625 0.25 (by norm_num) (by norm_num)

/-- Primer 3, korak 1: iz enake množine `n` sledi `c₁ V₁ = c₂ V₂`, od tod `V₁ = c₂ V₂ / c₁`.
trditev: KEM-SS-1/raztopine#primer3-izrazimo
besedilo: »Pri redčenju se množina topljenca ne spremeni, zato velja $c_1 V_1 = c_2 V_2$. Izrazimo neznanko: $V_1 = \dfrac{c_2 \cdot V_2}{c_1}$.« -/
theorem primer3_izrazimo (n c₁ c₂ V₁ V₂ : ℝ) (h₁ : 0 < V₁) (h₂ : 0 < V₂) (hc : 0 < c₁) (hc₁ : c₁ = konc n V₁)
    (hc₂ : c₂ = konc n V₂) : c₁ * V₁ = c₂ * V₂ ∧ V₁ = c₂ * V₂ / c₁ := by
  have h := (redcenje n n c₁ c₂ V₁ V₂ h₁ h₂ hc₁ hc₂).1 rfl
  exact ⟨h, by rw [eq_div_iff hc.ne', ← h, mul_comm]⟩

example := primer3_izrazimo 125 2 0.5 62.5 250 (by norm_num) (by norm_num) (by norm_num) (by norm_num [konc])
  (by norm_num [konc])

/-- Primer 3, korak 2: `V₁ = 0,50 · 250 / 2,0 = 62,5` mL, enak izid kot z litri.
trditev: KEM-SS-1/raztopine#primer3-vstavimo
besedilo: »Vstavimo (obe prostornini sta v mL, zato pretvorba ni potrebna): $V_1 = \dfrac{0{,}50\,\text{mol/L} \cdot 250\,\text{mL}}{2{,}0\,\text{mol/L}} = 62{,}5\,\text{mL}$.« -/
theorem primer3_vstavimo (V₁ : ℝ) :
    (2.0 * V₁ = 0.50 * 250 ↔ V₁ = 62.5) ∧ (0.50 * 250 / 2.0 : ℝ) = 62.5 ∧
      (2.0 * (V₁ * mL) = 0.50 * (250 * mL) ↔ V₁ = 62.5) := by
  refine ⟨?_, by norm_num, ?_⟩
  · constructor <;> intro h <;> linarith
  · rw [← mul_assoc, ← mul_assoc, mul_left_inj' (by norm_num [mL])]
    constructor <;> intro h <;> linarith

/-- Primer 3, preizkus: 2,0 : 0,50 = 4, zato je `V₁` četrtina končne prostornine, 62,5 mL.
trditev: KEM-SS-1/raztopine#primer3-preizkus
besedilo: »Preverimo: začetna raztopina je $4$-krat bolj koncentrirana kot končna ($2{,}0 : 0{,}50 = 4$), zato moramo vzeti $\dfrac{1}{4}$ končne prostornine: $\dfrac{250\,\text{mL}}{4} = 62{,}5\,\text{mL}$. ✓« -/
theorem primer3_preizkus (V₁ : ℝ) (h : 2.0 * V₁ = 0.50 * 250) :
    (2.0 / 0.50 : ℝ) = 4 ∧ V₁ = 1 / 4 * 250 ∧ (250 / 4 : ℝ) = 62.5 ∧ V₁ = 62.5 := by
  refine ⟨by norm_num, ?_, by norm_num, ?_⟩ <;> linarith

example := primer3_preizkus 62.5 (by norm_num)

/-- Primer 3, odgovor: 62,5 mL raztopine 2,0 mol/L, dopolnjenih do 250 mL, ima koncentracijo 0,50 mol/L; doliti do oznake je
drugače kot dodati 250 mL vode (tedaj bi bila koncentracija manjša).
trditev: KEM-SS-1/raztopine#primer3-odgovor
besedilo: »potrebujemo $62{,}5\,\text{mL}$ začetne raztopine, ki jo z vodo dopolnimo do $250\,\text{mL}$.« -/
theorem primer3_odgovor : konc (2.0 * (62.5 * mL)) (250 * mL) = 0.50 ∧
    konc (2.0 * (62.5 * mL)) (62.5 * mL + 250 * mL) < 0.50 := by
  norm_num [konc, mL]

/-- Primer 4, obrazec: masa topljenca je `w · m(raztopina)`.
trditev: KEM-SS-1/raztopine#masa-topljenca
besedilo: »$m(\text{topljenec}) = w \cdot m(\text{raztopina})$« -/
theorem masa_topljenca (t r : ℝ) (hr : 0 < r) : t = delez t r * r := (delez_iff _ t r hr).1 rfl

example := masa_topljenca 16 200 (by norm_num)

/-- Primer 4, obrazec: masa topila je razlika mase raztopine in mase topljenca, torej `(1 - w) · r`.
trditev: KEM-SS-1/raztopine#masa-topila
besedilo: »$m(\text{topilo}) = m(\text{raztopina}) - m(\text{topljenec})$« -/
theorem masa_topila (t v r : ℝ) (hr : 0 < r) (h : r = t + v) : v = r - t ∧ v = (1 - delez t r) * r := by
  have := masa_topljenca t r hr
  constructor <;> linarith

example := masa_topila 16 184 200 (by norm_num) (by norm_num)

/-- Primer 4, korak 1: 8 odstotkov, zapisanih kot delež `w` (`100 · w = 8`), je 0,08.
trditev: KEM-SS-1/raztopine#primer4-odstotek
besedilo: »Odstotek pretvorimo v decimalno število, ker formula dela z deleži: $w = 0{,}08$.« -/
theorem primer4_odstotek (w : ℝ) : 100 * w = 8 ↔ w = 0.08 := by
  norm_num
  constructor <;> intro h <;> linarith

/-- Primer 4, korak 2: enakost `w = t / r` pomnožimo z `r ≠ 0`.
trditev: KEM-SS-1/raztopine#primer4-izrazimo
besedilo: »Iz $w = \dfrac{m(\text{topljenec})}{m(\text{raztopina})}$ izrazimo maso topljenca (pomnožimo obe strani z $m(\text{raztopina})$).« -/
theorem primer4_izrazimo (w t r : ℝ) (hr : 0 < r) (h : w = t / r) : w * r = t / r * r ∧ t = w * r :=
  ⟨by rw [h], (delez_iff w t r hr).1 h⟩

example := primer4_izrazimo 0.08 16 200 (by norm_num) (by norm_num)

/-- Primer 4: 200 g raztopine z 8 % sladkorja je 16 g sladkorja in 184 g vode (ne 200 g).
trditev: KEM-SS-1/raztopine#primer4-rezultat
besedilo: »$m(\text{sladkor}) = 0{,}08 \cdot 200\,\text{g} = 16\,\text{g}$, $m(\text{voda}) = 200\,\text{g} - 16\,\text{g} = 184\,\text{g}$. Vode ni $200\,\text{g}$, ker je $200\,\text{g}$ masa cele raztopine.« -/
theorem primer4_rezultat (t v : ℝ) (hr : 200 = t + v) (hw : 8 / 100 = delez t 200) :
    t = 0.08 * 200 ∧ t = 16 ∧ v = 200 - 16 ∧ v = 184 ∧ v ≠ 200 := by
  rw [delez_iff _ _ _ (by norm_num)] at hw
  have ht : t = 16 := by linarith
  have hv : v = 184 := by linarith
  subst ht; subst hv; norm_num

example := primer4_rezultat 16 184 (by norm_num) (by norm_num [delez])

/-! ## Pogoste napake -/

/-- 30 g soli v 120 g vode: 30/120 je 25 %, a pravi delež je 30/150 = 20 %.
trditev: KEM-SS-1/raztopine#napaka-masa-vode
besedilo: »**Masa vode namesto mase raztopine.** »$30\,\text{g}$ soli v $120\,\text{g}$ vode: $w = \dfrac{30}{120} = 25\,\%$.« To je narobe, ker masni delež primerja topljenec s *celo* raztopino. Pravilno: $m(\text{raztopina}) = 150\,\text{g}$, $w = 20\,\%$.« -/
theorem napaka_masa_vode : (30 / 120 : ℝ) = 25 / 100 ∧ (30 + 120 : ℝ) = 150 ∧ delez 30 (30 + 120) = 20 / 100 ∧
    delez 30 (30 + 120) ≠ 30 / 120 := by norm_num [delez]

/-- 0,5 mol v 250 mL: 0,5/250 = 0,002 je tisočkrat premalo, pravilno je 2; tudi 0,5 · 250 ni prav.
trditev: KEM-SS-1/raztopine#napaka-mililitri
besedilo: »**Mililitri namesto litrov.** »$c = \dfrac{0{,}5\,\text{mol}}{250} = 0{,}002\,\text{mol/L}$.« Enota $\text{mol/L}$ zahteva litre, zato je rezultat tisočkrat premajhen. Pravilno: $V = 0{,}250\,\text{L}$, $c = 2\,\text{mol/L}$. Podobno je narobe množiti $0{,}5 \cdot 250$.« -/
theorem napaka_mililitri : (0.5 / 250 : ℝ) = 0.002 ∧ 250 * mL = 0.250 ∧ konc 0.5 (250 * mL) = 2 ∧
    konc 0.5 (250 * mL) = 1000 * (0.5 / 250) ∧ konc 0.5 (250 * mL) ≠ 0.5 * 250 := by norm_num [konc, mL]

/-- Če vodo (prostornina končne raztopine) samo dodamo izvirni raztopini s prostornino `V₁ > 0`, je raztopina preveč razredčena.
trditev: KEM-SS-1/raztopine#napaka-dodana-voda
besedilo: »Koncentracija se nanaša na prostornino *cele raztopine*, zato bi bila raztopina preveč razredčena.« -/
theorem napaka_dodana_voda (n V₁ : ℝ) (hn : 0 < n) (hV : 0 < V₁) :
    konc n (V₁ + 250 * mL) < konc n (250 * mL) := by
  have : 0 < mL := by norm_num [mL]
  exact div_lt_div_of_pos_left hn (by positivity) (by linarith)

example := napaka_dodana_voda 0.125 0.0625 (by norm_num) (by norm_num)

/-- 100 mL z 1,0 mol/L razredčimo na 500 mL: prostornina je petkratna, koncentracija pade na 0,20 in ne zraste na 5,0.
trditev: KEM-SS-1/raztopine#napaka-obrnjeno
besedilo: »$100\,\text{mL}$ raztopine s koncentracijo $1{,}0\,\text{mol/L}$ razredčim do $500\,\text{mL}$. Prostornina se poveča petkrat, zato se poveča tudi koncentracija: $c_2 = 5{,}0\,\text{mol/L}$.« Z dodajanjem vode topljenca ne dodaš, zato se koncentracija *zmanjša*. Pravilno: $c_2 = \dfrac{c_1 V_1}{V_2} = \dfrac{1{,}0\,\text{mol/L} \cdot 100\,\text{mL}}{500\,\text{mL}} = 0{,}20\,\text{mol/L}$.« -/
theorem napaka_obrnjeno (c₂ : ℝ) (h : 1.0 * 100 = c₂ * 500) :
    (500 : ℝ) = 5 * 100 ∧ c₂ = 1.0 * 100 / 500 ∧ c₂ = 0.20 ∧ c₂ < 1.0 ∧ c₂ ≠ 5.0 := by
  have : c₂ = 0.20 := by norm_num at h ⊢; linarith
  subst this; norm_num

example := napaka_obrnjeno 0.2 (by norm_num)

/-- 0,10 = 10 %; z 10 namesto 0,10 dobimo desetkratnik mase raztopine, torej več od nje.
trditev: KEM-SS-1/raztopine#napaka-odstotek
besedilo: »Masni delež $0{,}10$ in $10\,\%$ sta isto. Če v račun $m = w \cdot m(\text{raztopina})$ vstaviš $10$ namesto $0{,}10$, dobiš maso, ki je večja od mase raztopine. Pred računom odstotek deli s $100$.« -/
theorem napaka_odstotek (r : ℝ) (hr : 0 < r) : (0.10 : ℝ) = 10 / 100 ∧ r < 10 * r ∧ 0.10 * r < r := by
  refine ⟨by norm_num, by linarith, by linarith⟩

example := napaka_odstotek 200 (by norm_num)

/-! ## Povzetek -/

/-- Masni delež je brez enote (ista enota `k ≠ 0` se krajša); `p` odstotkov pomeni `p = 100 · w`.
trditev: KEM-SS-1/raztopine#povzetek-delez
besedilo: »Masni delež: $w = \dfrac{m(\text{topljenec})}{m(\text{raztopina})}$, brez enote, v odstotkih pomnožimo s $100$.« -/
theorem povzetek_delez (t r k p : ℝ) (hk : k ≠ 0) :
    delez (t * k) (r * k) = delez t r ∧ (delez t r = p / 100 ↔ p = delez t r * 100) := by
  refine ⟨mul_div_mul_right t r hk, ?_⟩
  constructor <;> intro h <;> linarith

example := povzetek_delez 20 200 1000 10 (by norm_num)

/-- `c = n / V` (prostornina `V > 0` v litrih): množina je `c · V`; s prostornino `v` v mL je `c = n / (v/1000) = 1000 n / v`.
trditev: KEM-SS-1/raztopine#povzetek-koncentracija
besedilo: »Množinska koncentracija: $c = \dfrac{n}{V}$ v $\text{mol/L}$, pri čemer je $V$ prostornina raztopine v litrih.« -/
theorem povzetek_koncentracija (c n V v : ℝ) (hV : 0 < V) (hv : V = v * mL) :
    (c = n / V ↔ n = c * V) ∧ n / V = 1000 * n / v := by
  refine ⟨konc_iff c n V hV, ?_⟩
  subst hv
  have : v ≠ 0 := by rintro rfl; simp at hV
  rw [mL]; field_simp

example := povzetek_koncentracija 0.4 0.2 0.5 500 (by norm_num) (by norm_num [mL])

/-- Pri isti množini `n` je produkt `c · V` enak za vse prostornine.
trditev: KEM-SS-1/raztopine#povzetek-redcenje
besedilo: »Pri redčenju se množina topljenca ne spremeni: $c_1 V_1 = c_2 V_2$.« -/
theorem povzetek_redcenje (n c₁ c₂ V₁ V₂ : ℝ) (h₁ : 0 < V₁) (h₂ : 0 < V₂) (hc₁ : c₁ = konc n V₁) (hc₂ : c₂ = konc n V₂) :
    n = c₁ * V₁ ∧ c₁ * V₁ = c₂ * V₂ :=
  ⟨(konc_iff _ _ _ h₁).1 hc₁, (redcenje n n c₁ c₂ V₁ V₂ h₁ h₂ hc₁ hc₂).1 rfl⟩

example := povzetek_redcenje 0.5 2 0.5 0.25 1 (by norm_num) (by norm_num) (by norm_num [konc]) (by norm_num [konc])

/-! ## Drugače -/

/-- Več topljenca v isti prostornini pomeni večjo koncentracijo.
trditev: KEM-SS-1/raztopine#vec-pikic
besedilo: »Če v isto prostornino dodaš več pikic, je raztopina **bolj koncentrirana** (koncentracija se poveča).« -/
theorem vec_pikic (n n' V : ℝ) (hV : 0 < V) (h : n < n') : konc n V < konc n' V := div_lt_div_of_pos_right h hV

example := vec_pikic 1 2 1 (by norm_num) (by norm_num)

/-- Ista množina v večji prostornini pomeni manjšo koncentracijo.
trditev: KEM-SS-1/raztopine#vec-vode
besedilo: »Če pikice pustiš in dodaš vodo, se razporedijo po večji prostornini. Pikic je enako veliko kot prej, vendar so bolj narazen (koncentracija se zmanjša).« -/
theorem vec_vode (n V V' : ℝ) (hn : 0 < n) (hV : 0 < V) (h : V < V') : konc n V' < konc n V := div_lt_div_of_pos_left hn hV h

example := vec_vode 1 1 2 (by norm_num) (by norm_num) (by norm_num)

/-- Dvojna prostornina: polovična koncentracija; dvojna množina: dvojna koncentracija.
trditev: KEM-SS-1/raztopine#podvojitev
besedilo: »Ko prostornino podvojiš, se koncentracija prepolovi. Ko podvojiš količino topljenca pri isti prostornini, se podvoji tudi koncentracija.« -/
theorem podvojitev (n V : ℝ) : konc n (2 * V) = konc n V / 2 ∧ konc (2 * n) V = 2 * konc n V := by
  unfold konc
  constructor
  · rw [div_div, mul_comm V 2]
  · ring

/-- Sirup in voda 1 : 4 je pet delov.
trditev: KEM-SS-1/raztopine#sirup-deli
besedilo: »Skupaj dobiš $1 + 4 = 5$ delov pijače.« -/
theorem sirup_deli (d : ℝ) : 1 * d + 4 * d = 5 * d ∧ (1 + 4 : ℝ) = 5 := by constructor <;> [ring; norm_num]

/-- En del sirupa na pet delov pijače: petina, petkrat manjša koncentracija kot v steklenici.
trditev: KEM-SS-1/raztopine#sirup-petina
besedilo: »Sirup, ki je bil prej v steklenici sam, je zdaj le še en del od petih. Koncentracija sirupa v pijači je torej petkrat manjša kot v steklenici.« -/
theorem sirup_petina (c d : ℝ) (hd : 0 < d) : konc (c * d) (1 * d + 4 * d) = c / 5 ∧ d / (1 * d + 4 * d) = 1 / 5 := by
  unfold konc
  constructor <;> field_simp <;> norm_num

example := sirup_petina 1 1 (by norm_num)

/-- 1 del sirupa in 2 dela vode: sirup je tretjina, kar je več kot petina.
trditev: KEM-SS-1/raztopine#sirup-tretjina
besedilo: »Če bi vzel samo $1$ del sirupa in $2$ dela vode, bi bila pijača slajša, ker je sirup en del od treh.« -/
theorem sirup_tretjina (c d : ℝ) (hc : 0 < c) (hd : 0 < d) :
    d / (1 * d + 2 * d) = 1 / 3 ∧ konc (c * d) (1 * d + 4 * d) < konc (c * d) (1 * d + 2 * d) := by
  refine ⟨by field_simp; norm_num, ?_⟩
  exact div_lt_div_of_pos_left (by positivity) (by positivity) (by linarith)

example := sirup_tretjina 1 1 (by norm_num) (by norm_num)

/-- Pri redčenju je sladkorja v `V₁` in po njem v `V₂` enako: `n₁ = n₂`, le na večjo prostornino.
trditev: KEM-SS-1/raztopine#sirup-mnozina
besedilo: »Količina sladkorja iz sirupa se pri redčenju ni spremenila, le porazdelila se je po večji prostornini. Enako velja v laboratoriju: $n_1 = n_2$.« -/
theorem sirup_mnozina (n₁ n₂ c₁ c₂ V₁ V₂ : ℝ) (h₁ : 0 < V₁) (h : V₁ < V₂) (hc₁ : c₁ = konc n₁ V₁) (hc₂ : c₂ = konc n₂ V₂)
    (hc : c₁ * V₁ = c₂ * V₂) : n₁ = n₂ ∧ c₂ = c₁ * (V₁ / V₂) := by
  have h₂ := h₁.trans h
  refine ⟨(redcenje n₁ n₂ c₁ c₂ V₁ V₂ h₁ h₂ hc₁ hc₂).2 hc, ?_⟩
  rw [← mul_div_assoc, hc, mul_div_cancel_right₀ _ h₂.ne']

example := sirup_mnozina 1 1 1 0.2 1 5 (by norm_num) (by norm_num) (by norm_num [konc]) (by norm_num [konc]) (by norm_num)

/-- Preglednica, 1: 250 mL = 0,250 L.
trditev: KEM-SS-1/raztopine#tabela-prostornina
besedilo: »| 1 | Prostornina v litre | $250\,\text{mL} = 0{,}250\,\text{L}$ |« -/
theorem tabela_prostornina : 250 * mL = 0.250 := by norm_num [mL]

/-- Preglednica, 2: v 250 mL raztopine z 0,10 mol/L je 0,025 mol.
trditev: KEM-SS-1/raztopine#tabela-mnozina
besedilo: »| 2 | Množina iz koncentracije | $n = c \cdot V = 0{,}10\,\text{mol/L} \cdot 0{,}250\,\text{L} = 0{,}025\,\text{mol}$ |« -/
theorem tabela_mnozina (n : ℝ) (h : 0.10 = konc n (250 * mL)) : n = 0.10 * 0.250 ∧ n = 0.025 := by
  rw [tabela_prostornina, konc_iff _ _ _ (by norm_num)] at h
  exact ⟨h, by rw [h]; norm_num⟩

example := tabela_mnozina 0.025 (by norm_num [konc, mL])

/-- Preglednica, 3: M(NaOH) = 40.
trditev: KEM-SS-1/raztopine#tabela-molska
besedilo: »| 3 | Molska masa | $M(\mathrm{NaOH}) = 23 + 16 + 1 = 40\,\text{g/mol}$ |« -/
theorem tabela_molska : MNaOH = 23 + 16 + 1 ∧ MNaOH = 40 := by norm_num [MNaOH, ArNa, ArO, ArH]

/-- Preglednica, 4: 0,025 mol NaOH ima maso 1,0 g.
trditev: KEM-SS-1/raztopine#tabela-masa
besedilo: »| 4 | Masa iz množine | $m = n \cdot M = 0{,}025\,\text{mol} \cdot 40\,\text{g/mol} = 1{,}0\,\text{g}$ |« -/
theorem tabela_masa (m : ℝ) (h : 0.025 = m / MNaOH) : m = 0.025 * 40 ∧ m = 1.0 := by
  rw [tabela_molska.2] at h
  constructor <;> linarith

example := tabela_masa 1 (by norm_num [MNaOH, ArNa, ArO, ArH])

/-- Preglednica, 5: preizkus z obrazcem `c = m / (M V)`.
trditev: KEM-SS-1/raztopine#tabela-preizkus
besedilo: »| 5 | Preverjanje | $\dfrac{1{,}0\,\text{g}}{40\,\text{g/mol} \cdot 0{,}250\,\text{L}} = 0{,}10\,\text{mol/L}$ ✓ |« -/
theorem tabela_preizkus : 1.0 / (40 * 0.250) = (0.10 : ℝ) ∧ konc (1.0 / MNaOH) (250 * mL) = 0.10 := by
  norm_num [konc, mL, MNaOH, ArNa, ArO, ArH]

/-- V 250 g raztopine s 5 % je 12,5 g topljenca.
trditev: KEM-SS-1/raztopine#pet-odstotkov
besedilo: »$$m(\text{topljenec}) = w \cdot m(\text{raztopina}) = 0{,}05 \cdot 250\,\text{g} = 12{,}5\,\text{g}$$« -/
theorem pet_odstotkov (t : ℝ) (h : 5 / 100 = delez t 250) : t = 0.05 * 250 ∧ t = 12.5 := by
  rw [delez_iff _ _ _ (by norm_num)] at h
  constructor <;> linarith

example := pet_odstotkov 12.5 (by norm_num [delez])

/-- Izpeljava: z dodanim topljencem `d` in odvzetim `o` je `n₂ = n₁ + d - o`; pri `d = o = 0` je `n₂ = n₁` in `c₁ V₁ = c₂ V₂`.
trditev: KEM-SS-1/raztopine#izpeljava
besedilo: »Množina topljenca v raztopini je $n = c \cdot V$. Pred redčenjem velja $n_1 = c_1 V_1$. Pri redčenju dodamo samo topilo (vodo), topljenca ne dodamo in ga tudi ne odvzamemo, zato je po redčenju množina topljenca enaka: $n_2 = n_1$. Po redčenju je $n_2 = c_2 V_2$. Iz $n_1 = n_2$ sledi:« -/
theorem izpeljava (n₁ n₂ d o c₁ c₂ V₁ V₂ : ℝ) (h₁ : n₁ = c₁ * V₁) (h₂ : n₂ = c₂ * V₂) (h : n₂ = n₁ + d - o) (hd : d = 0)
    (ho : o = 0) : n₂ = n₁ ∧ c₁ * V₁ = c₂ * V₂ := by
  constructor <;> linarith

example := izpeljava 0.5 0.5 0 0 2 0.5 0.25 1 (by norm_num) (by norm_num) (by norm_num) rfl rfl

/-- Izpeljana enačba redčenja, razrešena za novo koncentracijo in novo prostornino.
trditev: KEM-SS-1/raztopine#enacba-redcenja
besedilo: »$$c_1 V_1 = c_2 V_2$$« -/
theorem enacba_redcenja (c₁ c₂ V₁ V₂ : ℝ) (h₂ : 0 < V₂) (hc : 0 < c₂) :
    (c₁ * V₁ = c₂ * V₂ ↔ c₂ = c₁ * V₁ / V₂) ∧ (c₁ * V₁ = c₂ * V₂ ↔ V₂ = c₁ * V₁ / c₂) := by
  rw [eq_div_iff h₂.ne', eq_div_iff hc.ne', mul_comm V₂ c₂, eq_comm]
  exact ⟨Iff.rfl, Iff.rfl⟩

example := enacba_redcenja 2 0.5 0.25 1 (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- V 1 L raztopine s koncentracijo `c` je `c` molov topljenca.
trditev: KEM-SS-1/raztopine#kviz-prostornina
besedilo: »$c$ pove, koliko molov topljenca je v $1\,\text{L}$ raztopine, zato je $V$ prostornina cele raztopine v litrih.« -/
theorem kviz_prostornina (c n : ℝ) (h : c = konc n 1) : n = c := by
  rw [konc_iff _ _ _ one_pos, mul_one] at h; exact h

example := kviz_prostornina 0.4 0.4 (by norm_num [konc])

/-- Deljenje z maso vode da 30/120; masa cele raztopine je 150 g.
trditev: KEM-SS-1/raztopine#kviz-masa-vode
besedilo: »To je $\dfrac{30}{120}$: delil si z maso vode. V imenovalec sodi masa cele raztopine, $150\,\text{g}$.« -/
theorem kviz_masa_vode : (30 / 120 : ℝ) = 25 / 100 ∧ (120 + 30 : ℝ) = 150 ∧ delez 30 (120 + 30) ≠ 30 / 120 := by
  norm_num [delez]

/-- Delež je 30/150 = 0,20 = 20 %; 25 % je napačni količnik z maso vode.
trditev: KEM-SS-1/raztopine#kviz-delez
besedilo: »Masa raztopine je $30\,\text{g} + 120\,\text{g} = 150\,\text{g}$, zato je $w = \dfrac{30}{150} = 0{,}20 = 20\,\%$. Odgovor $25\,\%$ dobiš, če deliš z maso vode ($\dfrac{30}{120}$).« -/
theorem kviz_delez : (30 + 120 : ℝ) = 150 ∧ delez 30 (30 + 120) = 30 / 150 ∧ (30 / 150 : ℝ) = 0.20 ∧
    (0.20 : ℝ) = 20 / 100 ∧ (30 / 120 : ℝ) = 25 / 100 := by norm_num [delez]

/-- Ista množina v večji prostornini: `c = n / V` je manjša.
trditev: KEM-SS-1/raztopine#kviz-vecja-prostornina
besedilo: »Množina res ostane enaka, a se porazdeli po večji prostornini, zato je $c = \dfrac{n}{V}$ manjša.« -/
theorem kviz_vecja_prostornina (n V d : ℝ) (hn : 0 < n) (hV : 0 < V) (hd : 0 < d) : n / (V + d) < n / V :=
  div_lt_div_of_pos_left hn hV (by linarith)

example := kviz_vecja_prostornina 1 1 1 (by norm_num) (by norm_num) (by norm_num)

/-- V vsakem litru je po dolivanju vode manj topljenca, čeprav ga ni skupaj nič več ali manj.
trditev: KEM-SS-1/raztopine#kviz-manj-v-litru
besedilo: »Več tekočine ne pomeni več topljenca. Dodal si samo vodo, zato je sladkorja v vsakem litru manj.« -/
theorem kviz_manj_v_litru (n c₁ c₂ V d : ℝ) (hn : 0 < n) (hV : 0 < V) (hd : 0 < d) (h₁ : n = c₁ * V) (h₂ : n = c₂ * (V + d)) :
    c₂ < c₁ := by
  rw [← konc_iff _ _ _ (by positivity)] at h₁ h₂
  rw [h₁, h₂]; exact vec_vode n V (V + d) hn hV (by linarith)

example := kviz_manj_v_litru 1 1 0.5 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Redčenje: `n` ista, `V` večja, `c` manjša in `c₁ V₁ = c₂ V₂`.
trditev: KEM-SS-1/raztopine#kviz-redcenje
besedilo: »Pri redčenju ostane $n$ enaka, $V$ se poveča, zato se $c = \dfrac{n}{V}$ zmanjša. Zato velja $c_1 V_1 = c_2 V_2$.« -/
theorem kviz_redcenje (n V₁ V₂ : ℝ) (hn : 0 < n) (hV : 0 < V₁) (h : V₁ < V₂) :
    n / V₂ < n / V₁ ∧ n / V₁ * V₁ = n / V₂ * V₂ :=
  ⟨vec_vode n V₁ V₂ hn hV h, primer3_obrazec n V₁ V₂ hV (hV.trans h)⟩

example := kviz_redcenje 1 1 2 (by norm_num) (by norm_num) (by norm_num)

/-- Napačni odgovor 125 je produkt 0,5 · 250; pravi je količnik z litri.
trditev: KEM-SS-1/raztopine#kviz-produkt
besedilo: »To je $0{,}5 \cdot 250$. Koncentracijo dobiš z deljenjem, $c = \dfrac{n}{V}$, prostornina pa mora biti v litrih.« -/
theorem kviz_produkt : (0.5 * 250 : ℝ) = 125 ∧ konc 0.5 (250 * mL) ≠ 0.5 * 250 := by norm_num [konc, mL]

/-- Napačni odgovor 0,002 je količnik z mililitri; 250 mL = 0,25 L.
trditev: KEM-SS-1/raztopine#kviz-z-mililitri
besedilo: »To je $\dfrac{0{,}5}{250}$: delil si z mililitri. Pretvori v litre: $250\,\text{mL} = 0{,}25\,\text{L}$.« -/
theorem kviz_z_mililitri : (0.5 / 250 : ℝ) = 0.002 ∧ konc 0.5 (250 * mL) ≠ 0.5 / 250 ∧ 250 * mL = 0.25 := by
  norm_num [konc, mL]

/-- Koncentracija je 0,5/0,25 = 2 mol/L; 125 in 0,002 dasta množenje in deljenje z 250.
trditev: KEM-SS-1/raztopine#kviz-koncentracija
besedilo: »Prostornino moramo pretvoriti v litre: $250\,\text{mL} = 0{,}25\,\text{L}$. Nato je $c = \dfrac{0{,}5\,\text{mol}}{0{,}25\,\text{L}} = 2\,\text{mol/L}$. Odgovora $125$ in $0{,}002$ sta posledica napačnega množenja ali deljenja z $250$ namesto z $0{,}25$.« -/
theorem kviz_koncentracija : 250 * mL = 0.25 ∧ konc 0.5 (250 * mL) = 0.5 / 0.25 ∧ konc 0.5 (250 * mL) = 2 ∧
    (0.5 * 250 : ℝ) = 125 ∧ (0.5 / 250 : ℝ) = 0.002 := by norm_num [konc, mL]

/-- Obrnjeno razmerje da 5,0, kar bi bilo več od začetne koncentracije 1,0; prava koncentracija je manjša od 1,0.
trditev: KEM-SS-1/raztopine#kviz-obrnjeno
besedilo: »Razmerje si obrnil ($\dfrac{1{,}0 \cdot 500}{100}$). Z dodajanjem vode se koncentracija zmanjša, ne poveča.« -/
theorem kviz_obrnjeno : (1.0 * 500 / 100 : ℝ) = 5.0 ∧ konc (1.0 * (100 * mL)) (500 * mL) < 1.0 := by norm_num [konc, mL]

/-- Če se 500 mL vode doda, je `V₂` = 600 mL in koncentracija približno 0,17; pri končnih 500 mL je drugačna.
trditev: KEM-SS-1/raztopine#kviz-dodana
besedilo: »Tako dobiš, če $500\,\text{mL}$ vode *dodaš* ($V_2 = 600\,\text{mL}$). Naloga pa pravi, da je *končna* prostornina $500\,\text{mL}$.« -/
theorem kviz_dodana : 100 * mL + 500 * mL = 600 * mL ∧ |konc (1.0 * (100 * mL)) (600 * mL) - 0.17| ≤ 0.005 ∧
    konc (1.0 * (100 * mL)) (500 * mL) ≠ konc (1.0 * (100 * mL)) (600 * mL) := by
  refine ⟨by ring, ?_, by norm_num [konc, mL]⟩
  rw [abs_le]; constructor <;> norm_num [konc, mL]

/-- Nova koncentracija je 1,0 · 100/500 = 0,20; z dodanimi 500 mL (skupaj 600 mL) bi bila približno 0,17.
trditev: KEM-SS-1/raztopine#kviz-nova-koncentracija
besedilo: »Iz $c_1 V_1 = c_2 V_2$ sledi $c_2 = \dfrac{1{,}0 \cdot 100}{500} = 0{,}20\,\text{mol/L}$. Odgovor $0{,}17\,\text{mol/L}$ bi dobil, če bi $500\,\text{mL}$ vode *dodal* ($V_2 = 600\,\text{mL}$), naloga pa pravi, da je končna prostornina $500\,\text{mL}$.« -/
theorem kviz_nova_koncentracija (c₂ : ℝ) (h : 1.0 * 100 = c₂ * 500) :
    c₂ = 1.0 * 100 / 500 ∧ c₂ = 0.20 ∧ (100 + 500 : ℝ) = 600 ∧ |(1.0 * 100 / 600 : ℝ) - 0.17| ≤ 0.005 := by
  have h' : c₂ = 0.20 := by norm_num at h ⊢; linarith
  refine ⟨by rw [h']; norm_num, h', by norm_num, ?_⟩
  rw [abs_le]; constructor <;> norm_num

example := kviz_nova_koncentracija 0.2 (by norm_num)

/-- Izid 2000 dobimo brez pretvorbe v litre; 250 mL = 0,250 L.
trditev: KEM-SS-1/raztopine#kviz-naoh-litri
besedilo: »Prostornino moraš pretvoriti v litre: $250\,\text{mL} = 0{,}250\,\text{L}$.« -/
theorem kviz_naoh_litri : (0.20 * 250 * 40 : ℝ) = 2000 ∧ 250 * mL = 0.250 ∧ 0.20 * (250 * mL) * 40 ≠ (2000 : ℝ) := by
  norm_num [mL]

/-- 0,05 je množina v molih; pomnožena s 40 da maso 2,0.
trditev: KEM-SS-1/raztopine#kviz-naoh-moli
besedilo: »To je množina v molih. Pomnoži jo še z molsko maso.« -/
theorem kviz_naoh_moli (n : ℝ) (h : 0.20 = konc n (250 * mL)) : n = 0.05 ∧ n * 40 = 2.0 ∧ n ≠ n * 40 := by
  rw [konc_iff _ _ _ (by norm_num [mL])] at h
  have : n = 0.05 := by rw [h]; norm_num [mL]
  subst this; norm_num

example := kviz_naoh_moli 0.05 (by norm_num [konc, mL])

/-- Masa NaOH za 250 mL raztopine z 0,20 mol/L: 0,050 mol, torej 2,0 g.
trditev: KEM-SS-1/raztopine#kviz-naoh
besedilo: »$n = c \cdot V = 0{,}20\,\text{mol/L} \cdot 0{,}250\,\text{L} = 0{,}050\,\text{mol}$, $m = n \cdot M = 0{,}050\,\text{mol} \cdot 40\,\text{g/mol} = 2{,}0\,\text{g}$.« -/
theorem kviz_naoh (n m : ℝ) (h : 0.20 = konc n (250 * mL)) (hm : n = m / MNaOH) :
    n = 0.20 * 0.250 ∧ n = 0.050 ∧ m = 0.050 * 40 ∧ m = 2.0 := by
  have h' := (kviz_naoh_moli n h).1
  rw [tabela_molska.2] at hm
  subst h'
  refine ⟨by norm_num, by norm_num, ?_, ?_⟩ <;> linarith

example := kviz_naoh 0.05 2 (by norm_num [konc, mL]) (by norm_num [MNaOH, ArNa, ArO, ArH])

/-- 0,90 % je 0,0090; z 0,90 bi dobili 225 g, kar ni prava masa.
trditev: KEM-SS-1/raztopine#kviz-sol-odstotek
besedilo: »$0{,}90\,\%$ je $0{,}0090$, ne $0{,}90$. Odstotek pred računanjem deli s $100$.« -/
theorem kviz_sol_odstotek : (0.90 / 100 : ℝ) = 0.0090 ∧ (0.0090 : ℝ) ≠ 0.90 ∧ (0.90 * 250 : ℝ) = 225 ∧
    (0.90 / 100 * 250 : ℝ) ≠ 225 := by norm_num

/-- 277,8 je približno 250/0,90; prava masa je `w · m(raztopina)` z `w = 0,0090`.
trditev: KEM-SS-1/raztopine#kviz-sol-deljenje
besedilo: »Maso raztopine si delil z $0{,}90$. Velja $m(\text{topljenec}) = w \cdot m(\text{raztopina})$, pri tem je $w = 0{,}0090$.« -/
theorem kviz_sol_deljenje (t : ℝ) (h : 0.90 / 100 = delez t 250) :
    |(250 / 0.90 : ℝ) - 277.8| ≤ 0.05 ∧ t = 0.0090 * 250 ∧ t ≠ 250 / 0.90 := by
  rw [delez_iff _ _ _ (by norm_num)] at h
  refine ⟨?_, by rw [h]; norm_num, by rw [h]; norm_num⟩
  rw [abs_le]; constructor <;> norm_num

example := kviz_sol_deljenje 2.25 (by norm_num [delez])

/-- Masa soli v 250 g fiziološke raztopine z 0,90 % je 2,25 g.
trditev: KEM-SS-1/raztopine#kviz-sol
besedilo: »$m(\mathrm{NaCl}) = w \cdot m(\text{raztopina}) = 0{,}0090 \cdot 250\,\text{g} = 2{,}25\,\text{g}$.« -/
theorem kviz_sol (t : ℝ) (h : 0.90 / 100 = delez t 250) : t = 0.0090 * 250 ∧ t = 2.25 := by
  rw [delez_iff _ _ _ (by norm_num)] at h
  constructor <;> rw [h] <;> norm_num

example := kviz_sol 2.25 (by norm_num [delez])

end Evklid.Lekcije.KEM_SS_1.Raztopine
