/-
vir: content/lessons/FIZ-OS-9/prenos-toplote.md
sha256: 4a8fd6a50f14e97eaf823566defedb674ddf9533288572b47aae6ce2888b0721
Model: `Q m c tz tk` = m·c·(t_konč − t_zač) je toplota za spremembo temperature, `W P t` = P·t energija pri stalni moči P v času t s
(izpeljana iz tega, da je moč odvod energije); `min` in `grami` sta faktorja enot. Prevajanje skozi ravno plast je opisano s
Fourierovim zakonom P = λ·S·ΔT/d. Količine so realna števila v kg, °C, J, W, s, enote so izpuščene. »≈« je dokazan z mejami na
zapisana mesta.
Ni v Leanu: razvrščanje dogodkov med prevajanje, konvekcijo in sevanje, opisi prenosa, gostota segretega zraka in kroženje, občutek
mraza, lastnosti snovi in površin, primerjave prevodnosti, zgodbe, analogija z dvorano, simulacija, v katerem delu dvorane je najprej
toplo.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_OS_9.PrenosToplote

/-- Toplota, ki jo telo z maso m in specifično toploto c prejme od temperature tz do tk. -/
def Q (m c tz tk : ℝ) : ℝ := m * c * (tk - tz)
/-- Energija pri stalni moči P v času t sekund. -/
def W (P t : ℝ) : ℝ := P * t
/-- Minute v sekundah. -/
def min (x : ℝ) : ℝ := x * 60
/-- Grami v kilogramih. -/
noncomputable def grami (x : ℝ) : ℝ := x / 1000

/-- Energija z odvodom P (stalna moč) in začetno vrednostjo 0 je P·t.
pomozno -/
theorem energija (E : ℝ → ℝ) (P : ℝ) (h : ∀ t, HasDerivAt E P t) (h0 : E 0 = 0) (t : ℝ) : E t = W P t := by
  have hd : ∀ t, HasDerivAt (fun s => E s - P * s) 0 t := fun t => by
    have h2 : HasDerivAt (fun s => P * s) P t := by simpa using (hasDerivAt_id t).const_mul P
    exact ((h t).sub h2).congr_deriv (sub_self P)
  have := is_const_of_deriv_eq_zero (fun t => (hd t).differentiableAt) (fun t => (hd t).deriv) t 0
  simp only [h0, mul_zero, sub_self] at this
  unfold W; linarith

/-- pomozno -/
theorem linearna (P t : ℝ) : HasDerivAt (fun s => P * s) P t := by simpa using (hasDerivAt_id t).const_mul P

/-! ## Primer 2: ustnik -/

/-- Obrazec: toplota je odvisna le od razlike končne in začetne temperature.
trditev: FIZ-OS-9/prenos-toplote#p2-obrazec
besedilo: »$Q = m \cdot c \cdot \Delta T$, kjer je $\Delta T = T_{\text{konč}} - T_{\text{zač}}$« -/
theorem p2_obrazec (m c tz tk dT : ℝ) (h : tz + dT = tk) : Q m c tz tk = m * c * dT ∧ dT = tk - tz := by
  have : dT = tk - tz := by linarith
  exact ⟨by rw [this, Q], this⟩

example := p2_obrazec 0.05 380 (-2) 30 32 (by norm_num)

/-- Primer 2, korak 1.
trditev: FIZ-OS-9/prenos-toplote#p2-masa
besedilo: »$50\,\mathrm{g} = 0{,}05\,\mathrm{kg}$.« -/
theorem p2_masa : grami 50 = 0.05 := by unfold grami; norm_num

/-- Primer 2, korak 2: z −2 na 30 °C je sprememba 32.
trditev: FIZ-OS-9/prenos-toplote#p2-razlika
besedilo: »Sprememba temperature: $30 - (-2) = 32$, torej $\Delta T = 32\,^\circ\mathrm{C}$.« -/
theorem p2_razlika (dT : ℝ) (h : -2 + dT = 30) : (30 - -2 : ℝ) = 32 ∧ dT = 32 := ⟨by norm_num, by linarith⟩

example := p2_razlika 32 (by norm_num)

/-- Primer 2, korak 3: toplota ustnika.
trditev: FIZ-OS-9/prenos-toplote#p2-toplota
besedilo: »$0{,}05 \cdot 380 \cdot 32 = 608$, torej $Q = 608\,\mathrm{J}$.« -/
theorem p2_toplota : Q (grami 50) 380 (-2) 30 = 0.05 * 380 * 32 ∧ (0.05 * 380 * 32 : ℝ) = 608 := by unfold Q grami; norm_num

/-- Primer 2, odgovor: ustnik prejme 608 J; dlan (vsota spremembe obeh energij je nič) jih toliko izgubi.
trditev: FIZ-OS-9/prenos-toplote#p2-odgovor
besedilo: »iz dlani v ustnik s prevajanjem preide $608\,\mathrm{J}$ toplote. Toliko energije izgubi Anina dlan« -/
theorem p2_odgovor (dU : ℝ) (h : dU + Q (grami 50) 380 (-2) 30 = 0) : Q (grami 50) 380 (-2) 30 = 608 ∧ dU = -608 := by
  have : Q (grami 50) 380 (-2) 30 = 608 := by unfold Q grami; norm_num
  exact ⟨this, by linarith⟩

example := p2_odgovor (-608) (by unfold Q grami; norm_num)

/-! ## Primer 3: dvorana -/

/-- Obrazec: energija E(t) z močjo P > 0 (odvod) doseže potrebno toploto natanko ob času Q/P.
trditev: FIZ-OS-9/prenos-toplote#p3-obrazec
besedilo: »$Q = m \cdot c \cdot \Delta T$, nato $t = \dfrac{Q}{P}$« -/
theorem p3_obrazec (E : ℝ → ℝ) (P m c tz tk dT : ℝ) (hP : 0 < P) (h : ∀ t, HasDerivAt E P t) (h0 : E 0 = 0) (hd : dT = tk - tz) (t : ℝ) :
    Q m c tz tk = m * c * dT ∧ (E t = Q m c tz tk ↔ t = Q m c tz tk / P) := by
  refine ⟨by rw [hd, Q], ?_⟩
  rw [energija E P h h0, W, eq_div_iff hP.ne', mul_comm]

example := p3_obrazec (fun s => 6000 * s) 6000 1200 1000 15 20 5 (by norm_num) (linearna 6000) (by norm_num) (by norm_num) 1000

/-- Primer 3, korak 1.
trditev: FIZ-OS-9/prenos-toplote#p3-razlika
besedilo: »$\Delta T = 20 - 15 = 5$, torej $\Delta T = 5\,^\circ\mathrm{C}$.« -/
theorem p3_razlika (dT : ℝ) (h : 15 + dT = 20) : (20 - 15 : ℝ) = 5 ∧ dT = 5 := ⟨by norm_num, by linarith⟩

example := p3_razlika 5 (by norm_num)

/-- Primer 3, korak 2: potrebna toplota za zrak v dvorani.
trditev: FIZ-OS-9/prenos-toplote#p3-toplota
besedilo: »Potrebna toplota: $1200 \cdot 1000 \cdot 5 = 6000000$, torej $Q = 6\,000\,000\,\mathrm{J}$.« -/
theorem p3_toplota : Q 1200 1000 15 20 = 1200 * 1000 * 5 ∧ (1200 * 1000 * 5 : ℝ) = 6000000 := by unfold Q; norm_num

/-- Primer 3, korak 3: v vsaki sekundi 6000 J; potrebna toplota je dosežena natanko po 1000 s.
trditev: FIZ-OS-9/prenos-toplote#p3-cas
besedilo: »Grelniki vsako sekundo oddajo $6000\,\mathrm{J}$, zato: $6000000 / 6000 = 1000$, torej $t = 1000\,\mathrm{s}$.« -/
theorem p3_cas : (∀ t, W 6000 (t + 1) - W 6000 t = 6000) ∧ (6000000 / 6000 : ℝ) = 1000 ∧
    ∀ t, W 6000 t = Q 1200 1000 15 20 ↔ t = 1000 := by
  unfold W Q
  refine ⟨fun t => by ring, by norm_num, fun t => ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩⟩

/-- Primer 3, korak 4: 1000 s je na eno decimalko 16,7 min, na celo 17 min.
trditev: FIZ-OS-9/prenos-toplote#p3-minute
besedilo: »V minutah: $1000 / 60 \approx 16{,}7$, torej približno $17$ minut.« -/
theorem p3_minute (x : ℝ) (h : min x = 1000) : x = 1000 / 60 ∧ |x - 16.7| < 0.05 ∧ |x - 17| < 0.5 := by
  unfold min at h
  have : x = 1000 / 60 := by linarith
  rw [this]
  refine ⟨rfl, ?_, ?_⟩ <;> rw [abs_lt] <;> norm_num

example := p3_minute (1000 / 60) (by unfold min; norm_num)

/-- Primer 3, odgovor: okoli 17 minut; če se segrejejo tudi stene in stoli (dodatna toplota s > 0), je čas daljši.
trditev: FIZ-OS-9/prenos-toplote#p3-odgovor
besedilo: »ogrevanje traja okoli $17$ minut (v resnici dlje, ker se grejejo tudi stene in stoli).« -/
theorem p3_odgovor (x y s : ℝ) (hs : 0 < s) (h : W 6000 (min x) = Q 1200 1000 15 20) (h' : W 6000 (min y) = Q 1200 1000 15 20 + s) :
    |x - 17| < 0.5 ∧ x < y := by
  unfold W Q min at *
  refine ⟨?_, by linarith⟩
  rw [abs_lt]; constructor <;> linarith

example := p3_odgovor (1000 / 60) (2000 / 60) 6000000 (by norm_num) (by unfold W Q min; norm_num) (by unfold W Q min; norm_num)

/-! ## Primer 4: kovček -/

/-- Obrazec: vpije se 90 odstotkov moči, vpita energija je vpita moč krat čas.
trditev: FIZ-OS-9/prenos-toplote#p4-obrazec
besedilo: »$P_{\text{vpita}} = 0{,}9 \cdot P$, nato $Q_{\text{vpita}} = P_{\text{vpita}} \cdot t$« -/
theorem p4_obrazec (E : ℝ → ℝ) (P Pv : ℝ) (hv : Pv = 90 / 100 * P) (h : ∀ t, HasDerivAt E Pv t) (h0 : E 0 = 0) (t : ℝ) :
    Pv = 0.9 * P ∧ E t = Pv * t := ⟨by rw [hv]; norm_num, energija E Pv h h0 t⟩

example := p4_obrazec (fun s => 180 * s) 200 180 (by norm_num) (linearna 180) (by norm_num) 600

/-- Primer 4, korak 1.
trditev: FIZ-OS-9/prenos-toplote#p4-cas
besedilo: »$10\,\mathrm{min} = 600\,\mathrm{s}$.« -/
theorem p4_cas : min 10 = 600 := by unfold min; norm_num

/-- Primer 4, korak 2: 90 % od 200 W.
trditev: FIZ-OS-9/prenos-toplote#p4-moc
besedilo: »Vpita moč: $0{,}9 \cdot 200 = 180$, torej $P_{\text{vpita}} = 180\,\mathrm{W}$.« -/
theorem p4_moc : (90 / 100 * 200 : ℝ) = 0.9 * 200 ∧ (0.9 * 200 : ℝ) = 180 := by norm_num

/-- Primer 4: črn kovček (90 %) vpije 108 000 J, bel (30 %) 36 000 J, trikrat manj.
trditev: FIZ-OS-9/prenos-toplote#p4
besedilo: »Črn: $Q_{\text{vpita}} = 180\,\mathrm{W} \cdot 600\,\mathrm{s} = 108\,000\,\mathrm{J}$. Bel: $0{,}3 \cdot 200\,\mathrm{W} \cdot 600\,\mathrm{s} = 36\,000\,\mathrm{J}$, torej trikrat manj.« -/
theorem p4 : W (90 / 100 * 200) (min 10) = 180 * 600 ∧ (180 * 600 : ℝ) = 108000 ∧ W (30 / 100 * 200) (min 10) = 0.3 * 200 * 600 ∧
    (0.3 * 200 * 600 : ℝ) = 36000 ∧ W (30 / 100 * 200) (min 10) = W (90 / 100 * 200) (min 10) / 3 := by
  unfold W min; norm_num

/-! ## Napake, povzetek, bolj natančno -/

/-- Toplota teče od toplejšega k hladnejšemu: pri prevajanju s P = λ·S·(t₁ − t₂)/d (λ, S, d > 0) je tok od prvega k drugemu telesu
pozitiven natanko tedaj, ko je prvo toplejše.
trditev: FIZ-OS-9/prenos-toplote#n-mraz
besedilo: »Toplota vedno teče od toplejšega k hladnejšemu telesu, torej iz roke v ustnik« -/
theorem n_mraz (lam S d t₁ t₂ : ℝ) (hl : 0 < lam) (hS : 0 < S) (hd : 0 < d) :
    (0 < lam * S * (t₁ - t₂) / d ↔ t₂ < t₁) ∧ 0 < lam * S * (33 - -2) / d := by
  have h := mul_pos hl hS
  refine ⟨?_, by positivity⟩
  rw [div_pos_iff_of_pos_right hd, mul_pos_iff_of_pos_left h, sub_pos]

example := n_mraz 1 1 1 33 (-2) (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: obe zvezi za račune; skupaj dasta čas segrevanja (P ≠ 0).
trditev: FIZ-OS-9/prenos-toplote#povzetek
besedilo: »Pri računih: $Q = m \cdot c \cdot \Delta T$ in $Q = P \cdot t$ (čas v sekundah, masa v kilogramih).« -/
theorem povzetek (E : ℝ → ℝ) (P m c tz tk dT t : ℝ) (h : ∀ t, HasDerivAt E P t) (h0 : E 0 = 0) (hd : dT = tk - tz) :
    Q m c tz tk = m * c * dT ∧ E t = P * t := ⟨by rw [hd, Q], energija E P h h0 t⟩

example := povzetek (fun s => 150 * s) 150 1 4200 20 30 10 120 (linearna 150) (by norm_num) (by norm_num)

/-- Bolj natančno: po Fourierovem zakonu teče več toplote na sekundo pri večji temperaturni razliki, večji ploščini in tanjši plasti.
trditev: FIZ-OS-9/prenos-toplote#plast
besedilo: »Več toplote v sekundi steče, če je temperaturna razlika večja, ploščina stika večja in plast tanjša.« -/
theorem plast (lam S d D : ℝ) (hl : 0 < lam) (hS : 0 < S) (hd : 0 < d) (hD : 0 < D) :
    (∀ D', D < D' → lam * S * D / d < lam * S * D' / d) ∧ (∀ S', S < S' → lam * S * D / d < lam * S' * D / d) ∧
    ∀ d', 0 < d' → d' < d → lam * S * D / d < lam * S * D / d' := by
  refine ⟨fun D' h => ?_, fun S' h => ?_, fun d' h0 h => ?_⟩
  · exact div_lt_div_of_pos_right (mul_lt_mul_of_pos_left h (mul_pos hl hS)) hd
  · exact div_lt_div_of_pos_right (mul_lt_mul_of_pos_right (mul_lt_mul_of_pos_left h hl) hD) hd
  · exact div_lt_div_of_pos_left (mul_pos (mul_pos hl hS) hD) h0 h

example := (plast 1 1 2 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.2 1 (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Kviz 2: s časom v minutah bi dobil 300; vat je joule na sekundo, 2 min = 120 s.
trditev: FIZ-OS-9/prenos-toplote#k2-minute
besedilo: »Tu je čas ostal v minutah. Vat je joule na *sekundo*, zato $2\,\mathrm{min} = 120\,\mathrm{s}$.« -/
theorem k2_minute (J s Wt : ℝ) (hs : s ≠ 0) (hW : Wt = J / s) : W 150 2 = 300 ∧ W 150 (min 2) ≠ 300 ∧ min 2 = 120 ∧ 1 * Wt * s = 1 * J := by
  unfold W min
  refine ⟨by norm_num, by norm_num, by norm_num, by rw [hW]; field_simp⟩

example := k2_minute 1 1 1 (by norm_num) (by norm_num)

/-- Kviz 2: 75 je količnik 150 : 2; energija je produkt moči in časa.
trditev: FIZ-OS-9/prenos-toplote#k2-deljenje
besedilo: »Moč si delil s časom. Energija je produkt: $Q = P \cdot t$.« -/
theorem k2_deljenje (E : ℝ → ℝ) (P : ℝ) (h : ∀ t, HasDerivAt E P t) (h0 : E 0 = 0) (t : ℝ) :
    (150 / 2 : ℝ) = 75 ∧ W 150 (min 2) ≠ 75 ∧ E t = P * t := by
  refine ⟨by norm_num, by unfold W min; norm_num, energija E P h h0 t⟩

example := k2_deljenje (fun s => 150 * s) 150 (linearna 150) (by norm_num) 120

/-- Kviz 2: energija v 2 minutah pri 150 W.
trditev: FIZ-OS-9/prenos-toplote#k2
besedilo: »$Q = P \cdot t = 150\,\mathrm{W} \cdot 120\,\mathrm{s} = 18\,000\,\mathrm{J}$.« -/
theorem k2 : W 150 (min 2) = 150 * 120 ∧ (150 * 120 : ℝ) = 18000 := by unfold W min; norm_num

end Evklid.Lekcije.FIZ_OS_9.PrenosToplote
