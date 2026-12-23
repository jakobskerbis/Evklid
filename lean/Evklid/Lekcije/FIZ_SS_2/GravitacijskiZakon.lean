/-
vir: content/lessons/FIZ-SS-2/gravitacijski-zakon.md
sha256: dbbb9dac3b9a8564eadca2505f089af3ead49332ce37f80a09b6a0b37420a29e
Model: količine so realna števila v osnovnih enotah SI (enote izpuščene), legi teles sta vektorja v evklidskem prostoru ℝ³,
razdalja r je med središčema. Zakoni v predpostavkah: gravitacijski zakon `Fg G m₁ m₂ r` = G·m₁m₂/r² (v `zakon` je njegova oblika
izpeljana iz sorazmernosti z maso, 3. Newtonovega zakona in obratnega kvadrata razdalje), 2. Newtonov zakon F = ma, centripetalni pospešek v²/r.
Satelit na krožnem tiru je `Krozi G M m r v`: gravitacijska sila = m·v²/r; obhodni čas `cas r v` = 2πr/v. Konstante iz lekcije:
G = 6,67·10⁻¹¹ (`G0`), M_Z = 5,97·10²⁴ (`MZ`), R_Z = 6,37·10⁶ (`RZ`), GM_Z = 3,98·10¹⁴ (`GMZ`). Tretji koren je `k3`.
»≈« je dokazan z mejami na zapisana mesta. Razmerje obhodnih časov 16 (GEO : ISS) je v lekciji iz zaokroženih 24 h : 1,5 h;
s polmeroma 42,2 in 6,79 je 15,5, zato je dokazana meja |razmerje − 16| < 1.
Ni v Leanu: da zakon velja za resnična telesa (izkustvo), vrednost G, Keplerjeva zgodovina in polton 16 : 15, eliptični tiri z
veliko polosjo, zakon za razsežna krogelna telesa, letnice in zgodbe, lebdenje kot občutek, trenje klavirjev, razlika
med zvokom in gravitacijo, met paličice s stolpa, simulacija, risbe, vrstni red korakov, besedila nalog.
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false

namespace Evklid.Lekcije.FIZ_SS_2.GravitacijskiZakon

open Real

/-- Gravitacijska konstanta. -/
noncomputable def G0 : ℝ := 6.67 * 10 ^ (-11 : ℤ)
/-- Masa Zemlje. -/
noncomputable def MZ : ℝ := 5.97 * 10 ^ 24
/-- Polmer Zemlje. -/
noncomputable def RZ : ℝ := 6.37 * 10 ^ 6
/-- Zaokroženi produkt GM za Zemljo. -/
noncomputable def GMZ : ℝ := 3.98 * 10 ^ 14
/-- Gravitacijska sila. -/
noncomputable def Fg (G m₁ m₂ r : ℝ) : ℝ := G * (m₁ * m₂ / r ^ 2)
/-- Težni pospešek na razdalji r od središča telesa z danim produktom GM. -/
noncomputable def tp (GM r : ℝ) : ℝ := GM / r ^ 2
/-- Telo z maso m kroži s hitrostjo v okoli telesa z maso M: gravitacija je centripetalna sila. -/
def Krozi (G M m r v : ℝ) : Prop := Fg G M m r = m * v ^ 2 / r
/-- Obhodni čas. -/
noncomputable def cas (r v : ℝ) : ℝ := 2 * π * r / v
/-- Hitrost na krožnem tiru. -/
noncomputable def hk (GM r : ℝ) : ℝ := √(GM / r)
/-- Tretji koren. -/
noncomputable def k3 (x : ℝ) : ℝ := x ^ (1 / 3 : ℝ)
/-- Prostor. -/
abbrev Prostor := EuclideanSpace ℝ (Fin 3)
/-- Sila telesa v legi y (masa m₂) na telo v legi x (masa m₁): velikost po zakonu, smer od x proti y. -/
noncomputable def sila (G m₁ m₂ : ℝ) (x y : Prostor) : Prostor := (Fg G m₁ m₂ ‖y - x‖ / ‖y - x‖) • (y - x)

/-! ## Pomožno -/

/-- pomozno -/
theorem pi_meji : 3.1415 < π ∧ π < 3.1416 ∧ 9.8695 < π ^ 2 ∧ π ^ 2 < 9.8697 := by
  have h1 := Real.pi_gt_d6
  have h2 := Real.pi_lt_d6
  refine ⟨by linarith, by linarith, ?_, ?_⟩ <;> nlinarith

/-- pomozno -/
theorem koren_meja {x : ℝ} (b d : ℝ) (hd : 0 < d) (hb : 0 ≤ b - d) (h1 : (b - d) ^ 2 < x) (h2 : x < (b + d) ^ 2) :
    |√x - b| < d := by
  have h3 := (Real.lt_sqrt hb).2 h1
  have h4 := (Real.sqrt_lt' (by linarith : 0 < b + d)).2 h2
  rw [abs_lt]; constructor <;> linarith

/-- pomozno -/
theorem k3_kub {x : ℝ} (hx : 0 ≤ x) : k3 x ^ 3 = x := by
  rw [k3, ← Real.rpow_natCast, ← Real.rpow_mul hx]; norm_num

/-- pomozno -/
theorem k3_iff {x r : ℝ} (hx : 0 ≤ x) (hr : 0 ≤ r) : r ^ 3 = x ↔ r = k3 x := by
  constructor
  · rintro rfl
    rw [k3, ← Real.rpow_natCast, ← Real.rpow_mul hr]; norm_num
  · rintro rfl; exact k3_kub hx

/-- pomozno -/
theorem kub_meja {r x : ℝ} (hr : 0 ≤ r) (h : r ^ 3 = x) (b d : ℝ) (hd : 0 < d) (hb : 0 ≤ b - d) (h1 : (b - d) ^ 3 < x)
    (h2 : x < (b + d) ^ 3) : |r - b| < d := by
  have a := lt_of_pow_lt_pow_left₀ 3 hr (by rw [h]; exact h1 : (b - d) ^ 3 < r ^ 3)
  have c := lt_of_pow_lt_pow_left₀ 3 (by linarith) (by rw [h]; exact h2 : r ^ 3 < (b + d) ^ 3)
  rw [abs_lt]; constructor <;> linarith

/-- Hitrost na krožnem tiru.
pomozno -/
theorem krozi_iff {G M m r v : ℝ} (hm : 0 < m) (hr : 0 < r) (hG : 0 < G * M) (hv : 0 ≤ v) :
    Krozi G M m r v ↔ v = hk (G * M) r := by
  unfold Krozi Fg hk
  rw [eq_comm (a := v), Real.sqrt_eq_iff_mul_self_eq (by positivity) hv]
  constructor
  · intro h
    field_simp at h ⊢
    linarith
  · intro h
    have : v ^ 2 = G * M / r := by rw [sq, ← h]
    rw [this]; field_simp

/-- pomozno -/
theorem cas_kvadrat {GM r : ℝ} (hG : 0 < GM) (hr : 0 < r) : cas r (hk GM r) ^ 2 = 4 * π ^ 2 / GM * r ^ 3 ∧
    0 < cas r (hk GM r) := by
  have h0 : 0 < hk GM r := by unfold hk; positivity
  have h1 : hk GM r ^ 2 = GM / r := by rw [hk, Real.sq_sqrt (by positivity)]
  have := Real.pi_pos
  refine ⟨?_, by unfold cas; positivity⟩
  rw [cas, div_pow, h1]; field_simp; ring

/-- Meje za obhodni čas.
pomozno -/
theorem cas_meja {GM r : ℝ} (hG : 0 < GM) (hr : 0 < r) (b d : ℝ) (hd : 0 < d) (hb : 0 ≤ b - d)
    (h1 : (b - d) ^ 2 < 4 * π ^ 2 / GM * r ^ 3) (h2 : 4 * π ^ 2 / GM * r ^ 3 < (b + d) ^ 2) : |cas r (hk GM r) - b| < d := by
  have a := cas_kvadrat hG hr
  rw [← Real.sqrt_sq a.2.le, a.1]
  exact koren_meja b d hd hb h1 h2

/-- Hitrost pada in obhodni čas raste s polmerom.
pomozno -/
theorem vis_ji {GM r r' : ℝ} (hG : 0 < GM) (hr : 0 < r) (h : r < r') :
    hk GM r' < hk GM r ∧ 2 * π * r < 2 * π * r' ∧ cas r (hk GM r) < cas r' (hk GM r') := by
  have hp := Real.pi_pos
  have h' := hr.trans h
  have a : hk GM r' < hk GM r := Real.sqrt_lt_sqrt (by positivity) (div_lt_div_of_pos_left hG hr h)
  have b : 2 * π * r < 2 * π * r' := mul_lt_mul_of_pos_left h (by positivity)
  have c : 0 < hk GM r' := by unfold hk; positivity
  exact ⟨a, b, div_lt_div₀ b a.le (by positivity) c⟩

/-- Sila pri c-kratni razdalji.
pomozno -/
theorem Fg_krat (G m₁ m₂ r c : ℝ) : Fg G m₁ m₂ (c * r) = Fg G m₁ m₂ r / c ^ 2 := by
  unfold Fg; rw [mul_pow, mul_comm (c ^ 2), ← div_div]; ring

/-- pomozno -/
theorem tp_krat (GM r c : ℝ) : tp GM (c * r) = tp GM r / c ^ 2 := by
  unfold tp; rw [mul_pow, mul_comm (c ^ 2), ← div_div]

/-! ## Razlaga: sila -/

/-- Razlaga, iz risbe: sili na telesi v legah x ≠ y sta nasprotni, enako veliki (velikost po zakonu, r = |y − x|) in vzdolž
zveznice središč.
trditev: FIZ-SS-2/gravitacijski-zakon#sili
besedilo: »Sili sta enako dolgi in nasprotno usmerjeni, kot zahteva 3. Newtonov zakon. Sila deluje vzdolž zveznice središč. Razdaljo $r$ merimo med **središčema**« -/
theorem sili {G m₁ m₂ : ℝ} (hG : 0 < G) (h1 : 0 < m₁) (h2 : 0 < m₂) {x y : Prostor} (hxy : x ≠ y) :
    sila G m₁ m₂ x y = -sila G m₂ m₁ y x ∧ ‖sila G m₁ m₂ x y‖ = ‖sila G m₂ m₁ y x‖ ∧
      ‖sila G m₁ m₂ x y‖ = Fg G m₁ m₂ ‖y - x‖ ∧ ∃ c : ℝ, 0 < c ∧ sila G m₁ m₂ x y = c • (y - x) := by
  have hr : 0 < ‖y - x‖ := norm_pos_iff.2 (sub_ne_zero.2 hxy.symm)
  have hc : 0 < Fg G m₁ m₂ ‖y - x‖ := by unfold Fg; positivity
  have e : sila G m₁ m₂ x y = -sila G m₂ m₁ y x := by
    unfold sila
    rw [norm_sub_rev x y, show x - y = -(y - x) by abel, smul_neg, neg_neg]
    unfold Fg; rw [mul_comm m₁ m₂]
  refine ⟨e, by rw [e, norm_neg], ?_, ⟨_, div_pos hc hr, rfl⟩⟩
  rw [sila, norm_smul, Real.norm_of_nonneg (by positivity), div_mul_cancel₀ _ hr.ne']

example := sili (G := 1) (m₁ := 1) (m₂ := 2) (by norm_num) (by norm_num) (by norm_num)
  (x := 0) (y := EuclideanSpace.single 0 1) (by
    intro h
    have := congrArg (fun v : Prostor => v 0) h
    simp at this)

/-- Razlaga: Luna je 384 000 km od središča, to je približno 60 Zemljinih polmerov.
trditev: FIZ-SS-2/gravitacijski-zakon#luna-razdalja
besedilo: »Luna je od središča Zemlje oddaljena približno $60$ Zemljinih polmerov ($384\,000\,\mathrm{km}$)« -/
theorem luna_razdalja : |384000 * 1000 / RZ - 60| < 0.5 := by rw [abs_lt]; norm_num [RZ]

/-- Tabela: pospešek na površju iz GM/R².
trditev: FIZ-SS-2/gravitacijski-zakon#jabolko
besedilo: »| jabolko | $1\,R_Z$ | $9{,}81\,\mathrm{m/s^2}$ |« -/
theorem jabolko : |tp (G0 * MZ) (1 * RZ) - 9.81| < 0.005 := by rw [abs_lt]; norm_num [tp, G0, MZ, RZ]

/-- Tabela: centripetalni pospešek Lune v²/r z v = 2πr/t₀, t₀ = 27,3 dneva.
trditev: FIZ-SS-2/gravitacijski-zakon#luna-pospesek
besedilo: »| Luna | $60\,R_Z$ | $0{,}00272\,\mathrm{m/s^2}$ |« -/
theorem luna_pospesek (v a : ℝ) (hv : v = 2 * π * (384000 * 1000) / (27.3 * 86400)) (ha : a = v ^ 2 / (384000 * 1000)) :
    |a - 0.00272| < 0.000005 ∧ |384000 * 1000 / RZ - 60| < 0.5 := by
  refine ⟨?_, luna_razdalja⟩
  obtain ⟨h1, h2, h3, h4⟩ := pi_meji
  have e : a = 4 * π ^ 2 * (384000 * 1000) / (27.3 * 86400) ^ 2 := by rw [ha, hv]; ring
  rw [e, abs_lt]; constructor <;> linarith

example := luna_pospesek _ _ rfl rfl

/-- Razlaga: razmerje pospeškov je 60² (na stotice), obratni kvadrat: pri 2r četrtina, pri 3r devetina.
trditev: FIZ-SS-2/gravitacijski-zakon#kvadrat
besedilo: »Razdalja je $60$-krat večja, pospešek pa $9{,}81 : 0{,}00272 \approx 3600$-krat manjši. In $60^2 = 3600$. Privlak Zemlje je torej **obratno sorazmeren s kvadratom razdalje**: pri dvakratni razdalji je štirikrat manjši, pri trikratni devetkrat.« -/
theorem kvadrat : |(9.81 / 0.00272 : ℝ) - 3600| < 50 ∧ (60 ^ 2 : ℝ) = 3600 ∧
    (∀ G m₁ m₂ r, Fg G m₁ m₂ (2 * r) = Fg G m₁ m₂ r / 4) ∧ (∀ G m₁ m₂ r, Fg G m₁ m₂ (3 * r) = Fg G m₁ m₂ r / 9) ∧
    ∀ G m₁ m₂ r c, Fg G m₁ m₂ (c * r) = Fg G m₁ m₂ r / c ^ 2 := by
  refine ⟨by rw [abs_lt]; norm_num, by norm_num, fun G a b r => ?_, fun G a b r => ?_, Fg_krat⟩ <;> rw [Fg_krat] <;> norm_num

/-- Razlaga: sila na telo je sorazmerna z njegovo maso, sili sta po 3. Newtonovem zakonu enaki; zato raste enako z drugo maso,
sila K·m₁ (samo z m₁) pa bi zakon kršila pri različnih masah.
trditev: FIZ-SS-2/gravitacijski-zakon#masi
besedilo: »Ker telesi delujeta drugo na drugo enako, mora sila na enak način rasti tudi z maso drugega telesa. Če bi bila sorazmerna le z $m_1$, bi bila sila jabolka na Zemljo drugačna od sile Zemlje na jabolko, kar krši 3. Newtonov zakon.« -/
theorem masi (F : ℝ → ℝ → ℝ) (h1 : ∀ c m₁ m₂, F (c * m₁) m₂ = c * F m₁ m₂) (h3 : ∀ m₁ m₂, F m₁ m₂ = F m₂ m₁) :
    (∀ c m₁ m₂, F m₁ (c * m₂) = c * F m₁ m₂) ∧ ∀ K m₁ m₂ : ℝ, K ≠ 0 → m₁ ≠ m₂ → K * m₁ ≠ K * m₂ :=
  ⟨fun c m₁ m₂ => by rw [h3, h1, h3], fun _ _ _ hK h => fun e => h (mul_left_cancel₀ hK e)⟩

example := (masi (fun a b => a * b) (fun _ _ _ => by ring) (fun _ _ => by ring)).2 1 1 2 (by norm_num) (by norm_num)

/-- Gravitacijski zakon: sila F(m₁, m₂, r), ki je sorazmerna z m₁, izpolnjuje 3. Newtonov zakon in pada s kvadratom
razdalje, je nujno G·m₁m₂/r² z eno samo konstanto G (= F(1, 1, 1)).
trditev: FIZ-SS-2/gravitacijski-zakon#zakon
besedilo: »$$F_g = G\,\frac{m_1 m_2}{r^2}$$« -/
theorem zakon (F : ℝ → ℝ → ℝ → ℝ) (h1 : ∀ c m₁ m₂ r, F (c * m₁) m₂ r = c * F m₁ m₂ r)
    (h3 : ∀ m₁ m₂ r, F m₁ m₂ r = F m₂ m₁ r) (h2 : ∀ m₁ m₂ r c, 0 < c → F m₁ m₂ (c * r) = F m₁ m₂ r / c ^ 2) :
    ∃! G : ℝ, ∀ m₁ m₂ r : ℝ, 0 < r → F m₁ m₂ r = G * (m₁ * m₂ / r ^ 2) := by
  refine ⟨F 1 1 1, fun m₁ m₂ r hr => ?_, fun G hG => ?_⟩
  · have a := h2 m₁ m₂ 1 r hr
    rw [mul_one] at a
    have b := h1 m₁ 1 m₂ 1
    have c := h1 m₂ 1 1 1
    rw [mul_one] at b c
    rw [a, b, h3, c]; ring
  · have := hG 1 1 1 one_pos
    norm_num at this
    exact this.symm

example := zakon (fun a b r => a * b / r ^ 2) (fun _ _ _ _ => by ring) (fun _ _ _ => by ring) (fun _ _ _ _ _ => by
  rw [mul_pow, mul_comm (_ ^ 2 : ℝ), div_div])

/-! ## Razlaga: težni pospešek -/

/-- Razlaga: teža mg je gravitacijska sila na površju; to velja natanko za g = GM/R².
trditev: FIZ-SS-2/gravitacijski-zakon#teza
besedilo: »$$G\,\frac{M_Z\, m}{R_Z^2} = m g$$« -/
theorem teza {m : ℝ} (hm : 0 < m) (G M R g : ℝ) : G * (M * m / R ^ 2) = m * g ↔ g = G * M / R ^ 2 := by
  constructor
  · intro h
    refine mul_left_cancel₀ hm.ne' ?_
    rw [← h]; ring
  · rintro rfl; ring

example := teza (m := 1) (by norm_num) 1 2 1 2

/-- Razlaga: iz enakosti teže in gravitacijske sile.
trditev: FIZ-SS-2/gravitacijski-zakon#tezni-pospesek
besedilo: »$$g = \frac{G M_Z}{R_Z^2}$$« -/
theorem tezni_pospesek {m G M R g : ℝ} (hm : 0 < m) (h : Fg G M m R = m * g) : g = G * M / R ^ 2 := by
  refine mul_left_cancel₀ hm.ne' ?_
  rw [← h, Fg]; ring

example := tezni_pospesek (m := 1) (G := 1) (M := 2) (R := 1) (g := 2) (by norm_num) (by norm_num [Fg])

/-- Razlaga: vrednosti za Zemljo in splošni težni pospešek.
trditev: FIZ-SS-2/gravitacijski-zakon#tezni-vrednost
besedilo: »Števec je $G M_Z = 6{,}67 \cdot 10^{-11} \cdot 5{,}97 \cdot 10^{24} \approx 3{,}98 \cdot 10^{14}\,\mathrm{m^3/s^2}$; ta produkt bomo potrebovali pri satelitih. Iz tega dobimo $g \approx 9{,}81\,\mathrm{m/s^2}$. Višje nad Zemljo ali na drugem planetu je težni pospešek drugačen: $g = \dfrac{G M}{r^2}$.« -/
theorem tezni_vrednost : G0 * MZ = 6.67 * 10 ^ (-11 : ℤ) * (5.97 * 10 ^ 24) ∧ |G0 * MZ - 3.98 * 10 ^ 14| < 0.005 * 10 ^ 14 ∧
    |tp (G0 * MZ) RZ - 9.81| < 0.005 ∧ |tp GMZ RZ - 9.81| < 0.005 ∧
    ∀ m G M r g : ℝ, 0 < m → Fg G M m r = m * g → g = G * M / r ^ 2 := by
  refine ⟨rfl, by rw [abs_lt]; norm_num [G0, MZ], by rw [abs_lt]; norm_num [tp, G0, MZ, RZ],
    by rw [abs_lt]; norm_num [tp, GMZ, RZ], fun m G M r g hm h => tezni_pospesek hm h⟩

example := tezni_vrednost.2.2.2.2 1 1 2 1 2 (by norm_num) (by norm_num [Fg])

/-- Premisli: višina en Zemljin polmer; kdor vzame samo višino, dobi vso težo namesto četrtine.
trditev: FIZ-SS-2/gravitacijski-zakon#cetrtina
besedilo: »Četrtino. Višina je en Zemljin polmer, zato je satelit od središča oddaljen $2\,R_Z$. Razdalja od središča se je podvojila, sila je štirikrat manjša. Kdor vzame za $r$ samo višino, dobi napačen rezultat.« -/
theorem cetrtina {G M m : ℝ} (h0 : 0 < G * (M * m)) : 6370 * 1000 = RZ ∧ RZ + RZ = 2 * RZ ∧
    Fg G M m (RZ + RZ) = Fg G M m RZ / 4 ∧ Fg G M m RZ ≠ Fg G M m RZ / 4 := by
  refine ⟨by norm_num [RZ], by ring, by rw [← two_mul, Fg_krat]; norm_num, fun h => ?_⟩
  have : 0 < Fg G M m RZ := by
    rw [Fg, ← mul_div_assoc]; have : 0 < RZ := by norm_num [RZ]
    positivity
  linarith

example := cetrtina (G := 1) (M := 1) (m := 1) (by norm_num)

/-- Razlaga, graf: g = 9,81/x² za x-kratnik polmera; pada, a ni nikoli 0.
trditev: FIZ-SS-2/gravitacijski-zakon#graf-g
besedilo: »Opazi: pri $r = 2\,R_Z$ je $g \approx 2{,}45\,\mathrm{m/s^2}$, četrtina vrednosti na tleh, pri $3\,R_Z$ pa le še devetina, približno $1{,}09\,\mathrm{m/s^2}$. Krivulja se hitro položi, a nikoli ne pade na nič.« -/
theorem graf_g : |(9.81 / 2 ^ 2 : ℝ) - 2.45| < 0.005 ∧ |(9.81 / 3 ^ 2 : ℝ) - 1.09| < 0.005 ∧
    (∀ GM r, tp GM (2 * r) = tp GM r / 4) ∧ (∀ GM r, tp GM (3 * r) = tp GM r / 9) ∧
    (∀ x y : ℝ, 0 < x → x < y → 9.81 / y ^ 2 < 9.81 / x ^ 2) ∧ ∀ x : ℝ, 0 < x → 9.81 / x ^ 2 ≠ 0 := by
  refine ⟨by rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num, fun GM r => ?_, fun GM r => ?_, fun x y hx h => ?_,
    fun x hx => by positivity⟩
  · rw [tp_krat]; norm_num
  · rw [tp_krat]; norm_num
  · exact div_lt_div_of_pos_left (by norm_num) (by positivity) (pow_lt_pow_left₀ h hx.le two_ne_zero)

example := graf_g.2.2.2.2.1 1 2 (by norm_num) (by norm_num)
example := graf_g.2.2.2.2.2 1 (by norm_num)

/-- Premisli: ista sila F, pospeška F/m; za jabolko z maso do 0,5 kg je razmerje mas in pospeškov več kot 10²⁵.
trditev: FIZ-SS-2/gravitacijski-zakon#enaka-sila
besedilo: »Enaka sila ne pomeni enakega pospeška. Po 2. Newtonovem zakonu je $a = \dfrac{F}{m}$. Masa Zemlje je več kot $10^{25}$-krat večja od mase jabolka, zato je njen pospešek nemerljivo majhen.« -/
theorem enaka_sila {F m aj aZ : ℝ} (hF : 0 < F) (hm : 0 < m) (hm' : m ≤ 0.5) (h1 : F = m * aj) (h2 : F = MZ * aZ) :
    aj = F / m ∧ aZ = F / MZ ∧ 10 ^ 25 < MZ / m ∧ aZ < aj / 10 ^ 25 := by
  have hM : (0 : ℝ) < MZ := by norm_num [MZ]
  have e1 : aj = F / m := by rw [eq_div_iff hm.ne', h1, mul_comm]
  have e2 : aZ = F / MZ := by rw [eq_div_iff hM.ne', h2, mul_comm]
  have e3 : 10 ^ 25 * m < MZ := by unfold MZ; linarith
  refine ⟨e1, e2, by rwa [lt_div_iff₀ hm], ?_⟩
  rw [e1, e2, div_div]
  exact div_lt_div_of_pos_left hF (by positivity) (by linarith)

example := enaka_sila (F := MZ) (m := 0.1) (aj := 10 * MZ) (aZ := 1) (by norm_num [MZ]) (by norm_num) (by norm_num)
  (by ring) (by ring)

/-! ## Razlaga: sateliti -/

/-- Razlaga: 2. Newtonov zakon F = ma s centripetalnim pospeškom a = v²/r in F po gravitacijskem zakonu.
trditev: FIZ-SS-2/gravitacijski-zakon#satelit-enacba
besedilo: »$$G\,\frac{M m}{r^2} = \frac{m v^2}{r}$$« -/
theorem satelit_enacba {G M m r v a F : ℝ} (hF : F = Fg G M m r) (hN : F = m * a) (ha : a = v ^ 2 / r) :
    G * (M * m / r ^ 2) = m * v ^ 2 / r := by
  have : Fg G M m r = m * v ^ 2 / r := by rw [← hF, hN, ha]; ring
  exact this

example := satelit_enacba (G := 1) (M := 1) (m := 1) (r := 1) (v := 1) (by rfl) (by norm_num [Fg]) (by norm_num : (1 : ℝ) = _)

/-- Razlaga: hitrost na krožnem tiru.
trditev: FIZ-SS-2/gravitacijski-zakon#satelit-hitrost
besedilo: »$$v = \sqrt{\frac{G M}{r}}$$« -/
theorem satelit_hitrost {G M m r v : ℝ} (hm : 0 < m) (hr : 0 < r) (hG : 0 < G * M) (hv : 0 ≤ v) :
    G * (M * m / r ^ 2) = m * v ^ 2 / r ↔ v = √(G * M / r) := krozi_iff hm hr hG hv

example := satelit_hitrost (G := 1) (M := 1) (m := 1) (r := 1) (v := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Satelita na istem tiru.
pomozno -/
theorem krozi_zgled {m : ℝ} (hm : 0 < m) : Krozi 1 4 m 1 2 := (krozi_iff hm (by norm_num) (by norm_num) (by norm_num)).2 (by
  rw [hk, show (1 * 4 / 1 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)])

/-- Razlaga: satelita z masama m, m' na istem tiru imata isto hitrost.
trditev: FIZ-SS-2/gravitacijski-zakon#masa-se-pokrajsa
besedilo: »Masa satelita $m$ se pokrajša: majhen satelit in velika postaja na istem tiru letita enako hitro.« -/
theorem masa_se_pokrajsa {G M m m' r v v' : ℝ} (hm : 0 < m) (hm' : 0 < m') (hr : 0 < r) (hG : 0 < G * M) (hv : 0 ≤ v)
    (hv' : 0 ≤ v') (h : Krozi G M m r v) (h' : Krozi G M m' r v') : v = v' := by
  rw [(krozi_iff hm hr hG hv).1 h, (krozi_iff hm' hr hG hv').1 h']

example := masa_se_pokrajsa (m := 1) (m' := 2) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (krozi_zgled (by norm_num)) (krozi_zgled (by norm_num))

/-- Razlaga: dlje od središča.
trditev: FIZ-SS-2/gravitacijski-zakon#dlje
besedilo: »Dlje od središča je hitrost manjša, pot okoli pa daljša, zato obhodni čas hitro raste. Hitrost vstavimo v $t_0 = \dfrac{2\pi r}{v}$ in kvadriramo:« -/
theorem dlje {GM r r' : ℝ} (hG : 0 < GM) (hr : 0 < r) (h : r < r') : √(GM / r') < √(GM / r) ∧ 2 * π * r < 2 * π * r' ∧
    2 * π * r / √(GM / r) < 2 * π * r' / √(GM / r') ∧ (2 * π * r / √(GM / r)) ^ 2 = 4 * π ^ 2 / GM * r ^ 3 :=
  ⟨(vis_ji hG hr h).1, (vis_ji hG hr h).2.1, (vis_ji hG hr h).2.2, (cas_kvadrat hG hr).1⟩

example := dlje (GM := 1) (r := 1) (r' := 2) (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga: kvadrat obhodnega časa satelita.
trditev: FIZ-SS-2/gravitacijski-zakon#kepler
besedilo: »$$t_0^2 = \frac{4\pi^2}{G M}\, r^3$$« -/
theorem kepler {G M m r v t₀ : ℝ} (hm : 0 < m) (hr : 0 < r) (hG : 0 < G * M) (hv : 0 ≤ v) (h : Krozi G M m r v)
    (ht : t₀ = 2 * π * r / v) : t₀ ^ 2 = 4 * π ^ 2 / (G * M) * r ^ 3 := by
  rw [(krozi_iff hm hr hG hv).1 h] at ht
  rw [ht]; exact (cas_kvadrat hG hr).1

example := kepler (m := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (krozi_zgled (by norm_num)) rfl

/-- Razlaga: za krožne tire dveh planetov (masi m, m', polmera r, r') okoli iste zvezde je t₀²/r³ enak.
trditev: FIZ-SS-2/gravitacijski-zakon#kepler-razmerje
besedilo: »Ulomek pred $r^3$ je odvisen le od mase osrednjega telesa. Za vse planete okoli Sonca je razmerje $\dfrac{t_0^2}{r^3}$ enako.« -/
theorem kepler_razmerje {G M m m' r r' v v' : ℝ} (hm : 0 < m) (hm' : 0 < m') (hr : 0 < r) (hr' : 0 < r') (hG : 0 < G * M)
    (hv : 0 ≤ v) (hv' : 0 ≤ v') (h : Krozi G M m r v) (h' : Krozi G M m' r' v') :
    cas r v ^ 2 / r ^ 3 = 4 * π ^ 2 / (G * M) ∧ cas r v ^ 2 / r ^ 3 = cas r' v' ^ 2 / r' ^ 3 := by
  have a : cas r v ^ 2 / r ^ 3 = 4 * π ^ 2 / (G * M) := by
    rw [div_eq_iff (by positivity)]; exact kepler hm hr hG hv h rfl
  have b : cas r' v' ^ 2 / r' ^ 3 = 4 * π ^ 2 / (G * M) := by
    rw [div_eq_iff (by positivity)]; exact kepler hm' hr' hG hv' h' rfl
  exact ⟨a, by rw [a, b]⟩

example := kepler_razmerje (m := 1) (m' := 2) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (krozi_zgled (by norm_num)) (krozi_zgled (by norm_num))

/-- Graf hitrosti: ISS (6790 km) in GEO (42 200 km); t₀ = konst·r^{3/2}.
trditev: FIZ-SS-2/gravitacijski-zakon#iss-geo
besedilo: »hitrost pada, obhodni čas pa raste mnogo hitreje, od približno $1{,}5\,\mathrm{h}$ do $24\,\mathrm{h}$. Polmer se poveča približno $6$-krat, obhodni čas pa približno $16$-krat, ker $t_0$ raste z $r^{3/2}$.« -/
theorem iss_geo : hk GMZ (42.2 * 10 ^ 6) < hk GMZ (6.79 * 10 ^ 6) ∧ |cas (6.79 * 10 ^ 6) (hk GMZ (6.79 * 10 ^ 6)) / 3600 - 1.5| < 0.05 ∧
    |cas (42.2 * 10 ^ 6) (hk GMZ (42.2 * 10 ^ 6)) / 3600 - 24| < 0.5 ∧ |(42.2 / 6.79 : ℝ) - 6| < 0.5 ∧ (24 / 1.5 : ℝ) = 16 ∧
    |cas (42.2 * 10 ^ 6) (hk GMZ (42.2 * 10 ^ 6)) / cas (6.79 * 10 ^ 6) (hk GMZ (6.79 * 10 ^ 6)) - 16| < 1 ∧
    ∀ GM r : ℝ, 0 < GM → 0 < r → cas r (hk GM r) = 2 * π / √GM * r ^ (3 / 2 : ℝ) := by
  obtain ⟨-, -, h3, h4⟩ := pi_meji
  have hG : (0 : ℝ) < GMZ := by norm_num [GMZ]
  have a := cas_meja hG (r := 6.79 * 10 ^ 6) (by norm_num) 5568 8 (by norm_num) (by norm_num)
    (by unfold GMZ; linarith) (by unfold GMZ; linarith)
  have b := cas_meja hG (r := 42.2 * 10 ^ 6) (by norm_num) 86339 100 (by norm_num) (by norm_num)
    (by unfold GMZ; linarith) (by unfold GMZ; linarith)
  have c := (cas_kvadrat hG (r := 6.79 * 10 ^ 6) (by norm_num)).2
  refine ⟨(vis_ji hG (by norm_num) (by norm_num)).1, ?_, ?_, by rw [abs_lt]; norm_num, by norm_num, ?_, fun GM r hGM hr => ?_⟩
  · rw [abs_lt] at *; constructor <;> linarith [a.1, a.2]
  · rw [abs_lt] at *; constructor <;> linarith [b.1, b.2]
  · rw [abs_lt] at *
    constructor
    · rw [lt_sub_iff_add_lt, lt_div_iff₀ c]; linarith [a.1, a.2, b.1, b.2]
    · rw [sub_lt_iff_lt_add, div_lt_iff₀ c]; linarith [a.1, a.2, b.1, b.2]
  · have e : r ^ (3 / 2 : ℝ) = r * √r := by
      rw [show (3 / 2 : ℝ) = 1 + 1 / 2 by norm_num, Real.rpow_add hr, Real.rpow_one, Real.sqrt_eq_rpow]
    have := Real.sqrt_pos.2 hr
    have := Real.sqrt_pos.2 hGM
    rw [e, cas, hk, Real.sqrt_div hGM.le]; field_simp

example := iss_geo.2.2.2.2.2.2 1 1 (by norm_num) (by norm_num)

/-! ## Primer 1 -/

/-- Primer 1, obrazec: velikost sile med telesoma v legah x ≠ y.
trditev: FIZ-SS-2/gravitacijski-zakon#p1-obrazec
besedilo: »$F_g = G\,\dfrac{m_1 m_2}{r^2}$« -/
theorem p1_obrazec {G m₁ m₂ : ℝ} (hG : 0 < G) (h1 : 0 < m₁) (h2 : 0 < m₂) {x y : Prostor} (hxy : x ≠ y) (r : ℝ) (hr : r = ‖y - x‖) :
    ‖sila G m₁ m₂ x y‖ = G * (m₁ * m₂ / r ^ 2) := by
  rw [hr]; exact (sili hG h1 h2 hxy).2.2.1

example := p1_obrazec (G := 1) (m₁ := 1) (m₂ := 2) (by norm_num) (by norm_num) (by norm_num)
  (x := 0) (y := EuclideanSpace.single 0 1) (by
    intro h
    have := congrArg (fun v : Prostor => v 0) h
    simp at this) _ rfl

/-- Primer 1: produkt mas in kvadrat razdalje.
trditev: FIZ-SS-2/gravitacijski-zakon#p1-produkt
besedilo: »Produkt mas: $480 \cdot 480 = 230\,400$, torej $230\,400\,\mathrm{kg^2}$. Kvadrat razdalje: $5^2 = 25$, torej $25\,\mathrm{m^2}$.« -/
theorem p1_produkt : (480 * 480 : ℝ) = 230400 ∧ (5 ^ 2 : ℝ) = 25 := by norm_num

/-- Primer 1: sila med klavirjema.
trditev: FIZ-SS-2/gravitacijski-zakon#p1-sila
besedilo: »$F_g = 6{,}67 \cdot 10^{-11}\,\mathrm{N\,m^2/kg^2} \cdot \dfrac{230\,400\,\mathrm{kg^2}}{25\,\mathrm{m^2}} \approx 6{,}1 \cdot 10^{-7}\,\mathrm{N}$.« -/
theorem p1_sila : Fg G0 480 480 5 = 6.67 * 10 ^ (-11 : ℤ) * (230400 / 25) ∧
    |Fg G0 480 480 5 - 6.1 * 10 ^ (-7 : ℤ)| < 0.05 * 10 ^ (-7 : ℤ) := by
  refine ⟨by norm_num [Fg, G0], by rw [abs_lt]; norm_num [Fg, G0]⟩

/-- Primer 1: teža klavirja.
trditev: FIZ-SS-2/gravitacijski-zakon#p1-teza
besedilo: »$480 \cdot 9{,}81 = 4708{,}8$, torej okoli $4710\,\mathrm{N}$, kar je več kot milijardokrat več.« -/
theorem p1_teza : (480 * 9.81 : ℝ) = 4708.8 ∧ |(480 * 9.81 : ℝ) - 4710| < 5 ∧ 10 ^ 9 * Fg G0 480 480 5 < 480 * 9.81 := by
  refine ⟨by norm_num, by rw [abs_lt]; norm_num, by norm_num [Fg, G0]⟩

/-- Primer 1: odgovor.
trditev: FIZ-SS-2/gravitacijski-zakon#p1-odgovor
besedilo: »klavirja se privlačita s silo reda velikosti $6 \cdot 10^{-7}\,\mathrm{N}$« -/
theorem p1_odgovor : |Fg G0 480 480 5 - 6 * 10 ^ (-7 : ℤ)| < 0.5 * 10 ^ (-7 : ℤ) := by rw [abs_lt]; norm_num [Fg, G0]

/-! ## Primer 2 -/

/-- Primer 2, obrazca: teža na Luni je gravitacijska sila Lune.
trditev: FIZ-SS-2/gravitacijski-zakon#p2-obrazca
besedilo: »$g_L = \dfrac{G M_L}{R_L^2}$, nato $F_L = m\, g_L$« -/
theorem p2_obrazca {G M m R F g : ℝ} (hm : 0 < m) (h1 : F = Fg G M m R) (h2 : F = m * g) : g = G * M / R ^ 2 ∧ F = m * g :=
  ⟨tezni_pospesek hm (h1.symm.trans h2), h2⟩

example := p2_obrazca (G := 1) (M := 2) (m := 1) (R := 1) (F := 2) (g := 2) (by norm_num) (by norm_num [Fg]) (by norm_num)

/-- Primer 2: polmer Lune.
trditev: FIZ-SS-2/gravitacijski-zakon#p2-polmer
besedilo: »$R_L = 1{,}74 \cdot 10^6\,\mathrm{m}$, $R_L^2 \approx 3{,}03 \cdot 10^{12}\,\mathrm{m^2}$.« -/
theorem p2_polmer : (1740 * 1000 : ℝ) = 1.74 * 10 ^ 6 ∧ |((1.74 * 10 ^ 6) ^ 2 : ℝ) - 3.03 * 10 ^ 12| < 0.005 * 10 ^ 12 := by
  refine ⟨by norm_num, by rw [abs_lt]; norm_num⟩

/-- Primer 2: števec.
trditev: FIZ-SS-2/gravitacijski-zakon#p2-stevec
besedilo: »Števec: $G M_L \approx 4{,}90 \cdot 10^{12}\,\mathrm{N\,m^2/kg}$.« -/
theorem p2_stevec : |G0 * (7.35 * 10 ^ 22) - 4.90 * 10 ^ 12| < 0.005 * 10 ^ 12 := by rw [abs_lt]; norm_num [G0]

/-- Primer 2: težni pospešek na Luni iz zaokroženih in iz natančnih vrednosti.
trditev: FIZ-SS-2/gravitacijski-zakon#p2-pospesek
besedilo: »Težni pospešek na Luni: $g_L \approx \dfrac{4{,}90 \cdot 10^{12}}{3{,}03 \cdot 10^{12}}\,\mathrm{m/s^2} \approx 1{,}62\,\mathrm{m/s^2}$.« -/
theorem p2_pospesek : |(4.90 * 10 ^ 12 / (3.03 * 10 ^ 12) : ℝ) - 1.62| < 0.005 ∧
    |tp (G0 * (7.35 * 10 ^ 22)) (1.74 * 10 ^ 6) - 1.62| < 0.005 := by
  constructor <;> rw [abs_lt] <;> norm_num [tp, G0]

/-- Primer 2: teži.
trditev: FIZ-SS-2/gravitacijski-zakon#p2-tezi
besedilo: »Teža na Luni: $40 \cdot 1{,}62 = 64{,}8$, torej $F_L \approx 65\,\mathrm{N}$. Na Zemlji: $40 \cdot 9{,}81 = 392{,}4$, torej okoli $392\,\mathrm{N}$.« -/
theorem p2_tezi : (40 * 1.62 : ℝ) = 64.8 ∧ |(40 * 1.62 : ℝ) - 65| < 0.5 ∧ |Fg G0 (7.35 * 10 ^ 22) 40 (1.74 * 10 ^ 6) - 65| < 0.5 ∧
    (40 * 9.81 : ℝ) = 392.4 ∧ |(40 * 9.81 : ℝ) - 392| < 0.5 := by
  refine ⟨by norm_num, by rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num [Fg, G0], by norm_num, by rw [abs_lt]; norm_num⟩

/-- Primer 2: razmerje.
trditev: FIZ-SS-2/gravitacijski-zakon#p2-razmerje
besedilo: »Razmerje: $9{,}81 : 1{,}62 \approx 6{,}1$.« -/
theorem p2_razmerje : |(9.81 / 1.62 : ℝ) - 6.1| < 0.05 := by rw [abs_lt]; norm_num

/-- Primer 2: odgovor.
trditev: FIZ-SS-2/gravitacijski-zakon#p2-odgovor
besedilo: »bobni na Luni tehtajo okoli $65\,\mathrm{N}$, približno šestkrat manj kot na Zemlji.« -/
theorem p2_odgovor : |Fg G0 (7.35 * 10 ^ 22) 40 (1.74 * 10 ^ 6) - 65| < 0.5 ∧
    |40 * 9.81 / Fg G0 (7.35 * 10 ^ 22) 40 (1.74 * 10 ^ 6) - 6| < 0.5 := by
  refine ⟨p2_tezi.2.2.1, by rw [abs_lt]; norm_num [Fg, G0]⟩

/-! ## Primer 3 -/

/-- Primer 3, obrazci: polmer tira iz obhodnega časa.
trditev: FIZ-SS-2/gravitacijski-zakon#p3-obrazci
besedilo: »$t_0^2 = \dfrac{4\pi^2}{G M_Z}\, r^3$, torej $r = \sqrt[3]{\dfrac{G M_Z\, t_0^2}{4\pi^2}}$; nato $h = r - R_Z$« -/
theorem p3_obrazci {GM r t₀ h R : ℝ} (hG : 0 < GM) (hr : 0 < r) (hh : r = R + h) :
    (t₀ ^ 2 = 4 * π ^ 2 / GM * r ^ 3 ↔ r = k3 (GM * t₀ ^ 2 / (4 * π ^ 2))) ∧ h = r - R := by
  have := Real.pi_pos
  refine ⟨?_, by linarith⟩
  rw [← k3_iff (by positivity) hr.le, eq_div_iff (by positivity)]
  constructor
  · intro e; rw [e]; field_simp
  · intro e; rw [div_mul_eq_mul_div, eq_div_iff hG.ne']; linarith

example := p3_obrazci (GM := 1) (r := 3) (t₀ := 1) (h := 2) (R := 1) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3: 23 h 56 min.
trditev: FIZ-SS-2/gravitacijski-zakon#p3-cas
besedilo: »$23 \cdot 3600 + 56 \cdot 60 = 86\,160$, torej $t_0 = 86\,160\,\mathrm{s}$.« -/
theorem p3_cas : (23 * 3600 + 56 * 60 : ℝ) = 86160 := by norm_num

/-- Primer 3: kvadrat časa.
trditev: FIZ-SS-2/gravitacijski-zakon#p3-kvadrat
besedilo: »Kvadrat časa: $t_0^2 \approx 7{,}42 \cdot 10^{9}\,\mathrm{s^2}$.« -/
theorem p3_kvadrat : |(86160 ^ 2 : ℝ) - 7.42 * 10 ^ 9| < 0.005 * 10 ^ 9 := by rw [abs_lt]; norm_num

/-- Primer 3: vrednost pod korenom.
trditev: FIZ-SS-2/gravitacijski-zakon#p3-pod-korenom
besedilo: »Pod korenom: $\dfrac{G M_Z\, t_0^2}{4\pi^2} \approx 7{,}48 \cdot 10^{22}\,\mathrm{m^3}$.« -/
theorem p3_pod_korenom : |GMZ * 86160 ^ 2 / (4 * π ^ 2) - 7.48 * 10 ^ 22| < 0.005 * 10 ^ 22 := by
  obtain ⟨-, -, h3, h4⟩ := pi_meji
  have hp : 0 < 4 * π ^ 2 := by positivity
  rw [abs_lt]
  constructor
  · rw [lt_sub_iff_add_lt, lt_div_iff₀ hp]; unfold GMZ; linarith
  · rw [sub_lt_iff_lt_add, div_lt_iff₀ hp]; unfold GMZ; linarith

/-- Primer 3: polmer tira, na štiri mesta.
trditev: FIZ-SS-2/gravitacijski-zakon#p3-polmer
besedilo: »Tretji koren: $r \approx 4{,}214 \cdot 10^7\,\mathrm{m} = 42\,140\,\mathrm{km}$« -/
theorem p3_polmer (r : ℝ) (hr : 0 < r) (h : 86160 ^ 2 = 4 * π ^ 2 / GMZ * r ^ 3) :
    r = k3 (GMZ * 86160 ^ 2 / (4 * π ^ 2)) ∧ |r - 4.214 * 10 ^ 7| < 0.0005 * 10 ^ 7 ∧ (4.214 * 10 ^ 7 : ℝ) = 42140 * 1000 := by
  obtain ⟨-, -, h3, h4⟩ := pi_meji
  have hG : (0 : ℝ) < GMZ := by norm_num [GMZ]
  have hp : 0 < 4 * π ^ 2 := by positivity
  have e := (p3_obrazci (GM := GMZ) (t₀ := 86160) (h := r) (R := 0) hG hr (by ring)).1.1 h
  have e' := (k3_iff (by positivity) hr.le).2 e
  refine ⟨e, kub_meja hr.le e' _ _ (by norm_num) (by norm_num) ?_ ?_, by norm_num⟩
  · rw [lt_div_iff₀ hp]; unfold GMZ; linarith
  · rw [div_lt_iff₀ hp]; unfold GMZ; linarith

/-- Polmer, ki ustreza obhodnemu času 86 160 s.
pomozno -/
theorem p3_zgled : 0 < k3 (GMZ * 86160 ^ 2 / (4 * π ^ 2)) ∧
    86160 ^ 2 = 4 * π ^ 2 / GMZ * k3 (GMZ * 86160 ^ 2 / (4 * π ^ 2)) ^ 3 := by
  have hG : (0 : ℝ) < GMZ := by norm_num [GMZ]
  have := Real.pi_pos
  refine ⟨Real.rpow_pos_of_pos (by positivity) _, ?_⟩
  rw [k3_kub (by positivity)]; field_simp

example := p3_polmer _ p3_zgled.1 p3_zgled.2

/-- Primer 3: višina.
trditev: FIZ-SS-2/gravitacijski-zakon#p3-visina
besedilo: »$h = 42\,140\,\mathrm{km} - 6370\,\mathrm{km} \approx 35\,800\,\mathrm{km}$, ker odštejemo Zemljin polmer.« -/
theorem p3_visina : (42140 - 6370 : ℝ) = 35770 ∧ |(42140 - 6370 : ℝ) - 35800| < 50 := by
  refine ⟨by norm_num, by rw [abs_lt]; norm_num⟩

/-- Primer 3: odgovor.
trditev: FIZ-SS-2/gravitacijski-zakon#p3-odgovor
besedilo: »satelit kroži približno $35\,800\,\mathrm{km}$ nad ekvatorjem.« -/
theorem p3_odgovor (r h : ℝ) (hr : 0 < r) (ht : 86160 ^ 2 = 4 * π ^ 2 / GMZ * r ^ 3) (hh : r = RZ + h) :
    |h / 1000 - 35800| < 50 := by
  have a := (p3_polmer r hr ht).2.1
  unfold RZ at hh
  rw [abs_lt] at *; constructor <;> linarith [a.1, a.2]

example := p3_odgovor _ (k3 (GMZ * 86160 ^ 2 / (4 * π ^ 2)) - RZ) p3_zgled.1 p3_zgled.2 (by ring)

/-! ## Primer 4 -/

/-- Primer 4, obrazca za satelit.
trditev: FIZ-SS-2/gravitacijski-zakon#p4-obrazca
besedilo: »$v = \sqrt{\dfrac{G M_Z}{r}}$, nato $t_0 = \dfrac{2\pi r}{v}$« -/
theorem p4_obrazca {G M m r v t₀ : ℝ} (hm : 0 < m) (hr : 0 < r) (hG : 0 < G * M) (hv : 0 < v) (h : Krozi G M m r v)
    (ht : v * t₀ = 2 * π * r) : v = √(G * M / r) ∧ t₀ = 2 * π * r / v :=
  ⟨(krozi_iff hm hr hG hv.le).1 h, by rw [eq_div_iff hv.ne', ← ht, mul_comm]⟩

example := p4_obrazca (m := 1) (t₀ := π) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (krozi_zgled (by norm_num))
  (by ring)

/-- Primer 4: pretvorba.
trditev: FIZ-SS-2/gravitacijski-zakon#p4-enote
besedilo: »Pretvorimo: $r = 6{,}79 \cdot 10^6\,\mathrm{m}$.« -/
theorem p4_enote (r : ℝ) (h : r = 6790 * 1000) : r = 6.79 * 10 ^ 6 := by rw [h]; norm_num

example := p4_enote (6790 * 1000) rfl

/-- Primer 4: vmesna rezultata.
trditev: FIZ-SS-2/gravitacijski-zakon#p4-vmesno
besedilo: »$\dfrac{G M_Z}{r} \approx 5{,}86 \cdot 10^7\,\mathrm{m^2/s^2}$; obseg tira $2\pi r \approx 4{,}27 \cdot 10^7\,\mathrm{m}$.« -/
theorem p4_vmesno : |GMZ / (6.79 * 10 ^ 6) - 5.86 * 10 ^ 7| < 0.005 * 10 ^ 7 ∧
    |2 * π * (6.79 * 10 ^ 6) - 4.27 * 10 ^ 7| < 0.005 * 10 ^ 7 := by
  obtain ⟨h1, h2, -, -⟩ := pi_meji
  refine ⟨by rw [abs_lt]; norm_num [GMZ], ?_⟩
  rw [abs_lt]; constructor <;> linarith

/-- Primer 4: ISS je hitrejša od geostacionarnega satelita (r = 42 140 km); hitrost, obhodni čas in število obhodov na dan, iz
zaokroženih in iz natančnih vrednosti.
trditev: FIZ-SS-2/gravitacijski-zakon#p4-izid
besedilo: »Hitrejša, ker je bližje središču Zemlje. $v = \sqrt{5{,}86 \cdot 10^7}\,\mathrm{m/s} \approx 7660\,\mathrm{m/s}$ in $t_0 = \dfrac{4{,}27 \cdot 10^7\,\mathrm{m}}{7660\,\mathrm{m/s}} \approx 5570\,\mathrm{s}$, kar je okoli $93\,\mathrm{min}$. Ker je $86\,400\,\mathrm{s} : 5570\,\mathrm{s} \approx 15{,}5$, je Hadfield Zemljo obkrožil 15- do 16-krat na dan.« -/
theorem p4_izid : hk GMZ (42140 * 1000) < hk GMZ (6.79 * 10 ^ 6) ∧ |√(5.86 * 10 ^ 7) - 7660| < 5 ∧
    |hk GMZ (6.79 * 10 ^ 6) - 7660| < 5 ∧ |(4.27 * 10 ^ 7 / 7660 : ℝ) - 5570| < 5 ∧
    |cas (6.79 * 10 ^ 6) (hk GMZ (6.79 * 10 ^ 6)) - 5570| < 5 ∧ |(5570 / 60 : ℝ) - 93| < 0.5 ∧
    |(86400 / 5570 : ℝ) - 15.5| < 0.05 ∧ (15 : ℝ) < 86400 / 5570 ∧ (86400 / 5570 : ℝ) < 16 := by
  obtain ⟨-, -, h3, h4⟩ := pi_meji
  have hG : (0 : ℝ) < GMZ := by norm_num [GMZ]
  refine ⟨(vis_ji hG (by norm_num) (by norm_num)).1, koren_meja _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num),
    koren_meja _ _ (by norm_num) (by norm_num) (by norm_num [GMZ]) (by norm_num [GMZ]), by rw [abs_lt]; norm_num,
    cas_meja hG (by norm_num) _ _ (by norm_num) (by norm_num) (by unfold GMZ; linarith) (by unfold GMZ; linarith),
    by rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num, by norm_num, by norm_num⟩

/-! ## Pogoste napake -/

/-- Pogoste napake: r = R_Z + h; z r = h dobiš več kot 2000 m/s².
trditev: FIZ-SS-2/gravitacijski-zakon#napaka-visina
besedilo: »Za ISS, ki je $420\,\mathrm{km}$ nad tlemi, je $r = 6370\,\mathrm{km} + 420\,\mathrm{km} = 6790\,\mathrm{km}$, ne $420\,\mathrm{km}$. Kdor vstavi $420\,\mathrm{km}$, dobi težni pospešek nekaj tisoč $\mathrm{m/s^2}$, kar ne more biti res.« -/
theorem napaka_visina : (6370 * 1000 + 420 * 1000 : ℝ) = 6790 * 1000 ∧ |tp GMZ (420 * 1000) - 2260| < 5 ∧
    tp GMZ (420 * 1000) ≠ tp GMZ (6790 * 1000) ∧ tp GMZ RZ < tp GMZ (420 * 1000) := by
  refine ⟨by norm_num, by rw [abs_lt]; norm_num [tp, GMZ], by norm_num [tp, GMZ], by norm_num [tp, GMZ, RZ]⟩

/-- Pogoste napake: dvakratna razdalja četrtina (in ne polovica), trikratna devetina.
trditev: FIZ-SS-2/gravitacijski-zakon#napaka-pol
besedilo: »Dvakratna razdalja pomeni štirikrat manjšo silo, trikratna devetkrat manjšo.« -/
theorem napaka_pol {G m₁ m₂ r : ℝ} (h : 0 < Fg G m₁ m₂ r) : Fg G m₁ m₂ (2 * r) = Fg G m₁ m₂ r / 4 ∧
    Fg G m₁ m₂ (3 * r) = Fg G m₁ m₂ r / 9 ∧ Fg G m₁ m₂ (2 * r) ≠ Fg G m₁ m₂ r / 2 := by
  have a := kvadrat.2.2.1 G m₁ m₂ r
  exact ⟨a, kvadrat.2.2.2.1 G m₁ m₂ r, by rw [a]; intro e; linarith⟩

example := napaka_pol (G := 1) (m₁ := 1) (m₂ := 1) (r := 1) (by norm_num [Fg])

/-- Pogoste napake: sili sta nasprotni in enako veliki, pospeška F/m sta pri različnih masah različna.
trditev: FIZ-SS-2/gravitacijski-zakon#napaka-jabolko
besedilo: »Sili sta enako veliki in nasprotno usmerjeni. Različna sta le pospeška, ker sta masi zelo različni.« -/
theorem napaka_jabolko {G m₁ m₂ : ℝ} (hG : 0 < G) (h1 : 0 < m₁) (h2 : 0 < m₂) (h12 : m₁ < m₂) {x y : Prostor} (hxy : x ≠ y)
    {a₁ a₂ : Prostor} (e1 : sila G m₁ m₂ x y = m₁ • a₁) (e2 : sila G m₂ m₁ y x = m₂ • a₂) :
    sila G m₁ m₂ x y = -sila G m₂ m₁ y x ∧ ‖sila G m₁ m₂ x y‖ = ‖sila G m₂ m₁ y x‖ ∧ ‖a₂‖ < ‖a₁‖ := by
  have s := sili hG h1 h2 hxy
  refine ⟨s.1, s.2.1, ?_⟩
  have hp : 0 < ‖sila G m₁ m₂ x y‖ := by
    have : 0 < ‖y - x‖ := norm_pos_iff.2 (sub_ne_zero.2 hxy.symm)
    rw [s.2.2.1, Fg]; positivity
  have n1 : ‖sila G m₁ m₂ x y‖ = m₁ * ‖a₁‖ := by rw [e1, norm_smul, Real.norm_of_nonneg h1.le]
  have n2 : ‖sila G m₁ m₂ x y‖ = m₂ * ‖a₂‖ := by rw [s.2.1, e2, norm_smul, Real.norm_of_nonneg h2.le]
  have p2 : 0 < ‖a₂‖ := pos_of_mul_pos_right (by rw [← n2]; exact hp) h2.le
  refine lt_of_mul_lt_mul_left ?_ h1.le
  rw [← n1, n2]; exact mul_lt_mul_of_pos_right h12 p2

example := napaka_jabolko (G := 1) (m₁ := 1) (m₂ := 2) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (x := 0) (y := EuclideanSpace.single 0 1) (a₁ := sila 1 1 2 0 (EuclideanSpace.single 0 1))
  (a₂ := (1 / 2 : ℝ) • sila 1 2 1 (EuclideanSpace.single 0 1) 0) (by
    intro h
    have := congrArg (fun v : Prostor => v 0) h
    simp at this) (by rw [one_smul]) (by rw [smul_smul]; norm_num)

/-- Pogoste napake: težni pospešek 420 km visoko.
trditev: FIZ-SS-2/gravitacijski-zakon#napaka-iss
besedilo: »Na višini postaje ($420\,\mathrm{km}$) je težni pospešek še okoli $8{,}6\,\mathrm{m/s^2}$.« -/
theorem napaka_iss : |tp GMZ (RZ + 420 * 1000) - 8.6| < 0.05 := by rw [abs_lt]; norm_num [tp, GMZ, RZ]

/-- Pogoste napake: višji tir, manjša hitrost; masa satelita ne vpliva.
trditev: FIZ-SS-2/gravitacijski-zakon#napaka-visji
besedilo: »Iz $v = \sqrt{\dfrac{G M}{r}}$ sledi, da je na višjem tiru hitrost manjša, masa satelita pa sploh ne nastopa.« -/
theorem napaka_visji {G M m m' r r' v v' : ℝ} (hm : 0 < m) (hm' : 0 < m') (hr : 0 < r) (hG : 0 < G * M) (hv : 0 ≤ v)
    (hv' : 0 ≤ v') (h : Krozi G M m r v) (h' : Krozi G M m' r' v') (hrr : r < r') : v = √(G * M / r) ∧ v' < v := by
  have a := (krozi_iff hm hr hG hv).1 h
  refine ⟨a, ?_⟩
  rw [a, (krozi_iff hm' (hr.trans hrr) hG hv').1 h']
  exact (vis_ji hG hr hrr).1

example := napaka_visji (G := 1) (M := 4) (m := 1) (m' := 3) (r := 1) (r' := 4) (v := 2) (v' := 1) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num) (krozi_zgled (by norm_num)) (by norm_num [Krozi, Fg]) (by norm_num)

/-! ## Povzetek -/

/-- Povzetek: zakon z vrednostjo G in razdaljo med središčema.
trditev: FIZ-SS-2/gravitacijski-zakon#povzetek-zakon
besedilo: »Gravitacijski zakon: $F_g = G\,\dfrac{m_1 m_2}{r^2}$, $G = 6{,}67 \cdot 10^{-11}\,\mathrm{N\,m^2/kg^2}$; $r$ je razdalja med središčema.« -/
theorem povzetek_zakon {m₁ m₂ : ℝ} (h1 : 0 < m₁) (h2 : 0 < m₂) {x y : Prostor} (hxy : x ≠ y) :
    ‖sila G0 m₁ m₂ x y‖ = 6.67 * 10 ^ (-11 : ℤ) * (m₁ * m₂ / ‖y - x‖ ^ 2) := (sili (by norm_num [G0]) h1 h2 hxy).2.2.1

example := povzetek_zakon (m₁ := 1) (m₂ := 2) (by norm_num) (by norm_num) (x := 0) (y := EuclideanSpace.single 0 1) (by
    intro h
    have := congrArg (fun v : Prostor => v 0) h
    simp at this)

/-- Povzetek: enaki sili, obratna sorazmernost s kvadratom razdalje, razmerje jabolko : Luna.
trditev: FIZ-SS-2/gravitacijski-zakon#povzetek-kvadrat
besedilo: »Obe telesi se privlačita z enako veliko silo; sila je obratno sorazmerna s kvadratom razdalje (Newtonova primerjava jabolka in Lune).« -/
theorem povzetek_kvadrat (G m₁ m₂ r c : ℝ) : Fg G m₁ m₂ r = Fg G m₂ m₁ r ∧ Fg G m₁ m₂ (c * r) = Fg G m₁ m₂ r / c ^ 2 ∧
    |(9.81 / 0.00272 : ℝ) - 60 ^ 2| < 50 := by
  refine ⟨by unfold Fg; rw [mul_comm m₁ m₂], Fg_krat _ _ _ _ _, by rw [abs_lt]; norm_num⟩

/-- Povzetek: težni pospešek na Zemlji in Luni.
trditev: FIZ-SS-2/gravitacijski-zakon#povzetek-pospesek
besedilo: »Težni pospešek: $g = \dfrac{G M}{r^2}$; na površju Zemlje $9{,}81\,\mathrm{m/s^2}$, na Luni $1{,}62\,\mathrm{m/s^2}$.« -/
theorem povzetek_pospesek {m G M r g : ℝ} (hm : 0 < m) (h : Fg G M m r = m * g) : g = G * M / r ^ 2 ∧
    |tp (G0 * MZ) RZ - 9.81| < 0.005 ∧ |tp (G0 * (7.35 * 10 ^ 22)) (1.74 * 10 ^ 6) - 1.62| < 0.005 :=
  ⟨tezni_pospesek hm h, tezni_vrednost.2.2.1, p2_pospesek.2⟩

example := povzetek_pospesek (m := 1) (G := 1) (M := 2) (r := 1) (g := 2) (by norm_num) (by norm_num [Fg])

/-- Povzetek: hitrost kroženja, ista za vsako maso m > 0.
trditev: FIZ-SS-2/gravitacijski-zakon#povzetek-satelit
besedilo: »Pri satelitih in planetih je gravitacija centripetalna sila: $v = \sqrt{\dfrac{G M}{r}}$, neodvisno od mase satelita.« -/
theorem povzetek_satelit {G M r v : ℝ} (hr : 0 < r) (hG : 0 < G * M) (hv : 0 ≤ v) :
    ∀ m, 0 < m → (Fg G M m r = m * v ^ 2 / r ↔ v = √(G * M / r)) := fun _ hm => krozi_iff hm hr hG hv

example := povzetek_satelit (G := 1) (M := 1) (r := 1) (v := 1) (by norm_num) (by norm_num) (by norm_num) 1 (by norm_num)

/-- Povzetek: višje manjša hitrost, daljši čas; t₀²/r³ enak za krožne tire okoli istega središča.
trditev: FIZ-SS-2/gravitacijski-zakon#povzetek-kepler
besedilo: »Višje je hitrost manjša in obhodni čas daljši; $\dfrac{t_0^2}{r^3}$ je enak za vsa telesa okoli istega središča« -/
theorem povzetek_kepler {GM r r' : ℝ} (hG : 0 < GM) (hr : 0 < r) (h : r < r') : hk GM r' < hk GM r ∧
    cas r (hk GM r) < cas r' (hk GM r') ∧ cas r (hk GM r) ^ 2 / r ^ 3 = 4 * π ^ 2 / GM ∧
      cas r' (hk GM r') ^ 2 / r' ^ 3 = 4 * π ^ 2 / GM := by
  have h' := hr.trans h
  refine ⟨(vis_ji hG hr h).1, (vis_ji hG hr h).2.2, ?_, ?_⟩
  · rw [(cas_kvadrat hG hr).1, mul_div_cancel_right₀ _ (by positivity)]
  · rw [(cas_kvadrat hG h').1, mul_div_cancel_right₀ _ (by positivity)]

example := povzetek_kepler (GM := 1) (r := 1) (r' := 2) (by norm_num) (by norm_num) (by norm_num)

/-! ## Drugače: zvok -/

/-- Analogija: moč P se porazdeli po krogli 4πr²; dvakrat dlje 4-krat večja površina, 4-krat manjša jakost.
trditev: FIZ-SS-2/gravitacijski-zakon#zvok
besedilo: »Dvakrat dlje se ista energija porazdeli po štirikrat večji površini, zato je jakost zvoka tam štirikrat manjša.« -/
theorem zvok (P r : ℝ) : 4 * π * (2 * r) ^ 2 = 4 * (4 * π * r ^ 2) ∧ P / (4 * π * (2 * r) ^ 2) = P / (4 * π * r ^ 2) / 4 := by
  have e : 4 * π * (2 * r) ^ 2 = 4 * π * r ^ 2 * 4 := by ring
  exact ⟨by ring, by rw [e, div_div]⟩

/-- Tabela zvoka, 2 m.
trditev: FIZ-SS-2/gravitacijski-zakon#zvok-2
besedilo: »| $2\,\mathrm{m}$ | $16\pi\,\mathrm{m^2}$ | $I/4$ |« -/
theorem zvok_2 (P : ℝ) : 4 * π * 2 ^ 2 = 16 * π ∧ P / (4 * π * 2 ^ 2) = P / (4 * π * 1 ^ 2) / 4 := by
  refine ⟨by ring, ?_⟩
  rw [div_div]; congr 1; ring

/-- Tabela zvoka, 3 m.
trditev: FIZ-SS-2/gravitacijski-zakon#zvok-3
besedilo: »| $3\,\mathrm{m}$ | $36\pi\,\mathrm{m^2}$ | $I/9$ |« -/
theorem zvok_3 (P : ℝ) : 4 * π * 3 ^ 2 = 36 * π ∧ P / (4 * π * 3 ^ 2) = P / (4 * π * 1 ^ 2) / 9 := by
  refine ⟨by ring, ?_⟩
  rw [div_div]; congr 1; ring

/-! ## Preveri se -/

/-- Preveri se 1: trikratna razdalja.
trditev: FIZ-SS-2/gravitacijski-zakon#kviz1-kvadrat
besedilo: »To drži: razdalja je v imenovalcu na kvadrat, $3^2 = 9$.« -/
theorem kviz1_kvadrat (G m₁ m₂ r : ℝ) : (3 ^ 2 : ℝ) = 9 ∧ Fg G m₁ m₂ (3 * r) = Fg G m₁ m₂ r / 9 :=
  ⟨by norm_num, kvadrat.2.2.2.1 G m₁ m₂ r⟩

/-- Preveri se 1: zamenjava mas ne spremeni sile; pospeška F/m₁, F/m₂ sta pri različnih masah različna (F ≠ 0).
trditev: FIZ-SS-2/gravitacijski-zakon#kviz1
besedilo: »Sili sta po 3. Newtonovem zakonu enako veliki; v formuli lahko $m_1$ in $m_2$ zamenjaš, pa se sila ne spremeni. Različna sta le pospeška.« -/
theorem kviz1 {G m₁ m₂ r : ℝ} (h1 : 0 < m₁) (h2 : 0 < m₂) (hF : Fg G m₁ m₂ r ≠ 0) : Fg G m₁ m₂ r = Fg G m₂ m₁ r ∧
    (Fg G m₁ m₂ r / m₁ = Fg G m₁ m₂ r / m₂ ↔ m₁ = m₂) := by
  refine ⟨by unfold Fg; rw [mul_comm m₁ m₂], ?_⟩
  rw [div_eq_div_iff h1.ne' h2.ne']
  exact ⟨fun h => (mul_left_cancel₀ hF h).symm, fun h => by rw [h]⟩

example := kviz1 (G := 1) (m₁ := 1) (m₂ := 2) (r := 1) (by norm_num) (by norm_num) (by norm_num [Fg])

/-- Preveri se 2, napačen račun pri r = 2R_Z; prava razdalja je R_Z + 2R_Z.
trditev: FIZ-SS-2/gravitacijski-zakon#kviz2-dva
besedilo: »To je sila pri $r = 2\,R_Z$. Višini $2\,R_Z$ moraš prišteti še polmer Zemlje: $r = 3\,R_Z$.« -/
theorem kviz2_dva {G M m R : ℝ} (h : Fg G M m R = 900) : Fg G M m (2 * R) = 225 ∧ R + 2 * R = 3 * R := by
  refine ⟨by rw [Fg_krat, h]; norm_num, by ring⟩

example := kviz2_dva (G := 1) (M := 900) (m := 1) (R := 1) (by norm_num [Fg])

/-- Preveri se 2, napačen račun 900/3 = 300; pravi je 900/9.
trditev: FIZ-SS-2/gravitacijski-zakon#kviz2-premo
besedilo: »Sila ne pada premo z razdaljo, ampak s kvadratom: pri trikratni razdalji je devetkrat manjša.« -/
theorem kviz2_premo {G M m R : ℝ} (h : Fg G M m R = 900) : (900 / 3 : ℝ) = 300 ∧ Fg G M m (3 * R) = Fg G M m R / 9 ∧
    Fg G M m (3 * R) ≠ 300 := by
  have a := (kviz1_kvadrat G M m R).2
  exact ⟨by norm_num, a, by rw [a, h]; norm_num⟩

example := kviz2_premo (G := 1) (M := 900) (m := 1) (R := 1) (by norm_num [Fg])

/-- Preveri se 2, napačen račun 900/2 = 450; tudi pri r = 2R_Z bi delili z 2² (225).
trditev: FIZ-SS-2/gravitacijski-zakon#kviz2-pol
besedilo: »Vzel si višino za razdaljo in še delil z $2$ namesto z $2^2$.« -/
theorem kviz2_pol {G M m R : ℝ} (h : Fg G M m R = 900) : (900 / 2 : ℝ) = 450 ∧ Fg G M m (2 * R) = 900 / 2 ^ 2 ∧
    Fg G M m (2 * R) ≠ 450 := by
  have a : Fg G M m (2 * R) = 900 / 2 ^ 2 := by rw [Fg_krat, h]
  exact ⟨by norm_num, a, by rw [a]; norm_num⟩

example := kviz2_pol (G := 1) (M := 900) (m := 1) (R := 1) (by norm_num [Fg])

/-- Preveri se 2: sila 2R_Z nad površjem, na površju 900 N.
trditev: FIZ-SS-2/gravitacijski-zakon#kviz2
besedilo: »Na površju je $900\,\mathrm{N}$. Razdalja od središča je $R_Z + 2\,R_Z = 3\,R_Z$, zato je sila $\dfrac{900\,\mathrm{N}}{3^2} = 100\,\mathrm{N}$. Preveri na grafu: pri $r = 2$ krivulja kaže okoli $225\,\mathrm{N}$ (četrtina), pri $r = 3$ pa $100\,\mathrm{N}$ (devetina).« -/
theorem kviz2 {G M m R : ℝ} (h : Fg G M m R = 900) : R + 2 * R = 3 * R ∧ Fg G M m (R + 2 * R) = 900 / 3 ^ 2 ∧
    Fg G M m (R + 2 * R) = 100 ∧ Fg G M m (2 * R) = 225 ∧ (225 : ℝ) = 900 / 4 ∧ (100 : ℝ) = 900 / 9 := by
  have e : R + 2 * R = 3 * R := by ring
  have a : Fg G M m (R + 2 * R) = 900 / 3 ^ 2 := by rw [e, Fg_krat, h]
  exact ⟨e, a, by rw [a]; norm_num, (kviz2_dva h).1, by norm_num, by norm_num⟩

example := kviz2 (G := 1) (M := 900) (m := 1) (R := 1) (by norm_num [Fg])

/-- Preveri se 3: višje (r < r') sta gravitacijska oziroma potrebna centripetalna sila in hitrost manjši.
trditev: FIZ-SS-2/gravitacijski-zakon#kviz3-hitrost
besedilo: »Višje je gravitacija šibkejša, zato je za kroženje potrebna manjša centripetalna sila in manjša hitrost: $v = \sqrt{\dfrac{G M}{r}}$.« -/
theorem kviz3_hitrost {G M m r r' : ℝ} (hm : 0 < m) (hr : 0 < r) (hG : 0 < G * M) (h : r < r') :
    Fg G M m r' < Fg G M m r ∧ Krozi G M m r' (√(G * M / r')) ∧ √(G * M / r') < √(G * M / r) := by
  refine ⟨?_, (krozi_iff hm (hr.trans h) hG (by positivity)).2 rfl, (vis_ji hG hr h).1⟩
  have e : ∀ x, Fg G M m x = G * M * m / x ^ 2 := fun x => by unfold Fg; ring
  rw [e, e]
  exact div_lt_div_of_pos_left (by positivity) (by positivity) (pow_lt_pow_left₀ h hr.le two_ne_zero)

example := kviz3_hitrost (G := 1) (M := 1) (m := 1) (r := 1) (r' := 2) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Preveri se 3: hitrost je enaka za vsaki masi m, m', različna pa za različna polmera.
trditev: FIZ-SS-2/gravitacijski-zakon#kviz3-masa
besedilo: »Masa satelita res ne vpliva, vpliva pa polmer tira $r$.« -/
theorem kviz3_masa {G M m m' r r' v v' : ℝ} (hm : 0 < m) (hm' : 0 < m') (hr : 0 < r) (hr' : 0 < r') (hG : 0 < G * M) (hv : 0 ≤ v)
    (hv' : 0 ≤ v') (h : Krozi G M m r v) (h' : Krozi G M m' r' v') : v = v' ↔ r = r' := by
  rw [(krozi_iff hm hr hG hv).1 h, (krozi_iff hm' hr' hG hv').1 h']
  refine ⟨fun e => ?_, fun e => by rw [e]⟩
  rcases lt_trichotomy r r' with c | c | c
  · exact absurd e (vis_ji hG hr c).1.ne'
  · exact c
  · exact absurd e (vis_ji hG hr' c).1.ne

example := kviz3_masa (m := 1) (m' := 2) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (krozi_zgled (by norm_num)) (krozi_zgled (by norm_num))

/-- Preveri se 3: daljša pot in manjša hitrost, zato daljši čas.
trditev: FIZ-SS-2/gravitacijski-zakon#kviz3-cas
besedilo: »Obhodni čas se podaljša iz dveh razlogov: pot okoli je daljša, hitrost pa manjša.« -/
theorem kviz3_cas {GM r r' : ℝ} (hG : 0 < GM) (hr : 0 < r) (h : r < r') :
    2 * π * r < 2 * π * r' ∧ hk GM r' < hk GM r ∧ cas r (hk GM r) < cas r' (hk GM r') :=
  ⟨(vis_ji hG hr h).2.1, (vis_ji hG hr h).1, (vis_ji hG hr h).2.2⟩

example := kviz3_cas (GM := 1) (r := 1) (r' := 2) (by norm_num) (by norm_num) (by norm_num)

/-- Preveri se 3: večji r, manjša v, daljši t₀; ISS 93 min, geostacionarni satelit (42 140 km) približno 24 h.
trditev: FIZ-SS-2/gravitacijski-zakon#kviz3
besedilo: »Iz $v = \sqrt{\dfrac{G M}{r}}$ in $t_0 = \dfrac{2\pi r}{v}$ sledi: večji $r$, manjša $v$, daljši $t_0$ (ISS $93\,\mathrm{min}$, geostacionarni satelit en dan).« -/
theorem kviz3 : (∀ GM r r' : ℝ, 0 < GM → 0 < r → r < r' → √(GM / r') < √(GM / r) ∧
      2 * π * r / √(GM / r) < 2 * π * r' / √(GM / r')) ∧
    |cas (6.79 * 10 ^ 6) (hk GMZ (6.79 * 10 ^ 6)) / 60 - 93| < 0.5 ∧
    |cas (42140 * 1000) (hk GMZ (42140 * 1000)) / 3600 - 24| < 0.5 := by
  obtain ⟨-, -, h3, h4⟩ := pi_meji
  have a := p4_izid.2.2.2.2.1
  have b := cas_meja (GM := GMZ) (by norm_num [GMZ]) (r := 42140 * 1000) (by norm_num) 86160 100 (by norm_num) (by norm_num)
    (by unfold GMZ; linarith) (by unfold GMZ; linarith)
  refine ⟨fun GM r r' hG hr h => ⟨(vis_ji hG hr h).1, (vis_ji hG hr h).2.2⟩, ?_, ?_⟩
  · generalize cas (6.79 * 10 ^ 6) (hk GMZ (6.79 * 10 ^ 6)) = c at a ⊢
    rw [abs_lt] at *; constructor <;> linarith [a.1, a.2]
  · generalize cas (42140 * 1000) (hk GMZ (42140 * 1000)) = c at b ⊢
    rw [abs_lt] at *; constructor <;> linarith [b.1, b.2]

example := kviz3.1 1 1 2 (by norm_num) (by norm_num) (by norm_num)

/-- Preveri se 4: 1. korak, obrazec velja na vsaki razdalji od središča.
trditev: FIZ-SS-2/gravitacijski-zakon#kviz4-formula
besedilo: »Formula je pravilna: težni pospešek na razdalji $r$ od središča je $\dfrac{G M}{r^2}$.« -/
theorem kviz4_formula {G M m r g : ℝ} (hm : 0 < m) (h : Fg G M m r = m * g) : g = G * M / r ^ 2 := tezni_pospesek hm h

example := kviz4_formula (m := 1) (G := 1) (M := 2) (r := 1) (g := 2) (by norm_num) (by norm_num [Fg])

/-- Preveri se 4: 3. korak, (4,2·10⁵)² ≈ 1,76·10¹¹; pravi r je 6,79·10⁶.
trditev: FIZ-SS-2/gravitacijski-zakon#kviz4-kvadrat
besedilo: »Kvadriranje je pravilno izvedeno; napačna je že vrednost $r$, ki jo kvadriraš.« -/
theorem kviz4_kvadrat : |((4.2 * 10 ^ 5) ^ 2 : ℝ) - 1.76 * 10 ^ 11| < 0.005 * 10 ^ 11 ∧ (4.2 * 10 ^ 5 : ℝ) ≠ RZ + 4.2 * 10 ^ 5 := by
  refine ⟨by rw [abs_lt]; norm_num, by norm_num [RZ]⟩

/-- Preveri se 4: 4. korak, 2260 m/s² je več kot na tleh.
trditev: FIZ-SS-2/gravitacijski-zakon#kviz4-deljenje
besedilo: »Deljenje je pravilno; rezultat je nesmiseln (več kot na tleh), ker je napačen $r$.« -/
theorem kviz4_deljenje : |(3.98 * 10 ^ 14 / (1.76 * 10 ^ 11) : ℝ) - 2260| < 5 ∧ (9.81 : ℝ) < 2260 := by
  refine ⟨by rw [abs_lt]; norm_num, by norm_num⟩

/-- Preveri se 4: pravilni račun.
trditev: FIZ-SS-2/gravitacijski-zakon#kviz4
besedilo: »$r$ je razdalja od središča: $r = 6370\,\mathrm{km} + 420\,\mathrm{km} = 6790\,\mathrm{km}$. Potem je $g \approx 8{,}6\,\mathrm{m/s^2}$.« -/
theorem kviz4 (r : ℝ) (h : r = 6370 * 1000 + 420 * 1000) : r = 6790 * 1000 ∧ |tp GMZ r - 8.6| < 0.05 := by
  have e : r = 6790 * 1000 := by rw [h]; norm_num
  exact ⟨e, by rw [e, abs_lt]; norm_num [tp, GMZ]⟩

example := kviz4 _ rfl

/-- Preveri se 6, napačen račun z višino namesto r.
trditev: FIZ-SS-2/gravitacijski-zakon#kviz6-visina
besedilo: »Za $r$ si vzel višino. Prištej polmer Zemlje: $r = 26\,570\,\mathrm{km}$.« -/
theorem kviz6_visina : |hk GMZ (20200 * 1000) / 1000 - 4.44| < 0.005 ∧ (20200 + 6370 : ℝ) = 26570 := by
  have a := koren_meja (x := GMZ / (20200 * 1000)) 4440 5 (by norm_num) (by norm_num) (by norm_num [GMZ]) (by norm_num [GMZ])
  refine ⟨?_, by norm_num⟩
  unfold hk; rw [abs_lt] at *; constructor <;> linarith [a.1, a.2]

/-- Preveri se 6, napačen račun s polmerom v km.
trditev: FIZ-SS-2/gravitacijski-zakon#kviz6-km
besedilo: »Polmer si vstavil v kilometrih, $G M_Z$ pa je v metrih. Najprej pretvori $r$ v metre.« -/
theorem kviz6_km : |hk GMZ 26570 / 1000 - 122| < 0.5 ∧ |hk GMZ (26570 * 1000) / 1000 - 3.87| < 0.005 := by
  have a := koren_meja (x := GMZ / 26570) 122000 500 (by norm_num) (by norm_num) (by norm_num [GMZ]) (by norm_num [GMZ])
  have b := koren_meja (x := GMZ / (26570 * 1000)) 3870 5 (by norm_num) (by norm_num) (by norm_num [GMZ]) (by norm_num [GMZ])
  unfold hk
  constructor <;> rw [abs_lt] at * <;> constructor <;> linarith [a.1, a.2, b.1, b.2]

/-- Preveri se 6: hitrost satelitov GPS.
trditev: FIZ-SS-2/gravitacijski-zakon#kviz6
besedilo: »$r = 20\,200\,\mathrm{km} + 6370\,\mathrm{km} = 2{,}657 \cdot 10^7\,\mathrm{m}$, zato je $v = \sqrt{\dfrac{3{,}98 \cdot 10^{14}}{2{,}657 \cdot 10^7}}\,\mathrm{m/s} \approx 3870\,\mathrm{m/s} = 3{,}87\,\mathrm{km/s}$« -/
theorem kviz6 (m r v : ℝ) (hm : 0 < m) (hv : 0 ≤ v) (hr : r = 20200 * 1000 + 6370 * 1000) (h : GMZ * m / r ^ 2 = m * v ^ 2 / r) :
    r = 2.657 * 10 ^ 7 ∧ v = √(3.98 * 10 ^ 14 / (2.657 * 10 ^ 7)) ∧ |v - 3870| < 5 ∧ (3870 / 1000 : ℝ) = 3.87 := by
  have e : r = 2.657 * 10 ^ 7 := by rw [hr]; norm_num
  have k : Krozi 1 GMZ m r v := by unfold Krozi Fg; rw [← h]; ring
  have f := (krozi_iff hm (by rw [e]; norm_num) (by norm_num [GMZ]) hv).1 k
  rw [one_mul, hk, e, GMZ] at f
  refine ⟨e, f, ?_, by norm_num⟩
  rw [f]; exact koren_meja _ _ (by norm_num) (by norm_num) (by norm_num) (by norm_num)

example := kviz6 1 (20200 * 1000 + 6370 * 1000) (√(GMZ / (20200 * 1000 + 6370 * 1000))) (by norm_num) (by positivity) rfl (by
  rw [Real.sq_sqrt (by norm_num [GMZ])]; ring)

end Evklid.Lekcije.FIZ_SS_2.GravitacijskiZakon
