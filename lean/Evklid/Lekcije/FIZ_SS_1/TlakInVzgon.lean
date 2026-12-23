/-
vir: content/lessons/FIZ-SS-1/tlak-in-vzgon.md
sha256: 6f9c0bfc06aa3db5b2cd0b6113ef3f70f259cbf55c417573f5dd65c8bfc12730
Model: količine so realna števila v osnovnih enotah SI, enota je faktor (m = N = kg = 1, cm = m/100, L = m³/1000,
gram = kg/1000, tona = 1000 kg, Pa = N/m², kPa = 1000 Pa, bar = 100 000 Pa), g₀ = 9,8 N/kg (m/s²) kot v lekciji.
Hidrostatični tlak `tlakStolpca` je teža navpičnega stolpca tekočine z osnovno ploskvijo S in višino h, deljena s S; ρ·g·h je iz
tega izpeljan. Skupni tlak v globini h je `skupni` = p₀ + ρ·g·h, sila na ploskev je tlak krat ploščina. Za pokončen kvader je
vzgon razlika sil na spodnjo in zgornjo ploskev in Arhimedov zakon je iz tega izpeljan; za telesa drugih oblik je Arhimedov
zakon privzet: `vzgon ρt g V` je teža tekočine s prostornino V potopljenega dela. Povsem potopljeno telo gre navzgor, lebdi ali
tone, če je vzgon večji, enak ali manjši od teže. Plavanje (mirovanje) pomeni vzgon = teža. »≈«, »približno« in »okoli« so meje
napake polovice zadnjega zapisanega mesta (z ≤, kjer je vrednost točno na polovici).
Ni v Leanu: Arhimedov zakon za poljubno obliko telesa, enakost tlaka v vse smeri in pravokotnost sile (naravna zakona),
neodvisnost tlaka od oblike posode s poševnimi stenami (dokazana je le neodvisnost od ploščine navpičnega stolpca),
odvisnost gostote od temperature, tabela gostot in zračni tlak (merjeni podatki), bolečina v ušesih, oblika jezu, simulacija,
risbe, zgodbe in navodila.
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false
set_option linter.unreachableTactic false
set_option linter.unusedTactic false
set_option linter.unnecessarySeqFocus false

namespace Evklid.Lekcije.FIZ_SS_1.TlakInVzgon

/-- meter -/
noncomputable def m : ℝ := 1
/-- centimeter -/
noncomputable def cm : ℝ := m / 100
/-- liter -/
noncomputable def L : ℝ := m ^ 3 / 1000
/-- newton -/
noncomputable def N : ℝ := 1
/-- paskal -/
noncomputable def Pa : ℝ := N / m ^ 2
/-- kilopaskal -/
noncomputable def kPa : ℝ := 1000 * Pa
/-- bar -/
noncomputable def bar : ℝ := 100000 * Pa
/-- kilogram -/
noncomputable def kg : ℝ := 1
/-- gram -/
noncomputable def gram : ℝ := kg / 1000
/-- tona -/
noncomputable def tona : ℝ := 1000 * kg
/-- težni pospešek 9,8 N/kg -/
noncomputable def g₀ : ℝ := 9.8 * (N / kg)

/-- Teža stolpca tekočine (gostota ρ, osnovna ploskev S, višina h), deljena z osnovno ploskvijo. -/
noncomputable def tlakStolpca (ρ g h S : ℝ) : ℝ := ρ * (S * h) * g / S

/-- Skupni tlak v globini h: zunanji tlak in hidrostatični tlak. -/
noncomputable def skupni (p₀ ρ g h : ℝ) : ℝ := p₀ + ρ * g * h

/-- Vzgon po Arhimedovem zakonu: masa izpodrinjene tekočine ρt·V, pomnožena z g. -/
noncomputable def vzgon (ρt g V : ℝ) : ℝ := (ρt * V) * g

/-- Osnovna ploskev se pokrajša.
pomozno -/
theorem stolpec (ρ g h S : ℝ) (hS : S ≠ 0) : tlakStolpca ρ g h S = ρ * g * h := by
  unfold tlakStolpca; field_simp

/-- Delež potopljenega dela iz ravnovesja vzgona in teže.
pomozno -/
theorem delez (ρ ρt g V Vi : ℝ) (hg : g ≠ 0) (hV : V ≠ 0) (hρ : ρt ≠ 0) :
    vzgon ρt g Vi = ρ * V * g ↔ Vi / V = ρ / ρt := by
  unfold vzgon
  rw [mul_left_inj' hg, div_eq_div_iff hV hρ, mul_comm ρt]

/-- Primerjava vzgona in teže povsem potopljenega telesa je primerjava gostot.
pomozno -/
theorem primerjava (ρ ρt g V : ℝ) (hg : 0 < g) (hV : 0 < V) :
    (ρ * V * g < vzgon ρt g V ↔ ρ < ρt) ∧ (vzgon ρt g V = ρ * V * g ↔ ρ = ρt) ∧ (vzgon ρt g V < ρ * V * g ↔ ρt < ρ) := by
  unfold vzgon
  refine ⟨?_, ?_, ?_⟩
  · rw [mul_lt_mul_iff_left₀ hg, mul_lt_mul_iff_left₀ hV]
  · rw [mul_left_inj' hg.ne', mul_left_inj' hV.ne', eq_comm]
  · rw [mul_lt_mul_iff_left₀ hg, mul_lt_mul_iff_left₀ hV]

/-! ## Razlaga -/

/-- Gostota: ρ = M/V natanko tedaj, ko ima vsaka prostornina x snovi maso ρ·x in celotna prostornina V maso M.
trditev: FIZ-SS-1/tlak-in-vzgon#gostota
besedilo: »$$\rho = \frac{m}{V}$$« -/
theorem gostota (ρ M V : ℝ) (hV : V ≠ 0) : ρ = M / V ↔ ∃ f : ℝ → ℝ, (∀ x, f x = ρ * x) ∧ f 1 = ρ ∧ f V = M := by
  constructor
  · rintro rfl
    exact ⟨fun x => M / V * x, fun _ => rfl, by ring, by field_simp⟩
  · rintro ⟨f, hf, -, h⟩
    rw [← h, hf]; field_simp

example := gostota 1000 2 0.002 (by norm_num)

/-- Enote gostote.
trditev: FIZ-SS-1/tlak-in-vzgon#enote-gostote
besedilo: »$1\,\mathrm{g/cm^3} = 1000\,\mathrm{kg/m^3}$, kar je tudi $1\,\mathrm{kg/L}$« -/
theorem enote_gostote : 1 * (gram / cm ^ 3) = 1000 * (kg / m ^ 3) ∧ 1 * (gram / cm ^ 3) = 1 * (kg / L) := by
  norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀]

/-- Tlak: p = F/S natanko tedaj, ko dobi vsaka ploskev x silo p·x in cela ploskev S silo F.
trditev: FIZ-SS-1/tlak-in-vzgon#tlak
besedilo: »$$p = \frac{F}{S}$$« -/
theorem tlak (p F S : ℝ) (hS : S ≠ 0) : p = F / S ↔ ∃ f : ℝ → ℝ, (∀ x, f x = p * x) ∧ f 1 = p ∧ f S = F := by
  constructor
  · rintro rfl
    exact ⟨fun x => F / S * x, fun _ => rfl, by ring, by field_simp⟩
  · rintro ⟨f, hf, -, h⟩
    rw [← h, hf]; field_simp

example := tlak 15000 600 0.04 (by norm_num)

/-- Enote tlaka: F newtonov na S kvadratnih metrov je F/S paskalov; pretvorba v bare v obe smeri.
trditev: FIZ-SS-1/tlak-in-vzgon#enote-tlaka
besedilo: »$1\,\text{Pa} = 1\,\text{N/m}^2$. Pogosto uporabljamo tudi $1\,\text{bar} = 100\,000\,\text{Pa}$« -/
theorem enote_tlaka (F S x : ℝ) : 1 * Pa = 1 * (N / m ^ 2) ∧ F * N / (S * m ^ 2) = F / S * Pa ∧
    x * bar = x * 100000 * Pa ∧ x * Pa = x / 100000 * bar := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀] <;> ring

/-- Hitri preizkus: teža 600 N na 0,040 m².
trditev: FIZ-SS-1/tlak-in-vzgon#podplati
besedilo: »$600 / 0{,}040 = 15\,000\,\mathrm{Pa}$« -/
theorem podplati (p : ℝ) (h : 600 * N = p * (0.04 * m ^ 2)) : p = 600 * N / (0.04 * m ^ 2) ∧ p = 15000 * Pa := by
  have e : p = 15000 := by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀] at h; linarith
  subst e; norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀]

example := podplati 15000 (by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀])

/-- Plastenka in bidon: iz gostote vode, prostornin 1,5 L in 5 L ter mer dna sledijo vse vrstice tabele; prostornina je
osnovna ploskev krat višina.
trditev: FIZ-SS-1/tlak-in-vzgon#tabela-posodi
besedilo: »| masa vode | $1{,}5\,\mathrm{kg}$ | $5{,}0\,\mathrm{kg}$ | | teža $F_g$ | $14{,}7\,\mathrm{N}$ | $49\,\mathrm{N}$ | | ploščina dna $S$ | $0{,}0050\,\mathrm{m^2}$ | $0{,}020\,\mathrm{m^2}$ | | tlak $F_g/S$ | $2940\,\mathrm{Pa}$ | $2450\,\mathrm{Pa}$ |« -/
theorem tabela_posodi : 1000 * (1.5 * L) = 1.5 * kg ∧ 1000 * (5 * L) = 5 * kg ∧
    1.5 * kg * g₀ = 14.7 * N ∧ 5 * kg * g₀ = 49 * N ∧
    0.005 * m ^ 2 * (0.3 * m) = 1.5 * L ∧ 0.02 * m ^ 2 * (0.25 * m) = 5 * L ∧
    14.7 * N / (0.005 * m ^ 2) = 2940 * Pa ∧ 49 * N / (0.02 * m ^ 2) = 2450 * Pa := by
  norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀]

/-- Primerjava plastenke in bidona: več kot trikrat manj vode, štirikrat manjše dno, večji tlak; pri isti tekočini odloča višina.
trditev: FIZ-SS-1/tlak-in-vzgon#odloca-visina
besedilo: »Presenetljivo zmaga plastenka, čeprav ima več kot trikrat manj vode. Bidon ima res večjo težo vode, a jo razporedi na štirikrat večje dno. Odloča višina vode: $0{,}30\,\mathrm{m}$ proti $0{,}25\,\mathrm{m}$.« -/
theorem odloca_visina : 3 * (1.5 * L) < 5 * L ∧ 14.7 * N < 49 * N ∧ 0.02 * m ^ 2 = 4 * (0.005 * m ^ 2) ∧
    49 * N / (0.02 * m ^ 2) < 14.7 * N / (0.005 * m ^ 2) ∧
    ∀ h₁ h₂ S₁ S₂ : ℝ, 0 < S₁ → 0 < S₂ → (tlakStolpca 1000 g₀ h₁ S₁ < tlakStolpca 1000 g₀ h₂ S₂ ↔ h₁ < h₂) := by
  refine ⟨by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀], by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀], by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀], by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀], ?_⟩
  intro h₁ h₂ S₁ S₂ hS₁ hS₂
  rw [stolpec _ _ _ _ hS₁.ne', stolpec _ _ _ _ hS₂.ne']
  exact mul_lt_mul_iff_right₀ (by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀])

example := odloca_visina.2.2.2.2 0.25 0.3 0.02 0.005 (by norm_num) (by norm_num)

/-- Premisli: ista voda (1,5 L) v valju z višino 0,40 m; dno S₂ je manjše, tlak večji.
trditev: FIZ-SS-1/tlak-in-vzgon#ozek-valj
besedilo: »Tlak naraste. Ista teža $14{,}7\,\mathrm{N}$ pritiska na manjše dno, in to natanko toliko, da je tlak sorazmeren z višino: $\dfrac{0{,}40}{0{,}30} \cdot 2940\,\mathrm{Pa} = 3920\,\mathrm{Pa}$.« -/
theorem ozek_valj (S₂ : ℝ) (h : S₂ * (0.4 * m) = 1.5 * L) : S₂ < 0.005 * m ^ 2 ∧
    14.7 * N / S₂ = 0.4 / 0.3 * (2940 * Pa) ∧ 0.4 / 0.3 * (2940 * Pa) = 3920 * Pa ∧ 2940 * Pa < 3920 * Pa := by
  have e : S₂ = 0.00375 := by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀] at h; linarith
  subst e; norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀]

example := ozek_valj 0.00375 (by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀])

/-- Stolpec tekočine s presekom S in višino h: prostornina kvadra a × b × h s ploščino preseka S = a·b (mera množice).
trditev: FIZ-SS-1/tlak-in-vzgon#stolpec-prostornina
besedilo: »prostornina: $V = S\,h$,« -/
theorem stolpec_prostornina (a b h S V : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (hh : 0 ≤ h) (hS : S = a * b)
    (hV : V = (MeasureTheory.volume (Set.Icc 0 a ×ˢ Set.Icc 0 b ×ˢ Set.Icc 0 h : Set (ℝ × ℝ × ℝ))).toReal) : V = S * h := by
  rw [hV, hS, MeasureTheory.Measure.volume_eq_prod, MeasureTheory.Measure.prod_prod, MeasureTheory.Measure.volume_eq_prod,
    MeasureTheory.Measure.prod_prod, ENNReal.toReal_mul, ENNReal.toReal_mul]
  simp [ha, hb, hh, mul_assoc]

example := stolpec_prostornina 1 2 3 2 _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) rfl

/-- Stolpec: masa iz gostote ρ = M/V.
trditev: FIZ-SS-1/tlak-in-vzgon#stolpec-masa
besedilo: »masa: $m = \rho\,V = \rho\,S\,h$,« -/
theorem stolpec_masa (ρ M V S h : ℝ) (hV₀ : V ≠ 0) (hρ : ρ = M / V) (hV : V = S * h) : M = ρ * V ∧ ρ * V = ρ * S * h := by
  refine ⟨by rw [hρ]; field_simp, by rw [hV]; ring⟩

example := stolpec_masa 1000 2000 2 1 2 (by norm_num) (by norm_num) (by norm_num)

/-- Stolpec: teža.
trditev: FIZ-SS-1/tlak-in-vzgon#stolpec-teza
besedilo: »teža: $F_g = m g = \rho\,S\,h\,g$.« -/
theorem stolpec_teza (ρ M S h g Fg : ℝ) (hM : M = ρ * (S * h)) (hF : Fg = M * g) : Fg = M * g ∧ M * g = ρ * S * h * g :=
  ⟨hF, by rw [hM]; ring⟩

example := stolpec_teza 1000 2000 1 2 9.8 19600 (by norm_num) (by norm_num)

/-- Hidrostatični tlak iz teže stolpca.
trditev: FIZ-SS-1/tlak-in-vzgon#hidrostaticni
besedilo: »$$p_h = \frac{F_g}{S} = \rho\,g\,h$$« -/
theorem hidrostaticni (ρ g h S V M Fg p : ℝ) (hS : S ≠ 0) (hV : V = S * h) (hM : M = ρ * V) (hF : Fg = M * g)
    (hp : p = Fg / S) : p = Fg / S ∧ Fg / S = ρ * g * h := by
  refine ⟨hp, ?_⟩
  rw [hF, hM, hV]; field_simp

example := hidrostaticni 1000 9.8 0.3 0.005 0.0015 1.5 14.7 2940 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Ploščina ni pomembna; preizkus na plastenki.
trditev: FIZ-SS-1/tlak-in-vzgon#preizkus-plastenka
besedilo: »Ploščina $S$ se je pokrajšala, zato širina posode ni pomembna. Preveri na plastenki: $1000 \cdot 9{,}8 \cdot 0{,}30 = 2940\,\mathrm{Pa}$, enako kot v tabeli.« -/
theorem preizkus_plastenka : (∀ ρ g h S₁ S₂ : ℝ, S₁ ≠ 0 → S₂ ≠ 0 → tlakStolpca ρ g h S₁ = tlakStolpca ρ g h S₂) ∧
    1000 * g₀ * (0.3 * m) = 2940 * Pa ∧ 1000 * g₀ * (0.3 * m) = 14.7 * N / (0.005 * m ^ 2) := by
  refine ⟨fun ρ g h S₁ S₂ h₁ h₂ => by rw [stolpec _ _ _ _ h₁, stolpec _ _ _ _ h₂], ?_, ?_⟩ <;> norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀]

example := preizkus_plastenka.1 1000 9.8 0.3 1 2 (by norm_num) (by norm_num)

/-- Hitri preizkus: razlika tlakov v vodi na 1,0 m, v vsaki globini h; do 10 kPa manjka 200 Pa.
trditev: FIZ-SS-1/tlak-in-vzgon#en-meter
besedilo: »$1000 \cdot 9{,}8 \cdot 1{,}0 = 9800\,\mathrm{Pa}$, skoraj $10\,\mathrm{kPa}$« -/
theorem en_meter (h S : ℝ) (hS : S ≠ 0) : tlakStolpca 1000 g₀ (h + 1 * m) S - tlakStolpca 1000 g₀ h S = 1000 * g₀ * (1 * m) ∧
    1000 * g₀ * (1 * m) = 9800 * Pa ∧ 10 * kPa - 9800 * Pa = 200 * Pa := by
  rw [stolpec _ _ _ _ hS, stolpec _ _ _ _ hS]
  refine ⟨by ring, ?_, ?_⟩ <;> norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀]

example := en_meter 3 1 (by norm_num)

/-- Skupni tlak: na osnovno ploskev S deluje sila zraka p₀·S in teža stolpca tekočine.
trditev: FIZ-SS-1/tlak-in-vzgon#skupni-tlak
besedilo: »$$p = p_0 + \rho\,g\,h$$« -/
theorem skupni_tlak (p p₀ ρ g h S : ℝ) (hS : S ≠ 0) (hp : p * S = p₀ * S + ρ * (S * h) * g) : p = p₀ + ρ * g * h := by
  have : p * S = (p₀ + ρ * g * h) * S := by rw [hp]; ring
  exact mul_right_cancel₀ hS this

example := skupni_tlak 119600 100000 1000 9.8 2 0.5 (by norm_num) (by norm_num)

/-- Slika: voda na 10 m in 20 m; hidrostatični del se podvoji, skupni ne; polna premica je v vsaki globini za p₀ = 100 kPa
nad črtkano in ima isti strmini, ki naraščata z gostoto.
trditev: FIZ-SS-1/tlak-in-vzgon#graf-tlaka
besedilo: »Na sliki je voda na globini $10\,\mathrm{m}$: hidrostatični tlak je $98\,\mathrm{kPa}$, skupni $198\,\mathrm{kPa}$. V aplikaciji premakni drsnik za globino na $20\,\mathrm{m}$. Opazi, da se hidrostatični tlak podvoji na $196\,\mathrm{kPa}$, skupni pa naraste le na $296\,\mathrm{kPa}$, ker zračni del ostane enak. Nato povečaj gostoto: obe premici postaneta strmejši, in to za enako, ter ostaneta ravni; polna je vedno za $100\,\mathrm{kPa}$ nad črtkano.« -/
theorem graf_tlaka : 1000 * g₀ * (10 * m) = 98 * kPa ∧ skupni (100 * kPa) 1000 g₀ (10 * m) = 198 * kPa ∧
    1000 * g₀ * (20 * m) = 196 * kPa ∧ 196 * kPa = 2 * (98 * kPa) ∧ skupni (100 * kPa) 1000 g₀ (20 * m) = 296 * kPa ∧
    (∀ ρ h, skupni (100 * kPa) ρ g₀ h - ρ * g₀ * h = 100 * kPa) ∧
    (∀ ρ h₁ h₂, skupni (100 * kPa) ρ g₀ h₂ - skupni (100 * kPa) ρ g₀ h₁ = ρ * g₀ * (h₂ - h₁)) ∧
    ∀ ρ₁ ρ₂, ρ₁ < ρ₂ ↔ ρ₁ * g₀ < ρ₂ * g₀ := by
  refine ⟨?_, ?_, ?_, ?_, ?_, fun ρ h => ?_, fun ρ h₁ h₂ => ?_, fun ρ₁ ρ₂ => ?_⟩
  · norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀]
  · norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, skupni]
  · norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀]
  · norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀]
  · norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, skupni]
  · unfold skupni; ring
  · unfold skupni; ring
  · exact (mul_lt_mul_iff_left₀ (by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀])).symm

/-- Hitri preizkus: na gladini (h = 0) je skupni tlak p₀; premica gre skozi izhodišče le pri p₀ = 0.
trditev: FIZ-SS-1/tlak-in-vzgon#na-gladini
besedilo: »Na gladini je tlak že $p_0$, ne nič.« -/
theorem na_gladini (p₀ ρ g : ℝ) : skupni p₀ ρ g 0 = p₀ ∧ (skupni p₀ ρ g 0 = 0 ↔ p₀ = 0) := by simp [skupni]

/-- Hidrostatični tlak je za vsako ploščino dna (in s tem vsako količino tekočine) enak ρ·g·h.
trditev: FIZ-SS-1/tlak-in-vzgon#odvisnost
besedilo: »Odvisen je samo od globine, gostote tekočine in $g$, **ne** od oblike posode ali količine tekočine.« -/
theorem odvisnost (ρ g h S₁ S₂ : ℝ) (h₁ : S₁ ≠ 0) (h₂ : S₂ ≠ 0) :
    tlakStolpca ρ g h S₁ = ρ * g * h ∧ tlakStolpca ρ g h S₂ = ρ * g * h := ⟨stolpec _ _ _ _ h₁, stolpec _ _ _ _ h₂⟩

example := odvisnost 1000 9.8 0.3 0.005 0.02 (by norm_num) (by norm_num)

/-- Vzgon: spodnja ploskev je globlje (h₁ < h₂), zato je tlak tam večji in sila navzgor večja od sile navzdol (ρ, g, S > 0).
trditev: FIZ-SS-1/tlak-in-vzgon#vzrok-vzgona
besedilo: »na spodnjo ploskev telesa deluje večji tlak (večja globina) kot na zgornjo, zato je sila navzgor večja od sile navzdol.« -/
theorem vzrok_vzgona (p₀ ρ g S h₁ h₂ : ℝ) (hρ : 0 < ρ) (hg : 0 < g) (hS : 0 < S) (h : h₁ < h₂) :
    skupni p₀ ρ g h₁ < skupni p₀ ρ g h₂ ∧ skupni p₀ ρ g h₁ * S < skupni p₀ ρ g h₂ * S := by
  have e : skupni p₀ ρ g h₁ < skupni p₀ ρ g h₂ := by
    have := mul_lt_mul_of_pos_left h (mul_pos hρ hg)
    unfold skupni; linarith
  exact ⟨e, mul_lt_mul_of_pos_right e hS⟩

example := vzrok_vzgona 100000 1000 9.8 0.01 0.2 0.3 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Kocka z robom 0,10 m v vodi: sili na zgornjo in spodnjo ploskev ter razlika.
trditev: FIZ-SS-1/tlak-in-vzgon#kocka-sili
besedilo: »Na sliki je zgornja ploskev kocke z robom $0{,}10\,\mathrm{m}$ na globini $0{,}20\,\mathrm{m}$, spodnja na $0{,}30\,\mathrm{m}$. Sila hidrostatičnega tlaka na zgornjo ploskev je $F_1 = 19{,}6\,\mathrm{N}$, na spodnjo $F_2 = 29{,}4\,\mathrm{N}$, razlika je $9{,}8\,\mathrm{N}$« -/
theorem kocka_sili : 0.2 * m + 0.1 * m = 0.3 * m ∧ 1000 * g₀ * (0.2 * m) * (0.1 * m) ^ 2 = 19.6 * N ∧
    1000 * g₀ * (0.3 * m) * (0.1 * m) ^ 2 = 29.4 * N ∧ 29.4 * N - 19.6 * N = 9.8 * N := by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀]

/-- Kocka z robom 0,10 m v poljubni globini h (tudi z zračnim tlakom p₀): razlika sil je 9,8 N in je teža litra vode, ki napolni
prostor kocke; obe sili narasteta za enako.
trditev: FIZ-SS-1/tlak-in-vzgon#kocka-globlje
besedilo: »Opazi, da se obe puščici daljšata za enako, zato njuna razlika ostane $9{,}8\,\mathrm{N}$. Toliko je teža litra vode, ki bi napolnil prostor kocke.« -/
theorem kocka_globlje (p₀ h d : ℝ) :
    skupni p₀ 1000 g₀ (h + 0.1 * m) * (0.1 * m) ^ 2 - skupni p₀ 1000 g₀ h * (0.1 * m) ^ 2 = 9.8 * N ∧
    skupni p₀ 1000 g₀ (h + d + 0.1 * m) * (0.1 * m) ^ 2 - skupni p₀ 1000 g₀ (h + 0.1 * m) * (0.1 * m) ^ 2 =
      skupni p₀ 1000 g₀ (h + d) * (0.1 * m) ^ 2 - skupni p₀ 1000 g₀ h * (0.1 * m) ^ 2 ∧
    (0.1 * m) ^ 3 = 1 * L ∧ vzgon 1000 g₀ (1 * L) = 9.8 * N := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, skupni]; ring
  · unfold skupni; ring
  · norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀]
  · norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, vzgon]

/-- Arhimedov zakon za pokončen kvader (presek S, potopljena višina a, zgornja ploskev v globini d): razlika sil tlaka je
teža Mt·g izpodrinjene tekočine in enaka ρt·g·Vi.
trditev: FIZ-SS-1/tlak-in-vzgon#arhimed
besedilo: »Vzgon je enak teži izpodrinjene tekočine:« -/
theorem arhimed (p₀ ρt g S a d Vi Mt : ℝ) (hV : Vi = S * a) (hM : Mt = ρt * Vi) :
    skupni p₀ ρt g (d + a) * S - skupni p₀ ρt g d * S = Mt * g ∧ Mt * g = ρt * g * Vi := by
  subst hM hV
  unfold skupni; constructor <;> ring

example := arhimed 100000 1000 9.8 0.01 0.1 0.2 0.001 1 (by norm_num) (by norm_num)

/-- Arhimedov zakon kot obrazec: izpodrinjena tekočina ima maso Mt in gostoto ρt = Mt/Vi, vzgon je njena teža.
trditev: FIZ-SS-1/tlak-in-vzgon#arhimed-obrazec
besedilo: »$$F_v = \rho_t\,g\,V_i$$« -/
theorem arhimed_obrazec (Fv Mt ρt g Vi : ℝ) (hV : Vi ≠ 0) (hρ : ρt = Mt / Vi) (hF : Fv = Mt * g) : Fv = ρt * g * Vi := by
  rw [hF, hρ]; field_simp

example := arhimed_obrazec 9.8 1 1000 9.8 0.001 (by norm_num) (by norm_num) (by norm_num)

/-- Hitri preizkus: plastenka s prostornino 0,5 L v vodi.
trditev: FIZ-SS-1/tlak-in-vzgon#vzgon-plastenka
besedilo: »$1000 \cdot 9{,}8 \cdot 0{,}0005 = 4{,}9\,\mathrm{N}$« -/
theorem vzgon_plastenka : vzgon 1000 g₀ (0.5 * L) = 1000 * g₀ * (0.0005 * m ^ 3) ∧
    1000 * g₀ * (0.0005 * m ^ 3) = 4.9 * N := by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, vzgon]

/-- Čolniček: večja izpodrinjena prostornina, večji vzgon; tekočina z ρt > 0 lahko uravnovesi vsako težo M·g pri Vi = M/ρt.
trditev: FIZ-SS-1/tlak-in-vzgon#colnicek
besedilo: »Večja izpodrinjena prostornina $V_i$ pomeni večji vzgon, ki zdaj lahko uravnovesi težo.« -/
theorem colnicek (ρt g : ℝ) (hρ : 0 < ρt) (hg : 0 < g) : (∀ V₁ V₂, V₁ < V₂ ↔ vzgon ρt g V₁ < vzgon ρt g V₂) ∧
    ∀ M, vzgon ρt g (M / ρt) = M * g := by
  unfold vzgon
  refine ⟨fun V₁ V₂ => ?_, fun M => by field_simp⟩
  rw [mul_lt_mul_iff_left₀ hg, mul_lt_mul_iff_right₀ hρ]

example := colnicek 1000 9.8 (by norm_num) (by norm_num)

/-- Povsem potopljeno telo z manjšo gostoto: vzgon je večji od teže; ravnovesje (plavanje) je možno pri manjšem delu Vi < V.
trditev: FIZ-SS-1/tlak-in-vzgon#manjsa-gostota
besedilo: »$\rho < \rho_t$: vzgon je večji od teže, telo priplava na površje in plava,« -/
theorem manjsa_gostota (ρ ρt g V : ℝ) (hρ : 0 < ρ) (hg : 0 < g) (hV : 0 < V) (h : ρ < ρt) :
    ρ * V * g < vzgon ρt g V ∧ ∃ Vi, 0 < Vi ∧ Vi < V ∧ vzgon ρt g Vi = ρ * V * g := by
  have ht : 0 < ρt := hρ.trans h
  refine ⟨(primerjava ρ ρt g V hg hV).1.mpr h, ρ * V / ρt, by positivity, ?_, ?_⟩
  · rw [div_lt_iff₀ ht, mul_comm V]; exact mul_lt_mul_of_pos_right h hV
  · unfold vzgon; field_simp

example := manjsa_gostota 920 1000 9.8 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Povsem potopljeno telo z enako gostoto: vzgon je enak teži.
trditev: FIZ-SS-1/tlak-in-vzgon#enaka-gostota
besedilo: »$\rho = \rho_t$: vzgon je enak teži, telo lebdi,« -/
theorem enaka_gostota (ρ ρt g V : ℝ) (h : ρ = ρt) : vzgon ρt g V = ρ * V * g ∧ vzgon ρt g V - ρ * V * g = 0 := by
  subst h; unfold vzgon; simp

example := enaka_gostota 1000 1000 9.8 1 rfl

/-- Povsem potopljeno telo z večjo gostoto: vzgon je manjši od teže, tudi če izpodriva le del Vi ≤ V.
trditev: FIZ-SS-1/tlak-in-vzgon#vecja-gostota
besedilo: »$\rho > \rho_t$: vzgon je manjši od teže, telo potone.« -/
theorem vecja_gostota (ρ ρt g V : ℝ) (ht : 0 < ρt) (hg : 0 < g) (hV : 0 < V) (h : ρt < ρ) :
    vzgon ρt g V < ρ * V * g ∧ ∀ Vi ≤ V, vzgon ρt g Vi < ρ * V * g := by
  have e := (primerjava ρ ρt g V hg hV).2.2.mpr h
  refine ⟨e, fun Vi hi => lt_of_le_of_lt ?_ e⟩
  unfold vzgon
  exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hi ht.le) hg.le

example := (vecja_gostota 7800 1000 9.8 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 0.5 (by norm_num)

/-- Plavajoče telo: enakost vzgona Fv = ρt·Vi·g in teže Fg = ρ·V·g, krajšanje g.
trditev: FIZ-SS-1/tlak-in-vzgon#plavanje
besedilo: »Pri plavajočem telesu je vzgon enak teži telesa: $F_v = F_g$, torej $\rho_t\,g\,V_i = \rho\,g\,V$« -/
theorem plavanje (Fv Fg ρ ρt g V Vi : ℝ) (hg : g ≠ 0) (hv : Fv = vzgon ρt g Vi) (ht : Fg = ρ * V * g) (h : Fv = Fg) :
    ρt * g * Vi = ρ * g * V ∧ ρt * Vi = ρ * V := by
  rw [hv, ht, vzgon] at h
  exact ⟨by linarith, mul_right_cancel₀ hg h⟩

example := plavanje 9.8 9.8 500 1000 9.8 0.002 0.001 (by norm_num) (by norm_num [vzgon]) (by norm_num) rfl

/-- Delež potopljenega dela plavajočega telesa, v obe smeri.
trditev: FIZ-SS-1/tlak-in-vzgon#delez-potopljen
besedilo: »$$\frac{V_i}{V} = \frac{\rho}{\rho_t}$$« -/
theorem delez_potopljen (ρ ρt g V Vi : ℝ) (hg : g ≠ 0) (hV : V ≠ 0) (hρ : ρt ≠ 0) :
    vzgon ρt g Vi = ρ * V * g ↔ Vi / V = ρ / ρt := delez ρ ρt g V Vi hg hV hρ

example := delez_potopljen 920 1025 9.8 1025 920 (by norm_num) (by norm_num) (by norm_num)

/-- Slika: deleži pri gostotah 920, 600 in 1000 kg/m³ v morju (1025 kg/m³), zaokroženo na odstotek.
trditev: FIZ-SS-1/tlak-in-vzgon#slika-delezi
besedilo: »Slika kaže led z gostoto $920\,\mathrm{kg/m^3}$: pod gladino je $90\,\%$ kvadra. V aplikaciji zmanjšaj gostoto telesa na $600\,\mathrm{kg/m^3}$ (les). Opazi, da se kvader dvigne in je pod gladino le še $59\,\%$. Pri $1000\,\mathrm{kg/m^3}$ je pod gladino že $98\,\%$ kvadra.« -/
theorem slika_delezi (V Vi₁ Vi₂ Vi₃ : ℝ) (hV : 0 < V) (h₁ : vzgon 1025 g₀ Vi₁ = 920 * V * g₀)
    (h₂ : vzgon 1025 g₀ Vi₂ = 600 * V * g₀) (h₃ : vzgon 1025 g₀ Vi₃ = 1000 * V * g₀) :
    |Vi₁ / V - 0.9| < 0.005 ∧ |Vi₂ / V - 0.59| < 0.005 ∧ |Vi₃ / V - 0.98| < 0.005 ∧ Vi₂ < Vi₁ := by
  have hg : g₀ ≠ 0 := by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀]
  have e₁ := (delez _ _ _ _ _ hg hV.ne' (by norm_num)).mp h₁
  have e₂ := (delez _ _ _ _ _ hg hV.ne' (by norm_num)).mp h₂
  have e₃ := (delez _ _ _ _ _ hg hV.ne' (by norm_num)).mp h₃
  have e : Vi₂ / V < Vi₁ / V := by rw [e₁, e₂]; norm_num
  rw [e₁, e₂, e₃]
  exact ⟨by norm_num [abs_lt], by norm_num [abs_lt], by norm_num [abs_lt], (div_lt_div_iff_of_pos_right hV).mp e⟩

example := slika_delezi 1025 920 600 1000 (by norm_num) (by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, vzgon]) (by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, vzgon])
  (by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, vzgon])

/-- Hitri preizkus: kapljica olja s prostornino V pod vodo: vzgon je večji od teže.
trditev: FIZ-SS-1/tlak-in-vzgon#kapljica
besedilo: »Priplava na površje, ker ima manjšo gostoto kot voda.)« -/
theorem kapljica (V : ℝ) (hV : 0 < V) : (920 : ℝ) < 1000 ∧ 920 * V * g₀ < vzgon 1000 g₀ V := by
  refine ⟨by norm_num, (primerjava 920 1000 g₀ V (by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀]) hV).1.mpr (by norm_num)⟩

example := kapljica 0.000001 (by norm_num)

/-! ## Primer 1: na dnu morja -/

/-- Primer 1, obrazec: teža stolpca in sila zraka na ploskev S.
trditev: FIZ-SS-1/tlak-in-vzgon#morje-obrazec
besedilo: »$p_h = \rho\,g\,h$, skupni tlak $p = p_0 + p_h$« -/
theorem morje_obrazec (p ph p₀ ρ g h S : ℝ) (hS : S ≠ 0) (h₁ : ph = tlakStolpca ρ g h S) (h₂ : p * S = p₀ * S + ph * S) :
    ph = ρ * g * h ∧ p = p₀ + ph :=
  ⟨by rw [h₁, stolpec _ _ _ _ hS], mul_right_cancel₀ hS (by rw [h₂]; ring)⟩

example := morje_obrazec 119600 19600 100000 1000 9.8 2 1 (by norm_num) (by norm_num [tlakStolpca]) (by norm_num)

/-- Primer 1, 2. korak.
trditev: FIZ-SS-1/tlak-in-vzgon#morje-2
besedilo: »Vstavimo: $p_h = 1025 \cdot 9{,}8 \cdot 4{,}0 = 40\,180\,\text{Pa} \approx 4{,}0 \cdot 10^4\,\text{Pa}$« -/
theorem morje_2 (S : ℝ) (hS : S ≠ 0) : tlakStolpca 1025 g₀ (4 * m) S = 1025 * g₀ * (4 * m) ∧
    1025 * g₀ * (4 * m) = 40180 * Pa ∧ |40180 * Pa - 4.0 * 10 ^ 4 * Pa| < 0.05 * 10 ^ 4 * Pa := by
  rw [stolpec _ _ _ _ hS]; norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, abs_lt]

example := morje_2 1 (by norm_num)

/-- Primer 1, 3. korak: natančna vrednost 40 180 Pa.
trditev: FIZ-SS-1/tlak-in-vzgon#morje-3
besedilo: »To je približno $40\,\text{kPa}$ ali $0{,}4\,\text{bar}$.« -/
theorem morje_3 : |1025 * g₀ * (4 * m) - 40 * kPa| < 0.5 * kPa ∧ |1025 * g₀ * (4 * m) - 0.4 * bar| < 0.05 * bar ∧
    40 * kPa = 0.4 * bar := by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, abs_lt]

/-- Primer 1, 4. korak.
trditev: FIZ-SS-1/tlak-in-vzgon#morje-4
besedilo: »Skupni tlak dobimo, ko prištejemo še zračni tlak, ki pritiska na gladino: $p \approx 100\,000 + 40\,000 = 140\,000\,\text{Pa}$.« -/
theorem morje_4 : 100000 * Pa + 40000 * Pa = 140000 * Pa ∧
    |skupni (100000 * Pa) 1025 g₀ (4 * m) - 140000 * Pa| < 5000 * Pa := by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, skupni, abs_lt]

/-- Primer 1, odgovor: razlika tlakov med dnom in gladino ter skupni tlak.
trditev: FIZ-SS-1/tlak-in-vzgon#morje-odgovor
besedilo: »na dnu je tlak za približno $40\,\text{kPa}$ večji kot na gladini, skupaj okoli $1{,}4\,\text{bar}$« -/
theorem morje_odgovor (p₀ : ℝ) : |skupni p₀ 1025 g₀ (4 * m) - skupni p₀ 1025 g₀ 0 - 40 * kPa| < 0.5 * kPa ∧
    |skupni (100000 * Pa) 1025 g₀ (4 * m) - 1.4 * bar| < 0.05 * bar := by
  constructor
  · have : skupni p₀ 1025 g₀ (4 * m) - skupni p₀ 1025 g₀ 0 - 40 * kPa = 180 := by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, skupni]
    rw [this]; norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀]
  · norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, skupni, abs_lt]

/-- Primer 1, odgovor: na vsakih 10 m globine tlak v vodi naraste za 0,98 bar (morje: 1,0045 bar).
trditev: FIZ-SS-1/tlak-in-vzgon#deset-metrov
besedilo: »Za vsakih približno $10\,\text{m}$ globine v vodi tlak naraste za okoli $1\,\text{bar}$.« -/
theorem deset_metrov (p₀ h : ℝ) : |skupni p₀ 1000 g₀ (h + 10 * m) - skupni p₀ 1000 g₀ h - 1 * bar| < 0.05 * bar ∧
    |skupni p₀ 1025 g₀ (h + 10 * m) - skupni p₀ 1025 g₀ h - 1 * bar| < 0.05 * bar := by
  have e : ∀ ρ : ℝ, skupni p₀ ρ g₀ (h + 10 * m) - skupni p₀ ρ g₀ h = ρ * g₀ * (10 * m) := by
    intro ρ; unfold skupni; ring
  rw [e, e]; norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, abs_lt]

/-! ## Primer 2: kocka v olju -/

/-- Primer 2, obrazec: kocka z gostoto ρ visi na silomeru in miruje; sila silomera in vzgon uravnovesita težo.
trditev: FIZ-SS-1/tlak-in-vzgon#olje-obrazec
besedilo: »$F_v = \rho_t\,g\,V_i$, $F_g = \rho\,g\,V$, odčitek $F_s = F_g - F_v$« -/
theorem olje_obrazec (Fv Fg Fs ρ ρt g V Vi M : ℝ) (hv : Fv = vzgon ρt g Vi) (hM : M = ρ * V) (ht : Fg = M * g)
    (mir : Fs + Fv - Fg = 0) : Fv = ρt * g * Vi ∧ Fg = ρ * g * V ∧ Fs = Fg - Fv :=
  ⟨by rw [hv, vzgon]; ring, by rw [ht, hM]; ring, by linarith⟩

example := olje_obrazec 9.8 19.6 9.8 2000 1000 9.8 0.001 0.001 2 (by norm_num [vzgon]) (by norm_num) (by norm_num)
  (by norm_num)

/-- Primer 2, 1. korak.
trditev: FIZ-SS-1/tlak-in-vzgon#olje-1
besedilo: »Rob v metrih: $a = 0{,}050\,\text{m}$, prostornina $V = a^3 = 1{,}25 \cdot 10^{-4}\,\text{m}^3$ (to je $125\,\text{cm}^3$).« -/
theorem olje_1 : 5 * cm = 0.05 * m ∧ (5 * cm) ^ 3 = 1.25 * 10 ^ (-4 : ℤ) * m ^ 3 ∧ (5 * cm) ^ 3 = 125 * cm ^ 3 := by
  norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀]

/-- Primer 2, 3. korak.
trditev: FIZ-SS-1/tlak-in-vzgon#olje-3
besedilo: »Vzgon dobimo z gostoto **olja**, ker ga povzroča tekočina: $F_v = 920 \cdot 9{,}8 \cdot 1{,}25 \cdot 10^{-4} \approx 1{,}13\,\text{N}$.« -/
theorem olje_3 : vzgon 920 g₀ ((5 * cm) ^ 3) = 920 * g₀ * (1.25 * 10 ^ (-4 : ℤ) * m ^ 3) ∧
    |vzgon 920 g₀ ((5 * cm) ^ 3) - 1.13 * N| < 0.005 * N := by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, vzgon, abs_lt]

/-- Primer 2, 4. korak.
trditev: FIZ-SS-1/tlak-in-vzgon#olje-4
besedilo: »Za težo potrebujemo gostoto **aluminija**: $F_g = 2700 \cdot 9{,}8 \cdot 1{,}25 \cdot 10^{-4} \approx 3{,}31\,\text{N}$.« -/
theorem olje_4 : 2700 * (5 * cm) ^ 3 * g₀ = 2700 * g₀ * (1.25 * 10 ^ (-4 : ℤ) * m ^ 3) ∧
    |2700 * (5 * cm) ^ 3 * g₀ - 3.31 * N| < 0.005 * N := by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, abs_lt]

/-- Primer 2, 5. korak: ravnovesje sil z zaokroženima silama; tudi natančna razlika (2,1805 N) se zaokroži na 2,18 N.
trditev: FIZ-SS-1/tlak-in-vzgon#olje-5
besedilo: »Silomer drži kocko skupaj z vzgonom, zato kaže razliko: $F_s = 3{,}31 - 1{,}13 = 2{,}18\,\text{N}$.« -/
theorem olje_5 (Fs : ℝ) (mir : Fs + 1.13 * N - 3.31 * N = 0) : Fs = 3.31 * N - 1.13 * N ∧ 3.31 * N - 1.13 * N = 2.18 * N ∧
    |2700 * (5 * cm) ^ 3 * g₀ - vzgon 920 g₀ ((5 * cm) ^ 3) - 2.18 * N| < 0.005 * N := by
  refine ⟨by linarith, by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀], by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, vzgon, abs_lt]⟩

example := olje_5 2.18 (by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀])

/-- Primer 2, odgovor iz podatkov; v vodi je vzgon večji.
trditev: FIZ-SS-1/tlak-in-vzgon#olje-odgovor
besedilo: »Odgovor: vzgon je približno $1{,}1\,\text{N}$, silomer kaže okoli $2{,}2\,\text{N}$. V vodi bi bil vzgon nekoliko večji, ker ima voda večjo gostoto kot olje.« -/
theorem olje_odgovor (Fs : ℝ) (mir : Fs + vzgon 920 g₀ ((5 * cm) ^ 3) - 2700 * (5 * cm) ^ 3 * g₀ = 0) :
    |vzgon 920 g₀ ((5 * cm) ^ 3) - 1.1 * N| < 0.05 * N ∧ |Fs - 2.2 * N| < 0.05 * N ∧ (920 : ℝ) < 1000 ∧
    vzgon 920 g₀ ((5 * cm) ^ 3) < vzgon 1000 g₀ ((5 * cm) ^ 3) := by
  have e : Fs = 2700 * (5 * cm) ^ 3 * g₀ - vzgon 920 g₀ ((5 * cm) ^ 3) := by linarith
  subst e; norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, vzgon, abs_lt]

example := olje_odgovor 2.1805 (by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, vzgon])

/-! ## Primer 3: ledena gora -/

/-- Primer 3, obrazec.
trditev: FIZ-SS-1/tlak-in-vzgon#gora-obrazec
besedilo: »Telo plava: $F_v = F_g$, torej $\rho_t\,g\,V_i = \rho\,g\,V$ in $\dfrac{V_i}{V} = \dfrac{\rho}{\rho_t}$; masa $m = \rho\,V$« -/
theorem gora_obrazec (ρ ρt g V Vi M : ℝ) (hg : g ≠ 0) (hV : V ≠ 0) (hρ : ρt ≠ 0) (hM : ρ = M / V)
    (plava : vzgon ρt g Vi = M * g) : ρt * g * Vi = ρ * g * V ∧ Vi / V = ρ / ρt ∧ M = ρ * V := by
  have e : M = ρ * V := by rw [hM]; field_simp
  rw [e] at plava
  exact ⟨by unfold vzgon at plava; linarith, (delez ρ ρt g V Vi hg hV hρ).mp plava, e⟩

example := gora_obrazec 500 1000 9.8 0.002 0.001 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num [vzgon])

/-- Primer 3, 1. korak: gora z gostoto ρ miruje, rezultanta vzgona in teže je 0.
trditev: FIZ-SS-1/tlak-in-vzgon#gora-1
besedilo: »**Pogoj plavanja.** Ledena gora miruje, zato je vzgon enak teži: $\rho_t\,g\,V_i = \rho\,g\,V$. Ko krajšamo $g$, dobimo $\dfrac{V_i}{V} = \dfrac{\rho}{\rho_t}$.« -/
theorem gora_1 (ρ ρt g V Vi : ℝ) (hg : g ≠ 0) (hV : V ≠ 0) (hρ : ρt ≠ 0) (mir : vzgon ρt g Vi - ρ * V * g = 0) :
    ρt * g * Vi = ρ * g * V ∧ Vi / V = ρ / ρt := by
  have e : vzgon ρt g Vi = ρ * V * g := by linarith
  exact ⟨by unfold vzgon at e; linarith, (delez ρ ρt g V Vi hg hV hρ).mp e⟩

example := gora_1 500 1000 9.8 0.002 0.001 (by norm_num) (by norm_num) (by norm_num) (by norm_num [vzgon])

/-- Primer 3, 2. korak.
trditev: FIZ-SS-1/tlak-in-vzgon#gora-2
besedilo: »**Delež pod gladino:** $\dfrac{920}{1025} \approx 0{,}898$, torej približno $90\,\%$.« -/
theorem gora_2 : |(920 : ℝ) / 1025 - 0.898| < 0.0005 ∧ |(920 : ℝ) / 1025 - 0.9| < 0.005 := by norm_num [abs_lt]

/-- Primer 3, 3. korak: nadvodni del Vn = V − Vi je približno desetina, pri vsaki prostornini V gore.
trditev: FIZ-SS-1/tlak-in-vzgon#gora-3
besedilo: »**Delež nad gladino:** $1 - 0{,}898 = 0{,}102$. To je tista desetina z začetka: odloča samo razmerje gostot, ne velikost gore.« -/
theorem gora_3 (V Vi : ℝ) (hV : 0 < V) (plava : vzgon 1025 g₀ Vi = 920 * V * g₀) : (1 : ℝ) - 0.898 = 0.102 ∧
    (V - Vi) / V = 1 - 920 / 1025 ∧ |(V - Vi) / V - 0.102| < 0.0005 := by
  have e := (delez _ _ _ _ _ (by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀]) hV.ne' (by norm_num)).mp plava
  have e' : (V - Vi) / V = 1 - 920 / 1025 := by rw [sub_div, div_self hV.ne', e]
  exact ⟨by norm_num, e', by rw [e']; norm_num [abs_lt]⟩

example := gora_3 1025 920 (by norm_num) (by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, vzgon])

/-- Primer 3, 4. korak: iz ravnovesja in nadvodne prostornine 2000 m³.
trditev: FIZ-SS-1/tlak-in-vzgon#gora-4
besedilo: »Natančneje je nad gladino $\dfrac{1025 - 920}{1025} = \dfrac{105}{1025}$ prostornine, zato je $V = 2000 \cdot \dfrac{1025}{105} \approx 19\,524\,\text{m}^3 \approx 2{,}0 \cdot 10^4\,\text{m}^3$« -/
theorem gora_4 (V Vi : ℝ) (hV : 0 < V) (plava : vzgon 1025 g₀ Vi = 920 * V * g₀) (nad : V - Vi = 2000 * m ^ 3) :
    (V - Vi) / V = (1025 - 920) / 1025 ∧ ((1025 : ℝ) - 920) / 1025 = 105 / 1025 ∧ V = 2000 * m ^ 3 * (1025 / 105) ∧
    |V - 19524 * m ^ 3| < 0.5 * m ^ 3 ∧ |V - 2.0 * 10 ^ 4 * m ^ 3| < 0.05 * 10 ^ 4 * m ^ 3 := by
  have e : 1025 * Vi = 920 * V := mul_right_cancel₀ (by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀] : g₀ ≠ 0) plava
  have hv : V = 2000 * m ^ 3 * (1025 / 105) := by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀] at *; linarith
  have h₁ : (V - Vi) / V = (1025 - 920) / 1025 := by rw [div_eq_div_iff hV.ne' (by norm_num)]; linarith
  refine ⟨h₁, by norm_num, hv, ?_, ?_⟩ <;> rw [hv] <;> norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, abs_lt]

example := gora_4 (2000 * 1025 / 105) (2000 * 920 / 105) (by norm_num) (by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, vzgon]) (by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀])

/-- Primer 3, 5. korak: z zaokroženo in z natančno prostornino.
trditev: FIZ-SS-1/tlak-in-vzgon#gora-5
besedilo: »**Masa:** $m = \rho\,V = 920 \cdot 19\,524 \approx 1{,}8 \cdot 10^7\,\text{kg}$.« -/
theorem gora_5 : |920 * (19524 * m ^ 3) - 1.8 * 10 ^ 7 * kg| < 0.05 * 10 ^ 7 * kg ∧
    |920 * (2000 * m ^ 3 * (1025 / 105)) - 1.8 * 10 ^ 7 * kg| < 0.05 * 10 ^ 7 * kg := by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, abs_lt]

/-- Primer 3, odgovor (zaokrožitev na 2 veljavni mesti).
trditev: FIZ-SS-1/tlak-in-vzgon#gora-odgovor
besedilo: »Odgovor: ledena gora ima prostornino približno $20\,000\,\text{m}^3$ in maso okoli $18\,000$ ton, čeprav nad vodo vidimo le $2000\,\text{m}^3$.« -/
theorem gora_odgovor (V Vi : ℝ) (hV : 0 < V) (plava : vzgon 1025 g₀ Vi = 920 * V * g₀) (nad : V - Vi = 2000 * m ^ 3) :
    |V - 20000 * m ^ 3| < 500 * m ^ 3 ∧ |920 * V - 18000 * tona| < 500 * tona ∧ V - Vi = 2000 * m ^ 3 := by
  have h := (gora_4 V Vi hV plava nad).2.2.1
  refine ⟨?_, ?_, nad⟩ <;> rw [h] <;> norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, abs_lt]

example := gora_odgovor (2000 * 1025 / 105) (2000 * 920 / 105) (by norm_num) (by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, vzgon])
  (by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀])

/-! ## Primer 4: lubenica -/

/-- Primer 4, obrazec.
trditev: FIZ-SS-1/tlak-in-vzgon#lubenica-obrazec
besedilo: »Plavanje: $F_v = F_g$, torej $\rho_t\,g\,V_i = m\,g$« -/
theorem lubenica_obrazec (ρt g Vi M Fv Fg : ℝ) (hv : Fv = vzgon ρt g Vi) (ht : Fg = M * g) :
    Fv = Fg ↔ ρt * g * Vi = M * g := by
  rw [hv, ht, vzgon, show ρt * Vi * g = ρt * g * Vi by ring]

example := lubenica_obrazec 1000 9.8 0.006 6 58.8 58.8 (by norm_num [vzgon]) (by norm_num)

/-- Primer 4, 1. korak: lubenica miruje, rezultanta je 0.
trditev: FIZ-SS-1/tlak-in-vzgon#lubenica-1
besedilo: »**Pogoj plavanja.** Lubenica miruje, zato je vzgon enak njeni teži: $\rho_t\,g\,V_i = m\,g$.« -/
theorem lubenica_1 (ρt g Vi M : ℝ) (mir : vzgon ρt g Vi - M * g = 0) : ρt * g * Vi = M * g := by
  unfold vzgon at mir; linarith

example := lubenica_1 1000 9.8 0.006 6 (by norm_num [vzgon])

/-- Primer 4, 2. korak (g ≠ 0, ρt ≠ 0).
trditev: FIZ-SS-1/tlak-in-vzgon#lubenica-2
besedilo: »**Krajšamo $g$,** ker nastopa na obeh straneh: $\rho_t\,V_i = m$, torej $V_i = \dfrac{m}{\rho_t}$.« -/
theorem lubenica_2 (ρt g Vi M : ℝ) (hg : g ≠ 0) (hρ : ρt ≠ 0) :
    (ρt * g * Vi = M * g ↔ ρt * Vi = M) ∧ (ρt * Vi = M ↔ Vi = M / ρt) := by
  constructor
  · rw [show ρt * g * Vi = ρt * Vi * g by ring, mul_left_inj' hg]
  · rw [eq_div_iff hρ, mul_comm]

example := lubenica_2 1000 9.8 0.006 6 (by norm_num) (by norm_num)

/-- Primer 4, izid iz pogoja plavanja; masa 6 L vode.
trditev: FIZ-SS-1/tlak-in-vzgon#lubenica-3
besedilo: »$V_i = \dfrac{6{,}0\,\text{kg}}{1000\,\text{kg/m}^3} = 0{,}0060\,\text{m}^3 = 6{,}0\,\text{L}$. Lubenica izpodrine toliko vode, kolikor sama tehta: $6\,\text{L}$ vode ima maso $6\,\text{kg}$.« -/
theorem lubenica_3 (Vi : ℝ) (plava : vzgon (1000 * (kg / m ^ 3)) g₀ Vi = 6 * kg * g₀) :
    Vi = 6 * kg / (1000 * (kg / m ^ 3)) ∧ Vi = 0.006 * m ^ 3 ∧ Vi = 6 * L ∧ 1000 * (kg / m ^ 3) * (6 * L) = 6 * kg := by
  have e : Vi = 0.006 := by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, vzgon] at plava; linarith
  subst e; norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀]

example := lubenica_3 0.006 (by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, vzgon])

/-! ## Primer 5: akvarij -/

/-- Primer 5, obrazec: prostornina kvadra (mera množice) in masa iz gostote.
trditev: FIZ-SS-1/tlak-in-vzgon#akvarij-obrazec
besedilo: »$V = \text{dolžina} \cdot \text{širina} \cdot \text{višina}$, iz $\rho = \dfrac{m}{V}$ sledi $m = \rho\,V$« -/
theorem akvarij_obrazec (a b c V ρ M : ℝ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (hV : V = (MeasureTheory.volume (Set.Icc 0 a ×ˢ Set.Icc 0 b ×ˢ Set.Icc 0 c : Set (ℝ × ℝ × ℝ))).toReal) (hρ : ρ = M / V) :
    V = a * b * c ∧ M = ρ * V := by
  have e := stolpec_prostornina a b c (a * b) V ha.le hb.le hc.le rfl hV
  have : V ≠ 0 := by rw [e]; positivity
  exact ⟨e, by rw [hρ]; field_simp⟩

example := akvarij_obrazec 1 2 3 _ _ 6000 (by norm_num) (by norm_num) (by norm_num) rfl rfl

/-- Primer 5, 1. korak.
trditev: FIZ-SS-1/tlak-in-vzgon#akvarij-1
besedilo: »Gostota je v $\mathrm{kg/m^3}$, zato mere najprej pretvori v metre: $0{,}50\,\mathrm{m}$; $0{,}30\,\mathrm{m}$ in $0{,}40\,\mathrm{m}$.« -/
theorem akvarij_1 : 50 * cm = 0.5 * m ∧ 30 * cm = 0.3 * m ∧ 40 * cm = 0.4 * m := by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀]

/-- Primer 5, 2. korak.
trditev: FIZ-SS-1/tlak-in-vzgon#akvarij-2
besedilo: »Prostornina: $V = 0{,}50\,\mathrm{m} \cdot 0{,}30\,\mathrm{m} \cdot 0{,}40\,\mathrm{m} = 0{,}060\,\mathrm{m^3}$, kar je $60\,\mathrm{L}$.« -/
theorem akvarij_2 : 0.5 * m * (0.3 * m) * (0.4 * m) = 0.06 * m ^ 3 ∧ 0.06 * m ^ 3 = 60 * L := by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀]

/-- Primer 5, 3. korak.
trditev: FIZ-SS-1/tlak-in-vzgon#akvarij-3
besedilo: »Masa: $m = 1025\,\mathrm{kg/m^3} \cdot 0{,}060\,\mathrm{m^3} = 61{,}5\,\mathrm{kg}$.« -/
theorem akvarij_3 : 1025 * (kg / m ^ 3) * (0.06 * m ^ 3) = 61.5 * kg := by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀]

/-- Primer 5, 4. korak.
trditev: FIZ-SS-1/tlak-in-vzgon#akvarij-4
besedilo: »Preizkus z drugo enoto: $1025\,\mathrm{kg/m^3} = 1{,}025\,\mathrm{kg/L}$, in $60\,\mathrm{L}$ takšne vode ima maso $61{,}5\,\mathrm{kg}$.« -/
theorem akvarij_4 : 1025 * (kg / m ^ 3) = 1.025 * (kg / L) ∧ 1.025 * (kg / L) * (60 * L) = 61.5 * kg := by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀]

/-- Primer 5, odgovor: iz mer in gostote; tudi z maso stekla s ≥ 0 je skupna masa nad 50 kg.
trditev: FIZ-SS-1/tlak-in-vzgon#akvarij-5
besedilo: »Odgovor: voda ima maso $61{,}5\,\mathrm{kg}$. To je že brez stekla več od $50\,\mathrm{kg}$, zato polica polnega akvarija ne zdrži.« -/
theorem akvarij_5 (M s : ℝ) (hs : 0 ≤ s) (h : M / (50 * cm * (30 * cm) * (40 * cm)) = 1025 * (kg / m ^ 3)) :
    M = 61.5 * kg ∧ 50 * kg < M ∧ ¬ M + s ≤ 50 * kg := by
  have e : M = 61.5 := by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀] at h; linarith
  subst e; norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀]; linarith

example := akvarij_5 61.5 10 (by norm_num) (by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀])

/-! ## Pogoste napake -/

/-- Napaka 1: z gostoto ledu je vzgon na isti potopljeni del Vi > 0 premajhen in manjši od teže; delež v sladki vodi ni enak
deležu v morju.
trditev: FIZ-SS-1/tlak-in-vzgon#mesanje-gostot
besedilo: »**Mešanje gostot.** Kdor pri ledeni gori vstavi v $F_v = \rho_t\,g\,V_i$ gostoto ledu $920\,\text{kg/m}^3$, dobi premajhen vzgon. Vzgon povzroča tekočina, zato vanj spada gostota *tekočine*. Gostoto telesa potrebuješ za njegovo težo. Zato je delež pod gladino odvisen od obeh gostot: v sladki vodi bi bil drugačen kot v morju.« -/
theorem mesanje_gostot (Vi : ℝ) (h : 0 < Vi) : vzgon 920 g₀ Vi < vzgon 1025 g₀ Vi ∧ (920 : ℝ) / 1000 ≠ 920 / 1025 ∧
    ∀ ρ ρt g V x : ℝ, g ≠ 0 → V ≠ 0 → ρt ≠ 0 → (vzgon ρt g x = ρ * V * g ↔ x / V = ρ / ρt) := by
  refine ⟨?_, by norm_num, fun ρ ρt g V x hg hV hρ => delez ρ ρt g V x hg hV hρ⟩
  norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, vzgon]; linarith

example := (mesanje_gostot 1 (by norm_num)).2.2 920 1025 9.8 1 1 (by norm_num) (by norm_num) (by norm_num)

/-- Napaka 2: hidrostatični tlak se z globino podvoji, skupni pa ne (p₀ ≠ 0).
trditev: FIZ-SS-1/tlak-in-vzgon#dvakrat-globlje
besedilo: »To velja samo za hidrostatični tlak $\rho g h$. Skupni tlak ima še stalni del $p_0$: na $10\,\text{m}$ je $198\,\text{kPa}$, na $20\,\text{m}$ pa $296\,\text{kPa}$, ne $396\,\text{kPa}$« -/
theorem dvakrat_globlje (p₀ ρ g h : ℝ) (hp : p₀ ≠ 0) : ρ * g * (2 * h) = 2 * (ρ * g * h) ∧
    skupni p₀ ρ g (2 * h) ≠ 2 * skupni p₀ ρ g h ∧ skupni (100 * kPa) 1000 g₀ (10 * m) = 198 * kPa ∧
    skupni (100 * kPa) 1000 g₀ (20 * m) = 296 * kPa ∧ 296 * kPa ≠ 396 * kPa ∧ 396 * kPa = 2 * (198 * kPa) := by
  refine ⟨by ring, ?_, ?_, ?_, ?_, ?_⟩
  · intro e; apply hp; unfold skupni at e; linarith
  all_goals norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, skupni]

example := dvakrat_globlje 100000 1000 9.8 10 (by norm_num)

/-- Napaka 3: bidon ima več vode in večjo težo, a manjši tlak; tlak je pri vsakem dnu S enak ρ·g·h.
trditev: FIZ-SS-1/tlak-in-vzgon#vec-vode
besedilo: »**»Več vode, večji tlak.«** Tako sklepamo pri bidonu: ima več vode, zato bi moral bolj pritiskati na dno. A večja teža se razporedi na večje dno. Hidrostatični tlak je odvisen le od globine in gostote, ne od količine vode ali oblike posode.« -/
theorem vec_vode : 1.5 * L < 5 * L ∧ 14.7 * N < 49 * N ∧ 0.005 * m ^ 2 < 0.02 * m ^ 2 ∧
    49 * N / (0.02 * m ^ 2) < 14.7 * N / (0.005 * m ^ 2) ∧ ∀ ρ g h S : ℝ, S ≠ 0 → tlakStolpca ρ g h S = ρ * g * h := by
  refine ⟨?_, ?_, ?_, ?_, stolpec⟩ <;> norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀]

example := vec_vode.2.2.2.2 1000 9.8 0.3 0.005 (by norm_num)

/-- Napaka 4: telo z maso M in prostornino V (povprečna gostota M/V) pri še tako veliki masi plava, če je M/V < ρt.
trditev: FIZ-SS-1/tlak-in-vzgon#tezka-stvar
besedilo: »Odloča gostota, ne teža: povprečna gostota ladje skupaj z zrakom v trupu je manjša od gostote vode.« -/
theorem tezka_stvar (M V ρt g : ℝ) (hV : 0 < V) (hg : 0 < g) : M * g < vzgon ρt g V ↔ M / V < ρt := by
  unfold vzgon
  rw [mul_lt_mul_iff_left₀ hg, div_lt_iff₀ hV]

example := tezka_stvar 5000000 10000 1000 9.8 (by norm_num) (by norm_num)

/-- Napaka 5: kvader z višino a in presekom S v globinah d in d′: tlaka narasteta za enako, razlika sil (vzgon) je enaka.
trditev: FIZ-SS-1/tlak-in-vzgon#globlje-vzgon
besedilo: »Vendar z globino enako narasteta tlak na spodnjo in na zgornjo ploskev, njuna razlika pa ostane enaka. Dokler je telo v celoti potopljeno, je vzgon na vsaki globini enak.« -/
theorem globlje_vzgon (p₀ ρt g S a d d' : ℝ) :
    skupni p₀ ρt g (d' + a) - skupni p₀ ρt g (d + a) = skupni p₀ ρt g d' - skupni p₀ ρt g d ∧
    skupni p₀ ρt g (d' + a) * S - skupni p₀ ρt g d' * S = skupni p₀ ρt g (d + a) * S - skupni p₀ ρt g d * S := by
  unfold skupni; constructor <;> ring

/-! ## Povzetek -/

/-- Povzetek: gostota telesa (M kg, V m³) in enoti.
trditev: FIZ-SS-1/tlak-in-vzgon#povzetek-gostota
besedilo: »$\rho = m/V$, enota $\mathrm{kg/m^3}$ ($1\,\mathrm{g/cm^3} = 1000\,\mathrm{kg/m^3}$).« -/
theorem povzetek_gostota (M V ρ : ℝ) (hV : V ≠ 0) (h : M * kg = ρ * (kg / m ^ 3) * (V * m ^ 3)) :
    ρ = M / V ∧ 1 * (gram / cm ^ 3) = 1000 * (kg / m ^ 3) := by
  refine ⟨?_, enote_gostote.1⟩
  norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀] at h
  rw [h]; field_simp

example := povzetek_gostota 2 0.002 1000 (by norm_num) (by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀])

/-- Povzetek: tlak sile F newtonov na S kvadratnih metrov v paskalih.
trditev: FIZ-SS-1/tlak-in-vzgon#povzetek-tlak
besedilo: »Tlak: $p = F/S$, enota $1\,\text{Pa} = 1\,\text{N/m}^2$.« -/
theorem povzetek_tlak (p F S : ℝ) (hS : S ≠ 0) (h : F * N = p * Pa * (S * m ^ 2)) : p = F / S ∧ 1 * Pa = 1 * (N / m ^ 2) := by
  norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀] at *
  rw [h]; field_simp

example := povzetek_tlak 2000 40 0.02 (by norm_num) (by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀])

/-- Povzetek: hidrostatični tlak narašča z globino (ρ, g > 0) in ni odvisen od ploščin S₁, S₂.
trditev: FIZ-SS-1/tlak-in-vzgon#povzetek-hidro
besedilo: »Hidrostatični tlak: $p_h = \rho\,g\,h$. Narašča z globino, ni odvisen od oblike posode.« -/
theorem povzetek_hidro (ρ g h₁ h₂ S₁ S₂ : ℝ) (hρ : 0 < ρ) (hg : 0 < g) (hS₁ : S₁ ≠ 0) (hS₂ : S₂ ≠ 0) :
    tlakStolpca ρ g h₁ S₁ = ρ * g * h₁ ∧ (tlakStolpca ρ g h₁ S₁ < tlakStolpca ρ g h₂ S₂ ↔ h₁ < h₂) ∧
    tlakStolpca ρ g h₁ S₁ = tlakStolpca ρ g h₁ S₂ := by
  rw [stolpec _ _ _ _ hS₁, stolpec _ _ _ _ hS₂, stolpec _ _ _ _ hS₂]
  exact ⟨rfl, mul_lt_mul_iff_right₀ (mul_pos hρ hg), rfl⟩

example := povzetek_hidro 1000 9.8 1 2 3 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: skupni tlak iz sile zraka in teže stolpca na ploskev S.
trditev: FIZ-SS-1/tlak-in-vzgon#povzetek-skupni
besedilo: »Skupni tlak v tekočini z odprto gladino: $p = p_0 + \rho\,g\,h$.« -/
theorem povzetek_skupni (p₀ ρ g h S : ℝ) (hS : S ≠ 0) : (p₀ * S + ρ * (S * h) * g) / S = p₀ + ρ * g * h := by
  field_simp

example := povzetek_skupni 100000 1000 9.8 2 1 (by norm_num)

/-- Povzetek: Arhimedov zakon, za kvader (presek S, višina a, globina d) izpeljan iz tlakov.
trditev: FIZ-SS-1/tlak-in-vzgon#povzetek-arhimed
besedilo: »Arhimedov zakon: vzgon je enak teži izpodrinjene tekočine, $F_v = \rho_t\,g\,V_i$.« -/
theorem povzetek_arhimed (p₀ ρt g S a d Fv : ℝ) (hF : Fv = skupni p₀ ρt g (d + a) * S - skupni p₀ ρt g d * S) :
    Fv = (ρt * (S * a)) * g ∧ Fv = ρt * g * (S * a) := by
  rw [hF]; unfold skupni; constructor <;> ring

example := povzetek_arhimed 100000 1000 9.8 0.01 0.1 0.2 9.8 (by norm_num [skupni])

/-- Povzetek: rezultanta R = vzgon − teža povsem potopljenega telesa (V, g > 0) je pozitivna, 0 ali negativna.
trditev: FIZ-SS-1/tlak-in-vzgon#povzetek-plava
besedilo: »Telo plava, če je $\rho < \rho_t$, lebdi pri $\rho = \rho_t$ in potone pri $\rho > \rho_t$.« -/
theorem povzetek_plava (ρ ρt g V R : ℝ) (hg : 0 < g) (hV : 0 < V) (hR : R = vzgon ρt g V - ρ * V * g) :
    (0 < R ↔ ρ < ρt) ∧ (R = 0 ↔ ρ = ρt) ∧ (R < 0 ↔ ρt < ρ) := by
  obtain ⟨a, b, c⟩ := primerjava ρ ρt g V hg hV
  rw [hR, ← a, ← b, ← c]
  exact ⟨sub_pos, sub_eq_zero, sub_neg⟩

example := povzetek_plava 920 1000 9.8 1 784 (by norm_num) (by norm_num) (by norm_num [vzgon])

/-- Povzetek: potopljeni delež in led v morju.
trditev: FIZ-SS-1/tlak-in-vzgon#povzetek-delez
besedilo: »Pri plavajočem telesu velja $F_v = F_g$; potopljeni delež je $V_i/V = \rho/\rho_t$ (led v morju: okoli $90\,\%$).« -/
theorem povzetek_delez (Fv Fg ρ ρt g V Vi : ℝ) (hg : g ≠ 0) (hV : V ≠ 0) (hρ : ρt ≠ 0) (hv : Fv = vzgon ρt g Vi)
    (ht : Fg = ρ * V * g) : (Fv = Fg ↔ Vi / V = ρ / ρt) ∧ |(920 : ℝ) / 1025 - 0.9| < 0.005 := by
  rw [hv, ht]
  exact ⟨delez ρ ρt g V Vi hg hV hρ, by norm_num [abs_lt]⟩

example := povzetek_delez 9.8 9.8 500 1000 9.8 0.002 0.001 (by norm_num) (by norm_num) (by norm_num) (by norm_num [vzgon])
  (by norm_num)

/-! ## Drugače -/

/-- Na sliki: tlak v odvisnosti od globine je premica z začetno vrednostjo p₀ in prirastkom ρ·g na meter.
trditev: FIZ-SS-1/tlak-in-vzgon#premica
besedilo: »Graf tlaka v odvisnosti od globine je zato **premica**, ki se začne pri $p_0$ na gladini in raste za $\rho g$ na vsak meter.« -/
theorem premica (p₀ ρ g h : ℝ) : skupni p₀ ρ g h = ρ * g * h + p₀ ∧ skupni p₀ ρ g 0 = p₀ ∧
    skupni p₀ ρ g (h + 1) - skupni p₀ ρ g h = ρ * g := by
  unfold skupni; refine ⟨by ring, by ring, by ring⟩

/-- Vsakdanje življenje: potapljač na 10 m v vodi (1000 kg/m³), zrak 1 bar.
trditev: FIZ-SS-1/tlak-in-vzgon#potapljac
besedilo: »Potapljač na globini $10\,\text{m}$ čuti približno dvojni tlak v primerjavi s površjem: $1\,\text{bar}$ zraka in dodatni približno $1\,\text{bar}$ vode« -/
theorem potapljac : |1000 * g₀ * (10 * m) - 1 * bar| < 0.05 * bar ∧
    |skupni (1 * bar) 1000 g₀ (10 * m) / (1 * bar) - 2| < 0.05 := by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, skupni, abs_lt]

/-- Jez: pri isti globini isti tlak za vsaki dve posodi; globlje je tlak večji.
trditev: FIZ-SS-1/tlak-in-vzgon#jez
besedilo: »pri enaki globini je enak v majhnem ribniku in v velikem jezeru.« -/
theorem jez (ρ g h S₁ S₂ : ℝ) (h₁ : 0 < S₁) (h₂ : S₁ < S₂) : tlakStolpca ρ g h S₁ = tlakStolpca ρ g h S₂ := by
  rw [stolpec _ _ _ _ h₁.ne', stolpec _ _ _ _ (h₁.trans h₂).ne']

example := jez 1000 9.8 5 100 100000 (by norm_num) (by norm_num)

/-- Marianski jarek.
trditev: FIZ-SS-1/tlak-in-vzgon#marianski
besedilo: »Hidrostatični tlak tam je približno $1025 \cdot 9{,}8 \cdot 10\,900 \approx 1{,}1 \cdot 10^8\,\text{Pa}$, kar je okoli $1100\,\text{bar}$: več kot tisočkrat več od zračnega tlaka ob morju.« -/
theorem marianski : |1025 * g₀ * (10900 * m) - 1.1 * 10 ^ 8 * Pa| < 0.05 * 10 ^ 8 * Pa ∧
    |1025 * g₀ * (10900 * m) - 1100 * bar| < 50 * bar ∧ 1000 * (1 * bar) < 1025 * g₀ * (10900 * m) := by
  norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, abs_lt]

/-- Utež: gostota iz mase in prostornine.
trditev: FIZ-SS-1/tlak-in-vzgon#utez-1
besedilo: »Gostota uteži: $\rho = 3{,}9 / 0{,}0005 = 7800\,\text{kg/m}^3$.« -/
theorem utez_1 : 3.9 * kg / (0.0005 * m ^ 3) = 7800 * (kg / m ^ 3) := by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀]

/-- Utež: gostota je večja od gostote vode, teža večja od vzgona.
trditev: FIZ-SS-1/tlak-in-vzgon#utez-2
besedilo: »Primerjava: $7800 > 1000$, zato potone.« -/
theorem utez_2 : (7800 : ℝ) > 1000 ∧ vzgon 1000 g₀ (0.0005 * m ^ 3) < 3.9 * kg * g₀ := by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, vzgon]

/-- Utež: vzgon.
trditev: FIZ-SS-1/tlak-in-vzgon#utez-3
besedilo: »Vzgon: $F_v = 1000 \cdot 9{,}8 \cdot 0{,}0005 = 4{,}9\,\text{N}$.« -/
theorem utez_3 : vzgon 1000 g₀ (0.0005 * m ^ 3) = 1000 * g₀ * (0.0005 * m ^ 3) ∧
    1000 * g₀ * (0.0005 * m ^ 3) = 4.9 * N := by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, vzgon]

/-- Utež: teža.
trditev: FIZ-SS-1/tlak-in-vzgon#utez-4
besedilo: »Teža: $F_g = 3{,}9 \cdot 9{,}8 \approx 38\,\text{N}$.« -/
theorem utez_4 : |3.9 * kg * g₀ - 38 * N| < 0.5 * N := by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, abs_lt]

/-- Utež: silomer drži utež v ravnovesju; masa M′ telesa z enako težo; odčitek je manjši od teže.
trditev: FIZ-SS-1/tlak-in-vzgon#utez-5
besedilo: »Silomer, na katerega obesimo utež v vodi, pokaže razliko: $38 - 4{,}9 \approx 33\,\text{N}$, kar ustreza teži telesa z maso približno $3{,}4\,\text{kg}$. Utež se zdi lažja.« -/
theorem utez_5 (Fs M' : ℝ) (mir : Fs + vzgon 1000 g₀ (0.0005 * m ^ 3) - 3.9 * kg * g₀ = 0) (enaka : M' * g₀ = Fs) :
    |38 * N - 4.9 * N - 33 * N| < 0.5 * N ∧ |Fs - 33 * N| < 0.5 * N ∧ |M' - 3.4 * kg| < 0.05 * kg ∧ Fs < 3.9 * kg * g₀ := by
  have e : Fs = 33.32 := by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, vzgon] at mir; linarith
  have e' : M' = 3.4 := by rw [e] at enaka; norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀] at enaka; linarith
  subst e e'; norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, abs_lt]

example := utez_5 33.32 3.4 (by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, vzgon]) (by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀])

/-- Izpeljava: tlak in sila na zgornji ploskvi kvadra (zračni tlak in stolpec višine h₁ na ploskev S).
trditev: FIZ-SS-1/tlak-in-vzgon#kvader-zgoraj
besedilo: »Tlak na zgornji ploskvi: $p_1 = p_0 + \rho_t g h_1$, sila navzdol: $F_1 = p_1 S$.« -/
theorem kvader_zgoraj (p₀ p₁ F₁ ρt g h₁ S : ℝ) (hS : S ≠ 0) (hF : F₁ = p₀ * S + ρt * (S * h₁) * g) (hp : p₁ = F₁ / S) :
    p₁ = p₀ + ρt * g * h₁ ∧ F₁ = p₁ * S := by
  refine ⟨?_, by rw [hp]; field_simp⟩
  rw [hp, hF]; field_simp

example := kvader_zgoraj 100000 102000 1020 1000 10 0.2 0.01 (by norm_num) (by norm_num) (by norm_num)

/-- Izpeljava: tlak in sila na spodnji ploskvi v globini h₂; tlak tekočine v tej globini pritiska navzgor.
trditev: FIZ-SS-1/tlak-in-vzgon#kvader-spodaj
besedilo: »Tlak na spodnji ploskvi: $p_2 = p_0 + \rho_t g h_2$, sila navzgor: $F_2 = p_2 S$.« -/
theorem kvader_spodaj (p₀ p₂ F₂ ρt g h₂ S : ℝ) (hS : S ≠ 0) (hp : p₂ = p₀ + tlakStolpca ρt g h₂ S) (hF : p₂ = F₂ / S) :
    p₂ = p₀ + ρt * g * h₂ ∧ F₂ = p₂ * S := by
  refine ⟨by rw [hp, stolpec _ _ _ _ hS], by rw [hF]; field_simp⟩

example := kvader_spodaj 100000 103000 1030 1000 10 0.3 0.01 (by norm_num) (by norm_num [tlakStolpca]) (by norm_num)

/-- Izpeljava: rezultanta sil tlaka na kvader, veriga enakosti.
trditev: FIZ-SS-1/tlak-in-vzgon#kvader-rezultanta
besedilo: »$$F_v = F_2 - F_1 = \rho_t\,g\,(h_2 - h_1)\,S = \rho_t\,g\,H\,S = \rho_t\,g\,V$$« -/
theorem kvader_rezultanta (p₀ ρt g h₁ h₂ H S V F₁ F₂ Fv : ℝ) (hF₁ : F₁ = (p₀ + ρt * g * h₁) * S)
    (hF₂ : F₂ = (p₀ + ρt * g * h₂) * S) (hh : h₂ = h₁ + H) (hV : V = S * H) (hv : Fv + F₁ = F₂) :
    Fv = F₂ - F₁ ∧ F₂ - F₁ = ρt * g * (h₂ - h₁) * S ∧ ρt * g * (h₂ - h₁) * S = ρt * g * H * S ∧
    ρt * g * H * S = ρt * g * V := by
  refine ⟨by linarith, by rw [hF₁, hF₂]; ring, by rw [hh]; ring, by rw [hV]; ring⟩

example := kvader_rezultanta 100000 1000 10 0.2 0.3 0.1 0.01 0.001 1020 1030 10 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-- Izpeljava: razlika sil ni odvisna od zunanjega tlaka (p₀ ali p₀′).
trditev: FIZ-SS-1/tlak-in-vzgon#kvader-zunanji
besedilo: »Zunanji tlak $p_0$ se pri odštevanju izniči. Ker je $H S = V$ prostornina kvadra, dobimo Arhimedov zakon« -/
theorem kvader_zunanji (p₀ p₀' ρt g h₁ H S V : ℝ) (hV : H * S = V) :
    skupni p₀ ρt g (h₁ + H) * S - skupni p₀ ρt g h₁ * S = skupni p₀' ρt g (h₁ + H) * S - skupni p₀' ρt g h₁ * S ∧
    skupni p₀ ρt g (h₁ + H) * S - skupni p₀ ρt g h₁ * S = vzgon ρt g V := by
  subst hV; unfold skupni vzgon; constructor <;> ring

example := kvader_zunanji 100000 0 1000 9.8 0.2 0.1 0.01 0.001 (by norm_num)

/-- Tlak stolpca s poljubnim presekom.
trditev: FIZ-SS-1/tlak-in-vzgon#ni-odvisen
besedilo: »V izpeljavi $p_h = \rho g h$ se ploščina $S$ pokrajša, zato rezultat ni odvisen od preseka stolpca.« -/
theorem ni_odvisen (ρ g h : ℝ) : ∃ p : ℝ, p = ρ * g * h ∧ ∀ S : ℝ, S ≠ 0 → ρ * S * h * g / S = p :=
  ⟨_, rfl, fun S hS => by field_simp⟩

/-! ## Preveri se -/

/-- Kviz 1: tlaka narasteta za enako; kvader z višino a, globina d ali d + x.
trditev: FIZ-SS-1/tlak-in-vzgon#kamen-tlak
besedilo: »Tlak naraste na spodnji in na zgornji ploskvi enako; razlika med njima, torej vzgon, ostane enaka.« -/
theorem kamen_tlak (p₀ ρt g S a d x : ℝ) :
    skupni p₀ ρt g (d + x + a) - skupni p₀ ρt g (d + a) = skupni p₀ ρt g (d + x) - skupni p₀ ρt g d ∧
    skupni p₀ ρt g (d + x + a) * S - skupni p₀ ρt g (d + x) * S = skupni p₀ ρt g (d + a) * S - skupni p₀ ρt g d * S := by
  unfold skupni; constructor <;> ring

/-- Kviz 1: pri spustu z 2 m na 8 m narasteta sili zgoraj in spodaj za enako; vzgon se ne zmanjša.
trditev: FIZ-SS-1/tlak-in-vzgon#kamen-pritisk
besedilo: »Večji pritisk od zgoraj spremlja enako večji pritisk od spodaj. Vzgon se ne zmanjša.« -/
theorem kamen_pritisk (p₀ S a : ℝ) :
    skupni p₀ 1000 g₀ (8 * m + a) * S - skupni p₀ 1000 g₀ (2 * m + a) * S =
      skupni p₀ 1000 g₀ (8 * m) * S - skupni p₀ 1000 g₀ (2 * m) * S ∧
    ¬ skupni p₀ 1000 g₀ (8 * m + a) * S - skupni p₀ 1000 g₀ (8 * m) * S <
      skupni p₀ 1000 g₀ (2 * m + a) * S - skupni p₀ 1000 g₀ (2 * m) * S := by
  constructor
  · unfold skupni; ring
  · apply not_lt_of_ge; apply le_of_eq; unfold skupni; ring

/-- Kviz 1: vzgon na 2 m (Fv₂) in na 8 m (Fv₈) pri isti gostoti vode in isti prostornini.
trditev: FIZ-SS-1/tlak-in-vzgon#kamen-vzgon
besedilo: »Vzgon je $F_v = \rho_t\,g\,V_i$. Gostota vode in prostornina kamna se ne spremenita, zato je vzgon na obeh globinah enak (kot na sliki kocke v razlagi).« -/
theorem kamen_vzgon (Fv₂ Fv₈ ρ₂ ρ₈ g V₂ V₈ : ℝ) (hρ : ρ₂ = ρ₈) (hV : V₂ = V₈) (h₂ : Fv₂ = vzgon ρ₂ g V₂)
    (h₈ : Fv₈ = vzgon ρ₈ g V₈) : Fv₂ = ρ₂ * g * V₂ ∧ Fv₂ = Fv₈ := by
  subst hρ hV; rw [h₂, h₈]; exact ⟨by unfold vzgon; ring, rfl⟩

example := kamen_vzgon 9.8 9.8 1000 1000 9.8 0.001 0.001 rfl rfl (by norm_num [vzgon]) (by norm_num [vzgon])

/-- Kviz 2: tlaki na dnu (morska voda natančno 3013,5 Pa, olje 2704,8 Pa) in vrstni red.
trditev: FIZ-SS-1/tlak-in-vzgon#razvrsti
besedilo: »Tlak je $\rho g h$: šteje gostota in višina, ne količina. Morska voda: $3014\,\text{Pa}$, plastenka: $2940\,\text{Pa}$, olje: $2705\,\text{Pa}$, bidon: $2450\,\text{Pa}$« -/
theorem razvrsti (S : ℝ) (hS : S ≠ 0) : |tlakStolpca 1025 g₀ (0.3 * m) S - 3014 * Pa| ≤ 0.5 * Pa ∧
    tlakStolpca 1000 g₀ (0.3 * m) S = 2940 * Pa ∧ |tlakStolpca 920 g₀ (0.3 * m) S - 2705 * Pa| < 0.5 * Pa ∧
    tlakStolpca 1000 g₀ (0.25 * m) S = 2450 * Pa ∧ tlakStolpca 1000 g₀ (0.25 * m) S < tlakStolpca 920 g₀ (0.3 * m) S ∧
    tlakStolpca 920 g₀ (0.3 * m) S < tlakStolpca 1000 g₀ (0.3 * m) S ∧
    tlakStolpca 1000 g₀ (0.3 * m) S < tlakStolpca 1025 g₀ (0.3 * m) S := by
  simp only [stolpec _ _ _ _ hS]; norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, abs_le, abs_lt]

example := razvrsti 0.005 (by norm_num)

/-- Kviz 3: s skupnim tlakom bi dobil približno 1820 kg/m³, kar ni gostota iz pogoja naloge.
trditev: FIZ-SS-1/tlak-in-vzgon#graf-1820
besedilo: »Vstavil si skupni tlak $178{,}4\,\text{kPa}$. Gostoto določa samo hidrostatični del: odštej tlak na gladini.« -/
theorem graf_1820 (ρ : ℝ) (h : skupni (100 * kPa) ρ g₀ (10 * m) = 178.4 * kPa) :
    |178.4 * kPa / (g₀ * (10 * m)) - 1820| < 5 ∧ ρ ≠ 178.4 * kPa / (g₀ * (10 * m)) ∧
    ρ = (178.4 * kPa - 100 * kPa) / (g₀ * (10 * m)) := by
  have e : ρ = 800 := by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, skupni] at h; linarith
  subst e; norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, abs_lt]

example := graf_1820 800 (by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, skupni])

/-- Kviz 3: 78,4/98 = 0,8 je račun s tlakom v kPa.
trditev: FIZ-SS-1/tlak-in-vzgon#graf-08
besedilo: »Tlak si pustil v kPa. Pretvori ga v paskale: $78{,}4\,\text{kPa} = 78\,400\,\text{Pa}$.« -/
theorem graf_08 : 78.4 * kPa = 78400 * Pa ∧ (78.4 : ℝ) / (9.8 * 10) = 0.8 ∧ (0.8 : ℝ) ≠ 78400 / (9.8 * 10) := by
  norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀]

/-- Kviz 3: 178,4/98 ≈ 1,82 je račun s skupnim tlakom v kPa.
trditev: FIZ-SS-1/tlak-in-vzgon#graf-182
besedilo: »Vstavil si skupni tlak in ga pustil v kPa. Odštej $100\,\text{kPa}$ in pretvori v paskale.« -/
theorem graf_182 : |(178.4 : ℝ) / (9.8 * 10) - 1.82| < 0.005 ∧ (178.4 : ℝ) / (9.8 * 10) ≠ 800 ∧
    (178.4 * kPa - 100 * kPa) / (g₀ * (10 * m)) = 800 := by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, abs_lt]

/-- Kviz 3, izid: odčitka z grafa sta 100 kPa na gladini in 178,4 kPa na 10 m.
trditev: FIZ-SS-1/tlak-in-vzgon#graf-gostota
besedilo: »Na gladini je $100\,\text{kPa}$, zato je hidrostatični tlak na $10\,\text{m}$ enak $78{,}4\,\text{kPa}$. $\rho = \dfrac{78\,400}{9{,}8 \cdot 10} = 800\,\text{kg/m}^3$.« -/
theorem graf_gostota (p₀ ρ : ℝ) (h₀ : skupni p₀ ρ g₀ 0 = 100 * kPa) (h₁ : skupni p₀ ρ g₀ (10 * m) = 178.4 * kPa) :
    ρ * g₀ * (10 * m) = 78.4 * kPa ∧ ρ = 78400 * Pa / (g₀ * (10 * m)) ∧ ρ = 800 * (kg / m ^ 3) := by
  norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, skupni] at *
  refine ⟨?_, ?_⟩ <;> linarith

example := graf_gostota 100000 800 (by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, skupni]) (by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, skupni])

/-- Kviz 4: če ves tlak pripišeš vodi, dobiš približno 25,5 m; to ni prava globina.
trditev: FIZ-SS-1/tlak-in-vzgon#globina-255
besedilo: »Tako dobiš, če ves tlak pripišeš vodi. Na gladino pritiska še zrak s $100\,\text{kPa}$: odštej ga« -/
theorem globina_255 (h : ℝ) (e : skupni (100 * kPa) 1000 g₀ h = 250 * kPa) :
    |250 * kPa / (1000 * g₀) - 25.5 * m| < 0.05 * m ∧ h ≠ 250 * kPa / (1000 * g₀) ∧
    h = (250 * kPa - 100 * kPa) / (1000 * g₀) := by
  have e' : h = 150000 / 9800 := by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, skupni] at e; linarith
  subst e'; norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, abs_lt]

example := globina_255 (150000 / 9800) (by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, skupni])

/-- Kviz 4, izid.
trditev: FIZ-SS-1/tlak-in-vzgon#globina
besedilo: »Hidrostatični tlak je $250 - 100 = 150\,\text{kPa}$. $h = \dfrac{150\,000}{1000 \cdot 9{,}8} \approx 15{,}3\,\text{m}$.« -/
theorem globina (h : ℝ) (e : skupni (100 * kPa) 1000 g₀ h = 250 * kPa) :
    1000 * g₀ * h = 250 * kPa - 100 * kPa ∧ 250 * kPa - 100 * kPa = 150 * kPa ∧ h = 150000 * Pa / (1000 * g₀) ∧
    |h - 15.3 * m| < 0.05 * m := by
  have e' : h = 150000 / 9800 := by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, skupni] at e; linarith
  subst e'; norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, abs_lt]

example := globina (150000 / 9800) (by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, skupni])

/-- Kviz 5: z odčitkom v vodi v števcu dobiš 1500 kg/m³; teža je odčitek v zraku in ta izid ni enak 2500 kg/m³.
trditev: FIZ-SS-1/tlak-in-vzgon#kamen-1500
besedilo: »V števec si vstavil odčitek v vodi $7{,}2\,\text{N}$. Teža kamna je odčitek v zraku, $12{,}0\,\text{N}$.« -/
theorem kamen_1500 (Fg : ℝ) (mir : 12 * N - Fg = 0) : 7.2 * N / (12 * N - 7.2 * N) * 1000 = 1500 ∧ Fg = 12 * N ∧
    Fg / (12 * N - 7.2 * N) * 1000 ≠ 1500 := by
  have e : Fg = 12 := by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀] at mir; linarith
  subst e; norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀]

example := kamen_1500 12 (by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀])

/-- Kviz 5: deljenje s silo v vodi da približno 1667 kg/m³; v vodi velja ravnovesje 7,2 N + vzgon = 12,0 N.
trditev: FIZ-SS-1/tlak-in-vzgon#kamen-1667
besedilo: »Delil si s silo v vodi. Vzgon je razlika odčitkov, $12{,}0 - 7{,}2 = 4{,}8\,\text{N}$.« -/
theorem kamen_1667 (Fv : ℝ) (mir : 7.2 * N + Fv - 12 * N = 0) : |12 * N / (7.2 * N) * 1000 - 1667| < 0.5 ∧
    Fv = 12 * N - 7.2 * N ∧ 12 * N - 7.2 * N = 4.8 * N ∧ 12 * N / Fv * 1000 ≠ 12 * N / (7.2 * N) * 1000 := by
  have e : Fv = 4.8 := by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀] at mir; linarith
  subst e; norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, abs_lt]

example := kamen_1667 4.8 (by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀])

/-- Kviz 5, izid: kamen z gostoto ρ in prostornino V tehta 12,0 N, v vodi ga silomer drži s 7,2 N.
trditev: FIZ-SS-1/tlak-in-vzgon#kamen-gostota
besedilo: »Vzgon je $12{,}0 - 7{,}2 = 4{,}8\,\text{N}$, kar je teža vode s prostornino kamna. Kamen tehta $\dfrac{12{,}0}{4{,}8} = 2{,}5$-krat toliko kot enaka prostornina vode, zato je $\rho = 2{,}5 \cdot 1000 = 2500\,\text{kg/m}^3$.« -/
theorem kamen_gostota (ρ V : ℝ) (teza : ρ * V * g₀ = 12 * N) (mir : 7.2 * N + vzgon 1000 g₀ V - ρ * V * g₀ = 0) :
    vzgon 1000 g₀ V = 12 * N - 7.2 * N ∧ 12 * N - 7.2 * N = 4.8 * N ∧ (12 : ℝ) / 4.8 = 2.5 ∧
    ρ * V * g₀ = 2.5 * vzgon 1000 g₀ V ∧ ρ = 2.5 * 1000 ∧ (2.5 : ℝ) * 1000 = 2500 := by
  have hv : vzgon 1000 g₀ V = 4.8 := by rw [teza] at mir; norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀] at mir ⊢; linarith
  have hV : V = 4.8 / 9800 := by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, vzgon] at hv; linarith
  have hρ : ρ = 2500 := by rw [hV] at teza; norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀] at teza; linarith
  rw [hv, teza, hρ]; norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀]

example := kamen_gostota 2500 (4.8 / 9800) (by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀]) (by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, vzgon])

/-- Kviz 6: v vodi z manjšo gostoto je vzgon na isto prostornino manjši; za isto težo ρ·V·g je potopljeni del v sladki vodi večji.
trditev: FIZ-SS-1/tlak-in-vzgon#fjord-vzgon
besedilo: »Voda z manjšo gostoto da na vsak kubični meter manj vzgona. Da uravnovesi enako težo, mora led izpodriniti več vode, ne manj.« -/
theorem fjord_vzgon (V Vm Vs : ℝ) (hV : 0 < V) (morje : vzgon 1025 g₀ Vm = 920 * V * g₀)
    (fjord : vzgon 1000 g₀ Vs = 920 * V * g₀) : vzgon 1000 g₀ (1 * m ^ 3) < vzgon 1025 g₀ (1 * m ^ 3) ∧ Vm < Vs := by
  refine ⟨by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, vzgon], ?_⟩
  have h : 1000 * Vs = 1025 * Vm := mul_right_cancel₀ (by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀] : g₀ ≠ 0) (fjord.trans morje.symm)
  have h' : 1025 * Vm = 920 * V := mul_right_cancel₀ (by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀] : g₀ ≠ 0) morje
  linarith

example := fjord_vzgon 1 (920 / 1025) 0.92 (by norm_num) (by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, vzgon]) (by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, vzgon])

/-- Kviz 6: isto telo (gostota ρ > 0) ima v tekočinah z različnima gostotama različna deleža.
trditev: FIZ-SS-1/tlak-in-vzgon#fjord-gostoti
besedilo: »vzgon povzroča tekočina, zato je delež $\rho/\rho_t$ odvisen tudi od gostote tekočine.« -/
theorem fjord_gostoti (ρ ρ₁ ρ₂ g V x₁ x₂ : ℝ) (hρ : ρ ≠ 0) (h₁ : ρ₁ ≠ 0) (h₂ : ρ₂ ≠ 0) (hg : g ≠ 0) (hV : V ≠ 0)
    (e₁ : vzgon ρ₁ g x₁ = ρ * V * g) (e₂ : vzgon ρ₂ g x₂ = ρ * V * g) (h : ρ₁ ≠ ρ₂) :
    x₁ / V = ρ / ρ₁ ∧ x₂ / V = ρ / ρ₂ ∧ x₁ / V ≠ x₂ / V := by
  have a := (delez ρ ρ₁ g V x₁ hg hV h₁).mp e₁
  have b := (delez ρ ρ₂ g V x₂ hg hV h₂).mp e₂
  refine ⟨a, b, ?_⟩
  rw [a, b, Ne, div_eq_div_iff h₁ h₂]
  exact fun e => h (mul_left_cancel₀ hρ e).symm

example := fjord_gostoti 500 1000 2000 9.8 1 0.5 0.25 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num [vzgon]) (by norm_num [vzgon]) (by norm_num)

/-- Kviz 6: led je redkejši od sladke vode, zato pri vsaki prostornini V (še tako težka gora) ne potone.
trditev: FIZ-SS-1/tlak-in-vzgon#fjord-plava
besedilo: »Odloča gostota, ne teža: led z $920\,\text{kg/m}^3$ ima še vedno manjšo gostoto kot sladka voda, zato plava.« -/
theorem fjord_plava (V : ℝ) (hV : 0 < V) : (920 : ℝ) < 1000 ∧ 920 * V * g₀ < vzgon 1000 g₀ V :=
  ⟨by norm_num, (primerjava 920 1000 g₀ V (by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀]) hV).1.mpr (by norm_num)⟩

example := fjord_plava 20000 (by norm_num)

/-- Kviz 6, izid: deleža v sladki vodi in v morju; v sladki vodi je potopljen večji del.
trditev: FIZ-SS-1/tlak-in-vzgon#fjord-delez
besedilo: »$\dfrac{V_i}{V} = \dfrac{920}{1000} = 0{,}92$, v morju pa $0{,}898$. Ledena gora se v sladki vodi pogrezne nekoliko globlje.« -/
theorem fjord_delez (V Vm Vs : ℝ) (hV : 0 < V) (morje : vzgon 1025 g₀ Vm = 920 * V * g₀)
    (fjord : vzgon 1000 g₀ Vs = 920 * V * g₀) :
    Vs / V = 920 / 1000 ∧ (920 : ℝ) / 1000 = 0.92 ∧ |Vm / V - 0.898| < 0.0005 ∧ Vm / V < Vs / V := by
  have hg : g₀ ≠ 0 := by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀]
  have a := (delez _ _ _ _ _ hg hV.ne' (by norm_num)).mp morje
  have b := (delez _ _ _ _ _ hg hV.ne' (by norm_num)).mp fjord
  rw [a, b]; norm_num [abs_lt]

example := fjord_delez 1 (920 / 1025) 0.92 (by norm_num) (by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, vzgon]) (by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, vzgon])

/-- Kviz 7: masa svinčene uteži v kilogramih in gramih; izid v gramih ni 0,28.
trditev: FIZ-SS-1/tlak-in-vzgon#svinec-kg
besedilo: »To je masa v kilogramih. Naloga sprašuje po gramih: $0{,}2825\,\mathrm{kg} = 282{,}5\,\mathrm{g}$.« -/
theorem svinec_kg : 11300 * (kg / m ^ 3) * (25 * cm ^ 3) = 0.2825 * kg ∧ 0.2825 * kg = 282.5 * gram ∧
    11300 * (kg / m ^ 3) * (25 * cm ^ 3) ≠ 0.28 * gram := by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀]

/-- Kviz 7: 11 300/25 = 452 ni masa v gramih; pravi obrazec iz gostote.
trditev: FIZ-SS-1/tlak-in-vzgon#svinec-452
besedilo: »Gostoto si delil s prostornino. Iz $\rho = \dfrac{m}{V}$ sledi $m = \rho\,V$, torej množiš.« -/
theorem svinec_452 (ρ M V : ℝ) (hV : V ≠ 0) (h : ρ = M / V) : M = ρ * V ∧ (11300 : ℝ) / 25 = 452 ∧
    11300 * (kg / m ^ 3) * (25 * cm ^ 3) ≠ 452 * gram := by
  refine ⟨by rw [h]; field_simp, by norm_num, by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀]⟩

example := svinec_452 1000 2 0.002 (by norm_num) (by norm_num)

/-- Kviz 7: brez pretvorbe 11 300 · 25 = 282 500.
trditev: FIZ-SS-1/tlak-in-vzgon#svinec-pretvorba
besedilo: »Prostornine nisi pretvoril v $\mathrm{m^3}$: $25\,\mathrm{cm^3} = 25 \cdot 10^{-6}\,\mathrm{m^3}$.« -/
theorem svinec_pretvorba : 25 * cm ^ 3 = 25 * 10 ^ (-6 : ℤ) * m ^ 3 ∧ (11300 : ℝ) * 25 = 282500 ∧
    11300 * (kg / m ^ 3) * (25 * cm ^ 3) ≠ 282500 * gram := by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀]

/-- Kviz 7, izid: natančno 282,5 g (točno na polovici), zaokroženo na 283 g.
trditev: FIZ-SS-1/tlak-in-vzgon#svinec
besedilo: »$V = 25\,\mathrm{cm^3} = 2{,}5 \cdot 10^{-5}\,\mathrm{m^3}$, zato je $m = \rho\,V = 11\,300\,\mathrm{kg/m^3} \cdot 2{,}5 \cdot 10^{-5}\,\mathrm{m^3} \approx 0{,}283\,\mathrm{kg} = 283\,\mathrm{g}$. Hitreje z $\mathrm{g/cm^3}$: $11{,}3\,\mathrm{g/cm^3} \cdot 25\,\mathrm{cm^3} \approx 283\,\mathrm{g}$.« -/
theorem svinec (M : ℝ) (h : M / (25 * cm ^ 3) = 11300 * (kg / m ^ 3)) : 25 * cm ^ 3 = 2.5 * 10 ^ (-5 : ℤ) * m ^ 3 ∧
    M = 11300 * (kg / m ^ 3) * (2.5 * 10 ^ (-5 : ℤ) * m ^ 3) ∧ |M - 0.283 * kg| ≤ 0.0005 * kg ∧
    0.283 * kg = 283 * gram ∧ 11300 * (kg / m ^ 3) = 11.3 * (gram / cm ^ 3) ∧
    M = 11.3 * (gram / cm ^ 3) * (25 * cm ^ 3) ∧ |M - 283 * gram| ≤ 0.5 * gram := by
  have e : M = 0.2825 := by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀] at h; linarith
  subst e; norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀, abs_le]

example := svinec 0.2825 (by norm_num [m, cm, L, N, Pa, kPa, bar, kg, gram, tona, g₀])

end Evklid.Lekcije.FIZ_SS_1.TlakInVzgon
