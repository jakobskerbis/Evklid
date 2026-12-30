/-
vir: content/lessons/MAT-SS-3/grafi-kotnih-funkcij.md
sha256: fd0776090e6ecf3c41e573cf61b638370cc39ffbb0ef6047a0d33c868d3647a9
Ni v Leanu: aplikacija phyphox in žvižganje (»glasnejši/višji ton« kot fizikalni opis; dokazano je, da ima
2 sin x amplitudo 2 in periodo 2π, sin 2x pa amplitudo 1 in periodo π); risbe, simulaciji in drsniki (dokazane
so vrednosti, ničle, vrhovi, periode, zaloge vrednosti in točke, ki jih slike kažejo); »odvijanje krožnice na
os« (dolžina loka: zahtevno, še ni dokazano); »točke povežemo z gladko krivuljo«; zapisi splošne sinusne funkcije in
imena pojmov (definicije); besedila nalog, vprašanja in ponujeni odgovori; Primer 3:
resnični podatki (14 h 21 min, 186 dni med enakonočjema, »dva dni prezgodaj« glede na resnične datume) in
pretvorba dneva v datum (dokazane so vsote dni po mesecih); Primer 4: da graf s štirimi točkami določa A, b,
c, d (dokazano je, da predpis gre skozi točke, in da tudi c = 5, c = −3 in kosinusni zapis dajo isto
funkcijo); Naloga 3 c): pretvorba ur v ure in minute (dokazani so ulomki ure·60); ostali koraki Postopka (navodila), točkovanje.
Model: graf funkcije je množica točk `graf f`; premik, razteg in zrcaljenje grafa so slike te množice s preslikavo
`slika k l c d` ((x, y) ↦ (kx + c, ly + d)); srednja črta y = d in amplituda a sta `Niha f d a` (največja vrednost d + a,
najmanjša d − a). Osnovna perioda je definirana kot `OsnovnaPerioda`: T > 0, f(x + T) = f(x) za vsak x in nobena pozitivna
perioda ni manjša. Leanove konvencije: tan x = sin x/cos x in x/0 = 0, zato je tan v polih enak 0; ničle
tangensa so zato zapisane s pogojem cos x ≠ 0. Koti so v radianih. »≈ a« na k decimalk je
a − ½·10⁻ᵏ < vrednost < a + ½·10⁻ᵏ. Meje za sin(84π/365) in sin(7,9π/6,2) so izračunane s Taylorjevima ocenama
za sin in cos ter šestkratnim podvajanjem kota (`zacetni`, `dvojno`).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_3.GrafiKotnihFunkcij

open Real Filter Topology Set
/-- Osnovna perioda funkcije f: T > 0 je perioda (f(x + T) = f(x) za vsak x) in nobena pozitivna perioda ni
manjša od T (razdelek 2). -/
def OsnovnaPerioda (f : ℝ → ℝ) (T : ℝ) : Prop :=
  0 < T ∧ (∀ x, f (x + T) = f x) ∧ ∀ S, 0 < S → (∀ x, f (x + S) = f x) → T ≤ S

/-! ## Pomožne trditve -/

/-- Pomožna trditev (računanje mej): za 0 < a ≤ 1 je a − a³/6 ≤ sin a ≤ a − a³/6 + a⁵/100 in
1 − a²/2 ≤ cos a ≤ 1 − a²/2 + 5a⁴/96 (Taylorjeve ocene iz Mathliba).
pomozno -/
theorem zacetni (a : ℝ) (h0 : 0 < a) (h1 : a ≤ 1) :
    a - a ^ 3 / 6 ≤ sin a ∧ sin a ≤ a - a ^ 3 / 6 + a ^ 5 / 100 ∧ 1 - a ^ 2 / 2 ≤ cos a ∧
    cos a ≤ 1 - a ^ 2 / 2 + a ^ 4 * (5 / 96) := by
  have hs := sin_bound (x := a) (by rw [abs_of_pos h0]; exact h1)
  have hc := cos_bound (x := a) (by rw [abs_of_pos h0]; exact h1)
  rw [abs_of_pos h0, abs_le] at hs hc
  exact ⟨sin_ge_sub_cube h0.le, by linarith, one_sub_sq_div_two_le_cos, by linarith⟩
/-- Pomožna trditev (računanje mej): ožje meje za sin in cos lahko oslabimo v širše.
pomozno -/
theorem oslabi {a sl sh cl ch sl' sh' cl' ch' : ℝ} (h : sl ≤ sin a ∧ sin a ≤ sh ∧ cl ≤ cos a ∧ cos a ≤ ch)
    (h1 : sl' ≤ sl) (h2 : sh ≤ sh') (h3 : cl' ≤ cl) (h4 : ch ≤ ch') :
    sl' ≤ sin a ∧ sin a ≤ sh' ∧ cl' ≤ cos a ∧ cos a ≤ ch' :=
  ⟨h1.trans h.1, h.2.1.trans h2, h3.trans h.2.2.1, h.2.2.2.trans h4⟩
/-- Pomožna trditev (računanje mej): iz mej za sin a, cos a (spodnji meji nenegativni) dobimo meje za kot 2a:
sin 2a = 2 sin a cos a, cos 2a = cos²a − sin²a.
pomozno -/
theorem dvojno {a a2 sl sh cl ch : ℝ} (h : sl ≤ sin a ∧ sin a ≤ sh ∧ cl ≤ cos a ∧ cos a ≤ ch)
    (hs : 0 ≤ sl) (hc : 0 ≤ cl) (he : 2 * a = a2) :
    2 * sl * cl ≤ sin a2 ∧ sin a2 ≤ 2 * sh * ch ∧ cl ^ 2 - sh ^ 2 ≤ cos a2 ∧ cos a2 ≤ ch ^ 2 - sl ^ 2 := by
  obtain ⟨h1, h2, h3, h4⟩ := h
  subst he
  have e1 : sin (2 * a) = 2 * sin a * cos a := sin_two_mul a
  have e2 : cos (2 * a) = cos a ^ 2 - sin a ^ 2 := by rw [cos_two_mul]; linarith [sin_sq_add_cos_sq a]
  have ps : 0 ≤ sin a := hs.trans h1
  have pc : 0 ≤ cos a := hc.trans h3
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [e1]; nlinarith [mul_le_mul h1 h3 hc ps]
  · rw [e1]; nlinarith [mul_le_mul h2 h4 pc (ps.trans h2)]
  · rw [e2]; nlinarith [pow_le_pow_left₀ hc h3 2, pow_le_pow_left₀ ps h2 2]
  · rw [e2]; nlinarith [pow_le_pow_left₀ pc h4 2, pow_le_pow_left₀ hs h1 2]
/-- Pomožna trditev: meje za sin 0,7229966654 (šestkratno podvajanje kota).
pomozno -/
theorem sin_c1 : (0.6616345888804183 : ℝ) ≤ sin 0.7229966654 ∧ sin 0.7229966654 ≤ 0.661634626145426 := by
  have h0 : (0.0112965826168267 : ℝ) ≤ sin 0.011296822896875 ∧ sin 0.011296822896875 ≤ 0.0112965826186667 ∧ (0.9999361908962183 : ℝ) ≤ cos 0.011296822896875 ∧ cos 0.011296822896875 ≤ 0.9999361917444687 := oslabi (zacetni 0.011296822896875 (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h1 : (0.0225917235840282 : ℝ) ≤ sin 0.02259364579375 ∧ sin 0.02259364579375 ≤ 0.0225917236068727 ∧ (0.9997447730851779 : ℝ) ≤ cos 0.02259364579375 ∧ cos 0.02259364579375 ≤ 0.9997447747816121 := oslabi (dvojno h0 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h2 : (0.0451719151362346 : ℝ) ≤ sin 0.0451872915875 ∧ sin 0.0451872915875 ≤ 0.0451719152585628 ∧ (0.9989792253356045 : ℝ) ≤ cos 0.0451872915875 ∧ cos 0.0451872915875 ≤ 0.9989792287286392 := oslabi (dvojno h1 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h3 : (0.0902516095794426 : ℝ) ≤ sin 0.090374583175 ∧ sin 0.090374583175 ≤ 0.0902516101303891 ∧ (0.9959189907239976 : ℝ) ≤ cos 0.090374583175 ∧ cos 0.090374583175 ≤ 0.9959189975141917 := oslabi (dvojno h2 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h4 : (0.1797665838471494 : ℝ) ≤ sin 0.18074916635 ∧ sin 0.18074916635 ≤ 0.1797665861701976 ∧ (0.9837092829535782 : ℝ) ≤ cos 0.18074916635 ∧ cos 0.18074916635 ≤ 0.9837092965779925 := oslabi (dvojno h3 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h5 : (0.3536761145905872 : ℝ) ≤ sin 0.3614983327 ∧ sin 0.3614983327 ≤ 0.3536761240594244 ∧ (0.9353679278657558 : ℝ) ≤ cos 0.3614983327 ∧ cos 0.3614983327 ≤ 0.9353679555058947 := oslabi (dvojno h4 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h6 : (0.6616345888804183 : ℝ) ≤ sin 0.7229966654 ∧ sin 0.7229966654 ≤ 0.661634626145426 ∧ (0.7498263597501803 : ℝ) ≤ cos 0.7229966654 ∧ cos 0.7229966654 ≤ 0.7498264181553833 := oslabi (dvojno h5 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨h6.1, h6.2.1⟩
/-- Pomožna trditev: meje za sin 0,7229966655.
pomozno -/
theorem sin_c2 : (0.6616345889553981 : ℝ) ≤ sin 0.7229966655 ∧ sin 0.7229966655 ≤ 0.6616346262204099 := by
  have h0 : (0.0112965826183891 : ℝ) ≤ sin 0.0112968228984375 ∧ sin 0.0112968228984375 ≤ 0.0112965826202291 ∧ (0.9999361908962006 : ℝ) ≤ cos 0.0112968228984375 ∧ cos 0.0112968228984375 ≤ 0.9999361917444511 := oslabi (zacetni 0.0112968228984375 (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h1 : (0.0225917235871524 : ℝ) ≤ sin 0.022593645796875 ∧ sin 0.022593645796875 ≤ 0.0225917236099969 ∧ (0.9997447730851072 : ℝ) ≤ cos 0.022593645796875 ∧ cos 0.022593645796875 ≤ 0.9997447747815416 := oslabi (dvojno h0 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h2 : (0.0451719151424782 : ℝ) ≤ sin 0.04518729159375 ∧ sin 0.04518729159375 ≤ 0.0451719152648064 ∧ (0.9989792253353219 : ℝ) ≤ cos 0.04518729159375 ∧ cos 0.04518729159375 ≤ 0.9989792287283571 := oslabi (dvojno h1 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h3 : (0.0902516095918915 : ℝ) ≤ sin 0.0903745831875 ∧ sin 0.0903745831875 ≤ 0.090251610142838 ∧ (0.9959189907228689 : ℝ) ≤ cos 0.0903745831875 ∧ cos 0.0903745831875 ≤ 0.995918997513064 := oslabi (dvojno h2 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h4 : (0.1797665838717419 : ℝ) ≤ sin 0.180749166375 ∧ sin 0.180749166375 ≤ 0.1797665861947902 ∧ (0.983709282949083 : ℝ) ≤ cos 0.180749166375 ∧ cos 0.180749166375 ≤ 0.9837092965734992 := oslabi (dvojno h3 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h5 : (0.3536761146373548 : ℝ) ≤ sin 0.36149833275 ∧ sin 0.36149833275 ≤ 0.3536761241061928 ∧ (0.9353679278480701 : ℝ) ≤ cos 0.36149833275 ∧ cos 0.36149833275 ≤ 0.9353679554882126 := oslabi (dvojno h4 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h6 : (0.6616345889553981 : ℝ) ≤ sin 0.7229966655 ∧ sin 0.7229966655 ≤ 0.6616346262204099 ∧ (0.7498263596840133 : ℝ) ≤ cos 0.7229966655 ∧ cos 0.7229966655 ≤ 0.7498264180892236 := oslabi (dvojno h5 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨h6.1, h6.2.1⟩
/-- Pomožna trditev: meje za sin 0,8614044372.
pomozno -/
theorem sin_d1 : (0.758758053977548 : ℝ) ≤ sin 0.8614044372 ∧ sin 0.8614044372 ≤ 0.7587581419654311 := by
  have h0 : (0.0134590379532942 : ℝ) ≤ sin 0.01345944433125 ∧ sin 0.01345944433125 ≤ 0.0134590379577114 ∧ (0.9999094216791469 : ℝ) ≤ cos 0.01345944433125 ∧ cos 0.01345944433125 ≤ 0.9999094233884038 := oslabi (zacetni 0.01345944433125 (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h1 : (0.0269156377124721 : ℝ) ≤ sin 0.0269188886625 ∧ sin 0.0269188886625 ≤ 0.0269156377673157 ∧ (0.9996377058599788 : ℝ) ≤ cos 0.0269188886625 ∧ cos 0.0269188886625 ≤ 0.999637709278302 := oslabi (dvojno h0 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h2 : (0.0538117726693078 : ℝ) ≤ sin 0.053837777325 ∧ sin 0.053837777325 ≤ 0.0538117729629681 ∧ (0.9985510914205801 : ℝ) ≤ cos 0.053837777325 ∧ cos 0.053837777325 ≤ 0.998551098257702 := oslabi (dvojno h1 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h3 : (0.1074676086604268 : ℝ) ≤ sin 0.10767555465 ∧ sin 0.10767555465 ≤ 0.1074676099827319 ∧ (0.9942085752678136 : ℝ) ≤ cos 0.10767555465 ∧ cos 0.10767555465 ≤ 0.9942085889538496 := oslabi (dvojno h2 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h4 : (0.2136904361874437 : ℝ) ≤ sin 0.2153511093 ∧ sin 0.2153511093 ≤ 0.2136904417583491 ∧ (0.9769014039406552 : ℝ) ≤ cos 0.2153511093 ∧ cos 0.2153511093 ≤ 0.9769014314384141 := oslabi (dvojno h3 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h5 : (0.4175089742404094 : ℝ) ≤ sin 0.4307022186 ∧ sin 0.4307022186 ≤ 0.4175089968768766 ∧ (0.9086727481223447 : ℝ) ≤ cos 0.4307022186 ∧ cos 0.4307022186 ≤ 0.9086728042284426 := oslabi (dvojno h4 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h6 : (0.758758053977548 : ℝ) ≤ sin 0.8614044372 ∧ sin 0.8614044372 ≤ 0.7587581419654311 ∧ (0.6513724007070783 : ℝ) ≤ cos 0.8614044372 ∧ cos 0.8614044372 ≤ 0.6513725215731028 := oslabi (dvojno h5 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨h6.1, h6.2.1⟩
/-- Pomožna trditev: meje za sin 0,8614044373.
pomozno -/
theorem sin_d2 : (0.7587580540426914 : ℝ) ≤ sin 0.8614044373 ∧ sin 0.8614044373 ≤ 0.7587581420305691 := by
  have h0 : (0.0134590379548566 : ℝ) ≤ sin 0.0134594443328125 ∧ sin 0.0134594443328125 ≤ 0.0134590379592738 ∧ (0.9999094216791259 : ℝ) ≤ cos 0.0134594443328125 ∧ cos 0.0134594443328125 ≤ 0.9999094233883827 := oslabi (zacetni 0.0134594443328125 (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h1 : (0.0269156377155961 : ℝ) ≤ sin 0.026918888665625 ∧ sin 0.026918888665625 ≤ 0.0269156377704397 ∧ (0.9996377058598948 : ℝ) ≤ cos 0.026918888665625 ∧ cos 0.026918888665625 ≤ 0.9996377092782178 := oslabi (dvojno h0 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h2 : (0.053811772675549 : ℝ) ≤ sin 0.05383777733125 ∧ sin 0.05383777733125 ≤ 0.0538117729692093 ∧ (0.998551091420244 : ℝ) ≤ cos 0.05383777733125 ∧ cos 0.05383777733125 ≤ 0.9985510982573655 := oslabi (dvojno h1 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h3 : (0.107467608672855 : ℝ) ≤ sin 0.1076755546625 ∧ sin 0.1076755546625 ≤ 0.10746760999516 ∧ (0.9942085752664707 : ℝ) ≤ cos 0.1076755546625 ∧ cos 0.1076755546625 ≤ 0.9942085889525059 := oslabi (dvojno h2 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h4 : (0.2136904362118675 : ℝ) ≤ sin 0.215351109325 ∧ sin 0.215351109325 ≤ 0.2136904417827725 ∧ (0.9769014039353137 : ℝ) ≤ cos 0.215351109325 ∧ cos 0.215351109325 ≤ 0.976901431433071 := oslabi (dvojno h3 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h5 : (0.4175089742858459 : ℝ) ≤ sin 0.43070221865 ∧ sin 0.43070221865 ≤ 0.4175089969223116 ∧ (0.9086727481014704 : ℝ) ≤ cos 0.43070221865 ∧ cos 0.43070221865 ≤ 0.908672804207565 := oslabi (dvojno h4 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h6 : (0.7587580540426914 : ℝ) ≤ sin 0.8614044373 ∧ sin 0.8614044373 ≤ 0.7587581420305691 ∧ (0.6513724006312034 : ℝ) ≤ cos 0.8614044373 ∧ cos 0.8614044373 ≤ 0.6513725214972207 := oslabi (dvojno h5 (by norm_num) (by norm_num) (by norm_num)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨h6.1, h6.2.1⟩
/-- Pomožna trditev: osnovna perioda je ena sama.
pomozno -/
theorem osnovna_enolicna {f : ℝ → ℝ} {T T' : ℝ} (h : OsnovnaPerioda f T) (h' : OsnovnaPerioda f T') :
    T = T' :=
  le_antisymm (h.2.2 T' h'.1 h'.2.1) (h'.2.2 T h.1 h.2.1)
/-- Ustno vprašanje 2 in Bolj natančno: sin(u + s) = sin u za vsak u natanko takrat, ko je s večkratnik 2π.
trditev: MAT-SS-3/grafi-kotnih-funkcij#sin-premik
besedilo: »Sinus ima pri vsakem argumentu in pri argumentu, povečanem za $bT$, enako vrednost natanko takrat, ko je $bT$ večkratnik osnovne periode $2\pi$.« -/
theorem sin_premik (s : ℝ) : (∀ u, sin (u + s) = sin u) ↔ ∃ k : ℤ, s = k * (2 * π) := by
  constructor
  · intro h
    have := h (π / 2)
    rw [add_comm, sin_add_pi_div_two, sin_pi_div_two] at this
    obtain ⟨n, hn⟩ := (cos_eq_one_iff s).mp this
    exact ⟨n, hn.symm⟩
  · rintro ⟨k, rfl⟩ u; exact sin_add_int_mul_two_pi u k
/-- Pomožna trditev: cos(u + s) = cos u za vsak u natanko takrat, ko je s večkratnik 2π.
pomozno -/
theorem cos_premik (s : ℝ) : (∀ u, cos (u + s) = cos u) ↔ ∃ k : ℤ, s = k * (2 * π) := by
  constructor
  · intro h
    have := h 0
    rw [zero_add, cos_zero] at this
    obtain ⟨n, hn⟩ := (cos_eq_one_iff s).mp this
    exact ⟨n, hn.symm⟩
  · rintro ⟨k, rfl⟩ u; exact cos_add_int_mul_two_pi u k
/-- Pomožna trditev: rešitve tan y = a (kjer cos y ≠ 0) so y = arctan a + kπ.
pomozno -/
theorem resitve_tan (a x : ℝ) : (cos x ≠ 0 ∧ tan x = a) ↔ ∃ k : ℤ, x = arctan a + k * π := by
  have hp := pi_pos
  have ht := arctan_mem_Ioo a
  have hct : 0 < cos (arctan a) := cos_arctan_pos a
  constructor
  · rintro ⟨hc, h⟩
    have e : sin (x - arctan a) = 0 := by
      rw [sin_sub]
      have h' : sin x / cos x = sin (arctan a) / cos (arctan a) := by
        rw [← tan_eq_sin_div_cos, ← tan_eq_sin_div_cos, h, tan_arctan]
      rw [div_eq_div_iff hc hct.ne'] at h'
      linarith
    obtain ⟨n, hn⟩ := sin_eq_zero_iff.mp e
    exact ⟨n, by linarith⟩
  · rintro ⟨k, rfl⟩
    refine ⟨fun h0 => ?_, by rw [tan_add_int_mul_pi, tan_arctan]⟩
    obtain ⟨m, hm⟩ := cos_eq_zero_iff.mp h0
    have a1 : (-1 : ℝ) < 2 * m + 1 - 2 * k := by
      by_contra hc; push Not at hc
      have : (2 * (m : ℝ) + 1 - 2 * k) * π ≤ -π := by nlinarith
      linarith [ht.1]
    have a2 : (2 * m + 1 - 2 * k : ℝ) < 1 := by
      by_contra hc; push Not at hc
      have : π ≤ (2 * (m : ℝ) + 1 - 2 * k) * π := by nlinarith
      linarith [ht.2]
    have b1 : -1 < 2 * m + 1 - 2 * k := by exact_mod_cast a1
    have b2 : 2 * m + 1 - 2 * k < 1 := by exact_mod_cast a2
    omega
/-- Ustno vprašanje 1: tan(u + s) = tan u za vsak u natanko takrat, ko je s večkratnik π.
trditev: MAT-SS-3/grafi-kotnih-funkcij#tan-premik
besedilo: »osnovna perioda pa je $\pi$: po pol obrata zamenjata predznak sinus in kosinus, njun količnik pa ostane enak. Manjša perioda ni mogoča, ker tangens med dvema asimptotama samo narašča.« -/
theorem tan_premik (s : ℝ) : (∀ u, tan (u + s) = tan u) ↔ ∃ k : ℤ, s = k * π := by
  constructor
  · intro h
    have h1 : tan (π / 4 + s) = 1 := by rw [h, tan_pi_div_four]
    have hc : cos (π / 4 + s) ≠ 0 := by
      intro h0; rw [tan_eq_sin_div_cos, h0, div_zero] at h1; norm_num at h1
    obtain ⟨k, hk⟩ := (resitve_tan 1 _).mp ⟨hc, h1⟩
    rw [arctan_one] at hk
    exact ⟨k, by linarith⟩
  · rintro ⟨k, rfl⟩ u; exact tan_add_int_mul_pi u k
/-- Pomožna trditev (splošna): če g(u + s) = g(u) za vsak u velja natanko za s = kP (P > 0), ima
f(x) = A·g(b(x − c)) + d pri A ≠ 0, b ≠ 0 osnovno periodo P/|b|.
pomozno -/
theorem osnovna_splosna {g : ℝ → ℝ} {P : ℝ} (hP : 0 < P) (hg : ∀ s, (∀ u, g (u + s) = g u) ↔ ∃ k : ℤ, s = k * P)
    (A b c d : ℝ) (hA : A ≠ 0) (hb : b ≠ 0) :
    OsnovnaPerioda (fun x => A * g (b * (x - c)) + d) (P / |b|) := by
  have hab : 0 < |b| := abs_pos.mpr hb
  have key : ∀ T, (∀ x, A * g (b * (x + T - c)) + d = A * g (b * (x - c)) + d) ↔ ∃ k : ℤ, b * T = k * P := by
    intro T
    rw [← hg]
    constructor
    · intro h u
      have := h (u / b + c)
      rw [show b * (u / b + c + T - c) = u + b * T by field_simp; ring,
        show b * (u / b + c - c) = u by rw [add_sub_cancel_right]; field_simp] at this
      have := mul_left_cancel₀ hA (add_right_cancel this)
      exact this
    · intro h x
      rw [show b * (x + T - c) = b * (x - c) + b * T by ring, h]
  refine ⟨div_pos hP hab, fun x => ?_, fun S hS hper => ?_⟩
  · have := (key (P / |b|)).mpr ?_
    · exact this x
    rcases lt_or_gt_of_ne hb with h | h
    · exact ⟨-1, by rw [abs_of_neg h]; field_simp; push_cast; ring⟩
    · exact ⟨1, by rw [abs_of_pos h]; field_simp; push_cast; ring⟩
  · obtain ⟨k, hk⟩ := (key S).mp (fun x => hper x)
    have habs : |b| * S = |(k : ℝ)| * P := by
      rw [← abs_of_pos hS, ← abs_mul, hk, abs_mul, abs_of_pos hP]
    have hk0 : k ≠ 0 := by
      rintro rfl
      simp at hk
      rcases hk with h | h
      · exact hb h
      · linarith
    have hk1 : (1 : ℝ) ≤ |(k : ℝ)| := by
      rw [← Int.cast_abs]; exact_mod_cast Int.one_le_abs hk0
    rw [div_le_iff₀ hab]
    nlinarith
/-- Pomožna trditev (splošna): za A ≠ 0, b ≠ 0 in g z vrednostmi natanko [−1, 1] ima
f(x) = A·g(b(x − c)) + d zalogo vrednosti [d − |A|, d + |A|].
pomozno -/
theorem zaloga_splosna {g : ℝ → ℝ} (hg1 : ∀ u, g u ∈ Icc (-1 : ℝ) 1) (hg2 : ∀ v ∈ Icc (-1 : ℝ) 1, ∃ u, g u = v)
    (A b c d : ℝ) (hA : A ≠ 0) (hb : b ≠ 0) :
    (∀ x, A * g (b * (x - c)) + d ∈ Icc (d - |A|) (d + |A|)) ∧
    ∀ y ∈ Icc (d - |A|) (d + |A|), ∃ x, A * g (b * (x - c)) + d = y := by
  have haA : 0 < |A| := abs_pos.mpr hA
  refine ⟨fun x => ?_, fun y hy => ?_⟩
  · have h1 := hg1 (b * (x - c))
    have : |A * g (b * (x - c))| ≤ |A| := by
      rw [abs_mul]; nlinarith [abs_le.mpr ⟨h1.1, h1.2⟩, abs_nonneg (g (b * (x - c)))]
    rw [abs_le] at this
    exact ⟨by linarith, by linarith⟩
  · have hv : (y - d) / A ∈ Icc (-1 : ℝ) 1 := by
      have : |(y - d) / A| ≤ 1 := by
        rw [abs_div, div_le_one haA, abs_le]; exact ⟨by linarith [hy.1], by linarith [hy.2]⟩
      exact abs_le.mp this
    obtain ⟨u, hu⟩ := hg2 _ hv
    refine ⟨u / b + c, ?_⟩
    rw [show b * (u / b + c - c) = u by rw [add_sub_cancel_right]; field_simp, hu]; field_simp; ring
/-- Pomožna trditev: sin in cos imata vrednosti natanko [−1, 1].
pomozno -/
theorem sin_cos_zaloga : (∀ u, sin u ∈ Icc (-1 : ℝ) 1) ∧ (∀ v ∈ Icc (-1 : ℝ) 1, ∃ u, sin u = v) ∧
    (∀ u, cos u ∈ Icc (-1 : ℝ) 1) ∧ (∀ v ∈ Icc (-1 : ℝ) 1, ∃ u, cos u = v) :=
  ⟨fun u => ⟨neg_one_le_sin u, sin_le_one u⟩, fun v hv => ⟨arcsin v, sin_arcsin hv.1 hv.2⟩,
    fun u => ⟨neg_one_le_cos u, cos_le_one u⟩, fun v hv => ⟨arccos v, cos_arccos hv.1 hv.2⟩⟩

/-! ## Razlaga -/

/-- Razlaga 8, Povzetek in Ustno vprašanje 3 (splošna sinusna funkcija): f(x) = A sin(b(x − c)) + d (A ≠ 0,
b ≠ 0) ima osnovno periodo 2π/|b| in zalogo vrednosti [d − |A|, d + |A|] (največja vrednost d + |A|,
najmanjša d − |A|).
trditev: MAT-SS-3/grafi-kotnih-funkcij#splosna-sinus
besedilo: »$f(x) = A\sin\big(b(x - c)\big) + d$: amplituda $|A|$, $T = \dfrac{2\pi}{|b|}$, $Z_f = [d - |A|,\ d + |A|]$« -/
theorem splosna_sinus (A b c d : ℝ) (hA : A ≠ 0) (hb : b ≠ 0) :
    OsnovnaPerioda (fun x => A * sin (b * (x - c)) + d) (2 * π / |b|) ∧
    (∀ x, A * sin (b * (x - c)) + d ∈ Icc (d - |A|) (d + |A|)) ∧
    ∀ y ∈ Icc (d - |A|) (d + |A|), ∃ x, A * sin (b * (x - c)) + d = y :=
  ⟨osnovna_splosna (by positivity) sin_premik A b c d hA hb,
    zaloga_splosna sin_cos_zaloga.1 sin_cos_zaloga.2.1 A b c d hA hb⟩
/-- Razlaga 8 (kosinus): f(x) = A cos(b(x − c)) + d (A ≠ 0, b ≠ 0) ima osnovno periodo 2π/|b| in zalogo
vrednosti [d − |A|, d + |A|].
trditev: MAT-SS-3/grafi-kotnih-funkcij#splosna-kosinus
besedilo: »Enako velja za kosinus: $f(x) = A\cos\big(b(x - c)\big) + d$ ima amplitudo $|A|$, periodo $\frac{2\pi}{|b|}$ in enaka premika.« -/
theorem splosna_kosinus (A b c d : ℝ) (hA : A ≠ 0) (hb : b ≠ 0) :
    OsnovnaPerioda (fun x => A * cos (b * (x - c)) + d) (2 * π / |b|) ∧
    (∀ x, A * cos (b * (x - c)) + d ∈ Icc (d - |A|) (d + |A|)) ∧
    ∀ y ∈ Icc (d - |A|) (d + |A|), ∃ x, A * cos (b * (x - c)) + d = y :=
  ⟨osnovna_splosna (by positivity) cos_premik A b c d hA hb,
    zaloga_splosna sin_cos_zaloga.2.2.1 sin_cos_zaloga.2.2.2 A b c d hA hb⟩
/-- Predpostavke trditve `splosna_kosinus` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := have w : (1 : ℝ) ≠ 0 := one_ne_zero; splosna_kosinus (hA := w) (hb := w)
/-- Predpostavke trditve `splosna_sinus` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := have w : (1 : ℝ) ≠ 0 := one_ne_zero; splosna_sinus (hA := w) (hb := w)
/-- Graf funkcije f: množica točk (x, f(x)). -/
def graf (f : ℝ → ℝ) : Set (ℝ × ℝ) := {p | p.2 = f p.1}
/-- Preslikava ravnine: razteg s k v smeri osi x in z l v smeri osi y, nato premik za c v desno in za d navzgor.
`slika 1 1 c d` je premik, `slika 1 (-1) 0 0` zrcaljenje čez os x, `slika (-1) 1 0 0` čez os y. -/
def slika (k l c d : ℝ) (p : ℝ × ℝ) : ℝ × ℝ := (k * p.1 + c, l * p.2 + d)
/-- f niha okoli srednje črte y = d z amplitudo a: največja vrednost je d + a, najmanjša d − a. -/
def Niha (f : ℝ → ℝ) (d a : ℝ) : Prop := IsGreatest (range f) (d + a) ∧ IsLeast (range f) (d - a)
/-- Pomožna trditev: če je g(kx + c) = l·f(x) + d za vsak x (k ≠ 0), je graf g slika grafa f.
pomozno -/
theorem slika_je {f g : ℝ → ℝ} (k l c d : ℝ) (hk : k ≠ 0) (h : ∀ x, g (k * x + c) = l * f x + d) :
    slika k l c d '' graf f = graf g := by
  ext ⟨x, y⟩
  constructor
  · rintro ⟨⟨a, b⟩, hab, he⟩
    have hab : b = f a := hab
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
    show l * b + d = g (k * a + c); rw [h, hab]
  · intro hy
    have hy : y = g x := hy
    have e : k * ((x - c) / k) + c = x := by field_simp; ring
    exact ⟨((x - c) / k, f ((x - c) / k)), rfl, Prod.ext e (by show l * f ((x - c) / k) + d = y; rw [← h, e, hy])⟩
/-- Pomožna trditev: osnovna perioda T, nihanje okoli y = d z amplitudo a in zaloga vrednosti za vsak zapis
g(x) = A sin(b(x − c)) + d, pri katerem je 2π/|b| = T in |A| = a.
pomozno -/
theorem val_s {g : ℝ → ℝ} (A b c d T a : ℝ) (hA : A ≠ 0) (hb : b ≠ 0) (hg : ∀ x, g x = A * sin (b * (x - c)) + d)
    (hT : 2 * π / |b| = T) (ha : |A| = a) : OsnovnaPerioda g T ∧ Niha g d a ∧ range g = Icc (d - a) (d + a) := by
  obtain ⟨h0, h1, h2⟩ := splosna_sinus A b c d hA hb
  rw [← funext hg, hT] at h0
  simp only [← hg, ha] at h1 h2
  have a0 : 0 ≤ a := ha ▸ abs_nonneg A
  refine ⟨h0, ⟨⟨h2 _ ⟨by linarith, le_rfl⟩, ?_⟩, ⟨h2 _ ⟨le_rfl, by linarith⟩, ?_⟩⟩, Subset.antisymm ?_ h2⟩ <;>
    rintro _ ⟨x, rfl⟩
  exacts [(h1 x).2, (h1 x).1, h1 x]
/-- Pomožna trditev: isto kot `val_s` za kosinus.
pomozno -/
theorem val_k {g : ℝ → ℝ} (A b c d T a : ℝ) (hA : A ≠ 0) (hb : b ≠ 0) (hg : ∀ x, g x = A * cos (b * (x - c)) + d)
    (hT : 2 * π / |b| = T) (ha : |A| = a) : OsnovnaPerioda g T ∧ Niha g d a ∧ range g = Icc (d - a) (d + a) := by
  refine val_s A b (c - π / 2 / b) d T a hA hb (fun x => ?_) hT ha
  rw [hg, ← sin_add_pi_div_two]; congr 3; field_simp; ring
/-- Pomožna trditev: funkcija z osnovno periodo T ima osnovno periodo S natanko tedaj, ko je S = T.
pomozno -/
theorem perioda_iff {f : ℝ → ℝ} {T : ℝ} (h : OsnovnaPerioda f T) (S : ℝ) : OsnovnaPerioda f S ↔ S = T :=
  ⟨fun h' => osnovna_enolicna h' h, fun e => e ▸ h⟩
/-- Pomožna trditev: srednja črta in amplituda sta enolično določeni.
pomozno -/
theorem niha_iff {f : ℝ → ℝ} {d a : ℝ} (h : Niha f d a) (d' a' : ℝ) : Niha f d' a' ↔ d = d' ∧ a = a' := by
  constructor
  · intro h'
    have h1 := h.1.unique h'.1; have h2 := h.2.unique h'.2
    constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; exact h
/-- Pomožna trditev: največja vrednost M in najmanjša m pomenita srednjo črto (M + m)/2 in amplitudo (M − m)/2.
pomozno -/
theorem skrajni_iff (f : ℝ → ℝ) (M m : ℝ) :
    (IsGreatest (range f) M ∧ IsLeast (range f) m) ↔ Niha f ((M + m) / 2) ((M - m) / 2) := by
  unfold Niha
  rw [show (M + m) / 2 + (M - m) / 2 = M by ring, show (M + m) / 2 - (M - m) / 2 = m by ring]
/-- Pomožna trditev: za A > 0, b > 0 ima f(x) = A sin(b(x − c)) + d največjo vrednost M, najmanjšo m in osnovno
periodo T natanko tedaj, ko je A = (M − m)/2, d = (M + m)/2 in b = 2π/T.
pomozno -/
theorem parametri (A b c d M m T : ℝ) (hA : 0 < A) (hb : 0 < b) :
    (IsGreatest (range fun x => A * sin (b * (x - c)) + d) M ∧ IsLeast (range fun x => A * sin (b * (x - c)) + d) m ∧
      OsnovnaPerioda (fun x => A * sin (b * (x - c)) + d) T) ↔
      (A = (M - m) / 2 ∧ d = (M + m) / 2 ∧ b = 2 * π / T) := by
  have hp := pi_pos
  obtain ⟨h1, h2, -⟩ := val_s A b c d (2 * π / b) A hA.ne' hb.ne' (fun _ => rfl) (by rw [abs_of_pos hb]) (abs_of_pos hA)
  rw [← and_assoc, skrajni_iff, niha_iff h2, perioda_iff h1]
  constructor
  · rintro ⟨⟨h3, h4⟩, rfl⟩; exact ⟨h4, h3, by field_simp⟩
  · rintro ⟨h4, h3, h5⟩
    have hT : T ≠ 0 := by rintro rfl; rw [div_zero] at h5; exact hb.ne' h5
    exact ⟨⟨h3, h4⟩, by rw [h5]; field_simp⟩
/-- Pomožna trditev: celo število k z n − 1 < k < n + 1 je n.
pomozno -/
theorem celo {k n : ℤ} (h1 : (n : ℝ) - 1 < k) (h2 : (k : ℝ) < n + 1) : k = n := by
  have a : n - 1 < k := by exact_mod_cast h1
  have b : k < n + 1 := by exact_mod_cast h2
  omega
/-- Razlaga 3, Povzetek in Ustno vprašanje 1: tan(bx) (b ≠ 0) ima osnovno periodo π/|b|; pri b = 1 je to π.
trditev: MAT-SS-3/grafi-kotnih-funkcij#tangens-perioda
besedilo: »$\tan(bx)$ ima osnovno periodo $\frac{\pi}{|b|}$.« -/
theorem tangens_perioda (b : ℝ) (hb : b ≠ 0) : OsnovnaPerioda (fun x => tan (b * x)) (π / |b|) := by
  have := osnovna_splosna pi_pos tan_premik 1 b 0 0 one_ne_zero hb
  simpa using this
/-- Predpostavke trditve `tangens_perioda` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := have w : (1 : ℝ) ≠ 0 := one_ne_zero; tangens_perioda (hb := w)
/-- Razlaga 2 in Ustno vprašanje 1: sin in cos imata osnovno periodo 2π, tan pa π; 4π je tudi perioda
sinusa, a ni osnovna (2π < 4π).
trditev: MAT-SS-3/grafi-kotnih-funkcij#osnovne-periode
besedilo: »Sinus in kosinus imata osnovno periodo $2\pi$, ker se točka na enotski krožnici po polnem obratu vrne na isto mesto. Tangens ima osnovno periodo $\pi$, ker po pol obrata sinus in kosinus oba zamenjata predznak, njun količnik pa ostane enak.« -/
theorem osnovne_periode : OsnovnaPerioda sin (2 * π) ∧ OsnovnaPerioda cos (2 * π) ∧ OsnovnaPerioda tan π ∧
    (∀ x, sin (x + 4 * π) = sin x) ∧ 2 * π < 4 * π := by
  have hp := pi_pos
  have a := (splosna_sinus 1 1 0 0 one_ne_zero one_ne_zero).1
  have b := (splosna_kosinus 1 1 0 0 one_ne_zero one_ne_zero).1
  have c := tangens_perioda 1 one_ne_zero
  simp only [one_mul, sub_zero, add_zero, abs_one, div_one] at a b c
  refine ⟨a, b, c, fun x => (sin_premik (4 * π)).mpr ⟨2, by push_cast; ring⟩ x, by linarith⟩
/-- Razlaga 1 (tabela): sin in cos pri 0, π/2, π, 3π/2, 2π; sin(3π/4) = sin(π/4) = √2/2 ≈ 0,71.
trditev: MAT-SS-3/grafi-kotnih-funkcij#tabela
besedilo: »| $0$ | $0$ | $1$ | | $\frac{\pi}{2}$ | $1$ | $0$ | | $\pi$ | $0$ | $-1$ | | $\frac{3\pi}{2}$ | $-1$ | $0$ | | $2\pi$ | $0$ | $1$ |« -/
theorem tabela : (sin 0 = 0 ∧ cos 0 = 1) ∧ (sin (π / 2) = 1 ∧ cos (π / 2) = 0) ∧ (sin π = 0 ∧ cos π = -1) ∧
    (sin (3 * π / 2) = -1 ∧ cos (3 * π / 2) = 0) ∧ (sin (2 * π) = 0 ∧ cos (2 * π) = 1) ∧
    sin (3 * π / 4) = √2 / 2 ∧ sin (π / 4) = sin (3 * π / 4) ∧ (0.705 : ℝ) < √2 / 2 ∧ √2 / 2 < 0.715 := by
  have e : sin (3 * π / 4) = √2 / 2 := by
    rw [show 3 * π / 4 = π - π / 4 by ring, sin_pi_sub, sin_pi_div_four]
  have k1 : (1.41 : ℝ) < √2 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have k2 : √2 < (1.43 : ℝ) := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  refine ⟨⟨sin_zero, cos_zero⟩, ⟨sin_pi_div_two, cos_pi_div_two⟩, ⟨sin_pi, cos_pi⟩, ?_, ⟨sin_two_pi, cos_two_pi⟩,
    e, by rw [e, sin_pi_div_four], by linarith, by linarith⟩
  rw [show 3 * π / 2 = π / 2 + π by ring, sin_add_pi, cos_add_pi, sin_pi_div_two, cos_pi_div_two]; norm_num
/-- Razlaga 1, slika: sin(3π/4) = √2/2 ≈ 0,71; na [0, 2π] je graf enako visoko natanko pri π/4 in 3π/4.
trditev: MAT-SS-3/grafi-kotnih-funkcij#slika-tocka-p
besedilo: »Njena višina $\sin\frac{3\pi}{4} \approx 0{,}71$ je hkrati višina grafa nad $\frac{3\pi}{4}$. Črtkana črta seka graf dvakrat: enako visoko je $P$ tudi pri kotu $\frac{\pi}{4}$.« -/
theorem slika_tocka_p : sin (3 * π / 4) = √2 / 2 ∧ |sin (3 * π / 4) - 0.71| < 0.005 ∧
    (3 * π / 4, sin (3 * π / 4)) ∈ graf sin ∧
    {x ∈ Icc 0 (2 * π) | sin x = sin (3 * π / 4)} = {π / 4, 3 * π / 4} := by
  have hp := pi_pos
  obtain ⟨-, -, -, -, -, e, e2, l, u⟩ := tabela
  refine ⟨e, by rw [e, abs_lt]; constructor <;> linarith, rfl, ?_⟩
  ext x; simp only [mem_sep_iff, mem_insert_iff, mem_singleton_iff]
  constructor
  · rintro ⟨hx, h⟩
    obtain ⟨k, hk | hk⟩ := sin_eq_sin_iff.mp h
    · have := celo (k := k) (n := 0) (by push_cast; nlinarith [hx.1, hx.2]) (by push_cast; nlinarith [hx.1, hx.2])
      subst this; right; push_cast at hk; linarith
    · have := celo (k := k) (n := 0) (by push_cast; nlinarith [hx.1, hx.2]) (by push_cast; nlinarith [hx.1, hx.2])
      subst this; left; push_cast at hk; linarith
  · rintro (rfl | rfl)
    exacts [⟨⟨by positivity, by linarith⟩, e2⟩, ⟨⟨by positivity, by linarith⟩, rfl⟩]
/-- Razlaga 1, Preveri: na [0, 2π] je sin x najmanjši (−1) natanko pri x = 3π/2.
trditev: MAT-SS-3/grafi-kotnih-funkcij#min-sin
besedilo: »pri $\frac{3\pi}{2}$, kjer je $\sin x = -1$.« -/
theorem min_sin (x : ℝ) (h0 : 0 ≤ x) (h1 : x ≤ 2 * π) : sin x = -1 ↔ x = 3 * π / 2 := by
  have hp := pi_pos
  constructor
  · intro h
    obtain ⟨k, hk⟩ := sin_eq_neg_one_iff.mp h
    have a : (-1 : ℝ) < k := by nlinarith
    have b : (k : ℝ) < 2 := by nlinarith
    have : k = 1 := by
      have a' : -1 < k := by exact_mod_cast a
      have b' : k < 2 := by exact_mod_cast b
      have : k ≠ 0 := by
        rintro rfl; simp at hk; linarith
      omega
    subst this; push_cast at hk; linarith
  · rintro rfl; exact tabela.2.2.2.1.1
/-- Predpostavke trditve `min_sin` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := have w : (0 : ℝ) ≤ 3 * π / 2 ∧ 3 * π / 2 ≤ 2 * π := (by have := pi_pos; constructor <;> linarith); min_sin (h0 := w.1) (h1 := w.2)
/-- Razlaga 3 (tabela ničel in skrajnih vrednosti, Povzetek): sin x = 0 ⇔ x = kπ, cos x = 0 ⇔ x = π/2 + kπ,
sin x = 1 ⇔ x = π/2 + 2kπ, cos x = 1 ⇔ x = 2kπ, sin x = −1 ⇔ x = 3π/2 + 2kπ, cos x = −1 ⇔ x = π + 2kπ.
trditev: MAT-SS-3/grafi-kotnih-funkcij#nicle-vrhovi
besedilo: »| $y = 0$ | $k\pi$ | $\frac{\pi}{2} + k\pi$ | | $y = 1$ | $\frac{\pi}{2} + 2k\pi$ | $2k\pi$ | | $y = -1$ | $\frac{3\pi}{2} + 2k\pi$ | $\pi + 2k\pi$ |« -/
theorem nicle_vrhovi (x : ℝ) :
    (sin x = 0 ↔ ∃ k : ℤ, x = k * π) ∧ (cos x = 0 ↔ ∃ k : ℤ, x = π / 2 + k * π) ∧
    (sin x = 1 ↔ ∃ k : ℤ, x = π / 2 + 2 * k * π) ∧ (cos x = 1 ↔ ∃ k : ℤ, x = 2 * k * π) ∧
    (sin x = -1 ↔ ∃ k : ℤ, x = 3 * π / 2 + 2 * k * π) ∧ (cos x = -1 ↔ ∃ k : ℤ, x = π + 2 * k * π) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [sin_eq_zero_iff]; exact ⟨fun ⟨k, h⟩ => ⟨k, h.symm⟩, fun ⟨k, h⟩ => ⟨k, h.symm⟩⟩
  · rw [cos_eq_zero_iff]
    exact ⟨fun ⟨k, h⟩ => ⟨k, by rw [h]; ring⟩, fun ⟨k, h⟩ => ⟨k, by rw [h]; ring⟩⟩
  · rw [sin_eq_one_iff]
    exact ⟨fun ⟨k, h⟩ => ⟨k, by rw [← h]; ring⟩, fun ⟨k, h⟩ => ⟨k, by rw [h]; ring⟩⟩
  · rw [cos_eq_one_iff]
    exact ⟨fun ⟨k, h⟩ => ⟨k, by rw [← h]; ring⟩, fun ⟨k, h⟩ => ⟨k, by rw [h]; ring⟩⟩
  · rw [sin_eq_neg_one_iff]
    exact ⟨fun ⟨k, h⟩ => ⟨k - 1, by rw [← h]; push_cast; ring⟩,
      fun ⟨k, h⟩ => ⟨k + 1, by rw [h]; push_cast; ring⟩⟩
  · rw [cos_eq_neg_one_iff]
    exact ⟨fun ⟨k, h⟩ => ⟨k, by rw [← h]; ring⟩, fun ⟨k, h⟩ => ⟨k, by rw [h]; ring⟩⟩
/-- Razlaga 2: 2π je osnovna perioda sinusa in kosinusa; v enem obratu [0, 2π) je sin x = 1 samo pri π/2.
trditev: MAT-SS-3/grafi-kotnih-funkcij#perioda-obrat
besedilo: »Za sinus in kosinus je osnovna perioda $2\pi$, ker je to en poln obrat. Manjša ne more biti: vrednost $1$ doseže sinus v enem obratu samo enkrat, pri $\frac{\pi}{2}$.« -/
theorem perioda_obrat : OsnovnaPerioda sin (2 * π) ∧ OsnovnaPerioda cos (2 * π) ∧
    {x ∈ Ico 0 (2 * π) | sin x = 1} = {π / 2} := by
  have hp := pi_pos
  refine ⟨osnovne_periode.1, osnovne_periode.2.1, ?_⟩
  ext x; simp only [mem_sep_iff, mem_singleton_iff]
  constructor
  · rintro ⟨hx, h⟩
    obtain ⟨k, hk⟩ := (nicle_vrhovi x).2.2.1.mp h
    have := celo (k := k) (n := 0) (by push_cast; nlinarith [hx.1, hx.2]) (by push_cast; nlinarith [hx.1, hx.2])
    subst this; push_cast at hk; linarith
  · rintro rfl; exact ⟨⟨by positivity, by linarith⟩, sin_pi_div_two⟩
/-- Razlaga 3, tabela, vrstica y = 0: sin x = 0 ⇔ x = kπ, cos x = 0 ⇔ x = π/2 + kπ.
trditev: MAT-SS-3/grafi-kotnih-funkcij#tabela-nic
besedilo: »| $y = 0$ | $k\pi$ | $\frac{\pi}{2} + k\pi$ |« -/
theorem tabela_nic (x : ℝ) : (sin x = 0 ↔ ∃ k : ℤ, x = k * π) ∧ (cos x = 0 ↔ ∃ k : ℤ, x = π / 2 + k * π) :=
  ⟨(nicle_vrhovi x).1, (nicle_vrhovi x).2.1⟩
/-- Razlaga 3, tabela, vrstica y = 1: sin x = 1 ⇔ x = π/2 + 2kπ, cos x = 1 ⇔ x = 2kπ.
trditev: MAT-SS-3/grafi-kotnih-funkcij#tabela-ena
besedilo: »| $y = 1$ | $\frac{\pi}{2} + 2k\pi$ | $2k\pi$ |« -/
theorem tabela_ena (x : ℝ) :
    (sin x = 1 ↔ ∃ k : ℤ, x = π / 2 + 2 * k * π) ∧ (cos x = 1 ↔ ∃ k : ℤ, x = 2 * k * π) :=
  ⟨(nicle_vrhovi x).2.2.1, (nicle_vrhovi x).2.2.2.1⟩
/-- Razlaga 3, tabela, vrstica y = −1: sin x = −1 ⇔ x = 3π/2 + 2kπ, cos x = −1 ⇔ x = π + 2kπ.
trditev: MAT-SS-3/grafi-kotnih-funkcij#tabela-minus-ena
besedilo: »| $y = -1$ | $\frac{3\pi}{2} + 2k\pi$ | $\pi + 2k\pi$ |« -/
theorem tabela_minus_ena (x : ℝ) :
    (sin x = -1 ↔ ∃ k : ℤ, x = 3 * π / 2 + 2 * k * π) ∧ (cos x = -1 ↔ ∃ k : ℤ, x = π + 2 * k * π) :=
  (nicle_vrhovi x).2.2.2.2
/-- Razlaga 3 in Preveri se 1: graf kosinusa je graf sinusa, premaknjen za π/2 v levo (cos x = sin(x + π/2));
sinus je lih, kosinus sod.
trditev: MAT-SS-3/grafi-kotnih-funkcij#sin-cos-zveza
besedilo: »Graf kosinusa ima enako obliko kot graf sinusa, le premaknjen je za $\frac{\pi}{2}$ v levo: vrh ima pri $0$, sinus pa šele pri $\frac{\pi}{2}$. Slika pokaže še simetriji. Graf sinusa je simetričen glede na izhodišče, $\sin(-x) = -\sin x$ (**liha** funkcija). Graf kosinusa je simetričen glede na os $y$, $\cos(-x) = \cos x$ (**soda** funkcija).« -/
theorem sin_cos_zveza (x : ℝ) : cos x = sin (x + π / 2) ∧ sin (-x) = -sin x ∧ cos (-x) = cos x :=
  ⟨(sin_add_pi_div_two x).symm, sin_neg x, cos_neg x⟩
/-- Razlaga 3, simetriji: graf sinusa se s (x, y) ↦ (−x, −y) preslika vase, graf kosinusa z (x, y) ↦ (−x, y).
trditev: MAT-SS-3/grafi-kotnih-funkcij#simetriji
besedilo: »Graf sinusa je simetričen glede na izhodišče, $\sin(-x) = -\sin x$ (**liha** funkcija).« -/
theorem simetriji : (∀ x, sin (-x) = -sin x) ∧ slika (-1) (-1) 0 0 '' graf sin = graf sin ∧
    (∀ x, cos (-x) = cos x) ∧ slika (-1) 1 0 0 '' graf cos = graf cos :=
  ⟨sin_neg, slika_je _ _ _ _ (by norm_num) fun x => by rw [show -1 * x + 0 = -x by ring, sin_neg]; ring,
    cos_neg, slika_je _ _ _ _ (by norm_num) fun x => by rw [show -1 * x + 0 = -x by ring, cos_neg]; ring⟩
/-- Razlaga 3 (tangens): tangens ni definiran (cos x = 0) natanko pri x = π/2 + kπ; ničle (kjer je definiran)
ima natanko pri kπ; zaloga vrednosti so vsa realna števila; na (−π/2, π/2) narašča; ob x → π/2 z leve gre proti
+∞, ob x → −π/2 z desne proti −∞ (navpični asimptoti); tan(π/4) = 1.
trditev: MAT-SS-3/grafi-kotnih-funkcij#tangens
besedilo: »Tangens ni definiran tam, kjer je $\cos x = 0$, torej pri $x = \frac{\pi}{2} + k\pi$. V teh točkah, **polih**, je imenovalec ulomka $\frac{\sin x}{\cos x}$ enak $0$. Tam ima graf **navpične asimptote**: premice, ki se jim graf vse bolj približuje, a jih ne doseže. Ničle ima pri $k\pi$, kjer je $\sin x = 0$. Zaloga vrednosti tangensa so vsa realna števila« -/
theorem tangens :
    (∀ x, cos x = 0 ↔ ∃ k : ℤ, x = π / 2 + k * π) ∧
    (∀ x, (cos x ≠ 0 ∧ tan x = 0) ↔ ∃ k : ℤ, x = k * π) ∧ (∀ y, ∃ x, tan x = y) ∧
    StrictMonoOn tan (Ioo (-(π / 2)) (π / 2)) ∧ Tendsto tan (𝓝[<] (π / 2)) atTop ∧
    Tendsto tan (𝓝[>] (-(π / 2))) atBot ∧ tan (π / 4) = 1 := by
  refine ⟨fun x => (nicle_vrhovi x).2.1, fun x => ?_, fun y => ⟨arctan y, tan_arctan y⟩, strictMonoOn_tan,
    tendsto_tan_pi_div_two, tendsto_tan_neg_pi_div_two, tan_pi_div_four⟩
  rw [resitve_tan, arctan_zero]; simp only [zero_add]
/-- Razlaga 3, Preveri: osnovna perioda y = tan 2x je π/2.
trditev: MAT-SS-3/grafi-kotnih-funkcij#odgovor-tan2x
besedilo: »*Odgovor:* $\frac{\pi}{2}$.« -/
theorem odgovor_tan2x (T : ℝ) : OsnovnaPerioda (fun x => tan (2 * x)) T ↔ T = π / 2 :=
  perioda_iff (by simpa using tangens_perioda 2 two_ne_zero) T
/-- Razlaga 3 (kotangens): cot x = cos x/sin x ima pole pri kπ (sin x = 0), cot(x + π) = cot x in na veji
(0, π) pada.
trditev: MAT-SS-3/grafi-kotnih-funkcij#kotangens
besedilo: »Kotangens $\cot x = \frac{\cos x}{\sin x}$ ima pole pri $k\pi$, periodo $\pi$ in na vsaki veji pada.« -/
theorem kotangens : (∀ x, cot x = cos x / sin x) ∧ (∀ x, sin x = 0 ↔ ∃ k : ℤ, x = k * π) ∧
    (∀ x, cot (x + π) = cot x) ∧ StrictAntiOn cot (Ioo 0 π) := by
  refine ⟨cot_eq_cos_div_sin, fun x => (nicle_vrhovi x).1, fun x => ?_, fun a ha b hb hab => ?_⟩
  · rw [cot_eq_cos_div_sin, cot_eq_cos_div_sin, sin_add_pi, cos_add_pi, neg_div_neg_eq]
  · rw [cot_eq_cos_div_sin, cot_eq_cos_div_sin]
    have sa := sin_pos_of_pos_of_lt_pi ha.1 ha.2
    have sb := sin_pos_of_pos_of_lt_pi hb.1 hb.2
    have sd : 0 < sin (b - a) := sin_pos_of_pos_of_lt_pi (by linarith) (by linarith [ha.1, hb.2])
    rw [sin_sub] at sd
    rw [div_lt_div_iff₀ sb sa]
    linarith
/-- Razlaga 3 (kotangens): v Leanu je cot x = tan(π/2 − x) za vsak x (tudi v polih, kjer sta obe 0).
pomozno -/
theorem cot_tan (x : ℝ) : cot x = tan (π / 2 - x) := by
  rw [cot_eq_cos_div_sin, tan_eq_sin_div_cos, sin_pi_div_two_sub, cos_pi_div_two_sub]
/-- Razlaga 3 (kotangens): osnovna perioda kotangensa je π.
trditev: MAT-SS-3/grafi-kotnih-funkcij#kotangens-perioda
besedilo: »Kotangens $\cot x = \frac{\cos x}{\sin x}$ ima pole pri $k\pi$, periodo $\pi$ in na vsaki veji pada.« -/
theorem kotangens_perioda : OsnovnaPerioda cot π := by
  have ht := osnovne_periode.2.2.1
  refine ⟨pi_pos, fun x => by rw [cot_tan, cot_tan, show π / 2 - (x + π) = π / 2 - x - π by ring,
    ← (tan_premik π).mpr ⟨1, by simp⟩ (π / 2 - x - π)]; ring_nf, fun S hS h => ht.2.2 S hS ?_⟩
  intro y
  have := h (π / 2 - y - S)
  rw [cot_tan, cot_tan, show π / 2 - (π / 2 - y - S + S) = y by ring,
    show π / 2 - (π / 2 - y - S) = y + S by ring] at this
  exact this.symm
/-- Razlaga 3, Premisli: sin 4 < 0, ker je π ≈ 3,14 < 4 < 3π/2 ≈ 4,71.
trditev: MAT-SS-3/grafi-kotnih-funkcij#sin4
besedilo: »Negativen. Velja $\pi \approx 3{,}14 < 4 < \frac{3\pi}{2} \approx 4{,}71$, na tem delu pa je graf sinusa pod osjo $x$ (padajoč proti $-1$).« -/
theorem sin4 : π < 4 ∧ 4 < 3 * π / 2 ∧ sin 4 < 0 := by
  have p1 := pi_gt_d6; have p2 := pi_lt_d6
  refine ⟨by linarith, by linarith, ?_⟩
  have := sin_neg_of_neg_of_neg_pi_lt (x := 4 - 2 * π) (by linarith) (by linarith)
  rwa [sin_sub_two_pi] at this
/-- Razlaga 3–5 in Preveri se 1, 5: osnovne periode tan 2x = π/2 (ne π), sin 2x = π (ne 4π, ki je le perioda),
sin(x/3) = 6π, sin(x/2) = 4π, 3 sin x = 2π; vrstni red π/2 < π < 2π < 4π.
trditev: MAT-SS-3/grafi-kotnih-funkcij#periode
besedilo: »Pravilno: $T = \frac{2\pi}{|b|}$, pri $\sin 2x$ je $T = \pi$.« -/
theorem periode :
    OsnovnaPerioda (fun x => tan (2 * x)) (π / 2) ∧ OsnovnaPerioda (fun x => sin (2 * x)) π ∧
    OsnovnaPerioda (fun x => sin (x / 3)) (6 * π) ∧ OsnovnaPerioda (fun x => sin (x / 2)) (4 * π) ∧
    OsnovnaPerioda (fun x => 3 * sin x) (2 * π) ∧ (∀ x, sin (2 * (x + 4 * π)) = sin (2 * x)) ∧
    π / 2 < π ∧ π < 2 * π ∧ 2 * π < 4 * π := by
  have hp := pi_pos
  have t := tangens_perioda 2 two_ne_zero
  have s2 := (splosna_sinus 1 2 0 0 one_ne_zero two_ne_zero).1
  have s3 := (splosna_sinus 1 (1 / 3) 0 0 one_ne_zero (by norm_num)).1
  have s4 := (splosna_sinus 1 (1 / 2) 0 0 one_ne_zero (by norm_num)).1
  have s5 := (splosna_sinus 3 1 0 0 (by norm_num) one_ne_zero).1
  simp only [one_mul, sub_zero, add_zero, abs_one, div_one, abs_two] at t s2 s3 s4 s5
  rw [show |(1 / 3 : ℝ)| = 1 / 3 by norm_num] at s3
  rw [show |(1 / 2 : ℝ)| = 1 / 2 by norm_num] at s4
  rw [show 2 * π / 2 = π by ring] at s2
  rw [show 2 * π / (1 / 3) = 6 * π by ring] at s3
  rw [show 2 * π / (1 / 2) = 4 * π by ring] at s4
  refine ⟨t, s2, ?_, ?_, s5, fun x => ?_, by linarith, by linarith, by linarith⟩
  · simpa [div_eq_inv_mul, mul_comm] using s3
  · simpa [div_eq_inv_mul, mul_comm] using s4
  · rw [show 2 * (x + 4 * π) = 2 * x + (4 : ℤ) * (2 * π) by push_cast; ring, sin_add_int_mul_two_pi]
/-- Razlaga 4, 5, Napoved in Pogoste napake: y = 2 sin x ima zalogo [−2, 2] in periodo 2π; y = sin 2x ima
zalogo [−1, 1] (ni dvakrat višji val) in periodo π; y = −3 sin x ima amplitudo 3 (zaloga [−3, 3]); sin(−2x) =
−sin 2x (zrcaljenje, perioda ostane).
trditev: MAT-SS-3/grafi-kotnih-funkcij#amplitude
besedilo: »Graf $y = 2\sin x$ dobiš tako, da vsako vrednost sinusa podvojiš. Val sega od $-2$ do $2$, ničle ostanejo na mestu.« -/
theorem amplitude :
    (∀ x, 2 * sin x ∈ Icc (-2 : ℝ) 2) ∧ 2 * sin (π / 2) = 2 ∧ OsnovnaPerioda (fun x => 2 * sin x) (2 * π) ∧
    (∀ x, sin (2 * x) ∈ Icc (-1 : ℝ) 1) ∧
    (∀ x, -3 * sin x ∈ Icc (-3 : ℝ) 3) ∧ -3 * sin (3 * π / 2) = 3 ∧ (∀ x, sin (-2 * x) = -sin (2 * x)) := by
  have p := (splosna_sinus 2 1 0 0 two_ne_zero one_ne_zero).1
  simp only [one_mul, sub_zero, add_zero, abs_one, div_one] at p
  refine ⟨fun x => ⟨by linarith [neg_one_le_sin x], by linarith [sin_le_one x]⟩, by rw [sin_pi_div_two]; ring,
    p, fun x => ⟨neg_one_le_sin _, sin_le_one _⟩,
    fun x => ⟨by linarith [sin_le_one x], by linarith [neg_one_le_sin x]⟩, by rw [tabela.2.2.2.1.1]; ring,
    fun x => by rw [neg_mul, sin_neg]⟩
/-- Razlaga 4, Preveri: y = −3 sin x niha z amplitudo 3; graf je zrcalna slika grafa 3 sin x čez os x.
trditev: MAT-SS-3/grafi-kotnih-funkcij#odgovor-amplituda
besedilo: »*Odgovor:* $3$; graf je še zrcaljen čez os $x$.« -/
theorem odgovor_amplituda : Niha (fun x => -3 * sin x) 0 3 ∧
    slika 1 (-1) 0 0 '' graf (fun x => 3 * sin x) = graf fun x => -3 * sin x :=
  ⟨(val_s (-3) 1 0 0 _ 3 (by norm_num) one_ne_zero (fun x => by ring_nf) rfl (by norm_num)).2.1,
    slika_je _ _ _ _ one_ne_zero fun x => by ring_nf⟩
/-- Razlaga 5: ko x naraste za 2π/b, kot bx naraste za 2π; sin(bx) ima za b > 0 osnovno periodo 2π/b;
sin 2x ima periodo π (dvakrat krajšo od 2π) in enako amplitudo 1 kot sin x.
trditev: MAT-SS-3/grafi-kotnih-funkcij#perioda-razlaga
besedilo: »Pri $y = \sin 2x$ se kot $2x$ spreminja dvakrat hitreje kot $x$. Val se zato ponovi dvakrat pogosteje, njegova višina pa ostane enaka. En val se konča, ko kot $bx$ naraste za $2\pi$, torej ko $x$ naraste za $\frac{2\pi}{b}$. Pri $y = \sin(bx)$ je zato osnovna perioda« -/
theorem perioda_razlaga (b : ℝ) (hb : 0 < b) : (∀ x, b * (x + 2 * π / b) = b * x + 2 * π) ∧
    OsnovnaPerioda (fun x => sin (b * x)) (2 * π / b) ∧ OsnovnaPerioda (fun x => sin (2 * x)) (2 * π / 2) ∧
    Niha (fun x => sin (2 * x)) 0 1 ∧ Niha sin 0 1 := by
  have h2 := val_s (g := fun x => sin (2 * x)) 1 2 0 0 (2 * π / 2) 1 one_ne_zero two_ne_zero (fun x => by ring_nf)
    (by rw [abs_two]) abs_one
  have h1 := val_s (g := sin) 1 1 0 0 _ 1 one_ne_zero one_ne_zero (fun x => by ring_nf) rfl abs_one
  exact ⟨fun x => by field_simp, (val_s 1 b 0 0 _ 1 one_ne_zero hb.ne' (fun x => by ring_nf)
    (by rw [abs_of_pos hb]) abs_one).1, h2.1, h2.2.1, h1.2.1⟩
/-- Predpostavka trditve `perioda_razlaga` se da izpolniti (b = 2). -/
example := perioda_razlaga 2 two_pos
/-- Razlaga 5, obrazec: število T je osnovna perioda funkcije sin(bx) (b ≠ 0) natanko tedaj, ko je T = 2π/|b|.
trditev: MAT-SS-3/grafi-kotnih-funkcij#perioda-obrazec
besedilo: »$$T = \frac{2\pi}{|b|}$$« -/
theorem perioda_obrazec (b T : ℝ) (hb : b ≠ 0) : OsnovnaPerioda (fun x => sin (b * x)) T ↔ T = 2 * π / |b| :=
  perioda_iff (val_s 1 b 0 0 _ 1 one_ne_zero hb (fun x => by ring_nf) rfl abs_one).1 T
/-- Predpostavka trditve `perioda_obrazec` se da izpolniti (b = −2). -/
example := perioda_obrazec (-2) π (by norm_num)
/-- Razlaga 5: sin(−2x) = −sin 2x (zrcaljenje čez os x), osnovna perioda je pri obeh π = 2π/|−2|.
trditev: MAT-SS-3/grafi-kotnih-funkcij#negativni-b
besedilo: »Pri $b < 0$ velja $\sin(-2x) = -\sin 2x$: val se le zrcali, perioda ostane.« -/
theorem negativni_b : (∀ x, sin (-2 * x) = -sin (2 * x)) ∧
    slika 1 (-1) 0 0 '' graf (fun x => sin (2 * x)) = graf (fun x => sin (-2 * x)) ∧
    OsnovnaPerioda (fun x => sin (2 * x)) π ∧ OsnovnaPerioda (fun x => sin (-2 * x)) π := by
  have e : ∀ x, sin (-2 * x) = -sin (2 * x) := fun x => by rw [neg_mul, sin_neg]
  exact ⟨e, slika_je _ _ _ _ one_ne_zero fun x => by simp only [one_mul, add_zero, e]; ring, periode.2.1,
    (val_s 1 (-2) 0 0 _ 1 one_ne_zero (by norm_num) (fun x => by ring_nf) (by norm_num) abs_one).1⟩
/-- Razlaga 5, napoved: 2 sin x ima amplitudo 2 in periodo 2π (višji val), sin 2x amplitudo 1 in periodo π (gostejši).
trditev: MAT-SS-3/grafi-kotnih-funkcij#napoved-odgovor
besedilo: »$y = 2\sin x$ je višji val, torej glasnejši žvižg. $y = \sin 2x$ je gostejši val, torej višji ton.« -/
theorem napoved_odgovor : Niha (fun x => 2 * sin x) 0 2 ∧ OsnovnaPerioda (fun x => 2 * sin x) (2 * π) ∧
    Niha (fun x => sin (2 * x)) 0 1 ∧ OsnovnaPerioda (fun x => sin (2 * x)) π ∧ (1 : ℝ) < 2 ∧ π < 2 * π := by
  have h := val_s (g := fun x => 2 * sin x) 2 1 0 0 (2 * π) 2 two_ne_zero one_ne_zero (fun x => by ring_nf)
    (by simp) abs_two
  exact ⟨h.2.1, h.1, (perioda_razlaga 1 one_pos).2.2.2.1, periode.2.1, by norm_num, by linarith [pi_pos]⟩
/-- Razlaga 5, premisli: ko x naraste za π, naraste 2x za 2π; graf sin 2x je graf sin x, v smeri osi x skrčen na
polovico; T = 2π/2 = π.
trditev: MAT-SS-3/grafi-kotnih-funkcij#premisli-sin2x
besedilo: »Ker kot $2x$ teče dvakrat hitreje kot $x$. Ko $x$ naraste za $\pi$, naraste $2x$ že za $2\pi$, kar je cel obrat. Graf se zato v smeri osi $x$ skrči na polovico: $T = \frac{2\pi}{2} = \pi$.« -/
theorem premisli_sin2x : (∀ x, 2 * (x + π) = 2 * x + 2 * π) ∧
    slika (1 / 2) 1 0 0 '' graf sin = graf (fun x => sin (2 * x)) ∧ OsnovnaPerioda (fun x => sin (2 * x)) (2 * π / 2) ∧
    2 * π / 2 = π :=
  ⟨fun x => by ring, slika_je _ _ _ _ (by norm_num) fun x => by ring_nf, (perioda_razlaga 1 one_pos).2.2.1, by ring⟩
/-- Razlaga 5, Preveri: sin(x/3) ima osnovno periodo 6π; graf je graf sinusa, v smeri osi x raztegnjen trikrat.
trditev: MAT-SS-3/grafi-kotnih-funkcij#odgovor-sin-tretjina
besedilo: »*Odgovor:* $6\pi$, graf je raztegnjen.« -/
theorem odgovor_sin_tretjina : OsnovnaPerioda (fun x => sin (x / 3)) (6 * π) ∧
    slika 3 1 0 0 '' graf sin = graf fun x => sin (x / 3) :=
  ⟨periode.2.2.1, slika_je _ _ _ _ three_ne_zero fun x => by ring_nf⟩
/-- Razlaga 5, slika: 2 sin x in sin x imata iste ničle, vrh 2 sin x je pri 2, konec prve periode pri 2π ≈ 6,28.
trditev: MAT-SS-3/grafi-kotnih-funkcij#slika-2sinx
besedilo: »ničle so iste, vrh je pri $2$. Točka na osi $x$ označuje konec prve periode, tu pri $2\pi \approx 6{,}28$.« -/
theorem slika_2sinx : (∀ x, 2 * sin x = 0 ↔ sin x = 0) ∧ IsGreatest (range fun x => 2 * sin x) 2 ∧
    OsnovnaPerioda (fun x => 2 * sin x) (2 * π) ∧ |2 * π - 6.28| < 0.005 := by
  refine ⟨fun x => by simp, by simpa using napoved_odgovor.1.1, napoved_odgovor.2.1, ?_⟩
  rw [abs_lt]; constructor <;> linarith [pi_gt_d6, pi_lt_d6]
/-- Razlaga 5, drsnik A: pri A ≠ 0 so ničle iste kot pri sin x; graf −|A| sin x je zrcalna slika grafa |A| sin x čez os
x; pri A = 0 je graf os x.
trditev: MAT-SS-3/grafi-kotnih-funkcij#drsnik-a
besedilo: »Ničle ostanejo na mestu, pri negativnem $A$ se val obrne čez os $x$. Pri $A = 0$ vala ni: graf je os $x$« -/
theorem drsnik_a (A : ℝ) (hA : A ≠ 0) : (∀ x, A * sin x = 0 ↔ sin x = 0) ∧
    slika 1 (-1) 0 0 '' graf (fun x => |A| * sin x) = graf (fun x => -|A| * sin x) ∧
    graf (fun x => 0 * sin x) = {p | p.2 = 0} :=
  ⟨fun x => by simp [hA], slika_je _ _ _ _ one_ne_zero fun x => by ring_nf, by simp [graf]⟩
/-- Predpostavka trditve `drsnik_a` se da izpolniti (A = −2). -/
example := drsnik_a (-2) (by norm_num)
/-- Razlaga 5, drsnik b = 0,5: osnovna perioda je 4π; slika do 2π kaže polovico vala, točka 4π je desno od roba 6,9.
trditev: MAT-SS-3/grafi-kotnih-funkcij#drsnik-b-pol
besedilo: »Perioda je zdaj $4\pi$, zato je na sliki le pol vala, točka pa je zunaj slike.« -/
theorem drsnik_b_pol : OsnovnaPerioda (fun x => 2 * sin (0.5 * x)) (4 * π) ∧ 2 * π = 4 * π / 2 ∧ 6.9 < 4 * π :=
  ⟨(val_s 2 0.5 0 0 _ 2 two_ne_zero (by norm_num) (fun x => by ring_nf) (by norm_num [abs_of_pos]; ring) abs_two).1,
    by ring, by linarith [pi_gt_d6]⟩
/-- Razlaga 5 (drsnik b): konec prve periode 2π/b je pri b = 2 π ≈ 3,14, pri b = 3 2π/3 ≈ 2,09, pri b = 4
π/2 ≈ 1,57, pri b = 0,5 4π; pri b = 1 je 2π ≈ 6,28.
trditev: MAT-SS-3/grafi-kotnih-funkcij#drsnik-b
besedilo: »Pri $b = 2$ je pri $\pi \approx 3{,}14$, pri $b = 3$ pri $\frac{2\pi}{3} \approx 2{,}09$, pri $b = 4$ pri $\frac{\pi}{2} \approx 1{,}57$.« -/
theorem drsnik_b : 2 * π / 2 = π ∧ (3.135 : ℝ) < π ∧ π < 3.145 ∧ (2.085 : ℝ) < 2 * π / 3 ∧ 2 * π / 3 < 2.095 ∧
    2 * π / 4 = π / 2 ∧ (1.565 : ℝ) < π / 2 ∧ π / 2 < 1.575 ∧ 2 * π / 0.5 = 4 * π ∧
    (6.275 : ℝ) < 2 * π ∧ 2 * π < 6.285 := by
  have p1 := pi_gt_d6; have p2 := pi_lt_d6
  refine ⟨by ring, by linarith, by linarith, by linarith, by linarith, by ring, by linarith, by linarith,
    by ring, by linarith, by linarith⟩
/-- Razlaga 6, 7 in Preveri se 1: pri y = sin(x − c) ima nova funkcija pri x = c vrednost sin 0;
sin(x + 1) = sin(x − (−1)) (premik v levo); sin(x + π/2) = sin(x − (−π/2)) = cos x; sin x + 3 niha med 2 in 4;
sin(x − 1) + 2 niha med 1 in 3 z začetkom vala v (1; 2).
trditev: MAT-SS-3/grafi-kotnih-funkcij#premiki
besedilo: »6. Premik v smeri osi $x$.** Pri $y = \sin(x - c)$ se graf premakne **v desno** za $c$, če je $c > 0$. Razlog: vrednost, ki jo je $\sin$ imel pri $0$, ima nova funkcija šele pri $x = c$, saj je $\sin(c - c) = \sin 0$. Če je $c < 0$, gre graf v levo.« -/
theorem premiki (c x : ℝ) : sin (c - c) = sin 0 ∧ sin (x + 1) = sin (x - (-1)) ∧
    sin (x + π / 2) = sin (x - (-(π / 2))) ∧ sin (x + π / 2) = cos x ∧
    (sin x + 3 ∈ Icc (2 : ℝ) 4) ∧ sin (π / 2) + 3 = 4 ∧ sin (3 * π / 2) + 3 = 2 ∧
    (sin (x - 1) + 2 ∈ Icc (1 : ℝ) 3) ∧ sin (1 - 1) + 2 = 2 := by
  refine ⟨by rw [sub_self], by ring_nf, by ring_nf, sin_add_pi_div_two x,
    ⟨by linarith [neg_one_le_sin x], by linarith [sin_le_one x]⟩, by rw [sin_pi_div_two]; ring,
    by rw [tabela.2.2.2.1.1]; ring, ⟨by linarith [neg_one_le_sin (x - 1)], by linarith [sin_le_one (x - 1)]⟩,
    by simp⟩
/-- Razlaga 6, Preveri: x + 1 = x − (−1), graf sin(x + 1) je graf sinusa, premaknjen za 1 v levo.
trditev: MAT-SS-3/grafi-kotnih-funkcij#odgovor-levo
besedilo: »*Odgovor:* za $1$ v levo, ker je $x + 1 = x - (-1)$.« -/
theorem odgovor_levo : (∀ x : ℝ, x + 1 = x - (-1)) ∧ slika 1 1 (-1) 0 '' graf sin = graf fun x => sin (x + 1) :=
  ⟨fun x => by ring, slika_je _ _ _ _ one_ne_zero fun x => by ring_nf⟩
/-- Razlaga 7: graf sin x + d je graf sinusa, premaknjen za d v smeri osi y; val niha okoli srednje črte y = d.
trditev: MAT-SS-3/grafi-kotnih-funkcij#premik-y
besedilo: »Pri $y = \sin x + d$ se ves graf dvigne za $d$, pri $d < 0$ pa spusti. Premica $y = d$ je nova **srednja črta**.« -/
theorem premik_y (d : ℝ) : slika 1 1 0 d '' graf sin = graf (fun x => sin x + d) ∧ Niha (fun x => sin x + d) d 1 :=
  ⟨slika_je _ _ _ _ one_ne_zero fun x => by ring_nf,
    (val_s 1 1 0 d _ 1 one_ne_zero one_ne_zero (fun x => by ring_nf) rfl abs_one).2.1⟩
/-- Razlaga 7, Preveri: zaloga vrednosti funkcije sin x + 3 je [2, 4].
trditev: MAT-SS-3/grafi-kotnih-funkcij#odgovor-med
besedilo: »*Odgovor:* med $2$ in $4$.« -/
theorem odgovor_med : range (fun x => sin x + 3) = Icc 2 4 := by
  rw [(val_s (g := fun x => sin x + 3) 1 1 0 3 _ 1 one_ne_zero one_ne_zero (fun x => by ring_nf) rfl abs_one).2.2]; norm_num
/-- Razlaga 7, slika: graf sin(x − 1) + 2 je graf sinusa, premaknjen za (1; 2); izhodišče gre v (1; 2), val niha med 1
in 3 okoli srednje črte y = 2.
trditev: MAT-SS-3/grafi-kotnih-funkcij#slika-premik
besedilo: »Točka iz izhodišča je zdaj v $(1; 2)$, val niha med $1$ in $3$ okoli srednje črte $y = 2$.« -/
theorem slika_premik : slika 1 1 1 2 (0, 0) = (1, 2) ∧
    slika 1 1 1 2 '' graf sin = graf (fun x => sin (x - 1) + 2) ∧ ((1, 2) : ℝ × ℝ) ∈ graf (fun x => sin (x - 1) + 2) ∧
    range (fun x => sin (x - 1) + 2) = Icc 1 3 ∧ Niha (fun x => sin (x - 1) + 2) 2 1 := by
  have h := val_s (g := fun x => sin (x - 1) + 2) 1 1 1 2 _ 1 one_ne_zero one_ne_zero (fun x => by ring_nf) rfl abs_one
  refine ⟨by simp [slika], slika_je _ _ _ _ one_ne_zero fun x => by ring_nf, by simp [graf], ?_, h.2.1⟩
  rw [h.2.2]; norm_num
/-- Razlaga 8, tabela, vrstica b: osnovna perioda A sin(b(x − c)) + d (A, b ≠ 0) je natanko T = 2π/|b|.
trditev: MAT-SS-3/grafi-kotnih-funkcij#tabela-b
besedilo: »| $b$ | širina | $T = \frac{2\pi}{\lvert b\rvert}$ |« -/
theorem tabela_b (A b c d T : ℝ) (hA : A ≠ 0) (hb : b ≠ 0) :
    OsnovnaPerioda (fun x => A * sin (b * (x - c)) + d) T ↔ T = 2 * π / |b| :=
  perioda_iff (splosna_sinus A b c d hA hb).1 T
/-- Predpostavki trditve `tabela_b` se dasta izpolniti. -/
example := tabela_b (-3) (-2) 1 1 π (by norm_num) (by norm_num)
/-- Razlaga 8: f(x) = A sin(b(x − c)) + d ima največjo vrednost d + |A| in najmanjšo d − |A|; graf z −|A| je zrcalna slika
grafa z |A| čez srednjo črto y = d.
trditev: MAT-SS-3/grafi-kotnih-funkcij#srednja-crta
besedilo: »Srednja črta grafa je $y = d$. Največja vrednost funkcije je $d + |A|$, najmanjša $d - |A|$. Če je $A < 0$, se graf zrcali čez srednjo črto.« -/
theorem srednja_crta (A b c d : ℝ) (hA : A ≠ 0) (hb : b ≠ 0) :
    IsGreatest (range fun x => A * sin (b * (x - c)) + d) (d + |A|) ∧
    IsLeast (range fun x => A * sin (b * (x - c)) + d) (d - |A|) ∧
    slika 1 (-1) 0 (2 * d) '' graf (fun x => |A| * sin (b * (x - c)) + d) = graf fun x => -|A| * sin (b * (x - c)) + d := by
  have h := (val_s A b c d _ _ hA hb (fun _ => rfl) rfl rfl).2.1
  exact ⟨h.1, h.2, slika_je _ _ _ _ one_ne_zero fun x => by ring_nf⟩
/-- Predpostavki trditve `srednja_crta` se dasta izpolniti. -/
example := srednja_crta (-3) 2 1 1 (by norm_num) two_ne_zero
/-- Razlaga 8, Pazi na obliko: 2x − π/2 = 2(x − π/4), argument je 0 natanko pri x = π/4; graf je graf sin 2x, premaknjen za
π/4 v desno, premik za π/2 pa da drugo funkcijo.
trditev: MAT-SS-3/grafi-kotnih-funkcij#pazi-oblika
besedilo: »Če je funkcija zapisana kot $\sin(2x - \frac{\pi}{2})$, najprej izpostavi $b$: $2x - \frac{\pi}{2} = 2\left(x - \frac{\pi}{4}\right)$. Premik je $c = \frac{\pi}{4}$, ne $\frac{\pi}{2}$. Val se namreč začne tam, kjer je argument enak $0$: $2x = \frac{\pi}{2}$, torej $x = \frac{\pi}{4}$.« -/
theorem pazi_oblika : (∀ x, 2 * x - π / 2 = 2 * (x - π / 4)) ∧ (∀ x, 2 * x - π / 2 = 0 ↔ x = π / 4) ∧
    slika 1 1 (π / 4) 0 '' graf (fun x => sin (2 * x)) = graf (fun x => sin (2 * x - π / 2)) ∧
    ¬ ∀ x, sin (2 * x - π / 2) = sin (2 * (x - π / 2)) := by
  refine ⟨fun x => by ring, fun x => ⟨fun h => by linarith, fun h => by rw [h]; ring⟩,
    slika_je _ _ _ _ one_ne_zero fun x => by ring_nf, fun h => ?_⟩
  have := h (π / 4)
  rw [show 2 * (π / 4) - π / 2 = 0 by ring, show 2 * (π / 4 - π / 2) = -(π / 2) by ring, sin_neg, sin_zero,
    sin_pi_div_two] at this
  norm_num at this
/-- Razlaga 8 (Pazi na obliko), Povzetek, Pogoste napake, Preveri se 3 in Bolj natančno: pred branjem premika
izpostavimo b: sin(bx − p) = sin(b(x − p/b)) za b ≠ 0; 2x − π/2 = 2(x − π/4), 2x − π/3 = 2(x − π/6); val
sin(2x − π/2) se začne pri x = π/4 (argument 0); sin(x − π/3) ima vrednost sin 0 pri x = π/3 (premik v desno).
trditev: MAT-SS-3/grafi-kotnih-funkcij#izpostavi
besedilo: »Pred branjem premika izpostavi $b$: $$\sin(bx - p) = \sin\big(b(x - \tfrac{p}{b})\big)$$« -/
theorem izpostavi (b p x : ℝ) (hb : b ≠ 0) : sin (b * x - p) = sin (b * (x - p / b)) ∧
    2 * x - π / 2 = 2 * (x - π / 4) ∧ 2 * x - π / 3 = 2 * (x - π / 6) ∧ 2 * (π / 4) - π / 2 = 0 ∧
    π / 3 - π / 3 = 0 := by
  refine ⟨by congr 1; field_simp, by ring, by ring, by ring, by ring⟩
/-- Predpostavke trditve `izpostavi` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := have w : (2 : ℝ) ≠ 0 := two_ne_zero; izpostavi (hb := w)
/-- Razlaga 8 (simulacija): pri b = 2, c = π/4 je perioda π in val se začne pri x = π/4 (vrednost d).
trditev: MAT-SS-3/grafi-kotnih-funkcij#simulacija-8
besedilo: »perioda je $\pi$, val se začne pri $x = \frac{\pi}{4}$.« -/
theorem simulacija_8 (A d : ℝ) (hA : A ≠ 0) :
    OsnovnaPerioda (fun x => A * sin (2 * (x - π / 4)) + d) π ∧ A * sin (2 * (π / 4 - π / 4)) + d = d := by
  have := (splosna_sinus A 2 (π / 4) d hA two_ne_zero).1
  rw [abs_two, show 2 * π / 2 = π by ring] at this
  exact ⟨this, by simp⟩
/-- Predpostavke trditve `simulacija_8` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := have w : (1 : ℝ) ≠ 0 := one_ne_zero; simulacija_8 (hA := w)
/-- Pomožna trditev: zaloga vrednosti kot množica: range f = [d − |A|, d + |A|] za f(x) = A sin(b(x − c)) + d
oziroma A cos(b(x − c)) + d.
pomozno -/
theorem zaloga_mnozica (A b c d : ℝ) (hA : A ≠ 0) (hb : b ≠ 0) :
    range (fun x => A * sin (b * (x - c)) + d) = Icc (d - |A|) (d + |A|) ∧
    range (fun x => A * cos (b * (x - c)) + d) = Icc (d - |A|) (d + |A|) := by
  obtain ⟨-, s1, s2⟩ := splosna_sinus A b c d hA hb
  obtain ⟨-, c1, c2⟩ := splosna_kosinus A b c d hA hb
  constructor <;> ext y <;> constructor
  · rintro ⟨x, rfl⟩; exact s1 x
  · intro hy; obtain ⟨x, hx⟩ := s2 y hy; exact ⟨x, hx⟩
  · rintro ⟨x, rfl⟩; exact c1 x
  · intro hy; obtain ⟨x, hx⟩ := c2 y hy; exact ⟨x, hx⟩

/-! ## Rešeni primeri -/

/-- Primer 1: f(x) = −3 sin x − 1 = A sin(b(x − c)) + d z A = −3, b = 1, c = 0, d = −1; amplituda |−3| = 3,
osnovna perioda 2π/1 = 2π, Z_f = [−1 − 3, −1 + 3] = [−4, 2]; na [0, 2π] je f(x) = 2 (največja vrednost)
natanko pri x = 3π/2, f(3π/2) = −3·(−1) − 1 = 2.
trditev: MAT-SS-3/grafi-kotnih-funkcij#primer1
besedilo: »Odgovor: amplituda je $3$, perioda $2\pi$, $Z_f = [-4, 2]$; največjo vrednost $2$ doseže pri $x = \frac{3\pi}{2}$.« -/
theorem primer1 :
    (∀ x, -3 * sin x - 1 = -3 * sin (1 * (x - 0)) + -1) ∧ |(-3 : ℝ)| = 3 ∧
    OsnovnaPerioda (fun x => -3 * sin x - 1) (2 * π) ∧ range (fun x => -3 * sin x - 1) = Icc (-4) 2 ∧
    ((-1 : ℝ) - 3 = -4 ∧ (-1 : ℝ) + 3 = 2) ∧
    (∀ x ∈ Icc 0 (2 * π), -3 * sin x - 1 = 2 ↔ x = 3 * π / 2) ∧ -3 * sin (3 * π / 2) - 1 = -3 * (-1) - 1 ∧
    (-3 : ℝ) * (-1) - 1 = 2 := by
  have e : (fun x => -3 * sin (1 * (x - 0)) + -1) = fun x => -3 * sin x - 1 := by funext x; ring_nf
  have h := splosna_sinus (-3) 1 0 (-1) (by norm_num) one_ne_zero
  have r := (zaloga_mnozica (-3) 1 0 (-1) (by norm_num) one_ne_zero).1
  rw [e] at h r
  rw [abs_one, div_one] at h
  rw [show |(-3 : ℝ)| = 3 by norm_num, show (-1 : ℝ) - 3 = -4 by norm_num,
    show (-1 : ℝ) + 3 = 2 by norm_num] at r
  refine ⟨fun x => by ring_nf, by norm_num, h.1, r, by norm_num, fun x hx => ?_, by rw [tabela.2.2.2.1.1],
    by norm_num⟩
  rw [← min_sin x hx.1 hx.2]; constructor <;> intro h <;> linarith
/-- Primer 1, korak 1: f je splošna sinusna funkcija z A = −3, b = 1, c = 0, d = −1.
trditev: MAT-SS-3/grafi-kotnih-funkcij#primer1-oblika
besedilo: »Primerjamo s splošno obliko: $A = -3$, $b = 1$, $c = 0$, $d = -1$.« -/
theorem primer1_oblika : ∀ x, -3 * sin x - 1 = -3 * sin (1 * (x - 0)) + -1 := primer1.1
/-- Primer 1, korak 2: f niha okoli y = −1 z amplitudo |−3| = 3, trikrat večjo od amplitude 1 sinusa; graf −3 sin x je
zrcalna slika grafa 3 sin x.
trditev: MAT-SS-3/grafi-kotnih-funkcij#primer1-amplituda
besedilo: »Amplituda je $|A| = 3$, ker je val trikrat višji od osnovnega; minus ga le zrcali.« -/
theorem primer1_amplituda : Niha (fun x => -3 * sin x - 1) (-1) 3 ∧ |(-3 : ℝ)| = 3 ∧ Niha sin 0 1 ∧ (3 : ℝ) = 3 * 1 ∧
    slika 1 (-1) 0 0 '' graf (fun x => 3 * sin x) = graf (fun x => -3 * sin x) :=
  ⟨(val_s (-3) 1 0 (-1) _ 3 (by norm_num) one_ne_zero (fun x => by ring_nf) rfl (by norm_num)).2.1, by norm_num,
    (perioda_razlaga 1 one_pos).2.2.2.2, by norm_num, odgovor_amplituda.2⟩
/-- Primer 1, korak 3: osnovna perioda je 2π/1 = 2π, enaka kot pri sinusu.
trditev: MAT-SS-3/grafi-kotnih-funkcij#primer1-perioda
besedilo: »$T = \frac{2\pi}{1} = 2\pi$, ker $b$ grafa ne skrči.« -/
theorem primer1_perioda : OsnovnaPerioda (fun x => -3 * sin x - 1) (2 * π / 1) ∧ 2 * π / 1 = 2 * π ∧
    OsnovnaPerioda sin (2 * π) := ⟨by simpa using primer1.2.2.1, div_one _, osnovne_periode.1⟩
/-- Primer 1, korak 4: Z_f = [−1 − 3, −1 + 3] = [−4, 2].
trditev: MAT-SS-3/grafi-kotnih-funkcij#primer1-zaloga
besedilo: »$Z_f = [-1 - 3,\ -1 + 3] = [-4, 2]$, ker je srednja črta pri $y = -1$.« -/
theorem primer1_zaloga : range (fun x => -3 * sin x - 1) = Icc (-1 - 3) (-1 + 3) ∧
    Icc (-1 - 3 : ℝ) (-1 + 3) = Icc (-4) 2 := by
  have e : Icc (-1 - 3 : ℝ) (-1 + 3) = Icc (-4) 2 := by norm_num
  exact ⟨by rw [e, primer1.2.2.2.1], e⟩
/-- Primer 1, korak 5: na [0, 2π] je sin x = −1 (najmanjši) in f največji (2) natanko pri x = 3π/2;
f(3π/2) = −3·(−1) − 1 = 2.
trditev: MAT-SS-3/grafi-kotnih-funkcij#primer1-maksimum
besedilo: »Ker je $A < 0$, je $f$ največji tam, kjer je $\sin x$ najmanjši, pri $x = \frac{3\pi}{2}$: $f\left(\frac{3\pi}{2}\right) = -3 \cdot (-1) - 1 = 2$.« -/
theorem primer1_maksimum : {x ∈ Icc 0 (2 * π) | sin x = -1} = {3 * π / 2} ∧
    {x ∈ Icc 0 (2 * π) | ∀ y, -3 * sin y - 1 ≤ -3 * sin x - 1} = {3 * π / 2} ∧
    -3 * sin (3 * π / 2) - 1 = -3 * (-1) - 1 ∧ (-3 : ℝ) * (-1) - 1 = 2 := by
  have hp := pi_pos
  have hm : 3 * π / 2 ∈ Icc 0 (2 * π) := ⟨by positivity, by linarith⟩
  have hs := tabela.2.2.2.1.1
  refine ⟨?_, ?_, by rw [hs], by norm_num⟩ <;> ext x <;> simp only [mem_sep_iff, mem_singleton_iff]
  · exact ⟨fun h => (min_sin x h.1.1 h.1.2).1 h.2, by rintro rfl; exact ⟨hm, hs⟩⟩
  · constructor
    · rintro ⟨hx, h⟩
      have := h (3 * π / 2); rw [hs] at this
      exact (min_sin x hx.1 hx.2).1 (by linarith [neg_one_le_sin x])
    · rintro rfl; exact ⟨hm, fun y => by rw [hs]; linarith [neg_one_le_sin y]⟩
/-- Primer 2, obrazec: osnovna perioda A sin(b(x − c)) + d je 2π/|b| (A, b ≠ 0); sin u = 1 natanko pri u = π/2 + 2kπ.
trditev: MAT-SS-3/grafi-kotnih-funkcij#primer2-obrazec
besedilo: »$f(x) = A\sin\big(b(x - c)\big) + d$, $\quad T = \dfrac{2\pi}{|b|}$; $\sin u = 1$ pri $u = \dfrac{\pi}{2} + 2k\pi$« -/
theorem primer2_obrazec (A b c d u : ℝ) (hA : A ≠ 0) (hb : b ≠ 0) :
    OsnovnaPerioda (fun x => A * sin (b * (x - c)) + d) (2 * π / |b|) ∧ (sin u = 1 ↔ ∃ k : ℤ, u = π / 2 + 2 * k * π) :=
  ⟨(splosna_sinus A b c d hA hb).1, (nicle_vrhovi u).2.2.1⟩
/-- Predpostavki trditve `primer2_obrazec` se dasta izpolniti. -/
example := primer2_obrazec 2 2 (π / 4) 1 0 two_ne_zero two_ne_zero
/-- Primer 2: f(x) = 2 sin(2x − π/2) + 1 = 2 sin(2(x − π/4)) + 1 (A = 2, b = 2, c = π/4, d = 1); osnovna
perioda π, Z_f = [1 − 2, 1 + 2] = [−1, 3]; f(x) = 3 natanko pri x = π/2 + kπ (RACUN: 2(x − π/4) = π/2 ⇔
x = π/2), zato je najmanjši pozitivni maksimum pri x = π/2 (π/2 − π < 0) in f(π/2) = 2 sin(π/2) + 1 = 3.
trditev: MAT-SS-3/grafi-kotnih-funkcij#primer2
besedilo: »Odgovor: amplituda $2$, perioda $\pi$, premik za $\frac{\pi}{4}$ v desno in za $1$ navzgor, $Z_f = [-1, 3]$; prvi maksimum je pri $x = \frac{\pi}{2}$.« -/
theorem primer2 :
    (∀ x, 2 * sin (2 * x - π / 2) + 1 = 2 * sin (2 * (x - π / 4)) + 1) ∧
    OsnovnaPerioda (fun x => 2 * sin (2 * (x - π / 4)) + 1) π ∧
    range (fun x => 2 * sin (2 * (x - π / 4)) + 1) = Icc (-1) 3 ∧
    (∀ x, 2 * sin (2 * x - π / 2) + 1 = 3 ↔ ∃ k : ℤ, x = π / 2 + k * π) ∧
    (∀ x, 2 * (x - π / 4) = π / 2 ↔ x = π / 2) ∧
    (∀ x, 0 < x → 2 * sin (2 * x - π / 2) + 1 = 3 → π / 2 ≤ x) ∧ π / 2 - π < 0 ∧
    2 * sin (2 * (π / 2) - π / 2) + 1 = 2 * sin (π / 2) + 1 ∧ 2 * sin (π / 2) + 1 = 3 := by
  have hp := pi_pos
  have h := splosna_sinus 2 2 (π / 4) 1 two_ne_zero two_ne_zero
  have r := (zaloga_mnozica 2 2 (π / 4) 1 two_ne_zero two_ne_zero).1
  rw [abs_two, show 2 * π / 2 = π by ring] at h
  rw [abs_two, show (1 : ℝ) - 2 = -1 by norm_num, show (1 : ℝ) + 2 = 3 by norm_num] at r
  have key : ∀ x, 2 * sin (2 * x - π / 2) + 1 = 3 ↔ ∃ k : ℤ, x = π / 2 + k * π := by
    intro x
    rw [show 2 * sin (2 * x - π / 2) + 1 = 3 ↔ sin (2 * x - π / 2) = 1 from
      ⟨fun h => by linarith, fun h => by rw [h]; ring⟩, (nicle_vrhovi _).2.2.1]
    exact ⟨fun ⟨k, hk⟩ => ⟨k, by linarith⟩, fun ⟨k, hk⟩ => ⟨k, by rw [hk]; ring⟩⟩
  refine ⟨fun x => by ring_nf, h.1, r, key, fun x => ⟨fun h => by linarith, fun h => by rw [h]; ring⟩,
    fun x hx hf => ?_, by linarith, by ring_nf, by rw [sin_pi_div_two]; ring⟩
  obtain ⟨k, hk⟩ := (key x).mp hf
  have : (0 : ℝ) ≤ k := by
    by_contra hc; push Not at hc
    have : (k : ℝ) ≤ -1 := by
      have : k < 0 := by exact_mod_cast hc
      exact_mod_cast (show k ≤ -1 by omega)
    nlinarith
  nlinarith
/-- Primer 2, korak 1: 2x − π/2 = 2(x − π/4), zato je f(x) = 2 sin(2(x − π/4)) + 1.
trditev: MAT-SS-3/grafi-kotnih-funkcij#primer2-izpostavi
besedilo: »Izpostavimo $2$: $2x - \frac{\pi}{2} = 2\left(x - \frac{\pi}{4}\right)$, da dobimo splošno obliko.« -/
theorem primer2_izpostavi : (∀ x, 2 * x - π / 2 = 2 * (x - π / 4)) ∧
    ∀ x, 2 * sin (2 * x - π / 2) + 1 = 2 * sin (2 * (x - π / 4)) + 1 := ⟨fun x => by ring, primer2.1⟩
/-- Primer 2, korak 2: 2 sin(2x − π/2) + 1 = A sin(b(x − c)) + d z A = 2, b = 2, c = π/4, d = 1.
trditev: MAT-SS-3/grafi-kotnih-funkcij#primer2-preberi
besedilo: »Preberemo $A = 2$, $b = 2$, $c = \frac{\pi}{4}$, $d = 1$.« -/
theorem primer2_preberi : ∃ A b c d : ℝ, (A = 2 ∧ b = 2 ∧ c = π / 4 ∧ d = 1) ∧
    ∀ x, 2 * sin (2 * x - π / 2) + 1 = A * sin (b * (x - c)) + d := ⟨2, 2, π / 4, 1, by simp, primer2.1⟩
/-- Primer 2, korak 3: f niha okoli y = 1 z amplitudo 2, osnovna perioda je 2π/2 = π.
trditev: MAT-SS-3/grafi-kotnih-funkcij#primer2-amplituda
besedilo: »Amplituda je $2$; perioda $T = \frac{2\pi}{2} = \pi$.« -/
theorem primer2_amplituda : Niha (fun x => 2 * sin (2 * x - π / 2) + 1) 1 2 ∧
    OsnovnaPerioda (fun x => 2 * sin (2 * x - π / 2) + 1) (2 * π / 2) ∧ 2 * π / 2 = π := by
  have h := val_s 2 2 (π / 4) 1 (2 * π / 2) 2 two_ne_zero two_ne_zero primer2.1 (by rw [abs_two]) abs_two
  exact ⟨h.2.1, h.1, by ring⟩
/-- Primer 2, korak 4: graf f je graf 2 sin 2x, premaknjen za π/4 v desno in za 1 navzgor.
trditev: MAT-SS-3/grafi-kotnih-funkcij#primer2-premik
besedilo: »Graf je premaknjen za $\frac{\pi}{4}$ v desno in za $1$ navzgor.« -/
theorem primer2_premik : slika 1 1 (π / 4) 1 '' graf (fun x => 2 * sin (2 * x)) =
    graf fun x => 2 * sin (2 * x - π / 2) + 1 := slika_je _ _ _ _ one_ne_zero fun x => by ring_nf
/-- Primer 2, korak 5: Z_f = [1 − 2, 1 + 2] = [−1, 3].
trditev: MAT-SS-3/grafi-kotnih-funkcij#primer2-zaloga
besedilo: »$Z_f = [1 - 2,\ 1 + 2] = [-1, 3]$.« -/
theorem primer2_zaloga : range (fun x => 2 * sin (2 * x - π / 2) + 1) = Icc (1 - 2) (1 + 2) ∧
    Icc (1 - 2 : ℝ) (1 + 2) = Icc (-1) 3 :=
  ⟨(val_s 2 2 (π / 4) 1 _ 2 two_ne_zero two_ne_zero primer2.1 rfl abs_two).2.2, by norm_num⟩
/-- Primer 2, korak 6: 2(x − π/4) = π/2 ⇔ x − π/4 = π/4 ⇔ x = π/2; maksimum je tudi eno periodo prej, pri π/2 − π < 0,
zato je π/2 najmanjši pozitivni x, pri katerem je sinus enak 1.
trditev: MAT-SS-3/grafi-kotnih-funkcij#primer2-maksimum
besedilo: »Maksimum je tam, kjer je $\sin$ enak $1$: $2\left(x - \frac{\pi}{4}\right) = \frac{\pi}{2}$, torej $x - \frac{\pi}{4} = \frac{\pi}{4}$ in $x = \frac{\pi}{2}$. Prejšnji maksimum je eno periodo prej, pri $\frac{\pi}{2} - \pi < 0$, zato je to najmanjši pozitivni $x$.« -/
theorem primer2_maksimum (x : ℝ) : (2 * (x - π / 4) = π / 2 ↔ x - π / 4 = π / 4) ∧ (x - π / 4 = π / 4 ↔ x = π / 2) ∧
    sin (2 * (π / 2 - π) - π / 2) = 1 ∧ π / 2 - π < 0 ∧
    IsLeast {x | 0 < x ∧ sin (2 * x - π / 2) = 1} (π / 2) := by
  have hp := pi_pos
  have e : sin (2 * (π / 2) - π / 2) = 1 := by rw [show 2 * (π / 2) - π / 2 = π / 2 by ring, sin_pi_div_two]
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩, ?_,
    primer2.2.2.2.2.2.2.1, ⟨⟨by positivity, e⟩, fun y hy => primer2.2.2.2.2.2.1 y hy.1 (by rw [hy.2]; norm_num)⟩⟩
  rw [show 2 * (π / 2 - π) - π / 2 = (2 * (π / 2) - π / 2) - 2 * π by ring, sin_sub_two_pi, e]
/-- Primer 2, korak 7: f(π/2) = 2 sin(π/2) + 1 = 3 je največja vrednost f.
trditev: MAT-SS-3/grafi-kotnih-funkcij#primer2-preveri
besedilo: »Preverimo: $f\left(\frac{\pi}{2}\right) = 2\sin\frac{\pi}{2} + 1 = 3$, kar je res zgornja meja $Z_f$.« -/
theorem primer2_preveri : 2 * sin (2 * (π / 2) - π / 2) + 1 = 2 * sin (π / 2) + 1 ∧ 2 * sin (π / 2) + 1 = 3 ∧
    IsGreatest (range fun x => 2 * sin (2 * x - π / 2) + 1) 3 :=
  ⟨primer2.2.2.2.2.2.2.2.1, primer2.2.2.2.2.2.2.2.2, by simpa [show (1 : ℝ) + 2 = 3 by norm_num] using primer2_amplituda.1.1⟩
/-- Primer 3, obrazec: za D(t) = A sin(b(t − c)) + d (A, b > 0) z največjo vrednostjo M, najmanjšo m in osnovno periodo T
velja natanko A = (M − m)/2, d = (M + m)/2, b = 2π/T.
trditev: MAT-SS-3/grafi-kotnih-funkcij#primer3-obrazec
besedilo: »$A = \dfrac{D_{\max} - D_{\min}}{2}$, $\quad d = \dfrac{D_{\max} + D_{\min}}{2}$, $\quad b = \dfrac{2\pi}{T}$« -/
theorem primer3_obrazec (A b c d M m T : ℝ) (hA : 0 < A) (hb : 0 < b) :
    (IsGreatest (range fun t => A * sin (b * (t - c)) + d) M ∧ IsLeast (range fun t => A * sin (b * (t - c)) + d) m ∧
      OsnovnaPerioda (fun t => A * sin (b * (t - c)) + d) T) ↔
      (A = (M - m) / 2 ∧ d = (M + m) / 2 ∧ b = 2 * π / T) := parametri A b c d M m T hA hb
/-- Predpostavki trditve `primer3_obrazec` se dasta izpolniti. -/
example := primer3_obrazec 3.6 1 79 12.2 15.8 8.6 365 (by norm_num) one_pos
/-- Primer 3, korak 1: količina z največjo vrednostjo 15,8 in najmanjšo 8,6 niha okoli srednje črte
d = (15,8 + 8,6)/2 = 12,2.
trditev: MAT-SS-3/grafi-kotnih-funkcij#primer3-srednja
besedilo: »Srednja črta je na sredini med skrajnima vrednostma: $d = \frac{15{,}8 + 8{,}6}{2} = 12{,}2\,\text{h}$.« -/
theorem primer3_srednja (D : ℝ → ℝ) : ((IsGreatest (range D) 15.8 ∧ IsLeast (range D) 8.6) ↔
    Niha D ((15.8 + 8.6) / 2) ((15.8 - 8.6) / 2)) ∧ ((15.8 : ℝ) + 8.6) / 2 = 12.2 := ⟨skrajni_iff D _ _, by norm_num⟩
/-- Primer 3, korak 2: skrajni vrednosti sinusne funkcije (A, b > 0) sta 15,8 in 8,6 natanko pri A = (15,8 − 8,6)/2 = 3,6
in d = 12,2.
trditev: MAT-SS-3/grafi-kotnih-funkcij#primer3-amplituda
besedilo: »Amplituda je polovica razlike: $A = \frac{15{,}8 - 8{,}6}{2} = 3{,}6\,\text{h}$.« -/
theorem primer3_amplituda (A b c d : ℝ) (hA : 0 < A) (hb : 0 < b) :
    ((IsGreatest (range fun t => A * sin (b * (t - c)) + d) 15.8 ∧ IsLeast (range fun t => A * sin (b * (t - c)) + d) 8.6) ↔
      A = (15.8 - 8.6) / 2 ∧ d = 12.2) ∧ ((15.8 : ℝ) - 8.6) / 2 = 3.6 := by
  refine ⟨?_, by norm_num⟩
  rw [skrajni_iff, niha_iff (val_s A b c d _ A hA.ne' hb.ne' (fun _ => rfl) rfl (abs_of_pos hA)).2.1, and_comm]
  norm_num
/-- Predpostavki trditve `primer3_amplituda` se dasta izpolniti. -/
example := primer3_amplituda 3.6 1 79 12.2 (by norm_num) one_pos
/-- Primer 3, korak 3: osnovna perioda je 365 natanko pri b = 2π/365 (b > 0).
trditev: MAT-SS-3/grafi-kotnih-funkcij#primer3-b
besedilo: »Iz periode: $b = \frac{2\pi}{365}$ (na dan).« -/
theorem primer3_b (b c : ℝ) (hb : 0 < b) :
    OsnovnaPerioda (fun t => 3.6 * sin (b * (t - c)) + 12.2) 365 ↔ b = 2 * π / 365 := by
  rw [perioda_iff (val_s 3.6 b c 12.2 (2 * π / b) _ (by norm_num) hb.ne' (fun _ => rfl) (by rw [abs_of_pos hb]) rfl).1,
    eq_div_iff hb.ne', eq_div_iff (by norm_num), mul_comm]
/-- Predpostavka trditve `primer3_b` se da izpolniti. -/
example := primer3_b 1 79 one_pos
/-- Primer 3, korak 4: dan t = 79 je srednje dolg (12,2) in naslednji dan je daljši natanko tedaj, ko je premik c = 79
(do celega števila period 365).
trditev: MAT-SS-3/grafi-kotnih-funkcij#primer3-c
besedilo: »Sinus je na srednji črti in narašča na začetku vala. Dan je tak pri $t = 79$, zato je $c = 79$.« -/
theorem primer3_c (c : ℝ) : (3.6 * sin (2 * π / 365 * (79 - c)) + 12.2 = 12.2 ∧
    12.2 < 3.6 * sin (2 * π / 365 * (80 - c)) + 12.2) ↔ ∃ k : ℤ, c = 79 + 365 * k := by
  have hp := pi_pos
  have hs : 0 < sin (2 * π / 365) := sin_pos_of_pos_of_lt_pi (by positivity) (by linarith)
  constructor
  · rintro ⟨h1, h2⟩
    obtain ⟨n, hn⟩ := sin_eq_zero_iff.mp (show sin (2 * π / 365 * (79 - c)) = 0 by linarith)
    obtain ⟨k, rfl | rfl⟩ := Int.even_or_odd' n
    · refine ⟨-k, ?_⟩
      have := mul_left_cancel₀ pi_ne_zero (show π * (2 * k) = π * (2 / 365 * (79 - c)) by push_cast at hn; linarith)
      push_cast; linarith
    · rw [show 2 * π / 365 * (80 - c) = 2 * π / 365 + π + k * (2 * π) by push_cast at hn; linarith,
        sin_add_int_mul_two_pi, sin_add_pi] at h2
      linarith
  · rintro ⟨k, rfl⟩
    rw [show 2 * π / 365 * (79 - (79 + 365 * k)) = 0 + ((-k : ℤ) : ℝ) * (2 * π) by push_cast; ring,
      show 2 * π / 365 * (80 - (79 + 365 * k)) = 2 * π / 365 + ((-k : ℤ) : ℝ) * (2 * π) by push_cast; ring,
      sin_add_int_mul_two_pi, sin_add_int_mul_two_pi, sin_zero]
    constructor <;> linarith
/-- Primer 3, korak 5: podatki (največ 15,8, najmanj 8,6, osnovna perioda 365, dan 79 srednje dolg in nato daljši) veljajo
natanko za D(t) = 3,6 sin(2π/365·(t − 79)) + 12,2.
trditev: MAT-SS-3/grafi-kotnih-funkcij#primer3-model
besedilo: »Torej $D(t) = 3{,}6\sin\left(\frac{2\pi}{365}(t - 79)\right) + 12{,}2$.« -/
theorem primer3_model (A b c d : ℝ) (hA : 0 < A) (hb : 0 < b) :
    ((IsGreatest (range fun t => A * sin (b * (t - c)) + d) 15.8 ∧ IsLeast (range fun t => A * sin (b * (t - c)) + d) 8.6 ∧
      OsnovnaPerioda (fun t => A * sin (b * (t - c)) + d) 365) ∧ A * sin (b * (79 - c)) + d = 12.2 ∧
      12.2 < A * sin (b * (80 - c)) + d) ↔
    ∀ t, A * sin (b * (t - c)) + d = 3.6 * sin (2 * π / 365 * (t - 79)) + 12.2 := by
  constructor
  · rintro ⟨h, h1, h2⟩ t
    obtain ⟨rfl, rfl, rfl⟩ := (parametri A b c d _ _ _ hA hb).mp h
    norm_num at h1 h2 ⊢
    obtain ⟨k, rfl⟩ := (primer3_c c).mp (by norm_num; exact ⟨h1, h2⟩)
    rw [show 2 * π / 365 * (t - (79 + 365 * k)) = 2 * π / 365 * (t - 79) + ((-k : ℤ) : ℝ) * (2 * π) by push_cast; ring,
      sin_add_int_mul_two_pi]
  · intro h
    have e := funext h
    rw [e, h 79, h 80]
    exact ⟨(parametri _ _ _ _ _ _ _ (by norm_num) (by positivity)).mpr (by norm_num),
      (primer3_c 79).mpr ⟨0, by simp⟩⟩
/-- Predpostavki trditve `primer3_model` se dasta izpolniti. -/
example := primer3_model 3.6 1 79 12.2 (by norm_num) one_pos
/-- Primer 3: d = (15,8 + 8,6)/2 = 12,2, A = (15,8 − 8,6)/2 = 3,6, b = 2π/365, c = 79; D(t) =
3,6 sin(2π/365·(t − 79)) + 12,2 ima osnovno periodo 365 in zalogo [8,6; 15,8]; D(79) = 12,2 in D narašča na
[79 − 365/4, 79 + 365/4] (srednje dolg dan, ki se daljša); 121 − 79 = 42, argument 2π·42/365 ≈ 0,723,
sin(2π·42/365) ≈ 0,662, D(121) ≈ 14,6 h; D(t) = 15,8 natanko pri t = 79 + 365/4 + 365k (79 + 365/4 = 170,25
≈ 170), najkrajši dan pri 79 − 365/4 + 365 = 352,75 ≈ 353 (D = 8,6); dnevi: 20. 3. = 31 + 28 + 20 = 79,
1. 5. = 121, 19. 6. = 170, 19. 12. = 353.
trditev: MAT-SS-3/grafi-kotnih-funkcij#primer3
besedilo: »Odgovor: $D(t) = 3{,}6\sin\left(\frac{2\pi}{365}(t - 79)\right) + 12{,}2$ (v urah). Po modelu traja dan 1. maja približno $14{,}6\,\text{h}$, najdaljši pa je 19. junija.« -/
theorem primer3 :
    ((15.8 : ℝ) + 8.6) / 2 = 12.2 ∧ ((15.8 : ℝ) - 8.6) / 2 = 3.6 ∧
    OsnovnaPerioda (fun t => 3.6 * sin (2 * π / 365 * (t - 79)) + 12.2) 365 ∧
    range (fun t => 3.6 * sin (2 * π / 365 * (t - 79)) + 12.2) = Icc 8.6 15.8 ∧
    3.6 * sin (2 * π / 365 * (79 - 79)) + 12.2 = 12.2 ∧
    StrictMonoOn (fun t => 3.6 * sin (2 * π / 365 * (t - 79)) + 12.2) (Icc (79 - 365 / 4) (79 + 365 / 4)) ∧
    (121 : ℝ) - 79 = 42 ∧
    (0.7225 : ℝ) < 2 * π / 365 * (121 - 79) ∧ 2 * π / 365 * (121 - 79) < 0.7235 ∧
    (0.6615 : ℝ) < sin (2 * π / 365 * (121 - 79)) ∧ sin (2 * π / 365 * (121 - 79)) < 0.6625 ∧
    (14.55 : ℝ) < 3.6 * sin (2 * π / 365 * (121 - 79)) + 12.2 ∧
    3.6 * sin (2 * π / 365 * (121 - 79)) + 12.2 < 14.65 ∧
    (∀ t, 3.6 * sin (2 * π / 365 * (t - 79)) + 12.2 = 15.8 ↔ ∃ k : ℤ, t = 79 + 365 / 4 + 365 * k) ∧
    (79 : ℝ) + 365 / 4 = 170.25 ∧ 3.6 * sin (2 * π / 365 * ((79 - 365 / 4 + 365) - 79)) + 12.2 = 8.6 ∧
    (79 : ℝ) - 365 / 4 + 365 = 352.75 ∧
    31 + 28 + 20 = 79 ∧ 31 + 28 + 31 + 30 + 1 = 121 ∧ 31 + 28 + 31 + 30 + 31 + 19 = 170 ∧
    31 + 28 + 31 + 30 + 31 + 30 + 31 + 31 + 30 + 31 + 30 + 19 = 353 := by
  have hp := pi_pos
  have p1 := pi_gt_d20; have p2 := pi_lt_d20
  have hb : (2 * π / 365) ≠ 0 := by positivity
  have h := splosna_sinus 3.6 (2 * π / 365) 79 12.2 (by norm_num) hb
  have r := (zaloga_mnozica 3.6 (2 * π / 365) 79 12.2 (by norm_num) hb).1
  rw [abs_of_pos (by positivity : (0 : ℝ) < 2 * π / 365), show 2 * π / (2 * π / 365) = 365 by field_simp] at h
  rw [show |(3.6 : ℝ)| = 3.6 by norm_num, show (12.2 : ℝ) - 3.6 = 8.6 by norm_num,
    show (12.2 : ℝ) + 3.6 = 15.8 by norm_num] at r
  -- argument
  have ea : 2 * π / 365 * (121 - 79) = 84 * π / 365 := by ring
  have a1 : (0.7229966654 : ℝ) < 84 * π / 365 := by linarith
  have a2 : 84 * π / 365 < (0.7229966655 : ℝ) := by linarith
  have m1 : sin 0.7229966654 ≤ sin (84 * π / 365) :=
    strictMonoOn_sin.monotoneOn ⟨by linarith, by linarith⟩ ⟨by linarith, by linarith⟩ a1.le
  have m2 : sin (84 * π / 365) ≤ sin 0.7229966655 :=
    strictMonoOn_sin.monotoneOn ⟨by linarith, by linarith⟩ ⟨by linarith, by linarith⟩ a2.le
  have s1 := sin_c1.1; have s2 := sin_c2.2
  have mono : StrictMonoOn (fun t => 3.6 * sin (2 * π / 365 * (t - 79)) + 12.2) (Icc (79 - 365 / 4) (79 + 365 / 4)) := by
    intro x hx y hy hxy
    have k : ∀ z ∈ Icc ((79 : ℝ) - 365 / 4) (79 + 365 / 4), 2 * π / 365 * (z - 79) ∈ Icc (-(π / 2)) (π / 2) := by
      intro z hz
      constructor <;> nlinarith [hz.1, hz.2]
    have := strictMonoOn_sin (k x hx) (k y hy) (by nlinarith)
    simp only; linarith
  have vrh : ∀ t, 3.6 * sin (2 * π / 365 * (t - 79)) + 12.2 = 15.8 ↔ ∃ k : ℤ, t = 79 + 365 / 4 + 365 * k := by
    intro t
    rw [show 3.6 * sin (2 * π / 365 * (t - 79)) + 12.2 = 15.8 ↔ sin (2 * π / 365 * (t - 79)) = 1 from
      ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, (nicle_vrhovi _).2.2.1]
    constructor
    · rintro ⟨k, hk⟩
      refine ⟨k, ?_⟩
      have : π * ((t - 79) * 2 / 365) = π * (1 / 2 + 2 * k) := by linarith
      have := mul_left_cancel₀ pi_ne_zero this
      linarith
    · rintro ⟨k, rfl⟩; exact ⟨k, by field_simp; ring⟩
  refine ⟨by norm_num, by norm_num, h.1, r, by simp, mono, by norm_num, by rw [ea]; linarith,
    by rw [ea]; linarith, by rw [ea]; linarith, by rw [ea]; linarith, by rw [ea]; linarith,
    by rw [ea]; linarith, vrh, by norm_num, ?_, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩
  rw [show 2 * π / 365 * ((79 - 365 / 4 + 365) - 79) = 3 * π / 2 by ring, tabela.2.2.2.1.1]; norm_num
/-- Primer 3, korak 6: 121 − 79 = 42, argument 2π·42/365 ≈ 0,723, sin 0,723 ≈ 0,662.
trditev: MAT-SS-3/grafi-kotnih-funkcij#primer3-argument
besedilo: »Za 1. maj je $t - c = 121 - 79 = 42$. Argument sinusa je $\frac{2\pi \cdot 42}{365} \approx 0{,}723$ (v radianih) in $\sin 0{,}723 \approx 0{,}662$.« -/
theorem primer3_argument : (121 : ℝ) - 79 = 42 ∧ |2 * π * 42 / 365 - 0.723| < 0.0005 ∧
    |sin 0.723 - 0.662| < 0.0005 := by
  have p1 := pi_gt_d6; have p2 := pi_lt_d6
  have h := abs_le.mp (abs_sin_sub_sin_le 0.723 0.7229966655)
  have s := sin_c2
  norm_num [abs_of_pos] at h
  refine ⟨by norm_num, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> norm_num <;> linarith [s.1, s.2, h.1, h.2]
/-- Primer 3, korak 8: prvi vrh (D = 15,8, največja vrednost) po začetku vala t = 79 je pri 79 + 365/4 = 170,25 ≈ 170;
dan 170 je 19. junij (31 + 28 + 31 + 30 + 31 + 19 = 170).
trditev: MAT-SS-3/grafi-kotnih-funkcij#primer3-vrh
besedilo: »Vrh vala je četrtino periode po začetku, ker je tam sinus enak $1$: $t = 79 + \frac{365}{4} \approx 170$. To je 19. junij.« -/
theorem primer3_vrh : IsLeast {t | 79 < t ∧ 3.6 * sin (2 * π / 365 * (t - 79)) + 12.2 = 15.8} (79 + 365 / 4) ∧
    IsGreatest (range fun t => 3.6 * sin (2 * π / 365 * (t - 79)) + 12.2) 15.8 ∧ |(79 : ℝ) + 365 / 4 - 170| < 0.5 ∧
    31 + 28 + 31 + 30 + 31 + 19 = 170 := by
  have h := primer3.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  refine ⟨⟨⟨by norm_num, (h _).mpr ⟨0, by simp⟩⟩, fun t ht => ?_⟩, by rw [primer3.2.2.2.1]; exact isGreatest_Icc (by norm_num),
    by norm_num [abs_of_pos], by norm_num⟩
  obtain ⟨k, rfl⟩ := (h t).mp ht.2
  have h1 : (-1 : ℝ) < k := by linarith [ht.1]
  have : (0 : ℤ) ≤ k := by have : (-1 : ℤ) < k := by exact_mod_cast h1
                           omega
  have : (0 : ℝ) ≤ k := by exact_mod_cast this
  linarith
/-- Primer 4, obrazec: za f(x) = A sin(b(x − c)) + d (A, b > 0) z največjo vrednostjo M, najmanjšo m in osnovno periodo T
velja natanko A = (M − m)/2, d = (M + m)/2, b = 2π/T.
trditev: MAT-SS-3/grafi-kotnih-funkcij#primer4-obrazec
besedilo: »$A = \dfrac{f_{\max} - f_{\min}}{2}$, $\quad d = \dfrac{f_{\max} + f_{\min}}{2}$, $\quad b = \dfrac{2\pi}{T}$« -/
theorem primer4_obrazec (A b c d M m T : ℝ) (hA : 0 < A) (hb : 0 < b) :
    (IsGreatest (range fun x => A * sin (b * (x - c)) + d) M ∧ IsLeast (range fun x => A * sin (b * (x - c)) + d) m ∧
      OsnovnaPerioda (fun x => A * sin (b * (x - c)) + d) T) ↔
      (A = (M - m) / 2 ∧ d = (M + m) / 2 ∧ b = 2 * π / T) := parametri A b c d M m T hA hb
/-- Predpostavki trditve `primer4_obrazec` se dasta izpolniti. -/
example := primer4_obrazec 3 1 1 2 5 (-1) 4 three_pos one_pos
/-- Primer 4, korak 1: vrh na višini 5 in dno na −1 pomenita (A, b > 0) natanko A = (5 − (−1))/2 = 3 (in d = 2).
trditev: MAT-SS-3/grafi-kotnih-funkcij#primer4-amplituda
besedilo: »$A = \frac{5 - (-1)}{2} = 3$, ker je amplituda polovica razdalje med vrhom in dnom.« -/
theorem primer4_amplituda (A b c d : ℝ) (hA : 0 < A) (hb : 0 < b) :
    ((IsGreatest (range fun x => A * sin (b * (x - c)) + d) 5 ∧ IsLeast (range fun x => A * sin (b * (x - c)) + d) (-1)) ↔
      A = (5 - (-1)) / 2 ∧ d = 2) ∧ ((5 : ℝ) - (-1)) / 2 = 3 := by
  refine ⟨?_, by norm_num⟩
  rw [skrajni_iff, niha_iff (val_s A b c d _ A hA.ne' hb.ne' (fun _ => rfl) rfl (abs_of_pos hA)).2.1, and_comm]
  norm_num
/-- Predpostavki trditve `primer4_amplituda` se dasta izpolniti. -/
example := primer4_amplituda 3 1 1 2 three_pos one_pos
/-- Primer 4: A = (5 − (−1))/2 = 3, d = (5 + (−1))/2 = 2, T = 5 − 1 = 4, b = 2π/4 = π/2, c = 1;
f(x) = 3 sin(π/2·(x − 1)) + 2 gre skozi (1; 2), (2; 5), (4; −1), (5; 2), ima osnovno periodo 4, in isti
predpis dajo c = 5, c = −3 ter 3 cos(π/2·(x − 2)) + 2 (RACUN `enako`).
trditev: MAT-SS-3/grafi-kotnih-funkcij#primer4
besedilo: »$b = \frac{2\pi}{4} = \frac{\pi}{2}$. Val se začne na srednji črti pri $x = 1$, zato je $c = 1$. Torej $f(x) = 3\sin\big(\frac{\pi}{2}(x - 1)\big) + 2$. Preizkus: $f(2) = 3\sin\frac{\pi}{2} + 2 = 5$, kar je vrh na sliki. Ustrezal bi tudi $c = 5$ ali $c = -3$, ker je perioda $4$. Isti graf opiše tudi $3\cos\big(\frac{\pi}{2}(x - 2)\big) + 2$, ker se kosinusni val začne v vrhu $(2; 5)$.« -/
theorem primer4 :
    ((5 : ℝ) - (-1)) / 2 = 3 ∧ ((5 : ℝ) + (-1)) / 2 = 2 ∧ (5 : ℝ) - 1 = 4 ∧ 2 * π / 4 = π / 2 ∧
    3 * sin (π / 2 * (1 - 1)) + 2 = 2 ∧ 3 * sin (π / 2 * (2 - 1)) + 2 = 5 ∧
    3 * sin (π / 2 * (4 - 1)) + 2 = -1 ∧ 3 * sin (π / 2 * (5 - 1)) + 2 = 2 ∧
    OsnovnaPerioda (fun x => 3 * sin (π / 2 * (x - 1)) + 2) 4 ∧
    (∀ x, 3 * sin (π / 2 * (x - 5)) + 2 = 3 * sin (π / 2 * (x - 1)) + 2) ∧
    (∀ x, 3 * sin (π / 2 * (x - -3)) + 2 = 3 * sin (π / 2 * (x - 1)) + 2) ∧
    (∀ x, 3 * cos (π / 2 * (x - 2)) + 2 = 3 * sin (π / 2 * (x - 1)) + 2) := by
  have hp := pi_pos
  have h := (splosna_sinus 3 (π / 2) 1 2 (by norm_num) (by positivity)).1
  rw [abs_of_pos (by positivity : (0 : ℝ) < π / 2), show 2 * π / (π / 2) = 4 by field_simp; ring] at h
  refine ⟨by norm_num, by norm_num, by norm_num, by ring, by simp, ?_, ?_, ?_, h, fun x => ?_, fun x => ?_,
    fun x => ?_⟩
  · rw [show π / 2 * (2 - 1) = π / 2 by ring, sin_pi_div_two]; norm_num
  · rw [show π / 2 * (4 - 1) = 3 * π / 2 by ring, tabela.2.2.2.1.1]; norm_num
  · rw [show π / 2 * (5 - 1) = 2 * π by ring, sin_two_pi]; norm_num
  · rw [show π / 2 * (x - 5) = π / 2 * (x - 1) + (-1 : ℤ) * (2 * π) by push_cast; ring,
      sin_add_int_mul_two_pi]
  · rw [show π / 2 * (x - -3) = π / 2 * (x - 1) + (1 : ℤ) * (2 * π) by push_cast; ring,
      sin_add_int_mul_two_pi]
  · rw [show π / 2 * (x - 2) = π / 2 * (x - 1) - π / 2 by ring, cos_sub_pi_div_two]
/-- Primer 4, korak 2: srednja črta med največjo vrednostjo 5 in najmanjšo −1 je d = (5 + (−1))/2 = 2; narisani val je v
začetku (x = 1) in na koncu (x = 5) na višini 2.
trditev: MAT-SS-3/grafi-kotnih-funkcij#primer4-srednja
besedilo: »$d = \frac{5 + (-1)}{2} = 2$, ker je srednja črta na sredini. Res: val se začne in konča na višini $2$.« -/
theorem primer4_srednja (f : ℝ → ℝ) : ((IsGreatest (range f) 5 ∧ IsLeast (range f) (-1)) ↔
    Niha f ((5 + (-1)) / 2) ((5 - (-1)) / 2)) ∧ ((5 : ℝ) + (-1)) / 2 = 2 ∧
    3 * sin (π / 2 * (1 - 1)) + 2 = 2 ∧ 3 * sin (π / 2 * (5 - 1)) + 2 = 2 :=
  ⟨skrajni_iff f _ _, by norm_num, primer4.2.2.2.2.1, primer4.2.2.2.2.2.2.2.1⟩
/-- Primer 4, korak 3: narisani val ima osnovno periodo 5 − 1 = 4; en val od 1 do 5: vrh pri 2, dno pri 4.
trditev: MAT-SS-3/grafi-kotnih-funkcij#primer4-perioda
besedilo: »En val sega od $x = 1$ do $x = 5$, zato je $T = 5 - 1 = 4$.« -/
theorem primer4_perioda : OsnovnaPerioda (fun x => 3 * sin (π / 2 * (x - 1)) + 2) (5 - 1) ∧ (5 : ℝ) - 1 = 4 ∧
    3 * sin (π / 2 * (2 - 1)) + 2 = 5 ∧ 3 * sin (π / 2 * (4 - 1)) + 2 = -1 := by
  have e : (5 : ℝ) - 1 = 4 := by norm_num
  exact ⟨e ▸ primer4.2.2.2.2.2.2.2.2.1, e, primer4.2.2.2.2.2.1, primer4.2.2.2.2.2.2.1⟩
/-- Primer 4: premik c da isto funkcijo 3 sin(π/2·(x − c)) + 2 natanko tedaj, ko je c = 1 + 4k (k ∈ ℤ);
zato je c = 1 najmanjši pozitivni premik.
trditev: MAT-SS-3/grafi-kotnih-funkcij#primer4-premiki
besedilo: »Val se začne na srednji črti pri $x = 1$, zato je $c = 1$. Torej $f(x) = 3\sin\big(\frac{\pi}{2}(x - 1)\big) + 2$. Preizkus: $f(2) = 3\sin\frac{\pi}{2} + 2 = 5$, kar je vrh na sliki. Ustrezal bi tudi $c = 5$ ali $c = -3$, ker je perioda $4$.« -/
theorem primer4_premiki :
    (∀ c : ℝ, (∀ x, 3 * sin (π / 2 * (x - c)) + 2 = 3 * sin (π / 2 * (x - 1)) + 2) ↔
      ∃ k : ℤ, c = 1 + 4 * k) ∧
    (∀ c : ℝ, 0 < c → (∀ x, 3 * sin (π / 2 * (x - c)) + 2 = 3 * sin (π / 2 * (x - 1)) + 2) → 1 ≤ c) := by
  have hp := pi_pos
  have key : ∀ c : ℝ, (∀ x, 3 * sin (π / 2 * (x - c)) + 2 = 3 * sin (π / 2 * (x - 1)) + 2) ↔
      ∃ k : ℤ, c = 1 + 4 * k := by
    intro c
    constructor
    · intro h
      have hs : ∀ u, sin (u + π / 2 * (c - 1)) = sin u := by
        intro u
        have := h (2 * u / π + c)
        rw [show π / 2 * (2 * u / π + c - c) = u by field_simp; ring,
          show π / 2 * (2 * u / π + c - 1) = u + π / 2 * (c - 1) by field_simp; ring] at this
        linarith
      obtain ⟨k, hk⟩ := (sin_premik _).mp hs
      refine ⟨k, ?_⟩
      have : π * (c - 1) = π * (4 * k) := by linarith
      have := mul_left_cancel₀ pi_ne_zero this
      linarith
    · rintro ⟨k, rfl⟩ x
      rw [show π / 2 * (x - (1 + 4 * k)) = π / 2 * (x - 1) + ((-k : ℤ) : ℝ) * (2 * π) by push_cast; ring,
        sin_add_int_mul_two_pi]
  refine ⟨key, fun c hc h => ?_⟩
  obtain ⟨k, rfl⟩ := (key c).mp h
  have : (-1 : ℝ) < k := by linarith
  have : (0 : ℤ) ≤ k := by
    have : (-1 : ℤ) < k := by exact_mod_cast this
    omega
  have : (0 : ℝ) ≤ k := by exact_mod_cast this
  linarith
/-- Naloga 2 d): na [0, π] ima f(x) = 2 cos(2x − π/3) − 1 ničle natanko pri x = 0, π/3 in π.
trditev: MAT-SS-3/grafi-kotnih-funkcij#matura2-nicle
besedilo: »Robni točki sta $(0, 0)$ in $(\pi, 0)$, ker je $f(\pi) = 2\cos\frac{5\pi}{3} - 1 = 0$; graf seka os $x$ še pri $\frac{\pi}{3}$.« -/
theorem matura2_nicle (x : ℝ) (hx : x ∈ Icc 0 π) :
    2 * cos (2 * x - π / 3) - 1 = 0 ↔ x = 0 ∨ x = π / 3 ∨ x = π := by
  have hp := pi_pos
  have e : 2 * cos (2 * x - π / 3) - 1 = 0 ↔ cos (π / 3) = cos (2 * x - π / 3) := by
    rw [cos_pi_div_three]; constructor <;> intro h <;> linarith
  rw [e, cos_eq_cos_iff]
  constructor
  · rintro ⟨k, hk | hk⟩
    · have a : (-1 : ℝ) < k := by nlinarith [hx.1]
      have b : (k : ℝ) < 1 := by nlinarith [hx.2]
      have : k = 0 := by
        have a' : -1 < k := by exact_mod_cast a
        have b' : k < 1 := by exact_mod_cast b
        omega
      subst this; simp at hk; right; left; linarith
    · have a : (-1 : ℝ) < k := by nlinarith [hx.1]
      have b : (k : ℝ) < 2 := by nlinarith [hx.2]
      have : k = 0 ∨ k = 1 := by
        have a' : -1 < k := by exact_mod_cast a
        have b' : k < 2 := by exact_mod_cast b
        omega
      rcases this with rfl | rfl
      · simp at hk; left; linarith
      · simp at hk; right; right; linarith
  · rintro (rfl | rfl | rfl)
    · exact ⟨0, Or.inr (by simp)⟩
    · exact ⟨0, Or.inl (by simp; ring)⟩
    · exact ⟨1, Or.inr (by push_cast; ring)⟩
/-- Predpostavke trditve `matura2_nicle` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := have w : (0 : ℝ) ∈ Icc 0 π := ⟨le_rfl, pi_pos.le⟩; matura2_nicle (hx := w)

/-! ## Pogoste napake -/

/-- Pogoste napake: število b pred x spremeni periodo (2π/|b|), amplituda A sin(bx) pa je |A| pri vsakem b ≠ 0; sin 2x ima
amplitudo 1, ne 2.
trditev: MAT-SS-3/grafi-kotnih-funkcij#napaka-vlogi
besedilo: »Število ob $x$ (v argumentu sinusa) spremeni periodo, višino pa le število pred sinusom.« -/
theorem napaka_vlogi (A b : ℝ) (hA : A ≠ 0) (hb : b ≠ 0) : OsnovnaPerioda (fun x => A * sin (b * x)) (2 * π / |b|) ∧
    Niha (fun x => A * sin (b * x)) 0 |A| ∧ Niha (fun x => sin (2 * x)) 0 1 := by
  have h := val_s (g := fun x => A * sin (b * x)) A b 0 0 _ _ hA hb (fun x => by ring_nf) rfl rfl
  exact ⟨h.1, h.2.1, napoved_odgovor.2.2.1⟩
/-- Predpostavki trditve `napaka_vlogi` se dasta izpolniti. -/
example := napaka_vlogi (-1) 2 (by norm_num) two_ne_zero
/-- Pogoste napake: sin(x − π/3) ima pri x = π/3 vrednost sin 0; graf je graf sinusa, premaknjen za π/3 v desno.
trditev: MAT-SS-3/grafi-kotnih-funkcij#napaka-smer
besedilo: »Vrednost, ki jo ima $\sin$ pri $0$, ima nova funkcija pri $x = \frac{\pi}{3}$: minus v oklepaju pomeni premik v desno.« -/
theorem napaka_smer : sin (π / 3 - π / 3) = sin 0 ∧ slika 1 1 (π / 3) 0 '' graf sin = graf fun x => sin (x - π / 3) :=
  ⟨by rw [sub_self], slika_je _ _ _ _ one_ne_zero fun x => by ring_nf⟩
/-- Pogoste napake: pri 3 sin x − 1 je amplituda 3 (največja vrednost 2 ni amplituda; zaloga [−4, 2]); zaloga
4 cos x + 1 je [−3, 5], ne [−4, 4]; amplituda −2 sin x je |−2| = 2.
trditev: MAT-SS-3/grafi-kotnih-funkcij#pogoste
besedilo: »**Srednja črta prezrta.** »Pri $3\sin x - 1$ je amplituda $2$, ker je največja vrednost $2$.« ali »$Z_f$ funkcije $4\cos x + 1$ je $[-4, 4]$.« Amplitudo merimo od srednje črte $y = d$, ne od osi $x$: pri $3\sin x - 1$ je $3$, pri $4\cos x + 1$ pa je $Z_f = [-3, 5]$. Amplituda je razdalja, zato pri $-2\sin x$ ni $-2$, ampak $2$.« -/
theorem pogoste :
    range (fun x => 3 * sin (1 * (x - 0)) + -1) = Icc (-4) 2 ∧
    range (fun x => 4 * cos (1 * (x - 0)) + 1) = Icc (-3) 5 ∧ Icc (-3 : ℝ) 5 ≠ Icc (-4) 4 ∧
    |(-2 : ℝ)| = 2 := by
  have r1 := (zaloga_mnozica 3 1 0 (-1) (by norm_num) one_ne_zero).1
  have r2 := (zaloga_mnozica 4 1 0 1 (by norm_num) one_ne_zero).2
  rw [show |(3 : ℝ)| = 3 by norm_num, show (-1 : ℝ) - 3 = -4 by norm_num,
    show (-1 : ℝ) + 3 = 2 by norm_num] at r1
  rw [show |(4 : ℝ)| = 4 by norm_num, show (1 : ℝ) - 4 = -3 by norm_num,
    show (1 : ℝ) + 4 = 5 by norm_num] at r2
  refine ⟨r1, r2, ?_, by norm_num⟩
  rw [Ne, Icc_eq_Icc_iff (by norm_num)]; norm_num

/-! ## Povzetek in Ponovitev -/

/-- Povzetek, tangens: osnovna perioda π; ob vsakem x₀ = π/2 + kπ (in le tam je cos x₀ = 0) |tan x| raste čez vse meje;
tan(bx) ima za b ≠ 0 osnovno periodo π/|b|.
trditev: MAT-SS-3/grafi-kotnih-funkcij#povzetek-tangens
besedilo: »**Tangens** ima periodo $\pi$ in asimptote pri $x = \frac{\pi}{2} + k\pi$; $\tan(bx)$ ima periodo $\frac{\pi}{|b|}$.« -/
theorem povzetek_tangens (b : ℝ) (hb : b ≠ 0) : OsnovnaPerioda tan π ∧
    (∀ k : ℤ, Tendsto (fun x => |tan x|) (𝓝[≠] (π / 2 + k * π)) atTop) ∧
    (∀ x, cos x = 0 ↔ ∃ k : ℤ, x = π / 2 + k * π) ∧ OsnovnaPerioda (fun x => tan (b * x)) (π / |b|) :=
  ⟨osnovne_periode.2.2.1, fun k => tendsto_abs_tan_of_cos_eq_zero ((nicle_vrhovi _).2.1.mpr ⟨k, rfl⟩),
    fun x => (nicle_vrhovi x).2.1, tangens_perioda b hb⟩
/-- Predpostavka trditve `povzetek_tangens` se da izpolniti (b = −2). -/
example := povzetek_tangens (-2) (by norm_num)
/-- Povzetek: množica ničel sinusa je {kπ}, kosinusa {π/2 + kπ}.
trditev: MAT-SS-3/grafi-kotnih-funkcij#povzetek-nicle
besedilo: »**Ničle:** $\sin x = 0$ pri $x = k\pi$, $\cos x = 0$ pri $x = \frac{\pi}{2} + k\pi$.« -/
theorem povzetek_nicle : {x | sin x = 0} = range (fun k : ℤ => k * π) ∧
    {x | cos x = 0} = range (fun k : ℤ => π / 2 + k * π) := by
  constructor <;> ext x
  · exact (nicle_vrhovi x).1.trans ⟨fun ⟨k, h⟩ => ⟨k, h.symm⟩, fun ⟨k, h⟩ => ⟨k, h.symm⟩⟩
  · exact (nicle_vrhovi x).2.1.trans ⟨fun ⟨k, h⟩ => ⟨k, h.symm⟩, fun ⟨k, h⟩ => ⟨k, h.symm⟩⟩
/-- Povzetek: f(x) = A sin(b(x − c)) + d (A, b ≠ 0) niha z amplitudo |A| okoli y = d in ima osnovno periodo 2π/|b|.
trditev: MAT-SS-3/grafi-kotnih-funkcij#povzetek-amplituda
besedilo: »**Amplituda** je $|A|$, **perioda** $T = \dfrac{2\pi}{|b|}$.« -/
theorem povzetek_amplituda (A b c d : ℝ) (hA : A ≠ 0) (hb : b ≠ 0) :
    Niha (fun x => A * sin (b * (x - c)) + d) d |A| ∧ OsnovnaPerioda (fun x => A * sin (b * (x - c)) + d) (2 * π / |b|) :=
  have h := val_s A b c d _ _ hA hb (fun _ => rfl) rfl rfl
  ⟨h.2.1, h.1⟩
/-- Predpostavki trditve `povzetek_amplituda` se dasta izpolniti. -/
example := povzetek_amplituda (-3) 2 0 1 (by norm_num) two_ne_zero
/-- Povzetek: graf f(x − c) + d je graf f, premaknjen za (c, d): vsaka točka gre pri c > 0 v desno in pri d > 0 navzgor.
trditev: MAT-SS-3/grafi-kotnih-funkcij#povzetek-premik
besedilo: »$c > 0$: premik v desno za $c$; $d > 0$: premik navzgor za $d$.« -/
theorem povzetek_premik (f : ℝ → ℝ) (c d : ℝ) (hc : 0 < c) (hd : 0 < d) :
    slika 1 1 c d '' graf f = graf (fun x => f (x - c) + d) ∧
    ∀ p, slika 1 1 c d p = (p.1 + c, p.2 + d) ∧ p.1 < p.1 + c ∧ p.2 < p.2 + d :=
  ⟨slika_je _ _ _ _ one_ne_zero fun x => by ring_nf, fun p => ⟨by simp [slika], by linarith, by linarith⟩⟩
/-- Predpostavki trditve `povzetek_premik` se dasta izpolniti. -/
example := povzetek_premik sin 1 2 one_pos two_pos
/-- Povzetek, obrazec: za b ≠ 0 je sin(bx − p) = sin(b(x − p/b)); premik je torej c = p/b.
trditev: MAT-SS-3/grafi-kotnih-funkcij#povzetek-izpostavi
besedilo: »$$\sin(bx - p) = \sin\big(b(x - \tfrac{p}{b})\big)$$« -/
theorem povzetek_izpostavi (b p : ℝ) (hb : b ≠ 0) : (∀ x, sin (b * x - p) = sin (b * (x - p / b))) ∧
    slika 1 1 (p / b) 0 '' graf (fun x => sin (b * x)) = graf (fun x => sin (b * x - p)) :=
  ⟨fun x => (izpostavi b p x hb).1, slika_je _ _ _ _ one_ne_zero fun x => by
    rw [(izpostavi b p _ hb).1]; ring_nf⟩
/-- Predpostavka trditve `povzetek_izpostavi` se da izpolniti. -/
example := povzetek_izpostavi 2 (π / 3) two_ne_zero
/-- Ponovitev: amplituda A sin(b(x − c)) + d je natanko |A|, osnovna perioda natanko 2π/|b| (A, b ≠ 0).
trditev: MAT-SS-3/grafi-kotnih-funkcij#ponovitev-amplituda
besedilo: »Amplituda $|A|$, perioda $T = \frac{2\pi}{|b|}$ (na pamet)« -/
theorem ponovitev_amplituda (A b c d a T : ℝ) (hA : A ≠ 0) (hb : b ≠ 0) :
    (Niha (fun x => A * sin (b * (x - c)) + d) d a ↔ a = |A|) ∧
    (OsnovnaPerioda (fun x => A * sin (b * (x - c)) + d) T ↔ T = 2 * π / |b|) := by
  refine ⟨?_, tabela_b A b c d T hA hb⟩
  rw [niha_iff (povzetek_amplituda A b c d hA hb).1]; exact ⟨fun h => h.2.symm, fun h => ⟨rfl, h.symm⟩⟩
/-- Predpostavki trditve `ponovitev_amplituda` se dasta izpolniti. -/
example := ponovitev_amplituda (-3) 2 0 1 3 π (by norm_num) two_ne_zero
/-- Ponovitev: zaloga vrednosti sinusne in kosinusne funkcije (A, b ≠ 0) je Z_f = [d − |A|, d + |A|].
trditev: MAT-SS-3/grafi-kotnih-funkcij#ponovitev-zaloga
besedilo: »$Z_f = [d - |A|,\ d + |A|]$ (na pamet)« -/
theorem ponovitev_zaloga (A b c d : ℝ) (hA : A ≠ 0) (hb : b ≠ 0) :
    range (fun x => A * sin (b * (x - c)) + d) = Icc (d - |A|) (d + |A|) ∧
    range (fun x => A * cos (b * (x - c)) + d) = Icc (d - |A|) (d + |A|) := zaloga_mnozica A b c d hA hb
/-- Predpostavki trditve `ponovitev_zaloga` se dasta izpolniti. -/
example := ponovitev_zaloga (-3) 2 0 1 (by norm_num) two_ne_zero
/-- Ponovitev: sin x = 0 ⇔ x = kπ, cos x = 0 ⇔ x = π/2 + kπ (k celo število).
trditev: MAT-SS-3/grafi-kotnih-funkcij#ponovitev-nicle
besedilo: »Ničle: $\sin x = 0$ pri $x = k\pi$, $\cos x = 0$ pri $x = \frac{\pi}{2} + k\pi$ (na pamet)« -/
theorem ponovitev_nicle (x : ℝ) : (sin x = 0 ↔ ∃ k : ℤ, x = k * π) ∧ (cos x = 0 ↔ ∃ k : ℤ, x = π / 2 + k * π) :=
  tabela_nic x
/-- Ponovitev, Postopek 1: 2x − π/3 = 2(x − π/6) za vsak x.
trditev: MAT-SS-3/grafi-kotnih-funkcij#postopek-izpostavi
besedilo: »Izpostavi $b$: $2x - \frac{\pi}{3} = 2\left(x - \frac{\pi}{6}\right)$.« -/
theorem postopek_izpostavi : ∀ x, 2 * x - π / 3 = 2 * (x - π / 6) := fun x => by ring
/-- Ponovitev, Pazi na: osnovna perioda sin 2x je π, ne 4π.
trditev: MAT-SS-3/grafi-kotnih-funkcij#pazi-perioda
besedilo: »Perioda se deli: pri $\sin 2x$ je $T = \pi$, ne $4\pi$.« -/
theorem pazi_perioda : OsnovnaPerioda (fun x => sin (2 * x)) π ∧ ¬ OsnovnaPerioda (fun x => sin (2 * x)) (4 * π) :=
  ⟨periode.2.1, fun h => by linarith [(perioda_iff periode.2.1 _).mp h, pi_pos]⟩
/-- Ponovitev, Pazi na: amplituda |A| je razdalja od srednje črte y = d do vrha; razdalja vrha do osi x je pri d > 0
večja od |A|.
trditev: MAT-SS-3/grafi-kotnih-funkcij#pazi-srednja
besedilo: »Amplitudo meri od srednje črte $y = d$, ne od osi $x$.« -/
theorem pazi_srednja (A b c d : ℝ) (hA : A ≠ 0) (hb : b ≠ 0) (hd : 0 < d) :
    ∃ M, IsGreatest (range fun x => A * sin (b * (x - c)) + d) M ∧ M - d = |A| ∧ |A| < M - 0 :=
  ⟨d + |A|, (povzetek_amplituda A b c d hA hb).1.1, by ring, by linarith⟩
/-- Predpostavke trditve `pazi_srednja` se dajo izpolniti. -/
example := pazi_srednja (-3) 2 0 1 (by norm_num) two_ne_zero one_pos

/-! ## Za maturo -/

/-- Naloga 1, korak 1: funkcija z zalogo vrednosti [−1, 5] ima srednjo črto d = (5 + (−1))/2 = 2.
trditev: MAT-SS-3/grafi-kotnih-funkcij#matura1-srednja
besedilo: »Srednja črta je na sredini zaloge vrednosti: $d = \frac{5 + (-1)}{2} = 2$.« -/
theorem matura1_srednja (A b d : ℝ) (hA : 0 < A) (hb : 0 < b) : (range (fun x => A * cos (b * x) + d) = Icc (-1) 5 ↔
    d = (5 + (-1)) / 2 ∧ A = 3) ∧ ((5 : ℝ) + (-1)) / 2 = 2 := by
  refine ⟨?_, by norm_num⟩
  rw [(val_k A b 0 d _ A hA.ne' hb.ne' (fun x => by ring_nf) rfl (abs_of_pos hA)).2.2, Icc_eq_Icc_iff (by linarith)]
  constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith
/-- Predpostavki trditve `matura1_srednja` se dasta izpolniti. -/
example := matura1_srednja 3 3 2 three_pos three_pos
/-- Naloga 1, korak 2: amplituda funkcije A cos(bx) + d z največjo vrednostjo 5 in najmanjšo −1 je A = (5 − (−1))/2 = 3.
trditev: MAT-SS-3/grafi-kotnih-funkcij#matura1-amplituda
besedilo: »Amplituda je polovica razlike med največjo in najmanjšo vrednostjo: $A = \frac{5 - (-1)}{2} = 3$.« -/
theorem matura1_amplituda (A b d : ℝ) (hA : 0 < A) (hb : 0 < b) :
    ((IsGreatest (range fun x => A * cos (b * x) + d) 5 ∧ IsLeast (range fun x => A * cos (b * x) + d) (-1)) ↔
      A = (5 - (-1)) / 2 ∧ d = 2) ∧ ((5 : ℝ) - (-1)) / 2 = 3 := by
  refine ⟨?_, by norm_num⟩
  rw [skrajni_iff, niha_iff (val_k A b 0 d _ A hA.ne' hb.ne' (fun x => by ring_nf) rfl (abs_of_pos hA)).2.1, and_comm]
  norm_num
/-- Predpostavki trditve `matura1_amplituda` se dasta izpolniti. -/
example := matura1_amplituda 3 3 2 three_pos three_pos
/-- Naloga 1: za A > 0, b > 0 ima f(x) = A cos(bx) + d zalogo vrednosti [−1, 5] in osnovno periodo 2π/3
natanko tedaj, ko je d = (5 + (−1))/2 = 2, A = (5 − (−1))/2 = 3 in b = 3 (iz 2π/b = 2π/3, RACUN), torej
f(x) = 3 cos 3x + 2.
trditev: MAT-SS-3/grafi-kotnih-funkcij#matura1
besedilo: »Srednja črta je na sredini zaloge vrednosti: $d = \frac{5 + (-1)}{2} = 2$. 2. Amplituda je polovica razlike med največjo in najmanjšo vrednostjo: $A = \frac{5 - (-1)}{2} = 3$. 3. Iz $T = \frac{2\pi}{b} = \frac{2\pi}{3}$ sledi $b = 3$. 4. Odgovor: $f(x) = 3\cos 3x + 2$.« -/
theorem matura1 (A b d : ℝ) (hA : 0 < A) (hb : 0 < b) :
    (range (fun x => A * cos (b * x) + d) = Icc (-1) 5 ∧ OsnovnaPerioda (fun x => A * cos (b * x) + d) (2 * π / 3))
      ↔ (d = 2 ∧ A = 3 ∧ b = 3) := by
  have hp := pi_pos
  have e : (fun x => A * cos (b * (x - 0)) + d) = fun x => A * cos (b * x) + d := by funext x; ring_nf
  have r := (zaloga_mnozica A b 0 d hA.ne' hb.ne').2
  have p := (splosna_kosinus A b 0 d hA.ne' hb.ne').1
  rw [e, abs_of_pos hA] at r
  rw [e, abs_of_pos hb] at p
  constructor
  · rintro ⟨h1, h2⟩
    rw [r, Icc_eq_Icc_iff (by linarith)] at h1
    have hT := osnovna_enolicna p h2
    have hb3 : b = 3 := by
      rw [div_eq_div_iff hb.ne' (by norm_num)] at hT; nlinarith
    refine ⟨by linarith, by linarith, hb3⟩
  · rintro ⟨rfl, rfl, rfl⟩
    refine ⟨by rw [r]; norm_num, p⟩
/-- Predpostavke trditve `matura1` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := have w : (0 : ℝ) < 3 := (by norm_num); matura1 (hA := w) (hb := w)
/-- Naloga 1, odgovor: pogoja naloge izpolni (A, b > 0) natanko funkcija f(x) = 3 cos 3x + 2.
trditev: MAT-SS-3/grafi-kotnih-funkcij#matura1-odgovor
besedilo: »Odgovor: $f(x) = 3\cos 3x + 2$.« -/
theorem matura1_odgovor (A b d : ℝ) (hA : 0 < A) (hb : 0 < b) : (range (fun x => A * cos (b * x) + d) = Icc (-1) 5 ∧
    OsnovnaPerioda (fun x => A * cos (b * x) + d) (2 * π / 3)) ↔ ∀ x, A * cos (b * x) + d = 3 * cos (3 * x) + 2 := by
  constructor
  · intro h x; obtain ⟨rfl, rfl, rfl⟩ := (matura1 A b d hA hb).mp h; rfl
  · intro h; rw [funext h]; exact (matura1 3 3 2 three_pos three_pos).mpr ⟨rfl, rfl, rfl⟩
/-- Predpostavki trditve `matura1_odgovor` se dasta izpolniti. -/
example := matura1_odgovor 3 3 2 three_pos three_pos
/-- Naloga 1, RACUN: (5 + (−1))/2 = 2, (5 − (−1))/2 = 3 in 2π/b = 2π/3 ⇔ b = 3 (za vsak realni b).
trditev: MAT-SS-3/grafi-kotnih-funkcij#matura1-racun
besedilo: »Iz $T = \frac{2\pi}{b} = \frac{2\pi}{3}$ sledi $b = 3$.« -/
theorem matura1_racun : ((5 : ℝ) + (-1)) / 2 = 2 ∧ ((5 : ℝ) - (-1)) / 2 = 3 ∧
    ∀ b : ℝ, 2 * π / b = 2 * π / 3 ↔ b = 3 := by
  have hp := pi_pos
  refine ⟨by norm_num, by norm_num, fun b => ⟨fun h => ?_, fun h => by rw [h]⟩⟩
  rcases eq_or_ne b 0 with rfl | hb
  · rw [div_zero] at h; have : 0 < 2 * π / 3 := by positivity
    linarith
  · rw [div_eq_div_iff hb (by norm_num)] at h; nlinarith
/-- Naloga 2 (f(x) = 2 cos(2x − π/3) − 1): a) f(x) = 2 cos(2(x − π/6)) − 1, amplituda 2, osnovna perioda π;
b) f(0) = 2 cos(−π/3) − 1 = 2·1/2 − 1 = 0, Z_f = [−3, 1]; c) na [0, π] je f(x) = 1 natanko pri x = π/6 (naslednji
maksimum 7π/6 > π) in f(x) = −3 natanko pri x = 2π/3; d) točke (5π/12; −1), (11π/12; −1), (π; 0),
presečišče (π/3; 0), razmik četrtine periode π/4.
trditev: MAT-SS-3/grafi-kotnih-funkcij#matura2
besedilo: »Odgovor: a) $f(x) = 2\cos\left(2\left(x - \frac{\pi}{6}\right)\right) - 1$, amplituda $2$, perioda $\pi$; b) presečišče $(0, 0)$, $Z_f = [-3, 1]$; c) največja vrednost $1$ pri $x = \frac{\pi}{6}$, najmanjša $-3$ pri $x = \frac{2\pi}{3}$; d) graf je na sliki.« -/
theorem matura2 :
    (∀ x, 2 * cos (2 * x - π / 3) - 1 = 2 * cos (2 * (x - π / 6)) + -1) ∧ |(2 : ℝ)| = 2 ∧
    OsnovnaPerioda (fun x => 2 * cos (2 * (x - π / 6)) + -1) π ∧
    2 * cos (2 * 0 - π / 3) - 1 = 2 * (1 / 2) - 1 ∧ (2 : ℝ) * (1 / 2) - 1 = 0 ∧
    range (fun x => 2 * cos (2 * (x - π / 6)) + -1) = Icc (-3) 1 ∧
    (∀ x ∈ Icc 0 π, 2 * cos (2 * x - π / 3) - 1 = 1 ↔ x = π / 6) ∧
    2 * cos (2 * (7 * π / 6) - π / 3) - 1 = 1 ∧ π < 7 * π / 6 ∧
    (∀ x ∈ Icc 0 π, 2 * cos (2 * x - π / 3) - 1 = -3 ↔ x = 2 * π / 3) ∧
    2 * cos (2 * (5 * π / 12) - π / 3) - 1 = -1 ∧ 2 * cos (2 * (11 * π / 12) - π / 3) - 1 = -1 ∧
    2 * cos (2 * π - π / 3) - 1 = 0 ∧ 2 * cos (2 * (π / 3) - π / 3) - 1 = 0 ∧
    5 * π / 12 - π / 6 = π / 4 ∧ 2 * π / 3 - 5 * π / 12 = π / 4 ∧ 11 * π / 12 - 2 * π / 3 = π / 4 := by
  have hp := pi_pos
  have h := (splosna_kosinus 2 2 (π / 6) (-1) two_ne_zero two_ne_zero).1
  rw [abs_two, show 2 * π / 2 = π by ring] at h
  have r := (zaloga_mnozica 2 2 (π / 6) (-1) two_ne_zero two_ne_zero).2
  rw [abs_two, show (-1 : ℝ) - 2 = -3 by norm_num, show (-1 : ℝ) + 2 = 1 by norm_num] at r
  refine ⟨fun x => by ring_nf, abs_two, h, ?_, by norm_num, r, fun x hx => ?_, ?_, by linarith,
    fun x hx => ?_, ?_, ?_, ?_, ?_, by ring, by ring, by ring⟩
  · rw [show 2 * 0 - π / 3 = -(π / 3) by ring, cos_neg, cos_pi_div_three]
  · rw [show 2 * cos (2 * x - π / 3) - 1 = 1 ↔ cos (2 * x - π / 3) = 1 from
      ⟨fun h => by linarith, fun h => by rw [h]; ring⟩, (nicle_vrhovi _).2.2.2.1]
    constructor
    · rintro ⟨k, hk⟩
      have a : (-1 : ℝ) < k := by nlinarith [hx.1]
      have b : (k : ℝ) < 1 := by nlinarith [hx.2]
      have : k = 0 := by
        have a' : -1 < k := by exact_mod_cast a
        have b' : k < 1 := by exact_mod_cast b
        omega
      subst this; simp at hk; linarith
    · rintro rfl; exact ⟨0, by simp; ring⟩
  · rw [show 2 * (7 * π / 6) - π / 3 = 0 + (1 : ℤ) * (2 * π) by push_cast; ring,
      cos_add_int_mul_two_pi, cos_zero]; norm_num
  · rw [show 2 * cos (2 * x - π / 3) - 1 = -3 ↔ cos (2 * x - π / 3) = -1 from
      ⟨fun h => by linarith, fun h => by rw [h]; ring⟩, (nicle_vrhovi _).2.2.2.2.2]
    constructor
    · rintro ⟨k, hk⟩
      have a : (-1 : ℝ) < k := by nlinarith [hx.1]
      have b : (k : ℝ) < 1 := by nlinarith [hx.2]
      have : k = 0 := by
        have a' : -1 < k := by exact_mod_cast a
        have b' : k < 1 := by exact_mod_cast b
        omega
      subst this; simp at hk; linarith
    · rintro rfl; exact ⟨0, by simp; ring⟩
  · rw [show 2 * (5 * π / 12) - π / 3 = π / 2 by ring, cos_pi_div_two]; norm_num
  · rw [show 2 * (11 * π / 12) - π / 3 = π / 2 + π by ring, cos_add_pi, cos_pi_div_two]; norm_num
  · rw [show 2 * π - π / 3 = 2 * π - π / 3 by ring, cos_two_pi_sub, cos_pi_div_three]; norm_num
  · rw [show 2 * (π / 3) - π / 3 = π / 3 by ring, cos_pi_div_three]; norm_num
/-- Naloga 2, korak 1: 2x − π/3 = 2(x − π/6), zato f(x) = 2 cos(2(x − π/6)) − 1 (A = 2, b = 2, c = π/6, d = −1).
trditev: MAT-SS-3/grafi-kotnih-funkcij#matura2-oblika
besedilo: »Izpostavimo $2$: $2x - \frac{\pi}{3} = 2\left(x - \frac{\pi}{6}\right)$, torej $f(x) = 2\cos\left(2\left(x - \frac{\pi}{6}\right)\right) - 1$ z $A = 2$, $b = 2$, $c = \frac{\pi}{6}$ in $d = -1$.« -/
theorem matura2_oblika : (∀ x, 2 * x - π / 3 = 2 * (x - π / 6)) ∧ ∃ A b c d : ℝ, (A = 2 ∧ b = 2 ∧ c = π / 6 ∧ d = -1) ∧
    ∀ x, 2 * cos (2 * x - π / 3) - 1 = A * cos (b * (x - c)) + d :=
  ⟨fun x => by ring, 2, 2, π / 6, -1, by simp, matura2.1⟩
/-- Pomožna trditev: perioda, nihanje in zaloga vrednosti funkcije 2 cos(2x − π/3) − 1.
pomozno -/
theorem matura2_val : OsnovnaPerioda (fun x => 2 * cos (2 * x - π / 3) - 1) (2 * π / 2) ∧
    Niha (fun x => 2 * cos (2 * x - π / 3) - 1) (-1) 2 ∧ range (fun x => 2 * cos (2 * x - π / 3) - 1) = Icc (-1 - 2) (-1 + 2) :=
  val_k 2 2 (π / 6) (-1) _ 2 two_ne_zero two_ne_zero matura2.1 (by rw [abs_two]) abs_two
/-- Naloga 2, korak 2: amplituda je |2| = 2, osnovna perioda 2π/2 = π.
trditev: MAT-SS-3/grafi-kotnih-funkcij#matura2-amplituda
besedilo: »Amplituda je $|A| = 2$, osnovna perioda pa $T = \frac{2\pi}{2} = \pi$.« -/
theorem matura2_amplituda : Niha (fun x => 2 * cos (2 * x - π / 3) - 1) (-1) |2| ∧ |(2 : ℝ)| = 2 ∧
    OsnovnaPerioda (fun x => 2 * cos (2 * x - π / 3) - 1) (2 * π / 2) ∧ 2 * π / 2 = π :=
  ⟨by rw [abs_two]; exact matura2_val.2.1, abs_two, matura2_val.1, by ring⟩
/-- Naloga 2, korak 3: f(0) = 2 cos(−π/3) − 1 = 2·1/2 − 1 = 0; edino presečišče grafa z osjo y je (0, 0).
trditev: MAT-SS-3/grafi-kotnih-funkcij#matura2-presecisce
besedilo: »$f(0) = 2\cos\left(-\frac{\pi}{3}\right) - 1 = 2 \cdot \frac12 - 1 = 0$, zato graf seka os $y$ v točki $(0, 0)$.« -/
theorem matura2_presecisce : 2 * cos (2 * 0 - π / 3) - 1 = 2 * cos (-(π / 3)) - 1 ∧
    2 * cos (-(π / 3)) - 1 = 2 * (1 / 2) - 1 ∧ (2 : ℝ) * (1 / 2) - 1 = 0 ∧
    graf (fun x => 2 * cos (2 * x - π / 3) - 1) ∩ {p | p.1 = 0} = {(0, 0)} := by
  have h : 2 * cos (2 * 0 - π / 3) - 1 = 0 := by rw [matura2.2.2.2.1]; norm_num
  refine ⟨by ring_nf, by rw [cos_neg, cos_pi_div_three], by norm_num, ?_⟩
  ext ⟨x, y⟩
  constructor
  · rintro ⟨h1, rfl : x = 0⟩
    have h1 : y = 2 * cos (2 * 0 - π / 3) - 1 := h1
    rw [h1, h]; rfl
  · intro h1; obtain ⟨rfl, rfl⟩ := Prod.mk.inj h1; exact ⟨h.symm, rfl⟩
/-- Naloga 2, korak 4: Z_f = [−1 − 2, −1 + 2] = [−3, 1].
trditev: MAT-SS-3/grafi-kotnih-funkcij#matura2-zaloga
besedilo: »$Z_f = [-1 - 2,\ -1 + 2] = [-3, 1]$.« -/
theorem matura2_zaloga : range (fun x => 2 * cos (2 * x - π / 3) - 1) = Icc (-1 - 2) (-1 + 2) ∧
    Icc (-1 - 2 : ℝ) (-1 + 2) = Icc (-3) 1 := ⟨matura2_val.2.2, by norm_num⟩
/-- Naloga 2, korak 5: f(x) = 1 (največja vrednost) natanko, ko je cos(2x − π/3) = 1; 2(x − π/6) = 0 ⇔ x = π/6; na [0, π]
je maksimum samo pri π/6, naslednji je pri π/6 + π = 7π/6 > π.
trditev: MAT-SS-3/grafi-kotnih-funkcij#matura2-maksimum
besedilo: »Največjo vrednost $1$ ima $f$ tam, kjer je kosinus enak $1$: $2\left(x - \frac{\pi}{6}\right) = 0$, torej $x = \frac{\pi}{6}$. Naslednji maksimum je eno periodo kasneje, pri $\frac{7\pi}{6} > \pi$.« -/
theorem matura2_maksimum : IsGreatest (range fun x => 2 * cos (2 * x - π / 3) - 1) 1 ∧
    (∀ x, 2 * cos (2 * x - π / 3) - 1 = 1 ↔ cos (2 * x - π / 3) = 1) ∧ (∀ x, 2 * (x - π / 6) = 0 ↔ x = π / 6) ∧
    {x ∈ Icc 0 π | 2 * cos (2 * x - π / 3) - 1 = 1} = {π / 6} ∧
    2 * cos (2 * (7 * π / 6) - π / 3) - 1 = 1 ∧ π / 6 + π = 7 * π / 6 ∧ π < 7 * π / 6 := by
  have h := matura2.2.2.2.2.2.2.1
  have hm : π / 6 ∈ Icc 0 π := ⟨by positivity, by linarith [pi_pos]⟩
  refine ⟨by rw [matura2_zaloga.1, matura2_zaloga.2]; exact isGreatest_Icc (by norm_num),
    fun x => ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, fun x => ⟨fun h => by linarith, fun h => by rw [h]; ring⟩,
    ?_, matura2.2.2.2.2.2.2.2.1, by ring, matura2.2.2.2.2.2.2.2.2.1⟩
  ext x; exact ⟨fun hx => (h x hx.1).1 hx.2, by rintro rfl; exact ⟨hm, (h _ hm).2 rfl⟩⟩
/-- Naloga 2, korak 6: f(x) = −3 (najmanjša vrednost) natanko, ko je cos(2x − π/3) = −1; 2(x − π/6) = π ⇔ x = 2π/3; na
[0, π] je minimum samo pri 2π/3.
trditev: MAT-SS-3/grafi-kotnih-funkcij#matura2-minimum
besedilo: »Najmanjšo vrednost $-3$ ima $f$ tam, kjer je kosinus enak $-1$: $2\left(x - \frac{\pi}{6}\right) = \pi$, torej $x = \frac{2\pi}{3}$.« -/
theorem matura2_minimum : IsLeast (range fun x => 2 * cos (2 * x - π / 3) - 1) (-3) ∧
    (∀ x, 2 * cos (2 * x - π / 3) - 1 = -3 ↔ cos (2 * x - π / 3) = -1) ∧
    (∀ x, 2 * (x - π / 6) = π ↔ x = 2 * π / 3) ∧
    {x ∈ Icc 0 π | 2 * cos (2 * x - π / 3) - 1 = -3} = {2 * π / 3} := by
  have h := matura2.2.2.2.2.2.2.2.2.2.1
  have hm : 2 * π / 3 ∈ Icc 0 π := ⟨by positivity, by linarith [pi_pos]⟩
  refine ⟨by rw [matura2_zaloga.1, matura2_zaloga.2]; exact isLeast_Icc (by norm_num),
    fun x => ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩,
    fun x => ⟨fun h => by linarith, fun h => by rw [h]; ring⟩, ?_⟩
  ext x; exact ⟨fun hx => (h x hx.1).1 hx.2, by rintro rfl; exact ⟨hm, (h _ hm).2 rfl⟩⟩
/-- Pomožna trditev: π·a = π·b ⇔ a = b.
pomozno -/
theorem pi_krajsaj {a b : ℝ} : π * a = π * b ↔ a = b := mul_right_inj' pi_ne_zero
/-- Naloga 3 a): d = (6,2 + 1,8)/2 = 4, A = (6,2 − 1,8)/2 = 2,2, 12 min = 0,2 h, 9,2 − 3 = 6,2 (pol periode),
T = 12,4 h, b = 2π/12,4 = π/6,2 ≈ 0,5067, c = (3 + 9,2)/2 = 6,1; h(t) = 2,2 sin(π/6,2·(t − 6,1)) + 4 ima
osnovno periodo 12,4, h(3) = 1,8 (oseka) in h(9,2) = 6,2 (plima); c = 6,1 je najmanjši pozitivni premik, pri
katerem je plima ob 9,2.
trditev: MAT-SS-3/grafi-kotnih-funkcij#matura3a
besedilo: »Odgovor: a) $A = 2{,}2$, $b = \frac{\pi}{6{,}2} \approx 0{,}507$, $c = 6{,}1$, $d = 4$« -/
theorem matura3a :
    ((6.2 : ℝ) + 1.8) / 2 = 4 ∧ ((6.2 : ℝ) - 1.8) / 2 = 2.2 ∧ (12 : ℝ) / 60 = 0.2 ∧ (9.2 : ℝ) - 3 = 6.2 ∧
    2 * (6.2 : ℝ) = 12.4 ∧ 2 * π / 12.4 = π / 6.2 ∧ (0.50665 : ℝ) < π / 6.2 ∧ π / 6.2 < 0.50675 ∧
    ((3 : ℝ) + 9.2) / 2 = 6.1 ∧
    OsnovnaPerioda (fun t => 2.2 * sin (π / 6.2 * (t - 6.1)) + 4) 12.4 ∧
    2.2 * sin (π / 6.2 * (3 - 6.1)) + 4 = 1.8 ∧ 2.2 * sin (π / 6.2 * (9.2 - 6.1)) + 4 = 6.2 ∧
    ∀ c : ℝ, 0 < c → sin (π / 6.2 * (9.2 - c)) = 1 → 6.1 ≤ c := by
  have hp := pi_pos
  have p1 := pi_gt_d6; have p2 := pi_lt_d6
  have h := (splosna_sinus 2.2 (π / 6.2) 6.1 4 (by norm_num) (by positivity)).1
  rw [abs_of_pos (by positivity : (0 : ℝ) < π / 6.2), show 2 * π / (π / 6.2) = 12.4 by field_simp; norm_num] at h
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by ring,
    by rw [lt_div_iff₀ (by norm_num)]; linarith, by rw [div_lt_iff₀ (by norm_num)]; linarith,
    by norm_num, h, ?_, ?_, fun c hc hs => ?_⟩
  · rw [show π / 6.2 * (3 - 6.1) = -(π / 2) by ring, sin_neg, sin_pi_div_two]; norm_num
  · rw [show π / 6.2 * (9.2 - 6.1) = π / 2 by ring, sin_pi_div_two]; norm_num
  · obtain ⟨k, hk⟩ := ((nicle_vrhovi _).2.2.1).mp hs
    rw [show π / 6.2 * (9.2 - c) = π * ((92 - 10 * c) / 62) by ring] at hk
    have e : π * ((92 - 10 * c) / 62) = π * (1 / 2 + 2 * k) := by linarith
    rw [pi_krajsaj] at e
    have : (k : ℝ) ≤ 0 := by
      by_contra hc'; push Not at hc'
      have : (1 : ℝ) ≤ k := by
        have : 0 < k := by exact_mod_cast hc'
        exact_mod_cast this
      linarith
    linarith
/-- Naloga 3, korak 1: globina z največjo vrednostjo 6,2 in najmanjšo 1,8 niha okoli srednje črte d = (6,2 + 1,8)/2 = 4.
trditev: MAT-SS-3/grafi-kotnih-funkcij#matura3-srednja
besedilo: »Srednja črta je na sredini med najmanjšo in največjo globino: $d = \frac{6{,}2 + 1{,}8}{2} = 4$.« -/
theorem matura3_srednja (h : ℝ → ℝ) : ((IsGreatest (range h) 6.2 ∧ IsLeast (range h) 1.8) ↔
    Niha h ((6.2 + 1.8) / 2) ((6.2 - 1.8) / 2)) ∧ ((6.2 : ℝ) + 1.8) / 2 = 4 := ⟨skrajni_iff h _ _, by norm_num⟩
/-- Naloga 3, korak 2: skrajni globini 6,2 in 1,8 pomenita (A, b > 0) natanko A = (6,2 − 1,8)/2 = 2,2 (in d = 4).
trditev: MAT-SS-3/grafi-kotnih-funkcij#matura3-amplituda
besedilo: »Amplituda je polovica razlike: $A = \frac{6{,}2 - 1{,}8}{2} = 2{,}2$.« -/
theorem matura3_amplituda (A b c d : ℝ) (hA : 0 < A) (hb : 0 < b) :
    ((IsGreatest (range fun t => A * sin (b * (t - c)) + d) 6.2 ∧ IsLeast (range fun t => A * sin (b * (t - c)) + d) 1.8) ↔
      A = (6.2 - 1.8) / 2 ∧ d = 4) ∧ ((6.2 : ℝ) - 1.8) / 2 = 2.2 := by
  refine ⟨?_, by norm_num⟩
  rw [skrajni_iff, niha_iff (val_s A b c d _ A hA.ne' hb.ne' (fun _ => rfl) rfl (abs_of_pos hA)).2.1, and_comm]
  norm_num
/-- Predpostavki trditve `matura3_amplituda` se dasta izpolniti. -/
example := matura3_amplituda 2.2 1 6.1 4 (by norm_num) one_pos
/-- Naloga 3, korak 3: 9.12 je 9 + 12/60 = 9,2 h; od oseke do plime mine 9,2 − 3 = 6,2 h, pol periode 12,4 h; osnovna
perioda je 12,4 natanko pri b = 2π/12,4 = π/6,2 ≈ 0,5067 (b > 0).
trditev: MAT-SS-3/grafi-kotnih-funkcij#matura3-perioda
besedilo: »Ura 9.12 je $t = 9{,}2$, ker je $12\,\text{min} = 0{,}2\,\text{h}$. Od oseke do plime mine pol periode, $9{,}2 - 3 = 6{,}2$, zato je $T = 12{,}4\,\text{h}$ in $b = \frac{2\pi}{12{,}4} = \frac{\pi}{6{,}2} \approx 0{,}5067$.« -/
theorem matura3_perioda (b c : ℝ) (hb : 0 < b) : (9 : ℝ) + 12 / 60 = 9.2 ∧ (12 : ℝ) / 60 = 0.2 ∧ (9.2 : ℝ) - 3 = 6.2 ∧
    (6.2 : ℝ) = 12.4 / 2 ∧ (OsnovnaPerioda (fun t => 2.2 * sin (b * (t - c)) + 4) 12.4 ↔ b = 2 * π / 12.4) ∧
    2 * π / 12.4 = π / 6.2 ∧ |π / 6.2 - 0.5067| < 0.00005 := by
  obtain ⟨-, -, -, -, -, h1, h2, h3, -⟩ := matura3a
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, ?_, h1, by rw [abs_lt]; constructor <;> linarith⟩
  rw [perioda_iff (val_s 2.2 b c 4 (2 * π / b) _ (by norm_num) hb.ne' (fun _ => rfl) (by rw [abs_of_pos hb]) rfl).1,
    eq_div_iff hb.ne', eq_div_iff (by norm_num), mul_comm]
/-- Predpostavka trditve `matura3_perioda` se da izpolniti. -/
example := matura3_perioda 1 6.1 one_pos
/-- Naloga 3, korak 4: h(t) = 2,2 sin(π/6,2·(t − 6,1)) + 4 je pri c = (3 + 9,2)/2 = 6,1 na srednji črti 4 in od oseke
(t = 3, h = 1,8) do plime (t = 9,2, h = 6,2) narašča; prejšnji tak trenutek je 6,1 − 12,4 < 0; c = 6,1 je najmanjši
pozitivni premik, ki da isto funkcijo.
trditev: MAT-SS-3/grafi-kotnih-funkcij#matura3-premik
besedilo: »Sinusni val se začne na srednji črti, ko funkcija narašča. To je na sredini med oseko in plimo: $c = \frac{3 + 9{,}2}{2} = 6{,}1$. Prejšnji tak trenutek je eno periodo prej, pri negativnem času, zato je $c = 6{,}1$ najmanjši pozitivni premik. Model je $h(t) = 2{,}2\sin\left(\frac{\pi}{6{,}2}(t - 6{,}1)\right) + 4$.« -/
theorem matura3_premik : ((3 : ℝ) + 9.2) / 2 = 6.1 ∧ 2.2 * sin (π / 6.2 * (6.1 - 6.1)) + 4 = 4 ∧
    StrictMonoOn (fun t => 2.2 * sin (π / 6.2 * (t - 6.1)) + 4) (Icc 3 9.2) ∧
    2.2 * sin (π / 6.2 * (3 - 6.1)) + 4 = 1.8 ∧ 2.2 * sin (π / 6.2 * (9.2 - 6.1)) + 4 = 6.2 ∧ (6.1 : ℝ) - 12.4 < 0 ∧
    IsLeast {c : ℝ | 0 < c ∧ ∀ t, 2.2 * sin (π / 6.2 * (t - c)) + 4 = 2.2 * sin (π / 6.2 * (t - 6.1)) + 4} 6.1 := by
  have hp := pi_pos
  obtain ⟨-, -, -, -, -, -, -, -, -, -, h3, h9, hc⟩ := matura3a
  refine ⟨by norm_num, by simp, fun x hx y hy hxy => ?_, h3, h9, by norm_num, ⟨by norm_num, fun _ => rfl⟩,
    fun c hcc => hc c hcc.1 ?_⟩
  · have k : ∀ z ∈ Icc (3 : ℝ) 9.2, π / 6.2 * (z - 6.1) ∈ Icc (-(π / 2)) (π / 2) := by
      intro z hz
      rw [show π / 6.2 * (z - 6.1) = π * ((10 * z - 61) / 62) by ring]
      have a1 : -(1 / 2) ≤ (10 * z - 61) / 62 := by linarith [hz.1]
      have a2 : (10 * z - 61) / 62 ≤ 1 / 2 := by linarith [hz.2]
      constructor <;> nlinarith
    have hlt : π / 6.2 * (x - 6.1) < π / 6.2 * (y - 6.1) := mul_lt_mul_of_pos_left (by linarith) (by positivity)
    have := strictMonoOn_sin (k x hx) (k y hy) hlt
    simp only; linarith
  · have := hcc.2 9.2
    rw [h9] at this; linarith
/-- Naloga 3 b): ob 14.00 je argument π/6,2·(14 − 6,1) ≈ 4,00300, sin ≈ −0,758758 in globina h(14) ≈ 2,33073
≈ 2,33 m.
trditev: MAT-SS-3/grafi-kotnih-funkcij#matura3b
besedilo: »$h(14) \approx 2{,}2 \cdot (-0{,}758758) + 4 \approx 2{,}33073$, globina je približno $2{,}33\,\text{m}$.« -/
theorem matura3b :
    (4.002995 : ℝ) < π / 6.2 * (14 - 6.1) ∧ π / 6.2 * (14 - 6.1) < 4.003005 ∧
    (-0.7587585 : ℝ) < sin (π / 6.2 * (14 - 6.1)) ∧ sin (π / 6.2 * (14 - 6.1)) < -0.7587575 ∧
    (2.330725 : ℝ) < 2.2 * sin (π / 6.2 * (14 - 6.1)) + 4 ∧ 2.2 * sin (π / 6.2 * (14 - 6.1)) + 4 < 2.330735 ∧
    (2.325 : ℝ) < 2.2 * sin (π / 6.2 * (14 - 6.1)) + 4 ∧ 2.2 * sin (π / 6.2 * (14 - 6.1)) + 4 < 2.335 := by
  have hp := pi_pos
  have p1 := pi_gt_d20; have p2 := pi_lt_d20
  have ez : π / 6.2 * (14 - 6.1) = 17 * π / 62 + π := by ring
  have a1 : (0.8614044372 : ℝ) < 17 * π / 62 := by linarith
  have a2 : 17 * π / 62 < (0.8614044373 : ℝ) := by linarith
  have m1 : sin 0.8614044372 ≤ sin (17 * π / 62) :=
    strictMonoOn_sin.monotoneOn ⟨by linarith, by linarith⟩ ⟨by linarith, by linarith⟩ a1.le
  have m2 : sin (17 * π / 62) ≤ sin 0.8614044373 :=
    strictMonoOn_sin.monotoneOn ⟨by linarith, by linarith⟩ ⟨by linarith, by linarith⟩ a2.le
  have s1 := sin_d1.1; have s2 := sin_d2.2
  have es : sin (π / 6.2 * (14 - 6.1)) = -sin (17 * π / 62) := by rw [ez, sin_add_pi]
  refine ⟨by rw [ez]; linarith, by rw [ez]; linarith, by rw [es]; linarith, by rw [es]; linarith,
    by rw [es]; linarith, by rw [es]; linarith, by rw [es]; linarith, by rw [es]; linarith⟩
/-- Naloga 3, korak 5: pri t = 14 je t − c = 7,9 in h(14) = 2,2 sin(π/6,2·7,9) + 4; argument je ≈ 4,002997 radiana in
sin 4,002997 ≈ −0,758758.
trditev: MAT-SS-3/grafi-kotnih-funkcij#matura3-argument
besedilo: »$h(14) = 2{,}2\sin\left(\frac{\pi}{6{,}2} \cdot 7{,}9\right) + 4$. Računalo mora biti v načinu RAD: argument je približno $4{,}002997$ in $\sin 4{,}002997 \approx -0{,}758758$.« -/
theorem matura3_argument : (14 : ℝ) - 6.1 = 7.9 ∧
    2.2 * sin (π / 6.2 * (14 - 6.1)) + 4 = 2.2 * sin (π / 6.2 * 7.9) + 4 ∧ |π / 6.2 * 7.9 - 4.002997| < 0.0000005 ∧
    |sin 4.002997 - (-0.758758)| < 0.0000005 := by
  have e : (14 : ℝ) - 6.1 = 7.9 := by norm_num
  have q : π / 6.2 * 7.9 = π * (79 / 62) := by ring
  refine ⟨e, by rw [e], by rw [q, abs_lt]; constructor <;> norm_num <;> linarith [pi_gt_d20, pi_lt_d20], ?_⟩
  have p1 := pi_gt_d20; have p2 := pi_lt_d20
  have es : sin 4.002997 = -sin (4.002997 - π) := by rw [sin_sub_pi, neg_neg]
  have k1 := abs_le.1 (abs_sin_sub_sin_le (4.002997 - π) 0.8614044372)
  have k2 : |4.002997 - π - 0.8614044372| < 0.0000001 := by rw [abs_lt]; constructor <;> linarith
  rw [es, abs_lt]; constructor <;> linarith [sin_d1.1, sin_d1.2, k1.1, k1.2]
/-- Naloga 3 c): oseke (h = 1,8) so natanko ob t = 3 + 12,4k, plime (h = 6,2) natanko ob t = 9,2 + 12,4k;
naslednja oseka je ob 3 + 12,4 = 15,4 (15.24, 0,4·60 = 24), naslednja plima ob 9,2 + 12,4 = 21,6 (21.36,
0,6·60 = 36).
trditev: MAT-SS-3/grafi-kotnih-funkcij#matura3c
besedilo: »c) Oseke si sledijo na eno periodo: $3 + 12{,}4 = 15{,}4$, kar je ura 15.24. Tudi plime si sledijo na eno periodo: $9{,}2 + 12{,}4 = 21{,}6$, kar je ura 21.36.« -/
theorem matura3c :
    (∀ t, 2.2 * sin (π / 6.2 * (t - 6.1)) + 4 = 1.8 ↔ ∃ k : ℤ, t = 3 + 12.4 * k) ∧
    (∀ t, 2.2 * sin (π / 6.2 * (t - 6.1)) + 4 = 6.2 ↔ ∃ k : ℤ, t = 9.2 + 12.4 * k) ∧
    (3 : ℝ) + 12.4 = 15.4 ∧ (0.4 : ℝ) * 60 = 24 ∧ (9.2 : ℝ) + 12.4 = 21.6 ∧ (0.6 : ℝ) * 60 = 36 := by
  refine ⟨fun t => ?_, fun t => ?_, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · rw [show 2.2 * sin (π / 6.2 * (t - 6.1)) + 4 = 1.8 ↔ sin (π / 6.2 * (t - 6.1)) = -1 from
      ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, sin_eq_neg_one_iff]
    constructor
    · rintro ⟨k, hk⟩
      rw [show π / 6.2 * (t - 6.1) = π * ((10 * t - 61) / 62) by ring] at hk
      have e : π * ((10 * t - 61) / 62) = π * (-(1 / 2) + 2 * k) := by linarith
      rw [pi_krajsaj] at e
      exact ⟨k, by linarith⟩
    · rintro ⟨k, rfl⟩; exact ⟨k, by ring⟩
  · rw [show 2.2 * sin (π / 6.2 * (t - 6.1)) + 4 = 6.2 ↔ sin (π / 6.2 * (t - 6.1)) = 1 from
      ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, sin_eq_one_iff]
    constructor
    · rintro ⟨k, hk⟩
      rw [show π / 6.2 * (t - 6.1) = π * ((10 * t - 61) / 62) by ring] at hk
      have e : π * ((10 * t - 61) / 62) = π * (1 / 2 + 2 * k) := by linarith
      rw [pi_krajsaj] at e
      exact ⟨k, by linarith⟩
    · rintro ⟨k, rfl⟩; exact ⟨k, by ring⟩
/-- Naloga 3 d): med oseko ob 3 in naslednjo oseko ob 15,4 je globina vsaj 4 m natanko za 6,1 ≤ t ≤ 12,3
(6.06 in 12.18; 6,1 + 6,2 = 12,3, 0,1·60 = 6, 0,3·60 = 18).
trditev: MAT-SS-3/grafi-kotnih-funkcij#matura3d
besedilo: »d) Globina je $4\,\text{m}$ na srednji črti. Funkcija gre skozi srednjo črto navzgor pri $t = c = 6{,}1$ (ura 6.06) in navzdol pol periode kasneje, pri $6{,}1 + 6{,}2 = 12{,}3$ (ura 12.18). Med tema trenutkoma je val nad srednjo črto (vmes je plima ob 9.12).« -/
theorem matura3d :
    (∀ t ∈ Icc (3 : ℝ) 15.4, 4 ≤ 2.2 * sin (π / 6.2 * (t - 6.1)) + 4 ↔ 6.1 ≤ t ∧ t ≤ 12.3) ∧
    (6.1 : ℝ) + 6.2 = 12.3 ∧ (0.1 : ℝ) * 60 = 6 ∧ (0.3 : ℝ) * 60 = 18 := by
  have hp := pi_pos
  refine ⟨fun t ht => ?_, by norm_num, by norm_num, by norm_num⟩
  set w := (10 * t - 61) / 62 with hw
  rw [show π / 6.2 * (t - 6.1) = π * w by rw [hw]; ring]
  have w0 : -(1 / 2) ≤ w := by rw [hw]; linarith [ht.1]
  have w1 : w ≤ 3 / 2 := by rw [hw]; linarith [ht.2]
  set u := π * w with hu
  have u0 : -(π / 2) ≤ u := by rw [hu]; nlinarith [mul_le_mul_of_nonneg_left w0 hp.le]
  have u1 : u ≤ 3 * π / 2 := by rw [hu]; nlinarith [mul_le_mul_of_nonneg_left w1 hp.le]
  have i1 : 0 ≤ u ↔ 6.1 ≤ t := by
    rw [hu, mul_nonneg_iff_of_pos_left hp, hw]
    constructor <;> intro h <;> linarith
  have i2 : u ≤ π ↔ t ≤ 12.3 := by
    rw [hu, show π * w ≤ π ↔ π * w ≤ π * 1 by rw [mul_one], mul_le_mul_iff_right₀ hp, hw]
    constructor <;> intro h <;> linarith
  rw [← i1, ← i2]
  constructor
  · intro h
    have hs : 0 ≤ sin u := by linarith
    constructor
    · by_contra hc; push Not at hc
      have := sin_neg_of_neg_of_neg_pi_lt hc (by linarith); linarith
    · by_contra hc; push Not at hc
      have := sin_neg_of_neg_of_neg_pi_lt (x := u - 2 * π) (by linarith) (by linarith)
      rw [sin_sub_two_pi] at this; linarith
  · rintro ⟨h1, h2⟩
    have := sin_nonneg_of_nonneg_of_le_pi h1 h2; linarith
/-- Ustno vprašanje 2 in Bolj natančno: sin(b(x + T)) = sin(bx) za vsak x (b ≠ 0) natanko takrat, ko je bT
večkratnik 2π; zato je osnovna perioda sin(bx) enaka 2π/|b|.
trditev: MAT-SS-3/grafi-kotnih-funkcij#ustno2
besedilo: »Ker je $\sin(bx + bT) = \sin(bx)$ za vsak $x$ natanko takrat, ko je $bT$ večkratnik $2\pi$, je najmanjši tak $|b|T = 2\pi$, torej $T = \frac{2\pi}{|b|}$.« -/
theorem ustno2 (b T : ℝ) (hb : b ≠ 0) :
    ((∀ x, sin (b * (x + T)) = sin (b * x)) ↔ ∃ k : ℤ, b * T = k * (2 * π)) ∧
    OsnovnaPerioda (fun x => sin (b * x)) (2 * π / |b|) := by
  refine ⟨?_, ?_⟩
  · rw [← sin_premik]
    constructor
    · intro h u
      have := h (u / b); rwa [show b * (u / b + T) = u + b * T by field_simp, show b * (u / b) = u by
        field_simp] at this
    · intro h x; rw [mul_add, h]
  · have := (splosna_sinus 1 b 0 0 one_ne_zero hb).1
    simpa using this
/-- Predpostavke trditve `ustno2` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := have w : (1 : ℝ) ≠ 0 := one_ne_zero; ustno2 (hb := w)

/-! ## Drugače -/

/-- Bolj natančno: graf A sin(b(x − c)) + d (b ≠ 0) nastane iz grafa sinusa v štirih korakih: razteg z 1/b v smeri osi x,
premik za c v desno, razteg z A v smeri osi y, premik za d navzgor.
trditev: MAT-SS-3/grafi-kotnih-funkcij#vrstni-red
besedilo: »Graf $f(x) = A\sin\big(b(x - c)\big) + d$ dobiš iz grafa $\sin x$ tako:« -/
theorem vrstni_red (A b c d : ℝ) (hb : b ≠ 0) :
    slika 1 1 0 d '' (slika 1 A 0 0 '' (slika 1 1 c 0 '' (slika (1 / b) 1 0 0 '' graf sin))) =
      graf fun x => A * sin (b * (x - c)) + d := by
  rw [slika_je (g := fun x => sin (b * x)) _ _ _ _ (one_div_ne_zero hb) fun x => by
      rw [show b * (1 / b * x + 0) = x by field_simp; ring]; ring,
    slika_je (g := fun x => sin (b * (x - c))) _ _ _ _ one_ne_zero fun x => by ring_nf,
    slika_je (g := fun x => A * sin (b * (x - c))) _ _ _ _ one_ne_zero fun x => by ring_nf]
  exact slika_je _ _ _ _ one_ne_zero fun x => by ring_nf
/-- Predpostavka trditve `vrstni_red` se da izpolniti. -/
example := vrstni_red 2 2 (π / 4) 1 two_ne_zero
/-- Ustno vprašanje 3: za A, b ≠ 0 ima f(x) = A sin(b(x − c)) + d osnovno periodo 2π/|b|, amplitudo |A| okoli srednje črte
y = d in zalogo [d − |A|, d + |A|]; graf je zaporedje raztega z 1/b, premika za c, raztega z A (pri −|A| zrcaljenje čez os
x) in premika za d iz grafa sinusa; sin(bx − p) = sin(b(x − p/b)).
trditev: MAT-SS-3/grafi-kotnih-funkcij#ustno3
besedilo: »Število $b$ graf skrči ali raztegne v smeri osi $x$, tako da je osnovna perioda $\frac{2\pi}{|b|}$. Število $c$ graf premakne v smeri osi $x$, pri $c > 0$ v desno; če je predpis zapisan kot $\sin(bx - p)$, moramo $b$ najprej izpostaviti in dobimo $c = \frac{p}{b}$. Število $A$ graf raztegne v smeri osi $y$, amplituda je $|A|$, pri $A < 0$ pa se graf še zrcali. Število $d$ graf premakne v smeri osi $y$, premica $y = d$ je srednja črta, zaloga vrednosti pa je $[d - |A|, d + |A|]$.« -/
theorem ustno3 (A b c d : ℝ) (hA : A ≠ 0) (hb : b ≠ 0) :
    OsnovnaPerioda (fun x => A * sin (b * (x - c)) + d) (2 * π / |b|) ∧ Niha (fun x => A * sin (b * (x - c)) + d) d |A| ∧
    range (fun x => A * sin (b * (x - c)) + d) = Icc (d - |A|) (d + |A|) ∧
    slika 1 1 0 d '' (slika 1 A 0 0 '' (slika 1 1 c 0 '' (slika (1 / b) 1 0 0 '' graf sin))) =
      graf (fun x => A * sin (b * (x - c)) + d) ∧
    slika 1 (-1) 0 0 '' graf (fun x => |A| * sin x) = graf (fun x => -|A| * sin x) ∧
    ∀ p x, sin (b * x - p) = sin (b * (x - p / b)) := by
  obtain ⟨h1, h2, h3⟩ := val_s A b c d _ _ hA hb (fun _ => rfl) rfl rfl
  exact ⟨h1, h2, h3, vrstni_red A b c d hb, (drsnik_a A hA).2.1, fun p x => (izpostavi b p x hb).1⟩
/-- Predpostavki trditve `ustno3` se dasta izpolniti. -/
example := ustno3 (-3) 2 1 1 (by norm_num) two_ne_zero
/-- Bolj natančno, korak 1 (b > 0): graf sin(bx) je graf sinusa, skrčen s faktorjem 1/|b|; graf sin(−bx) je skrčen s
faktorjem 1/|−b| in še zrcaljen čez os y.
trditev: MAT-SS-3/grafi-kotnih-funkcij#red-krcenje
besedilo: »skrčiš v smeri osi $x$ s faktorjem $\frac{1}{|b|}$ (pri $b < 0$ še zrcališ čez os $y$),« -/
theorem red_krcenje (b : ℝ) (hb : 0 < b) : slika (1 / |b|) 1 0 0 '' graf sin = graf (fun x => sin (b * x)) ∧
    slika (-1) 1 0 0 '' (slika (1 / |-b|) 1 0 0 '' graf sin) = graf fun x => sin (-b * x) := by
  have e : slika (1 / b) 1 0 0 '' graf sin = graf fun x => sin (b * x) :=
    slika_je _ _ _ _ (one_div_ne_zero hb.ne') fun x => by rw [show b * (1 / b * x + 0) = x by field_simp; ring]; ring
  rw [abs_neg, abs_of_pos hb, e]
  exact ⟨rfl, slika_je _ _ _ _ (by norm_num) fun x => by ring_nf⟩
/-- Predpostavka trditve `red_krcenje` se da izpolniti. -/
example := red_krcenje 2 two_pos
/-- Bolj natančno, korak 3 (A > 0): graf A·f je graf f, v smeri osi y raztegnjen s faktorjem |A|; graf −A·f je raztegnjen s
faktorjem |−A| in še zrcaljen čez os x.
trditev: MAT-SS-3/grafi-kotnih-funkcij#red-razteg
besedilo: »raztegneš v smeri osi $y$ s faktorjem $|A|$ (pri $A < 0$ še zrcališ čez os $x$),« -/
theorem red_razteg (f : ℝ → ℝ) (A : ℝ) (hA : 0 < A) : slika 1 |A| 0 0 '' graf f = graf (fun x => A * f x) ∧
    slika 1 (-1) 0 0 '' (slika 1 |-A| 0 0 '' graf f) = graf fun x => -A * f x := by
  have e : slika 1 A 0 0 '' graf f = graf fun x => A * f x := slika_je _ _ _ _ one_ne_zero fun x => by ring_nf
  rw [abs_neg, abs_of_pos hA, e]
  exact ⟨rfl, slika_je _ _ _ _ one_ne_zero fun x => by ring_nf⟩
/-- Predpostavka trditve `red_razteg` se da izpolniti. -/
example := red_razteg sin 2 two_pos
/-- Bolj natančno: premik za c pred krčenjem z 1/b da sin(b(x − c/b)), torej premik c/b.
trditev: MAT-SS-3/grafi-kotnih-funkcij#red-zamenjan
besedilo: »Če premakneš pred krčenjem, se skrči tudi premik: dobiš $\frac{c}{b}$ namesto $c$.« -/
theorem red_zamenjan (b c : ℝ) (hb : b ≠ 0) :
    slika (1 / b) 1 0 0 '' (slika 1 1 c 0 '' graf sin) = graf fun x => sin (b * (x - c / b)) := by
  rw [slika_je (g := fun x => sin (x - c)) _ _ _ _ one_ne_zero fun x => by ring_nf]
  exact slika_je _ _ _ _ (one_div_ne_zero hb) fun x => by
    rw [show b * (1 / b * x + 0 - c / b) = x - c by field_simp; ring]; ring
/-- Predpostavka trditve `red_zamenjan` se da izpolniti. -/
example := red_zamenjan 2 (π / 2) two_ne_zero
/-- Drugače, na sliki: val f(x) = 2 sin(2(x − π/4)) + 1 ima pri π/4, π/2, 3π/4, π, 5π/4 višine 1, 3, 1, −1, 1
(razmik četrtine periode π/4); kosinus začne v vrhu: cos 0 = 1, cos(π/2) = 0, cos π = −1, cos(3π/2) = 0,
cos 2π = 1.
trditev: MAT-SS-3/grafi-kotnih-funkcij#na-sliki
besedilo: »Val se začne pri $x = c = \frac{\pi}{4}$ na srednji črti $y = 1$. Perioda je $\pi$, zato so točke narazen za $\frac{\pi}{4}$: pri $\frac{\pi}{4}$, $\frac{\pi}{2}$, $\frac{3\pi}{4}$, $\pi$ in $\frac{5\pi}{4}$. Njihove višine so $1$, $3$, $1$, $-1$, $1$.« -/
theorem na_sliki :
    2 * sin (2 * (π / 4 - π / 4)) + 1 = 1 ∧ 2 * sin (2 * (π / 2 - π / 4)) + 1 = 3 ∧
    2 * sin (2 * (3 * π / 4 - π / 4)) + 1 = 1 ∧ 2 * sin (2 * (π - π / 4)) + 1 = -1 ∧
    2 * sin (2 * (5 * π / 4 - π / 4)) + 1 = 1 ∧
    cos 0 = 1 ∧ cos (π / 2) = 0 ∧ cos π = -1 ∧ cos (3 * π / 2) = 0 ∧ cos (2 * π) = 1 := by
  refine ⟨by simp, ?_, ?_, ?_, ?_, cos_zero, cos_pi_div_two, cos_pi, tabela.2.2.2.1.2, cos_two_pi⟩
  · rw [show 2 * (π / 2 - π / 4) = π / 2 by ring, sin_pi_div_two]; norm_num
  · rw [show 2 * (3 * π / 4 - π / 4) = π by ring, sin_pi]; norm_num
  · rw [show 2 * (π - π / 4) = 3 * π / 2 by ring, tabela.2.2.2.1.1]; norm_num
  · rw [show 2 * (5 * π / 4 - π / 4) = 2 * π by ring, sin_two_pi]; norm_num

/-! ## Preveri se -/

/-- Preveri se 2: narisani val f(x) = 3 sin(π/2·x) + 1 gre skozi (0; 1), (1; 4), (3; −2), (5; 4) in ima osnovno
periodo 5 − 1 = 4; napačni odgovori: b = π/2 ≈ 1,6, pol periode 3 − 1 = 2, 4 − (−2) = 6 = 2|A|, |A| = 3.
trditev: MAT-SS-3/grafi-kotnih-funkcij#preveri2
besedilo: »Zaporedna vrhova sta pri $x = 1$ in $x = 5$, zato je $T = 5 - 1 = 4$. Od vrha do dna pri $x = 3$ je pol periode. Narisana je $f(x) = 3\sin\left(\frac{\pi}{2}x\right) + 1$.« -/
theorem preveri2 :
    3 * sin (π / 2 * 0) + 1 = 1 ∧ 3 * sin (π / 2 * 1) + 1 = 4 ∧ 3 * sin (π / 2 * 3) + 1 = -2 ∧
    3 * sin (π / 2 * 5) + 1 = 4 ∧ OsnovnaPerioda (fun x => 3 * sin (π / 2 * x) + 1) 4 ∧ (5 : ℝ) - 1 = 4 ∧
    (1.55 : ℝ) < π / 2 ∧ π / 2 < 1.65 ∧ (3 : ℝ) - 1 = 2 ∧ (4 : ℝ) - (-2) = 6 ∧ (6 : ℝ) / 2 = 3 := by
  have hp := pi_pos
  have p1 := pi_gt_d6; have p2 := pi_lt_d6
  have h := (splosna_sinus 3 (π / 2) 0 1 (by norm_num) (by positivity)).1
  rw [abs_of_pos (by positivity : (0 : ℝ) < π / 2), show 2 * π / (π / 2) = 4 by field_simp; ring] at h
  simp only [sub_zero] at h
  refine ⟨by simp, ?_, ?_, ?_, h, by norm_num, by linarith, by linarith, by norm_num, by norm_num, by norm_num⟩
  · rw [mul_one, sin_pi_div_two]; norm_num
  · rw [show π / 2 * 3 = 3 * π / 2 by ring, tabela.2.2.2.1.1]; norm_num
  · rw [show π / 2 * 5 = π / 2 + (1 : ℤ) * (2 * π) by push_cast; ring, sin_add_int_mul_two_pi,
      sin_pi_div_two]; norm_num
/-- Preveri se 1, razlaga: −2 sin x niha z amplitudo |−2| = 2 (ne −2); graf je zrcalna slika grafa 2 sin x čez os x.
trditev: MAT-SS-3/grafi-kotnih-funkcij#preveri1-amplituda
besedilo: »Amplituda je razdalja od srednje črte do vrha, zato je $|A| = 2$. Minus graf le zrcali čez os $x$.« -/
theorem preveri1_amplituda : Niha (fun x => -2 * sin x) 0 |-2| ∧ |(-2 : ℝ)| = 2 ∧ ¬ Niha (fun x => -2 * sin x) 0 (-2) ∧
    slika 1 (-1) 0 0 '' graf (fun x => 2 * sin x) = graf fun x => -2 * sin x := by
  have h := (val_s (g := fun x => -2 * sin x) (-2) 1 0 0 _ _ (by norm_num) one_ne_zero (fun x => by ring_nf) rfl rfl).2.1
  refine ⟨h, by norm_num, fun h' => ?_, slika_je _ _ _ _ one_ne_zero fun x => by ring_nf⟩
  have := ((niha_iff h _ _).mp h').2; norm_num at this
/-- Preveri se 1, razlaga: x + π/2 = x − (−π/2), graf sin(x + π/2) je graf sinusa, premaknjen za π/2 v levo.
trditev: MAT-SS-3/grafi-kotnih-funkcij#preveri1-levo
besedilo: »Velja $x + \frac{\pi}{2} = x - \left(-\frac{\pi}{2}\right)$, zato gre graf v levo.« -/
theorem preveri1_levo : (∀ x, x + π / 2 = x - (-(π / 2))) ∧
    slika 1 1 (-(π / 2)) 0 '' graf sin = graf fun x => sin (x + π / 2) :=
  ⟨fun x => by ring, slika_je _ _ _ _ one_ne_zero fun x => by ring_nf⟩
/-- Preveri se 1, razlaga: sin(π/2) = 1, cos 0 = 1; cos x = sin(x + π/2), graf kosinusa je graf sinusa, premaknjen za π/2 v
levo.
trditev: MAT-SS-3/grafi-kotnih-funkcij#preveri1-kosinus
besedilo: »Sinus ima vrh pri $\frac{\pi}{2}$, kosinus pri $0$, sicer sta vala enaka. Zato je $\cos x = \sin\left(x + \frac{\pi}{2}\right)$.« -/
theorem preveri1_kosinus : sin (π / 2) = 1 ∧ cos 0 = 1 ∧ (∀ x, cos x = sin (x + π / 2)) ∧
    slika 1 1 (-(π / 2)) 0 '' graf sin = graf cos :=
  ⟨sin_pi_div_two, cos_zero, fun x => (sin_add_pi_div_two x).symm, slika_je _ _ _ _ one_ne_zero fun x => by
    rw [← sin_add_pi_div_two]; ring_nf⟩
/-- Preveri se 2, razlaga odgovora 1,6: b = 2π/T = π/2 ≈ 1,57 pri T = 4; to ni osnovna perioda vala.
trditev: MAT-SS-3/grafi-kotnih-funkcij#preveri2-b
besedilo: »To je $b = \frac{2\pi}{T} = \frac{\pi}{2} \approx 1{,}57$.« -/
theorem preveri2_b : 2 * π / 4 = π / 2 ∧ |π / 2 - 1.57| < 0.005 ∧ OsnovnaPerioda (fun x => 3 * sin (π / 2 * x) + 1) 4 ∧
    ¬ OsnovnaPerioda (fun x => 3 * sin (π / 2 * x) + 1) (π / 2) := by
  have h := preveri2.2.2.2.2.1
  have p1 := pi_gt_d6; have p2 := pi_lt_d6
  refine ⟨by ring, by rw [abs_lt]; constructor <;> linarith, h, fun h' => ?_⟩
  have := (perioda_iff h _).mp h'; linarith
/-- Preveri se 3, razlaga: osnovna perioda sin(2x − π/3) je 2π/2 = π; množenje bi dalo 2·2π = 4π ≠ π.
trditev: MAT-SS-3/grafi-kotnih-funkcij#preveri3-perioda
besedilo: »Periodo si pomnožil z $2$. Korak (1) je pravilen: $T = \frac{2\pi}{2} = \pi$.« -/
theorem preveri3_perioda : OsnovnaPerioda (fun x => sin (2 * x - π / 3)) (2 * π / 2) ∧ 2 * π / 2 = π ∧
    2 * (2 * π) ≠ π :=
  ⟨(val_s 1 2 (π / 6) 0 _ 1 one_ne_zero two_ne_zero (fun x => by ring_nf) (by rw [abs_two]) abs_one).1, by ring,
    by linarith [pi_pos] |> fun h : π < 2 * (2 * π) => h.ne'⟩
/-- Preveri se 3, razlaga: graf f(x − c) je pri c > 0 graf f, premaknjen v desno; premik grafa sin 2x je π/6 (ne π/3) v
desno.
trditev: MAT-SS-3/grafi-kotnih-funkcij#preveri3-smer
besedilo: »Pri $x - c$ s $c > 0$ gre graf v desno; napaka je v velikosti premika, ne v smeri.« -/
theorem preveri3_smer (f : ℝ → ℝ) (c : ℝ) (hc : 0 < c) : slika 1 1 c 0 '' graf f = graf (fun x => f (x - c)) ∧
    (∀ x, x < x + c) ∧ slika 1 1 (π / 6) 0 '' graf (fun x => sin (2 * x)) = graf (fun x => sin (2 * x - π / 3)) ∧
    0 < π / 6 ∧ π / 6 ≠ π / 3 :=
  ⟨slika_je _ _ _ _ one_ne_zero fun x => by ring_nf, fun x => by linarith,
    slika_je _ _ _ _ one_ne_zero fun x => by ring_nf, by positivity, fun h => by linarith [pi_pos]⟩
/-- Predpostavka trditve `preveri3_smer` se da izpolniti. -/
example := preveri3_smer sin 1 one_pos
/-- Preveri se 3, odgovor: 2x − π/3 = 2(x − π/6); graf je graf sin 2x, premaknjen za π/6 v desno; osnovna perioda je π.
trditev: MAT-SS-3/grafi-kotnih-funkcij#preveri3-odgovor
besedilo: »$2x - \frac{\pi}{3} = 2\left(x - \frac{\pi}{6}\right)$, zato je $c = \frac{\pi}{6}$: premik za $\frac{\pi}{6}$ v desno. Korak (1) je pravilen.« -/
theorem preveri3_odgovor : (∀ x, 2 * x - π / 3 = 2 * (x - π / 6)) ∧
    slika 1 1 (π / 6) 0 '' graf (fun x => sin (2 * x)) = graf (fun x => sin (2 * x - π / 3)) ∧
    OsnovnaPerioda (fun x => sin (2 * x - π / 3)) π :=
  ⟨fun x => by ring, (preveri3_smer sin 1 one_pos).2.2.1, by simpa using preveri3_perioda.1⟩
/-- Preveri se 4: svetlost s(t) = 40 cos(πt) + 50 niha od 50 − 40 = 10 do 50 + 40 = 90 odstotkov; najmanjša
svetlost 10 % je dosežena pri t = 1.
trditev: MAT-SS-3/grafi-kotnih-funkcij#preveri4
besedilo: »$|A| = 40$ in $d = 50$, zato svetlost niha od $50 - 40 = 10$ do $50 + 40 = 90$ odstotkov.« -/
theorem preveri4 : range (fun t => 40 * cos (π * (t - 0)) + 50) = Icc 10 90 ∧
    40 * cos (π * (1 - 0)) + 50 = 10 ∧ (50 : ℝ) - 40 = 10 ∧ (50 : ℝ) + 40 = 90 := by
  have r := (zaloga_mnozica 40 π 0 50 (by norm_num) pi_ne_zero).2
  rw [show |(40 : ℝ)| = 40 by norm_num] at r
  refine ⟨by rw [r]; norm_num, by rw [sub_zero, mul_one, cos_pi]; norm_num, by norm_num, by norm_num⟩

/-! ## Primeri izpolnljivosti (izrek, uporabljen na konkretnih vrednostih) -/
/-- Predpostavke trditve `matura3a` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  matura3a.2.2.2.2.2.2.2.2.2.2.2.2 6.1 (by norm_num)
    (by rw [show π / 6.2 * (9.2 - 6.1) = π / 2 by ring]; exact sin_pi_div_two)
/-- Preveri se 4, razlaga odgovora −40: −40 je najmanjša vrednost 40 cos(πt) brez premika d = 50; svetlost
40 cos(πt) + 50 je vedno pozitivna, njena najmanjša vrednost je 10.
trditev: MAT-SS-3/grafi-kotnih-funkcij#preveri4-premik
besedilo: »Prezrl si premik $d = 50$: ves val je dvignjen za $50$. Negativne svetlosti ni.« -/
theorem preveri4_premik : IsLeast (range fun t => 40 * cos (π * t)) (-40) ∧
    slika 1 1 0 50 '' graf (fun t => 40 * cos (π * t)) = graf (fun t => 40 * cos (π * t) + 50) ∧
    (∀ t, 0 < 40 * cos (π * t) + 50) ∧ IsLeast (range fun t => 40 * cos (π * t) + 50) 10 := by
  have h (d : ℝ) := (val_k (g := fun t => 40 * cos (π * t) + d) 40 π 0 d _ 40 (by norm_num) pi_ne_zero
    (fun x => by ring_nf) rfl (by norm_num)).2.1.2
  refine ⟨by simpa using h 0, slika_je _ _ _ _ one_ne_zero fun x => by ring_nf,
    fun t => by linarith [neg_one_le_cos (π * t)], ?_⟩
  have := h 50; norm_num at this; exact this
/-- Predpostavka trditve `primer1` se da izpolniti (x = 3π/2). -/
example := primer1.2.2.2.2.2.1 (3 * π / 2) ⟨by positivity, by linarith [pi_pos]⟩
/-- Predpostavki trditve `primer2` se dasta izpolniti (x = π/2). -/
example := primer2.2.2.2.2.2.1 (π / 2) (by positivity) (by rw [primer2.2.2.2.2.2.2.2.1, primer2.2.2.2.2.2.2.2.2])
/-- Predpostavki trditve `primer4_premiki` se dasta izpolniti (c = 1). -/
example := primer4_premiki.2 1 one_pos (fun _ => rfl)
/-- Predpostavki trditve `matura2` se dasta izpolniti (x = 0). -/
example := And.intro (matura2.2.2.2.2.2.2.1 0 ⟨le_rfl, pi_pos.le⟩) (matura2.2.2.2.2.2.2.2.2.2.1 0 ⟨le_rfl, pi_pos.le⟩)
/-- Predpostavka trditve `matura3d` se da izpolniti (t = 6,1). -/
example := matura3d.1 6.1 (by norm_num)

end Evklid.Lekcije.MAT_SS_3.GrafiKotnihFunkcij
