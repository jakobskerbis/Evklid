/-
vir: content/lessons/UNI-ULBF-DPEDOL/kemijske-lastnosti-tal.md
sha256: 8676e874bdfc0c92b9415f8cfbb54fe06258442d86897f90a9a2434a61a923de
Model: [H⁺] je pozitivno realno število v mol/L, pH = −log₁₀[H⁺]. Količine izmenljivih kationov so realna števila v cmol(+)/kg (šteje naboj), mase v kg ali g, dolžine v m; enote so izpuščene
in povedane v docstringih. KIK tal (`Izvid.kik`) je vsota izmenljivih kationov, V (`Izvid.v`) delež bazičnih v odstotkih. Zakoni modela: naboj sestavin se sešteva (KIK zmesi), enačbe reakcij
ohranjajo atome in naboj, kalcij pri apnenju nadomesti kisle katione ob nespremenjeni KIK. Molske mase, gostote in KIK čistih snovi so podatki lekcije. »≈« so meje na pol enote zadnjega
zapisanega mesta (»okoli« na zapisano natančnost, povedano v docstringu).
Ni v Leanu: vrsta jakosti vezave kationov, vpliv pH na dostopnost hranil, razvrstitev tal po pH, preglednica KIK čistih snovi, meritev v CaCl₂, vloge organske snovi, razmerje C : N, naboj
glinenih mineralov, pufrska kapaciteta in dejanska potreba po apnu, poskusi, Mars, risba, opisna vprašanja, besedila nalog; definiciji KIK in V kot sami.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.UNI_ULBF_DPEDOL.KemijskeLastnostiTal

/-! ## Orodje -/

/-- pH = −log₁₀[H⁺]. -/
noncomputable def pH (h : ℝ) : ℝ := -Real.logb 10 h

/-- pomozno -/
theorem pH_iff {h : ℝ} (hh : 0 < h) (x : ℝ) : pH h = x ↔ h = (10 : ℝ) ^ (-x) := by
  unfold pH
  rw [neg_eq_iff_eq_neg, Real.logb_eq_iff_rpow_eq (by norm_num) (by norm_num) hh, eq_comm]

/-- pomozno -/
theorem dp (x : ℝ) : 0 < (10 : ℝ) ^ x := Real.rpow_pos_of_pos (by norm_num) x

/-- pomozno -/
theorem pH_pot (x : ℝ) : pH ((10 : ℝ) ^ (-x)) = x := (pH_iff (dp _) x).2 rfl

/-- Razmerje koncentracij iz razlike pH.
pomozno -/
theorem razm {h k : ℝ} (hh : 0 < h) (hk : 0 < k) : h / k = (10 : ℝ) ^ (pH k - pH h) := by
  have a := (pH_iff hh _).1 rfl
  have b := (pH_iff hk _).1 rfl
  rw [div_eq_iff hk.ne']
  nth_rw 2 [b]
  rw [← Real.rpow_add (by norm_num)]
  nth_rw 1 [a]
  congr 1; ring

/-- pomozno -/
theorem pH_faktor {h k r : ℝ} (hh : 0 < h) (hk : 0 < k) : h = (10 : ℝ) ^ r * k ↔ pH k - pH h = r := by
  rw [← div_eq_iff hk.ne', razm hh hk]
  exact (Real.strictMono_rpow_of_base_gt_one (by norm_num : (1 : ℝ) < 10)).injective.eq_iff

/-- Meji za 10^(p/q) iz celih potenc.
pomozno -/
theorem pot (l u : ℝ) (p : ℤ) (q : ℕ) (hq : 0 < q) (hu : 0 ≤ u) (h1 : l ^ q < (10 : ℝ) ^ p) (h2 : (10 : ℝ) ^ p < u ^ q) :
    l < (10 : ℝ) ^ ((p : ℝ) / q) ∧ (10 : ℝ) ^ ((p : ℝ) / q) < u := by
  have q0 : (q : ℝ) ≠ 0 := by exact_mod_cast hq.ne'
  have e : ((10 : ℝ) ^ ((p : ℝ) / q)) ^ q = (10 : ℝ) ^ p := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num), div_mul_cancel₀ _ q0, Real.rpow_intCast]
  exact ⟨lt_of_pow_lt_pow_left₀ q (dp _).le (e ▸ h1), lt_of_pow_lt_pow_left₀ q hu (e ▸ h2)⟩

/-- Izvid izmenljivih kationov v cmol(+)/kg; `kisli` je vsota H⁺ in Al³⁺. -/
structure Izvid where
  ca : ℝ
  mg : ℝ
  k : ℝ
  na : ℝ
  kisli : ℝ

/-- Vsota bazičnih kationov. -/
def Izvid.baz (s : Izvid) : ℝ := s.ca + s.mg + s.k + s.na
/-- KIK kot vsota vseh izmenljivih kationov. -/
def Izvid.kik (s : Izvid) : ℝ := s.baz + s.kisli
/-- Bazična nasičenost v odstotkih. -/
noncomputable def Izvid.v (s : Izvid) : ℝ := s.baz / s.kik * 100
/-- Evtrična tla: V > 50 %. -/
def Izvid.Evtricna (s : Izvid) : Prop := 50 < s.v
/-- Distrična tla: V < 50 %. -/
def Izvid.Districna (s : Izvid) : Prop := s.v < 50

/-- Elementi in naboj `q`. -/
inductive El | H | C | O | Ca | Al | q
  deriving DecidableEq

/-- Delec: seznam atomov s številom, naboj je postavka `q`. -/
abbrev Delec := List (El × ℤ)

/-- Skupno število atomov elementa (ali skupni naboj) na eni strani enačbe s koeficienti. -/
def skupaj (s : List (ℤ × Delec)) (e : El) : ℤ := (s.map fun p => p.1 * (p.2.map fun a => if a.1 = e then a.2 else 0).sum).sum

/-- CaCO₃ -/ def CaCO3 : Delec := [(.Ca, 1), (.C, 1), (.O, 3)]
/-- H⁺ -/ def Hp : Delec := [(.H, 1), (.q, 1)]
/-- Ca²⁺ -/ def Ca2 : Delec := [(.Ca, 1), (.q, 2)]
/-- CO₂ -/ def CO2 : Delec := [(.C, 1), (.O, 2)]
/-- H₂O -/ def H2O : Delec := [(.H, 2), (.O, 1)]
/-- Al³⁺ -/ def Al3 : Delec := [(.Al, 1), (.q, 3)]
/-- Al(OH)²⁺ -/ def AlOH : Delec := [(.Al, 1), (.O, 1), (.H, 1), (.q, 2)]

/-- Apnenje: koeficienti so do skupnega faktorja določeni, na 1 CaCO₃ prideta 2 H⁺ in nastane 1 Ca²⁺.
pomozno -/
theorem apno (x y z u v : ℤ) : (∀ e, skupaj [(x, CaCO3), (y, Hp)] e = skupaj [(z, Ca2), (u, CO2), (v, H2O)] e) ↔ y = 2 * x ∧ z = x ∧ u = x ∧ v = x := by
  constructor
  · intro h
    have h1 := h .H; have h2 := h .C; have h3 := h .Ca; have h4 := h .q
    simp [skupaj, CaCO3, Hp, Ca2, CO2, H2O] at h1 h2 h3 h4
    omega
  · rintro ⟨rfl, rfl, rfl, rfl⟩ e
    cases e <;> simp [skupaj, CaCO3, Hp, Ca2, CO2, H2O] <;> ring

/-! ## Razlaga -/

/-- Ena enota pH manj pomeni natanko desetkrat večjo koncentracijo H⁺.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#enota-ph
besedilo: »Ena enota manj pomeni desetkrat več $\mathrm{H^+}$.« -/
theorem enota_ph {h k : ℝ} (hh : 0 < h) (hk : 0 < k) : pH h = pH k - 1 ↔ h = 10 * k := by
  have := pH_faktor (r := 1) hh hk
  rw [Real.rpow_one] at this
  rw [this]; constructor <;> intro e <;> linarith
example := enota_ph (h := 10 ^ (-4 : ℤ)) (k := 10 ^ (-5 : ℤ)) (by norm_num) (by norm_num)

/-- Enačba nevtralizacije ohranja število atomov vsakega elementa in naboj.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#karbonat-kislina
besedilo: »Karbonati kislino nevtralizirajo: $\mathrm{CaCO_3 + 2H^+ \to Ca^{2+} + CO_2 + H_2O}$« -/
theorem karbonat_kislina : ∀ e, skupaj [(1, CaCO3), (2, Hp)] e = skupaj [(1, Ca2), (1, CO2), (1, H2O)] e := (apno 1 2 1 1 1).2 (by norm_num)

/-- Hitri preizkus: pH 5 proti pH 7.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#preizkus-ph
besedilo: »kolikokrat več $\mathrm{H^+}$ je v tleh s pH $5$ kot v tleh s pH $7$? *(Odgovor: $100$-krat.)*« -/
theorem preizkus_ph {h k : ℝ} (hh : 0 < h) (hk : 0 < k) (h5 : pH h = 5) (h7 : pH k = 7) : h = 100 * k := by
  have := (pH_faktor (r := 2) hh hk).2 (by rw [h5, h7]; norm_num)
  rw [this]; norm_num
example := preizkus_ph (dp (-5)) (dp (-7)) (pH_pot 5) (pH_pot 7)

/-- KIK zmesi: m kg tal vsebuje mg kg gline in mo kg organske snovi, ki prispevata naboja KIK_g·mg in KIK_OS·mo (drugi del ne prispeva; zato v lekciji »≈«). Skupni naboj na kilogram je
z masnima deležema utežena vsota.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#kik-iz-delezev
besedilo: »$$\mathrm{KIK} \approx w_\mathrm{g}\,\mathrm{KIK_g} + w_\mathrm{OS}\,\mathrm{KIK_{OS}}$$« -/
theorem kik_iz_delezev (m mg mo Kg Ko naboj : ℝ) (hm : 0 < m) (h : naboj = Kg * mg + Ko * mo) : naboj / m = mg / m * Kg + mo / m * Ko := by rw [h]; field_simp
example := kik_iz_delezev 100 25 5 30 200 1750 (by norm_num) (by norm_num)

/-- Približek KIK z deležema gline in organske snovi. -/
def kikT (wg Kg wo Ko : ℝ) : ℝ := wg * Kg + wo * Ko

/-- Premisli: peščena tla s 3 % humusa in ilovnata s 25 % kaolinita in 1 % humusa.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#pescena-ilovnata
besedilo: »Peščena tla: $0{,}03 \cdot 200 = 6$. Ilovnata: $0{,}25 \cdot 10 + 0{,}01 \cdot 200 = 4{,}5$. Peščena tla s humusom imajo večjo KIK, ker je humus na kilogram dvajsetkrat močnejši izmenjevalec od kaolinita.« -/
theorem pescena_ilovnata : kikT 0 10 0.03 200 = 6 ∧ kikT 0.25 10 0.01 200 = 4.5 ∧ kikT 0.25 10 0.01 200 < kikT 0 10 0.03 200 ∧ (200 : ℝ) = 20 * 10 := by norm_num [kikT]

/-- Hitri preizkus: KIK 20, bazičnih kationov 5.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#preizkus-v
besedilo: »tla imajo KIK $20\,\text{cmol(+)/kg}$ in $5\,\text{cmol(+)/kg}$ bazičnih kationov. Kolikšna je $V$? *(Odgovor: $25\,\%$.)*« -/
theorem preizkus_v (s : Izvid) (h : s.kik = 20) (hb : s.baz = 5) : s.v = 25 := by unfold Izvid.v; rw [h, hb]; norm_num
example := preizkus_v ⟨3, 1, 0.5, 0.5, 15⟩ (by norm_num [Izvid.kik, Izvid.baz]) (by norm_num [Izvid.baz])

/-- Faktor 1,724 iz predpostavke, da je 58 % organske snovi ogljik: w_C = 0,58·w_OS da w_OS = w_C/0,58 in 1/0,58 ≈ 1,724; razlika obeh računov je manjša od 0,0002·w_C.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#faktor-ogljika
besedilo: »$$w_\mathrm{OS} \approx 1{,}724 \cdot w_{C_\mathrm{org}}$$« -/
theorem faktor_ogljika (wo wc : ℝ) (h0 : 0 < wc) (h : wc = 0.58 * wo) : wo = wc / 0.58 ∧ |(1 / 0.58 : ℝ) - 1.724| < 0.0005 ∧ |wo - 1.724 * wc| < 0.0002 * wc := by
  refine ⟨by rw [h]; ring, by rw [abs_lt]; norm_num, ?_⟩
  rw [show wo = 50 / 29 * wc by rw [h]; ring, abs_lt]; constructor <;> linarith
example := faktor_ogljika 0.05 0.029 (by norm_num) (by norm_num)

/-- Hitri preizkus: 2,9 % organskega ogljika.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#preizkus-ogljik
besedilo: »laboratorij izmeri $2{,}9\,\%$ organskega ogljika. Koliko je organske snovi? *(Odgovor: okoli $5\,\%$.)*« -/
theorem preizkus_ogljik : |1.724 * 2.9 - 5| < (0.05 : ℝ) := by rw [abs_lt]; norm_num

/-! ## Rešeni primeri -/

/-- Koncentracija iz pH in razmerje koncentracij iz razlike pH.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#primer1-obrazca
besedilo: »$[\mathrm{H^+}] = 10^{-\mathrm{pH}}$, razmerje $= 10^{\,\mathrm{pH_{Mars}} - \mathrm{pH_{gozd}}}$« -/
theorem primer1_obrazca {g m : ℝ} (hg : 0 < g) (hm : 0 < m) : g = (10 : ℝ) ^ (-pH g) ∧ g / m = (10 : ℝ) ^ (pH m - pH g) := ⟨(pH_iff hg _).1 rfl, razm hg hm⟩
example := primer1_obrazca (g := 0.001) (m := 0.0001) (by norm_num) (by norm_num)

/-- Primer 1, korak 1: gozdna tla s pH 4,2.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#primer1-gozd
besedilo: »Gozd: $[\mathrm{H^+}] = 10^{-4{,}2}\,\mathrm{mol/L} \approx 6{,}3 \cdot 10^{-5}\,\mathrm{mol/L}$.« -/
theorem primer1_gozd {g : ℝ} (hg : 0 < g) (h : pH g = 4.2) : g = (10 : ℝ) ^ (-4.2 : ℝ) ∧ |g - 6.3 * 10 ^ (-5 : ℤ)| < 0.05 * 10 ^ (-5 : ℤ) := by
  have e := (pH_iff hg _).1 h
  have k := pot (6.25 * 10 ^ (-5 : ℤ)) (6.35 * 10 ^ (-5 : ℤ)) (-21) 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [show (((-21 : ℤ) : ℝ) / ((5 : ℕ) : ℝ)) = -4.2 by norm_num] at k
  refine ⟨e, ?_⟩
  rw [e, abs_lt]; constructor <;> linarith [k.1, k.2]
example := primer1_gozd (dp (-4.2)) (pH_pot 4.2)

/-- Primer 1, korak 2: Mars s pH 7,7.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#primer1-mars
besedilo: »Mars: $[\mathrm{H^+}] = 10^{-7{,}7}\,\mathrm{mol/L} \approx 2{,}0 \cdot 10^{-8}\,\mathrm{mol/L}$.« -/
theorem primer1_mars {m : ℝ} (hm : 0 < m) (h : pH m = 7.7) : m = (10 : ℝ) ^ (-7.7 : ℝ) ∧ |m - 2.0 * 10 ^ (-8 : ℤ)| < 0.05 * 10 ^ (-8 : ℤ) := by
  have e := (pH_iff hm _).1 h
  have k := pot (1.95 * 10 ^ (-8 : ℤ)) (2.05 * 10 ^ (-8 : ℤ)) (-77) 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [show (((-77 : ℤ) : ℝ) / ((10 : ℕ) : ℝ)) = -7.7 by norm_num] at k
  refine ⟨e, ?_⟩
  rw [e, abs_lt]; constructor <;> linarith [k.1, k.2]
example := primer1_mars (dp (-7.7)) (pH_pot 7.7)

/-- Primer 1, korak 3.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#primer1-razmerje
besedilo: »Razlika pH je $7{,}7 - 4{,}2 = 3{,}5$, zato je razmerje $10^{3{,}5} \approx 3162$.« -/
theorem primer1_razmerje {g m : ℝ} (hg : 0 < g) (hm : 0 < m) (h1 : pH g = 4.2) (h2 : pH m = 7.7) :
    pH m - pH g = 3.5 ∧ g / m = (10 : ℝ) ^ (3.5 : ℝ) ∧ |g / m - 3162| < 0.5 := by
  have a : pH m - pH g = 3.5 := by rw [h1, h2]; norm_num
  have e := razm hg hm
  rw [a] at e
  have k := pot 3161.5 3162.5 7 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [show (((7 : ℤ) : ℝ) / ((2 : ℕ) : ℝ)) = 3.5 by norm_num] at k
  refine ⟨a, e, ?_⟩
  rw [e, abs_lt]; constructor <;> linarith [k.1, k.2]
example := primer1_razmerje (dp (-4.2)) (dp (-7.7)) (pH_pot 4.2) (pH_pot 7.7)

/-- Primer 1, odgovor (»okoli 3000« na eno veljavno mesto).
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#primer1-odgovor
besedilo: »v gozdnih tleh je okoli $3000$-krat več $\mathrm{H^+}$, čeprav se pH razlikuje le za $3{,}5$ enote.« -/
theorem primer1_odgovor {g m : ℝ} (hg : 0 < g) (hm : 0 < m) (h1 : pH g = 4.2) (h2 : pH m = 7.7) : |g / m - 3000| < 500 ∧ pH m - pH g = 3.5 := by
  obtain ⟨a, -, b⟩ := primer1_razmerje hg hm h1 h2
  rw [abs_lt] at b ⊢
  exact ⟨by constructor <;> linarith [b.1, b.2], a⟩
example := primer1_odgovor (dp (-4.2)) (dp (-7.7)) (pH_pot 4.2) (pH_pot 7.7)

/-- Izvid rjavih tal. -/
noncomputable def rjava : Izvid := ⟨9.0, 2.0, 0.5, 0.1, 3.4⟩

/-- Primer 2, korak 1.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#primer2-bazicni
besedilo: »Bazični kationi: $9{,}0 + 2{,}0 + 0{,}5 + 0{,}1 = 11{,}6$ (v $\text{cmol(+)/kg}$).« -/
theorem primer2_bazicni : rjava.baz = 9.0 + 2.0 + 0.5 + 0.1 ∧ rjava.baz = 11.6 := by norm_num [rjava, Izvid.baz]

/-- Primer 2, korak 2: KIK šteje tudi H⁺ in Al³⁺, brez njiju bi bila premajhna.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#primer2-kik
besedilo: »KIK: $11{,}6 + 3{,}4 = 15{,}0$; tu šteje tudi kisli del.« -/
theorem primer2_kik : rjava.kik = 11.6 + 3.4 ∧ rjava.kik = 15.0 ∧ rjava.baz < rjava.kik := by norm_num [rjava, Izvid.baz, Izvid.kik]

/-- Primer 2, korak 3.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#primer2-v
besedilo: »$V = \dfrac{11{,}6}{15{,}0} \cdot 100\,\% \approx 77{,}3\,\%$.« -/
theorem primer2_v : rjava.v = 11.6 / 15.0 * 100 ∧ |rjava.v - 77.3| < 0.05 := by
  have e : rjava.v = 11.6 / 15.0 * 100 := by unfold Izvid.v; rw [primer2_kik.2.1, primer2_bazicni.2]
  exact ⟨e, by rw [e, abs_lt]; norm_num⟩

/-- Primer 2, odgovor.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#primer2-odgovor
besedilo: »KIK je $15{,}0\,\text{cmol(+)/kg}$, bazična nasičenost okoli $77\,\%$; tla so evtrična.« -/
theorem primer2_odgovor : rjava.kik = 15.0 ∧ |rjava.v - 77| < 0.5 ∧ rjava.Evtricna := by
  refine ⟨primer2_kik.2.1, ?_, ?_⟩
  · rw [primer2_v.1, abs_lt]; norm_num
  · unfold Izvid.Evtricna; rw [primer2_v.1]; norm_num

/-- Primer 3: zmes mr kg regolita in mo kg organske snovi; prispevka naboja se seštevata, w je masni delež organske snovi v zmesi.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#primer3-obrazec
besedilo: »$\mathrm{KIK} = (1 - w)\,\mathrm{KIK_{reg}} + w\,\mathrm{KIK_{OS}}$« -/
theorem primer3_obrazec (mr mo Kr Ko w : ℝ) (h : 0 < mr + mo) (hw : w = mo / (mr + mo)) : (Kr * mr + Ko * mo) / (mr + mo) = (1 - w) * Kr + w * Ko := by
  rw [hw]; field_simp; ring
example := primer3_obrazec 95 5 5 200 0.05 (by norm_num) (by norm_num)

/-- Primer 3, korak 1: w je iskani delež natanko tedaj, ko izpolnjuje enačbo zmesi za KIK 15.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#primer3-vstavimo
besedilo: »Vstavimo: $15 = 5(1 - w) + 200\,w$.« -/
theorem primer3_vstavimo (mr mo w : ℝ) (h : 0 < mr + mo) (hw : w = mo / (mr + mo)) : (5 * mr + 200 * mo) / (mr + mo) = 15 ↔ 15 = 5 * (1 - w) + 200 * w := by
  rw [primer3_obrazec mr mo 5 200 w h hw]; constructor <;> intro k <;> linarith
example := primer3_vstavimo 95 5 0.05 (by norm_num) (by norm_num)

/-- Primer 3, korak 2.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#primer3-uredimo
besedilo: »Uredimo: $15 = 5 + 195\,w$, zato $195\,w = 10$.« -/
theorem primer3_uredimo (w : ℝ) : (15 = 5 * (1 - w) + 200 * w ↔ 15 = 5 + 195 * w) ∧ (15 = 5 + 195 * w ↔ 195 * w = 10) := by
  constructor <;> constructor <;> intro h <;> linarith

/-- Primer 3, korak 3: edina rešitev in njen približek (tudi v odstotkih).
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#primer3-delez
besedilo: »$w = \dfrac{10}{195} \approx 0{,}051$, torej okoli $5{,}1\,\%$.« -/
theorem primer3_delez (w : ℝ) (h : 15 = 5 * (1 - w) + 200 * w) : w = 10 / 195 ∧ |w - 0.051| < 0.0005 ∧ |w * 100 - 5.1| < 0.05 := by
  have e : w = 10 / 195 := by linarith
  exact ⟨e, by rw [e, abs_lt]; norm_num, by rw [e, abs_lt]; norm_num⟩
example := primer3_delez (10 / 195) (by norm_num)

/-- Primer 3, kontrola z zaokroženima deležema.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#primer3-kontrola
besedilo: »$0{,}9487 \cdot 5 + 0{,}0513 \cdot 200 \approx 15{,}0$.« -/
theorem primer3_kontrola : |0.9487 * 5 + 0.0513 * 200 - 15.0| < (0.05 : ℝ) ∧ |10 / 195 - 0.0513| < (0.00005 : ℝ) ∧ (1 - 0.0513 : ℝ) = 0.9487 := by
  refine ⟨?_, ?_, ?_⟩ <;> norm_num [abs_lt]

/-- Primer 4, obrazci: ion Ca²⁺ ima naboj 2, zato je naboja dvakrat toliko kot ionov; masa Ca na kilogram in masa tal sledita iz definicij molske mase (M = m/n) in gostote (ρ = m_tal/V, V = A·h),
vse skupaj da maso kalcija v plasti.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#primer4-obrazci
besedilo: »$n_\mathrm{Ca} = \dfrac{n(+)}{2}$, $m_\mathrm{Ca} = n_\mathrm{Ca} \cdot M$, $m_\mathrm{tal} = A \cdot h \cdot \rho$« -/
theorem primer4_obrazci (np n m M A h ρ V mt : ℝ) (hn : 0 < n) (hV : 0 < V) (e : np = skupaj [(1, Ca2)] .q * n) (hM : M = m / n) (hA : V = A * h) (hρ : ρ = mt / V) :
    n = np / 2 ∧ m = n * M ∧ mt = A * h * ρ ∧ mt * m = A * h * ρ * (np / 2 * M) := by
  have q : skupaj [(1, Ca2)] .q = 2 := by decide
  rw [q] at e; push_cast at e
  have a1 : n = np / 2 := by linarith
  have a2 : m = n * M := by rw [hM]; field_simp
  have a3 : mt = A * h * ρ := by rw [hρ, ← hA]; field_simp
  exact ⟨a1, a2, a3, by rw [← a3, a2, ← a1]⟩
example := primer4_obrazci 0.08 0.04 1.6032 40.08 10000 0.2 1300 2000 2600000 (by norm_num) (by norm_num) (by norm_num [skupaj, Ca2]) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 4, korak 1: n cmol Ca²⁺ na kg nosi 2n cmol(+); 1 cmol = 0,01 mol.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#primer4-mnozina
besedilo: »$\mathrm{Ca^{2+}}$ nosi dva naboja: $8\,\text{cmol(+)/kg}$ je $4\,\mathrm{cmol/kg} = 0{,}04\,\mathrm{mol/kg}$.« -/
theorem primer4_mnozina (n : ℝ) (h : skupaj [(1, Ca2)] .q * n = 8) : skupaj [(1, Ca2)] .q = 2 ∧ n = 4 ∧ n * 0.01 = 0.04 := by
  have k : skupaj [(1, Ca2)] .q = 2 := by decide
  rw [k] at h; push_cast at h
  have : n = 4 := by linarith
  exact ⟨k, this, by rw [this]; norm_num⟩
example := primer4_mnozina 4 (by norm_num [skupaj, Ca2])

/-- Primer 4, korak 2 (g/kg).
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#primer4-masa-na-kg
besedilo: »Masa na kilogram tal: $0{,}04 \cdot 40{,}08 \approx 1{,}603$, torej $1{,}603\,\mathrm{g/kg}$.« -/
theorem primer4_masa_na_kg : (0.04 * 40.08 : ℝ) = 1.6032 ∧ |0.04 * 40.08 - 1.603| < (0.0005 : ℝ) := by norm_num [abs_lt]

/-- Primer 4, korak 3: 1 ha = 100 m · 100 m, 1,3 g/cm³ = 1300 kg/m³.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#primer4-ornica
besedilo: »Masa ornice: $10\,000\,\mathrm{m^2} \cdot 0{,}2\,\mathrm{m} \cdot 1300\,\mathrm{kg/m^3} = 2\,600\,000\,\mathrm{kg}$.« -/
theorem primer4_ornica : (100 * 100 : ℝ) = 10000 ∧ (1.3 * (10 ^ (-3 : ℤ) / (10 ^ (-2 : ℤ)) ^ 3) : ℝ) = 1300 ∧ (10000 * 0.2 * 1300 : ℝ) = 2600000 := by norm_num

/-- Primer 4, izid: masa Ca v ornici na hektar iz množine naboja 8 cmol(+)/kg, v g, kg in t.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#primer4-izid
besedilo: »$2\,600\,000\,\mathrm{kg} \cdot 1{,}603\,\mathrm{g/kg} \approx 4\,168\,000\,\mathrm{g}$, kar je okoli $4170\,\mathrm{kg}$ ali $4{,}2\,\mathrm{t}$ kalcija na hektar.« -/
theorem primer4_izid (n mCa : ℝ) (h : skupaj [(1, Ca2)] .q * n = 8) (hm : mCa = 2600000 * (n * 0.01 * 40.08)) :
    |2600000 * 1.603 - 4168000| < (500 : ℝ) ∧ |mCa - 4168000| < 500 ∧ |mCa / 1000 - 4170| < 5 ∧ |mCa / 10 ^ 6 - 4.2| < 0.05 := by
  rw [hm, (primer4_mnozina n h).2.1]; norm_num [abs_lt]
example := primer4_izid 4 (2600000 * (4 * 0.01 * 40.08)) (by norm_num [skupaj, Ca2]) rfl

/-! ## Pogoste napake in povzetek -/

/-- pH ni linearna: eno enoto manj je desetkrat, dve enoti manj stokrat več H⁺.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#napaka-linearno
besedilo: »V resnici je $\mathrm{H^+}$ desetkrat več, pri razliki dveh enot pa stokrat.« -/
theorem napaka_linearno {h k : ℝ} (hh : 0 < h) (hk : 0 < k) : (pH h = 4 → pH k = 5 → h = 10 * k) ∧ (pH k - pH h = 2 → h = 100 * k) := by
  refine ⟨fun a b => (enota_ph hh hk).1 (by rw [a, b]; norm_num), fun a => ?_⟩
  rw [(pH_faktor hh hk).2 a]; norm_num
example := (napaka_linearno (dp (-4)) (dp (-5))).1 (pH_pot 4) (pH_pot 5)
example := (napaka_linearno (dp (-3)) (dp (-5))).2 (by rw [pH_pot 3, pH_pot 5]; norm_num)

/-- Ioni namesto nabojev: iz 8 cmol(+)/kg brez deljenja z 2 dobiš 0,08 mol/kg, dvakrat preveč; pri dvovalentnem ionu deliš z 2, pri Al³⁺ s 3.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#napaka-ioni
besedilo: »Iz $8\,\text{cmol(+)/kg}$ $\mathrm{Ca^{2+}}$ izračunaš $0{,}08\,\mathrm{mol/kg}$ Ca in dobiš dvakrat preveč kalcija. Popravek: pri dvovalentnem ionu deli z $2$, pri $\mathrm{Al^{3+}}$ s $3$.« -/
theorem napaka_ioni (n a np : ℝ) (h : skupaj [(1, Ca2)] .q * n = 8) (ha : skupaj [(1, Al3)] .q * a = np) :
    (8 * 0.01 : ℝ) = 0.08 ∧ 8 * 0.01 = 2 * (n * 0.01) ∧ n = 8 / 2 ∧ a = np / 3 := by
  have k : skupaj [(1, Al3)] .q = 3 := by decide
  rw [k] at ha; push_cast at ha
  rw [(primer4_mnozina n h).2.1]
  exact ⟨by norm_num, by norm_num, by norm_num, by rw [← ha]; ring⟩
example := napaka_ioni 4 2 6 (by norm_num [skupaj, Ca2]) (by norm_num [skupaj, Al3])

/-- Organski ogljik ni organska snov: ogljik je 58 % organske snovi, zato je organske snovi več, za faktor 1,724 na tri decimalke.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#napaka-ogljik
besedilo: »Ogljik je le okoli $58\,\%$ organske snovi. Popravek: $C_\mathrm{org}$ pomnoži z $1{,}724$.« -/
theorem napaka_ogljik (wo wc : ℝ) (h0 : 0 < wc) (h : wc = 0.58 * wo) : wc < wo ∧ |wo / wc - 1.724| < 0.0005 := by
  have e : wo / wc = 1 / 0.58 := by
    have : 0 < wo := by linarith
    rw [h]; field_simp
  refine ⟨by linarith, ?_⟩
  rw [e, abs_lt]; norm_num
example := napaka_ogljik 0.05 0.029 (by norm_num) (by norm_num)

/-- Povzetek: definicija pH in desetkratna razlika na enoto (v obe smeri).
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#povzetek-ph
besedilo: »pH $= -\log[\mathrm{H^+}]$; ena enota pomeni desetkratno razliko« -/
theorem povzetek_ph {h : ℝ} (hh : 0 < h) : pH h = -Real.logb 10 h ∧ pH (10 * h) = pH h - 1 ∧ pH (h / 10) = pH h + 1 := by
  refine ⟨rfl, (enota_ph (by positivity) hh).2 rfl, ?_⟩
  have := (enota_ph hh (k := h / 10) (by positivity)).2 (by ring)
  linarith
example := povzetek_ph (h := 0.001) (by norm_num)

/-- Povzetek: tla so evtrična natanko tedaj, ko je bazičnih kationov več kot kislih, distrična, ko jih je manj; pri natanko 50 % lekcija oznake ne določi.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#povzetek-evtricna
besedilo: »Bazična nasičenost $V$ je delež Ca, Mg, K in Na v KIK; nad $50\,\%$ so tla evtrična, pod to mejo distrična« -/
theorem povzetek_evtricna (s : Izvid) (h : 0 < s.kik) : s.v = (s.ca + s.mg + s.k + s.na) / s.kik * 100 ∧ (s.Evtricna ↔ s.kisli < s.baz) ∧ (s.Districna ↔ s.baz < s.kisli) := by
  have e : s.kik = s.baz + s.kisli := rfl
  refine ⟨rfl, ?_, ?_⟩
  · unfold Izvid.Evtricna Izvid.v; rw [div_mul_eq_mul_div, lt_div_iff₀ h]; constructor <;> intro k <;> linarith
  · unfold Izvid.Districna Izvid.v; rw [div_mul_eq_mul_div, div_lt_iff₀ h]; constructor <;> intro k <;> linarith
example := povzetek_evtricna rjava (by rw [primer2_kik.2.1]; norm_num)

/-! ## Naloga 1 -/

/-- Izvid kislih gozdnih tal. -/
noncomputable def gozdna : Izvid := ⟨1.8, 0.6, 0.3, 0.1, 9.2⟩

/-- Naloga 1, korak 1.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#naloga1-bazicni
besedilo: »Bazični kationi: $1{,}8 + 0{,}6 + 0{,}3 + 0{,}1 = 2{,}8$ (v $\text{cmol(+)/kg}$).« -/
theorem naloga1_bazicni : gozdna.baz = 1.8 + 0.6 + 0.3 + 0.1 ∧ gozdna.baz = 2.8 := by norm_num [gozdna, Izvid.baz]

/-- Naloga 1, korak 2.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#naloga1-kik
besedilo: »KIK: $2{,}8 + 9{,}2 = 12{,}0$.« -/
theorem naloga1_kik : gozdna.kik = 2.8 + 9.2 ∧ gozdna.kik = 12.0 := by norm_num [gozdna, Izvid.baz, Izvid.kik]

/-- Naloga 1, korak 3.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#naloga1-v
besedilo: »$V = \dfrac{2{,}8}{12{,}0} \cdot 100\,\% \approx 23{,}3\,\%$, kar je manj kot $50\,\%$: tla so distrična.« -/
theorem naloga1_v : gozdna.v = 2.8 / 12.0 * 100 ∧ |gozdna.v - 23.3| < 0.05 ∧ gozdna.v < 50 ∧ gozdna.Districna := by
  have e : gozdna.v = 2.8 / 12.0 * 100 := by unfold Izvid.v; rw [naloga1_kik.2, naloga1_bazicni.2]
  unfold Izvid.Districna; rw [e]; norm_num [abs_lt]

/-- Apnenje: kalcij nadomesti s cmol(+)/kg kislih kationov, KIK ostane enaka. -/
def apnenje (z : Izvid) (s : ℝ) : Izvid := { z with ca := z.ca + s, kisli := z.kisli - s }

/-- pomozno -/
theorem apnenje_v (s : ℝ) : (apnenje gozdna s).kik = 12.0 ∧ (apnenje gozdna s).baz = 2.8 + s ∧ (apnenje gozdna s).v = (2.8 + s) / 12.0 * 100 := by
  have a : (apnenje gozdna s).kik = 12.0 := by simp only [apnenje, gozdna, Izvid.kik, Izvid.baz]; norm_num; ring
  have b : (apnenje gozdna s).baz = 2.8 + s := by simp only [apnenje, gozdna, Izvid.baz]; norm_num; ring
  exact ⟨a, b, by unfold Izvid.v; rw [a, b]⟩

/-- Naloga 1, korak 4: po apnenju je V = 60 % natanko tedaj, ko je bazičnih kationov 7,2.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#naloga1-cilj
besedilo: »Pri $V = 60\,\%$ mora biti bazičnih kationov $0{,}60 \cdot 12{,}0 = 7{,}2$.« -/
theorem naloga1_cilj (s : ℝ) : ((apnenje gozdna s).v = 60 ↔ (apnenje gozdna s).baz = 0.60 * 12.0) ∧ (0.60 * 12.0 : ℝ) = 7.2 := by
  rw [(apnenje_v s).2.2, (apnenje_v s).2.1]
  refine ⟨?_, by norm_num⟩
  constructor <;> intro h <;> linarith

/-- Naloga 1, korak 5: nadomestiti je treba natanko 4,4 cmol(+)/kg = 0,044 mol(+)/kg.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#naloga1-nadomesti
besedilo: »Kalcij mora nadomestiti $7{,}2 - 2{,}8 = 4{,}4$, torej $4{,}4\,\text{cmol(+)/kg} = 0{,}044\,\mathrm{mol(+)/kg}$.« -/
theorem naloga1_nadomesti (s : ℝ) : ((apnenje gozdna s).v = 60 ↔ s = 7.2 - 2.8) ∧ (7.2 - 2.8 : ℝ) = 4.4 ∧ (4.4 * 0.01 : ℝ) = 0.044 := by
  rw [(apnenje_v s).2.2]
  refine ⟨?_, by norm_num, by norm_num⟩
  constructor <;> intro h <;> linarith

/-- Naloga 1, korak 6: iz ohranitve atomov in naboja na x CaCO₃ prideta natanko 2x H⁺ in x Ca²⁺ z nabojem 2; za 0,044 mol(+) je treba 0,022 mol CaCO₃.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#naloga1-caco3
besedilo: »En mol $\mathrm{CaCO_3}$ nevtralizira dva mola $\mathrm{H^+}$ in da en $\mathrm{Ca^{2+}}$ z dvema nabojema: $\dfrac{0{,}044}{2} = 0{,}022$, torej $0{,}022\,\mathrm{mol}$ $\mathrm{CaCO_3}$ na kilogram tal.« -/
theorem naloga1_caco3 (x y z u v : ℤ) (h : ∀ e, skupaj [(x, CaCO3), (y, Hp)] e = skupaj [(z, Ca2), (u, CO2), (v, H2O)] e) :
    y = 2 * x ∧ z = x ∧ skupaj [(1, Ca2)] .q = 2 ∧ ∀ n : ℝ, skupaj [(1, Ca2)] .q * n = 0.044 ↔ n = 0.044 / 2 ∧ n = 0.022 := by
  obtain ⟨a, b, -, -⟩ := (apno x y z u v).1 h
  have k : skupaj [(1, Ca2)] .q = 2 := by decide
  refine ⟨a, b, k, fun n => ?_⟩
  rw [k]; push_cast
  constructor
  · intro h; constructor <;> linarith
  · intro h; linarith [h.2]
example := naloga1_caco3 1 2 1 1 1 karbonat_kislina

/-- Naloga 1, korak 7 (g/kg).
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#naloga1-apno-na-kg
besedilo: »Masa apna na kilogram tal: $0{,}022 \cdot 100{,}09 \approx 2{,}202$, torej $2{,}202\,\mathrm{g/kg}$.« -/
theorem naloga1_apno_na_kg : |0.022 * 100.09 - 2.202| < (0.0005 : ℝ) := by norm_num [abs_lt]

/-- Naloga 1, korak 8: 1,1 g/cm³ = 1100 kg/m³.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#naloga1-plast
besedilo: »Masa plasti na hektar: $10\,000\,\mathrm{m^2} \cdot 0{,}2\,\mathrm{m} \cdot 1100\,\mathrm{kg/m^3} = 2\,200\,000\,\mathrm{kg}$.« -/
theorem naloga1_plast : (1.1 * (10 ^ (-3 : ℤ) / (10 ^ (-2 : ℤ)) ^ 3) : ℝ) = 1100 ∧ (10000 * 0.2 * 1100 : ℝ) = 2200000 := by norm_num

/-- Naloga 1, korak 9, z zaokroženo in s točno maso na kilogram; 1 t = 10⁶ g.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#naloga1-masa-apna
besedilo: »Masa apna: $2\,200\,000 \cdot 2{,}202 \approx 4\,844\,000$, torej $4\,844\,000\,\mathrm{g} \approx 4{,}8\,\mathrm{t}$.« -/
theorem naloga1_masa_apna : |2200000 * 2.202 - 4844000| < (500 : ℝ) ∧ |2200000 * (0.022 * 100.09) - 4844000| < (500 : ℝ) ∧ |4844000 / 10 ^ 6 - 4.8| < (0.05 : ℝ) := by
  refine ⟨?_, ?_, ?_⟩ <;> norm_num [abs_lt]

/-- Naloga 1, odgovor: najmanjša masa CaCO₃ (v t na hektar), s katero V doseže vsaj 60 %; a mol CaCO₃ na kg nadomesti 2a mol(+) = 200a cmol(+) kislih kationov.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#naloga1-odgovor
besedilo: »KIK je $12{,}0\,\text{cmol(+)/kg}$, $V \approx 23\,\%$, tla so distrična; nadomestiti je treba $4{,}4\,\text{cmol(+)/kg}$, za kar je potrebnih najmanj okoli $4{,}8\,\mathrm{t}$ $\mathrm{CaCO_3}$ na hektar« -/
theorem naloga1_odgovor : gozdna.kik = 12.0 ∧ |gozdna.v - 23| < 0.5 ∧ gozdna.Districna ∧ (∀ s, 60 ≤ (apnenje gozdna s).v ↔ 4.4 ≤ s) ∧
    ∃ m, IsLeast {m | ∃ a, 0 ≤ a ∧ 60 ≤ (apnenje gozdna (200 * a)).v ∧ m = 2200000 * (a * 100.09) / 10 ^ 6} m ∧ |m - 4.8| < 0.05 := by
  have k : ∀ s, 60 ≤ (apnenje gozdna s).v ↔ 4.4 ≤ s := fun s => by rw [(apnenje_v s).2.2]; constructor <;> intro h <;> linarith
  refine ⟨naloga1_kik.2, by rw [naloga1_v.1]; norm_num [abs_lt], naloga1_v.2.2.2, k, 2200000 * (0.022 * 100.09) / 10 ^ 6, ⟨⟨0.022, by norm_num, (k _).2 (by norm_num), rfl⟩, ?_⟩, by norm_num [abs_lt]⟩
  rintro m ⟨a, -, h, rfl⟩
  have := (k _).1 h
  linarith

/-! ## Naloga 2 -/

/-- Naloga 2, korak 1.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#naloga2-organska
besedilo: »Organska snov: $1{,}724 \cdot 2{,}32 \approx 4{,}0$, torej $w_\mathrm{OS} \approx 4{,}0\,\% = 0{,}040$.« -/
theorem naloga2_organska : |1.724 * 2.32 - 4.0| < (0.05 : ℝ) ∧ (4.0 / 100 : ℝ) = 0.040 := by norm_num [abs_lt]

/-- Naloga 2, korak 2: 18 % gline s KIK 30.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#naloga2-glina
besedilo: »Prispevek gline: $0{,}18 \cdot 30 = 5{,}4$ (v $\text{cmol(+)/kg}$).« -/
theorem naloga2_glina : kikT 0.18 30 0 200 = 0.18 * 30 ∧ kikT 0.18 30 0 200 = 5.4 := by norm_num [kikT]

/-- Naloga 2, korak 3: 4,0 % organske snovi s KIK 200; z nezaokroženim deležem 1,724·2,32 % je prispevek prav tako 8,0.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#naloga2-prispevek
besedilo: »Prispevek organske snovi: $0{,}040 \cdot 200 = 8{,}0$.« -/
theorem naloga2_prispevek : kikT 0 30 0.040 200 = 0.040 * 200 ∧ kikT 0 30 0.040 200 = 8.0 ∧ |kikT 0 30 (1.724 * 2.32 / 100) 200 - 8.0| < 0.05 := by norm_num [kikT, abs_lt]

/-- Naloga 2, korak 4.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#naloga2-kik
besedilo: »KIK: $5{,}4 + 8{,}0 = 13{,}4$.« -/
theorem naloga2_kik : kikT 0.18 30 0.040 200 = 5.4 + 8.0 ∧ kikT 0.18 30 0.040 200 = 13.4 := by norm_num [kikT]

/-- Naloga 2, korak 5: delež KIK, ki ga prispeva organska snov.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#naloga2-delez
besedilo: »Delež organske snovi: $\dfrac{8{,}0}{13{,}4} \cdot 100\,\% \approx 59{,}7\,\%$.« -/
theorem naloga2_delez : kikT 0 30 0.040 200 / kikT 0.18 30 0.040 200 * 100 = 8.0 / 13.4 * 100 ∧ |kikT 0 30 0.040 200 / kikT 0.18 30 0.040 200 * 100 - 59.7| < 0.05 := by
  norm_num [kikT, abs_lt]

/-- Naloga 2, korak 6: v je koncentracija H⁺ v vodni suspenziji, c v suspenziji s CaCl₂.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#naloga2-razmerje
besedilo: »Razlika pH je $5{,}6 - 5{,}0 = 0{,}6$, zato je razmerje koncentracij $10^{0{,}6} \approx 3{,}98$.« -/
theorem naloga2_razmerje {c v : ℝ} (hc : 0 < c) (hv : 0 < v) (h1 : pH v = 5.6) (h2 : pH c = 5.0) : pH v - pH c = 0.6 ∧ c / v = (10 : ℝ) ^ (0.6 : ℝ) ∧ |c / v - 3.98| < 0.005 := by
  have a : pH v - pH c = 0.6 := by rw [h1, h2]; norm_num
  have e := razm hc hv
  rw [a] at e
  have k := pot 3.975 3.985 3 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [show (((3 : ℤ) : ℝ) / ((5 : ℕ) : ℝ)) = 0.6 by norm_num] at k
  refine ⟨a, e, ?_⟩
  rw [e, abs_lt]; constructor <;> linarith [k.1, k.2]
example := naloga2_razmerje (dp (-5.0)) (dp (-5.6)) (pH_pot 5.6) (pH_pot 5.0)

/-- Naloga 2, odgovor (prvi stavek): »okoli« na celo število; 18 % : 4 % = 4,5.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#naloga2-odgovor
besedilo: »KIK je okoli $13\,\text{cmol(+)/kg}$; okoli $60\,\%$ je prispeva organska snov, čeprav je je po masi štiriinpolkrat manj kot gline« -/
theorem naloga2_odgovor : |kikT 0.18 30 0.040 200 - 13| < 0.5 ∧ |kikT 0 30 0.040 200 / kikT 0.18 30 0.040 200 * 100 - 60| < 0.5 ∧ (18 / 4.0 : ℝ) = 4.5 := by
  norm_num [kikT, abs_lt]

/-- Naloga 3: preostanek do 100 % zasedata kisla kationa.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#naloga3-preostanek
besedilo: »Bazična nasičenost $V$ je delež KIK, ki ga zasedajo bazični kationi $\mathrm{Ca^{2+}}$, $\mathrm{Mg^{2+}}$, $\mathrm{K^+}$ in $\mathrm{Na^+}$, v odstotkih; preostanek zasedata kisla kationa $\mathrm{H^+}$ in $\mathrm{Al^{3+}}$.« -/
theorem naloga3_preostanek (s : Izvid) (h : 0 < s.kik) : s.v = (s.ca + s.mg + s.k + s.na) / s.kik * 100 ∧ 100 - s.v = s.kisli / s.kik * 100 := by
  refine ⟨rfl, ?_⟩
  have e : s.kisli = s.kik - s.baz := by unfold Izvid.kik; ring
  unfold Izvid.v; rw [e]; field_simp
example := naloga3_preostanek rjava (by rw [primer2_kik.2.1]; norm_num)

/-! ## Bolj natančno in Preveri se -/

/-- Hidroliza aluminija ohranja atome in naboj ter na vsak Al³⁺ sprosti en H⁺ (enačba je urejena natanko pri enakih koeficientih).
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#hidroliza-aluminija
besedilo: »Aluminij hidrolizira: $\mathrm{Al^{3+} + H_2O \rightleftharpoons Al(OH)^{2+} + H^+}$« -/
theorem hidroliza_aluminija (x y z u : ℤ) : (∀ e, skupaj [(x, Al3), (y, H2O)] e = skupaj [(z, AlOH), (u, Hp)] e) ↔ y = x ∧ z = x ∧ u = x := by
  constructor
  · intro h
    have h1 := h .H; have h2 := h .O; have h3 := h .Al
    simp [skupaj, Al3, H2O, AlOH, Hp] at h1 h2 h3
    omega
  · rintro ⟨rfl, rfl, rfl⟩ e
    cases e <;> simp [skupaj, Al3, H2O, AlOH, Hp] <;> ring

/-- Preveri se 2: vsota KIK čistih snovi (230) ni KIK tal, ker vsaka prispeva sorazmerno masnemu deležu.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#kviz2-vsota
besedilo: »Sešteti sta vrednosti čistih snovi. Vsaka prispeva le sorazmerno svojemu masnemu deležu.« -/
theorem kviz2_vsota : (30 + 200 : ℝ) = 230 ∧ kikT 0.25 30 0.05 200 ≠ 230 ∧ kikT 0.25 30 0.05 200 = 25 / 100 * 30 + 5 / 100 * 200 := by norm_num [kikT]

/-- Preveri se 2: deljenje odstotkov s 1000 da 1,75 ≈ 1,8 (točno na polovici zadnjega mesta), desetkrat premalo.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#kviz2-tisoc
besedilo: »oba deleža si delil s $1000$ namesto s $100$ ($0{,}025$ in $0{,}005$ namesto $0{,}25$ in $0{,}05$).« -/
theorem kviz2_tisoc : (25 / 1000 : ℝ) = 0.025 ∧ (5 / 1000 : ℝ) = 0.005 ∧ (25 / 100 : ℝ) = 0.25 ∧ (5 / 100 : ℝ) = 0.05 ∧ |kikT 0.025 30 0.005 200 - 1.8| ≤ 0.05 ∧
    kikT 0.25 30 0.05 200 = 10 * kikT 0.025 30 0.005 200 := by norm_num [kikT, abs_le]

/-- Preveri se 2, izid: 17,5 je na polovici med 17 in 18; humus prispeva več (10 proti 7,5), po masi ga je petkrat manj.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#kviz2-izid
besedilo: »$0{,}25 \cdot 30 + 0{,}05 \cdot 200 = 7{,}5 + 10 = 17{,}5 \approx 18$. Humus prispeva več kot glina, čeprav ga je petkrat manj.« -/
theorem kviz2_izid : kikT 0.25 30 0.05 200 = 7.5 + 10 ∧ kikT 0.25 30 0.05 200 = 17.5 ∧ |kikT 0.25 30 0.05 200 - 18| ≤ 0.5 ∧ kikT 0.25 30 0 200 < kikT 0 30 0.05 200 ∧
    (0.25 : ℝ) = 5 * 0.05 := by norm_num [kikT, abs_le]

/-- Preveri se 4: pri pH 1,5 bi bilo H⁺ 1000-krat več kot pri 4,5.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#kviz4-manjsi-ph
besedilo: »Manjši pH pomeni več $\mathrm{H^+}$, ne manj. Tu bi bilo $\mathrm{H^+}$ $1000$-krat več.« -/
theorem kviz4_manjsi_ph {h k : ℝ} (hh : 0 < h) (hk : 0 < k) : (pH k < pH h ↔ h < k) ∧ (pH h = 4.5 → pH k = 1.5 → k = 1000 * h) := by
  refine ⟨?_, fun a b => ?_⟩
  · unfold pH; rw [neg_lt_neg_iff, Real.logb_lt_logb_iff (by norm_num) hh hk]
  · rw [(pH_faktor (r := 3) hk hh).2 (by rw [a, b]; norm_num)]; norm_num
example := (kviz4_manjsi_ph (dp (-4.5)) (dp (-1.5))).2 (pH_pot 4.5) (pH_pot 1.5)

/-- Preveri se 4: pri pH 5,5 je H⁺ le desetkrat manj kot pri 4,5, ne tisočkrat.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#kviz4-ena-enota
besedilo: »Ena enota pH pomeni desetkratno razliko, ne tisočkratne.« -/
theorem kviz4_ena_enota {h k : ℝ} (hh : 0 < h) (hk : 0 < k) (a : pH h = 4.5) (b : pH k = 5.5) : k = h / 10 ∧ k ≠ h / 1000 := by
  have := (enota_ph hh hk).1 (by rw [a, b]; norm_num)
  exact ⟨by linarith, fun e => by linarith⟩
example := kviz4_ena_enota (dp (-4.5)) (dp (-5.5)) (pH_pot 4.5) (pH_pot 5.5)

/-- pomozno -/
theorem k4 {h k : ℝ} (hh : 0 < h) (hk : 0 < k) : k = h / 1000 ↔ pH k = pH h + 3 := by
  have := pH_faktor (r := 3) hh hk
  rw [show (10 : ℝ) ^ (3 : ℝ) = 1000 by norm_num] at this
  constructor
  · intro e; have := this.1 (by rw [e]; ring); linarith
  · intro e; have := this.2 (by linarith); rw [this]; ring

/-- Preveri se 4: 4,5 · 1000 = 4500 ni iskani pH; faktor 1000 = 10³ pomeni 3 enote.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#kviz4-mnozenje
besedilo: »pH se ne množi s faktorjem; faktor $1000 = 10^3$ pomeni $3$ enote.« -/
theorem kviz4_mnozenje {h k : ℝ} (hh : 0 < h) (hk : 0 < k) (a : pH h = 4.5) (e : k = h / 1000) : pH k ≠ 4.5 * 1000 ∧ (1000 : ℝ) = 10 ^ 3 ∧ pH k - pH h = 3 := by
  have := (k4 hh hk).1 e
  exact ⟨by rw [this, a]; norm_num, by norm_num, by linarith⟩
example := kviz4_mnozenje (k := (10 : ℝ) ^ (-4.5 : ℝ) / 1000) (dp (-4.5)) (by have := dp (-4.5); positivity) (pH_pot 4.5) rfl

/-- Preveri se 4, izid: koncentracija je 1000-krat manjša natanko pri pH 7,5.
trditev: UNI-ULBF-DPEDOL/kemijske-lastnosti-tal#kviz4-izid
besedilo: »$1000 = 10^3$, zato pH naraste za $3$ enote: $4{,}5 + 3 = 7{,}5$.« -/
theorem kviz4_izid {h k : ℝ} (hh : 0 < h) (hk : 0 < k) (a : pH h = 4.5) : (1000 : ℝ) = 10 ^ 3 ∧ (k = h / 1000 ↔ pH k = 4.5 + 3) ∧ (4.5 + 3 : ℝ) = 7.5 :=
  ⟨by norm_num, by rw [k4 hh hk, a], by norm_num⟩
example := kviz4_izid (dp (-4.5)) (dp (-7.5)) (pH_pot 4.5)

end Evklid.Lekcije.UNI_ULBF_DPEDOL.KemijskeLastnostiTal
