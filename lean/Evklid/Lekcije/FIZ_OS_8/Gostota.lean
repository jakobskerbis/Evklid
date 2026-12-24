/-
vir: content/lessons/FIZ-OS-8/gostota.md
sha256: 543a558143edff49584688224b89dffed632976769b56218bbac4f425ce03299
Model: količine so realna števila v osnovnih enotah SI, enota je faktor (m = kg = 1, cm = m/100, g = kg/1000,
l = (m/10)³, ml = l/1000), zato je »2,7 g/cm³« število 2,7 · (g / cm³). Gostota telesa z maso M in prostornino V je M/V.
Vzgonski zakon je privzet kot definicija: v tekočini z gostoto ρt telo plava, kadar je njegova masa manjša od mase enake
prostornine tekočine (M < ρt · V), potone, kadar je večja, in lebdi, kadar je enaka; pravila o gostotah so iz tega izpeljana.
Pri delno potopljenem telesu je masa izpodrinjene tekočine enaka masi telesa. »≈« in »približno« sta meji napake.
Ni v Leanu: tabelne gostote (merjeni podatki, uporabljeni kot dani), da resnična telesa plavajo ali potonejo (poskus),
merjenje s tehtnico in valjem, iz katere snovi je medalja (»najverjetneje aluminij«: dokazano je le, da se od snovi v tabeli
gostota ujema samo z aluminijem), primerjave z vsakdanjimi predmeti (kocka sladkorja, pol kozarca), helijev balon, odvisnost
gostote od temperature, razširjanje vode pri zmrzovanju, delci snovi, simulacija in laboratorij, navodila, zgodbe.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_OS_8.Gostota

/-- meter -/
noncomputable def m : ℝ := 1
/-- centimeter -/
noncomputable def cm : ℝ := m / 100
/-- kilogram -/
noncomputable def kg : ℝ := 1
/-- gram -/
noncomputable def g : ℝ := kg / 1000
/-- liter: kubični decimeter -/
noncomputable def l : ℝ := (m / 10) ^ 3
/-- mililiter -/
noncomputable def ml : ℝ := l / 1000

/-- Telo z maso M in prostornino V plava v tekočini z gostoto ρt: lažje je od enake prostornine tekočine. -/
def Plava (M V ρt : ℝ) : Prop := M < ρt * V
/-- Telo potone: težje je od enake prostornine tekočine. -/
def Potone (M V ρt : ℝ) : Prop := ρt * V < M
/-- Telo lebdi: enako težko je kot enaka prostornina tekočine. -/
def Lebdi (M V ρt : ℝ) : Prop := M = ρt * V

/-- Gostote iz razdelka 5 v g/cm³: zrak, pluta, les, led, voda, aluminij, železo, baker, svinec, zlato. -/
noncomputable def tabela : List ℝ := [0.0012, 0.24, 0.5, 0.92, 1.0, 2.7, 7.9, 8.9, 11.3, 19.3]

/-! ## Razlaga -/

/-- Razlaga 2: v tabeli aluminija je masa na 1 cm³ povsod 2,7 g, masa pa z velikostjo raste.
trditev: FIZ-OS-8/gostota#aluminij
besedilo: »Večji kos je težji, a v zadnjem stolpcu je vedno isto število.« -/
theorem aluminij : (∀ p ∈ ([(1, 2.7), (2, 5.4), (3, 8.1), (10, 27)] : List (ℝ × ℝ)),
      p.2 * g / (p.1 * cm ^ 3) = 2.7 * (g / cm ^ 3)) ∧
    ∀ ρ V₁ V₂ : ℝ, 0 < ρ → V₁ < V₂ → ρ * V₁ < ρ * V₂ := by
  refine ⟨by norm_num [m, cm, kg, g, l, ml], fun ρ V₁ V₂ h h' => mul_lt_mul_of_pos_left h' h⟩

example := aluminij.1 (2, 5.4) (by simp)
example := aluminij.2 2.7 1 2 (by norm_num) (by norm_num)

/-- Premisli: 4 cm³ železa ima 4·7,9 g = 31,6 g.
trditev: FIZ-OS-8/gostota#zelezo-4
besedilo: »$31{,}6\,\text{g}$. En kubični centimeter železa ima $7{,}9\,\text{g}$, štirje imajo štirikrat toliko: $4 \cdot 7{,}9\,\text{g} = 31{,}6\,\text{g}$.« -/
theorem zelezo_4 (M : ℝ) (h : M / (4 * cm ^ 3) = 7.9 * (g / cm ^ 3)) :
    M = 4 * (7.9 * g) ∧ 4 * (7.9 * g) = 31.6 * g := by
  norm_num [m, cm, kg, g, l, ml] at *
  linarith

example := zelezo_4 0.0316 (by norm_num [m, cm, kg, g, l, ml])

/-- Razlaga 3: gostota je masa na enoto prostornine; ρ = M/V natanko tedaj, ko ima vsaka prostornina x te snovi maso ρ·x
in ima celo telo maso M.
trditev: FIZ-OS-8/gostota#gostota
besedilo: »$$\rho = \frac{m}{V}$$« -/
theorem gostota (M V ρ : ℝ) (hV : V ≠ 0) : ρ = M / V ↔ ∃ f : ℝ → ℝ, (∀ x, f x = ρ * x) ∧ f 1 = ρ ∧ f V = M := by
  constructor
  · rintro rfl
    exact ⟨fun x => M / V * x, fun _ => rfl, by ring, by field_simp⟩
  · rintro ⟨f, hf, -, h⟩
    rw [← h, hf]; field_simp

example := gostota 54 20 2.7 (by norm_num)

/-- Razlaga 3: iz ρ = M/V dobimo M = ρ·V in (ρ ≠ 0) V = M/ρ; vse tri oblike so enakovredne.
trditev: FIZ-OS-8/gostota#tri-oblike
besedilo: »$$m = \rho \cdot V \qquad V = \frac{m}{\rho}$$« -/
theorem tri_oblike (M V ρ : ℝ) (hV : V ≠ 0) (hρ : ρ ≠ 0) :
    (ρ = M / V ↔ M = ρ * V) ∧ (ρ = M / V ↔ V = M / ρ) := by
  constructor
  · rw [eq_div_iff hV, eq_comm]
  · rw [eq_div_iff hV, eq_div_iff hρ, mul_comm]

example := tri_oblike 54 20 2.7 (by norm_num) (by norm_num)

/-- Razlaga 4: 1 g/cm³ = 1000 kg/m³.
trditev: FIZ-OS-8/gostota#enoti
besedilo: »$$1\,\frac{\text{g}}{\text{cm}^3} = 1000\,\frac{\text{kg}}{\text{m}^3}$$« -/
theorem enoti : 1 * (g / cm ^ 3) = 1000 * (kg / m ^ 3) := by norm_num [m, cm, kg, g, l, ml]

/-- Razlaga 4: 1 cm³ vode ima 1 g, torej je gostota 1 g/cm³ = 1000 kg/m³.
trditev: FIZ-OS-8/gostota#gostota-vode
besedilo: »Gostota vode je torej $1\,\text{g/cm}^3$ ali $1000\,\text{kg/m}^3$.« -/
theorem gostota_vode (ρ : ℝ) (h : ρ = 1 * g / (1 * cm ^ 3)) :
    ρ = 1 * (g / cm ^ 3) ∧ ρ = 1000 * (kg / m ^ 3) := by
  subst h; norm_num [m, cm, kg, g, l, ml]

example := gostota_vode 1000 (by norm_num [m, cm, kg, g, l, ml])

/-- Razlaga 6: prostornina (Lebesgueova mera) kvadra z robovi a, b, c je a·b·c, kocka je a = b = c; pri celih robovih je to število
enotskih kock.
trditev: FIZ-OS-8/gostota#kvader
besedilo: »**Prostornina kvadra ali kocke:** izmerimo robove z ravnilom in izračunamo $V = a \cdot b \cdot c$.« -/
theorem kvader (a b c : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) :
    (MeasureTheory.volume (Set.Icc (0 : Fin 3 → ℝ) ![a, b, c])).toReal = a * b * c ∧
      (MeasureTheory.volume (Set.Icc (0 : Fin 3 → ℝ) ![a, a, a])).toReal = a ^ 3 ∧
      ∀ k l n : ℕ, (Finset.range k ×ˢ Finset.range l ×ˢ Finset.range n).card = k * l * n := by
  have v : ∀ x y z : ℝ, 0 ≤ x → 0 ≤ y → 0 ≤ z →
      (MeasureTheory.volume (Set.Icc (0 : Fin 3 → ℝ) ![x, y, z])).toReal = x * y * z := fun x y z hx hy hz => by
    rw [Real.volume_Icc_pi_toReal (by intro i; fin_cases i <;> simpa), Fin.prod_univ_three]
    simp
  refine ⟨v a b c ha hb hc, by rw [v a a a ha ha ha]; ring, fun k l n => ?_⟩
  simp only [Finset.card_product, Finset.card_range]; ring

example := kvader 2.5 1.2 0.4 (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 6: v valju je pri V₁ samo voda, pri V₂ voda in telo; prostornina telesa je razlika.
trditev: FIZ-OS-8/gostota#merilni-valj
besedilo: »Voda se je dvignila natanko za prostornino telesa: $V = V_2 - V_1$.« -/
theorem merilni_valj (V₁ V₂ voda V : ℝ) (h₁ : V₁ = voda) (h₂ : V₂ = voda + V) : V = V₂ - V₁ := by
  rw [h₁, h₂]; ring

example := merilni_valj 200 250 200 50 rfl (by norm_num)

/-- Razlaga 6: M₁ je masa posode, M₂ posode s tekočino; gostota tekočine je (M₂ − M₁)/V.
trditev: FIZ-OS-8/gostota#gostota-tekocine
besedilo: »Razlika obeh mas je masa tekočine, ki jo delimo z odmerjeno prostornino.« -/
theorem gostota_tekocine (M₁ M₂ M V ρ : ℝ) (hV : V ≠ 0) (h : M₂ = M₁ + M) (hρ : M = ρ * V) :
    M = M₂ - M₁ ∧ ρ = (M₂ - M₁) / V := by
  have : M = M₂ - M₁ := by linarith
  exact ⟨this, by rw [← this, hρ]; field_simp⟩

example := gostota_tekocine 100 190 90 100 0.9 (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 7: iz vzgonskega zakona (glej `Plava`) za telo z gostoto M/V, V > 0.
trditev: FIZ-OS-8/gostota#plava-potone
besedilo: »Telo, ki ima manjšo gostoto od tekočine, v njej plava. Telo z večjo gostoto potone. Pri enakih gostotah telo v tekočini lebdi« -/
theorem plava_potone (M V ρt : ℝ) (hV : 0 < V) :
    (Plava M V ρt ↔ M / V < ρt) ∧ (Potone M V ρt ↔ ρt < M / V) ∧ (Lebdi M V ρt ↔ M / V = ρt) :=
  ⟨(div_lt_iff₀ hV).symm, (lt_div_iff₀ hV).symm, (div_eq_iff hV.ne').symm⟩

example := plava_potone 130 50 1 (by norm_num)

/-- Premisli o žogicah: teniška (58 g) plava, zato je njena povprečna gostota pod 1 g/cm³ in prostornina nad 58 cm³.
trditev: FIZ-OS-8/gostota#teniska
besedilo: »Ker je njena povprečna gostota manjša od gostote vode.« -/
theorem teniska (V : ℝ) (hV : 0 < V) (h : Plava (58 * g) (V * cm ^ 3) (1 * (g / cm ^ 3))) :
    58 * g / (V * cm ^ 3) < 1 * (g / cm ^ 3) ∧ 58 < V := by
  have hc : 0 < cm ^ 3 := by norm_num [m, cm, kg, g, l, ml]
  refine ⟨(plava_potone _ _ _ (by positivity)).1.mp h, ?_⟩
  norm_num [Plava, m, cm, kg, g, l, ml] at h
  linarith

example := teniska 140 (by norm_num) (by norm_num [Plava, m, cm, kg, g, l, ml])

/-- Simulacija: led (917 kg/m³) v vodi (1000) plava, v olju (900) potone, ne glede na prostornino.
trditev: FIZ-OS-8/gostota#led-olje
besedilo: »v vodi led plava, v olju potone, ker je gostota olja ($900\,\text{kg/m}^3$) manjša od gostote ledu ($917\,\text{kg/m}^3$). Spremeni še prostornino: kocka se poveča, a plava ali potone enako kot prej.« -/
theorem led_olje (V : ℝ) (hV : 0 < V) : Plava (917 * V) V 1000 ∧ Potone (917 * V) V 900 ∧ (900 : ℝ) < 917 ∧
    ∀ M ρt k : ℝ, 0 < k → (Plava (k * M) (k * V) ρt ↔ Plava M V ρt) ∧ (Potone (k * M) (k * V) ρt ↔ Potone M V ρt) := by
  refine ⟨by unfold Plava; linarith, by unfold Potone; linarith, by norm_num, fun M ρt k hk => ?_⟩
  unfold Plava Potone
  rw [mul_left_comm]
  exact ⟨mul_lt_mul_iff_right₀ hk, mul_lt_mul_iff_right₀ hk⟩

example := (led_olje 2 (by norm_num)).2.2.2 3 1 5 (by norm_num)

/-! ## Primer 1: medalja -/

/-- Primer 1, 1. korak: M = ρ·V da iskano gostoto.
trditev: FIZ-OS-8/gostota#medalja-1
besedilo: »Iščemo gostoto, zato vzamemo $\rho = \dfrac{m}{V}$.« -/
theorem medalja_1 (M V ρ : ℝ) (hV : V ≠ 0) (h : M = ρ * V) : ρ = M / V := (eq_div_iff hV).mpr h.symm

example := medalja_1 54 20 2.7 (by norm_num) (by norm_num)

/-- Primer 1, 2. korak.
trditev: FIZ-OS-8/gostota#medalja-2
besedilo: »Vstavimo: $\rho = \dfrac{54\,\text{g}}{20\,\text{cm}^3} = 2{,}7\,\dfrac{\text{g}}{\text{cm}^3}$.« -/
theorem medalja_2 (ρ : ℝ) (h : 54 * g = ρ * (20 * cm ^ 3)) :
    ρ = 54 * g / (20 * cm ^ 3) ∧ ρ = 2.7 * (g / cm ^ 3) := by
  norm_num [m, cm, kg, g, l, ml] at *
  linarith

example := medalja_2 2700 (by norm_num [m, cm, kg, g, l, ml])

/-- Primer 1, 3. korak: od snovi v tabeli ima gostoto medalje samo aluminij (6. mesto); zlato (zadnje) ima 19,3.
trditev: FIZ-OS-8/gostota#medalja-3
besedilo: »Primerjamo s tabelo: $2{,}7\,\text{g/cm}^3$ ima aluminij, zlato pa $19{,}3\,\text{g/cm}^3$.« -/
theorem medalja_3 : (∀ i : Fin 10, tabela[(i : ℕ)]'(by simp [tabela]) = 54 / 20 ↔ i = 5) ∧
    tabela[9]'(by simp [tabela]) = 19.3 := by
  refine ⟨fun i => ?_, by simp [tabela]⟩
  fin_cases i <;> norm_num [tabela]

/-- Primer 1, 4. korak.
trditev: FIZ-OS-8/gostota#medalja-4
besedilo: »V enoti SI: $2{,}7 \cdot 1000 = 2700\,\text{kg/m}^3$.« -/
theorem medalja_4 : 2.7 * (g / cm ^ 3) = 2.7 * 1000 * (kg / m ^ 3) ∧ (2.7 : ℝ) * 1000 = 2700 := by norm_num [m, cm, kg, g, l, ml]

/-- Primer 1, odgovor: gostota medalje ni gostota zlata; zlata medalja te velikosti bi imela 386 g.
trditev: FIZ-OS-8/gostota#medalja-5
besedilo: »Odgovor: medalja ni iz zlata« -/
theorem medalja_5 : 54 * g / (20 * cm ^ 3) ≠ 19.3 * (g / cm ^ 3) ∧
    19.3 * (g / cm ^ 3) * (20 * cm ^ 3) = 386 * g := by
  norm_num [m, cm, kg, g, l, ml]

/-! ## Primer 2: utež -/

/-- Primer 2, obrazec: kocka z robom a in gostoto ρ ima maso ρ·a³ (a ≠ 0).
trditev: FIZ-OS-8/gostota#formula-2
besedilo: »$V = a^3$, nato $m = \rho \cdot V$« -/
theorem formula_2 (a V M ρ : ℝ) (ha : a ≠ 0) (hV : V = a * a * a) (hρ : ρ = M / V) : V = a ^ 3 ∧ M = ρ * V := by
  have h : V = a ^ 3 := by rw [hV]; ring
  exact ⟨h, by rw [hρ, h]; field_simp⟩

example := formula_2 5 125 987.5 7.9 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 2, 1. korak.
trditev: FIZ-OS-8/gostota#utez-1
besedilo: »Najprej potrebujemo prostornino, saj ni podana: $V = a^3 = 5^3 = 125\,\text{cm}^3$.« -/
theorem utez_1 : (5 * cm) ^ 3 = 5 ^ 3 * cm ^ 3 ∧ (5 : ℝ) ^ 3 = 125 := ⟨by ring, by norm_num⟩

/-- Primer 2, 2. korak.
trditev: FIZ-OS-8/gostota#utez-2
besedilo: »Iščemo maso, zato uporabimo $m = \rho \cdot V$.« -/
theorem utez_2 (M V ρ : ℝ) (hV : V ≠ 0) : ρ = M / V ↔ M = ρ * V := by rw [eq_div_iff hV, eq_comm]

example := utez_2 987.5 125 7.9 (by norm_num)

/-- Primer 2, 3. korak: masa, pri kateri ima kocka z robom 5 cm gostoto 7,9 g/cm³.
trditev: FIZ-OS-8/gostota#utez-3
besedilo: »Vstavimo: $m = 7{,}9\,\dfrac{\text{g}}{\text{cm}^3} \cdot 125\,\text{cm}^3 = 987{,}5\,\text{g}$.« -/
theorem utez_3 (M : ℝ) (h : M / (5 * cm) ^ 3 = 7.9 * (g / cm ^ 3)) :
    M = 7.9 * (g / cm ^ 3) * (125 * cm ^ 3) ∧ M = 987.5 * g := by
  norm_num [m, cm, kg, g, l, ml] at *
  linarith

example := utez_3 0.9875 (by norm_num [m, cm, kg, g, l, ml])

/-- Primer 2, 4. korak: (ρ g/cm³)·(V cm³) = ρ·V g.
trditev: FIZ-OS-8/gostota#utez-4
besedilo: »Enoti $\text{cm}^3$ se pokrajšata, ostane $\text{g}$« -/
theorem utez_4 (ρ V : ℝ) : ρ * (g / cm ^ 3) * (V * cm ^ 3) = ρ * V * g := by
  have : cm ≠ 0 := by norm_num [m, cm, kg, g, l, ml]
  field_simp

/-- Primer 2, odgovor: 987,5 g je približno 1 kg (na 13 g).
trditev: FIZ-OS-8/gostota#utez-5
besedilo: »Odgovor: masa uteži je $987{,}5\,\text{g}$, torej približno $1\,\text{kg}$.« -/
theorem utez_5 : 7.9 * (g / cm ^ 3) * (5 * cm) ^ 3 = 987.5 * g ∧ |987.5 * g - 1 * kg| < 13 * g := by
  norm_num [m, cm, kg, g, l, ml, abs_lt]

/-! ## Primer 3: kamen -/

/-- Primer 3, obrazci: iz odčitkov (voda, voda s telesom) in mase; telo plava natanko pri manjši gostoti.
trditev: FIZ-OS-8/gostota#formula-3
besedilo: »$V = V_2 - V_1$, $\rho = \dfrac{m}{V}$; telo plava, če je $\rho < \rho_{\text{vode}}$« -/
theorem formula_3 (M V V₁ V₂ ρ ρv : ℝ) (hV : 0 < V) (h : V₂ = V₁ + V) (hρ : M = ρ * V) :
    V = V₂ - V₁ ∧ ρ = M / V ∧ (Plava M V ρv ↔ ρ < ρv) := by
  have e : ρ = M / V := by rw [hρ]; field_simp
  exact ⟨by linarith, e, by rw [e]; exact (plava_potone M V ρv hV).1⟩

example := formula_3 130 50 200 250 2.6 1 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, 1. korak.
trditev: FIZ-OS-8/gostota#kamen-1
besedilo: »**Prostornina kamna** je enaka povečanju gladine: $V = 250\,\text{ml} - 200\,\text{ml} = 50\,\text{ml}$. Ker je $1\,\text{ml} = 1\,\text{cm}^3$, je $V = 50\,\text{cm}^3$.« -/
theorem kamen_1 (V : ℝ) (h : 250 * ml = 200 * ml + V) :
    V = 250 * ml - 200 * ml ∧ V = 50 * ml ∧ 1 * ml = 1 * cm ^ 3 ∧ V = 50 * cm ^ 3 := by
  norm_num [m, cm, kg, g, l, ml] at *
  linarith

example := kamen_1 0.00005 (by norm_num [m, cm, kg, g, l, ml])

/-- Primer 3, 2. korak.
trditev: FIZ-OS-8/gostota#kamen-2
besedilo: »**Gostota:** $\rho = \dfrac{m}{V} = \dfrac{130\,\text{g}}{50\,\text{cm}^3} = 2{,}6\,\dfrac{\text{g}}{\text{cm}^3}$.« -/
theorem kamen_2 (ρ : ℝ) (h : 130 * g = ρ * (50 * cm ^ 3)) :
    ρ = 130 * g / (50 * cm ^ 3) ∧ ρ = 2.6 * (g / cm ^ 3) := by
  norm_num [m, cm, kg, g, l, ml] at *
  linarith

example := kamen_2 2600 (by norm_num [m, cm, kg, g, l, ml])

/-- Primer 3, 3. korak: 2,6 > 1, kamen potone (in ne plava).
trditev: FIZ-OS-8/gostota#kamen-3
besedilo: »**Plavanje:** gostota kamna ($2{,}6\,\text{g/cm}^3$) je večja od gostote vode ($1\,\text{g/cm}^3$), zato kamen v vodi **potone**.« -/
theorem kamen_3 : 1 * (g / cm ^ 3) < 2.6 * (g / cm ^ 3) ∧ Potone (130 * g) (50 * cm ^ 3) (1 * (g / cm ^ 3)) ∧
    ¬ Plava (130 * g) (50 * cm ^ 3) (1 * (g / cm ^ 3)) := by
  norm_num [m, cm, kg, g, l, ml, Plava, Potone]

/-- Primer 3, odgovor.
trditev: FIZ-OS-8/gostota#kamen-4
besedilo: »Odgovor: gostota kamna je $2{,}6\,\text{g/cm}^3$; kamen potone« -/
theorem kamen_4 (V ρ : ℝ) (h : 250 * ml = 200 * ml + V) (hρ : ρ = 130 * g / V) :
    ρ = 2.6 * (g / cm ^ 3) ∧ Potone (130 * g) V (1 * (g / cm ^ 3)) := by
  have hV := (kamen_1 V h).2.2.2
  subst hV hρ
  norm_num [m, cm, kg, g, l, ml, Potone]

example := kamen_4 0.00005 2600 (by norm_num [m, cm, kg, g, l, ml]) (by norm_num [m, cm, kg, g, l, ml])

/-! ## Primer 4: svinčena utež -/

/-- Primer 4, 1. korak: iz ρ = M/V (V ≠ 0, ρ ≠ 0) sledi V = M/ρ.
trditev: FIZ-OS-8/gostota#svinec-1
besedilo: »Neznanka je prostornina, zato vzamemo obliko $V = \dfrac{m}{\rho}$.« -/
theorem svinec_1 (M V ρ : ℝ) (hV : V ≠ 0) (hρ : ρ ≠ 0) (h : ρ = M / V) : V = M / ρ :=
  (tri_oblike M V ρ hV hρ).2.mp h

example := svinec_1 1130 100 11.3 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 4, 2. korak: (M g) : (ρ g/cm³) = M/ρ cm³.
trditev: FIZ-OS-8/gostota#svinec-2
besedilo: »Masa je v gramih, gostota v $\mathrm{g/cm^3}$, zato bo prostornina v $\text{cm}^3$.« -/
theorem svinec_2 (M ρ : ℝ) (hρ : ρ ≠ 0) : M * g / (ρ * (g / cm ^ 3)) = M / ρ * cm ^ 3 := by
  have hg : g ≠ 0 := by norm_num [m, cm, kg, g, l, ml]
  have hc : cm ≠ 0 := by norm_num [m, cm, kg, g, l, ml]
  field_simp

example := svinec_2 1130 11.3 (by norm_num)

/-- Primer 4: 100 cm³ = 1 dl (desetina litra), masa pa je večja od kilograma.
trditev: FIZ-OS-8/gostota#svinec-3
besedilo: »$V = 100\,\text{cm}^3$. To je le $1\,\text{dl}$« -/
theorem svinec_3 (V : ℝ) (h : 1130 * g = 11.3 * (g / cm ^ 3) * V) :
    V = 100 * cm ^ 3 ∧ V = 1 * (l / 10) ∧ 1 * kg < 1130 * g := by
  norm_num [m, cm, kg, g, l, ml] at *
  linarith

example := svinec_3 0.0001 (by norm_num [m, cm, kg, g, l, ml])

/-! ## Pogoste napake -/

/-- V/M je prostornina enega grama (mase 1), M/V masa enega cm³ (prostornine 1) snovi z ρ = M/V; pri enakih enotah sta
enaka le, če je M = V.
trditev: FIZ-OS-8/gostota#obratni-ulomek
besedilo: »Dobi pa prostornino enega grama, ne maso enega kubičnega centimetra. Gostota je masa, deljena s prostornino: masa je zgoraj.« -/
theorem obratni_ulomek (M V : ℝ) (hM : 0 < M) (hV : 0 < V) :
    (∀ v : ℝ, 1 = M / V * v ↔ v = V / M) ∧ (∀ x : ℝ, x = M / V * 1 ↔ x = M / V) ∧ (V / M = M / V ↔ M = V) := by
  refine ⟨fun v => ?_, fun x => by rw [mul_one], ?_⟩
  · field_simp; exact eq_comm
  · rw [div_eq_div_iff hM.ne' hV.ne']
    constructor <;> intro h
    · nlinarith
    · rw [h]

example := obratni_ulomek 46 40 (by norm_num) (by norm_num)

/-- Telo iz iste snovi, k-krat večje, ima k-krat maso in isto gostoto; pri enaki prostornini pa ima gostejše telo večjo maso.
trditev: FIZ-OS-8/gostota#tezje-telo
besedilo: »Masa je odvisna od velikosti telesa, gostota pa ne« -/
theorem tezje_telo (M V k : ℝ) (hk : 1 < k) (hM : 0 < M) (hV : 0 < V) :
    M < k * M ∧ k * M / (k * V) = M / V ∧ ∀ M' : ℝ, M < M' ↔ M / V < M' / V := by
  have : 0 < k := by linarith
  refine ⟨by nlinarith, by field_simp, fun M' => (div_lt_div_iff_of_pos_right hV).symm⟩

example := tezje_telo 27 10 2 (by norm_num) (by norm_num) (by norm_num)

/-- V₂ je voda in telo skupaj; pri V₁ ≠ 0 zato V₂ ni prostornina telesa.
trditev: FIZ-OS-8/gostota#koncni-odcitek
besedilo: »Pri merilnem valju je $V_2$ prostornina vode in telesa skupaj. Prostornina telesa je šele razlika $V_2 - V_1$.« -/
theorem koncni_odcitek (V₁ V₂ V : ℝ) (h₁ : V₁ ≠ 0) (h : V₂ = V₁ + V) : V = V₂ - V₁ ∧ V ≠ V₂ := by
  refine ⟨by linarith, fun e => h₁ (by linarith)⟩

example := koncni_odcitek 60 100 40 (by norm_num) (by norm_num)

/-- Mešane enote: število M/V pri masi v kg in V v cm³ je 1000-krat premajhno, pri masi v g in V v litrih 1000-krat
preveliko glede na g/cm³.
trditev: FIZ-OS-8/gostota#mesane-enote
besedilo: »Kdor vstavi maso v $\text{kg}$ in prostornino v $\text{cm}^3$ ali pozabi litre pretvoriti v $\text{cm}^3$, dobi rezultat, ki je $1000$-krat prevelik ali premajhen. Pred računom uskladi enote: $1\,\text{l} = 1000\,\text{cm}^3$, $1\,\text{g/cm}^3 = 1000\,\text{kg/m}^3$ (ne $100$ in ne $10$).« -/
theorem mesane_enote (M V : ℝ) :
    M * kg = M * 1000 * g ∧ M * kg / (V * cm ^ 3) = 1000 * (M / V) * (g / cm ^ 3) ∧
    1000 * (M * g / (V * l)) = M / V * (g / cm ^ 3) ∧ 1 * l = 1000 * cm ^ 3 ∧
    1 * (g / cm ^ 3) = 1000 * (kg / m ^ 3) ∧ 1 * (g / cm ^ 3) ≠ 100 * (kg / m ^ 3) ∧
    1 * (g / cm ^ 3) ≠ 10 * (kg / m ^ 3) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num [m, cm, kg, g, l, ml] <;> ring

/-- Jeklo (7,8 g/cm³) z zračnim prostorom: povprečna gostota je manjša od gostote jekla; telo plava, kadar je zraka dovolj,
čeprav je jeklo skoraj osemkrat gostejše od vode.
trditev: FIZ-OS-8/gostota#votlo-telo
besedilo: »Jeklena ladja plava, čeprav je jeklo skoraj osemkrat gostejše od vode. Za plavanje šteje povprečna gostota celega telesa, skupaj z zrakom v njem.« -/
theorem votlo_telo (Vj Vz : ℝ) (hj : 0 < Vj) (hz : 0 < Vz) :
    (7.8 * Vj + 0.0012 * Vz) / (Vj + Vz) < 7.8 ∧ |(7.8 : ℝ) / 1 - 8| < 0.5 ∧
    (7 * Vj ≤ Vz → Plava (7.8 * Vj + 0.0012 * Vz) (Vj + Vz) 1) := by
  refine ⟨by rw [div_lt_iff₀ (by positivity)]; linarith, by norm_num [abs_lt], fun h => ?_⟩
  unfold Plava; linarith

example := (votlo_telo 1 10 (by norm_num) (by norm_num)).2.2 (by norm_num)

/-! ## Povzetek -/

/-- Povzetek: masa enote prostornine snovi (V = 1) je ρ, za poljubno V pa ρ = M/V.
trditev: FIZ-OS-8/gostota#povzetek-gostota
besedilo: »Gostota pove, kolikšna je masa snovi v enoti prostornine: $\rho = \dfrac{m}{V}$.« -/
theorem povzetek_gostota (masa : ℝ → ℝ) (ρ : ℝ) (h : ∀ V, masa V = V * masa 1) (h₁ : masa 1 = ρ) (V : ℝ) (hV : V ≠ 0) :
    ρ = masa V / V := by
  rw [h V, h₁]; field_simp

example := povzetek_gostota (fun V => V * 2.7) 2.7 (fun _ => by ring) (by norm_num) 10 (by norm_num)

/-- Povzetek: enoti.
trditev: FIZ-OS-8/gostota#povzetek-enoti
besedilo: »Enoti: $\mathrm{kg/m^3}$ in $\mathrm{g/cm^3}$; $1\,\text{g/cm}^3 = 1000\,\text{kg/m}^3$.« -/
theorem povzetek_enoti (x : ℝ) : 1 * (g / cm ^ 3) = 1000 * (kg / m ^ 3) ∧
    x * (g / cm ^ 3) = x * 1000 * (kg / m ^ 3) := by
  constructor <;> norm_num [m, cm, kg, g, l, ml]

/-- Povzetek: obrnjeni obliki.
trditev: FIZ-OS-8/gostota#povzetek-obliki
besedilo: »Iz formule: $m = \rho \cdot V$ in $V = \dfrac{m}{\rho}$.« -/
theorem povzetek_obliki (M V ρ : ℝ) (hV : V ≠ 0) (hρ : ρ ≠ 0) (h : ρ = M / V) : M = ρ * V ∧ V = M / ρ :=
  ⟨(tri_oblike M V ρ hV hρ).1.mp h, (tri_oblike M V ρ hV hρ).2.mp h⟩

example := povzetek_obliki 54 20 2.7 (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: pravilo o plavanju; pri votlem telesu je M skupna masa snovi in zraka, V skupna prostornina.
trditev: FIZ-OS-8/gostota#povzetek-plavanje
besedilo: »Telo z manjšo gostoto od tekočine v njej plava, z večjo potone, z enako lebdi. Pri votlem telesu šteje povprečna gostota.« -/
theorem povzetek_plavanje (Ms Mz Vs Vz ρt : ℝ) (hs : 0 < Vs) (hz : 0 ≤ Vz) :
    (Plava (Ms + Mz) (Vs + Vz) ρt ↔ (Ms + Mz) / (Vs + Vz) < ρt) ∧
    (Potone (Ms + Mz) (Vs + Vz) ρt ↔ ρt < (Ms + Mz) / (Vs + Vz)) ∧
    (Lebdi (Ms + Mz) (Vs + Vz) ρt ↔ (Ms + Mz) / (Vs + Vz) = ρt) :=
  plava_potone _ _ _ (by positivity)

example := povzetek_plavanje 78 0.12 10 100 1 (by norm_num) (by norm_num)

/-! ## Drugače -/

/-- Tribuna: na enakem prostoru P je 500 gledalcev desetkrat gosteje kot 50.
trditev: FIZ-OS-8/gostota#tribuna
besedilo: »Na prvi sedi $50$ gledalcev, razpršenih po vseh vrstah. Na drugi se jih stiska $500$. Prostor je enak, ljudi pa je desetkrat več: druga tribuna je desetkrat bolj »gosta«.« -/
theorem tribuna (P : ℝ) : (500 : ℝ) = 10 * 50 ∧ 500 / P = 10 * (50 / P) := ⟨by norm_num, by ring⟩

/-- Kos z maso ρ·V razrežemo na dela V₁ + V₂ = V: vsak ima isto gostoto kot celota (tudi polovici).
trditev: FIZ-OS-8/gostota#prerezan-kos
besedilo: »Tudi kos snovi lahko prerežeš, pa se gostota ne spremeni.« -/
theorem prerezan_kos (ρ V V₁ V₂ : ℝ) (h₁ : 0 < V₁) (h₂ : 0 < V₂) (h : V = V₁ + V₂) :
    ρ * V = ρ * V₁ + ρ * V₂ ∧ ρ * V₁ / V₁ = ρ * V / V ∧ ρ * V₂ / V₂ = ρ * V / V := by
  have : 0 < V := by linarith
  refine ⟨by rw [h]; ring, ?_, ?_⟩ <;> field_simp

example := prerezan_kos 2.7 10 4 6 (by norm_num) (by norm_num) (by norm_num)

/-- Olje (0,9 g/cm³) v vodi plava pri vsaki prostornini V > 0.
trditev: FIZ-OS-8/gostota#olje
besedilo: »Olje ima gostoto okoli $0{,}9\,\text{g/cm}^3$, torej manjšo od vode, zato plava nad njo.« -/
theorem olje (V : ℝ) (hV : 0 < V) :
    0.9 * (g / cm ^ 3) < 1 * (g / cm ^ 3) ∧ Plava (0.9 * (g / cm ^ 3) * V) V (1 * (g / cm ^ 3)) := by
  norm_num [m, cm, kg, g, l, ml, Plava]
  linarith

example := olje 1 (by norm_num)

/-- Ladja: jeklo (7,8 g/cm³) in zrak (0,0012 g/cm³); povprečna gostota je manjša od 1 natanko tedaj, ko je zraka dovolj
(0,9988·Vz > 6,8·Vj).
trditev: FIZ-OS-8/gostota#ladja
besedilo: »Ladja ni polna jekla: v njej je veliko zraka, zato je *povprečna* gostota celotne ladje manjša od gostote vode.« -/
theorem ladja (Vj Vz : ℝ) (hj : 0 < Vj) (hz : 0 < Vz) :
    (7.8 * Vj + 0.0012 * Vz) / (Vj + Vz) < 1 ↔ 6.8 * Vj < 0.9988 * Vz := by
  rw [div_lt_iff₀ (by positivity)]
  constructor <;> intro h <;> linarith

example := ladja 1 10 (by norm_num) (by norm_num)

/-- Perje in svinec: pri enaki masi M > 0 različni prostornini pomenita različni gostoti, večja prostornina manjšo.
trditev: FIZ-OS-8/gostota#perje
besedilo: »Masa je enaka, prostornina zelo različna, zato je gostota različna.« -/
theorem perje (M V₁ V₂ : ℝ) (hM : 0 < M) (h₂ : 0 < V₂) (h : V₂ < V₁) : M / V₁ < M / V₂ ∧ M / V₁ ≠ M / V₂ :=
  have := div_lt_div_of_pos_left hM h₂ h
  ⟨this, this.ne⟩

example := perje 1 20 0.1 (by norm_num) (by norm_num) (by norm_num)

/-- Bolj natančno: M = ρ·V, dvakratna prostornina ima dvakratno maso, razmerje je stalno.
trditev: FIZ-OS-8/gostota#sorazmerni
besedilo: »To pomeni, da sta masa in prostornina **sorazmerni**: če se prostornina podvoji, se podvoji tudi masa.« -/
theorem sorazmerni (ρ V : ℝ) (hV : V ≠ 0) : ρ * (2 * V) = 2 * (ρ * V) ∧ ρ * (2 * V) / (2 * V) = ρ * V / V := by
  constructor
  · ring
  · field_simp

example := sorazmerni 2.7 10 (by norm_num)

/-- Graf M(V) = ρ·V gre skozi (0, 0), naklon med poljubnima točkama je ρ.
trditev: FIZ-OS-8/gostota#graf
besedilo: »Zato je graf $m(V)$ za eno snov **premica skozi koordinatno izhodišče**, njen naklon pa je ravno gostota:« -/
theorem graf (ρ V₁ V₂ : ℝ) (h : V₁ ≠ V₂) : ρ * 0 = 0 ∧ (ρ * V₂ - ρ * V₁) / (V₂ - V₁) = ρ := by
  have : V₂ - V₁ ≠ 0 := sub_ne_zero.mpr h.symm
  exact ⟨by ring, by field_simp⟩

example := graf 2.7 1 3 (by norm_num)

/-- Naklon (odvod) premice M(V) je M/V = ρ.
trditev: FIZ-OS-8/gostota#naklon
besedilo: »$$\rho = \frac{m}{V} = \text{naklon premice}$$« -/
theorem naklon (M : ℝ → ℝ) (ρ V : ℝ) (hV : V ≠ 0) (h : ∀ x, M x = ρ * x) : ρ = M V / V ∧ M V / V = deriv M V := by
  have e : M = fun x => ρ * x := funext h
  have h1 : M V / V = ρ := by rw [h]; field_simp
  refine ⟨h1.symm, ?_⟩
  rw [h1, e]
  simp

example := naklon (fun x => 2.7 * x) 2.7 10 (by norm_num) (fun _ => rfl)

/-- Premica z ρ₂ je pri vsaki V > 0 nad premico z ρ₁ natanko tedaj, ko je ρ₁ < ρ₂.
trditev: FIZ-OS-8/gostota#strmejsa
besedilo: »Strmejša ko je premica, večja je gostota.« -/
theorem strmejsa (ρ₁ ρ₂ : ℝ) : (∀ V : ℝ, 0 < V → ρ₁ * V < ρ₂ * V) ↔ ρ₁ < ρ₂ :=
  ⟨fun h => by simpa using h 1 one_pos, fun h _ hV => mul_lt_mul_of_pos_right h hV⟩

example := (strmejsa 2.7 7.9).mpr (by norm_num) 3 (by norm_num)

/-- Pretvorba iz definicij: g = 10⁻³ kg, cm³ = 10⁻⁶ m³.
trditev: FIZ-OS-8/gostota#pretvorba
besedilo: »$$1\,\frac{\text{g}}{\text{cm}^3} = \frac{10^{-3}\,\text{kg}}{10^{-6}\,\text{m}^3} = 10^{3}\,\frac{\text{kg}}{\text{m}^3}$$« -/
theorem pretvorba : g = 10 ^ (-3 : ℤ) * kg ∧ cm ^ 3 = 10 ^ (-6 : ℤ) * m ^ 3 ∧
    1 * (g / cm ^ 3) = 10 ^ (-3 : ℤ) * kg / (10 ^ (-6 : ℤ) * m ^ 3) ∧
    10 ^ (-3 : ℤ) * kg / (10 ^ (-6 : ℤ) * m ^ 3) = 10 ^ 3 * (kg / m ^ 3) := by
  norm_num [m, cm, kg, g, l, ml]

/-! ## Preveri se -/

/-- Kviz 1: voda (1 g/cm³) ima 1 kg/l.
trditev: FIZ-OS-8/gostota#voda-kg-l
besedilo: »voda ima $1\,\mathrm{kg/l}$.« -/
theorem voda_kg_l : 1 * (g / cm ^ 3) = 1 * (kg / l) := by norm_num [m, cm, kg, g, l, ml]

/-- Kviz 2: 40/46 ≈ 0,87 je prostornina, deljena z maso, in ni gostota 46/40.
trditev: FIZ-OS-8/gostota#zogica-obrat
besedilo: »To je $\dfrac{40}{46} \approx 0{,}87$: prostornina, deljena z maso. Masa mora biti zgoraj.« -/
theorem zogica_obrat : |(40 : ℝ) / 46 - 0.87| < 0.005 ∧ (40 : ℝ) / 46 ≠ 46 / 40 := by norm_num [abs_lt]

/-- Kviz 2: 46·40 = 1840 ni količnik.
trditev: FIZ-OS-8/gostota#zogica-produkt
besedilo: »To je produkt $46 \cdot 40$. Gostota je količnik, ne produkt.« -/
theorem zogica_produkt : (46 : ℝ) * 40 = 1840 ∧ (46 : ℝ) * 40 ≠ 46 / 40 := by norm_num

/-- Kviz 2: 46 + 40 = 86 ni količnik.
trditev: FIZ-OS-8/gostota#zogica-vsota
besedilo: »To je vsota $46 + 40$« -/
theorem zogica_vsota : (46 : ℝ) + 40 = 86 ∧ (46 : ℝ) + 40 ≠ 46 / 40 := by norm_num

/-- Kviz 2, razlaga: 1,15 g/cm³ je več od vode, žogica potone.
trditev: FIZ-OS-8/gostota#zogica
besedilo: »$\rho = \dfrac{m}{V} = \dfrac{46\,\text{g}}{40\,\text{cm}^3} = 1{,}15\,\text{g/cm}^3$. To je več kot gostota vode, zato žogica potone.« -/
theorem zogica (ρ : ℝ) (h : 46 * g = ρ * (40 * cm ^ 3)) : ρ = 46 * g / (40 * cm ^ 3) ∧
    ρ = 1.15 * (g / cm ^ 3) ∧ 1 * (g / cm ^ 3) < ρ ∧ Potone (46 * g) (40 * cm ^ 3) (1 * (g / cm ^ 3)) := by
  norm_num [m, cm, kg, g, l, ml, Potone] at *
  constructor <;> linarith

example := zogica 1150 (by norm_num [m, cm, kg, g, l, ml])

/-- Kviz 3, razlaga: led plava; mirujoč izpodrine vodo z enako maso (0,92·V = 1·Vp), zato je potopljenega 92 %, več kot
polovica.
trditev: FIZ-OS-8/gostota#led
besedilo: »Telo z manjšo gostoto od tekočine plava. Led ima gostoto $0{,}92\,\text{g/cm}^3$, voda $1\,\text{g/cm}^3$, zato led plava; pod gladino je večji del kocke.« -/
theorem led (V Vp : ℝ) (hV : 0 < V) (h : 0.92 * V = 1 * Vp) :
    Plava (0.92 * V) V 1 ∧ Vp / V = 0.92 ∧ V / 2 < Vp := by
  have e : Vp = 0.92 * V := by linarith
  refine ⟨by unfold Plava; linarith, by rw [e]; field_simp, by linarith⟩

example := led 100 92 (by norm_num) (by norm_num)

/-- Kviz 4: za V = 100 je račun 120 : 100 = 1,2 pravilen, a prava prostornina je 40, zato 1,2 ni prava gostota.
trditev: FIZ-OS-8/gostota#jan-racun
besedilo: »Račun je pravilen za prostornino iz 3. koraka. Napaka je nastala že prej, zato je tudi ta rezultat napačen.« -/
theorem jan_racun (V : ℝ) (h : (100 : ℝ) = 60 + V) : (120 : ℝ) / 100 = 1.2 ∧ V ≠ 100 ∧ 120 / V ≠ 1.2 := by
  have : V = 40 := by linarith
  subst this; norm_num

example := jan_racun 40 (by norm_num)

/-- Kviz 4, razlaga.
trditev: FIZ-OS-8/gostota#jan
besedilo: »$100\,\text{ml}$ je prostornina vode in kamna skupaj. Prostornina kamna je razlika $100\,\text{ml} - 60\,\text{ml} = 40\,\text{cm}^3$, zato je $\rho = \dfrac{120\,\text{g}}{40\,\text{cm}^3} = 3\,\text{g/cm}^3$.« -/
theorem jan (V : ℝ) (h : 100 * ml = 60 * ml + V) :
    V = 100 * ml - 60 * ml ∧ V = 40 * cm ^ 3 ∧ 120 * g / V = 3 * (g / cm ^ 3) := by
  have : V = 40 * cm ^ 3 := by norm_num [m, cm, kg, g, l, ml] at *; linarith
  subst this; norm_num [m, cm, kg, g, l, ml]

example := jan 0.00004 (by norm_num [m, cm, kg, g, l, ml])

/-- Kviz 5: 0,75 l je 750 cm³; masa vode zato ni 0,75 g.
trditev: FIZ-OS-8/gostota#bidon-litri
besedilo: »Tako dobiš, če litrov ne pretvoriš v $\text{cm}^3$: $0{,}75\,\text{l}$ je $750\,\text{cm}^3$.« -/
theorem bidon_litri : 0.75 * l = 750 * cm ^ 3 ∧ 1 * (g / cm ^ 3) * (0.75 * l) ≠ 0.75 * g := by norm_num [m, cm, kg, g, l, ml]

/-- Kviz 5: 0,75·100 = 75; liter ima 1000 cm³.
trditev: FIZ-OS-8/gostota#bidon-sto
besedilo: »Pri pretvorbi si množil s $100$. Liter ima $1000\,\text{cm}^3$.« -/
theorem bidon_sto : (0.75 : ℝ) * 100 = 75 ∧ 1 * l = 1000 * cm ^ 3 ∧ 1 * (g / cm ^ 3) * (0.75 * l) ≠ 75 * g := by
  norm_num [m, cm, kg, g, l, ml]

/-- Kviz 5: 7500 g = 7,5 kg je masa 7,5 litra vode, desetkrat preveč.
trditev: FIZ-OS-8/gostota#bidon-desetkrat
besedilo: »To bi bilo $7{,}5\,\text{kg}$, kar je toliko kot $7{,}5$ litra vode, desetkrat preveč.« -/
theorem bidon_desetkrat : 7500 * g = 7.5 * kg ∧ 1 * (g / cm ^ 3) * (7.5 * l) = 7.5 * kg ∧
    7500 * g = 10 * (1 * (g / cm ^ 3) * (0.75 * l)) := by norm_num [m, cm, kg, g, l, ml]

/-- Kviz 5, razlaga: x ml vode ima x g.
trditev: FIZ-OS-8/gostota#bidon
besedilo: »$V = 0{,}75\,\text{l} = 750\,\text{cm}^3$, $m = \rho \cdot V = 1\,\text{g/cm}^3 \cdot 750\,\text{cm}^3 = 750\,\text{g}$. Masa vode v gramih je pri vodi enaka prostornini v mililitrih.« -/
theorem bidon : 0.75 * l = 750 * cm ^ 3 ∧ 1 * (g / cm ^ 3) * (750 * cm ^ 3) = 750 * g ∧
    ∀ x : ℝ, 1 * (g / cm ^ 3) * (x * ml) = x * g := by
  refine ⟨?_, ?_, fun x => ?_⟩ <;> norm_num [m, cm, kg, g, l, ml]
  ring

end Evklid.Lekcije.FIZ_OS_8.Gostota
