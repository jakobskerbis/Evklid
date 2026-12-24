/-
vir: content/lessons/FIZ-SS-3/elektromagnetno-valovanje.md
sha256: 39193864e259b25f9ee87e5beeef3b5407c5a373453f673b4a82cafc67f028dc
Model: količine so realna števila v osnovnih enotah SI (m, s, Hz, m/s); cm, nm, km, MHz, GHz, µs in minuta so faktorji. Valovanje s
hitrostjo c (`Val c lam ν f`): vzorec f se premika s hitrostjo c (odmik na mestu x ob času t je f(x − c t)), valovna dolžina je
najmanjša perioda vzorca, 1/ν pa najmanjša časovna perioda nihanja na mestu x = 0. Iz tega je izpeljano c = λν. Da ima vsako
elektromagnetno valovanje v vakuumu isto hitrost c = 3,00·10⁸ m/s (`c0`), je naravni zakon in nastopa kot podatek. Pot pri
enakomernem širjenju je d = c t. Kjer je vrednost zaokrožena, je dokazana meja za zapisana mesta.
Ni v Leanu: kaj je elektromagnetno valovanje, da ne potrebuje snovi, kako nastane, da je prečno in da sta polji pravokotni (Maxwellove
enačbe); energija fotona in učinki sevanja; meje območij spektra (dogovor); zgodovina, zgodbe, poskusi in simulacija;
da ima vsako valovanje v vakuumu hitrost c (merjeno dejstvo).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_SS_3.ElektromagnetnoValovanje

open Real

/-! ## Osnove -/

/-- Hitrost svetlobe iz lekcije. -/
noncomputable def c0 : ℝ := 3.00 * 10 ^ 8
/-- Centimeter. -/
noncomputable def cm : ℝ := 1 / 100
/-- Nanometer. -/
noncomputable def nm : ℝ := 1 / 10 ^ 9
/-- Kilometer. -/
noncomputable def km : ℝ := 1000
/-- Megaherc. -/
noncomputable def MHz : ℝ := 10 ^ 6
/-- Gigaherc. -/
noncomputable def GHz : ℝ := 10 ^ 9
/-- Valovanje s hitrostjo c, valovno dolžino lam in frekvenco ν; vzorec f se premika kot f(x − c t). -/
structure Val (c lam ν : ℝ) (f : ℝ → ℝ) : Prop where
  prostor : IsLeast {L | 0 < L ∧ ∀ x, f (x + L) = f x} lam
  cas : IsLeast {T | 0 < T ∧ ∀ t, f (0 - c * (t + T)) = f (0 - c * t)} (1 / ν)

/-- Iz premikanja vzorca s hitrostjo c sledi c = λν.
pomozno -/
theorem zveza {c lam ν : ℝ} {f : ℝ → ℝ} (hc : 0 < c) (h : Val c lam ν f) : 0 < lam ∧ 0 < ν ∧ c = lam * ν := by
  have hl : 0 < lam := h.prostor.1.1
  have hT : 0 < 1 / ν := h.cas.1.1
  have hν : 0 < ν := one_div_pos.1 hT
  refine ⟨hl, hν, ?_⟩
  have a : lam ≤ c * (1 / ν) := by
    refine h.prostor.2 ⟨by positivity, fun x => ?_⟩
    have e := h.cas.1.2 (-(x + c * (1 / ν)) / c)
    rw [show 0 - c * (-(x + c * (1 / ν)) / c + 1 / ν) = x by field_simp; ring,
      show 0 - c * (-(x + c * (1 / ν)) / c) = x + c * (1 / ν) by field_simp; ring] at e
    exact e.symm
  have b : 1 / ν ≤ lam / c := by
    refine h.cas.2 ⟨by positivity, fun t => ?_⟩
    have e := h.prostor.1.2 (0 - c * (t + lam / c))
    rw [show 0 - c * (t + lam / c) + lam = 0 - c * t by field_simp; ring] at e
    exact e.symm
  rw [mul_one_div, le_div_iff₀ hν] at a
  rw [div_le_div_iff₀ hν hc, one_mul] at b
  linarith
/-- Kosinusno valovanje s poljubno valovno dolžino in frekvenco pri c = λν.
pomozno -/
theorem zgled (c lam ν : ℝ) (hl : 0 < lam) (hν : 0 < ν) (hc : c = lam * ν) : Val c lam ν (fun x => cos (2 * π / lam * x)) := by
  have hp := pi_pos
  have hw : 0 < 2 * π / lam := by positivity
  have per : ∀ L, 0 < L → (∀ x, cos (2 * π / lam * (x + L)) = cos (2 * π / lam * x)) → lam ≤ L := fun L hL h => by
    have h0 := h 0
    rw [zero_add, mul_zero, cos_zero] at h0
    obtain ⟨n, hn⟩ := (cos_eq_one_iff _).1 h0
    have hpos : 0 < (n : ℝ) * (2 * π) := by rw [hn]; positivity
    have hn0 : (0 : ℝ) < n := pos_of_mul_pos_left hpos (by positivity)
    have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast Int.cast_pos.1 hn0
    have e : (n : ℝ) * lam = L := by field_simp at hn; exact hn
    nlinarith
  have per' : ∀ x, cos (2 * π / lam * (x + lam)) = cos (2 * π / lam * x) := fun x => by
    rw [mul_add, div_mul_cancel₀ _ hl.ne', cos_add_two_pi]
  have hc0 : 0 < c := by rw [hc]; positivity
  refine ⟨⟨⟨hl, per'⟩, fun L hL => per L hL.1 hL.2⟩, ⟨⟨by positivity, fun t => ?_⟩, fun T hT => ?_⟩⟩
  · have e := per' (0 - c * (t + 1 / ν))
    rw [show 0 - c * (t + 1 / ν) + lam = 0 - c * t by rw [hc]; field_simp; ring] at e
    exact e.symm
  · have h1 := per (c * T) (mul_pos hc0 hT.1) fun x => by
      have e := hT.2 (-(x + c * T) / c)
      change cos (2 * π / lam * (0 - c * (-(x + c * T) / c + T))) = cos (2 * π / lam * (0 - c * (-(x + c * T) / c))) at e
      rw [show 0 - c * (-(x + c * T) / c + T) = x by field_simp; ring,
        show 0 - c * (-(x + c * T) / c) = x + c * T by field_simp; ring] at e
      exact e.symm
    rw [div_le_iff₀ hν]; rw [hc] at h1; nlinarith
/-- pomozno -/
theorem c0_poz : 0 < c0 := by unfold c0; norm_num
/-- Valovanje v vakuumu z dano frekvenco.
pomozno -/
theorem zgled_c (ν : ℝ) (hν : 0 < ν) : Val c0 (c0 / ν) ν (fun x => cos (2 * π / (c0 / ν) * x)) :=
  zgled _ _ _ (div_pos c0_poz hν) hν (by field_simp)
/-- pomozno -/
theorem lam_iz {lam ν : ℝ} {f : ℝ → ℝ} (h : Val c0 lam ν f) : lam = c0 / ν ∧ ν = c0 / lam := by
  obtain ⟨a, b, e⟩ := zveza c0_poz h
  constructor <;> rw [e] <;> field_simp

/-! ## Razlaga -/

/-- Razlaga: 3,00·10⁸ m/s je na tri mesta zaokrožena natančna vrednost 299 792 458 m/s (po definiciji metra).
trditev: FIZ-SS-3/elektromagnetno-valovanje#hitrost
besedilo: »$$c = 3{,}00\cdot10^{8}\,\mathrm{m/s}$$« -/
theorem hitrost : |(299792458 : ℝ) - c0| < 0.005 * 10 ^ 8 := by rw [abs_lt]; norm_num [c0]
/-- Razlaga: 3,00·10⁸ m/s = 300 000 km/s; razmerje z zvokom (340 m/s) je med 880 000 in milijon.
trditev: FIZ-SS-3/elektromagnetno-valovanje#milijonkrat
besedilo: »To je $300\,000\,\mathrm{km}$ v sekundi, skoraj milijonkrat hitreje od zvoka.« -/
theorem milijonkrat : c0 = 300000 * km ∧ 880000 < c0 / 340 ∧ c0 / 340 < 10 ^ 6 := by
  refine ⟨?_, ?_, ?_⟩ <;> norm_num [c0, km]
/-- Razlaga: vzorec, ki se premika s hitrostjo c, ima c = λν.
trditev: FIZ-SS-3/elektromagnetno-valovanje#zveza-c
besedilo: »$$c = \lambda \nu$$« -/
theorem zveza_c (c lam ν : ℝ) (f : ℝ → ℝ) (hc : 0 < c) (h : Val c lam ν f) : c = lam * ν := (zveza hc h).2.2
example := zveza_c 6 2 3 _ (by norm_num) (zgled 6 2 3 (by norm_num) (by norm_num) (by norm_num))
/-- Premisli: pri isti hitrosti ima valovanje z dvakratno frekvenco polovično valovno dolžino; produkt λν je enak.
trditev: FIZ-SS-3/elektromagnetno-valovanje#dvojna-frekvenca
besedilo: »Ker je produkt $\lambda \nu$ stalen, se valovna dolžina razpolovi.« -/
theorem dvojna_frekvenca (c lam ν lam' : ℝ) (f g : ℝ → ℝ) (hc : 0 < c) (h : Val c lam ν f) (h' : Val c lam' (2 * ν) g) :
    lam * ν = lam' * (2 * ν) ∧ lam' = lam / 2 := by
  obtain ⟨-, b, e⟩ := zveza hc h
  obtain ⟨-, -, e'⟩ := zveza hc h'
  have : ν * (lam - 2 * lam') = 0 := by linarith
  have := (mul_eq_zero.1 this).resolve_left b.ne'
  exact ⟨by linarith, by linarith⟩
example := dvojna_frekvenca 6 2 3 1 _ _ (by norm_num) (zgled 6 2 3 (by norm_num) (by norm_num) (by norm_num))
  (zgled 6 1 (2 * 3) (by norm_num) (by norm_num) (by norm_num))
/-- Primerjava: ista zveza velja za zvok s hitrostjo v in za elektromagnetno valovanje s hitrostjo c.
trditev: FIZ-SS-3/elektromagnetno-valovanje#ista-zveza
besedilo: »| zveza | $v = \lambda \nu$ | $c = \lambda \nu$ |« -/
theorem ista_zveza (v lam ν lam' ν' : ℝ) (f g : ℝ → ℝ) (hv : 0 < v) (h : Val v lam ν f) (h' : Val c0 lam' ν' g) :
    v = lam * ν ∧ c0 = lam' * ν' := ⟨(zveza hv h).2.2, (zveza c0_poz h').2.2⟩
example := ista_zveza 340 1 340 _ 1 _ _ (by norm_num) (zgled 340 1 340 (by norm_num) (by norm_num) (by norm_num))
  (zgled_c 1 (by norm_num))

/-! ## Rešeni primeri -/

/-- Primer 1: frekvenca iz c = λν.
trditev: FIZ-SS-3/elektromagnetno-valovanje#frekvenca-obrazec
besedilo: »Iz $c = \lambda \nu$ sledi $\nu = \dfrac{c}{\lambda}$.« -/
theorem frekvenca_obrazec (c lam ν : ℝ) (f : ℝ → ℝ) (hc : 0 < c) (h : Val c lam ν f) : c = lam * ν ∧ ν = c / lam := by
  obtain ⟨a, -, e⟩ := zveza hc h
  exact ⟨e, by rw [e]; field_simp⟩
example := frekvenca_obrazec 6 2 3 _ (by norm_num) (zgled 6 2 3 (by norm_num) (by norm_num) (by norm_num))
/-- Primer 1: 21,1 cm = 0,211 m.
trditev: FIZ-SS-3/elektromagnetno-valovanje#vodik-enote
besedilo: »Centimetre pretvorimo v metre, da se enote ujemajo s $c$: $21{,}1\,\mathrm{cm} = 0{,}211\,\mathrm{m}$.« -/
theorem vodik_enote : 21.1 * cm = 0.211 := by norm_num [cm]
/-- pomozno -/
theorem vodik_nu {ν : ℝ} {f : ℝ → ℝ} (h : Val c0 (21.1 * cm) ν f) : ν = 3.00 * 10 ^ 8 / 0.211 := by
  rw [(lam_iz h).2, vodik_enote, c0]
/-- pomozno -/
theorem vodik_prica : Val c0 (21.1 * cm) (c0 / (21.1 * cm)) (fun x => cos (2 * π / (21.1 * cm) * x)) :=
  zgled _ _ _ (by norm_num [cm]) (div_pos c0_poz (by norm_num [cm])) (by unfold cm; field_simp)
/-- Primer 1: ν = 3,00·10⁸/0,211 ≈ 1,42·10⁹ Hz.
trditev: FIZ-SS-3/elektromagnetno-valovanje#vodik-frekvenca
besedilo: »$\nu = \dfrac{3{,}00\cdot10^{8}\,\mathrm{m/s}}{0{,}211\,\mathrm{m}} \approx 1{,}42\cdot10^{9}\,\mathrm{Hz}$.« -/
theorem vodik_frekvenca (ν : ℝ) (f : ℝ → ℝ) (h : Val c0 (21.1 * cm) ν f) :
    ν = 3.00 * 10 ^ 8 / 0.211 ∧ |ν - 1.42 * 10 ^ 9| < 0.005 * 10 ^ 9 := by
  rw [vodik_nu h]; exact ⟨rfl, by rw [abs_lt]; norm_num⟩
example := vodik_frekvenca _ _ vodik_prica
/-- Primer 1, odgovor: 1,42 GHz; 21,1 cm je med 1 mm in 30 cm (mikrovalovi po tabeli), frekvenca je pod 2,4 GHz.
trditev: FIZ-SS-3/elektromagnetno-valovanje#vodik-odgovor
besedilo: »frekvenca je $1{,}42\,\mathrm{GHz}$. To je že pas mikrovalov, nekoliko pod frekvenco Wi-Fi ($2{,}4\,\mathrm{GHz}$).« -/
theorem vodik_odgovor (ν : ℝ) (f : ℝ → ℝ) (h : Val c0 (21.1 * cm) ν f) :
    |ν - 1.42 * GHz| < 0.005 * GHz ∧ 1 / 1000 < 21.1 * cm ∧ 21.1 * cm < 30 * cm ∧ ν < 2.4 * GHz := by
  rw [vodik_nu h]
  refine ⟨by rw [abs_lt]; norm_num [GHz], by norm_num [cm], by norm_num [cm], by norm_num [GHz]⟩
example := vodik_odgovor _ _ vodik_prica

/-- Primer 2: pri enakomernem širjenju d = c t je t = d/c.
trditev: FIZ-SS-3/elektromagnetno-valovanje#cas-obrazec
besedilo: »Svetloba se giblje enakomerno: $t = \dfrac{d}{c}$« -/
theorem cas_obrazec (d c t : ℝ) (hc : 0 < c) : d = c * t ↔ t = d / c := by
  rw [eq_div_iff hc.ne', mul_comm t, eq_comm]
example := cas_obrazec 6 2 3 (by norm_num)
/-- Primer 2: 1,50·10¹¹ m prepotuje svetloba v 500 s.
trditev: FIZ-SS-3/elektromagnetno-valovanje#sonce-cas
besedilo: »$t = \dfrac{1{,}50\cdot10^{11}\,\mathrm{m}}{3{,}00\cdot10^{8}\,\mathrm{m/s}} = 500\,\mathrm{s}$.« -/
theorem sonce_cas (t : ℝ) (h : 1.50 * 10 ^ 11 = c0 * t) : t = 1.50 * 10 ^ 11 / (3.00 * 10 ^ 8) ∧ t = 500 := by
  have e := (cas_obrazec _ _ _ c0_poz).1 h
  rw [c0] at e; exact ⟨e, by rw [e]; norm_num⟩
example := sonce_cas 500 (by norm_num [c0])
/-- Primer 2: 500 s = 8 min 20 s.
trditev: FIZ-SS-3/elektromagnetno-valovanje#sonce-minute
besedilo: »Pretvorimo v minute, da si čas lažje predstavljamo: $500\,\mathrm{s} = 8\,\mathrm{min}\ 20\,\mathrm{s}$.« -/
theorem sonce_minute : 500 = 8 * 60 + 20 ∧ 500 / 60 = 8 ∧ 500 % 60 = 20 := by decide
/-- Primer 2, odgovor: čas do Sonca je 8 minut in 20 sekund.
trditev: FIZ-SS-3/elektromagnetno-valovanje#sonce-odgovor
besedilo: »svetloba potuje do nas $8$ minut in $20$ sekund.« -/
theorem sonce_odgovor (t : ℝ) (h : 1.50 * 10 ^ 11 = c0 * t) : t = 8 * 60 + 20 := by rw [(sonce_cas t h).2]; norm_num
example := sonce_odgovor 500 (by norm_num [c0])

/-- Primer 3: pot tja (d) in nazaj (d) v času t s hitrostjo c.
trditev: FIZ-SS-3/elektromagnetno-valovanje#luna-obrazec
besedilo: »Pot tja in nazaj je $2d = c t$, zato $d = \dfrac{c t}{2}$.« -/
theorem luna_obrazec (d c t : ℝ) : d + d = c * t ↔ 2 * d = c * t ∧ d = c * t / 2 := by
  constructor
  · intro h; constructor <;> linarith
  · rintro ⟨h, -⟩; linarith
/-- Primer 3: v 2,56 s prepotuje svetloba 7,68·10⁸ m.
trditev: FIZ-SS-3/elektromagnetno-valovanje#luna-pot
besedilo: »V času $t$ prepotuje svetloba pot $c t = 3{,}00\cdot10^{8}\,\mathrm{m/s} \cdot 2{,}56\,\mathrm{s} = 7{,}68\cdot10^{8}\,\mathrm{m}$.« -/
theorem luna_pot : c0 * 2.56 = 3.00 * 10 ^ 8 * 2.56 ∧ (3.00 * 10 ^ 8 * 2.56 : ℝ) = 7.68 * 10 ^ 8 :=
  ⟨by rw [c0], by norm_num⟩
/-- Primer 3: razdalja je polovica poti, 3,84·10⁸ m.
trditev: FIZ-SS-3/elektromagnetno-valovanje#luna-razdalja
besedilo: »To je pot do Lune in nazaj, zato jo razpolovimo: $d = 3{,}84\cdot10^{8}\,\mathrm{m}$.« -/
theorem luna_razdalja (d : ℝ) (h : d + d = c0 * 2.56) : d = c0 * 2.56 / 2 ∧ d = 3.84 * 10 ^ 8 := by
  have e := ((luna_obrazec _ _ _).1 h).2
  exact ⟨e, by rw [e, c0]; norm_num⟩
example := luna_razdalja (3.84 * 10 ^ 8) (by norm_num [c0])
/-- Primer 3, odgovor: 384 000 km; signal v eno smer potuje 1,28 s.
trditev: FIZ-SS-3/elektromagnetno-valovanje#luna-odgovor
besedilo: »Luna je oddaljena $3{,}84\cdot10^{8}\,\mathrm{m}$ oziroma $384\,000\,\mathrm{km}$. Signal z Lune zato prispe na Zemljo po $1{,}28\,\mathrm{s}$« -/
theorem luna_odgovor (d t : ℝ) (h : d + d = c0 * 2.56) (ht : d = c0 * t) :
    d = 3.84 * 10 ^ 8 ∧ d = 384000 * km ∧ t = 1.28 := by
  have e := (luna_razdalja d h).2
  refine ⟨e, by rw [e]; norm_num [km], ?_⟩
  rw [(cas_obrazec _ _ _ c0_poz).1 ht, e]; norm_num [c0]
example := luna_odgovor (3.84 * 10 ^ 8) 1.28 (by norm_num [c0]) (by norm_num [c0])

/-- Primer 4: valovna dolžina iz c = λν, čas iz d = c t.
trditev: FIZ-SS-3/elektromagnetno-valovanje#mars-obrazca
besedilo: »$\lambda = \dfrac{c}{\nu}$ in $t = \dfrac{d}{c}$« -/
theorem mars_obrazca (c lam ν d t : ℝ) (f : ℝ → ℝ) (hc : 0 < c) (h : Val c lam ν f) (hd : d = c * t) :
    lam = c / ν ∧ t = d / c := by
  obtain ⟨-, b, e⟩ := zveza hc h
  exact ⟨by rw [e]; field_simp, (cas_obrazec _ _ _ hc).1 hd⟩
example := mars_obrazca 6 2 3 12 2 _ (by norm_num) (zgled 6 2 3 (by norm_num) (by norm_num) (by norm_num)) (by norm_num)
/-- Primer 4: pri 8,4 GHz je λ ≈ 0,036 m = 3,6 cm, med 1 mm in 30 cm (mikrovalovi po tabeli).
trditev: FIZ-SS-3/elektromagnetno-valovanje#mars-valovna
besedilo: »$\lambda = \dfrac{3{,}00\cdot10^{8}\,\mathrm{m/s}}{8{,}4\cdot10^{9}\,\mathrm{Hz}} \approx 0{,}036\,\mathrm{m} = 3{,}6\,\mathrm{cm}$, torej mikrovalovi.« -/
theorem mars_valovna (lam : ℝ) (f : ℝ → ℝ) (h : Val c0 lam (8.4 * GHz) f) :
    lam = 3.00 * 10 ^ 8 / (8.4 * 10 ^ 9) ∧ |lam - 0.036| < 0.0005 ∧ 0.036 = 3.6 * cm ∧ 1 / 1000 < lam ∧ lam < 30 * cm := by
  have e : lam = 3.00 * 10 ^ 8 / (8.4 * 10 ^ 9) := by rw [(lam_iz h).1, c0, GHz]
  rw [e]
  refine ⟨rfl, by rw [abs_lt]; norm_num, by norm_num [cm], by norm_num, by norm_num [cm]⟩
example := mars_valovna _ _ (zgled_c (8.4 * GHz) (by norm_num [GHz]))
/-- Primer 4: 2,25·10¹¹ m prepotuje signal v 750 s = 12,5 min.
trditev: FIZ-SS-3/elektromagnetno-valovanje#mars-cas
besedilo: »$t = \dfrac{2{,}25\cdot10^{11}\,\mathrm{m}}{3{,}00\cdot10^{8}\,\mathrm{m/s}} = 750\,\mathrm{s} = 12{,}5\,\mathrm{min}$« -/
theorem mars_cas (t : ℝ) (h : 2.25 * 10 ^ 11 = c0 * t) :
    t = 2.25 * 10 ^ 11 / (3.00 * 10 ^ 8) ∧ t = 750 ∧ t = 12.5 * 60 := by
  have e := (cas_obrazec _ _ _ c0_poz).1 h
  rw [c0] at e; exact ⟨e, by rw [e]; norm_num, by rw [e]; norm_num⟩
example := mars_cas 750 (by norm_num [c0])

/-! ## Pogoste napake, povzetek, primeri iz vsakdanjega življenja -/

/-- Pri isti hitrosti ima valovanje z višjo frekvenco krajšo valovno dolžino in obratno.
pomozno -/
theorem obratno {c lam ν lam' ν' : ℝ} {f g : ℝ → ℝ} (hc : 0 < c) (h : Val c lam ν f) (h' : Val c lam' ν' g) :
    ν < ν' ↔ lam' < lam := by
  obtain ⟨a, b, e⟩ := zveza hc h
  obtain ⟨a', b', e'⟩ := zveza hc h'
  have k : lam * ν = lam' * ν' := by rw [← e, ← e']
  constructor <;> intro h1 <;> by_contra hh <;> nlinarith [not_lt.1 hh]
/-- pomozno -/
theorem z2 : Val 6 2 3 (fun x => cos (2 * π / 2 * x)) := zgled 6 2 3 (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/
theorem z1 : Val 6 1 6 (fun x => cos (2 * π / 1 * x)) := zgled 6 1 6 (by norm_num) (by norm_num) (by norm_num)
/-- Pogoste napake: višja frekvenca pri isti hitrosti pomeni krajšo valovno dolžino.
trditev: FIZ-SS-3/elektromagnetno-valovanje#napaka-frekvenca
besedilo: »Višja frekvenca pomeni le krajšo valovno dolžino.« -/
theorem napaka_frekvenca (lam ν lam' ν' : ℝ) (f g : ℝ → ℝ) (h : Val c0 lam ν f) (h' : Val c0 lam' ν' g) (hν : ν < ν') :
    lam' < lam := (obratno c0_poz h h').1 hν
example := napaka_frekvenca _ 1 _ 2 _ _ (zgled_c 1 (by norm_num)) (zgled_c 2 (by norm_num)) (by norm_num)
/-- Pogoste napake: λ = c/ν; obrnjeni količnik je njegova obratna vrednost in se z njim ujema le pri λ = 1; enota c/ν je
(m/s)/(1/s) = m, enota ν/c je 1/m (enote kot pozitivni faktorji).
trditev: FIZ-SS-3/elektromagnetno-valovanje#napaka-obrnjena
besedilo: »$\lambda = \dfrac{\nu}{c}$ ne velja; preveri enoto: $\dfrac{\mathrm{m/s}}{\mathrm{Hz}} = \mathrm{m}$« -/
theorem napaka_obrnjena (c lam ν m s : ℝ) (f : ℝ → ℝ) (hc : 0 < c) (h : Val c lam ν f) (hm : 0 < m) (hs : 0 < s) :
    ν / c = 1 / lam ∧ (lam = ν / c ↔ lam = 1) ∧ m / s / (1 / s) = m ∧ 1 / s / (m / s) = 1 / m := by
  obtain ⟨a, b, e⟩ := zveza hc h
  have e1 : ν / c = 1 / lam := by rw [e]; field_simp
  refine ⟨e1, ?_, by field_simp, by field_simp⟩
  rw [e1, eq_div_iff a.ne']
  exact ⟨fun h1 => by nlinarith, fun h1 => by rw [h1]; norm_num⟩
example := napaka_obrnjena 6 2 3 1 1 _ (by norm_num) z2 (by norm_num) (by norm_num)
/-- Povzetek: c = λν, pri višji frekvenci je valovna dolžina krajša (in obratno).
trditev: FIZ-SS-3/elektromagnetno-valovanje#povzetek-zveza
besedilo: »Velja $c = \lambda \nu$: višja frekvenca pomeni krajšo valovno dolžino.« -/
theorem povzetek_zveza (c lam ν lam' ν' : ℝ) (f g : ℝ → ℝ) (hc : 0 < c) (h : Val c lam ν f) (h' : Val c lam' ν' g) :
    c = lam * ν ∧ (ν < ν' ↔ lam' < lam) := ⟨(zveza hc h).2.2, obratno hc h h'⟩
example := povzetek_zveza 6 2 3 1 6 _ _ (by norm_num) z2 z1
/-- Povzetek: čas signala na razdaljo d; pri odboju je pot 2d in čas dvakratnik.
trditev: FIZ-SS-3/elektromagnetno-valovanje#povzetek-cas
besedilo: »Čas potovanja signala: $t = \dfrac{d}{c}$; pri odboju je pot dvojna.« -/
theorem povzetek_cas (d c t t' : ℝ) (hc : 0 < c) (h : d = c * t) (h' : d + d = c * t') :
    t = d / c ∧ t' = 2 * d / c ∧ t' = 2 * t := by
  have e := (cas_obrazec _ _ _ hc).1 h
  have e' := (cas_obrazec _ _ _ hc).1 h'
  exact ⟨e, by rw [e']; ring, by rw [e', e]; ring⟩
example := povzetek_cas 6 2 3 6 (by norm_num) (by norm_num) (by norm_num)
/-- Na sliki: vidna svetloba (380–750 nm) zavzame na logaritemski osi log₁₀(750/380) razdelka, kar je manj kot pol.
trditev: FIZ-SS-3/elektromagnetno-valovanje#vidna-razdelek
besedilo: »vidna svetloba pa niti pol enega.« -/
theorem vidna_razdelek : logb 10 (750 * nm) - logb 10 (380 * nm) < 1 / 2 := by
  rw [← logb_div (by norm_num [nm]) (by norm_num [nm]), logb_lt_iff_lt_rpow (by norm_num) (by norm_num [nm]), ← Real.sqrt_eq_rpow]
  exact Real.lt_sqrt_of_sq_lt (by norm_num [nm])
/-- Vsakdanje življenje: pri 100 MHz je valovna dolžina 3 m.
trditev: FIZ-SS-3/elektromagnetno-valovanje#radio
besedilo: »**Radio v avtu** na postaji $100\,\mathrm{MHz}$ lovi valove, dolge $3\,\mathrm{m}$« -/
theorem radio (lam : ℝ) (f : ℝ → ℝ) (h : Val c0 lam (100 * MHz) f) : lam = 3 := by
  rw [(lam_iz h).1]; norm_num [c0, MHz]
example := radio _ _ (zgled_c (100 * MHz) (by norm_num [MHz]))
/-- Vsakdanje življenje: pri 2,45 GHz so valovi dolgi okoli 12 cm.
trditev: FIZ-SS-3/elektromagnetno-valovanje#pecica
besedilo: »**Mikrovalovna pečica** greje pri $2{,}45\,\mathrm{GHz}$, z valovi, dolgimi okoli $12\,\mathrm{cm}$« -/
theorem pecica (lam : ℝ) (f : ℝ → ℝ) (h : Val c0 lam (2.45 * GHz) f) : |lam - 12 * cm| < 0.5 * cm := by
  rw [(lam_iz h).1, abs_lt]; norm_num [c0, GHz, cm]
example := pecica _ _ (zgled_c (2.45 * GHz) (by norm_num [GHz]))
/-- Vsakdanje življenje: strela na razdalji d; zamik 3n sekund med gromom (340 m/s) in bliskom da d ≈ n km (na 5 %).
trditev: FIZ-SS-3/elektromagnetno-valovanje#strela
besedilo: »Za vsake $3$ sekunde zamika je strela oddaljena približno kilometer.« -/
theorem strela (d n : ℝ) (hn : 0 < n) (h : d / 340 - d / c0 = 3 * n) : |d - n * km| < 0.05 * n * km := by
  norm_num [c0, km] at h ⊢; rw [abs_lt]; constructor <;> linarith
example := strela (6 / (1 / 340 - 1 / c0)) 2 (by norm_num) (by norm_num [c0])

/-! ## Preveri se -/

/-- Kviz 2: 0,33 dobiš z obrnjenim količnikom ν/c; enota Hz/(m/s) je 1/m, ne meter.
trditev: FIZ-SS-3/elektromagnetno-valovanje#kviz2-obrnjena
besedilo: »To je $\dfrac{\nu}{c}$, obrnjena formula. Preveri enoto: $\dfrac{\mathrm{Hz}}{\mathrm{m/s}}$ ni meter.« -/
theorem kviz2_obrnjena (m s : ℝ) (hm : 0 < m) (hs : 0 < s) :
    |100 * MHz / c0 - 0.33| < 0.005 ∧ 1 / s / (m / s) = 1 / m ∧ 100 * MHz / c0 ≠ c0 / (100 * MHz) := by
  refine ⟨by rw [abs_lt]; norm_num [c0, MHz], by field_simp, by norm_num [c0, MHz]⟩
example := kviz2_obrnjena 1 1 (by norm_num) (by norm_num)
/-- Kviz 2: 3 km dobiš pri 100 kHz (10³ namesto 10⁶).
trditev: FIZ-SS-3/elektromagnetno-valovanje#kviz2-predpona
besedilo: »Napačna predpona: mega pomeni $10^{6}$, ne $10^{3}$. Tako dobiš za $100\,\mathrm{kHz}$.« -/
theorem kviz2_predpona (lam : ℝ) (f : ℝ → ℝ) (h : Val c0 lam (100 * 10 ^ 3) f) : lam = 3 * km ∧ MHz = 10 ^ 6 ∧ MHz ≠ 10 ^ 3 := by
  rw [(lam_iz h).1]; norm_num [c0, km, MHz]
example := kviz2_predpona _ _ (zgled_c (100 * 10 ^ 3) (by norm_num))
/-- Kviz 2: 3·10¹⁶ je produkt cν; valovna dolžina je količnik c/ν.
trditev: FIZ-SS-3/elektromagnetno-valovanje#kviz2-produkt
besedilo: »To je $c \cdot \nu$. Valovno dolžino dobiš z deljenjem: $\lambda = \dfrac{c}{\nu}$.« -/
theorem kviz2_produkt (lam : ℝ) (f : ℝ → ℝ) (h : Val c0 lam (100 * MHz) f) :
    c0 * (100 * MHz) = 3 * 10 ^ 16 ∧ lam = c0 / (100 * MHz) ∧ lam ≠ c0 * (100 * MHz) := by
  refine ⟨by norm_num [c0, MHz], (lam_iz h).1, ?_⟩
  rw [radio lam f h]; norm_num [c0, MHz]
example := kviz2_produkt _ _ (zgled_c (100 * MHz) (by norm_num [MHz]))
/-- Kviz 2: λ = 3,00·10⁸/(1,00·10⁸) = 3,0 m.
trditev: FIZ-SS-3/elektromagnetno-valovanje#kviz2-izid
besedilo: »$\lambda = \dfrac{c}{\nu} = \dfrac{3{,}00\cdot10^{8}\,\mathrm{m/s}}{1{,}00\cdot10^{8}\,\mathrm{Hz}} = 3{,}0\,\mathrm{m}$.« -/
theorem kviz2_izid (lam : ℝ) (f : ℝ → ℝ) (h : Val c0 lam (100 * MHz) f) :
    lam = c0 / (100 * MHz) ∧ c0 / (100 * MHz) = 3.00 * 10 ^ 8 / (1.00 * 10 ^ 8) ∧ lam = 3.0 := by
  refine ⟨(lam_iz h).1, by norm_num [c0, MHz], by rw [radio lam f h]; norm_num⟩
example := kviz2_izid _ _ (zgled_c (100 * MHz) (by norm_num [MHz]))
/-- Kviz 3: učenčev rezultat ν/c = 2,0·10⁶ m = 2000 km ni med 380 in 750 nm.
trditev: FIZ-SS-3/elektromagnetno-valovanje#kviz3-vidni-pas
besedilo: »$2000\,\mathrm{km}$ je daleč izven vidnega pasu ($380$–$750\,\mathrm{nm}$)« -/
theorem kviz3_vidni_pas : 6.0 * 10 ^ 14 / c0 = 2000 * km ∧ ¬(2000 * km ≤ 750 * nm) ∧ (380 : ℝ) < 750 := by
  refine ⟨?_, ?_, ?_⟩ <;> norm_num [c0, km, nm]
/-- Kviz 3: λ = c/ν = 5,0·10⁻⁷ m, to je 500 nm, med 380 in 750 nm.
trditev: FIZ-SS-3/elektromagnetno-valovanje#kviz3-izid
besedilo: »Iz $c = \lambda \nu$ sledi $\lambda = \dfrac{c}{\nu} = \dfrac{3{,}0\cdot10^{8}}{6{,}0\cdot10^{14}}\,\mathrm{m} = 5{,}0\cdot10^{-7}\,\mathrm{m}$, kar je res v vidnem pasu.« -/
theorem kviz3_izid (lam : ℝ) (f : ℝ → ℝ) (h : Val c0 lam (6.0 * 10 ^ 14) f) :
    c0 = lam * (6.0 * 10 ^ 14) ∧ lam = 3.0 * 10 ^ 8 / (6.0 * 10 ^ 14) ∧ lam = 5.0 * 10 ^ (-7 : ℤ) ∧ 380 * nm < lam ∧ lam < 750 * nm := by
  have e : lam = 3.0 * 10 ^ 8 / (6.0 * 10 ^ 14) := by rw [(lam_iz h).1]; norm_num [c0]
  refine ⟨(zveza c0_poz h).2.2, e, ?_, ?_, ?_⟩ <;> rw [e] <;> norm_num [nm]
example := kviz3_izid _ _ (zgled_c (6.0 * 10 ^ 14) (by norm_num))
/-- Kviz 4: višja frekvenca pri isti hitrosti pomeni krajšo valovno dolžino.
trditev: FIZ-SS-3/elektromagnetno-valovanje#kviz4-frekvenca
besedilo: »Višja frekvenca pomeni le krajšo valovno dolžino.« -/
theorem kviz4_frekvenca (lam ν lam' ν' : ℝ) (f g : ℝ → ℝ) (h : Val c0 lam ν f) (h' : Val c0 lam' ν' g) (hν : ν < ν') :
    lam' < lam := (obratno c0_poz h h').1 hν
example := kviz4_frekvenca _ 1 _ 2 _ _ (zgled_c 1 (by norm_num)) (zgled_c 2 (by norm_num)) (by norm_num)
/-- Kviz 4: produkt λν = c je stalen, zato daljša valovna dolžina pomeni nižjo frekvenco.
trditev: FIZ-SS-3/elektromagnetno-valovanje#kviz4-stalno
besedilo: »Ker je $\lambda \nu = c$ stalno, daljša valovna dolžina pomeni nižjo frekvenco, ne višje.« -/
theorem kviz4_stalno (lam ν lam' ν' : ℝ) (f g : ℝ → ℝ) (h : Val c0 lam ν f) (h' : Val c0 lam' ν' g) (hl : lam' < lam) :
    lam * ν = c0 ∧ lam' * ν' = c0 ∧ ν < ν' :=
  ⟨(zveza c0_poz h).2.2.symm, (zveza c0_poz h').2.2.symm, (obratno c0_poz h h').2 hl⟩
example := kviz4_stalno _ 1 _ 2 _ _ (zgled_c 1 (by norm_num)) (zgled_c 2 (by norm_num)) (by norm_num [c0])
/-- Kviz 5: zvok (340 m/s) je med 880 000- in milijonkrat počasnejši od svetlobe.
trditev: FIZ-SS-3/elektromagnetno-valovanje#kviz5-zvok
besedilo: »Zvok je skoraj milijonkrat počasnejši od svetlobe.« -/
theorem kviz5_zvok : 880000 * 340 < c0 ∧ c0 < 10 ^ 6 * 340 := by constructor <;> norm_num [c0]
/-- Kviz 5: svetloba prepotuje 1 km v nekaj milijoninkah sekunde (med 3 in 4 µs).
trditev: FIZ-SS-3/elektromagnetno-valovanje#kviz5-svetloba
besedilo: »Svetloba prepotuje kilometer v milijoninkah sekunde.« -/
theorem kviz5_svetloba (t : ℝ) (h : 1 * km = c0 * t) : 3 / 10 ^ 6 < t ∧ t < 4 / 10 ^ 6 := by
  rw [(cas_obrazec _ _ _ c0_poz).1 h]; norm_num [c0, km]
example := kviz5_svetloba (1 * km / c0) (by have := c0_poz; field_simp)
/-- Kviz 5: blisk 1000/(3,00·10⁸) ≈ 3,3·10⁻⁶ s, grom 1000/340 ≈ 2,9 s.
trditev: FIZ-SS-3/elektromagnetno-valovanje#kviz5-izid
besedilo: »Svetloba: $t = \dfrac{1000\,\mathrm{m}}{3{,}00\cdot10^{8}\,\mathrm{m/s}} \approx 3{,}3\cdot10^{-6}\,\mathrm{s}$. Zvok: $t = \dfrac{1000\,\mathrm{m}}{340\,\mathrm{m/s}} \approx 2{,}9\,\mathrm{s}$« -/
theorem kviz5_izid (t t' : ℝ) (h : 1 * km = c0 * t) (h' : 1 * km = 340 * t') :
    t = 1000 / (3.00 * 10 ^ 8) ∧ |t - 3.3 / 10 ^ 6| < 0.05 / 10 ^ 6 ∧ t' = 1000 / 340 ∧ |t' - 2.9| < 0.05 := by
  have e : t = 1000 / (3.00 * 10 ^ 8) := by rw [(cas_obrazec _ _ _ c0_poz).1 h]; norm_num [c0, km]
  have e' : t' = 1000 / 340 := by rw [(cas_obrazec _ _ _ (by norm_num)).1 h']; norm_num [km]
  rw [e, e']
  refine ⟨rfl, by rw [abs_lt]; norm_num, rfl, by rw [abs_lt]; norm_num⟩
example := kviz5_izid (1 * km / c0) (1 * km / 340) (by have := c0_poz; field_simp) (by ring)
/-- pomozno -/
theorem mikro {lam : ℝ} {f : ℝ → ℝ} (h : Val c0 lam (2.45 * GHz) f) : lam = 3.00 * 10 ^ 8 / (2.45 * 10 ^ 9) := by
  rw [(lam_iz h).1, c0, GHz]
/-- Kviz 6: 0,122 je valovna dolžina v metrih, v centimetrih 100-krat toliko.
trditev: FIZ-SS-3/elektromagnetno-valovanje#kviz6-metri
besedilo: »To je rezultat v metrih. Pretvori ga v centimetre.« -/
theorem kviz6_metri (lam : ℝ) (f : ℝ → ℝ) (h : Val c0 lam (2.45 * GHz) f) : |lam - 0.122| < 0.0005 ∧ 0.122 = 12.2 * cm := by
  rw [mikro h]; exact ⟨by rw [abs_lt]; norm_num, by norm_num [cm]⟩
example := kviz6_metri _ _ (zgled_c (2.45 * GHz) (by norm_num [GHz]))
/-- Kviz 6: 8,17 dobiš iz ν/c; pravilno je λ = c/ν.
trditev: FIZ-SS-3/elektromagnetno-valovanje#kviz6-obrnjena
besedilo: »Formulo si obrnil: $\lambda = \dfrac{c}{\nu}$, ne $\dfrac{\nu}{c}$.« -/
theorem kviz6_obrnjena (lam : ℝ) (f : ℝ → ℝ) (h : Val c0 lam (2.45 * GHz) f) :
    |2.45 * GHz / c0 - 8.17| < 0.005 ∧ lam = c0 / (2.45 * GHz) ∧ lam ≠ 2.45 * GHz / c0 := by
  refine ⟨by rw [abs_lt]; norm_num [c0, GHz], (lam_iz h).1, ?_⟩
  rw [(lam_iz h).1]; norm_num [c0, GHz]
example := kviz6_obrnjena _ _ (zgled_c (2.45 * GHz) (by norm_num [GHz]))
/-- Kviz 6: λ = 3,00·10⁸/(2,45·10⁹) je na tri mesta 0,122 m = 12,2 cm.
trditev: FIZ-SS-3/elektromagnetno-valovanje#kviz6-izid
besedilo: »$\lambda = \dfrac{c}{\nu} = \dfrac{3{,}00\cdot10^{8}\,\mathrm{m/s}}{2{,}45\cdot10^{9}\,\mathrm{Hz}} \approx 0{,}122\,\mathrm{m} = 12{,}2\,\mathrm{cm}$.« -/
theorem kviz6_izid (lam : ℝ) (f : ℝ → ℝ) (h : Val c0 lam (2.45 * GHz) f) :
    lam = c0 / (2.45 * GHz) ∧ lam = 3.00 * 10 ^ 8 / (2.45 * 10 ^ 9) ∧ |lam - 0.122| < 0.0005 ∧ 0.122 = 12.2 * cm ∧
      |lam - 12.2 * cm| < 0.05 * cm := by
  refine ⟨(lam_iz h).1, mikro h, (kviz6_metri lam f h).1, (kviz6_metri lam f h).2, ?_⟩
  rw [mikro h, abs_lt]; norm_num [cm]
example := kviz6_izid _ _ (zgled_c (2.45 * GHz) (by norm_num [GHz]))
/-- Kviz 7: 60 km je pot tja in nazaj, do letala je polovica.
trditev: FIZ-SS-3/elektromagnetno-valovanje#kviz7-pot
besedilo: »To je pot tja in nazaj. Do letala je le polovica te poti.« -/
theorem kviz7_pot (d : ℝ) (h : d + d = c0 * (0.20 / 1000)) : c0 * (0.20 / 1000) = 60 * km ∧ d = 60 * km / 2 := by
  have e : c0 * (0.20 / 1000) = 60 * km := by norm_num [c0, km]
  exact ⟨e, by linarith⟩
example := kviz7_pot (30 * km) (by norm_num [c0, km])
/-- Kviz 7: 30 000 je razdalja v metrih, 30 v kilometrih.
trditev: FIZ-SS-3/elektromagnetno-valovanje#kviz7-metri
besedilo: »To je razdalja v metrih. Pretvori jo v kilometre.« -/
theorem kviz7_metri (d : ℝ) (h : d + d = c0 * (0.20 / 1000)) : d = 30000 ∧ d = 30 * km := by
  have e : d = 30000 := by norm_num [c0] at h; linarith
  rw [e]; norm_num [km]
example := kviz7_metri 30000 (by norm_num [c0])
/-- Kviz 7: c t = 6,0·10⁴ m tja in nazaj, d = c t/2 = 3,0·10⁴ m = 30 km.
trditev: FIZ-SS-3/elektromagnetno-valovanje#kviz7-izid
besedilo: »Valovanje prepotuje $c t = 3{,}00\cdot10^{8}\,\mathrm{m/s} \cdot 2{,}0\cdot10^{-4}\,\mathrm{s} = 6{,}0\cdot10^{4}\,\mathrm{m}$ tja in nazaj, zato je $d = \dfrac{c t}{2} = 3{,}0\cdot10^{4}\,\mathrm{m} = 30\,\mathrm{km}$.« -/
theorem kviz7_izid (d : ℝ) (h : d + d = c0 * (0.20 / 1000)) :
    c0 * (0.20 / 1000) = 3.00 * 10 ^ 8 * (2.0 * 10 ^ (-4 : ℤ)) ∧ (3.00 * 10 ^ 8 * (2.0 * 10 ^ (-4 : ℤ)) : ℝ) = 6.0 * 10 ^ 4 ∧
      d = c0 * (0.20 / 1000) / 2 ∧ d = 3.0 * 10 ^ 4 ∧ d = 30 * km := by
  obtain ⟨e1, e2⟩ := kviz7_metri d h
  exact ⟨by norm_num [c0], by norm_num, by linarith, by rw [e1]; norm_num, e2⟩
example := kviz7_izid 30000 (by norm_num [c0])

end Evklid.Lekcije.FIZ_SS_3.ElektromagnetnoValovanje
