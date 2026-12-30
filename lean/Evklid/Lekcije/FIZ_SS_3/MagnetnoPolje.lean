/-
vir: content/lessons/FIZ-SS-3/magnetno-polje.md
sha256: accade0367048a2d12b0199255bd9cc1ff768181153e36e8a4ac0c3c750b7130
Model: količine so realna števila v osnovnih enotah SI (A, m, T, V s/(A m)); cm, mT, µT so faktorji `cm`, `mT`, `uT`.
Indukcijska konstanta `mu0` = 4π·10⁻⁷. Zakon narave je v predpostavkah: Amperov zakon, vsota (integral) B vzdolž sklenjene
silnice je μ₀ krat objeti tok; na krožnici okoli ravne žice je B po simetriji stalen (B·2πr = μ₀ I), v dolgi
tuljavi pa je polje homogeno in objetih je N tokov I (B·l = μ₀ N I). Iz njega slede `Bz I r` = μ₀I/(2πr) in
`Bt N I l` = μ₀NI/l. Zemljino polje 50 µT, magnet na hladilniku 5 mT in neodimov magnet 0,5 T so podatki lekcije. Pri
zaokroženih vrednostih so dokazane meje, ki ustrezajo zapisanim mestom.
Ni v Leanu: Ørstedov poskus in to, da tok ustvarja polje; da so silnice krožnice, pravilo desne roke, silnice
paličastega in podkvastega magneta, Zemljin magnet, privlak in odboj polov, prelom magneta, delovanje releja in
elektromagneta (izkustvo, opis, risbe); homogenost polja v tuljavi in simetrija polja žice (predpostavki);
tabela približnih gostot (podatki); odklon igle; simulacija, zgodba o Ørstedu, šolske tuljave »do nekaj deset mT«.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_SS_3.MagnetnoPolje

open Real

/-! ## Enote, konstanta, obrazca -/

/-- Centimeter v metrih. -/
noncomputable def cm : ℝ := 0.01
/-- Militesla v teslah. -/
noncomputable def mT : ℝ := 0.001
/-- Mikrotesla v teslah. -/
noncomputable def uT : ℝ := 0.000001
/-- Indukcijska konstanta v V s/(A m). -/
noncomputable def mu0 : ℝ := 4 * π * 10 ^ (-7 : ℤ)
/-- Gostota polja ravne žice s tokom I na razdalji r. -/
noncomputable def Bz (I r : ℝ) : ℝ := mu0 * I / (2 * π * r)
/-- Gostota polja v dolgi tuljavi z N ovoji, tokom I in dolžino l. -/
noncomputable def Bt (N I l : ℝ) : ℝ := mu0 * N * I / l

/-- pomozno -/
theorem mu0_poz : 0 < mu0 := by unfold mu0; positivity

/-- Polje žice s krajšo konstanto 2·10⁻⁷.
pomozno -/
theorem Bz_kratko (I r : ℝ) : Bz I r = 2e-7 * (I / r) := by
  have := pi_ne_zero
  rw [Bz, mu0, show 4 * π * 10 ^ (-7 : ℤ) * I / (2 * π * r) = π / π * (2 * 10 ^ (-7 : ℤ) * (I / r)) by ring,
    div_self this]
  norm_num

/-! ## Razlaga 4: ravna žica -/

/-- Razlaga 4: Amperov zakon za krožno silnico s polmerom r okoli žice (B je na njej stalen, element poti je r dφ)
da B = μ₀I/(2πr).
trditev: FIZ-SS-3/magnetno-polje#polje-zice
besedilo: »$$B = \frac{\mu_0\, I}{2\pi\, r}$$« -/
theorem polje_zice (B I r : ℝ) (hr : 0 < r) : (∫ _φ in (0 : ℝ)..2 * π, B * r) = mu0 * I ↔ B = Bz I r := by
  rw [intervalIntegral.integral_const, smul_eq_mul, Bz, eq_div_iff (by positivity)]
  constructor <;> intro h <;> linarith

example := polje_zice 2.5e-5 5 0.04 (by norm_num)

/-- Razlaga 4: μ₀/(2π) = 2·10⁻⁷, zato B = 2·10⁻⁷·I/r.
trditev: FIZ-SS-3/magnetno-polje#kratek-racun
besedilo: »Konstanta $\mu_0 = 4\pi \cdot 10^{-7}\,\dfrac{\mathrm{V\,s}}{\mathrm{A\,m}}$ je **indukcijska konstanta**. Ker je $\dfrac{\mu_0}{2\pi} = 2 \cdot 10^{-7}$ v istih enotah, je pri žici račun kratek: $B = 2\cdot10^{-7}\,\dfrac{\mathrm{V\,s}}{\mathrm{A\,m}} \cdot \dfrac{I}{r}$.« -/
theorem kratek_racun : mu0 = 4 * π * 10 ^ (-7 : ℤ) ∧ mu0 / (2 * π) = 2 * 10 ^ (-7 : ℤ) ∧
    ∀ I r, Bz I r = 2 * 10 ^ (-7 : ℤ) * (I / r) := by
  refine ⟨rfl, ?_, fun I r => by rw [Bz_kratko]; norm_num⟩
  rw [mu0]; field_simp; norm_num

/-- Razlaga 4: na dvakrat večji razdalji je polje dvakrat šibkejše, ne štirikrat.
trditev: FIZ-SS-3/magnetno-polje#dvakrat-dlje
besedilo: »Dvakrat dlje od žice je polje dvakrat šibkejše, ne štirikrat.« -/
theorem dvakrat_dlje (I r : ℝ) (hI : I ≠ 0) (hr : r ≠ 0) : Bz I (2 * r) = Bz I r / 2 ∧ Bz I (2 * r) ≠ Bz I r / 4 := by
  have h : Bz I (2 * r) = Bz I r / 2 := by rw [Bz, Bz]; ring
  have h0 : Bz I r ≠ 0 := by
    have := mu0_poz; have := pi_pos
    unfold Bz; positivity
  exact ⟨h, fun h1 => h0 (by linarith)⟩

example := dvakrat_dlje 10 0.01 (by norm_num) (by norm_num)

/-! ## Razlaga 5: tuljava -/

/-- Razlaga 5: Amperov zakon za pravokotno zanko skozi tuljavo dolžine l; objame N tokov I.
trditev: FIZ-SS-3/magnetno-polje#polje-tuljave
besedilo: »$$B = \frac{\mu_0\, N\, I}{l}$$« -/
theorem polje_tuljave (B I l : ℝ) (N : ℕ) (hl : 0 < l) :
    (∫ _x in (0 : ℝ)..l, B) = mu0 * ∑ _i : Fin N, I ↔ B = Bt N I l := by
  rw [intervalIntegral.integral_const, smul_eq_mul, Bt, eq_div_iff hl.ne', Finset.sum_const, Finset.card_univ,
    Fintype.card_fin, nsmul_eq_mul]
  constructor <;> intro h <;> linarith

example := polje_tuljave 1 2 0.05 200 (by norm_num)

/-- Razlaga 5 (premisli): pri dvojni dolžini in istih N, I sta N/l in polje dvakrat manjša.
trditev: FIZ-SS-3/magnetno-polje#raztegnjena-tuljava
besedilo: »Razpolovi se. Ovojev je enako, a so razporejeni na dvakrat daljši dolžini, zato je $\dfrac{N}{l}$ dvakrat manjši. Ista žica in isti tok ne zadoščata, šteje gostota navitja.« -/
theorem raztegnjena_tuljava (N I l : ℝ) : Bt N I (2 * l) = Bt N I l / 2 ∧ N / (2 * l) = N / l / 2 := by
  constructor
  · rw [Bt, Bt]; ring
  · ring

/-! ## Primer 1 -/

/-- Primer 1: iz B·2πr = μ₀I sledi B = μ₀I/(2πr) (r ≠ 0).
trditev: FIZ-SS-3/magnetno-polje#primer-1-formula
besedilo: »$B = \dfrac{\mu_0\, I}{2\pi\, r}$« -/
theorem primer1_formula (B I r : ℝ) (hr : r ≠ 0) : B * (2 * π * r) = mu0 * I ↔ B = mu0 * I / (2 * π * r) := by
  rw [eq_div_iff (mul_ne_zero (mul_ne_zero two_ne_zero pi_ne_zero) hr)]

example := primer1_formula 1 5 0.04 (by norm_num)

/-- Primer 1, 1. korak: 4 cm = 0,04 m.
trditev: FIZ-SS-3/magnetno-polje#primer-1-razdalja
besedilo: »Razdaljo pretvorimo v metre, ker je $\mu_0$ podan z metri: $r = 0{,}04\,\mathrm{m}$.« -/
theorem primer1_razdalja : 4 * cm = 0.04 := by norm_num [cm]

/-- Primer 1, 2. korak: vstavljeni podatki.
trditev: FIZ-SS-3/magnetno-polje#primer-1-vstavljeno
besedilo: »Vstavimo: $B = \dfrac{4\pi\cdot10^{-7}\,\mathrm{V\,s/(A\,m)} \cdot 5\,\mathrm{A}}{2\pi \cdot 0{,}04\,\mathrm{m}}$.« -/
theorem primer1_vstavljeno : Bz 5 (4 * cm) = 4 * π * 10 ^ (-7 : ℤ) * 5 / (2 * π * 0.04) := by
  rw [primer1_razdalja, Bz, mu0]

/-- Primer 1, 3. korak: rezultat po krajšanju 2π.
trditev: FIZ-SS-3/magnetno-polje#primer-1-polje
besedilo: »Skrajšamo $2\pi$: $B = \dfrac{2\cdot10^{-7} \cdot 5}{0{,}04}\,\mathrm{T} = 2{,}5\cdot10^{-5}\,\mathrm{T}$.« -/
theorem primer1_polje :
    Bz 5 (4 * cm) = 2 * 10 ^ (-7 : ℤ) * 5 / 0.04 ∧
      (2 * 10 ^ (-7 : ℤ) * 5 / 0.04 : ℝ) = 2.5 * 10 ^ (-5 : ℤ) := by
  rw [Bz_kratko, cm]; norm_num

/-- Primer 1, 4. korak: 25 µT je polovica Zemljinih 50 µT.
trditev: FIZ-SS-3/magnetno-polje#primer-1-polovica
besedilo: »To je $25\,\mu\mathrm{T}$, polovica Zemljinega polja.« -/
theorem primer1_polovica : Bz 5 (4 * cm) = 25 * uT ∧ 25 * uT = 50 * uT / 2 := by
  rw [Bz_kratko, cm, uT]; norm_num

/-- Primer 1, odgovor.
trditev: FIZ-SS-3/magnetno-polje#primer-1-odgovor
besedilo: »na mestu kompasa je polje žice $25\,\mu\mathrm{T}$« -/
theorem primer1_odgovor : Bz 5 (4 * cm) = 25 * uT := primer1_polovica.1

/-! ## Primer 2 -/

/-- Primer 2: iz B·l = μ₀NI sledi B = μ₀NI/l (l ≠ 0).
trditev: FIZ-SS-3/magnetno-polje#primer-2-formula
besedilo: »$B = \dfrac{\mu_0\, N\, I}{l}$« -/
theorem primer2_formula (B N I l : ℝ) (hl : l ≠ 0) : B * l = mu0 * (N * I) ↔ B = mu0 * N * I / l := by
  rw [eq_div_iff hl, mul_assoc mu0]

example := primer2_formula 1 200 4 0.05 (by norm_num)

/-- Primer 2, 1. korak: 5 cm = 0,05 m.
trditev: FIZ-SS-3/magnetno-polje#primer-2-dolzina
besedilo: »Dolžina v metrih: $l = 0{,}05\,\mathrm{m}$.« -/
theorem primer2_dolzina : 5 * cm = 0.05 := by norm_num [cm]

/-- Primer 2, 2. korak: 200 ovojev na 5 cm je 4000 ovojev na meter.
trditev: FIZ-SS-3/magnetno-polje#primer-2-ovoji-na-meter
besedilo: »Število ovojev na meter: $\dfrac{N}{l} = \dfrac{200}{0{,}05\,\mathrm{m}} = 4000\,\mathrm{m^{-1}}$.« -/
theorem primer2_ovoji : 200 / (5 * cm) = 200 / 0.05 ∧ (200 / 0.05 : ℝ) = 4000 := by norm_num [cm]

/-- 200 ovojev, 4 A, 5 cm.
pomozno -/
theorem primer2_vrednost : Bt 200 4 (5 * cm) = 4 * π * 10 ^ (-7 : ℤ) * 4000 * 4 := by
  rw [Bt, mu0, cm]; ring

/-- Meje polja v tuljavi z 200 ovoji.
pomozno -/
theorem primer2_meje : 0.0201 < Bt 200 4 (5 * cm) ∧ Bt 200 4 (5 * cm) < 0.0202 := by
  have h1 := pi_gt_d4; have h2 := pi_lt_d4
  rw [primer2_vrednost]; constructor <;> norm_num <;> linarith

/-- Primer 2, 3. korak: B ≈ 0,020 T = 20 mT.
trditev: FIZ-SS-3/magnetno-polje#primer-2-polje
besedilo: »$B = 4\pi\cdot10^{-7}\,\mathrm{V\,s/(A\,m)} \cdot 4000\,\mathrm{m^{-1}} \cdot 4\,\mathrm{A} \approx 0{,}020\,\mathrm{T} = 20\,\mathrm{mT}$.« -/
theorem primer2_polje :
    Bt 200 4 (5 * cm) = 4 * π * 10 ^ (-7 : ℤ) * 4000 * 4 ∧ |Bt 200 4 (5 * cm) - 0.020| < 0.0005 ∧
      0.020 = 20 * mT := by
  obtain ⟨h1, h2⟩ := primer2_meje
  exact ⟨primer2_vrednost, by rw [abs_lt]; constructor <;> linarith, by norm_num [mT]⟩

/-- Primer 2, 4. korak: razmerje 20 mT in 5 mT.
trditev: FIZ-SS-3/magnetno-polje#primer-2-razmerje
besedilo: »Razmerje: $\dfrac{20\,\mathrm{mT}}{5\,\mathrm{mT}} = 4$.« -/
theorem primer2_razmerje : 20 * mT / (5 * mT) = 4 := by norm_num [mT]

/-- Primer 2, odgovor: približno 20 mT, približno štirikrat več kot 5 mT.
trditev: FIZ-SS-3/magnetno-polje#primer-2-odgovor
besedilo: »v tuljavi je polje približno $20\,\mathrm{mT}$, štirikrat močnejše od magneta na hladilniku« -/
theorem primer2_odgovor :
    |Bt 200 4 (5 * cm) - 20 * mT| < 0.5 * mT ∧ |Bt 200 4 (5 * cm) / (5 * mT) - 4| < 0.05 := by
  obtain ⟨h1, h2⟩ := primer2_meje
  rw [show ∀ x : ℝ, x / (5 * mT) = 200 * x from fun x => by rw [mT]; ring, mT, abs_lt, abs_lt]
  refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith

/-! ## Primer 3 -/

/-- Tok iz polja žice (r ≠ 0).
pomozno -/
theorem tok_zice (B I r : ℝ) (hr : r ≠ 0) : B = Bz I r ↔ I = 2 * π * r * B / mu0 := by
  rw [Bz, eq_div_iff (mul_ne_zero (mul_ne_zero two_ne_zero pi_ne_zero) hr), eq_div_iff mu0_poz.ne']
  constructor <;> intro h <;> linarith

/-- Primer 3: B = μ₀I/(2πr) natanko pri I = 2πrB/μ₀ (r ≠ 0).
trditev: FIZ-SS-3/magnetno-polje#primer-3-formula
besedilo: »Iz $B = \dfrac{\mu_0\, I}{2\pi\, r}$ izrazimo $I = \dfrac{2\pi\, r\, B}{\mu_0}$.« -/
theorem primer3_formula (B I r : ℝ) (hr : r ≠ 0) : B = mu0 * I / (2 * π * r) ↔ I = 2 * π * r * B / mu0 :=
  tok_zice B I r hr

example := primer3_formula 0.03 1500 0.01 (by norm_num)

/-- Primer 3, 1. korak: 30 mT = 0,03 T, 1 cm = 0,01 m.
trditev: FIZ-SS-3/magnetno-polje#primer-3-enote
besedilo: »Enote: $B = 0{,}03\,\mathrm{T}$, $r = 0{,}01\,\mathrm{m}$.« -/
theorem primer3_enote : 30 * mT = 0.03 ∧ 1 * cm = 0.01 := by norm_num [mT, cm]

/-- Primer 3, 3. korak: potrebni tok je natanko 1500 A.
trditev: FIZ-SS-3/magnetno-polje#primer-3-tok
besedilo: »$I = \dfrac{2\pi \cdot 0{,}01\,\mathrm{m} \cdot 0{,}03\,\mathrm{T}}{4\pi\cdot10^{-7}\,\mathrm{V\,s/(A\,m)}}$; skrajšamo $2\pi$: $I = \dfrac{0{,}01 \cdot 0{,}03}{2\cdot10^{-7}}\,\mathrm{A} = 1500\,\mathrm{A}$.« -/
theorem primer3_tok (I : ℝ) :
    (30 * mT = Bz I (1 * cm) ↔ I = 2 * π * 0.01 * 0.03 / (4 * π * 10 ^ (-7 : ℤ))) ∧
      2 * π * 0.01 * 0.03 / (4 * π * 10 ^ (-7 : ℤ)) = 0.01 * 0.03 / (2 * 10 ^ (-7 : ℤ)) ∧
      (0.01 * 0.03 / (2 * 10 ^ (-7 : ℤ)) : ℝ) = 1500 := by
  refine ⟨by rw [primer3_enote.1, primer3_enote.2, tok_zice _ _ _ (by norm_num), mu0], ?_, by norm_num⟩
  field_simp; norm_num

/-- Primer 3, 4. korak: 1500 A je približno 94-krat 16 A, skoraj stokrat.
trditev: FIZ-SS-3/magnetno-polje#primer-3-primerjava
besedilo: »Primerjava: $\dfrac{1500\,\mathrm{A}}{16\,\mathrm{A}} \approx 94$, potreben bi bil skoraj stokrat večji tok.« -/
theorem primer3_primerjava : |(1500 : ℝ) / 16 - 94| < 0.5 ∧ (1500 : ℝ) / 16 < 100 := by
  rw [abs_lt]; norm_num

/-- Primer 3, odgovor: potreben je tok 1500 A; pri 16 A je polje 1 cm od žice manjše od 30 mT, neodimov magnet z
0,5 T pa to mejo preseže.
trditev: FIZ-SS-3/magnetno-polje#primer-3-odgovor
besedilo: »potreben bi bil tok $1500\,\mathrm{A}$, zato kabel kartice ne ogrozi. Močan neodimov magnet ($0{,}5\,\mathrm{T}$) pa jo lahko.« -/
theorem primer3_odgovor :
    (∀ I, 30 * mT = Bz I (1 * cm) ↔ I = 1500) ∧ Bz 16 (1 * cm) < 30 * mT ∧ 30 * mT < 0.5 := by
  refine ⟨fun I => ?_, by rw [Bz_kratko, cm, mT]; norm_num, by norm_num [mT]⟩
  rw [(primer3_tok I).1, (primer3_tok I).2.1, (primer3_tok I).2.2]

/-! ## Primer 4 -/

/-- Primer 4: razdalja, na kateri ima žica polje B (B, r ≠ 0): r = μ₀I/(2πB).
trditev: FIZ-SS-3/magnetno-polje#primer-4-formula
besedilo: »$r = \dfrac{\mu_0\, I}{2\pi\, B}$« -/
theorem primer4_formula (B I r : ℝ) (hB : B ≠ 0) (hr : r ≠ 0) : B = Bz I r ↔ r = mu0 * I / (2 * π * B) := by
  have hp : (2 * π : ℝ) ≠ 0 := mul_ne_zero two_ne_zero pi_ne_zero
  rw [Bz, eq_div_iff (mul_ne_zero hp hr), eq_div_iff (mul_ne_zero hp hB)]
  constructor <;> intro h <;> linarith

example := primer4_formula 5e-5 10 0.04 (by norm_num) (by norm_num)

/-- Primer 4, 1. korak: 50 µT = 5·10⁻⁵ T.
trditev: FIZ-SS-3/magnetno-polje#primer-4-pretvorba
besedilo: »Pretvori polje: $B = 50\,\mu\mathrm{T} = 5\cdot10^{-5}\,\mathrm{T}$.« -/
theorem primer4_pretvorba : 50 * uT = 5 * 10 ^ (-5 : ℤ) := by norm_num [uT]

/-- Primer 4, 2. korak: μ₀/(2π) = 2·10⁻⁷.
trditev: FIZ-SS-3/magnetno-polje#primer-4-konstanta
besedilo: »Uporabi $\dfrac{\mu_0}{2\pi} = 2\cdot10^{-7}\,\mathrm{V\,s/(A\,m)}$.« -/
theorem primer4_konstanta : mu0 / (2 * π) = 2 * 10 ^ (-7 : ℤ) := kratek_racun.2.1

/-- Primer 4: polje žice z 10 A je 50 µT natanko pri r = 0,04 m = 4 cm; bližje je večje od Zemljinega.
trditev: FIZ-SS-3/magnetno-polje#primer-4-razdalja
besedilo: »$r = 0{,}04\,\mathrm{m} = 4\,\mathrm{cm}$. Bližje od $4\,\mathrm{cm}$ polje žice preglasi Zemljino« -/
theorem primer4_razdalja (r : ℝ) (hr : 0 < r) :
    (50 * uT = Bz 10 r ↔ r = 0.04) ∧ 0.04 = 4 * cm ∧ (r < 4 * cm → 50 * uT < Bz 10 r) := by
  rw [Bz_kratko, uT, cm]
  refine ⟨?_, by norm_num, fun h => ?_⟩
  · rw [← mul_div_assoc, eq_div_iff hr.ne']
    constructor <;> intro h <;> norm_num at h ⊢ <;> linarith
  · rw [← mul_div_assoc, lt_div_iff₀ hr]; norm_num at h ⊢; linarith

example := (primer4_razdalja 0.02 (by norm_num)).2.2 (by norm_num [cm])

/-! ## Pogoste napake, povzetek -/

/-- Pogoste napake: pri istih N in I ima daljša tuljava šibkejše polje.
trditev: FIZ-SS-3/magnetno-polje#daljsa-tuljava
besedilo: »v tuljavi šteje $\dfrac{N}{l}$, zato je raztegnjena tuljava šibkejša.« -/
theorem daljsa_tuljava (N I l l' : ℝ) (hN : 0 < N) (hI : 0 < I) (hl : 0 < l) (h : l < l') :
    Bt N I l' < Bt N I l ∧ N / l' < N / l := by
  have := mu0_poz
  unfold Bt
  constructor <;> gcongr

example := daljsa_tuljava 200 4 0.05 0.1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Pogoste napake: z r = 4 (cm) namesto 0,04 m je polje 100-krat premajhno.
trditev: FIZ-SS-3/magnetno-polje#centimetri-v-formuli
besedilo: »Če vstaviš $r = 4$ namesto $0{,}04\,\mathrm{m}$, dobiš $100$-krat premajhno polje.« -/
theorem centimetri_v_formuli (I : ℝ) : 4 * cm = 0.04 ∧ Bz I 4 = Bz I 0.04 / 100 := by
  refine ⟨primer1_razdalja, by rw [Bz_kratko, Bz_kratko]; ring⟩

/-- Povzetek: polje žice pada z 1/r: na k-krat večji razdalji je k-krat manjše.
trditev: FIZ-SS-3/magnetno-polje#zica-povzetek
besedilo: »$B = \dfrac{\mu_0 I}{2\pi r}$, pada z $\dfrac{1}{r}$.« -/
theorem zica_povzetek (I r : ℝ) :
    Bz I r = mu0 * I / (2 * π * r) ∧ Bz I r = mu0 * I / (2 * π) * (1 / r) ∧ ∀ k, Bz I (k * r) = Bz I r / k := by
  refine ⟨rfl, by rw [Bz]; ring, fun k => by rw [Bz, Bz]; ring⟩

/-- Povzetek: polje tuljave je odvisno le od toka in gostote navitja N/l.
trditev: FIZ-SS-3/magnetno-polje#tuljava-povzetek
besedilo: »$B = \dfrac{\mu_0 N I}{l}$; šteje gostota navitja $\dfrac{N}{l}$.« -/
theorem tuljava_povzetek (N N' I l l' : ℝ) (h : N / l = N' / l') :
    Bt N I l = mu0 * N * I / l ∧ Bt N I l = mu0 * (N / l) * I ∧ Bt N I l = Bt N' I l' := by
  have e : ∀ N l, Bt N I l = mu0 * (N / l) * I := fun N l => by rw [Bt]; ring
  exact ⟨rfl, e N l, by rw [e, e, h]⟩

example := tuljava_povzetek 200 400 4 0.05 0.1 (by norm_num)

/-! ## Korak za korakom s številkami -/

/-- Tabela: pri toku 10 A je polje na 1, 2 in 4 cm enako 200, 100 in 50 µT.
trditev: FIZ-SS-3/magnetno-polje#tabela-treh-razdalj
besedilo: »računajmo polje na treh razdaljah z $B = 2\cdot10^{-7} \cdot \dfrac{I}{r}$« -/
theorem tabela_treh_razdalj :
    (∀ I r, Bz I r = 2 * 10 ^ (-7 : ℤ) * (I / r)) ∧ Bz 10 (1 * cm) = 200 * uT ∧ Bz 10 (2 * cm) = 100 * uT ∧
      Bz 10 (4 * cm) = 50 * uT := by
  refine ⟨kratek_racun.2.2, ?_, ?_, ?_⟩ <;> rw [Bz_kratko, cm, uT] <;> norm_num

/-- Pri dvojnem toku se polje na vsaki razdalji podvoji.
trditev: FIZ-SS-3/magnetno-polje#dvojni-tok
besedilo: »Če bi tok podvojil na $20\,\mathrm{A}$, bi se vsak $B$ v tabeli podvojil.« -/
theorem dvojni_tok : 2 * 10 = (20 : ℝ) ∧ ∀ r, Bz 20 r = 2 * Bz 10 r := by
  refine ⟨by norm_num, fun r => by rw [Bz_kratko, Bz_kratko]; ring⟩

/-- Pri 10 A in 4 cm je polje enako Zemljinim 50 µT; bližje je žica močnejša, dlje Zemlja.
trditev: FIZ-SS-3/magnetno-polje#blizje-dlje
besedilo: »Pri $4\,\mathrm{cm}$ je polje enako Zemljinemu. Bližje prevlada žica, dlje Zemlja.« -/
theorem blizje_dlje (r : ℝ) (hr : 0 < r) :
    Bz 10 (4 * cm) = 50 * uT ∧ (50 * uT < Bz 10 r ↔ r < 4 * cm) ∧ (Bz 10 r < 50 * uT ↔ 4 * cm < r) := by
  refine ⟨tabela_treh_razdalj.2.2.2, ?_, ?_⟩ <;> rw [Bz_kratko, uT, cm, ← mul_div_assoc]
  · rw [lt_div_iff₀ hr]; constructor <;> intro h <;> norm_num at h ⊢ <;> linarith
  · rw [div_lt_iff₀ hr]; constructor <;> intro h <;> norm_num at h ⊢ <;> linarith

example := blizje_dlje 0.02 (by norm_num)

/-! ## Preveri se -/

/-- Preveri se: 0,5 T je desettisočkrat 50 µT.
trditev: FIZ-SS-3/magnetno-polje#kviz-desettisockrat
besedilo: »$0{,}5\,\mathrm{T}$ je približno desettisočkrat več od Zemljinega polja.« -/
theorem kviz_desettisockrat : (0.5 : ℝ) = 10000 * (50 * uT) := by norm_num [uT]

/-- Preveri se: 10 A na 1 cm da 200 µT, več od 50 µT.
trditev: FIZ-SS-3/magnetno-polje#kviz-zica-ni-najsibkejsa
besedilo: »$10\,\mathrm{A}$ na $1\,\mathrm{cm}$ da $200\,\mu\mathrm{T}$, kar je več od Zemljinih $50\,\mu\mathrm{T}$.« -/
theorem kviz_zica_ni_najsibkejsa : Bz 10 (1 * cm) = 200 * uT ∧ 50 * uT < 200 * uT :=
  ⟨tabela_treh_razdalj.2.1, by norm_num [uT]⟩

/-- Preveri se: 200 µT = 0,2 mT, manj od 5 mT.
trditev: FIZ-SS-3/magnetno-polje#kviz-zica-ni-najmocnejsa
besedilo: »Žica ni nad magnetom: $200\,\mu\mathrm{T} = 0{,}2\,\mathrm{mT}$, magnet na hladilniku ima okoli $5\,\mathrm{mT}$.« -/
theorem kviz_zica_ni_najmocnejsa : 200 * uT = 0.2 * mT ∧ Bz 10 (1 * cm) < 5 * mT := by
  rw [tabela_treh_razdalj.2.1, uT, mT]; norm_num

/-- Preveri se: vrstni red Zemlja, žica, magnet na hladilniku.
trditev: FIZ-SS-3/magnetno-polje#kviz-vrstni-red
besedilo: »$50\,\mu\mathrm{T} < 200\,\mu\mathrm{T} < 5\,\mathrm{mT}$. Pazi na predpone: $1\,\mathrm{mT} = 1000\,\mu\mathrm{T}$.« -/
theorem kviz_vrstni_red : 50 * uT < 200 * uT ∧ 200 * uT < 5 * mT ∧ 1 * mT = 1000 * uT := by norm_num [uT, mT]

/-- Preveri se: če bi polje padalo z 1/r² (konstanta k), bi se pri 2I in 2r razpolovilo; pri žici ostane enako.
trditev: FIZ-SS-3/magnetno-polje#kviz-kvadrat-razdalje
besedilo: »Tako bi bilo, če bi polje padalo z $\dfrac{1}{r^2}$. Pri žici pada z $\dfrac{1}{r}$.« -/
theorem kviz_kvadrat_razdalje (k I r : ℝ) :
    k * (2 * I) / (2 * r) ^ 2 = k * I / r ^ 2 / 2 ∧ Bz (2 * I) (2 * r) = Bz I r ∧
      Bz I r = mu0 * I / (2 * π) * (1 / r) := by
  refine ⟨by ring, by rw [Bz, Bz]; ring, by rw [Bz]; ring⟩

/-- Preveri se: dvojni tok polje podvoji, dvojna razdalja razpolovi, oboje skupaj ga ohrani.
trditev: FIZ-SS-3/magnetno-polje#kviz-sorazmernost
besedilo: »$B \propto \dfrac{I}{r}$: dvakrat večji tok polje podvoji, dvakrat večja razdalja ga razpolovi.« -/
theorem kviz_sorazmernost :
    (∃ k, ∀ I r, Bz I r = k * (I / r)) ∧
      ∀ I r, Bz (2 * I) r = 2 * Bz I r ∧ Bz I (2 * r) = Bz I r / 2 ∧ Bz (2 * I) (2 * r) = Bz I r := by
  refine ⟨⟨_, Bz_kratko⟩, fun I r => ⟨?_, ?_, ?_⟩⟩ <;> rw [Bz, Bz] <;> ring

/-- Preveri se: r = 5 namesto 0,05 m da 0,6 µT, kar ni polje na 5 cm.
trditev: FIZ-SS-3/magnetno-polje#kviz-r-v-centimetrih
besedilo: »Vstavil si $r = 5$ namesto $0{,}05\,\mathrm{m}$. Najprej pretvori v metre.« -/
theorem kviz_r_v_centimetrih : 5 * cm = 0.05 ∧ Bz 15 5 = 0.6 * uT ∧ Bz 15 (5 * cm) ≠ 0.6 * uT := by
  rw [Bz_kratko, Bz_kratko, cm, uT]; norm_num

/-- Preveri se: deljenje z r² da 1,2 mT, kar ni polje žice; to pada z 1/r.
trditev: FIZ-SS-3/magnetno-polje#kviz-deljenje-z-r2
besedilo: »Delil si z $r^2$. Polje žice pada z $\dfrac{1}{r}$.« -/
theorem kviz_deljenje_z_r2 :
    2e-7 * 15 / 0.05 ^ 2 = 1.2 * mT ∧ Bz 15 (5 * cm) ≠ 1.2 * mT ∧ ∀ I r, Bz I r = 2e-7 * I * (1 / r) := by
  refine ⟨by norm_num [mT], by rw [Bz_kratko, cm, mT]; norm_num, fun I r => by rw [Bz_kratko]; ring⟩

/-- Preveri se: brez deljenja z 2π dobiš približno 377 µT, kar ni polje žice.
trditev: FIZ-SS-3/magnetno-polje#kviz-brez-2pi
besedilo: »Pozabil si deliti z $2\pi$. Formula za žico je $B = \dfrac{\mu_0 I}{2\pi r}$.« -/
theorem kviz_brez_2pi :
    |mu0 * 15 / (5 * cm) - 377 * uT| < 0.5 * uT ∧ Bz 15 (5 * cm) = mu0 * 15 / (2 * π * (5 * cm)) ∧
      Bz 15 (5 * cm) < 376 * uT := by
  have h1 := pi_gt_d4; have h2 := pi_lt_d4
  refine ⟨?_, rfl, by rw [Bz_kratko, cm, uT]; norm_num⟩
  rw [show mu0 * 15 / (5 * cm) = 0.00012 * π by rw [mu0, cm]; ring, uT, abs_lt]
  constructor <;> linarith

/-- Preveri se: polje 5 cm od žice s 15 A.
trditev: FIZ-SS-3/magnetno-polje#kviz-zica
besedilo: »$B = \dfrac{2\cdot10^{-7} \cdot 15}{0{,}05}\,\mathrm{T} = 6\cdot10^{-5}\,\mathrm{T} = 60\,\mu\mathrm{T}$.« -/
theorem kviz_zica :
    Bz 15 (5 * cm) = 2 * 10 ^ (-7 : ℤ) * 15 / 0.05 ∧
      (2 * 10 ^ (-7 : ℤ) * 15 / 0.05 : ℝ) = 6 * 10 ^ (-5 : ℤ) ∧ 6 * 10 ^ (-5 : ℤ) = 60 * uT := by
  rw [Bz_kratko, cm, uT]; norm_num

/-- Preveri se: 25 cm = 0,25 m; z l = 25 dobiš približno 50 µT.
trditev: FIZ-SS-3/magnetno-polje#kviz-tuljava-centimetri
besedilo: »Dolžino si vstavil v centimetrih. V metrih je $l = 0{,}25\,\mathrm{m}$.« -/
theorem kviz_tuljava_centimetri : 25 * cm = 0.25 ∧ |Bt 500 2 25 - 50 * uT| < 0.5 * uT := by
  have h1 := pi_gt_d4; have h2 := pi_lt_d4
  refine ⟨by norm_num [cm], ?_⟩
  rw [show Bt 500 2 25 = 0.000016 * π by rw [Bt, mu0]; ring, uT, abs_lt]
  constructor <;> linarith

/-- Preveri se: množenje z dolžino da približno 0,31 mT, kar ni polje v tuljavi; polje je μ₀(N/l)I, z l deliš.
trditev: FIZ-SS-3/magnetno-polje#kviz-mnozenje-z-dolzino
besedilo: »Pomnožil si z dolžino, kot da daljša tuljava da močnejše polje. Šteje $\dfrac{N}{l}$, zato z $l$ deliš.« -/
theorem kviz_mnozenje_z_dolzino :
    |mu0 * 500 * 2 * 0.25 - 0.31 * mT| < 0.005 * mT ∧ Bt 500 2 0.25 = mu0 * (500 / 0.25) * 2 ∧
      mu0 * 500 * 2 * 0.25 < Bt 500 2 0.25 := by
  have h1 := pi_gt_d4; have h2 := pi_lt_d4
  refine ⟨?_, by rw [Bt]; ring, ?_⟩
  · rw [show mu0 * 500 * 2 * 0.25 = 0.0001 * π by rw [mu0]; ring, mT, abs_lt]
    constructor <;> linarith
  · rw [Bt, show mu0 * 500 * 2 / 0.25 = mu0 * 4000 by ring]
    linarith [mu0_poz]

/-- Preveri se: tuljava s 500 ovoji, 25 cm, 2 A: približno 5,0 mT.
trditev: FIZ-SS-3/magnetno-polje#kviz-tuljava
besedilo: »$B = \dfrac{4\pi\cdot10^{-7} \cdot 500 \cdot 2}{0{,}25}\,\mathrm{T} \approx 5{,}0\cdot10^{-3}\,\mathrm{T} = 5{,}0\,\mathrm{mT}$.« -/
theorem kviz_tuljava :
    Bt 500 2 (25 * cm) = 4 * π * 10 ^ (-7 : ℤ) * 500 * 2 / 0.25 ∧
      |Bt 500 2 (25 * cm) - 5.0 * 10 ^ (-3 : ℤ)| < 0.05 * 10 ^ (-3 : ℤ) ∧ 5.0 * 10 ^ (-3 : ℤ) = 5.0 * mT := by
  have h1 := pi_gt_d4; have h2 := pi_lt_d4
  refine ⟨by rw [Bt, mu0, cm]; norm_num, ?_, by norm_num [mT]⟩
  rw [show Bt 500 2 (25 * cm) = 0.0016 * π by rw [Bt, mu0, cm]; ring, abs_lt]
  constructor <;> norm_num <;> linarith

/-- Preveri se: 2,0 cm = 0,020 m; z r = 2 dobiš 1000 A.
trditev: FIZ-SS-3/magnetno-polje#kviz-tok-centimetri
besedilo: »Razdaljo moraš vstaviti v metrih: $2{,}0\,\mathrm{cm} = 0{,}020\,\mathrm{m}$.« -/
theorem kviz_tok_centimetri : 2.0 * cm = 0.020 ∧ (100 * uT = Bz 1000 2) := by
  rw [Bz_kratko, cm, uT]; norm_num

/-- Preveri se: iz B = μ₀I/(2πr) je I = 2πrB/μ₀; brez 2π dobiš približno 1,6 A.
trditev: FIZ-SS-3/magnetno-polje#kviz-tok-brez-2pi
besedilo: »Pozabil si na $2\pi$: $I = \dfrac{2\pi r B}{\mu_0}$.« -/
theorem kviz_tok_brez_2pi :
    (∀ B I r, r ≠ 0 → (B = Bz I r ↔ I = 2 * π * r * B / mu0)) ∧
      |0.020 * (100 * uT) / mu0 - 1.6| < 0.05 := by
  have h1 := pi_gt_d4; have h2 := pi_lt_d4
  have h := mu0_poz
  refine ⟨tok_zice, ?_⟩
  rw [abs_lt, uT]
  constructor
  · rw [lt_sub_iff_add_lt, lt_div_iff₀ h, mu0]; norm_num; linarith
  · rw [sub_lt_iff_lt_add, div_lt_iff₀ h, mu0]; norm_num; linarith

example := kviz_tok_brez_2pi.1 0.03 1500 0.01 (by norm_num)

/-- Preveri se: 100 µT na 2,0 cm da natanko tok 10 A.
trditev: FIZ-SS-3/magnetno-polje#kviz-tok
besedilo: »$I = \dfrac{2\pi r B}{\mu_0} = \dfrac{2\pi \cdot 0{,}020\,\mathrm{m} \cdot 1{,}0\cdot10^{-4}\,\mathrm{T}}{4\pi\cdot10^{-7}\,\mathrm{V\,s/(A\,m)}} = 10\,\mathrm{A}$.« -/
theorem kviz_tok (I : ℝ) :
    (100 * uT = Bz I (2.0 * cm) ↔ I = 2 * π * (2.0 * cm) * (100 * uT) / mu0) ∧
      2 * π * (2.0 * cm) * (100 * uT) / mu0 =
        2 * π * 0.020 * (1.0 * 10 ^ (-4 : ℤ)) / (4 * π * 10 ^ (-7 : ℤ)) ∧
      2 * π * 0.020 * (1.0 * 10 ^ (-4 : ℤ)) / (4 * π * 10 ^ (-7 : ℤ)) = 10 := by
  refine ⟨tok_zice _ _ _ (by norm_num [cm]), ?_, ?_⟩
  · rw [mu0, cm, uT]; norm_num
  · field_simp; norm_num

/-- Tok tuljave (N, l ≠ 0).
pomozno -/
theorem tok_tuljave (B N I l : ℝ) (hN : N ≠ 0) (hl : l ≠ 0) : B = Bt N I l ↔ I = B * l / (mu0 * N) := by
  rw [Bt, eq_div_iff hl, eq_div_iff (mul_ne_zero mu0_poz.ne' hN)]
  constructor <;> intro h <;> linarith

/-- Preveri se: 31,4 cm = 0,314 m; z l = 31,4 dobiš približno 200 A.
trditev: FIZ-SS-3/magnetno-polje#kviz-tuljava-dolzina
besedilo: »Dolžino tuljave moraš vstaviti v metrih: $31{,}4\,\mathrm{cm} = 0{,}314\,\mathrm{m}$.« -/
theorem kviz_tuljava_dolzina : 31.4 * cm = 0.314 ∧ |8.0 * mT * 31.4 / (mu0 * 1000) - 200| < 0.5 := by
  have h1 := pi_gt_d4; have h2 := pi_lt_d4
  have h : 0 < mu0 * 1000 := by linarith [mu0_poz]
  refine ⟨by norm_num [cm], ?_⟩
  rw [abs_lt, mT]
  constructor
  · rw [lt_sub_iff_add_lt, lt_div_iff₀ h, mu0]; norm_num; linarith
  · rw [sub_lt_iff_lt_add, div_lt_iff₀ h, mu0]; norm_num; linarith

/-- Preveri se: 8,0 mT = 8,0·10⁻³ T; z B = 8,0 dobiš približno 2,0·10³ A.
trditev: FIZ-SS-3/magnetno-polje#kviz-tuljava-militesla
besedilo: »Gostoto polja moraš vstaviti v teslah: $8{,}0\,\mathrm{mT} = 8{,}0\cdot10^{-3}\,\mathrm{T}$.« -/
theorem kviz_tuljava_militesla :
    8.0 * mT = 8.0 * 10 ^ (-3 : ℤ) ∧ |8.0 * 0.314 / (mu0 * 1000) - 2.0 * 10 ^ 3| < 0.05 * 10 ^ 3 := by
  have h1 := pi_gt_d4; have h2 := pi_lt_d4
  have h : 0 < mu0 * 1000 := by linarith [mu0_poz]
  refine ⟨by norm_num [mT], ?_⟩
  rw [abs_lt]
  constructor
  · rw [lt_sub_iff_add_lt, lt_div_iff₀ h, mu0]; norm_num; linarith
  · rw [sub_lt_iff_lt_add, div_lt_iff₀ h, mu0]; norm_num; linarith

/-- Preveri se: tok I, ki v tuljavi s 1000 ovoji in dolžino 31,4 cm da 8,0 mT, je približno 2,0 A.
trditev: FIZ-SS-3/magnetno-polje#kviz-tuljava-tok
besedilo: »$I = \dfrac{B l}{\mu_0 N} = \dfrac{8{,}0\cdot10^{-3}\,\mathrm{T} \cdot 0{,}314\,\mathrm{m}}{4\pi\cdot10^{-7}\,\mathrm{V\,s/(A\,m)} \cdot 1000} \approx 2{,}0\,\mathrm{A}$.« -/
theorem kviz_tuljava_tok (I : ℝ) (hI : 8.0 * mT = Bt 1000 I (31.4 * cm)) :
    I = 8.0 * mT * (31.4 * cm) / (mu0 * 1000) ∧
      I = 8.0 * 10 ^ (-3 : ℤ) * 0.314 / (4 * π * 10 ^ (-7 : ℤ) * 1000) ∧ |I - 2.0| < 0.05 := by
  have h1 := pi_gt_d4; have h2 := pi_lt_d4
  have h : 0 < mu0 * 1000 := by linarith [mu0_poz]
  have e := (tok_tuljave _ _ _ _ (by norm_num) (by norm_num [cm])).1 hI
  refine ⟨e, by rw [e, mu0, mT, cm]; norm_num, ?_⟩
  rw [e, abs_lt, mT, cm]
  constructor
  · rw [lt_sub_iff_add_lt, lt_div_iff₀ h, mu0]; norm_num; linarith
  · rw [sub_lt_iff_lt_add, div_lt_iff₀ h, mu0]; norm_num; linarith

example := kviz_tuljava_tok (8.0 * mT * (31.4 * cm) / (mu0 * 1000))
  ((tok_tuljave _ _ _ _ (by norm_num) (by norm_num [cm])).2 rfl)

end Evklid.Lekcije.FIZ_SS_3.MagnetnoPolje
