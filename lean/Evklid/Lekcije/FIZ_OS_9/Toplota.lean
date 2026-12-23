/-
vir: content/lessons/FIZ-OS-9/toplota.md
sha256: 89558fa8af46c2aebd317b5cc9bbfbd5c52c8f42b7fb58789985b4a55834f20a
Model: `Q m c tz tk` = m·c·(t_konč − t_zač) je toplota, ki jo telo z maso m in specifično toploto c prejme (negativna: odda). Da je
to edina oblika, ki je sorazmerna z maso in z dvigom temperature in ima pri 1 kg in 1 °C vrednost c, je dokazano (`enacba`).
`grami x`, `kJ x` sta faktorja enot; kelvinska lestvica je Celzijeva z zamikom. Količine so realna števila v kg, °C, J, W, enote so
izpuščene. Specifične toplote so iz tabele lekcije. »≈« in »približno« sta dokazana z mejami na zapisana mesta.
Ni v Leanu: zgodba in risbe, pojma toplota in notranja energija, izmerjene specifične toplote, poimenovanje kovine iz vrednosti c (le
primerjava s tabelo), analogija s kozarci razen dviga gladine, taljenje in vrenje, hitrost ohlajanja, navodila.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_OS_9.Toplota

/-- Toplota, ki jo telo prejme pri spremembi temperature od tz do tk. -/
def Q (m c tz tk : ℝ) : ℝ := m * c * (tk - tz)
/-- Grami v kilogramih. -/
noncomputable def grami (x : ℝ) : ℝ := x / 1000
/-- Kilojouli v joulih. -/
def kJ (x : ℝ) : ℝ := x * 1000

/-! ## Razlaga -/

/-- Razlaga 1: 0,25 kg vode (c = 4200) z 20 na 80 °C prejme 63 000 J = 63 kJ.
trditev: FIZ-OS-9/toplota#nika
besedilo: »Nika segreje $0{,}25\,\text{kg}$ vode z $20\,^\circ\text{C}$ na $80\,^\circ\text{C}$. Merilnik pokaže, da je grelnik vodi dovedel $63\,000\,\text{J}$ energije.« -/
theorem nika : Q 0.25 4200 20 80 = 63000 ∧ Q 0.25 4200 20 80 = kJ 63 := by unfold Q kJ; norm_num

/-- Tabela: toplota vode za štiri kombinacije mase in dviga temperature (začetna temperatura poljubna).
trditev: FIZ-OS-9/toplota#tabela
besedilo: »| $0{,}25\,\text{kg}$ | $60\,^\circ\text{C}$ | $63\,000\,\text{J}$ | | $0{,}5\,\text{kg}$ | $60\,^\circ\text{C}$ | $126\,000\,\text{J}$ | | $0{,}25\,\text{kg}$ | $30\,^\circ\text{C}$ | $31\,500\,\text{J}$ | | $1\,\text{kg}$ | $1\,^\circ\text{C}$ | $4200\,\text{J}$ |« -/
theorem tabela (t : ℝ) : Q 0.25 4200 t (t + 60) = 63000 ∧ Q 0.5 4200 t (t + 60) = 126000 ∧ Q 0.25 4200 t (t + 30) = 31500 ∧
    Q 1 4200 t (t + 1) = 4200 := by
  unfold Q
  refine ⟨by ring, by ring, by ring, by ring⟩

/-- Toplota je sorazmerna z maso in z dvigom temperature: dvakratna masa da dvakratno, pol manjši dvig pol manjšo toploto.
trditev: FIZ-OS-9/toplota#sorazmernost
besedilo: »Dvakrat več vode potrebuje dvakrat več toplote. Za pol manjši dvig temperature je treba pol manj toplote. Toplota je sorazmerna z maso in z dvigom temperature.« -/
theorem sorazmernost (m c t d : ℝ) : Q (2 * m) c t (t + d) = 2 * Q m c t (t + d) ∧ Q m c t (t + d / 2) = Q m c t (t + d) / 2 ∧
    ∀ k, Q (k * m) c t (t + d) = k * Q m c t (t + d) ∧ Q m c t (t + k * d) = k * Q m c t (t + d) := by
  unfold Q
  exact ⟨by ring, by ring, fun k => ⟨by ring, by ring⟩⟩

/-- Premisli: 0,5 kg vode za 30 °C: spet 63 000 J, ker se učinka (·2 in :2) izničita.
trditev: FIZ-OS-9/toplota#premisli-voda
besedilo: »Spet $63\,000\,\text{J}$. Masa je dvakrat večja (toplota $\times 2$), dvig temperature pa pol manjši (toplota $: 2$). Učinka se izničita.« -/
theorem premisli_voda (t : ℝ) : Q 0.5 4200 t (t + 30) = 63000 ∧ (0.5 : ℝ) = 2 * 0.25 ∧ (30 : ℝ) = 60 / 2 ∧
    ∀ m c d, Q (2 * m) c t (t + d / 2) = Q m c t (t + d) := by
  unfold Q
  exact ⟨by ring, by norm_num, by norm_num, fun m c d => by ring⟩

/-- Razlaga 3: 63 000 : 0,25 : 60 = 4200; c je toplota za 1 kg in 1 °C.
trditev: FIZ-OS-9/toplota#specificna
besedilo: »63\,000 : 0{,}25 : 60 = 4200$. To število je lastnost vode. Imenujemo ga **specifična toplota** $c$: pove, koliko toplote potrebuje $1\,\text{kg}$ snovi, da se segreje za $1\,^\circ\text{C}$« -/
theorem specificna : (63000 / 0.25 / 60 : ℝ) = 4200 ∧ ∀ c t, Q 1 c t (t + 1) = c := by
  unfold Q
  exact ⟨by norm_num, fun c t => by ring⟩

/-- Razlaga 4: medenina (380) potrebuje več kot desetkrat manj toplote kot voda (4200) za vsak kilogram in vsako stopinjo.
trditev: FIZ-OS-9/toplota#medenina
besedilo: »Medenina potrebuje za vsak kilogram in vsako stopinjo več kot desetkrat manj toplote kot voda.« -/
theorem medenina (m t d : ℝ) (hm : 0 < m) (hd : 0 < d) : 10 * Q m 380 t (t + d) < Q m 4200 t (t + d) := by
  unfold Q
  have := mul_pos hm hd
  nlinarith

example := medenina 1 20 1 (by norm_num) (by norm_num)

/-- Premisli: 4200 J segreje 1 kg vode za 1 °C, 1 kg železa za približno 9 °C (9,3); železo potrebuje približno devetkrat manj toplote.
trditev: FIZ-OS-9/toplota#zelezo
besedilo: »Voda za $1\,^\circ\text{C}$, železo pa za približno $9\,^\circ\text{C}$ ($4200 : 450 \approx 9{,}3$). Železo potrebuje za vsako stopinjo približno devetkrat manj toplote kot voda, zato ga ista toplota segreje bolj.« -/
theorem zelezo (t dv dz : ℝ) (hv : Q 1 4200 t (t + dv) = 4200) (hz : Q 1 450 t (t + dz) = 4200) :
    dv = 1 ∧ dz = 4200 / 450 ∧ |dz - 9| < 0.5 ∧ |(4200 / 450 : ℝ) - 9.3| < 0.05 ∧ dv < dz := by
  unfold Q at hv hz
  have h1 : dv = 1 := by linarith
  have h2 : dz = 4200 / 450 := by linarith
  rw [h1, h2]
  refine ⟨rfl, rfl, ?_, ?_, by norm_num⟩ <;> rw [abs_lt] <;> norm_num

example := zelezo 20 1 (4200 / 450) (by unfold Q; norm_num) (by unfold Q; norm_num)

/-- Razlaga 5: količina q(m, d), ki je sorazmerna z maso in z dvigom temperature in je za 1 kg in 1 °C enaka c, je m·c·d.
trditev: FIZ-OS-9/toplota#enacba
besedilo: »$$Q = m \cdot c \cdot \Delta T$$« -/
theorem enacba (q : ℝ → ℝ → ℝ) (c : ℝ) (hm : ∀ k m d, q (k * m) d = k * q m d) (hd : ∀ k m d, q m (k * d) = k * q m d)
    (h1 : q 1 1 = c) (m d : ℝ) : q m d = m * c * d := by
  have a := hm m 1 d
  have b := hd d 1 1
  rw [mul_one] at a b
  rw [a, b, h1]; ring

example := enacba (fun m d => m * 4200 * d) 4200 (fun k m d => by ring) (fun k m d => by ring) (by norm_num) 2 80

/-- Razlika temperatur je v °C in K enaka (lestvici se razlikujeta za stalen zamik z); pri segrevanju je Q > 0, pri ohlajanju Q < 0
(m, c > 0).
trditev: FIZ-OS-9/toplota#predznak
besedilo: »Razlika temperatur je v $^\circ\text{C}$ in v kelvinih enaka. Pri segrevanju je $\Delta T > 0$ in telo toploto prejme. Pri ohlajanju je $\Delta T < 0$, zato je $Q < 0$: telo toploto odda.« -/
theorem predznak (m c tz tk z : ℝ) (hm : 0 < m) (hc : 0 < c) :
    (tk + z) - (tz + z) = tk - tz ∧ (0 < tk - tz ↔ 0 < Q m c tz tk) ∧ (tk - tz < 0 ↔ Q m c tz tk < 0) := by
  have h := mul_pos hm hc
  unfold Q
  exact ⟨by ring, (mul_pos_iff_of_pos_left h).symm, ⟨fun h' => mul_neg_of_pos_of_neg h h', fun h' => by
    by_contra hc
    have := mul_nonneg h.le (not_lt.1 hc)
    linarith⟩⟩

example := predznak 1.1 380 30 10 273 (by norm_num) (by norm_num)

/-- Razlaga 6: oblika za c (m ≠ 0, temperatura se spremeni).
trditev: FIZ-OS-9/toplota#oblika-c
besedilo: »$$c = \frac{Q}{m \cdot \Delta T}$$« -/
theorem oblika_c (m c tz tk q : ℝ) (hm : m ≠ 0) (ht : tk - tz ≠ 0) : q = Q m c tz tk ↔ c = q / (m * (tk - tz)) := by
  unfold Q
  rw [eq_div_iff (mul_ne_zero hm ht)]
  constructor <;> intro h <;> linarith

example := oblika_c 0.2 900 20 30 1800 (by norm_num) (by norm_num)

/-- Razlaga 6: oblika za spremembo temperature (m ≠ 0, c ≠ 0).
trditev: FIZ-OS-9/toplota#oblika-dt
besedilo: »$$\Delta T = \frac{Q}{m \cdot c}$$« -/
theorem oblika_dt (m c tz tk q : ℝ) (hm : m ≠ 0) (hc : c ≠ 0) : q = Q m c tz tk ↔ tk - tz = q / (m * c) := by
  unfold Q
  rw [eq_div_iff (mul_ne_zero hm hc)]
  constructor <;> intro h <;> linarith

example := oblika_dt 1.5 4200 20 40 126000 (by norm_num) (by norm_num)

/-- 500 g = 0,5 kg.
trditev: FIZ-OS-9/toplota#grami-kg
besedilo: »$500\,\text{g} = 0{,}5\,\text{kg}$.« -/
theorem grami_kg : grami 500 = 0.5 := by unfold grami; norm_num

/-- Simulacija: pri isti moči P in masi m se temperatura dviga s hitrostjo P/(m·c); železo (450) približno devetkrat hitreje kot voda.
trditev: FIZ-OS-9/toplota#simulacija
besedilo: »črta za železo je približno devetkrat strmejša, ker ima železo približno devetkrat manjši $c$.« -/
theorem simulacija (P m : ℝ) (hP : 0 < P) (hm : 0 < m) (T : ℝ → ℝ) (c t a : ℝ) (hc : 0 < c)
    (h : HasDerivAt (fun s => Q m c 0 (T s)) P t) (hT : HasDerivAt T a t) :
    a = P / (m * c) ∧ P / (m * 450) = 4200 / 450 * (P / (m * 4200)) ∧ |(4200 / 450 : ℝ) - 9| < 0.5 := by
  have h2 : HasDerivAt (fun s => Q m c 0 (T s)) (m * c * a) t := (hT.sub_const 0).const_mul (m * c)
  refine ⟨?_, by field_simp, by rw [abs_lt]; norm_num⟩
  rw [eq_div_iff (mul_pos hm hc).ne', h.unique h2]; ring

example := simulacija 4200 1 (by norm_num) (by norm_num) (fun s => s) 4200 0 1 (by norm_num)
  (((hasDerivAt_id (0 : ℝ)).sub_const 0).const_mul (1 * 4200) |>.congr_deriv (by norm_num)) (hasDerivAt_id 0)

/-! ## Primer 1 -/

/-- Obrazec: ΔT je razlika končne in začetne temperature; toplota je odvisna le od nje.
trditev: FIZ-OS-9/toplota#p1-obrazec
besedilo: »$Q = m \cdot c \cdot \Delta T$, kjer je $\Delta T = t_{\text{konč}} - t_{\text{zač}}$« -/
theorem p1_obrazec (m c tz tk dT : ℝ) (h : dT = tk - tz) : Q m c tz tk = m * c * dT := by rw [h, Q]

example := p1_obrazec 2 4200 15 95 80 (by norm_num)

/-- Primer 1, korak 1: potrebna je razlika 80; začetna temperatura 15 °C z dvigom 80 °C da 95 °C.
trditev: FIZ-OS-9/toplota#p1-razlika
besedilo: »Sprememba temperature, ker enačba potrebuje razliko: $\Delta T = 95 - 15 = 80\,^\circ\text{C}$.« -/
theorem p1_razlika (dT : ℝ) : 15 + dT = 95 ↔ dT = 95 - 15 ∧ (95 - 15 : ℝ) = 80 := by
  constructor
  · intro h; exact ⟨by linarith, by norm_num⟩
  · rintro ⟨h, _⟩; rw [h]; norm_num

/-- Primer 1, korak 2: toplota za 2 kg vode s 15 na 95 °C.
trditev: FIZ-OS-9/toplota#p1-toplota
besedilo: »Toplota: $Q = 2 \cdot 4200 \cdot 80 = 672\,000\,\text{J}$.« -/
theorem p1_toplota : Q 2 4200 15 95 = 2 * 4200 * 80 ∧ (2 * 4200 * 80 : ℝ) = 672000 := by unfold Q; norm_num

/-- Primer 1, odgovor v J in kJ.
trditev: FIZ-OS-9/toplota#p1-odgovor
besedilo: »voda prejme $672\,000\,\text{J} = 672\,\text{kJ}$ toplote.« -/
theorem p1_odgovor : Q 2 4200 15 95 = 672000 ∧ (672000 : ℝ) = kJ 672 := by unfold Q kJ; norm_num

/-! ## Primer 2 -/

/-- Obrazec z maso x gramov, pretvorjeno v kilograme.
trditev: FIZ-OS-9/toplota#p2-obrazec
besedilo: »$Q = m \cdot c \cdot \Delta T$, kjer je $\Delta T = t_{\text{konč}} - t_{\text{zač}}$; masa v $\text{kg}$« -/
theorem p2_obrazec (x c tz tk dT : ℝ) (h : dT = tk - tz) : Q (grami x) c tz tk = grami x * c * dT ∧ grami x = x / 1000 := by
  rw [h, Q]; exact ⟨rfl, rfl⟩

example := p2_obrazec 1100 380 30 10 (-20) (by norm_num)

/-- Primer 2, korak 1.
trditev: FIZ-OS-9/toplota#p2-masa
besedilo: »$1100\,\text{g} = 1{,}1\,\text{kg}$.« -/
theorem p2_masa : grami 1100 = 1.1 := by unfold grami; norm_num

/-- Primer 2, korak 2: pri ohlajanju s 30 na 10 °C je sprememba negativna.
trditev: FIZ-OS-9/toplota#p2-razlika
besedilo: »Sprememba temperature: $\Delta T = 10 - 30 = -20\,^\circ\text{C}$. Negativna je, ker se trobenta ohlaja.« -/
theorem p2_razlika (dT : ℝ) (h : 30 + dT = 10) : dT = 10 - 30 ∧ (10 - 30 : ℝ) = -20 ∧ dT < 0 :=
  ⟨by linarith, by norm_num, by linarith⟩

example := p2_razlika (-20) (by norm_num)

/-- Primer 2, korak 3: toplota trobente.
trditev: FIZ-OS-9/toplota#p2-toplota
besedilo: »Toplota: $Q = 1{,}1 \cdot 380 \cdot (-20) = -8360\,\text{J}$.« -/
theorem p2_toplota : Q (grami 1100) 380 30 10 = 1.1 * 380 * (-20) ∧ (1.1 * 380 * (-20) : ℝ) = -8360 := by
  unfold Q grami; norm_num

/-- Primer 2, odgovor: oddana toplota (nasprotna prejeti) je 8360 J, približno 8,4 kJ.
trditev: FIZ-OS-9/toplota#p2-odgovor
besedilo: »trobenta odda okolici $8360\,\text{J}$, približno $8{,}4\,\text{kJ}$ toplote (minus pomeni oddajanje).« -/
theorem p2_odgovor : -Q (grami 1100) 380 30 10 = 8360 ∧ Q (grami 1100) 380 30 10 < 0 ∧ |(8360 : ℝ) - kJ 8.4| < kJ 0.05 := by
  unfold Q grami kJ
  refine ⟨by norm_num, by norm_num, by rw [abs_lt]; norm_num⟩

/-! ## Primer 3 -/

/-- Obrazec za specifično toploto iz meritve (m ≠ 0, dT ≠ 0).
trditev: FIZ-OS-9/toplota#p3-obrazec
besedilo: »$c = \dfrac{Q}{m \cdot \Delta T}$« -/
theorem p3_obrazec (m c t dT q : ℝ) (hm : m ≠ 0) (hd : dT ≠ 0) (h : Q m c t (t + dT) = q) : c = q / (m * dT) := by
  rw [← h, Q]; field_simp; ring

example := p3_obrazec 0.2 900 20 10 1800 (by norm_num) (by norm_num) (by unfold Q; norm_num)

/-- Primer 3, korak 1: enačba za c je enakovredna Q = m·c·ΔT.
trditev: FIZ-OS-9/toplota#p3-oblika
besedilo: »obliko $c = \dfrac{Q}{m \cdot \Delta T}$.« -/
theorem p3_oblika (m c dT q : ℝ) (hm : m ≠ 0) (hd : dT ≠ 0) : c = q / (m * dT) ↔ q = m * c * dT := by
  rw [eq_div_iff (mul_ne_zero hm hd)]
  constructor <;> intro h <;> linarith

example := p3_oblika 0.2 900 10 1800 (by norm_num) (by norm_num)

/-- Primer 3, korak 2.
trditev: FIZ-OS-9/toplota#p3-masa
besedilo: »Maso pretvorimo: $200\,\text{g} = 0{,}2\,\text{kg}$.« -/
theorem p3_masa : grami 200 = 0.2 := by unfold grami; norm_num

/-- Primer 3, korak 3.
trditev: FIZ-OS-9/toplota#p3-razlika
besedilo: »Sprememba temperature: $\Delta T = 30 - 20 = 10\,^\circ\text{C}$.« -/
theorem p3_razlika (dT : ℝ) (h : 20 + dT = 30) : dT = 30 - 20 ∧ (30 - 20 : ℝ) = 10 := ⟨by linarith, by norm_num⟩

example := p3_razlika 10 (by norm_num)

/-- Primer 3, korak 4: iz mase 200 g, segretja z 20 na 30 °C in 1800 J.
trditev: FIZ-OS-9/toplota#p3-racun
besedilo: »Račun: $c = \dfrac{1800}{0{,}2 \cdot 10} = 900\,\dfrac{\mathrm{J}}{\mathrm{kg}\cdot{}^\circ\mathrm{C}}$.« -/
theorem p3_racun (c : ℝ) : Q (grami 200) c 20 30 = 1800 ↔ c = 1800 / (0.2 * 10) ∧ (1800 / (0.2 * 10) : ℝ) = 900 := by
  unfold Q grami
  constructor
  · intro h; exact ⟨by linarith, by norm_num⟩
  · rintro ⟨h, _⟩; rw [h]; norm_num

/-- Primer 3, korak 5: med vrednostmi tabele (voda, led, aluminij, železo, baker, medenina) ustreza le tretja, aluminij.
trditev: FIZ-OS-9/toplota#p3-tabela
besedilo: »Primerjava s tabelo: to vrednost ima aluminij.« -/
theorem p3_tabela (i : Fin 6) : Q (grami 200) ((![4200, 2100, 900, 450, 390, 380] : Fin 6 → ℝ) i) 20 30 = 1800 ↔ i = 2 := by
  unfold Q grami
  fin_cases i <;> simp <;> norm_num

/-! ## Primer 4 -/

/-- Obrazec: dvig temperature in končna temperatura (m, c ≠ 0).
trditev: FIZ-OS-9/toplota#p4-obrazec
besedilo: »$\Delta T = \dfrac{Q}{m \cdot c}$, nato $t_{\text{konč}} = t_{\text{zač}} + \Delta T$« -/
theorem p4_obrazec (m c tz tk q : ℝ) (hm : m ≠ 0) (hc : c ≠ 0) (h : Q m c tz tk = q) :
    tk - tz = q / (m * c) ∧ tk = tz + q / (m * c) := by
  have := (oblika_dt m c tz tk q hm hc).1 h.symm
  exact ⟨this, by linarith⟩

example := p4_obrazec 1.5 4200 20 40 126000 (by norm_num) (by norm_num) (by unfold Q; norm_num)

/-- Primer 4, korak 1: oblika za spremembo temperature.
trditev: FIZ-OS-9/toplota#p4-oblika
besedilo: »obliko $\Delta T = \dfrac{Q}{m \cdot c}$.« -/
theorem p4_oblika (m c dT q : ℝ) (hm : m ≠ 0) (hc : c ≠ 0) : dT = q / (m * c) ↔ q = m * c * dT := by
  rw [eq_div_iff (mul_ne_zero hm hc)]
  constructor <;> intro h <;> linarith

example := p4_oblika 1.5 4200 20 126000 (by norm_num) (by norm_num)

/-- Primer 4: dvig 20 °C, končna temperatura 40 °C; 20 °C ni končna temperatura.
trditev: FIZ-OS-9/toplota#p4
besedilo: »$\Delta T = \dfrac{126\,000}{1{,}5 \cdot 4200} = \dfrac{126\,000}{6300} = 20\,^\circ\text{C}$, torej $t_{\text{konč}} = 20\,^\circ\text{C} + 20\,^\circ\text{C} = 40\,^\circ\text{C}$. Pazi: $20\,^\circ\text{C}$ ni končna temperatura, ampak le dvig.« -/
theorem p4 (tk : ℝ) (h : Q 1.5 4200 20 tk = 126000) :
    tk - 20 = 126000 / (1.5 * 4200) ∧ (126000 / (1.5 * 4200) : ℝ) = 126000 / 6300 ∧ (126000 / 6300 : ℝ) = 20 ∧ tk = 20 + 20 ∧
    (20 + 20 : ℝ) = 40 ∧ tk ≠ 20 := by
  unfold Q at h
  have h1 : tk = 40 := by linarith
  rw [h1]; norm_num

example := p4 40 (by unfold Q; norm_num)

/-! ## Pogoste napake -/

/-- Napaka z grami: masa v gramih da tisočkrat prevelik rezultat; pri trobenti 1100 namesto 1,1.
trditev: FIZ-OS-9/toplota#n-grami
besedilo: »Če vstaviš $1100$ namesto $1{,}1$, je rezultat tisočkrat prevelik« -/
theorem n_grami (x c tz tk : ℝ) : Q x c tz tk = 1000 * Q (grami x) c tz tk ∧ grami 1100 = 1.1 := by
  unfold Q grami
  exact ⟨by ring, by norm_num⟩

/-- Napaka: 95 namesto razlike 95 − 15 da napačno toploto; toplota je odvisna le od razlike.
trditev: FIZ-OS-9/toplota#n-razlika
besedilo: »V enačbo ne gre $95\,^\circ\text{C}$, ampak $\Delta T = 95 - 15$. Toplota je odvisna od tega, *za koliko* se telo segreje.« -/
theorem n_razlika : Q 2 4200 15 95 = 2 * 4200 * (95 - 15) ∧ Q 2 4200 15 95 ≠ 2 * 4200 * 95 ∧
    ∀ m c tz tk z, Q m c (tz + z) (tk + z) = Q m c tz tk := by
  unfold Q
  exact ⟨rfl, by norm_num, fun m c tz tk z => by ring⟩

/-- Napaka: zamenjani temperaturi spremenita predznak toplote.
trditev: FIZ-OS-9/toplota#n-obrnjena
besedilo: »**Obrnjena razlika.** $\Delta T$ je vedno končna minus začetna. Če ju zamenjaš, dobiš napačen predznak in zamenjaš prejeto toploto z oddano.« -/
theorem n_obrnjena (m c tz tk : ℝ) : Q m c tk tz = -Q m c tz tk ∧ (0 < Q m c tz tk ↔ Q m c tk tz < 0) := by
  have : Q m c tk tz = -Q m c tz tk := by unfold Q; ring
  exact ⟨this, by rw [this]; exact neg_neg_iff_pos.symm⟩

/-- Napaka: pri enaki toploti q > 0 in masi m > 0 se bolj segreje snov z manjšim c; c je toplota za 1 kg in stopinjo.
trditev: FIZ-OS-9/toplota#n-vecji-c
besedilo: »Ravno obratno. $c$ pove, koliko toplote snov potrebuje za vsako stopinjo. Pri enaki toploti in masi se bolj segreje snov z manjšim $c$.« -/
theorem n_vecji_c (m c c' q t d d' : ℝ) (hm : 0 < m) (hc : 0 < c) (hq : 0 < q) (h : c < c') (h1 : Q m c t (t + d) = q)
    (h2 : Q m c' t (t + d') = q) : d' < d ∧ Q 1 c t (t + 1) = c := by
  have e1 := (oblika_dt m c t (t + d) q hm.ne' hc.ne').1 h1.symm
  have e2 := (oblika_dt m c' t (t + d') q hm.ne' (hc.trans h).ne').1 h2.symm
  rw [add_sub_cancel_left] at e1 e2
  refine ⟨?_, by unfold Q; ring⟩
  rw [e1, e2]
  exact div_lt_div_of_pos_left hq (mul_pos hm hc) (mul_lt_mul_of_pos_left h hm)

example := n_vecji_c 1 450 900 900 20 2 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by unfold Q; norm_num)
  (by unfold Q; norm_num)

/-- Pri enaki spremembi temperature (ohlajanje, isti c > 0) odda telo z večjo maso več toplote.
trditev: FIZ-OS-9/toplota#n-lonec
besedilo: »Velik lonec in skodelica se lahko ohladita za enako število stopinj, lonec pa odda veliko več toplote.« -/
theorem n_lonec (m M c tz tk : ℝ) (hc : 0 < c) (hm : m < M) (ht : tk < tz) : -Q m c tz tk < -Q M c tz tk := by
  unfold Q
  have := mul_pos (mul_pos (sub_pos.2 hm) hc) (sub_pos.2 ht)
  nlinarith

example := n_lonec 0.2 2 4200 80 20 (by norm_num) (by norm_num) (by norm_num)

/-! ## Povzetek in druge razlage -/

/-- Povzetek: enačba in predznak pri ohlajanju (m, c > 0).
trditev: FIZ-OS-9/toplota#povzetek
besedilo: »$Q = m \cdot c \cdot \Delta T$, kjer je $\Delta T = t_{\text{konč}} - t_{\text{zač}}$; pri ohlajanju je $Q$ negativen.« -/
theorem povzetek (m c tz tk dT : ℝ) (hm : 0 < m) (hc : 0 < c) (h : dT = tk - tz) :
    Q m c tz tk = m * c * dT ∧ (tk < tz → Q m c tz tk < 0) :=
  ⟨by rw [h, Q], fun ht => (predznak m c tz tk 0 hm hc).2.2.1 (by linarith)⟩

example := (povzetek 1.1 380 30 10 (-20) (by norm_num) (by norm_num) (by norm_num)).2 (by norm_num)

/-- Povzetek: vse kovine iz tabele (900, 450, 390, 380) se ob enaki toploti q > 0 in masi m > 0 segrejejo bolj kot voda (4200).
trditev: FIZ-OS-9/toplota#povzetek-kovine
besedilo: »Voda ima zelo velik $c$ ($4200\,\dfrac{\mathrm{J}}{\mathrm{kg}\cdot{}^\circ\mathrm{C}}$), kovine majhnega, zato se kovine ob enaki toploti segrejejo bolj.« -/
theorem povzetek_kovine (m q : ℝ) (hm : 0 < m) (hq : 0 < q) (c : ℝ) (hc : c = 900 ∨ c = 450 ∨ c = 390 ∨ c = 380) :
    c < 4200 ∧ q / (m * 4200) < q / (m * c) := by
  have h0 : 0 < c ∧ c < 4200 := by rcases hc with rfl | rfl | rfl | rfl <;> norm_num
  exact ⟨h0.2, div_lt_div_of_pos_left hq (mul_pos hm h0.1) (mul_lt_mul_of_pos_left h0.2 hm)⟩

example := povzetek_kovine 1 4200 (by norm_num) (by norm_num) 450 (by norm_num)

/-- Analogija: kozarec s širino dna A = m·c; ista količina vode q > 0 dvigne gladino v ožjem bolj; večja masa ali večji c je širši
kozarec.
trditev: FIZ-OS-9/toplota#analogija
besedilo: »Tako je z isto toploto pri železu (ozek kozarec) in vodi (širok). Večja masa pomeni širši kozarec, večji $c$ prav tako.« -/
theorem analogija (m c m' c' q : ℝ) (hq : 0 < q) (hm : 0 < m) (hc : 0 < c) :
    (m * c < m' * c' → q / (m' * c') < q / (m * c)) ∧ (m < m' → m * c < m' * c) ∧ (c < c' → m * c < m * c') ∧
    q / (1 * 4200) < q / (1 * 450) :=
  ⟨fun h => div_lt_div_of_pos_left hq (mul_pos hm hc) h, fun h => mul_lt_mul_of_pos_right h hc,
    fun h => mul_lt_mul_of_pos_left h hm, div_lt_div_of_pos_left hq (by norm_num) (by norm_num)⟩

example := (analogija 1 450 1 4200 4200 (by norm_num) (by norm_num) (by norm_num)).1 (by norm_num)

/-- Analogija: za enak dvig d > 0 potrebuje širši kozarec (večji m·c) več.
trditev: FIZ-OS-9/toplota#enak-dvig
besedilo: »Za enak dvig gladine potrebuje širok kozarec več vode. Natanko to pove $Q = m \cdot c \cdot \Delta T$.« -/
theorem enak_dvig (m c m' c' t d : ℝ) (hd : 0 < d) (h : m * c < m' * c') : Q m c t (t + d) < Q m' c' t (t + d) := by
  unfold Q
  rw [add_sub_cancel_left]
  exact mul_lt_mul_of_pos_right h hd

example := enak_dvig 1 450 1 4200 20 1 (by norm_num) (by norm_num)

/-- Bolj natančno: definicija c kot količnika je za snov z zakonom Q = m·c·ΔT neodvisna od mase in dviga (m, dT ≠ 0).
trditev: FIZ-OS-9/toplota#definicija
besedilo: »$$c = \frac{Q}{m \cdot \Delta T}$$« -/
theorem definicija (m c tz tk : ℝ) (hm : m ≠ 0) (ht : tk - tz ≠ 0) : c = Q m c tz tk / (m * (tk - tz)) :=
  (oblika_c m c tz tk _ hm ht).1 rfl

example := definicija 1 4200 20 80 (by norm_num) (by norm_num)

/-- Bolj natančno: iz c = Q/(m·ΔT) z množenjem z m·ΔT (≠ 0) sledi Q = m·c·ΔT.
trditev: FIZ-OS-9/toplota#iz-definicije
besedilo: »Ko enačbo pomnožimo z $m \cdot \Delta T$, dobimo $Q = m \cdot c \cdot \Delta T$.« -/
theorem iz_definicije (q m c dT : ℝ) (hm : m ≠ 0) (hd : dT ≠ 0) (h : c = q / (m * dT)) : q = m * c * dT := by
  rw [h]; field_simp

example := iz_definicije 1800 0.2 900 10 (by norm_num) (by norm_num) (by norm_num)

/-- Toplotna kapaciteta C = m·c: toplota za 1 °C in Q = C·ΔT; trobenta 418, čaj 1050.
trditev: FIZ-OS-9/toplota#kapaciteta
besedilo: »Zmnožek $C = m \cdot c$ imenujemo **toplotna kapaciteta** telesa. Pove, koliko toplote potrebuje celo telo, da se segreje za $1\,^\circ\text{C}$. Enačba je potem $Q = C \cdot \Delta T$. Juretova trobenta ima $C = 1{,}1 \cdot 380 = 418\,\mathrm{J/{}^\circ C}$, čaj v skodelici ($0{,}25\,\text{kg}$) pa $C = 0{,}25 \cdot 4200 = 1050\,\mathrm{J/{}^\circ C}$.« -/
theorem kapaciteta (m c C : ℝ) (h : C = m * c) : (∀ t, Q m c t (t + 1) = C) ∧ (∀ tz tk, Q m c tz tk = C * (tk - tz)) ∧
    (∀ t, Q 1.1 380 t (t + 1) = 418) ∧ (1.1 * 380 : ℝ) = 418 ∧ (∀ t, Q 0.25 4200 t (t + 1) = 1050) ∧ (0.25 * 4200 : ℝ) = 1050 := by
  unfold Q
  exact ⟨fun t => by rw [h]; ring, fun _ _ => by rw [h], fun t => by ring, by norm_num, fun t => by ring, by norm_num⟩

example := kapaciteta 1.1 380 418 (by norm_num)

/-! ## Preveri se -/

/-- Kviz 1: podatek c velja za 1 kg; k-krat težja trobenta potrebuje k-krat več toplote.
trditev: FIZ-OS-9/toplota#k1-masa
besedilo: »Podatek velja za $1\,\text{kg}$ snovi. Težja trobenta potrebuje sorazmerno več toplote.« -/
theorem k1_masa (k t : ℝ) : Q 1 380 t (t + 1) = 380 ∧ Q k 380 t (t + 1) = k * 380 := by unfold Q; constructor <;> ring

/-- Kviz 1: 380 J segreje kilogram medenine za eno stopinjo; z 1 J je dvig 1/380, ne 380.
trditev: FIZ-OS-9/toplota#k1-obrnjeno
besedilo: »Razmerje je obrnjeno: $380\,\text{J}$ je toplota za eno stopinjo, ne dvig temperature.« -/
theorem k1_obrnjeno (t d : ℝ) : (Q 1 380 t (t + d) = 380 ↔ d = 1) ∧ (Q 1 380 t (t + d) = 1 → d = 1 / 380 ∧ d ≠ 380) := by
  unfold Q
  refine ⟨⟨fun h => by linarith, fun h => by rw [h]; ring⟩, fun h => ?_⟩
  have : d = 1 / 380 := by linarith
  rw [this]; norm_num

example := (k1_obrnjeno 20 (1 / 380)).2 (by unfold Q; norm_num)

/-- Kviz 1: c je toplota za 1 kg in 1 °C (pri vsaki začetni temperaturi).
trditev: FIZ-OS-9/toplota#k1
besedilo: »Specifična toplota pove, koliko toplote potrebuje $1\,\text{kg}$ snovi za segretje za $1\,^\circ\text{C}$.« -/
theorem k1 (c t : ℝ) : Q 1 c t (t + 1) = c := by unfold Q; ring

/-- Kviz 2: snov z večjim c potrebuje za isto maso m > 0 in vsako stopinjo več toplote.
trditev: FIZ-OS-9/toplota#k2-obratno
besedilo: »Velja obratno: snov z večjim $c$ potrebuje za vsako stopinjo več toplote.« -/
theorem k2_obratno (m c c' t : ℝ) (hm : 0 < m) (h : c < c') : Q m c t (t + 1) < Q m c' t (t + 1) := by
  unfold Q; nlinarith

example := k2_obratno 1 390 900 20 (by norm_num) (by norm_num)

/-- Kviz 2: pri enaki masi in toploti (m, q > 0) pomeni različen c različen dvig.
trditev: FIZ-OS-9/toplota#k2-razlicen
besedilo: »Enaki sta masa in toplota, snov pa ne. Različen $c$ pomeni različen $\Delta T$.« -/
theorem k2_razlicen (m c c' q : ℝ) (hm : 0 < m) (hq : 0 < q) (hc : 0 < c) (hc' : 0 < c') :
    c ≠ c' ↔ q / (m * c) ≠ q / (m * c') := by
  refine not_congr ⟨fun h => by rw [h], fun h => ?_⟩
  rw [div_eq_div_iff (mul_pos hm hc).ne' (mul_pos hm hc').ne'] at h
  have := mul_pos hq hm
  apply mul_left_cancel₀ this.ne'
  linarith

example := k2_razlicen 1 390 900 100 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 2: dvig je tem večji, čim manjši je c; vrstni red voda, aluminij, baker (m, q > 0).
trditev: FIZ-OS-9/toplota#k2
besedilo: »Iz $\Delta T = \dfrac{Q}{m \cdot c}$: pri enakih $Q$ in $m$ je dvig tem večji, čim manjši je $c$. Voda ($4200$) se segreje najmanj, baker ($390$) najbolj.« -/
theorem k2 (m q : ℝ) (hm : 0 < m) (hq : 0 < q) : (∀ c c' : ℝ, 0 < c → c < c' → q / (m * c') < q / (m * c)) ∧
    q / (m * 4200) < q / (m * 900) ∧ q / (m * 900) < q / (m * 390) := by
  have h : ∀ c c' : ℝ, 0 < c → c < c' → q / (m * c') < q / (m * c) := fun c c' h0 h1 =>
    div_lt_div_of_pos_left hq (mul_pos hm h0) (mul_lt_mul_of_pos_left h1 hm)
  exact ⟨h, h _ _ (by norm_num) (by norm_num), h _ _ (by norm_num) (by norm_num)⟩

example := (k2 1 4200 (by norm_num) (by norm_num)).1 390 900 (by norm_num) (by norm_num)

/-- Kviz 3: pri isti spremembi temperature (≠ 0, c ≠ 0) različni masi dasta različni toploti.
trditev: FIZ-OS-9/toplota#k3-masa
besedilo: »Enaka je le sprememba temperature. Toplota je odvisna tudi od mase: $Q = m \cdot c \cdot \Delta T$.« -/
theorem k3_masa (m m' c tz tk : ℝ) (hc : c ≠ 0) (ht : tk - tz ≠ 0) (hm : m ≠ m') :
    Q m c tz tk ≠ Q m' c tz tk ∧ Q m c tz tk = m * c * (tk - tz) :=
  ⟨fun h => hm (mul_right_cancel₀ hc (mul_right_cancel₀ ht h)), rfl⟩

example := k3_masa 0.2 2 4200 80 20 (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 3: lonec odda 504 000 J, skodelica 50 400 J, desetkrat manj.
trditev: FIZ-OS-9/toplota#k3
besedilo: »$\Delta T$ in $c$ sta enaka, masa lonca pa je desetkrat večja. Lonec odda $504\,000\,\text{J}$, skodelica $50\,400\,\text{J}$.« -/
theorem k3 : (2 : ℝ) = 10 * 0.2 ∧ -Q 2 4200 80 20 = 504000 ∧ -Q 0.2 4200 80 20 = 50400 ∧ Q 2 4200 80 20 = 10 * Q 0.2 4200 80 20 := by
  unfold Q; norm_num

/-- Kviz 4: z začetno temperaturo namesto razlike dobiš 126 000.
trditev: FIZ-OS-9/toplota#k4-zacetna
besedilo: »To je $3 \cdot 4200 \cdot 10$: vstavil si začetno temperaturo. V enačbo gre $\Delta T = 30 - 10 = 20\,^\circ\text{C}$.« -/
theorem k4_zacetna : (3 * 4200 * 10 : ℝ) = 126000 ∧ Q 3 4200 10 30 ≠ 126000 ∧ Q 3 4200 10 30 = 3 * 4200 * (30 - 10) ∧
    (30 - 10 : ℝ) = 20 := by unfold Q; norm_num

/-- Kviz 4: s končno temperaturo dobiš 378 000.
trditev: FIZ-OS-9/toplota#k4-koncna
besedilo: »To je $3 \cdot 4200 \cdot 30$: vstavil si končno temperaturo namesto spremembe.« -/
theorem k4_koncna : (3 * 4200 * 30 : ℝ) = 378000 ∧ Q 3 4200 10 30 ≠ 378000 := by unfold Q; norm_num

/-- Kviz 4: brez spremembe temperature dobiš 12 600.
trditev: FIZ-OS-9/toplota#k4-brez
besedilo: »To je le $3 \cdot 4200$: pozabil si pomnožiti s spremembo temperature.« -/
theorem k4_brez : (3 * 4200 : ℝ) = 12600 ∧ Q 3 4200 10 30 ≠ 12600 ∧ Q 3 4200 10 30 = 3 * 4200 * 20 := by unfold Q; norm_num

/-- Kviz 4: toplota za 3 kg vode z 10 na 30 °C.
trditev: FIZ-OS-9/toplota#k4
besedilo: »$\Delta T = 30 - 10 = 20\,^\circ\text{C}$, torej $Q = 3 \cdot 4200 \cdot 20 = 252\,000\,\text{J}$.« -/
theorem k4 : (30 - 10 : ℝ) = 20 ∧ Q 3 4200 10 30 = 3 * 4200 * 20 ∧ (3 * 4200 * 20 : ℝ) = 252000 := by unfold Q; norm_num

/-- Kviz 5: z maso v gramih dobiš 3 900 000, tisočkrat preveč.
trditev: FIZ-OS-9/toplota#k5-grami
besedilo: »Maso si vstavil v gramih. Ker je $c$ podan na kilogram, vstavi $0{,}2\,\text{kg}$; tvoj rezultat je tisočkrat prevelik.« -/
theorem k5_grami (t : ℝ) : Q 200 390 t (t + 50) = 3900000 ∧ grami 200 = 0.2 ∧ Q 200 390 t (t + 50) = 1000 * Q 0.2 390 t (t + 50) := by
  unfold Q grami
  exact ⟨by ring, by norm_num, by ring⟩

/-- Kviz 5: 390 · 50 = 19 500 je toplota za 1 kg bakra, ne za 0,2 kg.
trditev: FIZ-OS-9/toplota#k5-brez-mase
besedilo: »To je $390 \cdot 50$: pozabil si pomnožiti z maso. Toliko bi prejel $1\,\text{kg}$ bakra.« -/
theorem k5_brez_mase (t : ℝ) : (390 * 50 : ℝ) = 19500 ∧ Q 1 390 t (t + 50) = 390 * 50 ∧ Q 0.2 390 t (t + 50) ≠ 19500 := by
  have : Q 0.2 390 t (t + 50) = 3900 := by unfold Q; ring
  rw [this]
  exact ⟨by norm_num, by unfold Q; ring, by norm_num⟩

/-- Kviz 5: toplota za 200 g bakra pri dvigu za 50 °C.
trditev: FIZ-OS-9/toplota#k5
besedilo: »$200\,\text{g} = 0{,}2\,\text{kg}$, zato je $Q = 0{,}2 \cdot 390 \cdot 50 = 3900\,\text{J}$.« -/
theorem k5 (t : ℝ) : grami 200 = 0.2 ∧ Q (grami 200) 390 t (t + 50) = 0.2 * 390 * 50 ∧ (0.2 * 390 * 50 : ℝ) = 3900 := by
  unfold Q grami
  exact ⟨by norm_num, by ring, by norm_num⟩

end Evklid.Lekcije.FIZ_OS_9.Toplota
