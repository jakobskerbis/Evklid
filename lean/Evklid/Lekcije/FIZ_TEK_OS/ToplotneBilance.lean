/-
vir: content/lessons/FIZ-TEK-OS/toplotne-bilance.md
sha256: aea2fcb929a5b5703bcd811e6c1a54467234d9c1bd96fc2bb83f282254322373
Model: količine so realna števila v osnovnih enotah SI (kg, J, J/(kg K), W), temperature so v °C, razlike temperatur v K (°C in K imata
enake razlike, izrek `kelvin`). Toplota za segrevanje je `Q m c d` = m·c·d (sorazmernost z maso in spremembo temperature je
predpostavka izreka `toplota_sorazmerna`). Toplotna bilanca `Bilanca` je privzeti zakon: oddana toplota = prejeta toplota (brez izgub), izpeljana
iz ohranitve energije dveh teles. Bilanca z ledom `BilancaLed`: oddana toplota soka = taljenje + segrevanje staljene vode. »≈« in
»približno« sta meji napake (pol zadnjega zapisanega mesta). Pri nalogah so vsi podatki v izreku, sklep je ↔ (edina rešitev).
Ni v Leanu: izkustvena dejstva (vrednosti specifičnih toplot, da se led med taljenjem ne segreva, smer prehajanja toplote, izgube),
prepoznavanje kovine (aluminij), opis kalorimetra in simulacij, »veliko« kot opis, navodila, zgodba o računalniku, risba.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_TEK_OS.ToplotneBilance

/-- Toplota za segrevanje telesa z maso m in specifično toploto c za d stopinj. -/
def Q (m c d : ℝ) : ℝ := m * c * d

/-- Toplotna bilanca: toplo telo (m₁, c₁, T₁) odda toliko, kolikor hladno (m₂, c₂, T₂) prejme; Tz je končna temperatura. -/
def Bilanca (m₁ c₁ T₁ m₂ c₂ T₂ Tz : ℝ) : Prop := Q m₁ c₁ (T₁ - Tz) = Q m₂ c₂ (Tz - T₂)

/-- Bilanca z ledom pri 0 °C, ki se ves stali: tekočina (mv, c, Tv) odda toploto za taljenje (ml·q) in segrevanje staljene vode. -/
def BilancaLed (mv c Tv ml q Tz : ℝ) : Prop := Q mv c (Tv - Tz) = ml * q + Q ml c Tz

/-! ## Razlaga -/

/-- Razlaga 1: če je toplota sorazmerna z maso in s spremembo temperature in za 1 kg in 1 K znaša c, je Q = m·c·ΔT.
trditev: FIZ-TEK-OS/toplotne-bilance#toplota-sorazmerna
besedilo: »$$Q = m \cdot c \cdot \Delta T$$« -/
theorem toplota_sorazmerna (q : ℝ → ℝ → ℝ) (c : ℝ) (hm : ∀ k m d, q (k * m) d = k * q m d)
    (hd : ∀ k m d, q m (k * d) = k * q m d) (h1 : q 1 1 = c) (m d : ℝ) : q m d = m * c * d := by
  have h := hm m 1 d
  have h' := hd d 1 1
  rw [mul_one] at h h'
  rw [h, h', h1]; ring

example := toplota_sorazmerna (fun m d => m * 4200 * d) 4200 (fun _ _ _ => by ring) (fun _ _ _ => by ring)
  (by norm_num) 2 3

/-- Razlaga 1: 1 kg snovi potrebuje za 1 K natanko c joulov; razlika temperatur je v kelvinih in stopinjah Celzija enaka
(T[K] = T[°C] + 273,15).
trditev: FIZ-TEK-OS/toplotne-bilance#kelvin
besedilo: »Sprememba za $1\,\mathrm{K}$ je enaka spremembi za $1\,^\circ\mathrm{C}$, zato $\Delta T$ lahko računaš kar v stopinjah Celzija.« -/
theorem kelvin (T₁ T₂ c : ℝ) :
    (T₂ + 273.15) - (T₁ + 273.15) = T₂ - T₁ ∧ ((T₂ + 273.15) - (T₁ + 273.15) = 1 ↔ T₂ - T₁ = 1) ∧ Q 1 c 1 = c := by
  have h : (T₂ + 273.15) - (T₁ + 273.15) = T₂ - T₁ := by abel
  exact ⟨h, by rw [h], by simp [Q]⟩

/-- Razlaga 1: ista toplota (enak čas, ista moč) segreje dvakrat večjo maso za pol toliko.
trditev: FIZ-TEK-OS/toplotne-bilance#dvakrat-masa
besedilo: »v enakem času dvakrat večja masa segreje le za polovico toliko.« -/
theorem dvakrat_masa (m c d d' : ℝ) (hm : 0 < m) (hc : 0 < c) (h : Q (2 * m) c d' = Q m c d) : d' = d / 2 := by
  have h' : (m * c) * (2 * d' - d) = 0 := by simp only [Q] at h; linear_combination h
  rcases mul_eq_zero.mp h' with h0 | h0
  · exact absurd h0 (by positivity)
  · linarith

example := dvakrat_masa 1 4200 10 5 (by norm_num) (by norm_num) (by norm_num [Q])

/-- Razlaga 1, hitri preizkus: 0,5 kg vode za 10 °C potrebuje 21 000 J.
trditev: FIZ-TEK-OS/toplotne-bilance#preizkus-voda
besedilo: »$Q = 0{,}5 \cdot 4200 \cdot 10\,\mathrm{J} = 21\,000\,\mathrm{J}$« -/
theorem preizkus_voda : Q 0.5 4200 10 = 21000 := by norm_num [Q]

/-- Razlaga 2: iz ohranitve energije (skupna energija dveh teles je pred mešanjem in po njem enaka) sledi, da je energija, ki jo prvo telo
odda, enaka energiji, ki jo drugo prejme, in obratno.
trditev: FIZ-TEK-OS/toplotne-bilance#oddana-prejeta
besedilo: »$$Q_\text{oddana} = Q_\text{prejeta}$$« -/
theorem oddana_prejeta (W₁ W₂ W₁' W₂' : ℝ) : W₁ + W₂ = W₁' + W₂' ↔ W₁ - W₁' = W₂' - W₂ := by
  constructor <;> intro h <;> linarith

/-- Razlaga 2 (tabela): spremembi temperature v Jakovem rezervoarju sta 10 K in 30 K, toploti sta obe 25 200 J.
trditev: FIZ-TEK-OS/toplotne-bilance#tabela-toploti
besedilo: »$25\,200\,\mathrm{J}$ | $25\,200\,\mathrm{J}$ |« -/
theorem tabela_toploti : (30 : ℝ) - 20 = 10 ∧ (60 : ℝ) - 30 = 30 ∧ Q 0.6 4200 10 = 25200 ∧ Q 0.2 4200 30 = 25200 := by
  norm_num [Q]

/-- Razlaga 2: bilanca za Jakov rezervoar velja natanko pri 30 °C; Jakovih 40 °C je za 10 °C preveč.
trditev: FIZ-TEK-OS/toplotne-bilance#jakov-rezervoar
besedilo: »Toploti sta enaki, torej je $30\,^\circ\mathrm{C}$ pravi odgovor. Jaka se je zmotil za $10\,^\circ\mathrm{C}$.« -/
theorem jakov_rezervoar (Tz : ℝ) :
    (Bilanca 0.2 4200 60 0.6 4200 20 Tz ↔ Tz = 30) ∧ ((20 : ℝ) + 60) / 2 - 30 = 10 := by
  refine ⟨⟨fun h => ?_, ?_⟩, by norm_num⟩
  · norm_num [Bilanca, Q] at h; linarith
  · rintro rfl; norm_num [Bilanca, Q]

/-- Premisli: če je hladne vode trikrat več kot tople, se hladna segreje za tretjino tega, za kolikor se ohladi topla.
trditev: FIZ-TEK-OS/toplotne-bilance#trikrat-bolj
besedilo: »vsak kilogram hladne vode segreje le za tretjino tega, za kolikor se ohladi topla.« -/
theorem trikrat_bolj (m c T₁ T₂ Tz : ℝ) (hm : 0 < m) (hc : 0 < c) (h : Bilanca m c T₁ (3 * m) c T₂ Tz) :
    Tz - T₂ = (T₁ - Tz) / 3 := by
  have h' : (m * c) * ((T₁ - Tz) - 3 * (Tz - T₂)) = 0 := by simp only [Bilanca, Q] at h; linear_combination h
  rcases mul_eq_zero.mp h' with h0 | h0
  · exact absurd h0 (by positivity)
  · linarith

example := trikrat_bolj 0.2 4200 60 20 30 (by norm_num) (by norm_num) (by norm_num [Bilanca, Q])

/-- Razlaga 3: enačba bilance je ohranitev skupne energije: če je energija vode pri temperaturi T enaka W₀ + m·c·T, je vsota energij pred
mešanjem in po njem enaka natanko tedaj, ko velja m₁c(T₁ − Tz) = m₂c(Tz − T₂).
trditev: FIZ-TEK-OS/toplotne-bilance#enacba-bilance
besedilo: »$$m_1 c \,(T_1 - T_z) = m_2 c \,(T_z - T_2)$$« -/
theorem enacba_bilance (m₁ m₂ c T₁ T₂ Tz W₁ W₂ : ℝ) :
    (W₁ + m₁ * c * T₁) + (W₂ + m₂ * c * T₂) = (W₁ + m₁ * c * Tz) + (W₂ + m₂ * c * Tz) ↔
      m₁ * c * (T₁ - Tz) = m₂ * c * (Tz - T₂) := by
  constructor <;> intro h <;> linarith

/-- Razlaga 3: pri isti snovi (c ≠ 0) se c krajša.
trditev: FIZ-TEK-OS/toplotne-bilance#c-se-krajsa
besedilo: »Pri isti snovi se $c$ krajša.« -/
theorem c_se_krajsa (m₁ m₂ c T₁ T₂ Tz : ℝ) (hc : c ≠ 0) :
    Bilanca m₁ c T₁ m₂ c T₂ Tz ↔ m₁ * (T₁ - Tz) = m₂ * (Tz - T₂) := by
  simp only [Bilanca, Q]
  constructor
  · intro h; apply mul_left_cancel₀ hc; linear_combination h
  · intro h; linear_combination c * h

example := c_se_krajsa 1 3 4200 60 20 30 (by norm_num)

/-- Razlaga 3: pri različnih snoveh je končna temperatura uteženo povprečje z utežmi m·c.
trditev: FIZ-TEK-OS/toplotne-bilance#razlicni-snovi
besedilo: »$$T_z = \frac{m_1 c_1 T_1 + m_2 c_2 T_2}{m_1 c_1 + m_2 c_2}$$« -/
theorem razlicni_snovi (m₁ c₁ T₁ m₂ c₂ T₂ Tz : ℝ) (h₁ : 0 < m₁) (h₂ : 0 < m₂) (k₁ : 0 < c₁) (k₂ : 0 < c₂) :
    Bilanca m₁ c₁ T₁ m₂ c₂ T₂ Tz ↔ Tz = (m₁ * c₁ * T₁ + m₂ * c₂ * T₂) / (m₁ * c₁ + m₂ * c₂) := by
  rw [eq_div_iff (by positivity)]
  simp only [Bilanca, Q]
  constructor <;> intro h <;> linarith

example := razlicni_snovi 0.2 900 100 0.25 4200 20 30 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 3: pri isti snovi (c, m₁, m₂ > 0) velja bilanca natanko pri uteženem povprečju temperatur.
trditev: FIZ-TEK-OS/toplotne-bilance#utezeno-povprecje
besedilo: »$$T_z = \frac{m_1 T_1 + m_2 T_2}{m_1 + m_2}$$« -/
theorem utezeno_povprecje (m₁ m₂ c T₁ T₂ Tz : ℝ) (h₁ : 0 < m₁) (h₂ : 0 < m₂) (hc : 0 < c) :
    Bilanca m₁ c T₁ m₂ c T₂ Tz ↔ Tz = (m₁ * T₁ + m₂ * T₂) / (m₁ + m₂) := by
  rw [c_se_krajsa _ _ _ _ _ _ hc.ne', eq_div_iff (by positivity)]
  constructor <;> intro h <;> linarith

example := utezeno_povprecje 1 3 4200 60 20 30 (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 3: navadno povprečje je pravo natanko pri enakih masah (različni začetni temperaturi).
trditev: FIZ-TEK-OS/toplotne-bilance#sredina-enaki-masi
besedilo: »Navadno povprečje (sredina) velja samo pri enakih masah.« -/
theorem sredina_enaki_masi (m₁ m₂ T₁ T₂ : ℝ) (h₁ : 0 < m₁) (h₂ : 0 < m₂) (hT : T₁ ≠ T₂) :
    (m₁ * T₁ + m₂ * T₂) / (m₁ + m₂) = (T₁ + T₂) / 2 ↔ m₁ = m₂ := by
  rw [div_eq_div_iff (by positivity) (by norm_num)]
  constructor
  · intro h
    have h' : (T₁ - T₂) * (m₁ - m₂) = 0 := by linear_combination h
    rcases mul_eq_zero.mp h' with h0 | h0
    · exact absurd (sub_eq_zero.mp h0) hT
    · linarith
  · rintro rfl; ring

example := sredina_enaki_masi 1 3 60 20 (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 3 (simulacija): 1 kg s 60 °C in 3 kg z 20 °C dasta 30 °C; to je bližje 20 °C, kjer je vode več.
trditev: FIZ-TEK-OS/toplotne-bilance#simulacija-mesanje
besedilo: »$m_1 = 1\,\mathrm{kg}$ tople vode s $T_1 = 60\,^\circ\mathrm{C}$ in $m_2 = 3\,\mathrm{kg}$ vode s $T_2 = 20\,^\circ\mathrm{C}$. Opazi, da je končna temperatura $30\,^\circ\mathrm{C}$: bližje temperaturi tiste vode, ki je je več.« -/
theorem simulacija_mesanje (Tz : ℝ) :
    (Bilanca 1 4200 60 3 4200 20 Tz ↔ Tz = 30) ∧ |(30 : ℝ) - 20| < |(30 : ℝ) - 60| := by
  rw [utezeno_povprecje _ _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num)]
  norm_num [abs_of_pos, abs_of_neg]

/-- Razlaga 3, hitri preizkus: pri 1 kg z 10 °C in 1 kg s 50 °C je Tz = 30 °C, kar je sredina.
trditev: FIZ-TEK-OS/toplotne-bilance#preizkus-sredina
besedilo: »$30\,^\circ\mathrm{C}$, masi sta enaki, zato tu sredina velja.« -/
theorem preizkus_sredina (Tz : ℝ) :
    (Bilanca 1 4200 50 1 4200 10 Tz ↔ Tz = 30) ∧ ((10 : ℝ) + 50) / 2 = 30 := by
  rw [utezeno_povprecje _ _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num)]
  norm_num

/-- Razlaga 4: če je toplota za taljenje sorazmerna z maso in za 1 kg znaša q, je za maso m enaka m·q.
trditev: FIZ-TEK-OS/toplotne-bilance#taljenje
besedilo: »$$Q_t = m_l \cdot q_t$$« -/
theorem taljenje (f : ℝ → ℝ) (q : ℝ) (h : ∀ k m, f (k * m) = k * f m) (h1 : f 1 = q) (m : ℝ) : f m = m * q := by
  have := h m 1
  rwa [mul_one, h1] at this

example := taljenje (fun m => m * 336000) 336000 (fun _ _ => by ring) (by norm_num) 2

/-- Razlaga 4: 336 000 : 4200 = 80; taljenje mase m ledu vzame toliko toplote kot segrevanje enake mase vode natanko za 80 °C.
trditev: FIZ-TEK-OS/toplotne-bilance#trik-80
besedilo: »Uporaben trik: $336\,000 : 4200 = 80$. Taljenje kilograma ledu vzame toliko toplote, kot je potrebuje kilogram vode, da se segreje za $80\,^\circ\mathrm{C}$.« -/
theorem trik_80 : (336000 : ℝ) / 4200 = 80 ∧ ∀ d : ℝ, 1 * 336000 = Q 1 4200 d ↔ d = 80 := by
  refine ⟨by norm_num, fun d => ⟨fun h => ?_, ?_⟩⟩
  · simp only [Q] at h; linarith
  · rintro rfl; norm_num [Q]

/-- Splošna rešitev bilance z ledom.
pomozno -/
theorem led_resitev (mv c Tv ml q Tz : ℝ) (hv : 0 < mv) (hl : 0 < ml) (hc : 0 < c) :
    BilancaLed mv c Tv ml q Tz ↔ Tz = (mv * c * Tv - ml * q) / ((mv + ml) * c) := by
  rw [eq_div_iff (by positivity)]
  simp only [BilancaLed, Q]
  constructor <;> intro h <;> linarith

/-- Premisli: led zniža končno temperaturo soka bolj kot enaka masa vode z 0 °C, in sicer natanko zaradi toplote ml·q, ki jo za taljenje da sok.
trditev: FIZ-TEK-OS/toplotne-bilance#led-ali-voda
besedilo: »Preden se njegova voda sploh začne segrevati, mora led pri taljenju prejeti $336\,\mathrm{kJ}$ na kilogram. Ta toplota pride iz soka. Temperatura sama ne pove, koliko toplote telo lahko sprejme.« -/
theorem led_ali_voda (mv c Tv ml Tl Tw : ℝ) (hv : 0 < mv) (hl : 0 < ml) (hc : 0 < c)
    (h₁ : BilancaLed mv c Tv ml 336000 Tl) (h₂ : Bilanca mv c Tv ml c 0 Tw) :
    (mv + ml) * c * (Tw - Tl) = ml * 336000 ∧ Tl < Tw := by
  have h : (mv + ml) * c * (Tw - Tl) = ml * 336000 := by
    simp only [BilancaLed, Bilanca, Q] at h₁ h₂; linear_combination h₁ - h₂
  refine ⟨h, ?_⟩
  have h0 : 0 < (mv + ml) * c * (Tw - Tl) := by rw [h]; positivity
  have := (mul_pos_iff_of_pos_left (by positivity : 0 < (mv + ml) * c)).mp h0
  linarith

example := led_ali_voda 0.2 4200 25 0.05 4 20 (by norm_num) (by norm_num) (by norm_num) (by norm_num [BilancaLed, Q])
  (by norm_num [Bilanca, Q])

/-- Razlaga 4: če voda do 0 °C odda manj, kot potrebuje ves led, se stali natanko masa x = mv·c·Tv/q, ki je manjša od mase ledu; bilanca, ki
bi stalila ves led, bi dala temperaturo pod 0 °C.
trditev: FIZ-TEK-OS/toplotne-bilance#del-ledu
besedilo: »Če voda do ničle odda manj toplote, kot je je treba za ves led, se stali le del ledu in končna temperatura je $0\,^\circ\mathrm{C}$.« -/
theorem del_ledu (mv c Tv ml q : ℝ) (hv : 0 < mv) (hc : 0 < c) (hT : 0 < Tv) (hl : 0 < ml) (hq : 0 < q)
    (h : Q mv c Tv < ml * q) :
    (∀ x, x * q = Q mv c (Tv - 0) ↔ x = mv * c * Tv / q) ∧ 0 < mv * c * Tv / q ∧ mv * c * Tv / q < ml ∧
      ∀ Tz, BilancaLed mv c Tv ml q Tz → Tz < 0 := by
  refine ⟨fun x => ?_, by positivity, ?_, fun Tz hb => ?_⟩
  · rw [eq_div_iff hq.ne', sub_zero, Q]
  · rwa [div_lt_iff₀ hq]
  · rw [led_resitev _ _ _ _ _ _ hv hl hc] at hb
    rw [hb]
    apply div_neg_of_neg_of_pos _ (by positivity)
    simp only [Q] at h; linarith

example := del_ledu 0.1 4200 20 0.1 336000 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num [Q])

/-- Razlaga 5: če je toplota posode sorazmerna s spremembo temperature in za 1 K znaša C, je Q = C·ΔT.
trditev: FIZ-TEK-OS/toplotne-bilance#kalorimeter
besedilo: »$$Q_k = C \cdot \Delta T$$« -/
theorem kalorimeter (f : ℝ → ℝ) (C : ℝ) (h : ∀ k d, f (k * d) = k * f d) (h1 : f 1 = C) (d : ℝ) : f d = C * d := by
  have := h d 1
  rw [mul_one, h1] at this
  rw [this, mul_comm]

example := kalorimeter (fun d => 200 * d) 200 (fun _ _ => by ring) (by norm_num) 5

/-- Razlaga 5, hitri preizkus: kalorimeter z 200 J/K, ki prejme 200 J za vsak kelvin, prejme za 5 K 1000 J.
trditev: FIZ-TEK-OS/toplotne-bilance#preizkus-kalorimeter
besedilo: »$200 \cdot 5\,\mathrm{J} = 1000\,\mathrm{J}$« -/
theorem preizkus_kalorimeter (f : ℝ → ℝ) (h : ∀ k d, f (k * d) = k * f d) (h1 : f 1 = 200) :
    f 5 = 200 * 5 ∧ (200 : ℝ) * 5 = 1000 :=
  ⟨kalorimeter f 200 h h1 5, by norm_num⟩

example := preizkus_kalorimeter (fun d => 200 * d) (fun _ _ => by ring) (by norm_num)

/-! ## Primer 1 -/

/-- Primer 1 (obrazec): Tz je natanko tista temperatura, pri kateri velja bilanca iste snovi, in leži med T₂ in T₁.
trditev: FIZ-TEK-OS/toplotne-bilance#primer1-obrazec
besedilo: »$T_z = \dfrac{m_1 T_1 + m_2 T_2}{m_1 + m_2}$« -/
theorem primer1_obrazec (m₁ m₂ T₁ T₂ Tz : ℝ) (h₁ : 0 < m₁) (h₂ : 0 < m₂) (hT : T₂ < T₁)
    (h : m₁ * (T₁ - Tz) = m₂ * (Tz - T₂)) : Tz = (m₁ * T₁ + m₂ * T₂) / (m₁ + m₂) ∧ T₂ < Tz ∧ Tz < T₁ := by
  have h' : Tz = (m₁ * T₁ + m₂ * T₂) / (m₁ + m₂) := by rw [eq_div_iff (by positivity)]; linarith
  refine ⟨h', ?_, ?_⟩
  · rw [h', lt_div_iff₀ (by positivity)]; nlinarith
  · rw [h', div_lt_iff₀ (by positivity)]; nlinarith

example := primer1_obrazec 0.15 0.05 90 10 70 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 1, korak 2: števec je 14.
trditev: FIZ-TEK-OS/toplotne-bilance#primer1-stevec
besedilo: »Števec: $0{,}15 \cdot 90 + 0{,}05 \cdot 10 = 14$ (v $\mathrm{kg} \cdot {}^\circ\mathrm{C}$).« -/
theorem primer1_stevec : (0.15 : ℝ) * 90 + 0.05 * 10 = 14 := by norm_num

/-- Primer 1, korak 3: imenovalec je 0,2.
trditev: FIZ-TEK-OS/toplotne-bilance#primer1-imenovalec
besedilo: »Imenovalec: $0{,}15 + 0{,}05 = 0{,}2$ (v kg).« -/
theorem primer1_imenovalec : (0.15 : ℝ) + 0.05 = 0.2 := by norm_num

/-- Primer 1, korak 4: iz bilance sledi Tz = 14 : 0,2 = 70.
trditev: FIZ-TEK-OS/toplotne-bilance#primer1-tz
besedilo: »$T_z = 14 : 0{,}2 = 70$, torej $70\,^\circ\mathrm{C}$.« -/
theorem primer1_tz (Tz : ℝ) : (Bilanca 0.15 4200 90 0.05 4200 10 Tz ↔ Tz = 14 / 0.2) ∧ (14 : ℝ) / 0.2 = 70 := by
  rw [utezeno_povprecje _ _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num), primer1_stevec, primer1_imenovalec]
  exact ⟨Iff.rfl, by norm_num⟩

/-- Primer 1, korak 5: čaj odda in voda prejme 12 600 J.
trditev: FIZ-TEK-OS/toplotne-bilance#primer1-preizkus
besedilo: »Preizkus z bilanco: čaj odda $0{,}15 \cdot 4200 \cdot 20\,\mathrm{J} = 12\,600\,\mathrm{J}$, voda prejme $0{,}05 \cdot 4200 \cdot 60\,\mathrm{J} = 12\,600\,\mathrm{J}$. Ujema se.« -/
theorem primer1_preizkus : Q 0.15 4200 (90 - 70) = 12600 ∧ Q 0.05 4200 (70 - 10) = 12600 ∧ (90 : ℝ) - 70 = 20 ∧
    (70 : ℝ) - 10 = 60 := by norm_num [Q]

/-- Primer 1, odgovor: bilanca velja natanko pri 70 °C.
trditev: FIZ-TEK-OS/toplotne-bilance#primer1-odgovor
besedilo: »Odgovor: končna temperatura je $70\,^\circ\mathrm{C}$.« -/
theorem primer1_odgovor (Tz : ℝ) : Bilanca 0.15 4200 90 0.05 4200 10 Tz ↔ Tz = 70 := by
  rw [(primer1_tz Tz).1, (primer1_tz Tz).2]

/-! ## Primer 2 -/

/-- Primer 2 (obrazec): iz bilance iste snovi je neznana masa m₁ = m₂(Tz − T₂)/(T₁ − Tz), če je T₁ ≠ Tz.
trditev: FIZ-TEK-OS/toplotne-bilance#primer2-obrazec
besedilo: »Enačba bilance: $m_1 c\,(T_1 - T_z) = m_2 c\,(T_z - T_2)$« -/
theorem primer2_obrazec (m₁ m₂ c T₁ T₂ Tz : ℝ) (hc : c ≠ 0) (hT : T₁ ≠ Tz) :
    m₁ * c * (T₁ - Tz) = m₂ * c * (Tz - T₂) ↔ m₁ = m₂ * (Tz - T₂) / (T₁ - Tz) := by
  rw [eq_div_iff (sub_ne_zero.mpr hT)]
  exact c_se_krajsa m₁ m₂ c T₁ T₂ Tz hc

example := primer2_obrazec (4 / 3) 3 4200 80 15 35 (by norm_num) (by norm_num)

/-- Primer 2, korak 2: razliki temperatur sta 20 K in 45 K.
trditev: FIZ-TEK-OS/toplotne-bilance#primer2-razliki
besedilo: »Hladna voda se segreje za $35 - 15 = 20\,\mathrm{K}$, vroča se ohladi za $80 - 35 = 45\,\mathrm{K}$.« -/
theorem primer2_razliki : (35 : ℝ) - 15 = 20 ∧ (80 : ℝ) - 35 = 45 := by norm_num

/-- Primer 2, korak 3: bilanca je m₁·45 = 3·20, zato m₁ = 60 : 45.
trditev: FIZ-TEK-OS/toplotne-bilance#primer2-enacba
besedilo: »Enačba: $m_1 \cdot 45 = 3 \cdot 20$, zato je $m_1 = 60 : 45$.« -/
theorem primer2_enacba (m₁ : ℝ) :
    (Bilanca m₁ 4200 80 3 4200 15 35 ↔ m₁ * 45 = 3 * 20) ∧ (m₁ * 45 = 3 * 20 ↔ m₁ = 60 / 45) := by
  rw [c_se_krajsa _ _ _ _ _ _ (by norm_num)]
  refine ⟨by norm_num, ?_⟩
  rw [eq_div_iff (by norm_num)]; norm_num

/-- Primer 2, korak 4: 60/45 = 4/3 ≈ 1,33.
trditev: FIZ-TEK-OS/toplotne-bilance#primer2-masa
besedilo: »$m_1 = \dfrac{4}{3}\,\mathrm{kg} \approx 1{,}33\,\mathrm{kg}$.« -/
theorem primer2_masa (m₁ : ℝ) :
    (Bilanca m₁ 4200 80 3 4200 15 35 ↔ m₁ = 4 / 3) ∧ |(4 / 3 : ℝ) - 1.33| < 0.005 := by
  refine ⟨?_, by norm_num [abs_lt]⟩
  rw [(primer2_enacba m₁).1, (primer2_enacba m₁).2]; norm_num

/-- Primer 2, korak 5: če se vroča voda ohladi za več, kot se hladna segreje, je vroče manj (splošno za pozitivne mase).
trditev: FIZ-TEK-OS/toplotne-bilance#primer2-smiselnost
besedilo: »Smiselnost: vroča voda se spremeni bolj kot hladna, zato mora biti vroče vode manj kot hladne.« -/
theorem primer2_smiselnost (m₁ m₂ c T₁ T₂ Tz : ℝ) (h₂ : 0 < m₂) (hc : 0 < c) (hz : T₂ < Tz) (h : Tz - T₂ < T₁ - Tz)
    (hb : Bilanca m₁ c T₁ m₂ c T₂ Tz) : m₁ < m₂ := by
  rw [c_se_krajsa _ _ _ _ _ _ hc.ne'] at hb
  by_contra! hm
  nlinarith [mul_lt_mul_of_pos_left h h₂]

example := primer2_smiselnost (4 / 3) 3 4200 80 15 35 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num [Bilanca, Q])

/-- Primer 2, odgovor: doliti je treba približno 1,33 kg vode.
trditev: FIZ-TEK-OS/toplotne-bilance#primer2-odgovor
besedilo: »Odgovor: doliti moraš približno $1{,}33\,\mathrm{kg}$ vroče vode.« -/
theorem primer2_odgovor (m₁ : ℝ) (h : Bilanca m₁ 4200 80 3 4200 15 35) : |m₁ - 1.33| < 0.005 := by
  rw [((primer2_masa m₁).1).mp h]; exact (primer2_masa m₁).2

example := primer2_odgovor (4 / 3) (by norm_num [Bilanca, Q])

/-! ## Primer 3 -/

/-- Primer 3 (obrazec): kovina odda toploto vodi (m₂c₂) in kalorimetru (C), ki se segrejeta za enako; bilanca je zapisana enačba in ima
za m₁ ≠ 0, T₁ ≠ Tz edino rešitev c₁.
trditev: FIZ-TEK-OS/toplotne-bilance#primer3-obrazec
besedilo: »Enačba bilance s kalorimetrom: $m_1 c_1 (T_1 - T_z) = (m_2 c_2 + C)(T_z - T_2)$« -/
theorem primer3_obrazec (m₁ c₁ T₁ m₂ c₂ C T₂ Tz : ℝ) (hm : m₁ ≠ 0) (hT : T₁ ≠ Tz) :
    (Q m₁ c₁ (T₁ - Tz) = Q m₂ c₂ (Tz - T₂) + C * (Tz - T₂) ↔ m₁ * c₁ * (T₁ - Tz) = (m₂ * c₂ + C) * (Tz - T₂)) ∧
    (m₁ * c₁ * (T₁ - Tz) = (m₂ * c₂ + C) * (Tz - T₂) ↔
      c₁ = (m₂ * c₂ + C) * (Tz - T₂) / (m₁ * (T₁ - Tz))) := by
  have h0 := sub_ne_zero.mpr hT
  constructor
  · simp only [Q, add_mul]
  · rw [eq_div_iff (mul_ne_zero hm h0)]
    constructor <;> intro h <;> linarith

example := primer3_obrazec 0.2 900 100 0.25 4200 210 20 30 (by norm_num) (by norm_num)

/-- Primer 3, korak 1: voda in kalorimeter se segrejeta za 10 K.
trditev: FIZ-TEK-OS/toplotne-bilance#primer3-razlika
besedilo: »oba se segrejeta za $30 - 20 = 10\,\mathrm{K}$.« -/
theorem primer3_razlika : (30 : ℝ) - 20 = 10 := by norm_num

/-- Primer 3, korak 2: voda in posoda skupaj potrebujeta za vsak kelvin 1260 J.
trditev: FIZ-TEK-OS/toplotne-bilance#primer3-kapaciteta
besedilo: »Voda in posoda skupaj potrebujeta za vsak kelvin $0{,}25 \cdot 4200 + 210 = 1260$ joulov.« -/
theorem primer3_kapaciteta : Q 0.25 4200 1 + 210 * 1 = 0.25 * 4200 + 210 ∧ (0.25 : ℝ) * 4200 + 210 = 1260 := by
  norm_num [Q]

/-- Primer 3, korak 3: prejeta toplota je 12 600 J.
trditev: FIZ-TEK-OS/toplotne-bilance#primer3-prejeta
besedilo: »Prejeta toplota: $1260 \cdot 10\,\mathrm{J} = 12\,600\,\mathrm{J}$.« -/
theorem primer3_prejeta : Q 0.25 4200 10 + 210 * 10 = 1260 * 10 ∧ (1260 : ℝ) * 10 = 12600 := by norm_num [Q]

/-- Primer 3, korak 4: kovina se ohladi za 70 K in odda 14·c₁.
trditev: FIZ-TEK-OS/toplotne-bilance#primer3-oddana
besedilo: »Kovina se ohladi za $100 - 30 = 70\,\mathrm{K}$, zato odda $0{,}2 \cdot c_1 \cdot 70 = 14\,c_1$ (enačba za oddano toploto v J).« -/
theorem primer3_oddana (c₁ : ℝ) : (100 : ℝ) - 30 = 70 ∧ Q 0.2 c₁ 70 = 14 * c₁ := by
  refine ⟨by norm_num, ?_⟩
  simp only [Q]; linarith

/-- Primer 3, korak 5: 14·c₁ = 12 600 natanko za c₁ = 900.
trditev: FIZ-TEK-OS/toplotne-bilance#primer3-c
besedilo: »Enačba bilance: $14\,c_1 = 12\,600$, zato je $c_1 = 900\,\mathrm{J/(kg\,K)}$.« -/
theorem primer3_c (c₁ : ℝ) : 14 * c₁ = 12600 ↔ c₁ = 900 := by
  constructor <;> intro h <;> linarith

/-- Primer 3, odgovor: bilanca s kalorimetrom velja natanko za c₁ = 900 J/(kg K).
trditev: FIZ-TEK-OS/toplotne-bilance#primer3-odgovor
besedilo: »specifična toplota je $900\,\mathrm{J/(kg\,K)}$« -/
theorem primer3_odgovor (c₁ : ℝ) : Q 0.2 c₁ (100 - 30) = Q 0.25 4200 (30 - 20) + 210 * (30 - 20) ↔ c₁ = 900 := by
  simp only [Q]
  constructor <;> intro h <;> linarith

/-! ## Primer 4 -/

/-- Primer 4 (obrazec): bilanca z ledom ima edino rešitev Tz = (mv·c·Tv − ml·q)/((mv + ml)·c).
trditev: FIZ-TEK-OS/toplotne-bilance#primer4-obrazec
besedilo: »Enačba bilance: $m_v c\,(T_v - T_z) = m_l q_t + m_l c\,T_z$ (temperature v $^\circ\mathrm{C}$)« -/
theorem primer4_obrazec (mv c Tv ml q Tz : ℝ) (hv : 0 < mv) (hl : 0 < ml) (hc : 0 < c) :
    (BilancaLed mv c Tv ml q Tz ↔ mv * c * (Tv - Tz) = ml * q + ml * c * Tz) ∧
    (BilancaLed mv c Tv ml q Tz ↔ Tz = (mv * c * Tv - ml * q) / ((mv + ml) * c)) :=
  ⟨Iff.rfl, led_resitev mv c Tv ml q Tz hv hl hc⟩

example := primer4_obrazec 0.2 4200 25 0.05 336000 4 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 4, korak 1: sok do 0 °C odda 21 000 J.
trditev: FIZ-TEK-OS/toplotne-bilance#primer4-do-nicle
besedilo: »Če se sok ohladi do $0\,^\circ\mathrm{C}$, odda $0{,}2 \cdot 4200 \cdot 25\,\mathrm{J} = 21\,000\,\mathrm{J}$.« -/
theorem primer4_do_nicle : Q 0.2 4200 (25 - 0) = 21000 := by norm_num [Q]

/-- Primer 4, korak 2: ves led potrebuje 16 800 J < 21 000 J, zato je rešitev bilance nad ničlo.
trditev: FIZ-TEK-OS/toplotne-bilance#primer4-taljenje
besedilo: »Za taljenje vsega ledu je treba $0{,}05 \cdot 336\,000\,\mathrm{J} = 16\,800\,\mathrm{J}$. To je manj kot $21\,000\,\mathrm{J}$, zato se ves led stali in $T_z$ je nad ničlo.« -/
theorem primer4_taljenje : (0.05 : ℝ) * 336000 = 16800 ∧ (16800 : ℝ) < 21000 ∧
    ∀ Tz, BilancaLed 0.2 4200 25 0.05 336000 Tz → 0 < Tz := by
  refine ⟨by norm_num, by norm_num, fun Tz h => ?_⟩
  simp only [BilancaLed, Q] at h; linarith

example := primer4_taljenje.2.2 4 (by norm_num [BilancaLed, Q])

/-- Primer 4, korak 3: na levi strani bilance je 840·(25 − Tz), na desni 16 800 + 210·Tz.
trditev: FIZ-TEK-OS/toplotne-bilance#primer4-stevila
besedilo: »V bilanco vstavi števila ($0{,}2 \cdot 4200 = 840$; $0{,}05 \cdot 4200 = 210$): na levi je $840 \cdot (25 - T_z)$, na desni $16\,800 + 210\,T_z$.« -/
theorem primer4_stevila (Tz : ℝ) : (0.2 : ℝ) * 4200 = 840 ∧ (0.05 : ℝ) * 4200 = 210 ∧
    Q 0.2 4200 (25 - Tz) = 840 * (25 - Tz) ∧ 0.05 * 336000 + Q 0.05 4200 Tz = 16800 + 210 * Tz := by
  norm_num [Q]

/-- Primer 4, rešitev: enačba ima obliko 21 000 − 840·Tz = 16 800 + 210·Tz, torej 1050·Tz = 4200 in Tz = 4; sok (25 °C) se ohladi za 21 °C,
50 g je 0,05 kg.
trditev: FIZ-TEK-OS/toplotne-bilance#primer4-resitev
besedilo: »Enačba: $21\,000 - 840\,T_z = 16\,800 + 210\,T_z$, torej $1050\,T_z = 4200$ in $T_z = 4\,^\circ\mathrm{C}$. Že $50\,\mathrm{g}$ ledu ohladi sok za $21\,^\circ\mathrm{C}$.« -/
theorem primer4_resitev (Tz : ℝ) :
    (BilancaLed 0.2 4200 25 0.05 336000 Tz ↔ 21000 - 840 * Tz = 16800 + 210 * Tz) ∧
    (21000 - 840 * Tz = 16800 + 210 * Tz ↔ 1050 * Tz = 4200) ∧ (1050 * Tz = 4200 ↔ Tz = 4) ∧ (25 : ℝ) - 4 = 21 ∧
    (50 : ℝ) / 1000 = 0.05 := by
  refine ⟨?_, ?_, ?_, by norm_num, by norm_num⟩
  · simp only [BilancaLed, Q]; constructor <;> intro h <;> linarith
  · constructor <;> intro h <;> linarith
  · constructor <;> intro h <;> linarith

/-! ## Pogoste napake -/

/-- Pogoste napake: (20 + 60)/2 = 40 je pravo le pri enakih masah iste snovi; pri Jaku (0,2 kg in 0,6 kg) je pravilno 30 °C.
trditev: FIZ-TEK-OS/toplotne-bilance#napaka-povprecje
besedilo: »Jaka je izračunal $\dfrac{20 + 60}{2} = 40$. To velja le pri enakih masah iste snovi. Sicer vzemi uteženo povprečje, kjer vsaka temperatura šteje s svojo maso: pravilno je $30\,^\circ\mathrm{C}$.« -/
theorem napaka_povprecje : ((20 : ℝ) + 60) / 2 = 40 ∧
    (∀ m₁ m₂ : ℝ, 0 < m₁ → 0 < m₂ → ((m₁ * 60 + m₂ * 20) / (m₁ + m₂) = 40 ↔ m₁ = m₂)) ∧
    ((0.2 : ℝ) * 60 + 0.6 * 20) / (0.2 + 0.6) = 30 := by
  refine ⟨by norm_num, fun m₁ m₂ h₁ h₂ => ?_, by norm_num⟩
  have := sredina_enaki_masi m₁ m₂ 60 20 h₁ h₂ (by norm_num)
  norm_num at this ⊢; exact this

example := napaka_povprecje.2.1 1 3 (by norm_num) (by norm_num)

/-- Pogoste napake: brez taljenja (led kot mrzla voda) dobimo v Primeru 4 20 °C, brez segrevanja staljene vode 5 °C; oboje je več kot 4 °C.
trditev: FIZ-TEK-OS/toplotne-bilance#napaka-led
besedilo: »Kdor to izpusti, dobi previsoko končno temperaturo: v Primeru 4 $20\,^\circ\mathrm{C}$ namesto $4\,^\circ\mathrm{C}$. Kdor pozabi, da se staljena voda potem še segreva, dobi prav tako previsokih $5\,^\circ\mathrm{C}$.« -/
theorem napaka_led (Tz : ℝ) : (Bilanca 0.2 4200 25 0.05 4200 0 Tz ↔ Tz = 20) ∧
    (Q 0.2 4200 (25 - Tz) = 0.05 * 336000 ↔ Tz = 5) ∧ (4 : ℝ) < 20 ∧ (4 : ℝ) < 5 := by
  refine ⟨?_, ?_, by norm_num, by norm_num⟩ <;> simp only [Bilanca, Q] <;> constructor <;> intro h <;> linarith

/-- Pogoste napake: brez kalorimetra dobimo c₁ = 750, kar je manj od pravih 900.
trditev: FIZ-TEK-OS/toplotne-bilance#napaka-kalorimeter
besedilo: »Če v Primeru 3 izpustiš $C$, dobiš $c_1 = 750\,\mathrm{J/(kg\,K)}$, kar je premalo.« -/
theorem napaka_kalorimeter (c₁ : ℝ) : (Bilanca 0.2 c₁ 100 0.25 4200 20 30 ↔ c₁ = 750) ∧ (750 : ℝ) < 900 := by
  refine ⟨?_, by norm_num⟩
  simp only [Bilanca, Q]; constructor <;> intro h <;> linarith

/-- Pogoste napake: če je ledu preveč (za taljenje je treba več, kot voda odda do 0 °C), rešitev enačbe pade pod 0 °C, in obratno.
trditev: FIZ-TEK-OS/toplotne-bilance#napaka-prevec-ledu
besedilo: »Če je ledu preveč, ti enačba vrne temperaturo pod $0\,^\circ\mathrm{C}$.« -/
theorem napaka_prevec_ledu (mv c Tv ml q Tz : ℝ) (hv : 0 < mv) (hl : 0 < ml) (hc : 0 < c)
    (h : BilancaLed mv c Tv ml q Tz) : Tz < 0 ↔ Q mv c Tv < ml * q := by
  have h' : (mv + ml) * c * Tz = Q mv c Tv - ml * q := by simp only [BilancaLed, Q] at h ⊢; linear_combination -h
  have hp : 0 < (mv + ml) * c := by positivity
  constructor
  · intro ht; nlinarith [mul_neg_of_pos_of_neg hp ht]
  · intro ht; by_contra! h0; nlinarith [mul_nonneg hp.le h0]

example := napaka_prevec_ledu 0.1 4200 20 0.1 336000 (-30) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num [BilancaLed, Q])

/-! ## Povzetek -/

/-- Povzetek: Q = m·c·ΔT, zato je (m, ΔT ≠ 0) c = Q/(m·ΔT); za vodo da 1 kg in 1 K 4200 J.
trditev: FIZ-TEK-OS/toplotne-bilance#povzetek-toplota
besedilo: »Toplota za segrevanje: $Q = m c \Delta T$; za vodo $c = 4200\,\mathrm{J/(kg\,K)}$.« -/
theorem povzetek_toplota (W m c d : ℝ) (hm : m ≠ 0) (hd : d ≠ 0) :
    (W = m * c * d ↔ c = W / (m * d)) ∧ Q 1 4200 1 = 4200 := by
  refine ⟨?_, by norm_num [Q]⟩
  rw [eq_div_iff (mul_ne_zero hm hd)]
  constructor <;> intro h <;> linarith

example := povzetek_toplota 21000 0.5 4200 10 (by norm_num) (by norm_num)

/-- Povzetek: mešanje iste snovi; končna temperatura je bližje temperaturi telesa z večjo maso (T₁ ≠ T₂).
trditev: FIZ-TEK-OS/toplotne-bilance#povzetek-mesanje
besedilo: »Mešanje iste snovi: $T_z$ je uteženo povprečje, $T_z = \dfrac{m_1 T_1 + m_2 T_2}{m_1 + m_2}$; bližje je temperaturi večje mase.« -/
theorem povzetek_mesanje (m₁ m₂ c T₁ T₂ Tz : ℝ) (h₁ : 0 < m₁) (h₂ : 0 < m₂) (hc : 0 < c) (hT : T₁ ≠ T₂)
    (h : Bilanca m₁ c T₁ m₂ c T₂ Tz) :
    Tz = (m₁ * T₁ + m₂ * T₂) / (m₁ + m₂) ∧ (m₁ < m₂ ↔ |Tz - T₂| < |Tz - T₁|) := by
  refine ⟨(utezeno_povprecje _ _ _ _ _ _ h₁ h₂ hc).mp h, ?_⟩
  rw [c_se_krajsa _ _ _ _ _ _ hc.ne'] at h
  have e : m₁ * |Tz - T₁| = m₂ * |Tz - T₂| := by
    have h' := congrArg abs h
    rwa [abs_mul, abs_mul, abs_of_pos h₁, abs_of_pos h₂, abs_sub_comm T₁ Tz] at h'
  have p₁ : 0 < |Tz - T₁| := by
    rw [abs_pos]; intro h0
    have h0' : T₁ = Tz := by linarith
    rw [h0', sub_self, mul_zero] at h
    rcases mul_eq_zero.mp h.symm with h3 | h3
    · linarith
    · exact hT (by linarith)
  constructor
  · intro hm; by_contra! hc'; nlinarith [mul_lt_mul_of_pos_right hm p₁, mul_le_mul_of_nonneg_left hc' h₂.le]
  · intro hd; by_contra! hc'; nlinarith [mul_lt_mul_of_pos_left hd h₂, mul_le_mul_of_nonneg_right hc' p₁.le]

example := povzetek_mesanje 1 3 4200 60 20 30 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num [Bilanca, Q])

/-- Povzetek: taljenje mase m > 0 ledu (336 kJ/kg) vzame toliko kot segrevanje enake mase vode natanko za 80 °C.
trditev: FIZ-TEK-OS/toplotne-bilance#povzetek-taljenje
besedilo: »Taljenje ledu pri $0\,^\circ\mathrm{C}$: $Q_t = m_l q_t$, $q_t = 336\,\mathrm{kJ/kg}$, kar je toliko kot segrevanje enake mase vode za $80\,^\circ\mathrm{C}$.« -/
theorem povzetek_taljenje (m d : ℝ) (hm : 0 < m) : m * (336 * 1000) = Q m 4200 d ↔ d = 80 := by
  simp only [Q]
  constructor
  · intro h
    have h' : m * (d - 80) = 0 := by linarith
    rcases mul_eq_zero.mp h' with h0 | h0 <;> linarith
  · rintro rfl; ring

example := povzetek_taljenje 2 80 (by norm_num)

/-! ## Drugače -/

/-- Drugače, na sliki: masa krat ročica je na obeh straneh enaka; splošno je pri večji masi ročica krajša, pri enakih masah je opora na sredini.
trditev: FIZ-TEK-OS/toplotne-bilance#vzvod
besedilo: »$0{,}6 \cdot 10 = 0{,}2 \cdot 30$. Težja stran ima krajšo ročico, zato je opora bližje hladni vodi. Pri enakih masah je opora točno na sredini.« -/
theorem vzvod : (0.6 : ℝ) * 10 = 0.2 * 30 ∧
    (∀ m₁ m₂ r₁ r₂ : ℝ, 0 < m₂ → 0 < r₁ → m₁ * r₁ = m₂ * r₂ → m₂ < m₁ → r₁ < r₂) ∧
    ∀ m T₁ T₂ Tz : ℝ, 0 < m → (m * (T₁ - Tz) = m * (Tz - T₂) ↔ Tz = (T₁ + T₂) / 2) := by
  refine ⟨by norm_num, fun m₁ m₂ r₁ r₂ h₂ hr h hm => ?_, fun m T₁ T₂ Tz hm => ?_⟩
  · by_contra! hc; nlinarith [mul_lt_mul_of_pos_right hm hr, mul_le_mul_of_nonneg_left hc h₂.le]
  · rw [mul_right_inj' hm.ne']; constructor <;> intro h <;> linarith

example := vzvod.2.1 0.6 0.2 10 30 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
example := vzvod.2.2 1 60 20 40 (by norm_num)

/-- Bolj natančno: 0,05 kg ledu z −10 °C potrebuje do ničle 1050 J; 2100 je polovica 4200; toplota soka se razdeli na tri postavke.
trditev: FIZ-TEK-OS/toplotne-bilance#led-pod-niclo
besedilo: »Specifična toplota ledu je približno $2100\,\mathrm{J/(kg\,K)}$, polovica vodne. Za $0{,}05\,\mathrm{kg}$ ledu je to $0{,}05 \cdot 2100 \cdot 10\,\mathrm{J} = 1050\,\mathrm{J}$« -/
theorem led_pod_niclo : (2100 : ℝ) = 4200 / 2 ∧ Q 0.05 2100 (0 - (-10)) = 1050 ∧ (0 : ℝ) - (-10) = 10 := by norm_num [Q]

/-- Bolj natančno: voda odda do ničle 8400 J < 33 600 J, zato se stali natanko 0,025 kg od 0,1 kg ledu, in če bi privzeli, da se stali ves, bi
enačba dala temperaturo pod ničlo.
trditev: FIZ-TEK-OS/toplotne-bilance#ves-led-ne
besedilo: »Voda lahko do ničle odda $0{,}1 \cdot 4200 \cdot 20\,\mathrm{J} = 8400\,\mathrm{J}$, taljenje vsega ledu pa bi potrebovalo $33\,600\,\mathrm{J}$. Stali se le $8400 : 336\,000 = 0{,}025\,\mathrm{kg}$ ledu, končna temperatura je $0\,^\circ\mathrm{C}$.« -/
theorem ves_led_ne : Q 0.1 4200 (20 - 0) = 8400 ∧ (0.1 : ℝ) * 336000 = 33600 ∧ (8400 : ℝ) < 33600 ∧
    (∀ x : ℝ, x * 336000 = Q 0.1 4200 (20 - 0) ↔ x = 8400 / 336000) ∧ (8400 : ℝ) / 336000 = 0.025 ∧ (0.025 : ℝ) < 0.1 ∧
    ∀ Tz, BilancaLed 0.1 4200 20 0.1 336000 Tz → Tz < 0 := by
  refine ⟨by norm_num [Q], by norm_num, by norm_num, fun x => ?_, by norm_num, by norm_num, fun Tz h => ?_⟩
  · rw [eq_div_iff (by norm_num)]; norm_num [Q]
  · simp only [BilancaLed, Q] at h; linarith

example := ves_led_ne.2.2.2.2.2.2 (-30) (by norm_num [BilancaLed, Q])

/-! ## Preveri se -/

/-- Kviz 1: pri isti moči P (J na minuto) se led za 20 °C segreje v 0,5 min, voda za 40 °C v 2 min; led se segreva hitreje (40 proti
20 °C na minuto) in ima manjšo specifično toploto (natanko pol vodne).
trditev: FIZ-TEK-OS/toplotne-bilance#kviz1-led-hitreje
besedilo: »led se segreje za $20\,^\circ\mathrm{C}$ v pol minute, voda za $40\,^\circ\mathrm{C}$ v dveh minutah. Led se segreva hitreje, ker ima manjšo specifično toploto.« -/
theorem kviz1_led_hitreje (P m cl cv : ℝ) (hP : 0 < P) (hm : 0 < m) (hl : P * 0.5 = Q m cl 20) (hv : P * 2 = Q m cv 40) :
    (20 : ℝ) / 0.5 = 40 ∧ (40 : ℝ) / 2 = 20 ∧ cl = cv / 2 ∧ cl < cv := by
  simp only [Q] at hl hv
  have h : m * (cl - cv / 2) = 0 := by linarith
  have h2 : cl = cv / 2 := by
    rcases mul_eq_zero.mp h with h0 | h0
    · exact absurd h0 hm.ne'
    · linarith
  have h3 : 0 < cv := by
    by_contra! hc; nlinarith [mul_nonneg hm.le (neg_nonneg.mpr hc)]
  exact ⟨by norm_num, by norm_num, h2, by linarith⟩

example := kviz1_led_hitreje 84000 1 2100 4200 (by norm_num) (by norm_num) (by norm_num [Q]) (by norm_num [Q])

/-- Kviz 2, napačno: 52,5 je navadno povprečje, prava vrednost je 30, ker masi nista enaki.
trditev: FIZ-TEK-OS/toplotne-bilance#kviz2-povprecje
besedilo: »To je navadno povprečje. Masi nista enaki, zato vzemi uteženo povprečje.« -/
theorem kviz2_povprecje : ((15 : ℝ) + 90) / 2 = 52.5 ∧ (0.4 : ℝ) ≠ 0.1 ∧
    ((0.4 : ℝ) * 15 + 0.1 * 90) / (0.4 + 0.1) ≠ 52.5 := by norm_num

/-- Kviz 2, napačno: z zamenjanima temperaturama dobimo 75, kar ni 30.
trditev: FIZ-TEK-OS/toplotne-bilance#kviz2-zamenjani
besedilo: »Maso si pripisal napačni temperaturi: $0{,}4\,\mathrm{kg}$ ima $15\,^\circ\mathrm{C}$, ne $90\,^\circ\mathrm{C}$.« -/
theorem kviz2_zamenjani : ((0.4 : ℝ) * 90 + 0.1 * 15) / (0.4 + 0.1) = 75 ∧
    ((0.4 : ℝ) * 15 + 0.1 * 90) / (0.4 + 0.1) ≠ 75 := by norm_num

/-- Kviz 2: bilanca velja natanko pri 15/0,5 = 30 °C.
trditev: FIZ-TEK-OS/toplotne-bilance#kviz2
besedilo: »$T_z = \dfrac{0{,}4 \cdot 15 + 0{,}1 \cdot 90}{0{,}5} = \dfrac{15}{0{,}5} = 30\,^\circ\mathrm{C}$.« -/
theorem kviz2 (Tz : ℝ) : (Bilanca 0.1 4200 90 0.4 4200 15 Tz ↔ Tz = (0.4 * 15 + 0.1 * 90) / 0.5) ∧
    ((0.4 : ℝ) * 15 + 0.1 * 90) / 0.5 = 15 / 0.5 ∧ (15 : ℝ) / 0.5 = 30 := by
  rw [utezeno_povprecje _ _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num)]
  norm_num

/-- Kviz 3: pravilna enačba 0,2·c·70 = 10 500 da c = 750; Anina enačba (100 − 20) da približno 656, kar je napačno.
trditev: FIZ-TEK-OS/toplotne-bilance#kviz3
besedilo: »Vsako telo se spremeni od svoje začetne do končne temperature. Pravilno: $0{,}2 \cdot c \cdot 70 = 10\,500$, torej $c = 750\,\mathrm{J/(kg\,K)}$.« -/
theorem kviz3 (c : ℝ) : (Bilanca 0.2 c 100 0.25 4200 20 30 ↔ 0.2 * c * 70 = 10500) ∧ (0.2 * c * 70 = 10500 ↔ c = 750) ∧
    (Q 0.2 c (100 - 20) = Q 0.25 4200 (30 - 20) → |c - 656| < 0.5) := by
  refine ⟨?_, ?_, fun h => ?_⟩
  · simp only [Bilanca, Q]; constructor <;> intro h <;> linarith
  · constructor <;> intro h <;> linarith
  · simp only [Q] at h; rw [abs_lt]; constructor <;> linarith

example := (kviz3 656.25).2.2 (by norm_num [Q])

/-- Kviz 4: končne temperature (50 g in 25 g ledu, 50 g in 25 g vode v 0,2 kg soka s 30 °C) so 8, ≈ 17,8, 24 in ≈ 26,7 °C, zato je vrstni red naveden;
25 g ledu ohladi bolj kot dvakrat več vode.
trditev: FIZ-TEK-OS/toplotne-bilance#kviz4
besedilo: »Končne temperature so približno $8\,^\circ\mathrm{C}$; $17{,}8\,^\circ\mathrm{C}$; $24\,^\circ\mathrm{C}$ in $26{,}7\,^\circ\mathrm{C}$. Že $25\,\mathrm{g}$ ledu ohladi bolj kot dvakrat več vode, ker pri taljenju vzame veliko toplote.« -/
theorem kviz4 (A B C D : ℝ) (hA : BilancaLed 0.2 4200 30 0.05 336000 A) (hB : BilancaLed 0.2 4200 30 0.025 336000 B)
    (hC : Bilanca 0.2 4200 30 0.05 4200 0 C) (hD : Bilanca 0.2 4200 30 0.025 4200 0 D) :
    A = 8 ∧ |B - 17.8| < 0.05 ∧ C = 24 ∧ |D - 26.7| < 0.05 ∧ A < B ∧ B < C ∧ C < D := by
  simp only [BilancaLed, Bilanca, Q] at hA hB hC hD
  refine ⟨by linarith, ?_, by linarith, ?_, by linarith, by linarith, by linarith⟩ <;> rw [abs_lt] <;> constructor <;> linarith

example := kviz4 8 (160 / 9) 24 (80 / 3) (by norm_num [BilancaLed, Q]) (by norm_num [BilancaLed, Q])
  (by norm_num [Bilanca, Q]) (by norm_num [Bilanca, Q])

/-- Kviz 5, napačno: z zamenjanima razlikama dobimo približno 22,9, kar ni 17,5; pravi razliki sta 21 K in 24 K.
trditev: FIZ-TEK-OS/toplotne-bilance#kviz5-zamenjani
besedilo: »Razliki temperatur si zamenjal. Hladna voda se segreje za $21\,\mathrm{K}$, vroča se ohladi za $24\,\mathrm{K}$.« -/
theorem kviz5_zamenjani (m : ℝ) (h : 20 * 24 = m * 21) : |m - 22.9| < 0.05 ∧ m ≠ 17.5 ∧ (36 : ℝ) - 15 = 21 ∧
    (60 : ℝ) - 36 = 24 := by
  refine ⟨?_, fun h0 => ?_, by norm_num, by norm_num⟩
  · rw [abs_lt]; constructor <;> linarith
  · rw [h0] at h; norm_num at h

example := kviz5_zamenjani (160 / 7) (by norm_num)

/-- Kviz 5, napačno: z razliko 60 − 15 = 45 dobimo približno 9,3; prava razlika je 60 − 36 = 24.
trditev: FIZ-TEK-OS/toplotne-bilance#kviz5-razlika
besedilo: »Za vročo vodo si vzel $60 - 15$. Ohladi se le do končne temperature: $60 - 36 = 24\,\mathrm{K}$.« -/
theorem kviz5_razlika (m : ℝ) (h : 20 * (36 - 15) = m * (60 - 15)) : |m - 9.3| < 0.05 ∧ m ≠ 17.5 ∧ (60 : ℝ) - 36 = 24 := by
  refine ⟨?_, fun h0 => ?_, by norm_num⟩
  · rw [abs_lt]; constructor <;> linarith
  · rw [h0] at h; norm_num at h

example := kviz5_razlika (28 / 3) (by norm_num)

/-- Kviz 5: bilanca 20·21 = m·24 da m = 420 : 24 = 17,5.
trditev: FIZ-TEK-OS/toplotne-bilance#kviz5
besedilo: »Bilanca: $20 \cdot 21 = m \cdot 24$, zato $m = 420 : 24 = 17{,}5\,\mathrm{kg}$« -/
theorem kviz5 (m : ℝ) : (Bilanca m 4200 60 20 4200 15 36 ↔ 20 * 21 = m * 24) ∧ (20 * 21 = m * 24 ↔ m = 420 / 24) ∧
    (420 : ℝ) / 24 = 17.5 := by
  refine ⟨?_, ?_, by norm_num⟩
  · simp only [Bilanca, Q]; constructor <;> intro h <;> linarith
  · rw [eq_div_iff (by norm_num)]; constructor <;> intro h <;> linarith

end Evklid.Lekcije.FIZ_TEK_OS.ToplotneBilance
