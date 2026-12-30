/-
vir: content/lessons/FIZ-OS-8/vzgon.md
sha256: 705128a0aea709a963c5be037b4d2945705078f51eb852aa3aa814f2ee974daa
Model: količine so realna števila v osnovnih enotah SI, enota je faktor (m = N = kg = 1, cm = m/100, dm = m/10, L = dm³,
gram = kg/1000, Pa = N/m²), g₀ = 9,81 N/kg. Tlak vode v globini h je ρ·g·h (lekcija o tlaku), sila na ploskev je p·S.
Za pokončno prizmo (kocko) je vzgon razlika sil na spodnjo in zgornjo ploskev in Arhimedov zakon je iz tega izpeljan; za
telesa drugih oblik je Arhimedov zakon privzet: `vzgon ρt g V` je teža tekočine s prostornino V potopljenega dela.
Telo pod gladino splava, lebdi ali potone, če je vzgon večji, enak ali manjši od teže M·g (rezultanta navzgor je
vzgon − teža). Mase in prostornine so pozitivne. »≈«, »približno« in »okoli« so meje napake polovice zadnjega mesta (z ≤,
kjer je vrednost točno na polovici).
Ni v Leanu: Arhimedov zakon za poljubno obliko telesa (zakon narave, privzet), poskusi in simulacija, podatki o
pločevinkah, jajcih, ladjah in ribah, trditev, da dietna kola plava (merjen podatek), naraščanje vzgona med
potapljanjem žoge kot poskus, zgodbe, navodila in risbe.
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false
set_option linter.unreachableTactic false
set_option linter.unusedTactic false
set_option linter.unnecessarySeqFocus false

namespace Evklid.Lekcije.FIZ_OS_8.Vzgon

/-- meter -/
noncomputable def m : ℝ := 1
/-- centimeter -/
noncomputable def cm : ℝ := m / 100
/-- decimeter -/
noncomputable def dm : ℝ := m / 10
/-- liter -/
noncomputable def L : ℝ := dm ^ 3
/-- newton -/
noncomputable def N : ℝ := 1
/-- paskal -/
noncomputable def Pa : ℝ := N / m ^ 2
/-- kilogram -/
noncomputable def kg : ℝ := 1
/-- gram -/
noncomputable def gram : ℝ := kg / 1000
/-- težni pospešek 9,81 N/kg -/
noncomputable def g₀ : ℝ := 9.81 * (N / kg)

/-- Vzgon po Arhimedovem zakonu: masa izpodrinjene tekočine ρt·V, pomnožena z g. -/
noncomputable def vzgon (ρt g V : ℝ) : ℝ := (ρt * V) * g

/-- Sila tekočine na vodoravno ploskev S v globini h: tlak ρ·g·h krat ploščina. -/
noncomputable def silaPloskve (ρ g h S : ℝ) : ℝ := (ρ * g * h) * S

/-! ## Razlaga -/

/-- Kocka pod vodo, tabela: sili na zgornjo (0,1 m) in spodnjo (0,2 m) ploskev.
trditev: FIZ-OS-8/vzgon#kocka-sili
besedilo: »| zgornja (sila navzdol) | $0{,}1\,\mathrm{m}$ | $981\,\mathrm{Pa}$ | $9{,}81\,\mathrm{N}$ | | spodnja (sila navzgor) | $0{,}2\,\mathrm{m}$ | $1962\,\mathrm{Pa}$ | $19{,}62\,\mathrm{N}$ |« -/
theorem kocka_sili : 1000 * g₀ * (0.1 * m) = 981 * Pa ∧ silaPloskve 1000 g₀ (0.1 * m) (0.01 * m ^ 2) = 9.81 * N ∧
    1000 * g₀ * (0.2 * m) = 1962 * Pa ∧ silaPloskve 1000 g₀ (0.2 * m) (0.01 * m ^ 2) = 19.62 * N := by
  norm_num [m, cm, dm, L, N, Pa, kg, gram, g₀, silaPloskve]

/-- Kocka pod vodo: ploskev kocke z robom 10 cm; sila je tlak krat ploščina.
trditev: FIZ-OS-8/vzgon#ploskev-kocke
besedilo: »Vsaka ploskev meri $S = 0{,}01\,\mathrm{m^2}$, sila nanjo pa je tlak krat ploščina, $F = p \cdot S$« -/
theorem ploskev_kocke (p F : ℝ) (hp : p = F / (10 * cm) ^ 2) : (10 * cm) ^ 2 = 0.01 * m ^ 2 ∧ F = p * (10 * cm) ^ 2 := by
  norm_num [m, cm, dm, L, N, Pa, kg, gram, g₀] at *
  linarith

example := ploskev_kocke 981 9.81 (by norm_num [m, cm, dm, L, N, Pa, kg, gram, g₀])

/-- Kocka pod vodo: rezultanta (navzgor pozitivna) sil na kocko z robom 10 cm.
trditev: FIZ-OS-8/vzgon#kocka-vzgon
besedilo: »Rezultanta obeh sil kaže navzgor in meri $19{,}62\,\mathrm{N} - 9{,}81\,\mathrm{N} = 9{,}81\,\mathrm{N}$« -/
theorem kocka_vzgon : silaPloskve 1000 g₀ (20 * cm) ((10 * cm) ^ 2) - silaPloskve 1000 g₀ (10 * cm) ((10 * cm) ^ 2)
      = 19.62 * N - 9.81 * N ∧ 19.62 * N - 9.81 * N = 9.81 * N ∧ 0 < 9.81 * N := by
  norm_num [m, cm, dm, L, N, Pa, kg, gram, g₀, silaPloskve]

/-- Premisli: kocka še 20 cm globlje (30 cm in 40 cm); razlika je v vsaki globini d ista.
trditev: FIZ-OS-8/vzgon#globlje
besedilo: »Enak. Tlak na zgornjo ploskev naraste, a za enako vrednost naraste tudi tlak na spodnjo: sili sta zdaj $29{,}43\,\mathrm{N}$ in $39{,}24\,\mathrm{N}$, razlika je spet $9{,}81\,\mathrm{N}$. Ko je telo v celoti pod vodo, je vzgon od globine neodvisen.« -/
theorem globlje : silaPloskve 1000 g₀ (30 * cm) ((10 * cm) ^ 2) = 29.43 * N ∧
    silaPloskve 1000 g₀ (40 * cm) ((10 * cm) ^ 2) = 39.24 * N ∧ 39.24 * N - 29.43 * N = 9.81 * N ∧
    ∀ ρ g a S d : ℝ, silaPloskve ρ g (d + a) S - silaPloskve ρ g d S = vzgon ρ g (S * a) := by
  refine ⟨by norm_num [m, cm, dm, L, N, Pa, kg, gram, g₀, silaPloskve], by norm_num [m, cm, dm, L, N, Pa, kg, gram, g₀, silaPloskve], by norm_num [m, cm, dm, L, N, Pa, kg, gram, g₀], ?_⟩
  intro ρ g a S d
  unfold silaPloskve vzgon; ring

/-- Kaj pomeni 9,81 N: prostornina kocke in teža litra vode (1000 kg/m³) ter enakost z razliko sil.
trditev: FIZ-OS-8/vzgon#liter
besedilo: »Kocka z robom $10\,\mathrm{cm}$ ima prostornino $1\,\mathrm{dm^3} = 1\,\mathrm{L}$« -/
theorem liter : (10 * cm) ^ 3 = 1 * dm ^ 3 ∧ 1 * dm ^ 3 = 1 * L := by norm_num [m, cm, dm, L, N, Pa, kg, gram, g₀]

/-- Kaj pomeni 9,81 N: liter vode ima 1 kg in 9,81 N, toliko je razlika sil na kocko.
trditev: FIZ-OS-8/vzgon#liter-vode
besedilo: »Liter vode ima maso $1\,\mathrm{kg}$ in težo ravno $9{,}81\,\mathrm{N}$. Vzgon je torej enak teži vode, ki bi bila na mestu kocke.« -/
theorem liter_vode : 1000 * (kg / m ^ 3) * (1 * L) = 1 * kg ∧ 1 * kg * g₀ = 9.81 * N ∧
    silaPloskve 1000 g₀ (20 * cm) ((10 * cm) ^ 2) - silaPloskve 1000 g₀ (10 * cm) ((10 * cm) ^ 2) = 1 * kg * g₀ := by
  norm_num [m, cm, dm, L, N, Pa, kg, gram, g₀, silaPloskve]

/-- Arhimedov zakon, izpeljan za prizmo z osnovno ploskvijo S in višino a v globini d: razlika sil je teža izpodrinjene
tekočine; v njej ni ne globine d ne mase telesa.
trditev: FIZ-OS-8/vzgon#arhimed
besedilo: »vzgon je enak teži izpodrinjene tekočine« -/
theorem arhimed (ρt g S a d V Mt : ℝ) (hV : V = S * a) (hM : Mt = ρt * V) :
    silaPloskve ρt g (d + a) S - silaPloskve ρt g d S = Mt * g := by
  rw [hM, hV]; unfold silaPloskve; ring

example := arhimed 1000 9.81 0.01 0.1 0.1 0.001 1 (by norm_num) (by norm_num)

/-- Silomer v vodi: telo miruje, sila silomera F₁ in vzgon skupaj uravnovesita težo.
trditev: FIZ-OS-8/vzgon#silomer
besedilo: »| v vodi | $F_g - F_{vz}$ | | razlika | vzgon $F_{vz}$ |« -/
theorem silomer (Fg F₁ Fvz : ℝ) (mir : F₁ + Fvz - Fg = 0) : F₁ = Fg - Fvz ∧ Fg - F₁ = Fvz := by
  constructor <;> linarith

example := silomer 7.8 6.8 1 (by norm_num)

/-- Plava ali potone: povsem potopljeno telo z maso M in prostornino V, primerjava sil in gostot (g > 0, V > 0).
trditev: FIZ-OS-8/vzgon#tabela-plavanje
besedilo: »| vzgon večji od teže | telo redkejše od tekočine | splava na gladino | | vzgon enak teži | enaki gostoti | lebdi | | vzgon manjši od teže | telo gostejše od tekočine | potone |« -/
theorem tabela_plavanje (M V ρt g : ℝ) (hV : 0 < V) (hg : 0 < g) :
    (M * g < vzgon ρt g V ↔ M / V < ρt) ∧ (vzgon ρt g V = M * g ↔ M / V = ρt) ∧
    (vzgon ρt g V < M * g ↔ ρt < M / V) := by
  unfold vzgon
  refine ⟨?_, ?_, ?_⟩
  · rw [mul_lt_mul_iff_left₀ hg, div_lt_iff₀ hV]
  · rw [mul_left_inj' hg.ne', div_eq_iff hV.ne', eq_comm]
  · rw [mul_lt_mul_iff_left₀ hg, lt_div_iff₀ hV]

example := tabela_plavanje 0.37 0.00036 1000 9.81 (by norm_num) (by norm_num)

/-- Plavajoče telo (redkejše od tekočine): natanko pri enem potopljenem delu x je vzgon enak teži; ta del je manjši od V in
njegov delež je razmerje gostot.
trditev: FIZ-OS-8/vzgon#potopljeni-del
besedilo: »Telo, ki splava, se na gladini ustavi, ko je pod vodo le toliko njegove prostornine, da je vzgon enak teži« -/
theorem potopljeni_del (M V ρt g : ℝ) (hM : 0 < M) (hV : 0 < V) (hg : 0 < g) (hρ : 0 < ρt) (h : M / V < ρt) :
    (∀ x : ℝ, vzgon ρt g x = M * g ↔ x = M / ρt) ∧ 0 < M / ρt ∧ M / ρt < V ∧ M / ρt / V = M / V / ρt := by
  refine ⟨fun x => ?_, by positivity, ?_, by rw [div_right_comm]⟩
  · unfold vzgon
    rw [mul_left_inj' hg.ne', eq_div_iff hρ.ne', mul_comm]
  · rw [div_lt_iff₀ hρ]; rw [div_lt_iff₀ hV] at h; linarith

example := potopljeni_del 0.5 0.001 1000 9.81 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Premisli o ladji: jeklo (gostota ρj, prostornina Vj) in zrak (ρz < ρt, Vz); povprečna gostota je manjša od gostote vode
ρt natanko tedaj, ko je zraka dovolj (meja je zapisana).
trditev: FIZ-OS-8/vzgon#ladja
besedilo: »Povprečna gostota ladje (jeklo in zrak skupaj) je manjša od gostote vode.« -/
theorem ladja (ρj ρz ρt Vj Vz : ℝ) (hj : 0 < Vj) (hz : 0 < Vz) (h : ρz < ρt) :
    (ρj * Vj + ρz * Vz) / (Vj + Vz) < ρt ↔ (ρj - ρt) * Vj / (ρt - ρz) < Vz := by
  rw [div_lt_iff₀ (by positivity), div_lt_iff₀ (by linarith)]
  constructor <;> intro h <;> linarith

example := ladja 7800 1.2 1000 1 10 (by norm_num) (by norm_num) (by norm_num)

/-- Iz besed v formulo: masa tekočine je ρt·V, teža masa krat g.
trditev: FIZ-OS-8/vzgon#formula
besedilo: »$$F_{vz} = \rho_t \cdot g \cdot V$$« -/
theorem formula (Mt Fvz ρt g V : ℝ) (hV : V ≠ 0) (hρ : ρt = Mt / V) (hF : Fvz = Mt * g) : Fvz = ρt * g * V := by
  rw [hF, hρ]; field_simp

example := formula 1 9.81 1000 9.81 0.001 (by norm_num) (by norm_num) (by norm_num)

/-! ## Primer 1: ključavnica -/

/-- Primer 1, obrazec: iz ravnovesja teže Fg s silo silomera F₁ in vzgonom.
trditev: FIZ-OS-8/vzgon#kljucavnica-obrazec
besedilo: »$F_{vz} = F_g - F_1$« -/
theorem kljucavnica_obrazec (Fg F₁ Fvz : ℝ) (mir : F₁ + Fvz = Fg) : Fvz = Fg - F₁ := by linarith

example := kljucavnica_obrazec 7.8 6.8 1 (by norm_num)

/-- Primer 1, 1. korak: odčitek v vodi je manjši natanko za vzgon.
trditev: FIZ-OS-8/vzgon#kljucavnica-1
besedilo: »Silomer v vodi kaže manj, ker vzgon potiska ključavnico navzgor; razlika je ravno vzgon.« -/
theorem kljucavnica_1 (Fg F₁ Fvz : ℝ) (mir : F₁ + Fvz = Fg) (hv : 0 < Fvz) : F₁ < Fg ∧ Fg - F₁ = Fvz := by
  constructor <;> linarith

example := kljucavnica_1 7.8 6.8 1 (by norm_num) (by norm_num)

/-- Primer 1, 2. korak.
trditev: FIZ-OS-8/vzgon#kljucavnica-2
besedilo: »$F_{vz} = 7{,}8\,\mathrm{N} - 6{,}8\,\mathrm{N} = 1{,}0\,\mathrm{N}$.« -/
theorem kljucavnica_2 (Fvz : ℝ) (mir : 6.8 * N + Fvz = 7.8 * N) : Fvz = 7.8 * N - 6.8 * N ∧ Fvz = 1.0 * N := by
  norm_num [m, cm, dm, L, N, Pa, kg, gram, g₀] at *
  linarith

example := kljucavnica_2 1 (by norm_num [m, cm, dm, L, N, Pa, kg, gram, g₀])

/-- Primer 1, odgovor.
trditev: FIZ-OS-8/vzgon#kljucavnica-3
besedilo: »Odgovor: vzgon na ključavnico je $1{,}0\,\mathrm{N}$.« -/
theorem kljucavnica_3 (Fvz : ℝ) : 6.8 * N + Fvz = 7.8 * N ↔ Fvz = 1.0 * N := by
  norm_num [m, cm, dm, L, N, Pa, kg, gram, g₀]
  constructor <;> intro h <;> linarith

/-! ## Primer 2: krompir -/

/-- Primer 2, obrazec: Arhimedov zakon, nato ravnovesje.
trditev: FIZ-OS-8/vzgon#krompir-obrazec
besedilo: »$F_{vz} = \rho_t \cdot g \cdot V$, nato $F_1 = F_g - F_{vz}$« -/
theorem krompir_obrazec (ρt g V Fg F₁ Fvz : ℝ) (h : Fvz = vzgon ρt g V) (mir : F₁ + Fvz = Fg) :
    Fvz = ρt * g * V ∧ F₁ = Fg - Fvz := ⟨by rw [h, vzgon]; ring, by linarith⟩

example := krompir_obrazec 1000 9.81 0.0002 2.16 0.198 1.962 (by norm_num [vzgon]) (by norm_num)

/-- Primer 2, 1. korak.
trditev: FIZ-OS-8/vzgon#krompir-1
besedilo: »$200\,\mathrm{cm^3} = 0{,}0002\,\mathrm{m^3}$.« -/
theorem krompir_1 : 200 * cm ^ 3 = 0.0002 * m ^ 3 := by norm_num [m, cm, dm, L, N, Pa, kg, gram, g₀]

/-- Primer 2, 2. korak (natančno 1,962 N).
trditev: FIZ-OS-8/vzgon#krompir-2
besedilo: »$F_{vz} = 1000\,\mathrm{kg/m^3} \cdot 9{,}81\,\mathrm{N/kg} \cdot 0{,}0002\,\mathrm{m^3} \approx 1{,}96\,\mathrm{N}$.« -/
theorem krompir_2 : vzgon 1000 g₀ (200 * cm ^ 3) = 1000 * (kg / m ^ 3) * (9.81 * (N / kg)) * (0.0002 * m ^ 3) ∧
    |1000 * (kg / m ^ 3) * (9.81 * (N / kg)) * (0.0002 * m ^ 3) - 1.96 * N| < 0.005 * N := by
  norm_num [m, cm, dm, L, N, Pa, kg, gram, g₀, vzgon, abs_lt]

/-- Primer 2, 3. korak: račun z zaokroženim vzgonom; tudi z nezaokroženim je odčitek 0,20 N na dve decimalki.
trditev: FIZ-OS-8/vzgon#krompir-3
besedilo: »$F_1 = 2{,}16\,\mathrm{N} - 1{,}96\,\mathrm{N} = 0{,}20\,\mathrm{N}$.« -/
theorem krompir_3 : 2.16 * N - 1.96 * N = 0.20 * N ∧
    |2.16 * N - vzgon 1000 g₀ (200 * cm ^ 3) - 0.20 * N| < 0.005 * N := by
  norm_num [m, cm, dm, L, N, Pa, kg, gram, g₀, vzgon, abs_lt]

/-- Primer 2, odgovor: vzgon in odčitek z zaokrožitvijo, teža je večja od vzgona.
trditev: FIZ-OS-8/vzgon#krompir-4
besedilo: »Odgovor: vzgon je približno $1{,}96\,\mathrm{N}$, silomer v vodi kaže le $0{,}20\,\mathrm{N}$. Krompir je skoraj tako »lahek« kot voda, a vseeno potone.« -/
theorem krompir_4 (F₁ : ℝ) (mir : F₁ + vzgon 1000 g₀ (200 * cm ^ 3) = 2.16 * N) :
    |vzgon 1000 g₀ (200 * cm ^ 3) - 1.96 * N| < 0.005 * N ∧ |F₁ - 0.20 * N| < 0.005 * N ∧
    vzgon 1000 g₀ (200 * cm ^ 3) < 2.16 * N := by
  norm_num [m, cm, dm, L, N, Pa, kg, gram, g₀, vzgon, abs_lt] at *
  constructor <;> linarith

example := krompir_4 0.198 (by norm_num [m, cm, dm, L, N, Pa, kg, gram, g₀, vzgon])

/-! ## Primer 3: pločevinka -/

/-- Primer 3, obrazca in pogoj: telo ne potone natanko tedaj, ko teža ni večja od vzgona.
trditev: FIZ-OS-8/vzgon#plocevinka-obrazec
besedilo: »$F_{vz} = \rho_t \cdot g \cdot V$ in $F_g = m \cdot g$; telo ne potone, če je $F_{vz} \ge F_g$« -/
theorem plocevinka_obrazec (ρt g V M Fg Fvz : ℝ) (hv : Fvz = vzgon ρt g V) (hF : Fg = M * g) :
    Fvz = ρt * g * V ∧ Fg = M * g ∧ (¬ Fvz < Fg ↔ Fg ≤ Fvz) := ⟨by rw [hv, vzgon]; ring, hF, not_lt⟩

example := plocevinka_obrazec 1000 9.81 0.00036 0.37 3.6297 3.5316 (by norm_num [vzgon]) (by norm_num)

/-- Primer 3, 1. korak.
trditev: FIZ-OS-8/vzgon#plocevinka-1
besedilo: »Pretvorimo: $V = 0{,}00036\,\mathrm{m^3}$ in $m = 0{,}37\,\mathrm{kg}$.« -/
theorem plocevinka_1 : 360 * cm ^ 3 = 0.00036 * m ^ 3 ∧ 370 * gram = 0.37 * kg := by norm_num [m, cm, dm, L, N, Pa, kg, gram, g₀]

/-- Primer 3, 2. korak (natančno 3,5316 N).
trditev: FIZ-OS-8/vzgon#plocevinka-2
besedilo: »Vzgon, ko je pločevinka povsem pod vodo: $F_{vz} = 1000 \cdot 9{,}81 \cdot 0{,}00036 \approx 3{,}53\,\mathrm{N}$.« -/
theorem plocevinka_2 : vzgon 1000 g₀ (360 * cm ^ 3) = 1000 * 9.81 * 0.00036 ∧
    |(1000 : ℝ) * 9.81 * 0.00036 - 3.53 * N| < 0.005 * N := by norm_num [m, cm, dm, L, N, Pa, kg, gram, g₀, vzgon, abs_lt]

/-- Primer 3, 3. korak (natančno 3,6297 N).
trditev: FIZ-OS-8/vzgon#plocevinka-3
besedilo: »Teža: $F_g = 0{,}37 \cdot 9{,}81 \approx 3{,}63\,\mathrm{N}$.« -/
theorem plocevinka_3 : 370 * gram * g₀ = 0.37 * 9.81 ∧ |(0.37 : ℝ) * 9.81 - 3.63 * N| < 0.005 * N := by
  norm_num [m, cm, dm, L, N, Pa, kg, gram, g₀, abs_lt]

/-- Primer 3, 4. korak.
trditev: FIZ-OS-8/vzgon#plocevinka-4
besedilo: »Teža je večja od vzgona, zato pločevinka potone.« -/
theorem plocevinka_4 : vzgon 1000 g₀ (360 * cm ^ 3) < 370 * gram * g₀ := by norm_num [m, cm, dm, L, N, Pa, kg, gram, g₀, vzgon]

/-- Primer 3, 5. korak: vzgon je vsaj enak teži natanko pri masi do ρt·V.
trditev: FIZ-OS-8/vzgon#plocevinka-5
besedilo: »Največja masa: vzgon mora biti vsaj enak teži, torej mora biti masa pločevinke največ enaka masi izpodrinjene vode, $m_{max} = 1000\,\mathrm{kg/m^3} \cdot 0{,}00036\,\mathrm{m^3} = 0{,}36\,\mathrm{kg}$.« -/
theorem plocevinka_5 (M : ℝ) : (M * g₀ ≤ vzgon 1000 g₀ (360 * cm ^ 3) ↔ M ≤ 1000 * (kg / m ^ 3) * (0.00036 * m ^ 3)) ∧
    1000 * (kg / m ^ 3) * (0.00036 * m ^ 3) = 0.36 * kg := by
  norm_num [m, cm, dm, L, N, Pa, kg, gram, g₀, vzgon]
  constructor <;> intro h <;> linarith

/-- Primer 3, odgovor: 370 g potone, ne potone natanko pri masi do 360 g (pri 360 g lebdi, pod 360 g splava); za več kot 10 g lažja od 370 g splava.
trditev: FIZ-OS-8/vzgon#plocevinka-6
besedilo: »Odgovor: navadna kola potone. Da ne bi potonila, ima lahko pločevinka največ $360\,\mathrm{g}$ (takrat ravno lebdi); dietni, ki je brez sladkorja lažja za več kot $10\,\mathrm{g}$, to uspe.« -/
theorem plocevinka_6 : vzgon 1000 g₀ (360 * cm ^ 3) < 370 * gram * g₀ ∧
    (∀ M : ℝ, M * g₀ ≤ vzgon 1000 g₀ (360 * cm ^ 3) ↔ M ≤ 360 * gram) ∧
    (∀ M : ℝ, M * g₀ < vzgon 1000 g₀ (360 * cm ^ 3) ↔ M < 360 * gram) ∧
    360 * gram * g₀ = vzgon 1000 g₀ (360 * cm ^ 3) ∧
    ∀ d : ℝ, 10 * gram < d → (370 * gram - d) * g₀ < vzgon 1000 g₀ (360 * cm ^ 3) := by
  norm_num [m, cm, dm, L, N, Pa, kg, gram, g₀, vzgon]
  exact ⟨fun M => ⟨fun h => by linarith, fun h => by linarith⟩, fun M => ⟨fun h => by linarith, fun h => by linarith⟩,
    fun d h => by linarith⟩

example := (plocevinka_6.2.2.1 0.35).mpr (by norm_num [m, cm, dm, L, N, Pa, kg, gram, g₀])
example := plocevinka_6.2.2.2.2 0.03 (by norm_num [m, cm, dm, L, N, Pa, kg, gram, g₀])

/-! ## Primer 4: jajce -/

/-- Primer 4, obrazca iz mase M, prostornine V in gostote tekočine.
trditev: FIZ-OS-8/vzgon#jajce-obrazec
besedilo: »$F_g = m \cdot g$ in $F_{vz} = \rho_t \cdot g \cdot V$« -/
theorem jajce_obrazec (ρt g V M Mt Fg Fvz : ℝ) (hF : Fg = M * g) (hM : Mt = ρt * V) (hv : Fvz = Mt * g) :
    Fg = M * g ∧ Fvz = ρt * g * V := ⟨hF, by rw [hv, hM]; ring⟩

example := jajce_obrazec 1150 10 0.00005 0.06 0.0575 0.6 0.575 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 4, 1. korak.
trditev: FIZ-OS-8/vzgon#jajce-1
besedilo: »Pretvorimo: $m = 0{,}06\,\mathrm{kg}$, $V = 0{,}000055\,\mathrm{m^3}$.« -/
theorem jajce_1 : 60 * gram = 0.06 * kg ∧ 55 * cm ^ 3 = 0.000055 * m ^ 3 := by norm_num [m, cm, dm, L, N, Pa, kg, gram, g₀]

/-- Primer 4, 2. korak (natančno 0,5886 N).
trditev: FIZ-OS-8/vzgon#jajce-2
besedilo: »Teža jajca: $F_g = 0{,}06 \cdot 9{,}81 \approx 0{,}59\,\mathrm{N}$.« -/
theorem jajce_2 : 60 * gram * g₀ = 0.06 * 9.81 ∧ |(0.06 : ℝ) * 9.81 - 0.59 * N| < 0.005 * N := by
  norm_num [m, cm, dm, L, N, Pa, kg, gram, g₀, abs_lt]

/-- Primer 4, izid: v slani vodi (1150 kg/m³) vzgon 0,62 N preseže težo, v navadni (1000 kg/m³) je 0,54 N in manjši od teže.
trditev: FIZ-OS-8/vzgon#jajce-3
besedilo: »$F_{vz} \approx 0{,}62\,\mathrm{N}$. To je več od teže $0{,}59\,\mathrm{N}$, zato jajce v slani vodi splava. V navadni vodi bi bil vzgon le okoli $0{,}54\,\mathrm{N}$, zato tam potone.« -/
theorem jajce_3 : |vzgon 1150 g₀ (55 * cm ^ 3) - 0.62 * N| < 0.005 * N ∧
    60 * gram * g₀ < vzgon 1150 g₀ (55 * cm ^ 3) ∧ |vzgon 1000 g₀ (55 * cm ^ 3) - 0.54 * N| < 0.005 * N ∧
    vzgon 1000 g₀ (55 * cm ^ 3) < 60 * gram * g₀ := by
  norm_num [m, cm, dm, L, N, Pa, kg, gram, g₀, vzgon, abs_lt]

/-! ## Pogoste napake -/

/-- Napaka 1: z gostoto telesa ρ = M/V dobiš težo telesa, kar je vzgon le, če sta gostoti enaki (g, V ≠ 0).
trditev: FIZ-OS-8/vzgon#gostota-telesa
besedilo: »Vzgon je teža izpodrinjene *tekočine*, zato v formulo sodi gostota vode, olja ali slane vode.« -/
theorem gostota_telesa (M V ρt g : ℝ) (hV : V ≠ 0) (hg : g ≠ 0) :
    vzgon ρt g V = (ρt * V) * g ∧ vzgon (M / V) g V = M * g ∧ (vzgon (M / V) g V = vzgon ρt g V ↔ M / V = ρt) := by
  unfold vzgon
  exact ⟨rfl, by field_simp, by rw [mul_left_inj' hg, mul_left_inj' hV]⟩

example := gostota_telesa 0.216 0.0002 1000 9.81 (by norm_num) (by norm_num)

/-- Napaka 2: enaki prostornini dasta enak vzgon pri vseh masah M₁, M₂; masa odloča le o predznaku rezultante.
trditev: FIZ-OS-8/vzgon#tezje-telo
besedilo: »Ključavnica in kos plastelina enake prostornine izpodrineta enako vode in imata enak vzgon. Teža odloča le o tem, ali telo potone, ne o velikosti vzgona.« -/
theorem tezje_telo (V₁ V₂ ρt g M : ℝ) (hg : 0 < g) (h : V₁ = V₂) :
    ρt * V₁ = ρt * V₂ ∧ vzgon ρt g V₁ = vzgon ρt g V₂ ∧ (vzgon ρt g V₁ < M * g ↔ ρt * V₁ < M) := by
  subst h
  exact ⟨rfl, rfl, by unfold vzgon; exact mul_lt_mul_iff_left₀ hg⟩

example := tezje_telo 0.0001 0.0001 1000 9.81 0.8 (by norm_num) rfl

/-- Napaka 3: tlaka na obeh ploskvah zrasteta za isto vrednost ρ·g·x, razlika sil ostane.
trditev: FIZ-OS-8/vzgon#globina
besedilo: »Res tlak z globino raste, a na zgornji in spodnji ploskvi za enako vrednost, zato razlika sil ostane enaka« -/
theorem globina (ρ g d a S x : ℝ) : ρ * g * (d + x) - ρ * g * d = ρ * g * x ∧
    ρ * g * (d + a + x) - ρ * g * (d + a) = ρ * g * x ∧
    silaPloskve ρ g (d + a + x) S - silaPloskve ρ g (d + x) S = silaPloskve ρ g (d + a) S - silaPloskve ρ g d S := by
  unfold silaPloskve
  refine ⟨?_, ?_, ?_⟩ <;> ring

/-- Napaka 4: telo z maso M plava v ravnovesju s potopljenim delom x < V; cela prostornina da vzgon, večji od teže.
trditev: FIZ-OS-8/vzgon#cela-prostornina
besedilo: »Za plavajoče telo šteje le potopljeni del. Kdor vstavi celo prostornino kosa lesa, dobi vzgon, večji od teže, čeprav les mirno plava v ravnovesju« -/
theorem cela_prostornina (M V x ρt g : ℝ) (hg : 0 < g) (hρ : 0 < ρt) (hx : x < V) (mir : vzgon ρt g x = M * g) :
    M * g < vzgon ρt g V := by
  rw [← mir]; unfold vzgon
  exact mul_lt_mul_of_pos_right (mul_lt_mul_of_pos_left hx hρ) hg

example := cela_prostornina 0.5 0.001 0.0005 1000 9.81 (by norm_num) (by norm_num) (by norm_num) (by norm_num [vzgon])

/-- Napaka 5: 300 namesto 0,0003 m³.
trditev: FIZ-OS-8/vzgon#kubicni-cm
besedilo: »Če vstaviš $300$ namesto $0{,}0003\,\mathrm{m^3}$, dobiš milijonkrat prevelik vzgon« -/
theorem kubicni_cm (ρt g : ℝ) : 300 * cm ^ 3 = 0.0003 * m ^ 3 ∧ vzgon ρt g 300 = 1000000 * vzgon ρt g (0.0003 * m ^ 3) := by
  refine ⟨by norm_num [m, cm, dm, L, N, Pa, kg, gram, g₀], ?_⟩
  have : (300 : ℝ) = 1000000 * (0.0003 * m ^ 3) := by norm_num [m, cm, dm, L, N, Pa, kg, gram, g₀]
  unfold vzgon
  rw [this]; ring

/-! ## Povzetek -/

/-- Povzetek: pri pozitivnih ρ, g, S je sila spodaj (d + a) večja kot zgoraj (d), zato je vzgon prizme pozitiven.
trditev: FIZ-OS-8/vzgon#povzetek-sila
besedilo: »Na potopljeno telo tekočina deluje s silo navzgor, z vzgonom $F_{vz}$; nastane, ker je tlak spodaj večji kot zgoraj.« -/
theorem povzetek_sila (ρ g d a S : ℝ) (hρ : 0 < ρ) (hg : 0 < g) (ha : 0 < a) (hS : 0 < S) :
    ρ * g * d < ρ * g * (d + a) ∧ 0 < silaPloskve ρ g (d + a) S - silaPloskve ρ g d S := by
  have h : silaPloskve ρ g (d + a) S - silaPloskve ρ g d S = ρ * g * a * S := by unfold silaPloskve; ring
  exact ⟨mul_lt_mul_of_pos_left (by linarith) (by positivity), by rw [h]; positivity⟩

example := povzetek_sila 1000 9.81 0.1 0.1 0.01 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: Arhimedov zakon za prizmo v globini d.
trditev: FIZ-OS-8/vzgon#povzetek-arhimed
besedilo: »Arhimedov zakon: vzgon je enak teži izpodrinjene tekočine, $F_{vz} = \rho_t \cdot g \cdot V$.« -/
theorem povzetek_arhimed (ρt g S a d V Fvz : ℝ) (hV : V = S * a)
    (h : Fvz = silaPloskve ρt g (d + a) S - silaPloskve ρt g d S) : Fvz = (ρt * V) * g ∧ Fvz = ρt * g * V := by
  rw [h, arhimed ρt g S a d V _ hV rfl]
  exact ⟨rfl, by ring⟩

example := povzetek_arhimed 1000 10 0.01 0.1 0.1 0.001 10 (by norm_num) (by norm_num [silaPloskve])

/-- Povzetek: vzgon prizme je funkcija ρt in V = S·a (premo sorazmeren z obema), enak v vsaki globini in za vsako maso.
trditev: FIZ-OS-8/vzgon#povzetek-odvisnost
besedilo: »Vzgon je odvisen od gostote tekočine in prostornine potopljenega dela, ne od teže telesa in ne od globine (ko je telo povsem pod vodo).« -/
theorem povzetek_odvisnost (ρt g S a d₁ d₂ k : ℝ) :
    silaPloskve ρt g (d₁ + a) S - silaPloskve ρt g d₁ S = silaPloskve ρt g (d₂ + a) S - silaPloskve ρt g d₂ S ∧
    silaPloskve ρt g (d₁ + a) S - silaPloskve ρt g d₁ S = vzgon ρt g (S * a) ∧
    vzgon (k * ρt) g (S * a) = k * vzgon ρt g (S * a) ∧ vzgon ρt g (k * (S * a)) = k * vzgon ρt g (S * a) := by
  unfold silaPloskve vzgon
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ring

/-- Povzetek: silomer drži telo v zraku s silo Fz, v tekočini s silo Ft; obakrat telo miruje.
trditev: FIZ-OS-8/vzgon#povzetek-silomer
besedilo: »Silomer: vzgon je razlika odčitkov v zraku in v tekočini.« -/
theorem povzetek_silomer (Fg Fz Ft Fvz : ℝ) (zrak : Fz = Fg) (tekocina : Ft + Fvz = Fg) : Fvz = Fz - Ft := by linarith

example := povzetek_silomer 9 9 6 3 rfl (by norm_num)

/-- Povzetek: predznak rezultante vzgon − teža; v ravnovesju je rezultanta 0.
trditev: FIZ-OS-8/vzgon#povzetek-plavanje
besedilo: »Povsem potopljeno telo splava, če je vzgon večji od teže, lebdi pri enakih silah in potone, če je vzgon manjši. Plavajoče telo je v ravnovesju: $F_{vz} = F_g$.« -/
theorem povzetek_plavanje (Fvz Fg : ℝ) : (0 < Fvz - Fg ↔ Fg < Fvz) ∧ (Fvz - Fg = 0 ↔ Fvz = Fg) ∧
    (Fvz - Fg < 0 ↔ Fvz < Fg) := ⟨sub_pos, sub_eq_zero, sub_neg⟩

/-! ## Drugače -/

/-- Gugalnica: telo z maso M in enako velika količina vode ρt·V; težja stran odloči.
trditev: FIZ-OS-8/vzgon#gugalnica
besedilo: »Na en sedež posediš telo, na drugega »vodo, ki bi bila na njegovem mestu«: natanko toliko vode, kolikor je prostornina telesa.« -/
theorem gugalnica (M V ρt g : ℝ) (hg : 0 < g) : (vzgon ρt g V < M * g ↔ ρt * V < M) ∧ (M * g < vzgon ρt g V ↔ M < ρt * V) :=
  ⟨mul_lt_mul_iff_left₀ hg, mul_lt_mul_iff_left₀ hg⟩

example := gugalnica 0.37 0.00036 1000 9.81 (by norm_num)

/-- Gugalnica: v ravnovesju ima voda na mestu potopljenega dela x maso celega telesa.
trditev: FIZ-OS-8/vzgon#gugalnica-plava
besedilo: »telo potone le toliko, da je dvojnica potopljenega dela enako težka kot celo telo.« -/
theorem gugalnica_plava (M ρt g x : ℝ) (hg : g ≠ 0) : vzgon ρt g x = M * g ↔ ρt * x = M := mul_left_inj' hg

example := gugalnica_plava 0.5 1000 9.81 0.0005 (by norm_num)

/-- Morje proti jezeru: pri isti prostornini da gostejša tekočina večji vzgon.
trditev: FIZ-OS-8/vzgon#morje
besedilo: »Slana voda je gostejša, zato je vzgon pri isti potopljeni prostornini večji.« -/
theorem morje (ρ₁ ρ₂ g V : ℝ) (hg : 0 < g) (hV : 0 < V) : ρ₁ < ρ₂ ↔ vzgon ρ₁ g V < vzgon ρ₂ g V := by
  unfold vzgon
  rw [mul_lt_mul_iff_left₀ hg, mul_lt_mul_iff_left₀ hV]

example := morje 1000 1025 9.81 0.07 (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Kviz 1: iz ravnovesja kamna v vodi.
trditev: FIZ-OS-8/vzgon#kamen
besedilo: »Razlika odčitkov v zraku in v tekočini je vzgon: $F_{vz} = 9\,\mathrm{N} - 6\,\mathrm{N} = 3\,\mathrm{N}$.« -/
theorem kamen (Fvz : ℝ) (mir : 6 * N + Fvz = 9 * N) : Fvz = 9 * N - 6 * N ∧ 9 * N - 6 * N = 3 * N := by
  norm_num [m, cm, dm, L, N, Pa, kg, gram, g₀] at *
  linarith

example := kamen 3 (by norm_num [m, cm, dm, L, N, Pa, kg, gram, g₀])

/-- Kviz 2: gostejša tekočina, večji vzgon.
trditev: FIZ-OS-8/vzgon#vrstni-red
besedilo: »Gostejša tekočina pri isti prostornini da večji vzgon.« -/
theorem vrstni_red (ρ₁ ρ₂ g V : ℝ) (hg : 0 < g) (hV : 0 < V) (h : ρ₁ < ρ₂) : vzgon ρ₁ g V < vzgon ρ₂ g V :=
  (morje ρ₁ ρ₂ g V hg hV).mp h

example := vrstni_red 900 1000 9.81 0.001 (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 2: vzgon na 1 L v slani vodi, vodi in olju, na dve decimalki.
trditev: FIZ-OS-8/vzgon#tri-tekocine
besedilo: »Prostornina je ista, zato odloča $\rho_t$: približno $10{,}79\,\mathrm{N}$ v slani vodi, $9{,}81\,\mathrm{N}$ v vodi, približno $8{,}83\,\mathrm{N}$ v olju.« -/
theorem tri_tekocine : |vzgon 1100 g₀ (1 * L) - 10.79 * N| < 0.005 * N ∧ vzgon 1000 g₀ (1 * L) = 9.81 * N ∧
    |vzgon 900 g₀ (1 * L) - 8.83 * N| < 0.005 * N ∧
    vzgon 900 g₀ (1 * L) < vzgon 1000 g₀ (1 * L) ∧ vzgon 1000 g₀ (1 * L) < vzgon 1100 g₀ (1 * L) := by
  norm_num [m, cm, dm, L, N, Pa, kg, gram, g₀, vzgon, abs_lt]

/-- Kviz 3: žoga plava s potopljenim delom x < V; povsem potopljena izpodrine več, vzgon postane večji od teže.
trditev: FIZ-OS-8/vzgon#zoga
besedilo: »Ko jo potopiš, izpodrine več vode, vzgon postane večji od teže« -/
theorem zoga (M V x ρt g : ℝ) (hg : 0 < g) (hρ : 0 < ρt) (hx : x < V) (mir : vzgon ρt g x = M * g) :
    ρt * x < ρt * V ∧ vzgon ρt g x < vzgon ρt g V ∧ M * g < vzgon ρt g V := by
  have h := cela_prostornina M V x ρt g hg hρ hx mir
  exact ⟨mul_lt_mul_of_pos_left hx hρ, by rw [mir]; exact h, h⟩

example := zoga 0.4 0.005 0.0004 1000 9.81 (by norm_num) (by norm_num) (by norm_num) (by norm_num [vzgon])

/-- Kviz 4: 300 v cm³ da 2 943 000, kar ni vzgon.
trditev: FIZ-OS-8/vzgon#telo-300-cm3
besedilo: »Prostornino si vstavil v $\mathrm{cm^3}$. Najprej pretvori: $300\,\mathrm{cm^3} = 0{,}0003\,\mathrm{m^3}$.« -/
theorem telo_300_cm3 : 300 * cm ^ 3 = 0.0003 * m ^ 3 ∧ vzgon 1000 g₀ 300 = 2943000 * N ∧
    vzgon 1000 g₀ (300 * cm ^ 3) ≠ 2943000 * N := by norm_num [m, cm, dm, L, N, Pa, kg, gram, g₀, vzgon]

/-- Kviz 4: 0,3 je masa izpodrinjene vode, sila je masa krat g.
trditev: FIZ-OS-8/vzgon#telo-300-masa
besedilo: »To je masa izpodrinjene vode v kilogramih ($0{,}3\,\mathrm{kg}$). Za silo jo pomnoži še z $g$.« -/
theorem telo_300_masa : 1000 * (kg / m ^ 3) * (300 * cm ^ 3) = 0.3 * kg ∧
    vzgon 1000 g₀ (300 * cm ^ 3) = 0.3 * kg * g₀ ∧ vzgon 1000 g₀ (300 * cm ^ 3) ≠ 0.3 * N := by
  norm_num [m, cm, dm, L, N, Pa, kg, gram, g₀, vzgon]

/-- Kviz 4, izid (natančno 2,943 N).
trditev: FIZ-OS-8/vzgon#telo-300
besedilo: »$F_{vz} = 1000\,\mathrm{kg/m^3} \cdot 9{,}81\,\mathrm{N/kg} \cdot 0{,}0003\,\mathrm{m^3} \approx 2{,}94\,\mathrm{N}$.« -/
theorem telo_300 : vzgon 1000 g₀ (300 * cm ^ 3) = 1000 * (kg / m ^ 3) * (9.81 * (N / kg)) * (0.0003 * m ^ 3) ∧
    |1000 * (kg / m ^ 3) * (9.81 * (N / kg)) * (0.0003 * m ^ 3) - 2.94 * N| < 0.005 * N := by
  norm_num [m, cm, dm, L, N, Pa, kg, gram, g₀, vzgon, abs_lt]

/-- Kviz 5: 19,6 N je le vzgon (19,62); rezultanta je manjša za težo.
trditev: FIZ-OS-8/vzgon#rezultanta-vzgon
besedilo: »To je le vzgon. Nasproti njemu deluje še teža, ki jo moraš odšteti.« -/
theorem rezultanta_vzgon : |vzgon 1000 g₀ (2 * dm ^ 3) - 19.6 * N| < 0.05 * N ∧
    |vzgon 1000 g₀ (2 * dm ^ 3) - 1.5 * kg * g₀ - 19.6 * N| > 14 * N := by
  norm_num [m, cm, dm, L, N, Pa, kg, gram, g₀, vzgon, abs_lt, lt_abs]

/-- Kviz 5: vsota 34,3 N (natančno 34,335) ni rezultanta nasprotnih sil.
trditev: FIZ-OS-8/vzgon#rezultanta-vsota
besedilo: »Teža in vzgon kažeta nasprotno, zato ju odštejemo, ne seštejemo.« -/
theorem rezultanta_vsota : |vzgon 1000 g₀ (2 * dm ^ 3) + 1.5 * kg * g₀ - 34.3 * N| < 0.05 * N ∧
    |vzgon 1000 g₀ (2 * dm ^ 3) + (-(1.5 * kg * g₀)) - 34.3 * N| > 29 * N := by
  norm_num [m, cm, dm, L, N, Pa, kg, gram, g₀, vzgon, abs_lt, lt_abs]

/-- Kviz 5: rezultanta (navzgor pozitivna) je pozitivna, ker je vzgon večji.
trditev: FIZ-OS-8/vzgon#rezultanta-smer
besedilo: »Velikost je prava, smer ne: rezultanta kaže v smer večje sile, tu je to vzgon.« -/
theorem rezultanta_smer : 1.5 * kg * g₀ < vzgon 1000 g₀ (2 * dm ^ 3) ∧ 0 < vzgon 1000 g₀ (2 * dm ^ 3) - 1.5 * kg * g₀ ∧
    |(|vzgon 1000 g₀ (2 * dm ^ 3) - 1.5 * kg * g₀|) - 4.9 * N| < 0.05 * N := by
  norm_num [m, cm, dm, L, N, Pa, kg, gram, g₀, vzgon, abs_lt]

/-- Kviz 5, izid: teža 14,715 N je točno na polovici zadnjega mesta, razlika je natančno 4,905 N, na eno decimalko 4,9 N.
trditev: FIZ-OS-8/vzgon#rezultanta
besedilo: »$F_{vz} = 1000 \cdot 9{,}81 \cdot 0{,}002 = 19{,}62\,\mathrm{N}$, $F_g = 1{,}5 \cdot 9{,}81 \approx 14{,}72\,\mathrm{N}$. Razlika, približno $4{,}9\,\mathrm{N}$, kaže navzgor, zato telo splava.« -/
theorem rezultanta : 1000 * (kg / m ^ 3) * g₀ * (2 * dm ^ 3) = 1000 * 9.81 * 0.002 ∧
    (1000 : ℝ) * 9.81 * 0.002 = 19.62 * N ∧ 1.5 * kg * g₀ = 1.5 * 9.81 ∧ |(1.5 : ℝ) * 9.81 - 14.72 * N| ≤ 0.005 * N ∧
    |vzgon 1000 g₀ (2 * dm ^ 3) - 1.5 * kg * g₀ - 4.9 * N| < 0.05 * N ∧
    0 < vzgon 1000 g₀ (2 * dm ^ 3) - 1.5 * kg * g₀ := by
  norm_num [m, cm, dm, L, N, Pa, kg, gram, g₀, vzgon, abs_lt, abs_le]

end Evklid.Lekcije.FIZ_OS_8.Vzgon
