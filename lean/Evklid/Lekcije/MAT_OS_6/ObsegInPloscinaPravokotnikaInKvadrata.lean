/-
vir: content/lessons/MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata.md
sha256: b9c4ccd7bd1c43ec860807be148714d3c14001d9e8a37d872bd7e506ab36b69b
Model: stranici sta nenegativni realni števili. `obseg a b` je dolžina poti po robu (vsota štirih stranic a, b, a, b),
`ploscina a b` je Lebesguova mera pravokotnika [0, a] × [0, b] v ravnini, zato je p = a · b izrek in ne definicija.
Kvadratna mreža je množica parov (stolpec, vrsta) in število kvadratkov njena moč (`mreza`). Enote cm, cm², m² so v
računih izpuščene (vse v cm oziroma v m); kjer je trditev pretvorba dolžin, je cm = 1 in m = 100 · cm. Ker je cm = 1,
taka enakost sama ne loči cm in cm²; pretvornik za ploščino (`kvadratni_meter`) je zato dokazan za poljubno dolžino c > 0
centimetra. Da je `obseg` res vsota dolžin štirih stranic pravokotnika v ravnini, pove `obseg_rob`. Deljenje »p : a« je p / a.
Ni v Leanu: poskus z vrvico in keksi, risbe in simulacija, zgodbe (deska, prtiček, pekač, ploščice) kot besedilo;
izbira enote (»obseg merimo v cm, ploščino v cm²«) je opis, dokazana je le enakost cm · cm = cm² in pretvornik 10000;
»ista enota za obe stranici« in »najprej odloči: rob ali notranjost« sta navodili; možnosti kviza niso trditve lekcije.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_6.ObsegInPloscinaPravokotnikaInKvadrata

open MeasureTheory

/-- Obseg pravokotnika: pot po robu a, b, a, b. -/
def obseg (a b : ℝ) : ℝ := a + b + a + b

/-- Ploščina pravokotnika: mera množice [0, a] × [0, b]. -/
noncomputable def ploscina (a b : ℝ) : ℝ := (volume (Set.Icc 0 a ×ˢ Set.Icc 0 b : Set (ℝ × ℝ))).toReal

/-- Kvadratna mreža s `s` stolpci in `v` vrstami. -/
def mreza (s v : ℕ) : Finset (ℕ × ℕ) := Finset.range s ×ˢ Finset.range v

/-- Dolžinski enoti: centimeter je osnovna enota, meter je 100 centimetrov. -/
def cm : ℝ := 1

/-- 1 m = 100 cm. -/
def m : ℝ := 100 * cm

/-! ## Razlaga -/

/-- Razlaga (Obseg je rob): o = a + b + a + b = 2 · (a + b).
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#obseg-pravokotnika
besedilo: »$$o = a + b + a + b = 2 \cdot (a + b)$$« -/
theorem obseg_pravokotnika (a b : ℝ) : obseg a b = a + b + a + b ∧ a + b + a + b = 2 * (a + b) :=
  ⟨rfl, by ring⟩

/-- Obseg je vsota dolžin stranic pravokotnika z oglišči 0, a, a + bi, bi v ravnini.
pomozno -/
theorem obseg_rob {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) :
    dist (0 : ℂ) a + dist (a : ℂ) (a + b * Complex.I) + dist (a + b * Complex.I) (b * Complex.I) +
      dist (b * Complex.I) 0 = obseg a b := by
  simp only [Complex.dist_eq, obseg]
  rw [zero_sub, norm_neg, sub_add_cancel_left, norm_neg, add_sub_cancel_right, sub_zero, norm_mul, Complex.norm_I,
    Complex.norm_of_nonneg ha, Complex.norm_of_nonneg hb, mul_one]

example := obseg_rob (a := 4) (b := 3) (by norm_num) (by norm_num)

/-- Razlaga: pri kvadratu greš štirikrat po a, o = 4 · a.
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#obseg-kvadrata
besedilo: »Pri kvadratu greš štirikrat po $a$, zato $o = 4 \cdot a$.« -/
theorem obseg_kvadrata (a : ℝ) : obseg a a = a + a + a + a ∧ obseg a a = 4 * a :=
  ⟨rfl, by unfold obseg; ring⟩

/-- Razlaga (Zakaj množimo): mreža z a stolpci in b vrstami ima a · b kvadratkov, v vsaki vrsti jih je a; pri 4 × 3
so to 3 vrste po 4 kvadratke, skupaj 3 · 4 = 12.
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#stetje-kvadratkov
besedilo: »Vrste so $3$, v vsaki so $4$ kvadratki. Skupaj $3 \cdot 4 = 12$ kvadratkov, torej $12\,\text{cm}^2$. Na splošno je v pravokotniku $b$ vrst po $a$ kvadratkov« -/
theorem stetje_kvadratkov (a b : ℕ) :
    (mreza a b).card = b * a ∧ (∀ v ∈ Finset.range b, ((mreza a b).filter (·.2 = v)).card = a) ∧
      (mreza 4 3).card = 12 ∧ 3 * 4 = 12 := by
  refine ⟨by simp [mreza, mul_comm], fun v hv => ?_, by decide, by norm_num⟩
  have : (mreza a b).filter (·.2 = v) = Finset.range a ×ˢ {v} := by
    ext ⟨x, y⟩
    simp only [mreza, Finset.mem_filter, Finset.mem_product, Finset.mem_range, Finset.mem_singleton] at hv ⊢
    constructor
    · rintro ⟨⟨h1, _⟩, h3⟩; exact ⟨h1, h3⟩
    · rintro ⟨h1, rfl⟩; exact ⟨⟨h1, hv⟩, rfl⟩
  rw [this]; simp

example := (stetje_kvadratkov 4 3).2.1 2 (by decide)

/-- Razlaga: ploščina pravokotnika s stranicama a in b je p = a · b (dokazano z mero v ravnini).
besedilo-kratko: obrazec stoji v svoji vrstici
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#ploscina-pravokotnika
besedilo: »$$p = a \cdot b$$« -/
theorem ploscina_pravokotnika {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) : ploscina a b = a * b := by
  rw [ploscina, Measure.volume_eq_prod, Measure.prod_prod, Real.volume_Icc, Real.volume_Icc, sub_zero, sub_zero,
    ENNReal.toReal_mul, ENNReal.toReal_ofReal ha, ENNReal.toReal_ofReal hb]

example := ploscina_pravokotnika (a := 4) (b := 3) (by norm_num) (by norm_num)

/-- Razlaga: pri kvadratu je p = a · a = a².
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#ploscina-kvadrata
besedilo: »Pri kvadratu sta obe stranici $a$, zato $p = a \cdot a = a^2$.« -/
theorem ploscina_kvadrata {a : ℝ} (ha : 0 ≤ a) : ploscina a a = a * a ∧ a * a = a ^ 2 :=
  ⟨ploscina_pravokotnika ha ha, by ring⟩

example := ploscina_kvadrata (a := 32) (by norm_num)

/-- Razlaga: rob lika 4 × 3 meri 4 + 3 + 4 + 3 = 14, kar ni 12.
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#rob-4-3
besedilo: »Rob istega lika pa meri $4 + 3 + 4 + 3 = 14\,\text{cm}$.« -/
theorem rob_4_3 : obseg 4 3 = 4 + 3 + 4 + 3 ∧ (4 : ℝ) + 3 + 4 + 3 = 14 ∧ ploscina 4 3 = 12 := by
  refine ⟨rfl, by norm_num, ?_⟩
  norm_num [ploscina_pravokotnika]

/-- Razlaga (premisli): notranjost ima 3 vrste po 4 kvadratke, 3 · 4 = 12, vsota 4 + 3 = 7 pa šteje eno vrsto in en
stolpec.
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#zakaj-mnozimo
besedilo: »Vsota $4 + 3 = 7$ pove le, koliko kvadratkov je v eni vrsti in koliko v enem stolpcu. Notranjost ima $3$ cele vrste po $4$ kvadratke, zato je treba množiti: $3 \cdot 4 = 12$.« -/
theorem zakaj_mnozimo :
    ((mreza 4 3).filter (·.2 = 0)).card + ((mreza 4 3).filter (·.1 = 0)).card = 7 ∧ 4 + 3 = 7 ∧
      ((mreza 4 3).filter (·.2 = 0)).card = 4 ∧ ((mreza 4 3).filter (·.1 = 0)).card = 3 ∧
      (mreza 4 3).card = 3 * 4 ∧ 3 * 4 = 12 := by decide

/-- Tabela razlik, pravokotnik: o = 2 · (a + b), p = a · b.
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#tabela-pravokotnik
besedilo: »| pravokotnik | $o = 2 \cdot (a + b)$ | $p = a \cdot b$ |« -/
theorem tabela_pravokotnik {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) :
    obseg a b = 2 * (a + b) ∧ ploscina a b = a * b :=
  ⟨by unfold obseg; ring, ploscina_pravokotnika ha hb⟩

example := tabela_pravokotnik (a := 4) (b := 3) (by norm_num) (by norm_num)

/-- Tabela razlik, kvadrat: o = 4 · a, p = a².
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#tabela-kvadrat
besedilo: »| kvadrat | $o = 4 \cdot a$ | $p = a^2$ |« -/
theorem tabela_kvadrat {a : ℝ} (ha : 0 ≤ a) : obseg a a = 4 * a ∧ ploscina a a = a ^ 2 :=
  ⟨by unfold obseg; ring, by rw [ploscina_pravokotnika ha ha]; ring⟩

example := tabela_kvadrat (a := 32) (by norm_num)

/-- Razlaga (ista enota): 0,4 m = 40 cm.
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#ista-enota
besedilo: »Pekač, dolg $0{,}4\,\text{m}$ in širok $25\,\text{cm}$, najprej zapiši kot $40\,\text{cm}$ in $25\,\text{cm}$.« -/
theorem ista_enota (x y : ℝ) : (0.4 * m = x * cm ∧ 25 * cm = y * cm) ↔ (x = 40 ∧ y = 25) := by
  norm_num [m, cm, eq_comm]

/-- Razlaga (premisli o povečavi 4 × 3 na 8 × 6): obseg zraste s 14 na 28, torej se podvoji, ker je vsaka stranica
dvakrat daljša.
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#povecava-obseg
besedilo: »Obseg se podvoji: s $14\,\text{cm}$ na $28\,\text{cm}$, ker je vsaka stranica dvakrat daljša.« -/
theorem povecava_obseg :
    obseg 4 3 = 14 ∧ obseg 8 6 = 28 ∧ obseg 8 6 = 2 * obseg 4 3 ∧ (8 : ℝ) = 2 * 4 ∧ (6 : ℝ) = 2 * 3 := by
  norm_num [obseg]

/-- Razlaga (premisli o povečavi): ploščina zraste z 12 na 48, torej je štirikrat večja.
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#povecava-ploscina
besedilo: »Ploščina pa je štirikrat večja: z $12\,\text{cm}^2$ na $48\,\text{cm}^2$.« -/
theorem povecava_ploscina :
    ploscina 4 3 = 12 ∧ ploscina 8 6 = 48 ∧ ploscina 8 6 = 4 * ploscina 4 3 := by
  norm_num [ploscina_pravokotnika]

/-- Povzetek: če podvojiš obe stranici, se obseg podvoji, ploščina pa poveča štirikrat (za vsak pravokotnik).
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#podvojitev
besedilo: »Če podvojiš obe stranici, se obseg podvoji, ploščina pa poveča štirikrat.« -/
theorem podvojitev {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) :
    obseg (2 * a) (2 * b) = 2 * obseg a b ∧ ploscina (2 * a) (2 * b) = 4 * ploscina a b := by
  refine ⟨by unfold obseg; ring, ?_⟩
  rw [ploscina_pravokotnika ha hb, ploscina_pravokotnika (by linarith) (by linarith)]; ring

example := podvojitev (a := 4) (b := 3) (by norm_num) (by norm_num)

/-- Razlaga (Obratna naloga): pri a > 0 je p = a · b natanko tedaj, ko je b = p : a; iz obsega dobiš a + b = o : 2 in
nato b = o : 2 − a.
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#obratna-naloga
besedilo: »Ker je $p = a \cdot b$, drugo stranico dobiš z deljenjem: $b = p : a$. Če poznaš obseg pravokotnika in eno stranico, najprej izračunaš $a + b = o : 2$, nato odšteješ znano stranico.« -/
theorem obratna_naloga {a b : ℝ} (ha : 0 < a) (hb : 0 ≤ b) (p o : ℝ) :
    (p = ploscina a b ↔ b = p / a) ∧ (o = obseg a b ↔ a + b = o / 2) ∧ (o = obseg a b ↔ b = o / 2 - a) := by
  rw [ploscina_pravokotnika ha.le hb, eq_div_iff ha.ne', obseg]
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩,
    ⟨fun h => by linarith, fun h => by linarith⟩⟩

example := obratna_naloga (a := 40) (b := 30) (by norm_num) (by norm_num) 1200 140

/-! ## Rešeni primeri -/

/-- Primer 1, formuli: o = 2 · (a + b), p = a · b.
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#primer-1-formuli
besedilo: »$o = 2 \cdot (a + b)$, $\quad p = a \cdot b$« -/
theorem primer1_formuli {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) :
    obseg a b = 2 * (a + b) ∧ ploscina a b = a * b := tabela_pravokotnik ha hb

example := primer1_formuli (a := 30) (b := 20) (by norm_num) (by norm_num)

/-- Primer 1, korak 1: o = 2 · (30 + 20) = 2 · 50 = 100.
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#primer-1-obseg
besedilo: »Trak gre po robu, zato računamo obseg: $o = 2 \cdot (30 + 20) = 2 \cdot 50 = 100\,\text{cm}$.« -/
theorem primer1_obseg : obseg 30 20 = 100 := by
  calc obseg 30 20 = 2 * (30 + 20) := by norm_num [obseg]
    _ = 2 * 50 := by norm_num
    _ = 100 := by norm_num

/-- Primer 1, korak 2: p = 30 · 20 = 600.
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#primer-1-ploscina
besedilo: »Folija pokrije ploskev, zato računamo ploščino: $p = 30 \cdot 20 = 600\,\text{cm}^2$.« -/
theorem primer1_ploscina : ploscina 30 20 = 30 * 20 ∧ (30 : ℝ) * 20 = 600 :=
  ⟨ploscina_pravokotnika (by norm_num) (by norm_num), by norm_num⟩

/-- Primer 1, odgovor: obseg deske je 100, ploščina 600.
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#primer-1-odgovor
besedilo: »Odgovor: potrebuješ $100\,\text{cm}$ traku in $600\,\text{cm}^2$ folije.« -/
theorem primer1_odgovor : obseg 30 20 = 100 ∧ ploscina 30 20 = 600 := by
  norm_num [obseg, ploscina_pravokotnika]

/-- Primer 2, formule: o = 4 · a, p = a², 1 m = 100 cm.
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#primer-2-formule
besedilo: »$o = 4 \cdot a$, $\quad p = a^2$, $\quad 1\,\text{m} = 100\,\text{cm}$« -/
theorem primer2_formule {a : ℝ} (ha : 0 ≤ a) :
    obseg a a = 4 * a ∧ ploscina a a = a ^ 2 ∧ 1 * m = 100 * cm :=
  ⟨(tabela_kvadrat ha).1, (tabela_kvadrat ha).2, by rw [m, one_mul]⟩

example := primer2_formule (a := 32) (by norm_num)

/-- Primer 2, korak 1: o = 4 · 32 = 128.
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#primer-2-obseg
besedilo: »Čipka gre po robu, vse štiri stranice so enake: $o = 4 \cdot 32 = 128\,\text{cm}$.« -/
theorem primer2_obseg : obseg 32 32 = 4 * 32 ∧ (4 : ℝ) * 32 = 128 := by norm_num [obseg]

/-- Primer 2, korak 2: 128 cm = x m natanko tedaj, ko je x = 128 : 100 = 1,28.
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#primer-2-metri
besedilo: »zato delimo s $100$: $128\,\text{cm} = 1{,}28\,\text{m}$.« -/
theorem primer2_metri (x : ℝ) : (128 * cm = x * m ↔ x = 128 / 100) ∧ 128 * cm = 1.28 * m := by
  refine ⟨?_, by norm_num [m, cm]⟩
  simp only [m, cm, mul_one]
  constructor <;> intro h <;> linarith

/-- Primer 2, korak 3: p = 32 · 32 = 1024.
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#primer-2-ploscina
besedilo: »Ploščina: $p = 32 \cdot 32 = 1024\,\text{cm}^2$.« -/
theorem primer2_ploscina : ploscina 32 32 = 32 * 32 ∧ (32 : ℝ) * 32 = 1024 :=
  ⟨ploscina_pravokotnika (by norm_num) (by norm_num), by norm_num⟩

/-- Primer 3, formuli: b = p : a in o = 2 · (a + b) (a > 0).
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#primer-3-formuli
besedilo: »$b = p : a$, nato $o = 2 \cdot (a + b)$« -/
theorem primer3_formuli {a b : ℝ} (ha : 0 < a) (hb : 0 ≤ b) :
    b = ploscina a b / a ∧ obseg a b = 2 * (a + b) :=
  ⟨((obratna_naloga ha hb _ 0).1).mp rfl, (tabela_pravokotnik ha.le hb).1⟩

example := primer3_formuli (a := 40) (b := 30) (by norm_num) (by norm_num)

/-- Primer 3, korak 1: pekač dolžine 40 ima ploščino 1200 natanko tedaj, ko je širok b = 1200 : 40 = 30.
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#primer-3-sirina
besedilo: »Ploščina je $a \cdot b$, zato neznano stranico dobimo z deljenjem: $b = 1200 : 40 = 30\,\text{cm}$.« -/
theorem primer3_sirina {b : ℝ} (hb : 0 ≤ b) :
    (ploscina 40 b = 1200 ↔ b = 1200 / 40) ∧ (1200 : ℝ) / 40 = 30 := by
  refine ⟨?_, by norm_num⟩
  rw [ploscina_pravokotnika (by norm_num) hb]
  constructor <;> intro h <;> linarith

example := primer3_sirina (b := 30) (by norm_num)

/-- Primer 3, korak 2: preizkus 40 · 30 = 1200.
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#primer-3-preizkus
besedilo: »Preverimo: $40 \cdot 30 = 1200$, drži.« -/
theorem primer3_preizkus : (40 : ℝ) * 30 = 1200 ∧ ploscina 40 30 = 1200 := by
  norm_num [ploscina_pravokotnika]

/-- Primer 3, korak 3: o = 2 · (40 + 30) = 2 · 70 = 140.
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#primer-3-obseg
besedilo: »Zdaj poznamo obe stranici: $o = 2 \cdot (40 + 30) = 2 \cdot 70 = 140\,\text{cm}$.« -/
theorem primer3_obseg : obseg 40 30 = 140 := by
  calc obseg 40 30 = 2 * (40 + 30) := by norm_num [obseg]
    _ = 2 * 70 := by norm_num
    _ = 140 := by norm_num

/-- Primer 4, korak 1: 3 m = 300 cm.
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#primer-4-enota
besedilo: »Obe dolžini v isto enoto: $3\,\text{m} = 300\,\text{cm}$.« -/
theorem primer4_enota : 3 * m = 300 * cm := by norm_num [m, cm]

/-- Primer 4, korak 2: v vrsto dolžine 300 gre natanko 15 ploščic s stranico 20 (n · 20 = 300 ↔ n = 15).
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#primer-4-vrsta
besedilo: »V eno vrsto gre $300 : 20 = 15$ ploščic.« -/
theorem primer4_vrsta (n : ℕ) : 300 / 20 = 15 ∧ (n * 20 = 300 ↔ n = 15) := ⟨by norm_num, by omega⟩

/-- Primer 4, korak 3: vrst je 60 : 20 = 3 (n · 20 = 60 ↔ n = 3).
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#primer-4-vrste
besedilo: »Vrst je $60 : 20 = 3$.« -/
theorem primer4_vrste (n : ℕ) : 60 / 20 = 3 ∧ (n * 20 = 60 ↔ n = 3) := ⟨by norm_num, by omega⟩

/-- Primer 4, rešitev: 15 · 3 = 45 ploščic; ploščina pasu 300 · 60 = 18000, ploščice 20 · 20 = 400, 18000 : 400 = 45.
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#primer-4-ploscice
besedilo: »$15 \cdot 3 = 45$ ploščic. Enako dobiš s ploščinami, ker vsaka ploščica pokrije enako velik kos stene: pas meri $300 \cdot 60 = 18000\,\text{cm}^2$, ploščica $20 \cdot 20 = 400\,\text{cm}^2$, in $18000 : 400 = 45$.« -/
theorem primer4_ploscice :
    (mreza 15 3).card = 45 ∧ 15 * 3 = 45 ∧ ploscina 300 60 = 300 * 60 ∧ (300 : ℝ) * 60 = 18000 ∧
      ploscina 20 20 = 20 * 20 ∧ (20 : ℝ) * 20 = 400 ∧ (18000 : ℝ) / 400 = 45 ∧
      ploscina 300 60 = 45 * ploscina 20 20 := by
  refine ⟨by simp [mreza], by norm_num, ?_⟩
  norm_num [ploscina_pravokotnika]

/-! ## Pogoste napake in Povzetek -/

/-- Pogoste napake: obseg 6 × 4 je 2 · (6 + 4) = 20; vsota dveh stranic 10 je le polovica roba.
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#napaka-dve-stranici
besedilo: »Tako greš le po pol roba. Stranic so štiri: $o = 2 \cdot (6 + 4) = 20\,\text{cm}$.« -/
theorem napaka_dve_stranici : obseg 6 4 = 2 * (6 + 4) ∧ (2 : ℝ) * (6 + 4) = 20 ∧ (6 : ℝ) + 4 = obseg 6 4 / 2 := by
  norm_num [obseg]

/-- Pogoste napake: 20 × 20 in 30 × 10 imata oba obseg 80, ploščini pa 400 in 300.
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#napaka-enak-obseg
besedilo: »Ne drži: $20 \times 20$ in $30 \times 10$ imata oba obseg $80\,\text{cm}$, ploščini pa $400\,\text{cm}^2$ in $300\,\text{cm}^2$.« -/
theorem napaka_enak_obseg :
    obseg 20 20 = 80 ∧ obseg 30 10 = 80 ∧ ploscina 20 20 = 400 ∧ ploscina 30 10 = 300 := by
  norm_num [obseg, ploscina_pravokotnika]

/-- Pogoste napake: pravokotnik s ploščino 600 in stranico 30 ima drugo stranico natanko 600 : 30 = 20, ne 600 − 30.
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#napaka-odstevanje
besedilo: »Ploščina je produkt stranic, zato drugo stranico dobiš z deljenjem: $600 : 30 = 20$.« -/
theorem napaka_odstevanje {b : ℝ} (hb : 0 ≤ b) :
    (ploscina 30 b = 600 ↔ b = 600 / 30) ∧ (600 : ℝ) / 30 = 20 ∧ (600 : ℝ) - 30 ≠ 20 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  rw [ploscina_pravokotnika (by norm_num) hb]
  constructor <;> intro h <;> linarith

example := napaka_odstevanje (b := 20) (by norm_num)

/-- Povzetek: obseg je vsota vseh stranic, pri pravokotniku 2 · (a + b), pri kvadratu 4 · a.
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#povzetek-obseg
besedilo: »Obseg je dolžina roba, vsota vseh stranic. Pravokotnik: $o = 2 \cdot (a + b)$. Kvadrat: $o = 4 \cdot a$.« -/
theorem povzetek_obseg (a b : ℝ) :
    obseg a b = [a, b, a, b].sum ∧ obseg a b = 2 * (a + b) ∧ obseg a a = 4 * a := by
  refine ⟨by simp [obseg]; ring, by unfold obseg; ring, by unfold obseg; ring⟩

/-- Povzetek: ploščina pove, koliko enotskih kvadratkov pokrije lik (pri celih a, b je enaka številu kvadratkov
mreže); pravokotnik p = a · b, kvadrat p = a².
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#povzetek-ploscina
besedilo: »Ploščina pove, koliko kvadratkov pokrije lik. Pravokotnik: $p = a \cdot b$. Kvadrat: $p = a^2$.« -/
theorem povzetek_ploscina {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (s v : ℕ) :
    ploscina s v = (mreza s v).card ∧ ploscina a b = a * b ∧ ploscina a a = a ^ 2 := by
  refine ⟨?_, ploscina_pravokotnika ha hb, (tabela_kvadrat ha).2⟩
  rw [ploscina_pravokotnika s.cast_nonneg v.cast_nonneg]
  simp [mreza]

example := povzetek_ploscina (a := 4) (b := 3) (by norm_num) (by norm_num) 4 3

/-- Povzetek: neznana stranica je b = p : a (iz ploščine) ali b = o : 2 − a (iz obsega); a > 0.
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#povzetek-neznana
besedilo: »Neznana stranica: $b = p : a$ ali $b = o : 2 - a$.« -/
theorem povzetek_neznana {a b : ℝ} (ha : 0 < a) (hb : 0 ≤ b) :
    b = ploscina a b / a ∧ b = obseg a b / 2 - a :=
  ⟨((obratna_naloga ha hb _ 0).1).mp rfl, ((obratna_naloga ha hb 0 _).2.2).mp rfl⟩

example := povzetek_neznana (a := 40) (b := 30) (by norm_num) (by norm_num)

/-- Povzetek: enak obseg ne pomeni enake ploščine (obstajata pravokotnika z enakim obsegom in različnima ploščinama).
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#enak-obseg-ne-ploscina
besedilo: »Enak obseg ne pomeni enake ploščine.« -/
theorem enak_obseg_ne_ploscina :
    ¬ ∀ a b c d : ℝ, 0 < a → 0 < b → 0 < c → 0 < d → obseg a b = obseg c d → ploscina a b = ploscina c d := by
  intro h
  have := h 20 20 30 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num [obseg])
  norm_num [ploscina_pravokotnika] at this

/-! ## Drugače -/

/-- Na sliki: rob A je 6 + 2 + 6 + 2 = 16, rob B 4 + 4 + 4 + 4 = 16, robova sta enako dolga.
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#slika-robova
besedilo: »Pri A narediš $6 + 2 + 6 + 2 = 16$ korakov, pri B $4 + 4 + 4 + 4 = 16$ korakov. Robova sta enako dolga.« -/
theorem slika_robova :
    obseg 6 2 = 6 + 2 + 6 + 2 ∧ (6 : ℝ) + 2 + 6 + 2 = 16 ∧ obseg 4 4 = 4 + 4 + 4 + 4 ∧
      (4 : ℝ) + 4 + 4 + 4 = 16 ∧ obseg 6 2 = obseg 4 4 := by
  norm_num [obseg]

/-- Na sliki: A (6 × 2) ima 12 kvadratkov, B (4 × 4) jih ima 16; B ima večjo ploščino, obsega sta enaka.
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#slika-kvadratki
besedilo: »A jih ima $12$, B pa $16$. Kvadratni pekač sprejme več testa, čeprav ima enako dolg rob.« -/
theorem slika_kvadratki :
    (mreza 6 2).card = 12 ∧ (mreza 4 4).card = 16 ∧ ploscina 6 2 < ploscina 4 4 ∧ obseg 6 2 = obseg 4 4 :=
  ⟨by decide, by decide, by norm_num [ploscina_pravokotnika], by norm_num [obseg]⟩

/-- Iz vsakdanjega življenja: trak okrog slike 40 × 25 je 2 · (40 + 25) = 130.
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#okvir-slike
besedilo: »Potrebuješ $2 \cdot (40 + 25) = 130\,\text{cm}$ traku.« -/
theorem okvir_slike : obseg 40 25 = 2 * (40 + 25) ∧ (2 : ℝ) * (40 + 25) = 130 := by norm_num [obseg]

/-- Iz vsakdanjega življenja: soba 4 × 3 ima ploščino 4 · 3 = 12 in obseg 14.
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#soba
besedilo: »Soba meri $4\,\text{m} \times 3\,\text{m}$. Za parket potrebuješ $4 \cdot 3 = 12\,\text{m}^2$. Za letvice ob steni pa bi računal obseg, $14\,\text{m}$.« -/
theorem soba : ploscina 4 3 = 4 * 3 ∧ (4 : ℝ) * 3 = 12 ∧ obseg 4 3 = 14 := by
  norm_num [ploscina_pravokotnika, obseg]

/-- Bolj natančno: ko množimo dolžini x cm in y cm, se zmnoži tudi enota: x cm · y cm = (x · y) cm², cm · cm = cm².
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#enota-cm2
besedilo: »Ko množimo dolžino z dolžino, se zmnoži tudi enota: $\text{cm} \cdot \text{cm} = \text{cm}^2$.« -/
theorem enota_cm2 (x y e : ℝ) : (x * e) * (y * e) = (x * y) * e ^ 2 ∧ cm * cm = cm ^ 2 :=
  ⟨by ring, by ring⟩

/-- Bolj natančno: formuli za pravokotnik pri b = a dasta o = 2 · (a + a) = 4 · a in p = a · a = a².
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#kvadrat-poseben
besedilo: »Če v formulah za pravokotnik postaviš $b = a$, dobiš $o = 2 \cdot (a + a) = 4 \cdot a$ in $p = a \cdot a = a^2$.« -/
theorem kvadrat_poseben {a b : ℝ} (ha : 0 ≤ a) (h : b = a) :
    obseg a b = 2 * (a + a) ∧ 2 * (a + a) = 4 * a ∧ ploscina a b = a * a ∧ a * a = a ^ 2 := by
  subst h
  exact ⟨by unfold obseg; ring, by ring, ploscina_pravokotnika ha ha, by ring⟩

example := kvadrat_poseben (a := 32) (b := 32) (by norm_num) rfl

/-- Bolj natančno: centimeter je poljubna dolžina c > 0, meter M = 100 · c. Kvadrat s stranico M je sestavljen iz 100 vrst
po 100 kvadratkov s ploščino c²: 1 m² = 100 · 100 cm² = 10000 cm²; pretvornik ni 100.
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#kvadratni-meter
besedilo: »Ker je $1\,\text{m} = 100\,\text{cm}$, je kvadrat s stranico $1\,\text{m}$ sestavljen iz $100$ vrst po $100$ kvadratnih centimetrov: $1\,\text{m}^2 = 100 \cdot 100\,\text{cm}^2 = 10000\,\text{cm}^2$. Pretvornik za ploščino ni $100$, ampak $10000$.« -/
theorem kvadratni_meter {c M : ℝ} (hc : 0 < c) (hM : 1 * M = 100 * c) :
    ploscina M M = 1 * M ^ 2 ∧ (mreza 100 100).card = 100 * 100 ∧ ploscina M M = (mreza 100 100).card * ploscina c c ∧
      1 * M ^ 2 = 100 * 100 * c ^ 2 ∧ 100 * 100 * c ^ 2 = 10000 * c ^ 2 ∧ 1 * M ^ 2 ≠ 100 * c ^ 2 := by
  rw [one_mul] at hM
  subst hM
  have h : 0 ≤ 100 * c := by positivity
  rw [ploscina_pravokotnika h h, ploscina_pravokotnika hc.le hc.le]
  refine ⟨by ring, by simp [mreza], by simp [mreza]; ring, by ring, by ring, fun e => ?_⟩
  have : 0 < c ^ 2 := by positivity
  nlinarith

example := kvadratni_meter (c := 0.01) (M := 1) (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Kviz 1: o = 2 · (6 + 4) = 20, p = 6 · 4 = 24.
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#kviz-pladenj
besedilo: »$o = 2 \cdot (6 + 4) = 20\,\text{cm}$, $p = 6 \cdot 4 = 24\,\text{cm}^2$.« -/
theorem kviz_pladenj :
    obseg 6 4 = 2 * (6 + 4) ∧ (2 : ℝ) * (6 + 4) = 20 ∧ ploscina 6 4 = 6 * 4 ∧ (6 : ℝ) * 4 = 24 := by
  norm_num [ploscina_pravokotnika, obseg]

/-- Kviz 2: 38 in 21 se zaokrožita na desetice 40 in 20, 40 · 20 = 800, natančno 38 · 21 = 798.
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#kviz-deska
besedilo: »Zaokrožimo: $40 \cdot 20 = 800$. Natančno: $38 \cdot 21 = 798\,\text{cm}^2$.« -/
theorem kviz_deska :
    round ((38 : ℚ) / 10) * 10 = 40 ∧ round ((21 : ℚ) / 10) * 10 = 20 ∧ (40 : ℝ) * 20 = 800 ∧
      ploscina 38 21 = 38 * 21 ∧ (38 : ℝ) * 21 = 798 := by
  refine ⟨by norm_num [round_eq], by norm_num [round_eq], ?_⟩
  norm_num [ploscina_pravokotnika]

/-- Kviz 2: 118 je obseg deske.
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#kviz-deska-obseg
besedilo: »To je približno obseg deske ($118\,\text{cm}$), torej dolžina roba, ne ploščina.« -/
theorem kviz_deska_obseg : obseg 38 21 = 118 := by norm_num [obseg]

/-- Kviz 3: 20 · 20 = 400, 30 · 10 = 300 pri enakem obsegu 80.
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#kviz-testo
besedilo: »Enak rob ne pomeni enake notranjosti. Preštej kvadratke: $20 \cdot 20 = 400$, $30 \cdot 10 = 300$.« -/
theorem kviz_testo :
    obseg 20 20 = obseg 30 10 ∧ (mreza 20 20).card ≠ (mreza 30 10).card ∧ (mreza 20 20).card = 20 * 20 ∧
      20 * 20 = 400 ∧ (mreza 30 10).card = 30 * 10 ∧ 30 * 10 = 300 := by
  refine ⟨by norm_num [obseg], ?_⟩
  simp [mreza]

/-- Kviz 3 (splošno): pri enakem obsegu ima kvadrat s stranico s večjo ploščino kot pravokotnik z a ≠ b.
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#kvadrat-najvecja-ploscina
besedilo: »Pri enakem obsegu ima kvadrat večjo ploščino kot podolgovat pravokotnik.« -/
theorem kvadrat_najvecja_ploscina {a b s : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hs : 0 ≤ s) (hab : a ≠ b)
    (h : obseg a b = obseg s s) : ploscina a b < ploscina s s := by
  rw [ploscina_pravokotnika ha hb, ploscina_pravokotnika hs hs]
  have h1 : s = (a + b) / 2 := by unfold obseg at h; linarith
  have h2 : 0 < (a - b) ^ 2 := by positivity [sub_ne_zero.mpr hab]
  rw [h1]; nlinarith

example := kvadrat_najvecja_ploscina (a := 30) (b := 10) (s := 20) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num [obseg])

/-- Kviz 4: pri a = 30 in p = 600 je b = p : a = 600 : 30 = 20; preizkus 30 · 20 = 600.
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#kviz-sirina
besedilo: »$b = p : a = 600 : 30 = 20\,\text{cm}$. Preizkus: $30 \cdot 20 = 600$.« -/
theorem kviz_sirina {b : ℝ} (hb : 0 ≤ b) (hp : ploscina 30 b = 600) :
    b = ploscina 30 b / 30 ∧ b = 600 / 30 ∧ (600 : ℝ) / 30 = 20 ∧ (30 : ℝ) * 20 = 600 := by
  have h := (primer3_formuli (a := 30) (by norm_num) hb).1
  exact ⟨h, by rw [← hp]; exact h, by norm_num, by norm_num⟩

example := kviz_sirina (b := 20) (by norm_num) (by norm_num [ploscina_pravokotnika])

/-- Kviz 5: ob stranici 24 gredo 24 : 6 = 4 koščki, vrst je 4, skupaj 4 · 4 = 16; s ploščinami 576 : 36 = 16.
trditev: MAT-OS-6/obseg-in-ploscina-pravokotnika-in-kvadrata#kviz-kolac
besedilo: »Ob stranici gredo $24 : 6 = 4$ koščki, vrst je $4$, skupaj $4 \cdot 4 = 16$. S ploščinami: $576 : 36 = 16$.« -/
theorem kviz_kolac :
    24 / 6 = 4 ∧ (mreza (24 / 6) (24 / 6)).card = 4 * 4 ∧ 4 * 4 = 16 ∧ ploscina 24 24 = 576 ∧ ploscina 6 6 = 36 ∧
      (576 : ℝ) / 36 = 16 := by
  refine ⟨by norm_num, by decide, by norm_num, ?_⟩
  norm_num [ploscina_pravokotnika]

end Evklid.Lekcije.MAT_OS_6.ObsegInPloscinaPravokotnikaInKvadrata
