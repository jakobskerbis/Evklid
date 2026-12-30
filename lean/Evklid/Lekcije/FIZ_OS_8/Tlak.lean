/-
vir: content/lessons/FIZ-OS-8/tlak.md
sha256: 68e79d1e3711ce92c1d583967d760ca0f2921b6b305859a957627566721d1630
Model: količine so realna števila v osnovnih enotah SI, enota je faktor (m = N = kg = 1, cm = m/100, Pa = N/m²,
kPa = 1000 Pa, bar = 100 000 Pa). Tlak je p = F/S, sila je pravokotna na ploskev in enakomerno porazdeljena, ploščina je
različna od 0 (oziroma pozitivna). Hidrostatični tlak je `tlakStolpca`: teža navpičnega stolpca tekočine z osnovno
ploskvijo S in višino h (od gladine do točke), deljena s S; obrazec ρ·g·h je iz tega izpeljan, tekočina ima povsod enako
gostoto. »Oblika posode ni pomembna« pomeni: rezultat ni odvisen od ploščine dna. g = 10 N/kg kot v lekciji.
»Približno« je meja napake.
Ni v Leanu: da tekočina pritiska v vse smeri in pravokotno na ploskev (izkustveno dejstvo), da je zračni tlak približno
100 000 Pa in tlak lista papirja približno 1 Pa (merjena podatka), odtisi v estrihu, simulacija (razmerje ploskev
opeke), laboratorij z manometrom, temelji in posedanje, zgodbe, navodila in risbe.
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false
set_option linter.unreachableTactic false
set_option linter.unusedTactic false
set_option linter.unnecessarySeqFocus false

namespace Evklid.Lekcije.FIZ_OS_8.Tlak

/-- meter -/
noncomputable def m : ℝ := 1
/-- centimeter -/
noncomputable def cm : ℝ := m / 100
/-- newton -/
noncomputable def N : ℝ := 1
/-- kilogram -/
noncomputable def kg : ℝ := 1
/-- paskal -/
noncomputable def Pa : ℝ := N / m ^ 2
/-- kilopaskal -/
noncomputable def kPa : ℝ := 1000 * Pa
/-- bar -/
noncomputable def bar : ℝ := 100000 * Pa

/-- Teža stolpca tekočine (gostota ρ, osnovna ploskev S, višina h, prostornina S·h), deljena z osnovno ploskvijo. -/
noncomputable def tlakStolpca (ρ g h S : ℝ) : ℝ := ρ * (S * h) * g / S

/-- Osnovna ploskev se pokrajša.
pomozno -/
theorem stolpec (ρ g h S : ℝ) (hS : S ≠ 0) : tlakStolpca ρ g h S = ρ * g * h := by
  unfold tlakStolpca; field_simp

/-- Pri isti sili F > 0 je tlak na k-krat večji ploskvi k-krat manjši.
pomozno -/
theorem veckratnik (F S k : ℝ) : F / (k * S) = F / S / k := by
  rw [mul_comm, div_div]

/-! ## Razlaga -/

/-- Razlaga 1: p je tlak natanko tedaj, ko dobi vsaka ploskev x silo p·x in cela ploskev S silo F.
trditev: FIZ-OS-8/tlak#tlak
besedilo: »$$p = \frac{F}{S}$$« -/
theorem tlak (p F S : ℝ) (hS : S ≠ 0) : p = F / S ↔ ∃ f : ℝ → ℝ, (∀ x, f x = p * x) ∧ f 1 = p ∧ f S = F := by
  constructor
  · rintro rfl
    exact ⟨fun x => F / S * x, fun _ => rfl, by ring, by field_simp⟩
  · rintro ⟨f, hf, -, h⟩
    rw [← h, hf]; field_simp

example := tlak 2000 40 0.02 (by norm_num)

/-- Razlaga 1: telo miruje na vodoravnih tleh (sila tal P uravnovesi težo), telo pa pritiska na tla z nasprotno enako silo
(3. Newtonov zakon). Zaokrožitev 9,81 na 10.
trditev: FIZ-OS-8/tlak#sila-je-teza
besedilo: »Pri telesu, ki leži na vodoravnih tleh, je ta sila njegova teža $F_g = m \cdot g$, kjer je $g \approx 10\,\mathrm{N/kg}$.« -/
theorem sila_je_teza (M g P F : ℝ) (mir : P - M * g = 0) (vzajemno : F = P) :
    F = M * g ∧ |(9.81 : ℝ) - 10| < 0.5 := by
  refine ⟨by linarith, by norm_num [abs_lt]⟩

example := sila_je_teza 4 10 40 40 (by norm_num) rfl

/-- Hitri preizkus: 100 N na 0,5 m² in na 1 m².
trditev: FIZ-OS-8/tlak#hitri-1
besedilo: »Pri drugem: $200\,\mathrm{Pa}$ namesto $100\,\mathrm{Pa}$.« -/
theorem hitri_1 : 100 * N / (0.5 * m ^ 2) = 200 * Pa ∧ 100 * N / (1 * m ^ 2) = 100 * Pa ∧
    100 * N / (1 * m ^ 2) < 100 * N / (0.5 * m ^ 2) := by norm_num [m, cm, N, Pa, kPa, bar, kg]

/-- Razlaga 2: F newtonov na S kvadratnih metrov je F/S paskalov; za F = S = 1 je to 1 Pa.
trditev: FIZ-OS-8/tlak#paskal
besedilo: »$$1\,\mathrm{Pa} = 1\,\frac{\mathrm{N}}{\mathrm{m^2}}$$« -/
theorem paskal (F S : ℝ) : F * N / (S * m ^ 2) = F / S * Pa ∧ 1 * Pa = 1 * (N / m ^ 2) := by
  constructor <;> simp [m, cm, N, Pa, kPa, bar, kg]

/-- Razlaga 2: pretvorba med Pa, kPa in bar v obe smeri.
trditev: FIZ-OS-8/tlak#kpa-bar
besedilo: »Zato pogosto pišemo $1\,\mathrm{kPa} = 1000\,\mathrm{Pa}$ ali $1\,\mathrm{bar} = 100\,000\,\mathrm{Pa}$« -/
theorem kpa_bar (x : ℝ) : x * kPa = x * 1000 * Pa ∧ x * bar = x * 100000 * Pa ∧
    x * Pa = x / 1000 * kPa ∧ x * Pa = x / 100000 * bar := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> norm_num [m, cm, N, Pa, kPa, bar, kg] <;> ring

/-- Razlaga 2: iz 1 m = 100 cm.
trditev: FIZ-OS-8/tlak#m2-cm2
besedilo: »$1\,\mathrm{m^2} = 10\,000\,\mathrm{cm^2}$.« -/
theorem m2_cm2 : 1 * m ^ 2 = 10000 * cm ^ 2 := by norm_num [m, cm, N, Pa, kPa, bar, kg]

/-- Hitri preizkus: 50 cm².
trditev: FIZ-OS-8/tlak#hitri-2
besedilo: »*Hitri preizkus:* koliko $\mathrm{m^2}$ je $50\,\mathrm{cm^2}$? ($0{,}005\,\mathrm{m^2}$.)« -/
theorem hitri_2 : 50 * cm ^ 2 = 0.005 * m ^ 2 := by norm_num [m, cm, N, Pa, kPa, bar, kg]

/-- Premisli: 60 cm je dvakrat 30 cm; na vsakem metru dolžine d se ista teža porazdeli po dvakrat večji ploskvi.
trditev: FIZ-OS-8/tlak#temelj
besedilo: »Teža stene in strehe se na temelju porazdeli po dvakrat večji ploskvi, zato je tlak na zemljo približno dvakrat manjši« -/
theorem temelj (F d : ℝ) (hd : 0 < d) : 0 < 30 * cm * d ∧ 60 * cm * d = 2 * (30 * cm * d) ∧
    F / (60 * cm * d) = F / (30 * cm * d) / 2 := by
  have h : 60 * cm * d = 2 * (30 * cm * d) := by ring
  exact ⟨by norm_num [m, cm, N, Pa, kPa, bar, kg]; exact hd, h, by rw [h, veckratnik]⟩

example := temelj 6000 1 (by norm_num)

/-- Razlaga 5: teža stolpca, deljena z osnovno ploskvijo.
trditev: FIZ-OS-8/tlak#hidrostaticni
besedilo: »$$p = \rho \cdot g \cdot h$$« -/
theorem hidrostaticni (ρ g h S p : ℝ) (hS : S ≠ 0) (hp : p = ρ * (S * h) * g / S) : p = ρ * g * h := by
  rw [hp]; exact stolpec ρ g h S hS

example := hidrostaticni 1000 10 2 0.5 20000 (by norm_num) (by norm_num)

/-- Razlaga 5, tabela za vodo (ρ = 1000 kg/m³, g = 10 N/kg), za vsako osnovno ploskev.
trditev: FIZ-OS-8/tlak#tabela
besedilo: »| $1\,\mathrm{m}$ | $10\,000\,\mathrm{Pa}$ | | $2\,\mathrm{m}$ | $20\,000\,\mathrm{Pa}$ | | $5\,\mathrm{m}$ | $50\,000\,\mathrm{Pa}$ | | $10\,\mathrm{m}$ | $100\,000\,\mathrm{Pa}$ |« -/
theorem tabela (S : ℝ) (hS : S ≠ 0) : ∀ p ∈ ([(1, 10000), (2, 20000), (5, 50000), (10, 100000)] : List (ℝ × ℝ)),
    tlakStolpca 1000 10 (p.1 * m) S = p.2 * Pa := by
  intro p hp
  rw [stolpec _ _ _ _ hS]
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
  rcases hp with rfl | rfl | rfl | rfl <;> norm_num [m, cm, N, Pa, kPa, bar, kg]

example := tabela 1 (by norm_num) (2, 20000) (by simp)

/-- Razlaga 5: premo sorazmerje, za vsako tekočino in globino.
trditev: FIZ-OS-8/tlak#dvakrat-globlje
besedilo: »Dvakrat globlje pomeni dvakrat večji tlak: tlak je premo sorazmeren z globino« -/
theorem dvakrat_globlje (ρ g h S k : ℝ) (hS : S ≠ 0) :
    tlakStolpca ρ g (2 * h) S = 2 * tlakStolpca ρ g h S ∧ tlakStolpca ρ g (k * h) S = k * tlakStolpca ρ g h S := by
  simp only [stolpec _ _ _ _ hS]
  constructor <;> ring

example := dvakrat_globlje 1000 10 2 1 3 (by norm_num)

/-- Hitri preizkus: 4 m pod gladino vode.
trditev: FIZ-OS-8/tlak#hitri-4
besedilo: »$40\,000\,\mathrm{Pa}$.)« -/
theorem hitri_4 (S : ℝ) (hS : S ≠ 0) : tlakStolpca 1000 10 (4 * m) S = 40000 * Pa := by
  rw [stolpec _ _ _ _ hS]; norm_num [m, cm, N, Pa, kPa, bar, kg]

example := hitri_4 1 (by norm_num)

/-- Razlaga 6: ρ·g·h za vsako ploščino dna S > 0, zato pri isti višini v dveh posodah isti tlak.
trditev: FIZ-OS-8/tlak#vsaka-posoda
besedilo: »Formula $p = \rho g h$ velja za vsako posodo« -/
theorem vsaka_posoda (ρ g h : ℝ) : (∀ S : ℝ, 0 < S → tlakStolpca ρ g h S = ρ * g * h) ∧
    ∀ S₁ S₂ : ℝ, 0 < S₁ → 0 < S₂ → tlakStolpca ρ g h S₁ = tlakStolpca ρ g h S₂ :=
  ⟨fun S h' => stolpec _ _ _ _ h'.ne', fun S₁ S₂ h₁ h₂ => by rw [stolpec _ _ _ _ h₁.ne', stolpec _ _ _ _ h₂.ne']⟩

example := (vsaka_posoda 1000 10 4).1 2 (by norm_num)
example := (vsaka_posoda 1000 10 4).2 2 30 (by norm_num) (by norm_num)

/-- Premisli: cev z dnom S₁ in bazen z večjim dnom S₂, oba globoka 4 m; tlaka sta enaka, teža vode v bazenu je večja.
trditev: FIZ-OS-8/tlak#cev-bazen
besedilo: »Nikjer, enak je: $40\,000\,\mathrm{Pa}$. V bazenu je sicer veliko več vode, a ta pritiska na veliko večje dno. Na vsak kvadratni meter dna pritiska stolpec iste višine $h$.« -/
theorem cev_bazen (S₁ S₂ : ℝ) (h₁ : 0 < S₁) (h : S₁ < S₂) :
    tlakStolpca 1000 10 (4 * m) S₁ = 40000 * Pa ∧ tlakStolpca 1000 10 (4 * m) S₂ = 40000 * Pa ∧
    1000 * (S₁ * (4 * m)) * 10 < 1000 * (S₂ * (4 * m)) * 10 := by
  refine ⟨hitri_4 _ h₁.ne', hitri_4 _ (h₁.trans h).ne', ?_⟩
  norm_num [m, cm, N, Pa, kPa, bar, kg]; linarith

example := cev_bazen 0.01 50 (by norm_num) (by norm_num)

/-- Razlaga 6: tlak je isti za vsaki dve posodi z istim h, čeprav sta ploščini in prostornini S·h različni.
trditev: FIZ-OS-8/tlak#oblika-posode
besedilo: »Oblika posode torej ni pomembna: v formuli $p = \rho g h$ ni ploščine in ni prostornine vode.« -/
theorem oblika_posode (ρ g h S₁ S₂ : ℝ) (hh : h ≠ 0) (h₁ : S₁ ≠ 0) (h₂ : S₂ ≠ 0) (h₁₂ : S₁ ≠ S₂) :
    S₁ * h ≠ S₂ * h ∧ tlakStolpca ρ g h S₁ = ρ * g * h ∧ tlakStolpca ρ g h S₂ = ρ * g * h :=
  ⟨fun e => h₁₂ (mul_right_cancel₀ hh e), stolpec _ _ _ _ h₁, stolpec _ _ _ _ h₂⟩

example := oblika_posode 1000 10 4 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 6: na osnovno ploskev S deluje sila zraka p₀·S in teža stolpca tekočine.
trditev: FIZ-OS-8/tlak#celotni-tlak
besedilo: »Celotni tlak v globini je zato $p_0 + \rho g h$, kjer je $p_0$ zračni tlak« -/
theorem celotni_tlak (p₀ ρ g h S : ℝ) (hS : S ≠ 0) : (p₀ * S + ρ * (S * h) * g) / S = p₀ + ρ * g * h := by
  field_simp

example := celotni_tlak 100000 1000 10 2 1 (by norm_num)

/-! ## Primer 1: zidak -/

/-- Primer 1, obrazec: F newtonov na S cm² da F/(S/10 000) Pa.
trditev: FIZ-OS-8/tlak#formula-1
besedilo: »$p = \dfrac{F}{S}$, ploščina v $\mathrm{m^2}$ ($1\,\mathrm{m^2} = 10\,000\,\mathrm{cm^2}$)« -/
theorem formula_1 (F S : ℝ) : 1 * m ^ 2 = 10000 * cm ^ 2 ∧ F * N / (S * cm ^ 2) = F / (S / 10000) * Pa := by
  refine ⟨m2_cm2, ?_⟩
  have : S * cm ^ 2 = S / 10000 := by norm_num [m, cm, N, Pa, kPa, bar, kg]; ring
  rw [this]; norm_num [m, cm, N, Pa, kPa, bar, kg]

/-- Primer 1, 1. korak.
trditev: FIZ-OS-8/tlak#zidak-1
besedilo: »$S = 200 : 10\,000 = 0{,}02\,\mathrm{m^2}$.« -/
theorem zidak_1 : 200 * cm ^ 2 = 200 / 10000 * m ^ 2 ∧ 200 / 10000 * m ^ 2 = 0.02 * m ^ 2 := by norm_num [m, cm, N, Pa, kPa, bar, kg]

/-- Primer 1, 2. korak: zidak s težo 40 N miruje, tla ga držijo s silo P, na tla pritiska nasprotno enako.
trditev: FIZ-OS-8/tlak#zidak-2
besedilo: »Sila na tla je teža zidaka, $F = 40\,\mathrm{N}$, ker zidak leži na vodoravnih tleh.« -/
theorem zidak_2 (P F : ℝ) (mir : P - 40 * N = 0) (vzajemno : F = P) : F = 40 * N := by linarith

example := zidak_2 40 40 (by norm_num [m, cm, N, Pa, kPa, bar, kg]) rfl

/-- Primer 1, 3. korak.
trditev: FIZ-OS-8/tlak#zidak-3
besedilo: »$p = \dfrac{40\,\mathrm{N}}{0{,}02\,\mathrm{m^2}} = 2000\,\mathrm{Pa}$.« -/
theorem zidak_3 : 40 * N / (0.02 * m ^ 2) = 2000 * Pa := by norm_num [m, cm, N, Pa, kPa, bar, kg]

/-- Primer 1, odgovor iz podatkov naloge.
trditev: FIZ-OS-8/tlak#zidak-4
besedilo: »Odgovor: zidak pritiska na tla s tlakom $2000\,\mathrm{Pa} = 2\,\mathrm{kPa}$.« -/
theorem zidak_4 (p : ℝ) (h : 40 * N = p * (200 * cm ^ 2)) : p = 2000 * Pa ∧ p = 2 * kPa := by
  norm_num [m, cm, N, Pa, kPa, bar, kg] at *
  linarith

example := zidak_4 2000 (by norm_num [m, cm, N, Pa, kPa, bar, kg])

/-! ## Primer 2: Luka -/

/-- Primer 2, obrazec: tlak na pravokotnik s stranicama a, b > 0 je F/(a·b); pravokotnik je produkt intervalov s to ploščino.
trditev: FIZ-OS-8/tlak#formula-2
besedilo: »$p = \dfrac{F}{S}$, ploščina pravokotnika $S = a \cdot b$« -/
theorem formula_2 (p F S a b : ℝ) (ha : 0 < a) (hb : 0 < b)
    (hS : S = (MeasureTheory.volume (Set.Icc 0 a ×ˢ Set.Icc 0 b : Set (ℝ × ℝ))).toReal) (h : F = p * S) :
    S = a * b ∧ p = F / S := by
  have e : S = a * b := by
    rw [hS, MeasureTheory.Measure.volume_eq_prod, MeasureTheory.Measure.prod_prod, ENNReal.toReal_mul]
    simp [ha.le, hb.le]
  have : S ≠ 0 := by rw [e]; positivity
  exact ⟨e, by rw [h]; field_simp⟩

example := formula_2 2000 600 _ 1 0.3 (by norm_num) (by norm_num) rfl (by
  rw [MeasureTheory.Measure.volume_eq_prod, MeasureTheory.Measure.prod_prod, ENNReal.toReal_mul]; norm_num)

/-- Primer 2, 1. korak.
trditev: FIZ-OS-8/tlak#luka-1
besedilo: »Copati: $S_1 = 400 : 10\,000 = 0{,}04\,\mathrm{m^2}$, zato $p_1 = \dfrac{600\,\mathrm{N}}{0{,}04\,\mathrm{m^2}} = 15\,000\,\mathrm{Pa}$.« -/
theorem luka_1 : 400 * cm ^ 2 = 400 / 10000 * m ^ 2 ∧ 400 / 10000 * m ^ 2 = 0.04 * m ^ 2 ∧
    600 * N / (0.04 * m ^ 2) = 15000 * Pa := by norm_num [m, cm, N, Pa, kPa, bar, kg]

/-- Primer 2, 2. korak.
trditev: FIZ-OS-8/tlak#luka-2
besedilo: »Deska: $S_2 = 1\,\mathrm{m} \cdot 0{,}3\,\mathrm{m} = 0{,}3\,\mathrm{m^2}$, zato $p_2 = \dfrac{600\,\mathrm{N}}{0{,}3\,\mathrm{m^2}} = 2000\,\mathrm{Pa}$.« -/
theorem luka_2 : 1 * m * (0.3 * m) = 0.3 * m ^ 2 ∧ 600 * N / (0.3 * m ^ 2) = 2000 * Pa := by norm_num [m, cm, N, Pa, kPa, bar, kg]

/-- Primer 2, 3. korak: razmerje tlakov je enako razmerju ploščin.
trditev: FIZ-OS-8/tlak#luka-3
besedilo: »Razmerje: $15\,000 : 2000 = 7{,}5$. Sila je enaka, ploščina pa $7{,}5$-krat večja.« -/
theorem luka_3 : 15000 * Pa / (2000 * Pa) = 7.5 ∧ 1 * m * (0.3 * m) = 7.5 * (400 * cm ^ 2) := by norm_num [m, cm, N, Pa, kPa, bar, kg]

/-- Primer 2, odgovor iz podatkov naloge: p₁ v copatih, p₂ na deski, ista teža.
trditev: FIZ-OS-8/tlak#luka-4
besedilo: »Odgovor: v copatih je tlak $15\,000\,\mathrm{Pa}$, na deski $2000\,\mathrm{Pa}$, torej $7{,}5$-krat manjši. Luka nima prav: enaka teža ne pomeni enakega tlaka.« -/
theorem luka_4 (p₁ p₂ : ℝ) (h₁ : p₁ = 600 * N / (400 * cm ^ 2)) (h₂ : p₂ = 600 * N / (1 * m * (0.3 * m))) :
    p₁ = 15000 * Pa ∧ p₂ = 2000 * Pa ∧ p₂ = p₁ / 7.5 ∧ p₁ ≠ p₂ := by
  subst h₁ h₂; norm_num [m, cm, N, Pa, kPa, bar, kg]

example := luka_4 15000 2000 (by norm_num [m, cm, N, Pa, kPa, bar, kg]) (by norm_num [m, cm, N, Pa, kPa, bar, kg])

/-! ## Primer 3: zamašek -/

/-- Primer 3, obrazec.
trditev: FIZ-OS-8/tlak#formula-3
besedilo: »Najprej $p = \rho \, g \, h$, nato iz $p = \dfrac{F}{S}$ sledi $F = p \cdot S$« -/
theorem formula_3 (ρ g h S p F : ℝ) (hS : S ≠ 0) (h₁ : p = tlakStolpca ρ g h S) (h₂ : p = F / S) :
    p = ρ * g * h ∧ F = p * S := by
  refine ⟨by rw [h₁, stolpec _ _ _ _ hS], by rw [h₂]; field_simp⟩

example := formula_3 1000 10 1.5 0.002 15000 30 (by norm_num) (by norm_num [tlakStolpca]) (by norm_num)

/-- Primer 3, 1. korak.
trditev: FIZ-OS-8/tlak#zamasek-1
besedilo: »Tlak na dnu: $p = 1000 \cdot 10 \cdot 1{,}5 = 15\,000\,\mathrm{Pa}$.« -/
theorem zamasek_1 : tlakStolpca 1000 10 (1.5 * m) (20 * cm ^ 2) = 1000 * 10 * 1.5 ∧
    (1000 : ℝ) * 10 * 1.5 = 15000 * Pa := by norm_num [m, cm, N, Pa, kPa, bar, kg, tlakStolpca]

/-- Primer 3, 2. korak.
trditev: FIZ-OS-8/tlak#zamasek-2
besedilo: »Ploščina v $\mathrm{m^2}$: $S = 20 : 10\,000 = 0{,}002\,\mathrm{m^2}$.« -/
theorem zamasek_2 : 20 * cm ^ 2 = 20 / 10000 * m ^ 2 ∧ 20 / 10000 * m ^ 2 = 0.002 * m ^ 2 := by norm_num [m, cm, N, Pa, kPa, bar, kg]

/-- Primer 3, 3. korak: iskana je sila.
trditev: FIZ-OS-8/tlak#zamasek-3
besedilo: »Iščemo silo, zato formulo obrnemo: $F = p \cdot S$.« -/
theorem zamasek_3 (p F S : ℝ) (hS : S ≠ 0) : p = F / S ↔ F = p * S := by rw [eq_div_iff hS, eq_comm]

example := zamasek_3 15000 30 0.002 (by norm_num)

/-- Primer 3, 4. korak.
trditev: FIZ-OS-8/tlak#zamasek-4
besedilo: »$F = 15\,000 \cdot 0{,}002 = 30\,\mathrm{N}$.« -/
theorem zamasek_4 : 15000 * Pa * (0.002 * m ^ 2) = 30 * N := by norm_num [m, cm, N, Pa, kPa, bar, kg]

/-- Primer 3, odgovor iz podatkov naloge; telo z maso 3 kg ima pri g = 10 N/kg težo 30 N.
trditev: FIZ-OS-8/tlak#zamasek-5
besedilo: »Odgovor: voda pritiska na zamašek s silo $30\,\mathrm{N}$, približno tako kot teža telesa z maso $3\,\mathrm{kg}$« -/
theorem zamasek_5 (F : ℝ) (h : F / (20 * cm ^ 2) = tlakStolpca 1000 10 (1.5 * m) (20 * cm ^ 2)) :
    F = 30 * N ∧ F = 3 * kg * (10 * (N / kg)) := by
  norm_num [m, cm, N, Pa, kPa, bar, kg, tlakStolpca] at *
  linarith

example := zamasek_5 30 (by norm_num [m, cm, N, Pa, kPa, bar, kg, tlakStolpca])

/-! ## Primer 4: vodohran -/

/-- Primer 4, obrazec.
trditev: FIZ-OS-8/tlak#formula-4
besedilo: »Iz $p = \rho \, g \, h$ sledi $h = \dfrac{p}{\rho \cdot g}$« -/
theorem formula_4 (p ρ g h : ℝ) (hρ : ρ ≠ 0) (hg : g ≠ 0) : p = ρ * g * h ↔ h = p / (ρ * g) := by
  rw [eq_div_iff (mul_ne_zero hρ hg), eq_comm, mul_comm h]

example := formula_4 150000 1000 10 15 (by norm_num) (by norm_num)

/-- Primer 4, 1. korak: gladina na višini y₀, cev na višini y₁; globina cevi pod gladino je višina gladine nad cevjo.
trditev: FIZ-OS-8/tlak#vodohran-1
besedilo: »Višina gladine nad cevjo je ravno globina cevi pod gladino, torej $h$. Zato $p = \rho g h$ delimo z $\rho \cdot g$.« -/
theorem vodohran_1 (y₀ y₁ h p ρ g : ℝ) (hρ : ρ ≠ 0) (hg : g ≠ 0) (gladina : y₀ = y₁ + h) (hp : p = ρ * g * (y₀ - y₁)) :
    p / (ρ * g) = h := by
  rw [hp, gladina]; field_simp; ring

example := vodohran_1 15 0 15 150000 1000 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 4, 2. korak.
trditev: FIZ-OS-8/tlak#vodohran-2
besedilo: »Imenovalec: $\rho \cdot g = 1000 \cdot 10 = 10\,000$.« -/
theorem vodohran_2 : 1000 * (kg / m ^ 3) * (10 * (N / kg)) = 10000 * (N / m ^ 3) := by norm_num [m, cm, N, Pa, kPa, bar, kg]

/-- Primer 4, izid iz podatkov; 10 m vode da 100 000 Pa.
trditev: FIZ-OS-8/tlak#vodohran-3
besedilo: »$h = 15\,\mathrm{m}$. Smiselno: vsakih $10\,\mathrm{m}$ vode da približno $100\,000\,\mathrm{Pa}$.« -/
theorem vodohran_3 (h S : ℝ) (hS : S ≠ 0) : (150000 * Pa = tlakStolpca 1000 10 h S ↔ h = 15 * m) ∧
    tlakStolpca 1000 10 (10 * m) S = 100000 * Pa := by
  simp only [stolpec _ _ _ _ hS]
  norm_num [m, cm, N, Pa, kPa, bar, kg]
  constructor <;> intro h <;> linarith

example := vodohran_3 15 1 (by norm_num)

/-! ## Pogoste napake -/

/-- Napaka 1: na 7,5-krat večji ploskvi.
trditev: FIZ-OS-8/tlak#enaka-sila
besedilo: »ista teža na $7{,}5$-krat večji ploskvi da $7{,}5$-krat manjši tlak« -/
theorem enaka_sila (F S : ℝ) : F / (7.5 * S) = F / S / 7.5 := veckratnik F S 7.5

/-- Napaka 2: število F/S pri S v cm² je 10 000-krat manjše od tlaka v paskalih.
trditev: FIZ-OS-8/tlak#cm2-napaka
besedilo: »Potem rezultat ni v paskalih, ampak $10\,000$-krat premajhen. Pred računom pretvori v $\mathrm{m^2}$.« -/
theorem cm2_napaka (F S : ℝ) : F / S = F * N / (S * cm ^ 2) / Pa / 10000 := by
  norm_num [m, cm, N, Pa, kPa, bar, kg]
  ring

/-- Napaka 3: posodi z istim h in večjim dnom S₂ > S₁: tlak enak, sila na dno večja (ρ, g, h > 0).
trditev: FIZ-OS-8/tlak#vec-vode
besedilo: »Hidrostatični tlak je odvisen le od gostote in globine, ne od količine vode ali oblike posode. Več vode da večjo silo na večje dno, tlak pa ostane enak.« -/
theorem vec_vode (ρ g h S₁ S₂ : ℝ) (hρ : 0 < ρ) (hg : 0 < g) (hh : 0 < h) (h₁ : 0 < S₁) (h₂ : S₁ < S₂) :
    tlakStolpca ρ g h S₁ = ρ * g * h ∧ tlakStolpca ρ g h S₂ = ρ * g * h ∧ S₁ * h < S₂ * h ∧
    tlakStolpca ρ g h S₁ * S₁ < tlakStolpca ρ g h S₂ * S₂ := by
  have e₁ := stolpec ρ g h S₁ h₁.ne'
  have e₂ := stolpec ρ g h S₂ (h₁.trans h₂).ne'
  exact ⟨e₁, e₂, mul_lt_mul_of_pos_right h₂ hh, by rw [e₁, e₂]; exact mul_lt_mul_of_pos_left h₂ (by positivity)⟩

example := vec_vode 1000 10 2 1 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Povzetek -/

/-- Povzetek: količnik in enota.
trditev: FIZ-OS-8/tlak#povzetek-tlak
besedilo: »Tlak je količnik pravokotne sile in ploščine: $p = \dfrac{F}{S}$. Enota je paskal, $1\,\mathrm{Pa} = 1\,\mathrm{N/m^2}$.« -/
theorem povzetek_tlak (p F S : ℝ) (hS : S ≠ 0) (h : F * N = p * Pa * (S * m ^ 2)) :
    p = F / S ∧ 1 * Pa = 1 * (N / m ^ 2) := by
  norm_num [m, cm, N, Pa, kPa, bar, kg] at *
  rw [h]; field_simp

example := povzetek_tlak 2000 40 0.02 (by norm_num) (by norm_num [m, cm, N, Pa, kPa, bar, kg])

/-- Povzetek: pri isti sili F > 0 je tlak na manjši ploskvi večji, in obratno.
trditev: FIZ-OS-8/tlak#povzetek-ploskev
besedilo: »Pri isti sili manjša ploskev pomeni večji tlak (dleto), večja manjši (deska, temelj).« -/
theorem povzetek_ploskev (F S₁ S₂ : ℝ) (hF : 0 < F) (h₁ : 0 < S₁) (h₂ : 0 < S₂) : S₁ < S₂ ↔ F / S₂ < F / S₁ :=
  (div_lt_div_iff_of_pos_left hF h₂ h₁).symm

example := povzetek_ploskev 600 0.04 0.3 (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: pretvorba ploščine x cm².
trditev: FIZ-OS-8/tlak#povzetek-enote
besedilo: »Pred računom pretvori $\mathrm{cm^2}$ v $\mathrm{m^2}$: $1\,\mathrm{m^2} = 10\,000\,\mathrm{cm^2}$.« -/
theorem povzetek_enote (x : ℝ) : 1 * m ^ 2 = 10000 * cm ^ 2 ∧ x * cm ^ 2 = x / 10000 * m ^ 2 := by
  refine ⟨m2_cm2, ?_⟩
  norm_num [m, cm, N, Pa, kPa, bar, kg]; ring

/-- Povzetek: h je razlika višin gladine y₀ in točke y; tlak ni odvisen od ploščine S.
trditev: FIZ-OS-8/tlak#povzetek-hidro
besedilo: »Hidrostatični tlak: $p = \rho g h$, $h$ je globina pod gladino. Ni odvisen od oblike posode ali količine tekočine.« -/
theorem povzetek_hidro (ρ g y₀ y h : ℝ) (hh : h = y₀ - y) (S : ℝ) (hS : S ≠ 0) :
    tlakStolpca ρ g (y₀ - y) S = ρ * g * h ∧ ∀ S' : ℝ, S' ≠ 0 → tlakStolpca ρ g h S' = tlakStolpca ρ g h S := by
  subst hh
  exact ⟨stolpec _ _ _ _ hS, fun S' h' => by rw [stolpec _ _ _ _ h', stolpec _ _ _ _ hS]⟩

example := (povzetek_hidro 1000 10 5 3 2 (by norm_num) 1 (by norm_num)).2 7 (by norm_num)

/-- Povzetek: vsakih 10 m vode doda 100 000 Pa (pri g = 10 N/kg), pri g = 9,81 N/kg pa 98 100 Pa.
trditev: FIZ-OS-8/tlak#povzetek-10m
besedilo: »V vodi tlak naraste za približno $100\,000\,\mathrm{Pa}$ na vsakih $10\,\mathrm{m}$.« -/
theorem povzetek_10m (h S : ℝ) (hS : S ≠ 0) :
    tlakStolpca 1000 10 (h + 10) S - tlakStolpca 1000 10 h S = 100000 * Pa ∧
    |tlakStolpca 1000 9.81 (h + 10) S - tlakStolpca 1000 9.81 h S - 100000 * Pa| < 2000 * Pa := by
  simp only [stolpec _ _ _ _ hS]
  constructor
  · norm_num [m, cm, N, Pa, kPa, bar, kg]; ring
  · have : 1000 * 9.81 * (h + 10) - 1000 * 9.81 * h - 100000 * Pa = -1900 := by norm_num [m, cm, N, Pa, kPa, bar, kg]; ring
    rw [this]; norm_num [m, cm, N, Pa, kPa, bar, kg, abs_lt]

example := povzetek_10m 3 1 (by norm_num)

/-- Povzetek: obrnjeni obrazec za silo.
trditev: FIZ-OS-8/tlak#povzetek-sila
besedilo: »Silo na ploskev dobimo z $F = p \cdot S$.« -/
theorem povzetek_sila (p F S : ℝ) (hS : S ≠ 0) (h : p = F / S) : F = p * S := (zamasek_3 p F S hS).mp h

example := povzetek_sila 15000 30 0.002 (by norm_num) (by norm_num)

/-! ## Izpeljava -/

/-- Isti stolpec nad vsakim delom dna: sila na dno iz n enakih stolpcev je n-krat večja, tlak pa enak (n > 0).
trditev: FIZ-OS-8/tlak#skleda
besedilo: »V skledi je stolpcev več, a vsak pritiska enako. Zato je tlak na dnu enak, sila na celotno dno pa je v skledi večja.« -/
theorem skleda (ρ g h S : ℝ) (n : ℕ) (hn : n ≠ 0) (hS : S ≠ 0) :
    ρ * (n * S * h) * g = n * (ρ * (S * h) * g) ∧ tlakStolpca ρ g h (n * S) = tlakStolpca ρ g h S := by
  have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast hn
  exact ⟨by ring, by rw [stolpec _ _ _ _ hS, stolpec _ _ _ _ (mul_ne_zero hn' hS)]⟩

example := skleda 1000 10 1 0.0001 100 (by norm_num) (by norm_num)

/-- Izpeljava 1: prostornina in masa stolpca (gostota ρ = M/V).
trditev: FIZ-OS-8/tlak#izpeljava-masa
besedilo: »Prostornina valja je $V = S \cdot h$, masa tekočine v njem pa $m = \rho V = \rho S h$« -/
theorem izpeljava_masa (V S h M ρ : ℝ) (hS : S ≠ 0) (hh : h ≠ 0) (hV : V = S * h) (hρ : ρ = M / V) :
    M = ρ * V ∧ ρ * V = ρ * S * h := by
  have : V ≠ 0 := by rw [hV]; exact mul_ne_zero hS hh
  exact ⟨by rw [hρ]; field_simp, by rw [hV]; ring⟩

example := izpeljava_masa 2 1 2 2000 1000 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Izpeljava 2: teža stolpca.
trditev: FIZ-OS-8/tlak#izpeljava-teza
besedilo: »$$F_g = m g = \rho S h g.$$« -/
theorem izpeljava_teza (M ρ S h g Fg : ℝ) (hM : M = ρ * (S * h)) (hF : Fg = M * g) :
    Fg = M * g ∧ M * g = ρ * S * h * g := ⟨hF, by rw [hM]; ring⟩

example := izpeljava_teza 2000 1000 1 2 10 20000 (by norm_num) (by norm_num)

/-- Izpeljava 3: tlak na osnovno ploskev.
trditev: FIZ-OS-8/tlak#izpeljava-tlak
besedilo: »$$p = \frac{F_g}{S} = \frac{\rho S h g}{S} = \rho g h.$$« -/
theorem izpeljava_tlak (ρ S h g Fg : ℝ) (hS : S ≠ 0) (hF : Fg = ρ * S * h * g) :
    Fg / S = ρ * S * h * g / S ∧ ρ * S * h * g / S = ρ * g * h := ⟨by rw [hF], by field_simp⟩

example := izpeljava_tlak 1000 1 2 10 20000 (by norm_num) (by norm_num)

/-- Izpeljava, sklep: enaki ρ, g, h dajo enak tlak pri vseh ploščinah.
trditev: FIZ-OS-8/tlak#izpeljava-sklep
besedilo: »Ploščina $S$ se pokrajša. Zato tlak ni odvisen od širine valja ali oblike posode, ampak le od $\rho$, $g$ in $h$.« -/
theorem izpeljava_sklep (ρ g h : ℝ) : ∃ p : ℝ, p = ρ * g * h ∧ ∀ S : ℝ, S ≠ 0 → tlakStolpca ρ g h S = p :=
  ⟨_, rfl, fun S hS => stolpec ρ g h S hS⟩

/-! ## Preveri se -/

/-- Kviz 1: ista sila F > 0 da z ustrezno ploskvijo poljuben tlak p > 0; na manjši ploskvi je tlak večji.
trditev: FIZ-OS-8/tlak#kviz-sila-tlak
besedilo: »ista sila da na majhni ploskvi velik tlak, na veliki pa majhnega.« -/
theorem kviz_sila_tlak (F p : ℝ) (hF : 0 < F) (hp : 0 < p) :
    (∃ S : ℝ, 0 < S ∧ F / S = p) ∧ ∀ S₁ S₂ : ℝ, 0 < S₁ → S₁ < S₂ → F / S₂ < F / S₁ :=
  ⟨⟨F / p, by positivity, by field_simp⟩, fun _ _ h₁ h => div_lt_div_of_pos_left hF h₁ h⟩

example := (kviz_sila_tlak 100 5000 (by norm_num) (by norm_num)).2 0.01 1 (by norm_num) (by norm_num)

/-- Kviz 1: pri dveh posodah z istim h je tlak enak ne glede na prostornini vode V₁ in V₂.
trditev: FIZ-OS-8/tlak#kviz-kolicina
besedilo: »Količina vode ni pomembna, šteje le globina pod gladino: $p = \rho g h$.« -/
theorem kviz_kolicina (ρ g h V₁ V₂ : ℝ) (hh : 0 < h) (h₁ : 0 < V₁) (h₂ : 0 < V₂) :
    tlakStolpca ρ g h (V₁ / h) = ρ * g * h ∧ tlakStolpca ρ g h (V₂ / h) = ρ * g * h :=
  ⟨stolpec _ _ _ _ (by positivity), stolpec _ _ _ _ (by positivity)⟩

example := kviz_kolicina 1000 10 1 0.003 0.2 (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 1: na enoto ploščine (x = 1) pride sila p.
trditev: FIZ-OS-8/tlak#kviz-kolicnik
besedilo: »Tlak je količnik sile in ploščine, $p = \dfrac{F}{S}$, zato pove silo na enoto ploščine.« -/
theorem kviz_kolicnik (f : ℝ → ℝ) (p F S : ℝ) (hS : S ≠ 0) (enakomerno : ∀ x, f x = f 1 * x) (hF : f S = F)
    (hp : p = F / S) : f 1 = p := by
  rw [hp, ← hF, enakomerno S]; field_simp

example := kviz_kolicnik (fun x => 2000 * x) 2000 40 0.02 (by norm_num) (fun x => by ring) (by norm_num) (by norm_num)

/-- Kviz 2: 250/1250 = 0,2 je račun s cm² in ni pravi tlak.
trditev: FIZ-OS-8/tlak#vreca-cm2
besedilo: »Ploščino si pustil v $\mathrm{cm^2}$. Najprej pretvori: $1250\,\mathrm{cm^2} = 0{,}125\,\mathrm{m^2}$.« -/
theorem vreca_cm2 : 1250 * cm ^ 2 = 0.125 * m ^ 2 ∧ (250 : ℝ) / 1250 = 0.2 ∧
    250 * N / (1250 * cm ^ 2) ≠ 0.2 * Pa := by norm_num [m, cm, N, Pa, kPa, bar, kg]

/-- Kviz 2: 250 · 0,125 = 31,25 ni tlak.
trditev: FIZ-OS-8/tlak#vreca-produkt
besedilo: »Silo si pomnožil s ploščino. Tlak je količnik: silo deliš s ploščino.« -/
theorem vreca_produkt : (250 : ℝ) * 0.125 = 31.25 ∧ 250 * N / (0.125 * m ^ 2) ≠ 31.25 * Pa := by norm_num [m, cm, N, Pa, kPa, bar, kg]

/-- Kviz 2: izid iz podatkov naloge.
trditev: FIZ-OS-8/tlak#vreca
besedilo: »$S = 0{,}125\,\mathrm{m^2}$, $p = \dfrac{250\,\mathrm{N}}{0{,}125\,\mathrm{m^2}} = 2000\,\mathrm{Pa}$.« -/
theorem vreca (p : ℝ) (h : 250 * N = p * (1250 * cm ^ 2)) :
    1250 * cm ^ 2 = 0.125 * m ^ 2 ∧ p = 250 * N / (0.125 * m ^ 2) ∧ p = 2000 * Pa := by
  norm_num [m, cm, N, Pa, kPa, bar, kg] at *
  linarith

example := vreca 2000 (by norm_num [m, cm, N, Pa, kPa, bar, kg])

/-- Kviz 3: ploščina dna ne vpliva na tlak.
trditev: FIZ-OS-8/tlak#ana-ploscina
besedilo: »V $p = \rho g h$ ploščine ni. Oblika in velikost posode na hidrostatični tlak ne vplivata.« -/
theorem ana_ploscina (ρ g h S₁ S₂ : ℝ) (h₁ : 0 < S₁) (h₂ : 0 < S₂) :
    tlakStolpca ρ g h S₁ = ρ * g * h ∧ tlakStolpca ρ g h S₁ = tlakStolpca ρ g h S₂ := by
  rw [stolpec _ _ _ _ h₁.ne', stolpec _ _ _ _ h₂.ne']; simp

example := ana_ploscina 1000 10 2 3 5 (by norm_num) (by norm_num)

/-- Kviz 3: gladina na 5 m, točka na višini 3 m; Anin izid 30 000 Pa ni pravi.
trditev: FIZ-OS-8/tlak#ana
besedilo: »Nad točko je $2\,\mathrm{m}$ vode: $p = 1000 \cdot 10 \cdot 2 = 20\,000\,\mathrm{Pa}$.« -/
theorem ana (y : ℝ) (h : 5 * m - y = 2 * m) (S : ℝ) (hS : S ≠ 0) :
    tlakStolpca 1000 10 (5 * m - y) S = 1000 * 10 * 2 ∧ (1000 : ℝ) * 10 * 2 = 20000 * Pa ∧
    tlakStolpca 1000 10 (5 * m - y) S ≠ 30000 * Pa := by
  rw [stolpec _ _ _ _ hS, h]; norm_num [m, cm, N, Pa, kPa, bar, kg]

example := ana 3 (by norm_num [m, cm, N, Pa, kPa, bar, kg]) 1 (by norm_num)

/-- Kviz 4: pri isti višini in večjem dnu je sila na dno večja, tlak ne.
trditev: FIZ-OS-8/tlak#sod-sila
besedilo: »Več vode pritiska na večje dno, zato je večja le skupna sila na dno, ne tlak.« -/
theorem sod_sila (S₁ S₂ : ℝ) (h₁ : 0 < S₁) (h : S₁ < S₂) :
    tlakStolpca 1000 10 (1 * m) S₁ * S₁ < tlakStolpca 1000 10 (1 * m) S₂ * S₂ ∧
    tlakStolpca 1000 10 (1 * m) S₁ = tlakStolpca 1000 10 (1 * m) S₂ := by
  rw [stolpec _ _ _ _ h₁.ne', stolpec _ _ _ _ (h₁.trans h).ne']
  norm_num [m, cm, N, Pa, kPa, bar, kg]; exact h

example := sod_sila 0.003 0.2 (by norm_num) (by norm_num)

/-- Kviz 4: cev s 3 L in sod z 200 L vode, višina 1 m (1 L = 0,001 m³; dno je V/h).
trditev: FIZ-OS-8/tlak#sod
besedilo: »$p = \rho g h$ je odvisen le od gostote in globine. Oba imata vodo do $1\,\mathrm{m}$, zato je tlak obakrat $10\,000\,\mathrm{Pa}$.« -/
theorem sod (S₁ S₂ : ℝ) (h₁ : S₁ * (1 * m) = 0.003 * m ^ 3) (h₂ : S₂ * (1 * m) = 0.2 * m ^ 3) :
    tlakStolpca 1000 10 (1 * m) S₁ = 10000 * Pa ∧ tlakStolpca 1000 10 (1 * m) S₂ = 10000 * Pa := by
  have e₁ : S₁ ≠ 0 := by rintro rfl; norm_num [m, cm, N, Pa, kPa, bar, kg] at h₁
  have e₂ : S₂ ≠ 0 := by rintro rfl; norm_num [m, cm, N, Pa, kPa, bar, kg] at h₂
  rw [stolpec _ _ _ _ e₁, stolpec _ _ _ _ e₂]; norm_num [m, cm, N, Pa, kPa, bar, kg]

example := sod 0.003 0.2 (by norm_num [m, cm, N, Pa, kPa, bar, kg]) (by norm_num [m, cm, N, Pa, kPa, bar, kg])

/-- Kviz 5: pri isti teži F > 0 večja ploskev da manjši tlak.
trditev: FIZ-OS-8/tlak#lestev
besedilo: »Iz $p = \dfrac{F}{S}$: pri isti sili večja ploščina pomeni manjši tlak« -/
theorem lestev (p₁ p₂ F S₁ S₂ : ℝ) (hF : 0 < F) (h₁ : 0 < S₁) (h : S₁ < S₂) (hp₁ : p₁ = F / S₁) (hp₂ : p₂ = F / S₂) :
    p₂ < p₁ := by rw [hp₁, hp₂]; exact div_lt_div_of_pos_left hF h₁ h

example := lestev 10000 1000 100 0.01 0.1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

end Evklid.Lekcije.FIZ_OS_8.Tlak
