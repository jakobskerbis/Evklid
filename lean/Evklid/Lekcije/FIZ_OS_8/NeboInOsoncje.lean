/-
vir: content/lessons/FIZ-OS-8/nebo-in-osoncje.md
sha256: 1d50c0517f860f05ce48bf3eaa43a2b7ab010ae817e0d168bed88c9a67c57c77
Model: vrtenje in kroženje sta enakomerna. Lega Lune je del poti p (0 = mlaj, 1/4 = prvi krajec, 1/2 = ščip,
3/4 = zadnji krajec), štet od smeri proti Soncu: v ravnini s Zemljo v izhodišču in Soncem v (R, 0) je Luna v
(r·cos 2πp, r·sin 2πp), 0 < r < R. Osvetljeni del vidnega kroga je (1 − cos 2πp)/2 (krogla, osvetljena od daleč).
Sonce je najvišje ob 12. uri, Luna za p dneva pozneje, torej ob 12 + 24p, vzide pa 6 h prej (dan in noč po 12 h, vzhod
Sonca ob 6., zahod ob 18. uri). Navidezna velikost telesa s premerom D na razdalji d je kot 2·arctan(D/(2d)).
Ure, dnevi, km in cm so števila v enoti naloge; »približno« je meja napake v izreku.
Ni v Leanu: opazovani podatki (trajanja, razdalje, nagib osi, razmerje 400) so vzeti iz lekcije; letni časi, zakaj mrk ni
vsak mesec (nagib 5°), senca in polsenca, barva Lune ob mrku, leva in desna polovica, ista stran Lune, viden del Zemlje pri
mrkih, zapisi na sliki in v simulaciji, poskusi, navodila, zgodba o palačinkah.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_OS_8.NeboInOsoncje

open Real

/-- Osvetljeni del vidnega kroga Lune na delu poti p od mlaja. -/
noncomputable def osvetljeno (p : ℝ) : ℝ := (1 - cos (2 * π * p)) / 2

/-- Lega Lune (Zemlja v izhodišču, Sonce v (R, 0)). -/
noncomputable def lega (r p : ℝ) : ℝ × ℝ := (r * cos (2 * π * p), r * sin (2 * π * p))

/-- Ura, ko je Luna najvišje (12 = opoldne, 24 = polnoč). -/
noncomputable def najvisje (p : ℝ) : ℝ := 12 + 24 * p

/-- Ura, ko Luna vzide. -/
noncomputable def vzid (p : ℝ) : ℝ := najvisje p - 6

/-- Povprečni čas od ščipa do ščipa (dnevi). -/
noncomputable def T : ℝ := 29.5

/-- pomozno -/
theorem pol : 2 * π * (1 / 2) = π := by ring
/-- pomozno -/
theorem cetrt : 2 * π * (1 / 4) = π / 2 := by ring
/-- pomozno -/
theorem tri_cetrt : cos (2 * π * (3 / 4)) = 0 := by
  have : 2 * π * (3 / 4) = π / 2 + π := by ring
  rw [this, cos_add_pi, cos_pi_div_two, neg_zero]

/-! ## Vrtenje in kroženje Zemlje -/

/-- Razlaga 1: enakomerno vrtenje φ(t) = ω·t s polnim obratom v 24 h ima 15° na uro.
trditev: FIZ-OS-8/nebo-in-osoncje#zavrti-se
besedilo: »V $24\,\mathrm{h}$ se Zemlja zavrti za $360^\circ$, torej v eni uri za $15^\circ$.« -/
theorem zavrti_se (ω : ℝ) (h : ω * 24 = 360) : ω * 1 = 15 := by linarith

example := zavrti_se 15 (by norm_num)

/-- Razlaga 2: leto (365 dni in 6 ur) je 365,25 dneva, približno 365-krat dlje od dneva.
trditev: FIZ-OS-8/nebo-in-osoncje#leto
besedilo: »Pot okoli Sonca, $365$-krat dlje.« -/
theorem leto : ((365 : ℝ) * 24 + 6) / 24 = 365.25 ∧ |((365 : ℝ) * 24 + 6) / 24 - 365| < 0.5 := by
  norm_num [abs_lt]

/-! ## Lunine mene -/

/-- Mlaj (p = 0): Luna je med Zemljo in Soncem, osvetljenega dela ne vidimo, najvišje je opoldne.
trditev: FIZ-OS-8/nebo-in-osoncje#mlaj
besedilo: »mlaj | med Zemljo in Soncem | nič (temna stran) | opoldne« -/
theorem mlaj (r R : ℝ) (hr : 0 < r) (hR : r < R) :
    lega r 0 = (r, 0) ∧ (0 < r ∧ r < R) ∧ osvetljeno 0 = 0 ∧ najvisje 0 = 12 := by
  refine ⟨by simp [lega], ⟨hr, hR⟩, by simp [osvetljeno], by simp [najvisje]⟩

example := mlaj 384000 150000000 (by norm_num) (by norm_num)

/-- Ščip (p = 1/2): Zemlja (0) je med Luno (−r) in Soncem (R), osvetljen je ves krog, najvišje je ob 24. uri.
trditev: FIZ-OS-8/nebo-in-osoncje#scip
besedilo: »ščip (polna Luna) | Zemlja je med Luno in Soncem | ves krog | opolnoči« -/
theorem scip (r R : ℝ) (hr : 0 < r) (hR : r < R) :
    lega r (1 / 2) = (-r, 0) ∧ (-r < 0 ∧ 0 < R) ∧ osvetljeno (1 / 2) = 1 ∧ najvisje (1 / 2) = 24 := by
  refine ⟨?_, ⟨by linarith, by linarith⟩, ?_, by norm_num [najvisje]⟩
  · unfold lega; rw [pol]; simp
  · unfold osvetljeno; rw [pol]; norm_num

example := scip 384000 150000000 (by norm_num) (by norm_num)

/-- Med mlajem in ščipom se osvetljeni del veča, med ščipom in mlajem manjša.
trditev: FIZ-OS-8/nebo-in-osoncje#raste-pojema
besedilo: »Med mlajem in ščipom Luna **raste** (osvetljeni del se veča), med ščipom in mlajem **pojema**.« -/
theorem raste_pojema (p q : ℝ) (h : p < q) :
    (0 ≤ p → q ≤ 1 / 2 → osvetljeno p < osvetljeno q) ∧ (1 / 2 ≤ p → q ≤ 1 → osvetljeno q < osvetljeno p) := by
  have hp := pi_pos
  constructor
  · intro h0 h1
    have : cos (2 * π * q) < cos (2 * π * p) :=
      cos_lt_cos_of_nonneg_of_le_pi (by positivity) (by nlinarith) (by nlinarith)
    unfold osvetljeno; linarith
  · intro h0 h1
    have : cos (2 * π * p) < cos (2 * π * q) := by
      rw [← cos_two_pi_sub (2 * π * p), ← cos_two_pi_sub (2 * π * q)]
      exact cos_lt_cos_of_nonneg_of_le_pi (by nlinarith) (by nlinarith) (by nlinarith)
    unfold osvetljeno; linarith

example := (raste_pojema 0.1 0.3 (by norm_num)).1 (by norm_num) (by norm_num)

/-- Premisli: v enem tednu Luna naredi približno četrt poti (7/29,5), iz prvega krajca pride v ščip na nasprotno stran kot
Sonce in vzide ob 18. uri.
trditev: FIZ-OS-8/nebo-in-osoncje#cez-teden
besedilo: »Ščip. Luna v enem tednu naredi še četrt poti in pride na nasprotno stran Zemlje kot Sonce. Zato vzide ob sončnem zahodu.« -/
theorem cez_teden (r : ℝ) : |7 / T - 1 / 4| < 0.015 ∧ (1 : ℝ) / 4 + 1 / 4 = 1 / 2 ∧ osvetljeno (1 / 2) = 1 ∧
    lega r (1 / 2) = (-r, 0) ∧ vzid (1 / 2) = 18 := by
  refine ⟨by norm_num [T, abs_lt], by norm_num, ?_, ?_, by norm_num [vzid, najvisje]⟩
  · unfold osvetljeno; rw [pol]; norm_num
  · unfold lega; rw [pol]; simp

/-- Uganka: Luna vsak dan naredi 1/29,5 poti, zato vzide vsak dan približno 50 minut pozneje (na 2 minuti); teden po ščipu
vzide okoli polnoči (na pol ure).
trditev: FIZ-OS-8/nebo-in-osoncje#uganka
besedilo: »Ker se Luna vsak dan premakne naprej po svoji poti, vzide vsak dan skoraj eno uro (približno $50$ minut) pozneje, zato bo takrat vzšla šele okoli polnoči« -/
theorem uganka (p : ℝ) : (vzid (p + 1 / T) - vzid p) * 60 < 60 ∧ |(vzid (p + 1 / T) - vzid p) * 60 - 50| < 2 ∧
    |vzid (1 / 2 + 7 / T) - 24| < 0.5 := by
  have e : vzid (p + 1 / T) - vzid p = 24 / T := by unfold vzid najvisje; ring
  rw [e]
  norm_num [vzid, najvisje, T, abs_lt]

/-! ## Primer 1: vrtenje Zemlje -/

/-- Primer 1, obrazec: kot je sorazmeren s časom, v 24 h je 360°.
trditev: FIZ-OS-8/nebo-in-osoncje#formula-1
besedilo: »$\varphi = \dfrac{360^\circ}{24\,\mathrm{h}} \cdot t$« -/
theorem formula_1 (φ : ℝ → ℝ) (ω : ℝ) (h : ∀ t, φ t = ω * t) (h24 : φ 24 = 360) (t : ℝ) : φ t = 360 / 24 * t := by
  have : ω = 360 / 24 := by have := h 24; rw [h24] at this; linarith
  rw [h, this]

example := formula_1 (fun t => 15 * t) 15 (fun _ => rfl) (by norm_num) 3

/-- Primer 1, 1. korak: 24 enakih kotov sestavi 360°.
trditev: FIZ-OS-8/nebo-in-osoncje#pecivo-1
besedilo: »V eni uri se Zemlja zavrti za $\dfrac{360^\circ}{24} = 15^\circ$, ker se cel krog enakomerno porazdeli na $24$ ur.« -/
theorem pecivo_1 (x : ℝ) : (∑ _i : Fin 24, x = 360 ↔ x = 360 / 24) ∧ (360 : ℝ) / 24 = 15 := by
  refine ⟨?_, by norm_num⟩
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  push_cast
  constructor <;> intro h <;> linarith

/-- Primer 1, 2. korak.
trditev: FIZ-OS-8/nebo-in-osoncje#pecivo-2
besedilo: »V treh urah: $\varphi = 15^\circ \cdot 3 = 45^\circ$.« -/
theorem pecivo_2 : (360 : ℝ) / 24 * 3 = 15 * 3 ∧ (15 : ℝ) * 3 = 45 := by norm_num

/-- Primer 1, odgovor: 45° je osmina obrata.
trditev: FIZ-OS-8/nebo-in-osoncje#pecivo-3
besedilo: »Odgovor: Zemlja se je zavrtela za $45^\circ$, osmino obrata.« -/
theorem pecivo_3 (φ : ℝ → ℝ) (ω : ℝ) (h : ∀ t, φ t = ω * t) (h24 : φ 24 = 360) : φ 3 = 45 ∧ φ 3 = 1 / 8 * 360 := by
  rw [formula_1 φ ω h h24]; norm_num

example := pecivo_3 (fun t => 15 * t) 15 (fun _ => rfl) (by norm_num)

/-! ## Primera 2 in 4: model na mizi -/

/-- Primer 2, 1. korak: če je razdalja d₀ enaka 30 premerom D₀, je v modelu (merilo k) razdalja 30 premerov modela.
trditev: FIZ-OS-8/nebo-in-osoncje#model-1
besedilo: »Razdalja je $30$-krat daljša od premera Zemlje, zato premer v modelu pomnožimo s $30$.« -/
theorem model_1 (D₀ d₀ D d k : ℝ) (h : d₀ = 30 * D₀) (hD : D = k * D₀) (hd : d = k * d₀) : d = 30 * D := by
  rw [hd, h, hD]; ring

example := model_1 12800 384000 8 240 (1 / 1600) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 2, 2. korak.
trditev: FIZ-OS-8/nebo-in-osoncje#model-2
besedilo: »$d = 30 \cdot 8\,\mathrm{cm} = 240\,\mathrm{cm}$.« -/
theorem model_2 (N D d : ℝ) (hd : d = N * D) (hN : N = 30) (hD : D = 8) : d = 30 * 8 ∧ d = 240 := by
  subst hd hN hD; norm_num

example := model_2 30 8 240 (by norm_num) rfl rfl

/-- Primer 2, odgovor: 240 cm = 2,4 m, dobra 2 m.
trditev: FIZ-OS-8/nebo-in-osoncje#model-3
besedilo: »Odgovor: paradižnik postaviš $240\,\mathrm{cm}$ (dobra $2\,\mathrm{m}$) od pomaranče« -/
theorem model_3 : (30 : ℝ) * 8 = 240 ∧ (240 : ℝ) / 100 = 2.4 ∧ (2 : ℝ) < 2.4 ∧ (2.4 : ℝ) < 2.5 := by norm_num

/-- Primer 4, 2. korak: x cm je x/100 m.
trditev: FIZ-OS-8/nebo-in-osoncje#model-metri
besedilo: »Rezultat bo v centimetrih, za metre deliš s $100$.« -/
theorem model_metri (cm m x y : ℝ) (hcm : 0 < cm) (h : m = 100 * cm) : x * cm = y * m ↔ y = x / 100 := by
  rw [h]
  constructor
  · intro e
    have : cm * (x - 100 * y) = 0 := by linarith
    linarith [(mul_eq_zero.mp this).resolve_left hcm.ne']
  · rintro rfl; ring

example := model_metri 0.01 1 94400 944 (by norm_num) (by norm_num)

/-- Primer 4: 11 800 premerov po 8 cm je 94 400 cm = 944 m, 56 m manj od kilometra.
trditev: FIZ-OS-8/nebo-in-osoncje#model-sonce
besedilo: »$d = 94\,400\,\mathrm{cm} = 944\,\mathrm{m}$, skoraj kilometer.« -/
theorem model_sonce : (11800 : ℝ) * 8 = 94400 ∧ (94400 : ℝ) / 100 = 944 ∧ (944 : ℝ) < 1000 ∧ (1000 : ℝ) - 944 = 56 := by
  norm_num

/-! ## Primer 3: od Luninega mrka do Sončevega -/

/-- Primer 3, obrazec: Luna je med Zemljo in Soncem (na njuni črti, na Sončevi strani) med ščipoma (1/2 < p < 3/2) le pri
p = 1 (mlaj); od ščipa do tja je pol poti, torej T/2.
trditev: FIZ-OS-8/nebo-in-osoncje#formula-3
besedilo: »Sončev mrk je lahko le ob mlaju, mlaj je pol poti po ščipu: $\Delta t = \dfrac{T}{2}$« -/
theorem formula_3 (r p : ℝ) (hr : 0 < r) (h₁ : 1 / 2 < p) (h₂ : p < 3 / 2) :
    (lega r p = (r, 0) ↔ p = 1) ∧ (p = 1 → (p - 1 / 2) * T = T / 2) := by
  have hp := pi_pos
  refine ⟨⟨fun h => ?_, fun h => ?_⟩, fun h => by rw [h]; ring⟩
  · have h3 : r * cos (2 * π * p) = r := congrArg Prod.fst h
    have h4 : cos (2 * π * p) = 1 := by
      have : r * (cos (2 * π * p) - 1) = 0 := by linarith
      linarith [(mul_eq_zero.mp this).resolve_left hr.ne']
    obtain ⟨n, hn⟩ := (cos_eq_one_iff _).mp h4
    have h5 : (n : ℝ) = p := by
      have : 2 * π * ((n : ℝ) - p) = 0 := by linarith
      linarith [(mul_eq_zero.mp this).resolve_left (by positivity)]
    rw [← h5] at h₁ h₂ ⊢
    have h6 : (0 : ℝ) < n := by linarith
    have h7 : (n : ℝ) < 2 := by linarith
    have h6' : (0 : ℤ) < n := by exact_mod_cast h6
    have h7' : n < 2 := by exact_mod_cast h7
    have : n = 1 := by omega
    rw [this]; norm_num
  · subst h; simp [lega]

example := formula_3 1 1 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, 1. korak: Zemlja je med Soncem in Luno natanko, ko je osvetljen ves vidni krog (ščip, 0 ≤ p < 1).
trditev: FIZ-OS-8/nebo-in-osoncje#mrk-1
besedilo: »Lunin mrk je, ko je Zemlja med Soncem in Luno. Takrat vidimo vso osvetljeno polovico, torej je bil **ščip**.« -/
theorem mrk_1 (r p : ℝ) (hr : 0 < r) (h₀ : 0 ≤ p) (h₁ : p < 1) :
    (lega r p = (-r, 0) ↔ p = 1 / 2) ∧ (osvetljeno p = 1 ↔ p = 1 / 2) := by
  have hp := pi_pos
  have key : cos (2 * π * p) = -1 → p = 1 / 2 := by
    intro h
    obtain ⟨n, hn⟩ := cos_eq_neg_one_iff.mp h
    have h5 : (n : ℝ) + 1 / 2 = p := by
      have : 2 * π * ((n : ℝ) + 1 / 2 - p) = 0 := by linarith
      linarith [(mul_eq_zero.mp this).resolve_left (by positivity)]
    have h6 : (-1 : ℝ) < n := by linarith
    have h7 : (n : ℝ) < 1 := by linarith
    have h6' : (-1 : ℤ) < n := by exact_mod_cast h6
    have h7' : n < 1 := by exact_mod_cast h7
    have : n = 0 := by omega
    rw [this] at h5; push_cast at h5; linarith
  refine ⟨⟨fun h => key ?_, fun h => ?_⟩, ⟨fun h => key ?_, fun h => ?_⟩⟩
  · have h3 : r * cos (2 * π * p) = -r := congrArg Prod.fst h
    have : r * (cos (2 * π * p) + 1) = 0 := by linarith
    linarith [(mul_eq_zero.mp this).resolve_left hr.ne']
  · rw [h]; unfold lega; rw [pol]; simp
  · unfold osvetljeno at h; linarith
  · rw [h]; unfold osvetljeno; rw [pol]; norm_num

example := mrk_1 1 (1 / 2) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, 2. korak: mlaj je pol poti po ščipu (p = 1/2 + 1/2), Luna je spet v smeri Sonca.
trditev: FIZ-OS-8/nebo-in-osoncje#mrk-2
besedilo: »Sončev mrk zahteva Luno med Soncem in Zemljo, torej **mlaj**, ki je pol poti naprej.« -/
theorem mrk_2 (r : ℝ) : lega r (1 / 2 + 1 / 2) = lega r 0 ∧ lega r (1 / 2 + 1 / 2) = (r, 0) ∧
    osvetljeno (1 / 2 + 1 / 2) = 0 := by
  have : (1 : ℝ) / 2 + 1 / 2 = 1 := by norm_num
  rw [this]
  simp [lega, osvetljeno]

/-- Primer 3, 3. korak.
trditev: FIZ-OS-8/nebo-in-osoncje#mrk-3
besedilo: »$\Delta t = \dfrac{29{,}5\,\text{dneva}}{2}$, to je $14{,}75$ dneva.« -/
theorem mrk_3 (dt : ℝ) (h : dt = T / 2) : dt = 29.5 / 2 ∧ dt = 14.75 := by subst h; norm_num [T]

example := mrk_3 14.75 (by norm_num [T])

/-- Primer 3, odgovor: ko je Luna prvič po ščipu na Sončevi strani črte Sonce–Zemlja, mine približno 15 dni.
trditev: FIZ-OS-8/nebo-in-osoncje#mrk-5
besedilo: »Sončev mrk je lahko najprej čez približno $15$ dni.« -/
theorem mrk_5 (r p : ℝ) (hr : 0 < r) (h₁ : 1 / 2 < p) (h₂ : p < 3 / 2) (h : lega r p = (r, 0)) :
    |(p - 1 / 2) * T - 15| < 0.5 := by
  rw [(formula_3 r p hr h₁ h₂).2 ((formula_3 r p hr h₁ h₂).1.mp h)]
  norm_num [T, abs_lt]

example := mrk_5 1 1 (by norm_num) (by norm_num) (by norm_num) (by simp [lega])

/-! ## Povzetek -/

/-- Povzetek: 15° na uro, 360° v 24 h.
trditev: FIZ-OS-8/nebo-in-osoncje#povzetek-vrtenje
besedilo: »Zemlja se zavrti okoli osi v $24\,\mathrm{h}$ (dan in noč, $15^\circ$ na uro)« -/
theorem povzetek_vrtenje (ω : ℝ) : ω * 24 = 360 ↔ ω = 15 := by constructor <;> intro h <;> linarith

/-- Povzetek: Luna nasproti Soncu vzide ob 18. uri (zahod Sonca) in je najvišje ob 24. uri.
trditev: FIZ-OS-8/nebo-in-osoncje#povzetek-scip
besedilo: »Polna Luna je nasproti Soncu, zato vzide ob sončnem zahodu in je najvišje opolnoči.« -/
theorem povzetek_scip (r : ℝ) : lega r (1 / 2) = (-r, 0) ∧ vzid (1 / 2) = 18 ∧ najvisje (1 / 2) = 24 := by
  refine ⟨?_, by norm_num [vzid, najvisje], by norm_num [najvisje]⟩
  unfold lega; rw [pol]; simp

/-! ## Drugače: na sliki -/

/-- Mlaj: vidimo samo temno stran.
trditev: FIZ-OS-8/nebo-in-osoncje#slika-mlaj
besedilo: »**mlaj**: gledaš proti Soncu, vidiš temno stran;« -/
theorem slika_mlaj (r : ℝ) : lega r 0 = (r, 0) ∧ osvetljeno 0 = 0 := by simp [lega, osvetljeno]

/-- Prvi krajec: osvetljena je polovica vidnega kroga.
trditev: FIZ-OS-8/nebo-in-osoncje#slika-prvi-krajec
besedilo: »**prvi krajec**: vidiš pol svetle, pol temne strani;« -/
theorem slika_prvi_krajec (r : ℝ) : lega r (1 / 4) = (0, r) ∧ osvetljeno (1 / 4) = 1 / 2 ∧
    1 - osvetljeno (1 / 4) = 1 / 2 := by
  unfold lega osvetljeno; rw [cetrt]; norm_num

/-- Ščip: Sonce je na nasprotni strani, osvetljen je ves krog.
trditev: FIZ-OS-8/nebo-in-osoncje#slika-scip
besedilo: »**ščip**: Sonce imaš za hrbtom, vidiš vso svetlo stran;« -/
theorem slika_scip (r : ℝ) : lega r (1 / 2) = (-r, 0) ∧ osvetljeno (1 / 2) = 1 := by
  unfold lega osvetljeno; rw [pol]; norm_num

/-- Zadnji krajec: spet polovica, Luna je na nasprotni strani kot v prvem krajcu.
trditev: FIZ-OS-8/nebo-in-osoncje#slika-zadnji-krajec
besedilo: »**zadnji krajec**: spet pol in pol, z druge strani.« -/
theorem slika_zadnji_krajec (r : ℝ) : osvetljeno (3 / 4) = 1 / 2 ∧ 1 - osvetljeno (3 / 4) = 1 / 2 ∧
    lega r (3 / 4) = -lega r (1 / 4) := by
  have hs : sin (2 * π * (3 / 4)) = -1 := by
    have : 2 * π * (3 / 4) = π / 2 + π := by ring
    rw [this, sin_add_pi, sin_pi_div_two]
  unfold osvetljeno lega
  rw [tri_cetrt, hs, cetrt]
  norm_num

/-! ## Drugače: bolj natančno -/

/-- Dva Lunina meseca: Luna naredi 1/27,3 kroga na dan, smer proti Soncu 1/365,25 kroga. Luna je spet nasproti Soncu, ko
ga prehiti za cel krog; to je po približno 29,5 dneva (na 0,05), v tem času naredi več kot cel krog.
trditev: FIZ-OS-8/nebo-in-osoncje#dva-meseca
besedilo: »**Dva Lunina meseca.** Luna obkroži Zemljo v $27{,}3$ dneva, glede na zvezde. Od ščipa do ščipa pa mine $29{,}5$ dneva. Razlika nastane, ker se Zemlja med tem premakne po svoji poti okoli Sonca in mora Luna narediti še malo več kot cel krog, da je spet nasproti Soncu.« -/
theorem dva_meseca (t : ℝ) (h : t / 27.3 - t / 365.25 = 1) : |t - 29.5| < 0.05 ∧ 1 < t / 27.3 ∧ t / 27.3 < 1.1 := by
  have : t = 27.3 * 365.25 / 337.95 := by norm_num at *; linarith
  subst this
  norm_num [abs_lt]

example := dva_meseca (27.3 * 365.25 / 337.95) (by norm_num)

/-- Navidezna velikost (kot) telesa s premerom D na razdalji d. -/
noncomputable def kot (D d : ℝ) : ℝ := 2 * arctan (D / (2 * d))

/-- Sonce: 400-krat večji premer in 400-krat večja razdalja data isti kot kot Luna; če je Luna dlje (d' > d), je njen kot
manjši od Sončevega in okoli nje ostane obroč.
trditev: FIZ-OS-8/nebo-in-osoncje#velikost
besedilo: »**Srečno naključje velikosti.** Sonce ima približno $400$-krat večji premer kot Luna in je približno $400$-krat dlje. Zato sta na nebu videti skoraj enako velika in Luna lahko natanko pokrije Sonce. Ker Lunina razdalja niha, je včasih malo predaleč: takrat ob mrku okoli Lune ostane svetel obroč (kolobarjasti mrk).« -/
theorem velikost (D d d' : ℝ) (hD : 0 < D) (hd : 0 < d) (hd' : d < d') :
    kot (400 * D) (400 * d) = kot D d ∧ kot D d' < kot (400 * D) (400 * d) := by
  have e : kot (400 * D) (400 * d) = kot D d := by
    unfold kot
    congr 2
    field_simp
  refine ⟨e, ?_⟩
  rw [e]
  unfold kot
  have : D / (2 * d') < D / (2 * d) := div_lt_div_of_pos_left hD (by positivity) (by linarith)
  linarith [arctan_strictMono this]

example := velikost 3474 384000 400000 (by norm_num) (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Kviz 2: 90/24 = 3,75; pravilno je 90/15 (ni isto).
trditev: FIZ-OS-8/nebo-in-osoncje#kviz-2-deljenje
besedilo: »To je $\dfrac{90}{24}$: kot si delil s številom ur. Deliti moraš s kotom v eni uri, $15^\circ$.« -/
theorem kviz_2_deljenje : (90 : ℝ) / 24 = 3.75 ∧ (360 : ℝ) / 24 = 15 ∧ (90 : ℝ) / 24 ≠ 90 / 15 := by norm_num

/-- Kviz 2: z obratom v 12 h bi dobili 3 h; obrat traja 24 h.
trditev: FIZ-OS-8/nebo-in-osoncje#kviz-2-pol
besedilo: »Tako dobiš, če za cel obrat vzameš le $12$ svetlih ur. Obrat traja $24\,\mathrm{h}$, torej $15^\circ$ na uro.« -/
theorem kviz_2_pol : (90 : ℝ) / (360 / 12) = 3 ∧ (360 : ℝ) / 24 = 15 ∧ (90 : ℝ) / (360 / 24) ≠ 3 := by norm_num

/-- Kviz 2, razlaga: 90° se zavrti natanko v 6 h, kar je četrt dneva.
trditev: FIZ-OS-8/nebo-in-osoncje#kviz-2
besedilo: »V eni uri se Zemlja zavrti za $15^\circ$, zato za $90^\circ$ potrebuje $\dfrac{90^\circ}{15^\circ} = 6$ ur, četrt dneva.« -/
theorem kviz_2 (t : ℝ) : (15 * t = 90 ↔ t = 90 / 15) ∧ (90 : ℝ) / 15 = 6 ∧ (6 : ℝ) = 24 / 4 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  constructor <;> intro h <;> linarith

/-- Kviz 1, razlaga: Zemlja je med Soncem in Luno natanko ob ščipu, takrat je Luna nasproti Soncu.
trditev: FIZ-OS-8/nebo-in-osoncje#kviz-1
besedilo: »Za Lunin mrk mora biti Zemlja med Soncem in Luno; tedaj je Luna nasproti Soncu, torej je ščip.« -/
theorem kviz_1 (r p : ℝ) (hr : 0 < r) (h₀ : 0 ≤ p) (h₁ : p < 1) : lega r p = (-r, 0) ↔ p = 1 / 2 :=
  (mrk_1 r p hr h₀ h₁).1

example := kviz_1 1 (1 / 2) (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 5: od mlaja do ščipa je 14,75 dneva, približno dva tedna (na dan natančno).
trditev: FIZ-OS-8/nebo-in-osoncje#kviz-5-scip
besedilo: »Od mlaja do ščipa mineta približno dva tedna.« -/
theorem kviz_5_scip : (1 / 2 - 0) * T = 14.75 ∧ |(1 / 2 - 0) * T - 2 * 7| < 1 := by norm_num [T, abs_lt]

/-- Kviz 5, razlaga: Luna je k dni po mlaju (1 ≤ k ≤ 4); čez teden dni je dobro četrt poti od mlaja (med 0,27 in 0,38), v
prvem krajcu ali malo čez.
trditev: FIZ-OS-8/nebo-in-osoncje#kviz-5
besedilo: »Čez približno teden dni bo dobro četrt poti naprej, v prvem krajcu ali malo čez.« -/
theorem kviz_5 (k : ℝ) (h₁ : 1 ≤ k) (h₂ : k ≤ 4) : 0.27 < (k + 7) / T ∧ (k + 7) / T < 0.38 ∧ 1 / 4 < (k + 7) / T := by
  have hT : (0 : ℝ) < T := by norm_num [T]
  rw [lt_div_iff₀ hT, div_lt_iff₀ hT, lt_div_iff₀ hT]
  norm_num [T]
  refine ⟨?_, ?_, ?_⟩ <;> linarith

example := kviz_5 3 (by norm_num) (by norm_num)

end Evklid.Lekcije.FIZ_OS_8.NeboInOsoncje
