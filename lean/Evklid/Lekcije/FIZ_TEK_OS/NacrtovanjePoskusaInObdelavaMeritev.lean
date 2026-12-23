/-
vir: content/lessons/FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev.md
sha256: dddae4e7f9f1ecbb34a68b383d6072a3ea985a038554ad80b37cda068ea0b9f8
Model: meritve so seznam realnih števil, povprečje `sr` je vsota, deljena s številom meritev (seznam ni prazen), `Odst l d`: d je
največja razlika |x − povprečje|. Premica skozi A(x_A; y_A) in B(x_B; y_B) ima strmino `k` = Δy/Δx in enačbo `prem`. Voda v posodi z
navpičnimi stenami: V = h·S. Zakon nihala v lekciji je T² = k·l (predpostavka, vzeta iz meritev). `Zaokr k x r`: r je x, zaokrožen na
večkratnik koraka k. Količine so realna števila v enotah vrstice; 1 mL = 1 cm³ = 10⁻⁶ m³, 1 L = 10⁻³ m³, 1 m = 100 cm = 1000 mm.
Zaokrožene vrednosti (tudi tiste, ki so v lekciji zapisane z »=«) so dokazane z mejami.
Ni v Leanu: načrtovanje poskusa (vprašanje, vrste spremenljivk, sklepi o vzroku), risanje tabele, grafa in premice najboljšega ujemanja,
postopek za napako strmine, vrste napak, zanesljivost napovedi zunaj območja, zgodbe, risbe, simulacija, kdaj je razlika dokaz.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_TEK_OS.NacrtovanjePoskusaInObdelavaMeritev

/-- Povprečje meritev. -/
noncomputable def sr (l : List ℝ) : ℝ := l.sum / l.length

/-- d je največja razlika med meritvijo iz l in povprečjem. -/
def Odst (l : List ℝ) (d : ℝ) : Prop := (∀ x ∈ l, |x - sr l| ≤ d) ∧ ∃ x ∈ l, |x - sr l| = d

/-- Strmina premice skozi (xA; yA) in (xB; yB). -/
noncomputable def strm (xA yA xB yB : ℝ) : ℝ := (yB - yA) / (xB - xA)

/-- Premica skozi (xA; yA) in (xB; yB). -/
noncomputable def prem (xA yA xB yB x : ℝ) : ℝ := yA + strm xA yA xB yB * (x - xA)

/-- r je x, zaokrožen na večkratnik koraka k. -/
def Zaokr (k x r : ℝ) : Prop := (∃ n : ℤ, r = n * k) ∧ |x - r| < k / 2

/-- Meter (v metrih). -/
def m : ℝ := 1

/-- Centimeter v metrih. -/
noncomputable def cm : ℝ := 1 / 100

/-- Milimeter v metrih. -/
noncomputable def mm : ℝ := 1 / 1000

/-- Liter v kubičnih metrih (1 dm³). -/
noncomputable def litr : ℝ := (1 / 10) ^ 3

/-- Mililiter v kubičnih metrih. -/
noncomputable def mL : ℝ := litr / 1000

/-- pomozno -/
theorem dolzina {l : List ℝ} (h : l ≠ []) : (0 : ℝ) < l.length := by
  exact_mod_cast List.length_pos_iff.mpr h

/-- Največja razlika obstaja in je ena sama.
pomozno -/
theorem odst_ena {l : List ℝ} (h : l ≠ []) : ∃! d, Odst l d := by
  obtain ⟨x, hx, hm⟩ := l.toFinset.exists_max_image (fun x => |x - sr l|) (List.toFinset_nonempty_iff l |>.2 h)
  rw [List.mem_toFinset] at hx
  refine ⟨|x - sr l|, ⟨fun y hy => hm y (List.mem_toFinset.2 hy), x, hx, rfl⟩, ?_⟩
  rintro e ⟨h1, y, hy, rfl⟩
  exact le_antisymm (hm y (List.mem_toFinset.2 hy)) (h1 x hx)

/-- pomozno -/
theorem prem_b {xA yA xB yB : ℝ} (h : xA ≠ xB) : prem xA yA xB yB xB = yB := by
  have : xB - xA ≠ 0 := sub_ne_zero.2 h.symm
  unfold prem strm; field_simp; ring

/-- Časi padanja ploda. -/
noncomputable def plod : List ℝ := [1.52, 1.48, 1.61, 1.45, 1.54]

/-- Tabela dežja: (ploščina, prostornina). -/
noncomputable def dez : List (ℝ × ℝ) := [(50, 61), (100, 118), (150, 182), (200, 236), (300, 362)]

/-- pomozno -/
theorem plod_sr : sr plod = 1.52 := by norm_num [sr, plod]

/-- pomozno -/
theorem plod_o : Odst plod 0.09 := by
  unfold Odst; rw [plod_sr]; exact ⟨by norm_num [plod, abs_le], 1.61, by simp [plod], by norm_num [abs_of_pos]⟩

/-! ## Merjenje in tabela -/

/-- Povprečje je edino število, od katerega se odmiki (s predznakom) izravnajo na 0.
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#povprecje
besedilo: »$$\bar{x} = \frac{x_1 + x_2 + \dots + x_n}{n}$$« -/
theorem povprecje (l : List ℝ) (h : l ≠ []) (p : ℝ) : p = l.sum / l.length ↔ (l.map (· - p)).sum = 0 := by
  have h0 := dolzina h
  have hs : (l.map (· - p)).sum = l.sum - l.length * p := by
    clear h h0
    induction l with
    | nil => simp
    | cons a l ih => simp only [List.map_cons, List.sum_cons, ih, List.length_cons]; push_cast; ring
  rw [hs, eq_div_iff h0.ne']
  constructor <;> intro h <;> linarith

example := povprecje [10, 12, 14] (by simp) 12

/-- Odstopanje kot največja razlika obstaja in je eno samo; zapis x̄ ± Δx zajame vse meritve.
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#odstopanje
besedilo: »največja razlika med posamezno meritvijo in povprečjem. Rezultat zapišeš kot $\bar{x} \pm \Delta x$« -/
theorem odstopanje (l : List ℝ) (h : l ≠ []) : (∃! d, Odst l d) ∧ ∀ d, Odst l d → ∀ x ∈ l, sr l - d ≤ x ∧ x ≤ sr l + d := by
  refine ⟨odst_ena h, fun d hd x hx => ?_⟩
  have := abs_le.1 (hd.1 x hx)
  constructor <;> linarith [this.1, this.2]

example := (odstopanje plod (by simp [plod])).2 0.09 plod_o 1.61 (by simp [plod])

/-- Meritve 10, 12, 14: povprečje 12, odstopanje 2.
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#preizkus-merjenje
besedilo: »*$12\,\mathrm{s}$ in $2\,\mathrm{s}$.*« -/
theorem preizkus_merjenje : sr [10, 12, 14] = 12 ∧ Odst [10, 12, 14] 2 := by
  have e : sr [10, 12, 14] = 12 := by norm_num [sr]
  refine ⟨e, ?_⟩
  unfold Odst; rw [e]; exact ⟨by norm_num [abs_le], 14, by simp, by norm_num [abs_of_pos]⟩

/-- 1 mL = 1 cm³, zato je enota količnika V/S centimeter.
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#enota-visine
besedilo: »$1\,\mathrm{mL} = 1\,\mathrm{cm^3}$, ima enoto $\mathrm{cm^3/cm^2} = \mathrm{cm}$.« -/
theorem enota_visine : mL = cm ^ 3 ∧ cm ^ 3 / cm ^ 2 = cm ∧ mL / cm ^ 2 = cm := by norm_num [mL, litr, cm]

/-- Tabela: posoda 50 cm².
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#tabela-50
besedilo: »| 50 | 61 | 1,22 |« -/
theorem tabela_50 : (61 / 50 : ℝ) = 1.22 := by norm_num

/-- Tabela: posoda 100 cm².
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#tabela-100
besedilo: »| 100 | 118 | 1,18 |« -/
theorem tabela_100 : (118 / 100 : ℝ) = 1.18 := by norm_num

/-- Tabela: posoda 150 cm², zaokroženo na stotinke.
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#tabela-150
besedilo: »| 150 | 182 | 1,21 |« -/
theorem tabela_150 : Zaokr 0.01 (182 / 150) 1.21 := ⟨⟨121, by norm_num⟩, by norm_num [abs_lt]⟩

/-- Tabela: posoda 200 cm².
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#tabela-200
besedilo: »| 200 | 236 | 1,18 |« -/
theorem tabela_200 : (236 / 200 : ℝ) = 1.18 := by norm_num

/-- Tabela: posoda 300 cm², zaokroženo na stotinke.
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#tabela-300
besedilo: »| 300 | 362 | 1,21 |« -/
theorem tabela_300 : Zaokr 0.01 (362 / 300) 1.21 := ⟨⟨121, by norm_num⟩, by norm_num [abs_lt]⟩

/-! ## Graf, strmina, sklep -/

/-- Strmina k premice y = k·x + n: ko se x poveča za 1, se y spremeni za k.
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#strmina-pomen
besedilo: »**Strmina** premice pove, za koliko se spremeni odvisna spremenljivka, ko se neodvisna poveča za eno enoto:« -/
theorem strmina_pomen (k n x : ℝ) : (k * (x + 1) + n) - (k * x + n) = k := by ring

/-- Strmina iz dveh različnih točk na premici y = k·x + n.
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#strmina
besedilo: »$$k = \frac{y_B - y_A}{x_B - x_A}$$« -/
theorem strmina (k n xA yA xB yB : ℝ) (hA : yA = k * xA + n) (hB : yB = k * xB + n) (h : xA ≠ xB) : k = (yB - yA) / (xB - xA) := by
  rw [eq_div_iff (sub_ne_zero.2 h.symm), hA, hB]; ring

example := strmina 1.2 0 0 0 300 360 (by norm_num) (by norm_num) (by norm_num)

/-- Strmina premice skozi (0; 0) in (300; 360) z enoto mL/cm² = cm.
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#strmina-dez
besedilo: »$$k = \frac{360\,\mathrm{mL}}{300\,\mathrm{cm^2}} = 1{,}2\,\mathrm{cm}$$« -/
theorem strmina_dez : strm 0 0 (300 * cm ^ 2) (360 * mL) = 360 * mL / (300 * cm ^ 2) ∧ 360 * mL / (300 * cm ^ 2) = 1.2 * cm := by
  norm_num [strm, mL, litr, cm]

/-- V = h·S: strmina grafa V(S) je h; 1,2 cm je 12 mm, 12 mm vode na 1 m² je 12 L; višine v tabeli so vse okoli 1,2 cm.
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#visina-padavin
besedilo: »prostornina premo sorazmerna s ploščino: $V = h \cdot S$. Višina vode $h$ pa je v vseh posodah enaka, okoli $1{,}2\,\mathrm{cm}$, in je enaka strmini. To je **višina padavin**: padlo je $12\,\mathrm{mm}$ dežja. Meteorologi jo podajo tudi v litrih na kvadratni meter, ker $12\,\mathrm{mm}$ vode na $1\,\mathrm{m^2}$ pomeni $12\,\mathrm{L}$.« -/
theorem visina_padavin : (∀ h S S' : ℝ, S ≠ S' → strm S (h * S) S' (h * S') = h) ∧ (∀ h V S : ℝ, 0 < S → (V = h * S ↔ V / S = h)) ∧
    (∀ p ∈ dez, |p.2 / p.1 - 1.2| < 0.05) ∧ 1.2 * cm = 12 * mm ∧ 12 * mm * (1 * m) ^ 2 = 12 * litr := by
  refine ⟨fun h S S' hS => ?_, fun h V S hS => (div_eq_iff hS.ne').symm, by norm_num [dez, abs_lt], by norm_num [cm, mm], by norm_num [mm, m, litr]⟩
  exact (strmina h 0 S _ S' _ (by ring) (by ring) hS).symm

example := visina_padavin.1 1.2 100 300 (by norm_num)
example := visina_padavin.2.1 1.2 360 300 (by norm_num)
example := visina_padavin.2.2.1 (50, 61) (by simp [dez])

/-- Pri isti višini padavin nabere več vode posoda z večjo odprtino.
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#tine
besedilo: »Vedro nabere več vode, ker ima večjo odprtino« -/
theorem tine (h S S' : ℝ) (hh : 0 < h) (hS : S < S') : h * S < h * S' := mul_lt_mul_of_pos_left hS hh

example := tine 1.2 50 300 (by norm_num) (by norm_num)

/-- Višine v tabeli se med seboj razlikujejo največ za 0,04 cm; razlika 1,3 − 1,0 = 0,3 je precej večja.
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#nihanje-visin
besedilo: »Iz tabele vidiš, da višine v enakih pogojih nihajo za nekaj stotink centimetra, $0{,}3\,\mathrm{cm}$ pa je precej več.« -/
theorem nihanje_visin : (∀ p ∈ dez, 1.18 ≤ p.2 / p.1 ∧ p.2 / p.1 ≤ 1.22) ∧ (1.22 - 1.18 : ℝ) = 0.04 ∧ (1.3 - 1.0 : ℝ) = 0.3 ∧ (7 * 0.04 : ℝ) < 0.3 := by
  norm_num [dez]

example := nihanje_visin.1 (50, 61) (by simp [dez])

/-! ## Primer 1 -/

/-- Primer 1, obrazca za pet meritev.
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#primer1-obrazca
besedilo: »$\bar{t} = \dfrac{t_1 + t_2 + t_3 + t_4 + t_5}{5}$; $\Delta t$ je največja razlika med meritvijo in $\bar{t}$.« -/
theorem primer1_obrazca (t₁ t₂ t₃ t₄ t₅ : ℝ) : sr [t₁, t₂, t₃, t₄, t₅] = (t₁ + t₂ + t₃ + t₄ + t₅) / 5 ∧ ∃! d, Odst [t₁, t₂, t₃, t₄, t₅] d := by
  refine ⟨?_, odst_ena (by simp)⟩
  simp only [sr, List.sum_cons, List.sum_nil, List.length_cons, List.length_nil]; push_cast; ring

/-- Primer 1, korak 1.
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#primer1-vsota
besedilo: »Seštejemo meritve: $1{,}52 + 1{,}48 + 1{,}61 + 1{,}45 + 1{,}54 = 7{,}60$.« -/
theorem primer1_vsota : plod.sum = 1.52 + 1.48 + 1.61 + 1.45 + 1.54 ∧ (1.52 + 1.48 + 1.61 + 1.45 + 1.54 : ℝ) = 7.60 := by norm_num [plod]

/-- Primer 1, korak 2.
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#primer1-povprecje
besedilo: »Delimo s številom meritev, ker iščemo povprečje: $\bar{t} = \dfrac{7{,}60\,\mathrm{s}}{5} = 1{,}52\,\mathrm{s}$.« -/
theorem primer1_povprecje : sr plod = 7.60 / 5 ∧ (7.60 / 5 : ℝ) = 1.52 := by norm_num [sr, plod]

/-- Primer 1, korak 3.
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#primer1-odstopanje
besedilo: »Razlike od povprečja so $0$; $0{,}04$; $0{,}09$; $0{,}07$ in $0{,}02$ sekunde. Največja je $1{,}61 - 1{,}52 = 0{,}09$, zato $\Delta t = 0{,}09\,\mathrm{s}$.« -/
theorem primer1_odstopanje : plod.map (fun x => |x - sr plod|) = [0, 0.04, 0.09, 0.07, 0.02] ∧ (1.61 - 1.52 : ℝ) = 0.09 ∧ Odst plod 0.09 := by
  refine ⟨?_, by norm_num, plod_o⟩
  rw [plod_sr]
  simp only [plod, List.map_cons, List.map_nil]
  norm_num [abs_of_neg, abs_of_pos]

/-- Primer 1, odgovor: (1,52 ± 0,09), v razmiku so vse meritve.
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#primer1-odgovor
besedilo: »plod pada $(1{,}52 \pm 0{,}09)\,\mathrm{s}$« -/
theorem primer1_odgovor : sr plod = 1.52 ∧ (∀ d, Odst plod d ↔ d = 0.09) ∧ ∀ x ∈ plod, 1.52 - 0.09 ≤ x ∧ x ≤ 1.52 + 0.09 :=
  ⟨plod_sr, fun d => ⟨fun h => (odst_ena (by simp [plod])).unique h plod_o, fun h => by rw [h]; exact plod_o⟩, by norm_num [plod]⟩

example := primer1_odgovor.2.2 1.61 (by simp [plod])

/-! ## Primer 2 -/

/-- Primer 2, obrazec: strmina iz dveh točk na premici h = k·t + n.
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#primer2-obrazec
besedilo: »$k = \dfrac{h_B - h_A}{t_B - t_A}$ za dve točki $A$ in $B$ na premici« -/
theorem primer2_obrazec (k n tA hA tB hB : ℝ) (eA : hA = k * tA + n) (eB : hB = k * tB + n) (h : tA ≠ tB) : k = (hB - hA) / (tB - tA) :=
  strmina k n tA hA tB hB eA eB h

example := primer2_obrazec (-2.6) 42 0 42 10 16 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 2, korak 2: premica z vrednostjo 42 ob t = 0 ne gre skozi izhodišče.
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#primer2-izhodisce
besedilo: »Ne gre skozi izhodišče, ker je bilo ob $t = 0$ snega $42\,\mathrm{cm}$.« -/
theorem primer2_izhodisce (k n : ℝ) (h : k * 0 + n = 42) : k * 0 + n ≠ 0 := by rw [h]; norm_num

example := primer2_izhodisce (-2.6) 42 (by norm_num)

/-- Primer 2, korak 3; premica ima enačbo h = 42 − 2,6·t.
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#primer2-strmina
besedilo: »Na premici izberemo točki $A(0; 42)$ in $B(10; 16)$, ker sta daleč narazen: $k = \dfrac{16 - 42}{10 - 0} = -2{,}6$, torej $-2{,}6\,\mathrm{cm/h}$.« -/
theorem primer2_strmina : strm 0 42 10 16 = (16 - 42) / (10 - 0) ∧ ((16 - 42) / (10 - 0) : ℝ) = -2.6 ∧ ∀ t, prem 0 42 10 16 t = 42 - 2.6 * t := by
  refine ⟨rfl, by norm_num, fun t => ?_⟩
  unfold prem; rw [show strm 0 42 10 16 = -2.6 by norm_num [strm]]; ring

/-- Primer 2, korak 4: vsako uro se debelina zmanjša za 2,6.
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#primer2-minus
besedilo: »Minus pomeni, da se debelina manjša. Vsako uro se sneg stanjša za $2{,}6\,\mathrm{cm}$.« -/
theorem primer2_minus : (∀ t, prem 0 42 10 16 t - prem 0 42 10 16 (t + 1) = 2.6) ∧ ∀ t u, t < u → prem 0 42 10 16 u < prem 0 42 10 16 t := by
  simp only [primer2_strmina.2.2]
  exact ⟨fun t => by ring, fun t u h => by linarith⟩

example := primer2_minus.2 0 1 (by norm_num)

/-- Primer 2, korak 5: ničla je t = 42/2,6 = 16,15…, zaokroženo 16,2 in približno 16.
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#primer2-nicla
besedilo: »Sneg izgine, ko premica seka vodoravno os, torej ko je $42 - 2{,}6\,t = 0$: $\dfrac{42}{2{,}6} = 16{,}2$, torej po približno $16\,\mathrm{h}$.« -/
theorem primer2_nicla : (∀ t : ℝ, 42 - 2.6 * t = 0 ↔ t = 42 / 2.6) ∧ Zaokr 0.1 (42 / 2.6) 16.2 ∧ Zaokr 1 (42 / 2.6) 16 := by
  refine ⟨fun t => ?_, ⟨⟨162, by norm_num⟩, by norm_num [abs_lt]⟩, ⟨⟨16, by norm_num⟩, by norm_num [abs_lt]⟩⟩
  constructor <;> intro h <;> linarith

/-- Primer 2, odgovor.
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#primer2-odgovor
besedilo: »sneg se tanjša za $2{,}6\,\mathrm{cm}$ na uro; ob enakem taljenju bi izginil po približno $16$ urah.« -/
theorem primer2_odgovor (t : ℝ) (h : prem 0 42 10 16 t = 0) : (∀ u, prem 0 42 10 16 u - prem 0 42 10 16 (u + 1) = 2.6) ∧ Zaokr 1 t 16 := by
  rw [primer2_strmina.2.2] at h
  exact ⟨primer2_minus.1, by rw [(primer2_nicla.1 t).1 h]; exact primer2_nicla.2.2⟩

example := primer2_odgovor (42 / 2.6) (by rw [primer2_strmina.2.2]; norm_num)

/-! ## Primer 3 -/

/-- Tabela gugalnice: 0,50 m.
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#gugalnica-050
besedilo: »| 0,50 | 1,42 | 2,02 |« -/
theorem gugalnica_050 : Zaokr 0.01 (1.42 ^ 2) 2.02 := ⟨⟨202, by norm_num⟩, by norm_num [abs_lt]⟩

/-- Tabela gugalnice: 1,00 m.
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#gugalnica-100
besedilo: »| 1,00 | 2,01 | 4,04 |« -/
theorem gugalnica_100 : Zaokr 0.01 (2.01 ^ 2) 4.04 := ⟨⟨404, by norm_num⟩, by norm_num [abs_lt]⟩

/-- Tabela gugalnice: 1,50 m.
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#gugalnica-150
besedilo: »| 1,50 | 2,46 | 6,05 |« -/
theorem gugalnica_150 : Zaokr 0.01 (2.46 ^ 2) 6.05 := ⟨⟨605, by norm_num⟩, by norm_num [abs_lt]⟩

/-- Tabela gugalnice: 2,00 m.
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#gugalnica-200
besedilo: »| 2,00 | 2,84 | 8,07 |« -/
theorem gugalnica_200 : Zaokr 0.01 (2.84 ^ 2) 8.07 := ⟨⟨807, by norm_num⟩, by norm_num [abs_lt]⟩

/-- Primer 3, obrazca: pri T² = k·l (k > 0) je k količnik sprememb in l = T²/k.
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#primer3-obrazca
besedilo: »Če je $T^2 = k \cdot l$, je $k = \dfrac{\Delta (T^2)}{\Delta l}$ in $l = \dfrac{T^2}{k}$.« -/
theorem primer3_obrazca (k l l' T T' : ℝ) (hk : 0 < k) (h : T ^ 2 = k * l) (h' : T' ^ 2 = k * l') (hl : l ≠ l') :
    k = (T' ^ 2 - T ^ 2) / (l' - l) ∧ l = T ^ 2 / k :=
  ⟨strmina k 0 l _ l' _ (by rw [h]; ring) (by rw [h']; ring) hl, by rw [h]; field_simp⟩

example := primer3_obrazca 4 1 4 2 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, korak 1: dolžina se podvoji, čas naraste za faktor 1,42 (zaokroženo), ne 2; zato T ni premo sorazmeren z l.
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#primer3-ni-sorazmeren
besedilo: »Preverimo premo sorazmerje: dolžina se od $0{,}50\,\mathrm{m}$ do $1{,}00\,\mathrm{m}$ podvoji, čas pa naraste le za faktor $\dfrac{2{,}01}{1{,}42} = 1{,}42$. Torej ni premo sorazmeren, graf $T(l)$ je ukrivljen.« -/
theorem primer3_ni_sorazmeren : (1.00 : ℝ) = 2 * 0.50 ∧ Zaokr 0.01 (2.01 / 1.42) 1.42 ∧ (2.01 / 1.42 : ℝ) < 2 ∧
    ¬ ∃ c : ℝ, 1.42 = c * 0.50 ∧ 2.01 = c * 1.00 := by
  refine ⟨by norm_num, ⟨⟨142, by norm_num⟩, by norm_num [abs_lt]⟩, by norm_num, ?_⟩
  rintro ⟨c, h1, h2⟩; linarith

/-- Primer 3, korak 2: kvadrata (na stotinke), štirikratna dolžina da natanko štirikratni T²; točke (l; T²) so ob premici 4,03·l (odmik pod 0,02).
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#primer3-kvadrat
besedilo: »Poskusimo s kvadratom: $1{,}42^2 = 2{,}02$ in $2{,}84^2 = 8{,}07$. Ko se $l$ poveča štirikrat (z $0{,}50\,\mathrm{m}$ na $2{,}00\,\mathrm{m}$), se štirikrat poveča tudi $T^2$. Točke $(l; T^2)$ ležijo na premici skozi izhodišče.« -/
theorem primer3_kvadrat : Zaokr 0.01 (1.42 ^ 2) 2.02 ∧ Zaokr 0.01 (2.84 ^ 2) 8.07 ∧ (2.00 : ℝ) = 4 * 0.50 ∧ (2.84 ^ 2 : ℝ) = 4 * 1.42 ^ 2 ∧
    ∀ p ∈ [((0.50 : ℝ), (1.42 : ℝ)), (1.00, 2.01), (1.50, 2.46), (2.00, 2.84)], |p.2 ^ 2 - 4.03 * p.1| < 0.02 :=
  ⟨gugalnica_050, gugalnica_200, by norm_num, by norm_num, by norm_num [abs_lt]⟩

example := primer3_kvadrat.2.2.2.2 (1.00, 2.01) (by simp)

/-- Primer 3, korak 3.
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#primer3-strmina
besedilo: »Premica najboljšega ujemanja gre skozi izhodišče in točko $(2{,}0; 8{,}06)$, zato je $k = \dfrac{8{,}06}{2{,}0} = 4{,}03$, torej $4{,}03\,\mathrm{s^2/m}$.« -/
theorem primer3_strmina : strm 0 0 2.0 8.06 = 8.06 / 2.0 ∧ (8.06 / 2.0 : ℝ) = 4.03 ∧ ∀ l, prem 0 0 2.0 8.06 l = 4.03 * l := by
  have e : strm 0 0 2.0 8.06 = 4.03 := by norm_num [strm]
  refine ⟨by norm_num [strm], by norm_num, fun l => ?_⟩
  unfold prem; rw [e]; ring

/-- Primer 3, korak 4.
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#primer3-cas
besedilo: »Za želeni čas izračunamo $T^2 = 9{,}00\,\mathrm{s^2}$. Zadnji korak naredi sam.« -/
theorem primer3_cas : (3.00 : ℝ) ^ 2 = 9.00 := by norm_num

/-- Primer 3, rešitev: l = 9/4,03 = 2,23…, zaokroženo 2,2, malo nad 2,00; pri T² = k·l je T² sorazmeren z l, T pa ne.
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#primer3-resitev
besedilo: »$l = \dfrac{9{,}00}{4{,}03} = 2{,}2$, torej približno $2{,}2\,\mathrm{m}$. Merili smo do $2{,}00\,\mathrm{m}$, zato premico podaljšamo le malo, kar je še zanesljivo. Nihajni čas torej ni premo sorazmeren z dolžino, njegov kvadrat pa je.« -/
theorem primer3_resitev : (∀ l : ℝ, 3.00 ^ 2 = 4.03 * l ↔ l = 9.00 / 4.03) ∧ Zaokr 0.1 (9.00 / 4.03) 2.2 ∧ (2.00 : ℝ) < 9.00 / 4.03 ∧
    ∀ (k : ℝ) (T : ℝ → ℝ), 0 < k → (∀ l, 0 < l → T l ^ 2 = k * l) → ¬ ∃ c, ∀ l, 0 < l → T l = c * l := by
  refine ⟨fun l => ?_, ⟨⟨22, by norm_num⟩, by norm_num [abs_lt]⟩, by norm_num, fun k T hk h => ?_⟩
  · rw [show (3.00 : ℝ) ^ 2 = 9 by norm_num]; constructor <;> intro h <;> linarith
  · rintro ⟨c, hc⟩
    have h1 := h 1 one_pos
    have h2 := h 2 two_pos
    rw [hc 1 one_pos] at h1
    rw [hc 2 two_pos] at h2
    nlinarith

example := primer3_resitev.2.2.2 4 (fun l => √(4 * l)) (by norm_num) (fun l hl => Real.sq_sqrt (by positivity))

/-! ## Pogoste napake in povzetek -/

/-- 37/2 = 18,5 je približno sedemkrat preveč; količnik y/x je strmina natanko pri premici skozi izhodišče.
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#napaka-ena-tocka
besedilo: »Pri snegu bi kdo iz točke $(2; 37)$ izračunal $\dfrac{37}{2} = 18{,}5$, torej $18{,}5\,\mathrm{cm/h}$, kar je sedemkrat preveč. Količnik $y/x$ je strmina samo, kadar gre premica skozi izhodišče.« -/
theorem napaka_ena_tocka : (37 / 2 : ℝ) = 18.5 ∧ Zaokr 1 (18.5 / 2.6) 7 ∧ ∀ k n x : ℝ, 0 < x → ((k * x + n) / x = k ↔ k * 0 + n = 0) := by
  refine ⟨by norm_num, ⟨⟨7, by norm_num⟩, by norm_num [abs_lt]⟩, fun k n x hx => ?_⟩
  rw [div_eq_iff hx.ne']; constructor <;> intro h <;> linarith

example := napaka_ena_tocka.2.2 (-2.6) 42 2 (by norm_num)

/-- Enota strmine je količnik enot: strmina V(S) v osnovnih enotah je količnik v mL in cm², pomnožen z mL/cm² = cm.
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#enota-strmine
besedilo: »Enota strmine je enota navpične osi, deljena z enoto vodoravne.« -/
theorem enota_strmine (xA yA xB yB ex ey : ℝ) : strm (xA * ex) (yA * ey) (xB * ex) (yB * ey) = strm xA yA xB yB * (ey / ex) := by
  unfold strm; rw [← sub_mul, ← sub_mul, mul_div_mul_comm]

/-- Povzetek: povprečje in največja razlika; zapis x̄ ± Δx je najožji simetrični razmik okoli povprečja z vsemi meritvami.
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#povzetek-meritve
besedilo: »Ponovljene meritve: povprečje $\bar{x}$ in odstopanje $\Delta x$ (največja razlika od povprečja); rezultat $\bar{x} \pm \Delta x$.« -/
theorem povzetek_meritve (l : List ℝ) (d : ℝ) (h : Odst l d) : (∀ x ∈ l, sr l - d ≤ x ∧ x ≤ sr l + d) ∧
    ∀ e, (∀ x ∈ l, sr l - e ≤ x ∧ x ≤ sr l + e) → d ≤ e := by
  obtain ⟨h1, x, hx, rfl⟩ := h
  refine ⟨fun y hy => ?_, fun e he => ?_⟩
  · have := abs_le.1 (h1 y hy)
    constructor <;> linarith [this.1, this.2]
  · obtain ⟨a, b⟩ := he x hx
    rw [abs_le]; constructor <;> linarith

example := (povzetek_meritve plod 0.09 plod_o).2 0.1 (by rw [plod_sr]; norm_num [plod])

/-- Povzetek: strmina je ista za vsaka dva para različnih točk na premici.
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#povzetek-strmina
besedilo: »Strmina $k = \dfrac{y_B - y_A}{x_B - x_A}$ iz dveh oddaljenih točk na premici« -/
theorem povzetek_strmina (k n xA xB : ℝ) (h : xA ≠ xB) : k = ((k * xB + n) - (k * xA + n)) / (xB - xA) := strmina k n xA _ xB _ rfl rfl h

example := povzetek_strmina 1.2 0 0 300 (by norm_num)

/-! ## Na sliki in bolj natančno -/

/-- Krivulja T(l) se vse bolj položi: strmine med zaporednimi točkami padajo.
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#krivulja
besedilo: »točke ležijo na krivulji, ki se vse bolj položi« -/
theorem krivulja : strm 1 2.01 1.5 2.46 < strm 0.5 1.42 1 2.01 ∧ strm 1.5 2.46 2 2.84 < strm 1 2.01 1.5 2.46 := by norm_num [strm]

/-- Pri T² = k·l so točke (l; T²) na premici skozi izhodišče s strmino k.
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#zravnana
besedilo: »Ko na navpično os nanesemo $T^2$, se krivulja zravna v premico skozi izhodišče. Zdaj strmino odčitaš s trikotnikom in iz nje računaš.« -/
theorem zravnana (k : ℝ) (T : ℝ → ℝ) (h : ∀ l, 0 ≤ l → T l ^ 2 = k * l) : T 0 ^ 2 = 0 ∧ ∀ l l', 0 ≤ l → 0 ≤ l' → l ≠ l' → strm l (T l ^ 2) l' (T l' ^ 2) = k := by
  refine ⟨by rw [h 0 le_rfl, mul_zero], fun l l' hl hl' hn => ?_⟩
  exact (strmina k 0 l _ l' _ (by rw [h l hl]; ring) (by rw [h l' hl']; ring) hn).symm

example := zravnana 4 (fun l => √(4 * l)) (fun l hl => Real.sq_sqrt (by positivity))
example := (zravnana 4 (fun l => √(4 * l)) (fun l hl => Real.sq_sqrt (by positivity))).2 1 2 (by norm_num) (by norm_num) (by norm_num)

/-- Relativna napaka ploda: 5,9 %.
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#relativna-napaka
besedilo: »**Relativna napaka** je $\dfrac{\Delta x}{\bar{x}}$. Pri javorjevem plodu je to $\dfrac{0{,}09}{1{,}52} \approx 5{,}9\,\%$.« -/
theorem relativna_napaka : (∀ d p e : ℝ, 0 < p → (e = d / p ↔ d = e * p)) ∧ Zaokr 0.1 (0.09 / 1.52 * 100) 5.9 :=
  ⟨fun d p e hp => by rw [eq_div_iff hp.ne']; exact eq_comm, ⟨⟨59, by norm_num⟩, by norm_num [abs_lt]⟩⟩

example := relativna_napaka.1 0.09 1.52 (0.09 / 1.52) (by norm_num)

/-! ## Preveri se -/

/-- Napačnih 5: 30/6, kot da bi premica šla skozi izhodišče; ob času 0 je bila sveča dolga 12.
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#sveca-5
besedilo: »Izračunal si $30/6$, kot da premica gre skozi izhodišče. Ob času $0$ je bila sveča že dolga $12\,\mathrm{cm}$.« -/
theorem sveca_5 : (30 / 6 : ℝ) = 5 ∧ prem 0 12 6 30 0 = 12 ∧ prem 0 12 6 30 0 ≠ 0 ∧ strm 0 12 6 30 ≠ 5 := by norm_num [prem, strm]

/-- Napačni 2: začetna dolžina, deljena s časom.
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#sveca-2
besedilo: »Izračunal si $12/6$; to je začetna dolžina, deljena s časom, ne sprememba.« -/
theorem sveca_2 : (12 / 6 : ℝ) = 2 ∧ strm 0 12 6 30 ≠ 2 := by norm_num [strm]

/-- Sveča: 3 cm na uro; na isti premici sta tudi točki (2; 18) in (4; 24).
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#sveca
besedilo: »$k = \dfrac{30 - 12}{6 - 0} = 3$, torej $3\,\mathrm{cm/h}$.« -/
theorem sveca : strm 0 12 6 30 = (30 - 12) / (6 - 0) ∧ ((30 - 12) / (6 - 0) : ℝ) = 3 ∧ prem 0 12 6 30 2 = 18 ∧ prem 0 12 6 30 4 = 24 := by
  norm_num [prem, strm]

/-- Razlika povprečij 0,06 je manjša od odstopanja 0,09; razmika meritev se prekrivata.
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#krilca
besedilo: »Razlika povprečij je le $0{,}06\,\mathrm{s}$, manj kot odstopanje« -/
theorem krilca : (1.58 - 1.52 : ℝ) = 0.06 ∧ (0.06 : ℝ) < 0.09 ∧ (1.58 - 0.09 : ℝ) < 1.52 + 0.09 := by norm_num

/-- Napačnih 10,5: premo sorazmerje; temperatura z višino pada, premica skozi točki ne gre skozi izhodišče.
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#planinec-105
besedilo: »Vzel si premo sorazmerje ($8 \cdot \dfrac{2100}{1600}$). Temperatura z višino pada, poleg tega premica ne gre skozi izhodišče.« -/
theorem planinec_105 : (8 * (2100 / 1600) : ℝ) = 10.5 ∧ strm 600 14 1100 11 < 0 ∧ prem 600 14 1100 11 0 ≠ 0 := by norm_num [strm, prem]

/-- 6 °C ustreza 1000 m; od 1600 do 2100 je 500 m, kjer je sprememba 3 °C.
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#planinec-2
besedilo: »Odštel si $6\,^\circ\mathrm{C}$, kar velja za $1000\,\mathrm{m}$. Od $1600\,\mathrm{m}$ do $2100\,\mathrm{m}$ je le $500\,\mathrm{m}$.« -/
theorem planinec_2 : (8 - 6 : ℝ) = 2 ∧ prem 600 14 1100 11 600 - prem 600 14 1100 11 (600 + 1000) = 6 ∧ (2100 - 1600 : ℝ) = 500 ∧
    prem 600 14 1100 11 1600 - prem 600 14 1100 11 2100 = 3 := by norm_num [strm, prem]

/-- Na vsakih 500 m je 3 °C manj (−0,6 na 100 m); tretja meritev je na isti premici, na 2100 m je 5 °C.
trditev: FIZ-TEK-OS/nacrtovanje-poskusa-in-obdelava-meritev#planinec
besedilo: »Na vsakih $500\,\mathrm{m}$ se ohladi za $3\,^\circ\mathrm{C}$ ($k = -0{,}6\,^\circ\mathrm{C}$ na $100\,\mathrm{m}$), zato je na vrhu $8 - 3 = 5\,^\circ\mathrm{C}$.« -/
theorem planinec : (∀ x, prem 600 14 1100 11 (x + 500) = prem 600 14 1100 11 x - 3) ∧ strm 600 14 1100 11 * 100 = -0.6 ∧
    prem 600 14 1100 11 1600 = 8 ∧ prem 600 14 1100 11 2100 = 8 - 3 ∧ (8 - 3 : ℝ) = 5 := by
  refine ⟨fun x => ?_, by norm_num [strm], by norm_num [strm, prem], by norm_num [strm, prem], by norm_num⟩
  unfold prem; rw [show strm 600 14 1100 11 = -3 / 500 by norm_num [strm]]; ring

end Evklid.Lekcije.FIZ_TEK_OS.NacrtovanjePoskusaInObdelavaMeritev
