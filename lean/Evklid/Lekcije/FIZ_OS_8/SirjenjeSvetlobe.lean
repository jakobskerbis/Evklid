/-
vir: content/lessons/FIZ-OS-8/sirjenje-svetlobe.md
sha256: bb5a4ed52dee91e5024bedc691297334456352486f77124b985738ac257930b9
Model: dolžine so realna števila v metrih (m = 1, cm = m/100). Svetloba se širi premočrtno (privzet zakon lekcije). Majhno
svetilo je točka v izhodišču, predmet je navpična daljica [y₁, y₂] na razdalji a, zaslon je navpična premica na razdalji b;
senca (`Senca`) je množica točk Y zaslona, za katere daljica od svetila do (b, Y) na razdalji a zadene predmet. Velikost
sence `velikostSence h a b` je dolžina te množice (Lebesgueova mera) za predmet višine h; obrazec h·b/a je iz tega izpeljan.
Žogica je predstavljena s premerom kot
daljico, vzporedno z zaslonom (prava krogla da za manj kot 1 % večjo senco, tega izrek ne zajame). Veliko svetilo je daljica [−r, r] v izhodišču; senca je tam, kamor ne sveti nobena njegova točka, polsenca, kamor sveti le del.
Sončni žarki so vzporedni: žarek pada q enot na enoto vodoravne poti (q > 0), senca navpičnega predmeta višine h na vodoravnih
tleh je dolžina s, na kateri se žarek čez vrh spusti do tal. »Približno« je meja napake, zapisana v izreku.
Ni v Leanu: kaj je svetilo ali osvetljeno telo, premočrtno širjenje svetlobe samo (izkustveno), kako vidimo, mrki in Lunine mene,
vidnost ISS, poskusi s slamico in kartoni, simulacija, Eratostenova meritev obsega, zgodovina, zgodbe in risbe.
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false
set_option linter.unreachableTactic false
set_option linter.unusedTactic false
set_option linter.unnecessarySeqFocus false

namespace Evklid.Lekcije.FIZ_OS_8.SirjenjeSvetlobe

/-- meter -/
noncomputable def m : ℝ := 1
/-- centimeter -/
noncomputable def cm : ℝ := m / 100

/-- Senca predmeta [y₁, y₂] na razdalji a na zaslonu na razdalji b: točke Y, do katerih gre daljica iz izhodišča
(točke (t·b, t·Y), 0 ≤ t ≤ 1) skozi predmet. -/
def Senca (a b y₁ y₂ : ℝ) : Set ℝ := {Y | ∃ t : ℝ, 0 ≤ t ∧ t ≤ 1 ∧ t * b = a ∧ y₁ ≤ t * Y ∧ t * Y ≤ y₂}

/-- Velikost sence predmeta višine h (spodnji rob na višini optične osi). -/
noncomputable def velikostSence (h a b : ℝ) : ℝ := (MeasureTheory.volume (Senca a b 0 h)).toReal

/-- Senca je daljica med žarkoma skozi robova predmeta.
pomozno -/
theorem senca_daljica (a b y₁ y₂ : ℝ) (ha : 0 < a) (hab : a ≤ b) :
    Senca a b y₁ y₂ = Set.Icc (y₁ * (b / a)) (y₂ * (b / a)) := by
  have hb : 0 < b := ha.trans_le hab
  ext Y
  constructor
  · rintro ⟨t, -, -, h, h₁, h₂⟩
    have ht : t = a / b := by rw [← h]; field_simp
    subst ht
    constructor
    · calc y₁ * (b / a) ≤ a / b * Y * (b / a) := mul_le_mul_of_nonneg_right h₁ (by positivity)
        _ = Y := by field_simp
    · calc Y = a / b * Y * (b / a) := by field_simp
        _ ≤ _ := mul_le_mul_of_nonneg_right h₂ (by positivity)
  · rintro ⟨h₁, h₂⟩
    refine ⟨a / b, by positivity, (div_le_one hb).mpr hab, by field_simp, ?_, ?_⟩
    · calc y₁ = a / b * (y₁ * (b / a)) := by field_simp
        _ ≤ _ := mul_le_mul_of_nonneg_left h₁ (by positivity)
    · calc a / b * Y ≤ a / b * (y₂ * (b / a)) := mul_le_mul_of_nonneg_left h₂ (by positivity)
        _ = y₂ := by field_simp

/-- Dolžina sence je (y₂ − y₁)·b/a, ne glede na lego predmeta.
pomozno -/
theorem dolzina (a b y₁ y₂ : ℝ) (ha : 0 < a) (hab : a ≤ b) (hy : y₁ ≤ y₂) :
    (MeasureTheory.volume (Senca a b y₁ y₂)).toReal = (y₂ - y₁) * (b / a) := by
  have hb : 0 < b := ha.trans_le hab
  rw [senca_daljica a b y₁ y₂ ha hab, Real.volume_Icc, ENNReal.toReal_ofReal]
  · ring
  · have := mul_le_mul_of_nonneg_right hy (by positivity : 0 ≤ b / a)
    linarith

/-- Obrazec za velikost sence.
pomozno -/
theorem velikost (h a b : ℝ) (hh : 0 ≤ h) (ha : 0 < a) (hab : a ≤ b) : velikostSence h a b = h * (b / a) := by
  unfold velikostSence
  rw [dolzina a b 0 h ha hab hh, sub_zero]

/-! ## Razlaga -/

/-- Senca: spodnji in zgornji rob sence sta točki, kjer žarka skozi robova predmeta (a, y₁) in (a, y₂) zadeneta zaslon.
trditev: FIZ-OS-8/sirjenje-svetlobe#rob
besedilo: »Njen rob določata žarka, ki gresta tik mimo robov telesa.« -/
theorem rob (a b y₁ y₂ : ℝ) (ha : 0 < a) (hab : a ≤ b) (hy : y₁ ≤ y₂) :
    IsLeast (Senca a b y₁ y₂) (y₁ * (b / a)) ∧ IsGreatest (Senca a b y₁ y₂) (y₂ * (b / a)) ∧
    a / b * (y₁ * (b / a)) = y₁ ∧ a / b * (y₂ * (b / a)) = y₂ := by
  have hb : 0 < b := ha.trans_le hab
  have hle : y₁ * (b / a) ≤ y₂ * (b / a) := mul_le_mul_of_nonneg_right hy (by positivity)
  rw [senca_daljica a b y₁ y₂ ha hab]
  exact ⟨isLeast_Icc hle, isGreatest_Icc hle, by field_simp, by field_simp⟩

example := rob 0.2 0.6 0 0.04 (by norm_num) (by norm_num) (by norm_num)

/-- Tabela: karton 4 cm, zaslon 60 cm, karton na 15, 20 in 30 cm.
trditev: FIZ-OS-8/sirjenje-svetlobe#tabela
besedilo: »| $15$ | $16$ | $4$-krat | | $20$ | $12$ | $3$-krat | | $30$ | $8$ | $2$-krat |« -/
theorem tabela : ∀ p ∈ ([(15, 16, 4), (20, 12, 3), (30, 8, 2)] : List (ℝ × ℝ × ℝ)),
    velikostSence (4 * cm) (p.1 * cm) (60 * cm) = p.2.1 * cm ∧ p.2.1 * cm = p.2.2 * (4 * cm) := by
  intro p hp
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
  rcases hp with rfl | rfl | rfl <;> rw [velikost _ _ _ (by norm_num [m, cm]) (by norm_num [m, cm]) (by norm_num [m, cm])] <;>
    norm_num [m, cm]

example := tabela (15, 16, 4) (by simp)

/-- Bližje svetilu je predmet (a₁ < a₂), večja je senca; razmerje sence in predmeta je razmerje razdalj.
trditev: FIZ-OS-8/sirjenje-svetlobe#blizje
besedilo: »Bliže svetilki je karton, večja je senca. Poglej še prvo vrstico: zaslon je od svetilke $4$-krat dlje kot karton ($60 : 15 = 4$), in senca je $4$-krat večja od kartona. Tako je v vsaki vrstici.« -/
theorem blizje (h a₁ a₂ b : ℝ) (hh : 0 < h) (h₁ : 0 < a₁) (h₁₂ : a₁ < a₂) (h₂ : a₂ ≤ b) :
    velikostSence h a₂ b < velikostSence h a₁ b ∧ (60 : ℝ) / 15 = 4 ∧
    velikostSence (4 * cm) (15 * cm) (60 * cm) = 4 * (4 * cm) ∧ velikostSence h a₁ b / h = b / a₁ := by
  have hb : 0 < b := by linarith
  rw [velikost h a₂ b hh.le (h₁.trans h₁₂) h₂, velikost h a₁ b hh.le h₁ (by linarith),
    velikost _ _ _ (by norm_num [m, cm]) (by norm_num [m, cm]) (by norm_num [m, cm])]
  refine ⟨mul_lt_mul_of_pos_left (div_lt_div_of_pos_left hb h₁ h₁₂) hh, by norm_num, by norm_num [m, cm], by field_simp⟩

example := blizje 4 15 20 60 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Razmerje: predmet višine h > 0 na a, zaslon na b ≥ a > 0, za poljubno lego predmeta (spodnji rob y).
trditev: FIZ-OS-8/sirjenje-svetlobe#razmerje
besedilo: »$$\frac{H}{h} = \frac{b}{a}$$« -/
theorem razmerje (H h a b y : ℝ) (hh : 0 < h) (ha : 0 < a) (hab : a ≤ b)
    (hH : H = (MeasureTheory.volume (Senca a b y (y + h))).toReal) : H / h = b / a := by
  rw [hH, dolzina a b y (y + h) ha hab (by linarith)]
  field_simp; ring

example := razmerje _ 4 15 60 1 (by norm_num) (by norm_num) (by norm_num) rfl

/-- Razdalja med žarkoma skozi robova [y₁, y₂] na oddaljenosti x od svetila je premo sorazmerna z x.
trditev: FIZ-OS-8/sirjenje-svetlobe#razhajanje
besedilo: »žarka mimo robov se razhajata enakomerno, kot kraka črke V.« -/
theorem razhajanje (y₁ y₂ a x : ℝ) (hy : y₁ < y₂) (ha : 0 < a) : y₂ / a * x - y₁ / a * x = (y₂ - y₁) / a * x ∧
    0 < (y₂ - y₁) / a := ⟨by ring, div_pos (by linarith) ha⟩

example := razhajanje 0 4 15 60 (by norm_num) (by norm_num)

/-- Premisli: karton na 40 cm.
trditev: FIZ-OS-8/sirjenje-svetlobe#karton-40
besedilo: »Manjša: $6\,\text{cm}$. Zaslon je od svetilke $\dfrac{60}{40} = 1{,}5$-krat dlje kot karton, zato je senca $1{,}5$-krat večja od $4\,\text{cm}$.« -/
theorem karton_40 : velikostSence (4 * cm) (40 * cm) (60 * cm) = 6 * cm ∧ 6 * cm < 8 * cm ∧ (60 : ℝ) / 40 = 1.5 ∧
    velikostSence (4 * cm) (40 * cm) (60 * cm) = 1.5 * (4 * cm) := by
  rw [velikost _ _ _ (by norm_num [m, cm]) (by norm_num [m, cm]) (by norm_num [m, cm])]
  norm_num [m, cm]

/-- Zastrta: žarek iz točke s velikega svetila do točke Y zaslona gre na razdalji a skozi oviro [−k, k]. -/
def Zastrta (a b k s Y : ℝ) : Prop := |s + (Y - s) * (a / b)| ≤ k

/-- Polsenca: svetilo [−r, r] (r > 0), ovira [−k, k] na a, zaslon na b > a. Do točke Y ne pride svetloba z nobenega dela
svetila natanko, ko je |Y|·a/b + r·(1 − a/b) ≤ k (senca); vsaj del svetila je zakrit natanko, ko je |Y|·a/b ≤ k + r·(1 − a/b).
Pas med mejama je polsenca; senca je manjša od območja, kjer je kaj zakrito.
trditev: FIZ-OS-8/sirjenje-svetlobe#polsenca
besedilo: »Za oviro je prostor, kamor ne pride svetloba z nobenega dela Sonca: tam je **senca**. Okoli nje je pas, kamor sveti le del Sonca: to je **polsenca**« -/
theorem polsenca (a b k r Y : ℝ) (ha : 0 < a) (hab : a < b) (hk : 0 ≤ k) (hr : 0 < r) :
    ((∀ s, |s| ≤ r → Zastrta a b k s Y) ↔ |Y| * (a / b) + r * (1 - a / b) ≤ k) ∧
    ((∃ s, |s| ≤ r ∧ Zastrta a b k s Y) ↔ |Y| * (a / b) ≤ k + r * (1 - a / b)) ∧
    k - r * (1 - a / b) < k + r * (1 - a / b) := by
  have hb : 0 < b := ha.trans hab
  obtain ⟨u, hu⟩ : ∃ u, u = a / b := ⟨_, rfl⟩
  have hu0 : 0 < u := by rw [hu]; positivity
  have hu1 : u < 1 := by rw [hu]; exact (div_lt_one hb).mpr hab
  unfold Zastrta
  rw [← hu]
  have hw : 0 < 1 - u := by linarith
  have e : ∀ s, s + (Y - s) * u = s * (1 - u) + Y * u := fun s => by ring
  simp only [e]
  have hrw : 0 < r * (1 - u) := by positivity
  refine ⟨⟨fun h => ?_, fun h s hs => ?_⟩, ⟨?_, fun h => ?_⟩, by linarith⟩
  · rcases le_total 0 Y with hY | hY
    · have := (abs_le.mp (h r (by rw [abs_of_pos hr]))).2
      rw [abs_of_nonneg hY]; linarith
    · have := (abs_le.mp (h (-r) (by rw [abs_neg, abs_of_pos hr]))).1
      rw [abs_of_nonpos hY]; linarith
  · calc |s * (1 - u) + Y * u| ≤ |s * (1 - u)| + |Y * u| := abs_add_le _ _
      _ = |s| * (1 - u) + |Y| * u := by rw [abs_mul, abs_mul, abs_of_pos hw, abs_of_pos hu0]
      _ ≤ r * (1 - u) + |Y| * u := by have := mul_le_mul_of_nonneg_right hs hw.le; linarith
      _ ≤ k := by linarith
  · rintro ⟨s, hs, h⟩
    have h1 : |Y * u| ≤ |s * (1 - u) + Y * u| + |s * (1 - u)| := by
      have := abs_sub (s * (1 - u) + Y * u) (s * (1 - u))
      rwa [add_sub_cancel_left] at this
    rw [abs_mul Y, abs_mul s, abs_of_pos hw, abs_of_pos hu0] at h1
    have := mul_le_mul_of_nonneg_right hs hw.le
    linarith
  · rcases le_total (|Y| * u) (r * (1 - u)) with h1 | h1
    · refine ⟨-(Y * u) / (1 - u), ?_, ?_⟩
      · rw [abs_div, abs_neg, abs_mul, abs_of_pos hu0, abs_of_pos hw, div_le_iff₀ hw]; exact h1
      · rw [div_mul_cancel₀ _ hw.ne', neg_add_cancel, abs_zero]; exact hk
    · rcases le_total 0 Y with hY | hY
      · refine ⟨-r, by rw [abs_neg, abs_of_pos hr], ?_⟩
        rw [abs_of_nonneg hY] at h h1
        rw [abs_le]; constructor <;> linarith
      · refine ⟨r, by rw [abs_of_pos hr], ?_⟩
        rw [abs_of_nonpos hY] at h h1
        rw [abs_le]; constructor <;> linarith

example := polsenca 1 2 3 0.5 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Primer 2: Lunina senca -/

/-- Primer 2, obrazec.
trditev: FIZ-OS-8/sirjenje-svetlobe#luna-obrazec
besedilo: »$\dfrac{H}{h} = \dfrac{b}{a}$, torej $H = h \cdot \dfrac{b}{a}$« -/
theorem luna_obrazec (H h a b : ℝ) (hh : 0 < h) (ha : 0 < a) (hab : a ≤ b) (hH : H = velikostSence h a b) :
    H / h = b / a ∧ H = h * (b / a) := by
  rw [hH, velikost h a b hh.le ha hab]
  exact ⟨by field_simp, rfl⟩

example := luna_obrazec _ 6 40 120 (by norm_num) (by norm_num) (by norm_num) rfl

/-- Primer 2, 1. korak.
trditev: FIZ-OS-8/sirjenje-svetlobe#luna-1
besedilo: »Kolikokrat je zaslon dlje od žarnice kot žogica: $\dfrac{120}{40} = 3$.« -/
theorem luna_1 : 120 * cm / (40 * cm) = 120 / 40 ∧ (120 : ℝ) / 40 = 3 := by norm_num [m, cm]

/-- Primer 2, 2. korak.
trditev: FIZ-OS-8/sirjenje-svetlobe#luna-2
besedilo: »Žogico obravnavamo kot raven krog, vzporeden z zaslonom. Senca je zato $3$-krat večja od žogice: $H = 6 \cdot 3 = 18$, torej $18\,\text{cm}$.« -/
theorem luna_2 : velikostSence (6 * cm) (40 * cm) (120 * cm) = 3 * (6 * cm) ∧ (6 : ℝ) * 3 = 18 ∧
    velikostSence (6 * cm) (40 * cm) (120 * cm) = 18 * cm := by
  rw [velikost _ _ _ (by norm_num [m, cm]) (by norm_num [m, cm]) (by norm_num [m, cm])]
  norm_num [m, cm]

/-- Primer 2, odgovor, za žogico poljubne lege (spodnji rob y).
trditev: FIZ-OS-8/sirjenje-svetlobe#luna-3
besedilo: »Odgovor: senca na zaslonu ima premer približno $18\,\text{cm}$.« -/
theorem luna_3 (y : ℝ) : (MeasureTheory.volume (Senca (40 * cm) (120 * cm) y (y + 6 * cm))).toReal = 18 * cm := by
  rw [dolzina _ _ _ _ (by norm_num [m, cm]) (by norm_num [m, cm]) (by norm_num [m, cm])]
  norm_num [m, cm]

/-! ## Primer 3: zvonik -/

/-- Žarek čez vrh višine h pada q na enoto poti in doseže tla (višina 0) na razdalji s: `h - q * s = 0`. -/
def SencaNaTleh (q h s : ℝ) : Prop := h - q * s = 0

/-- Primer 3, obrazec: isti q > 0 (vzporedni žarki) za palico in zvonik.
trditev: FIZ-OS-8/sirjenje-svetlobe#zvonik-obrazec
besedilo: »Sončni žarki so vzporedni, zato je razmerje $\dfrac{\text{senca}}{\text{višina}}$ za vse predmete enako: $h_\text{z} = \dfrac{s_\text{z}}{s_\text{p} : h_\text{p}}$« -/
theorem zvonik_obrazec (q hp sp hz sz : ℝ) (hq : 0 < q) (hhp : 0 < hp) (hhz : 0 < hz) (p : SencaNaTleh q hp sp)
    (z : SencaNaTleh q hz sz) : sz / hz = sp / hp ∧ hz = sz / (sp / hp) := by
  unfold SencaNaTleh at *
  have e₁ : hp = q * sp := by linarith
  have e₂ : hz = q * sz := by linarith
  have h₁ : 0 < sp := by rw [e₁] at hhp; exact (pos_iff_pos_of_mul_pos hhp).mp hq
  have h₂ : 0 < sz := by rw [e₂] at hhz; exact (pos_iff_pos_of_mul_pos hhz).mp hq
  rw [e₁, e₂]
  constructor <;> field_simp

example := zvonik_obrazec 0.625 1 1.6 15 24 (by norm_num) (by norm_num) (by norm_num) (by norm_num [SencaNaTleh])
  (by norm_num [SencaNaTleh])

/-- Primer 3, 1. korak: pri istem q je kot sence isti, zato je dolžina sence h/q za vsak predmet.
trditev: FIZ-OS-8/sirjenje-svetlobe#zvonik-1
besedilo: »Oba predmeta zato mečeta senco pod istim kotom.« -/
theorem zvonik_1 (q h₁ s₁ h₂ s₂ : ℝ) (hq : 0 < q) (p : SencaNaTleh q h₁ s₁) (z : SencaNaTleh q h₂ s₂) :
    s₁ = h₁ / q ∧ s₂ = h₂ / q := by
  unfold SencaNaTleh at *
  constructor
  · rw [eq_div_iff hq.ne']; linarith
  · rw [eq_div_iff hq.ne']; linarith

example := zvonik_1 0.625 1 1.6 15 24 (by norm_num) (by norm_num [SencaNaTleh]) (by norm_num [SencaNaTleh])

/-- Primer 3, 2. korak.
trditev: FIZ-OS-8/sirjenje-svetlobe#zvonik-2
besedilo: »Senca palice je $\dfrac{1{,}6}{1{,}0} = 1{,}6$-krat daljša od palice.« -/
theorem zvonik_2 : 1.6 * m / (1.0 * m) = 1.6 ∧ 1.6 * m = 1.6 * (1.0 * m) := by norm_num [m, cm]

/-- Primer 3, 3. korak.
trditev: FIZ-OS-8/sirjenje-svetlobe#zvonik-3
besedilo: »Enako velja za zvonik, zato njegovo višino dobimo z deljenjem: $\dfrac{24}{1{,}6} = 15$, torej $15\,\text{m}$.« -/
theorem zvonik_3 (h : ℝ) (e : 24 * m = 1.6 * h) : h = 24 * m / 1.6 ∧ (24 : ℝ) / 1.6 = 15 ∧ h = 15 * m := by
  norm_num [m, cm] at *
  linarith

example := zvonik_3 15 (by norm_num [m, cm])

/-- Primer 3, 4. korak.
trditev: FIZ-OS-8/sirjenje-svetlobe#zvonik-4
besedilo: »Preizkus: $15\,\text{m} \cdot 1{,}6 = 24\,\text{m}$, kar je izmerjena senca.« -/
theorem zvonik_4 : 15 * m * 1.6 = 24 * m := by norm_num [m, cm]

/-- Primer 3, odgovor iz podatkov naloge.
trditev: FIZ-OS-8/sirjenje-svetlobe#zvonik-5
besedilo: »Odgovor: zvonik je visok $15\,\text{m}$.« -/
theorem zvonik_5 (q h : ℝ) (p : SencaNaTleh q (1.0 * m) (1.6 * m)) (z : SencaNaTleh q h (24 * m)) : h = 15 * m := by
  norm_num [m, cm, SencaNaTleh] at *
  linarith

example := zvonik_5 0.625 15 (by norm_num [m, cm, SencaNaTleh]) (by norm_num [m, cm, SencaNaTleh])

/-! ## Primer 4: kam postaviti žogico -/

/-- Primer 4, obrazec.
trditev: FIZ-OS-8/sirjenje-svetlobe#zogica-obrazec
besedilo: »$\dfrac{H}{h} = \dfrac{b}{a}$, torej $a = \dfrac{b}{H : h}$« -/
theorem zogica_obrazec (H h a b : ℝ) (hh : 0 < h) (ha : 0 < a) (hab : a ≤ b) (hH : H = velikostSence h a b) :
    H / h = b / a ∧ a = b / (H / h) := by
  have hb : 0 < b := ha.trans_le hab
  have e := (luna_obrazec H h a b hh ha hab hH).1
  refine ⟨e, ?_⟩
  rw [e]; field_simp

example := zogica_obrazec _ 5 25 100 (by norm_num) (by norm_num) (by norm_num) rfl

/-- Primer 4, 1. korak.
trditev: FIZ-OS-8/sirjenje-svetlobe#zogica-1
besedilo: »Senca naj bo $\dfrac{20}{5} = 4$-krat večja od žogice.« -/
theorem zogica_1 : 20 * cm / (5 * cm) = 20 / 5 ∧ (20 : ℝ) / 5 = 4 := by norm_num [m, cm]

/-- Primer 4, 2. korak in 3. korak: senca 20 cm natanko, ko je zaslon štirikrat dlje.
trditev: FIZ-OS-8/sirjenje-svetlobe#zogica-2
besedilo: »Torej mora biti zaslon $4$-krat dlje od žarnice kot žogica.« -/
theorem zogica_2 (a : ℝ) (ha : 0 < a) (hab : a ≤ 100 * cm) :
    velikostSence (5 * cm) a (100 * cm) = 20 * cm ↔ 100 * cm = 4 * a := by
  rw [velikost _ _ _ (by norm_num [m, cm]) ha hab]
  norm_num [m, cm]
  field_simp
  constructor <;> intro h <;> linarith

example := zogica_2 0.25 (by norm_num) (by norm_num [m, cm])

/-- Primer 4, izid in preizkus.
trditev: FIZ-OS-8/sirjenje-svetlobe#zogica-3
besedilo: »$a = \dfrac{100\,\text{cm}}{4} = 25\,\text{cm}$. Preizkus: $5\,\text{cm} \cdot \dfrac{100}{25} = 20\,\text{cm}$. (Tudi tu je žogica raven krog, vzporeden z zaslonom.)« -/
theorem zogica_3 (a : ℝ) (ha : 0 < a) (hab : a ≤ 100 * cm) (h : velikostSence (5 * cm) a (100 * cm) = 20 * cm) :
    a = 100 * cm / 4 ∧ 100 * cm / 4 = 25 * cm ∧ 5 * cm * (100 / 25) = 20 * cm := by
  have e := (zogica_2 a ha hab).mp h
  exact ⟨by linarith, by norm_num [m, cm], by norm_num [m, cm]⟩

example := zogica_3 (25 * cm) (by norm_num [m, cm]) (by norm_num [m, cm])
  ((zogica_2 _ (by norm_num [m, cm]) (by norm_num [m, cm])).mpr (by norm_num [m, cm]))

/-! ## Pogoste napake in povzetek -/

/-- Napaka 3: pri manjši razdalji a₁ < a₂ je naklon med žarkoma (h/a) večji in senca večja.
trditev: FIZ-OS-8/sirjenje-svetlobe#napaka-blizje
besedilo: »Ko oviro približaš svetilu, se žarka mimo njenih robov bolj razpreta in senca na zaslonu se poveča.« -/
theorem napaka_blizje (h a₁ a₂ b : ℝ) (hh : 0 < h) (h₁ : 0 < a₁) (h₁₂ : a₁ < a₂) (h₂ : a₂ ≤ b) :
    h / a₂ < h / a₁ ∧ velikostSence h a₂ b < velikostSence h a₁ b :=
  ⟨div_lt_div_of_pos_left hh h₁ h₁₂, (blizje h a₁ a₂ b hh h₁ h₁₂ h₂).1⟩

example := napaka_blizje 4 15 20 60 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: razmerje in odvisnost od razdalje a.
trditev: FIZ-OS-8/sirjenje-svetlobe#povzetek
besedilo: »Pri majhnem svetilu je $\dfrac{H}{h} = \dfrac{b}{a}$: bliže svetilu, večja senca.« -/
theorem povzetek (h a b : ℝ) (hh : 0 < h) (ha : 0 < a) (hab : a ≤ b) : velikostSence h a b / h = b / a ∧
    ∀ a', 0 < a' → a' < a → velikostSence h a b < velikostSence h a' b :=
  ⟨(luna_obrazec _ h a b hh ha hab rfl).1, fun a' h' h'' => (blizje h a' a b hh h' h'' hab).1⟩

example := (povzetek 4 20 60 (by norm_num) (by norm_num) (by norm_num)).2 15 (by norm_num) (by norm_num)

/-! ## Drugače -/

/-- Korak 2 in 3: 75 cm je trikrat 25 cm.
trditev: FIZ-OS-8/sirjenje-svetlobe#koraki-3
besedilo: »**Kolikokrat dlje je zaslon?** $\dfrac{75}{25} = 3$.« -/
theorem koraki_3 : 75 * cm / (25 * cm) = 75 / 25 ∧ (75 : ℝ) / 25 = 3 := by norm_num [m, cm]

/-- Korak 4: predmet 2 cm na 25 cm, zaslon na 75 cm.
trditev: FIZ-OS-8/sirjenje-svetlobe#koraki-4
besedilo: »**Tolikokrat povečaj predmet.** $H = 2 \cdot 3 = 6$, torej je senca visoka $6\,\text{cm}$.« -/
theorem koraki_4 : velikostSence (2 * cm) (25 * cm) (75 * cm) = 3 * (2 * cm) ∧ (2 : ℝ) * 3 = 6 ∧
    velikostSence (2 * cm) (25 * cm) (75 * cm) = 6 * cm := by
  rw [velikost _ _ _ (by norm_num [m, cm]) (by norm_num [m, cm]) (by norm_num [m, cm])]
  norm_num [m, cm]

/-- Korak 5: predmet je med svetilom in zaslonom (a ≤ b), zato je senca vsaj tako velika; obrnjeno razmerje a/b bi pri a < b
dalo manjšo.
trditev: FIZ-OS-8/sirjenje-svetlobe#koraki-5
besedilo: »Senca ne more biti manjša od predmeta, saj se žarka od svetila samo razhajata. Če dobiš manjšo, si delil v napačno smer.« -/
theorem koraki_5 (h a b : ℝ) (hh : 0 < h) (ha : 0 < a) (hab : a < b) : h < velikostSence h a b ∧ h * (a / b) < h := by
  have hb : 0 < b := ha.trans hab
  rw [velikost h a b hh.le ha hab.le]
  constructor
  · exact lt_mul_of_one_lt_right hh ((one_lt_div ha).mpr hab)
  · exact mul_lt_of_lt_one_right hh ((div_lt_one hb).mpr hab)

example := koraki_5 2 25 75 (by norm_num) (by norm_num) (by norm_num)

/-- Vzporedni žarki z naklonom q: točka (a, y) predmeta meče senco na višino y − q·(b − a); senca predmeta [y₁, y₂] na zaslonu
x = b je enako dolga kot predmet.
trditev: FIZ-OS-8/sirjenje-svetlobe#vzporedni
besedilo: »Pri Soncu je drugače: žarki so vzporedni, zato je senca predmeta na zaslonu tik za njim enako velika kot predmet.« -/
theorem vzporedni (q a b y₁ y₂ : ℝ) (hy : y₁ ≤ y₂) :
    (MeasureTheory.volume ((fun y => y - q * (b - a)) '' Set.Icc y₁ y₂)).toReal = y₂ - y₁ := by
  rw [Set.image_sub_const_Icc, Real.volume_Icc, ENNReal.toReal_ofReal (by linarith)]
  ring

example := vzporedni 0.6 1 1.1 0 2 (by norm_num)

/-- Eratosten: na ravnih tleh je q v obeh mestih isti (vzporedni žarki), zato imata enako visoki palici enaki senci.
trditev: FIZ-OS-8/sirjenje-svetlobe#eratosten
besedilo: »Če bi bila Zemlja ravna, bi bile sence v obeh mestih enake« -/
theorem eratosten (q h s₁ s₂ : ℝ) (hq : 0 < q) (p : SencaNaTleh q h s₁) (z : SencaNaTleh q h s₂) : s₁ = s₂ := by
  have e := zvonik_1 q h s₁ h s₂ hq p z
  rw [e.1, e.2]

example := eratosten 0.625 1 1.6 1.6 (by norm_num) (by norm_num [SencaNaTleh]) (by norm_num [SencaNaTleh])

/-! ## Preveri se -/

/-- Kviz 1: pri oddaljevanju kartona se senca zmanjša.
trditev: FIZ-OS-8/sirjenje-svetlobe#kviz-raste
besedilo: »Velja obratno: bliže svetilki, večja senca.« -/
theorem kviz_raste (h a₁ a₂ b : ℝ) (hh : 0 < h) (h₁ : 0 < a₁) (h₁₂ : a₁ < a₂) (h₂ : a₂ ≤ b) :
    velikostSence h a₂ b < velikostSence h a₁ b := (blizje h a₁ a₂ b hh h₁ h₁₂ h₂).1

example := kviz_raste 3 20 30 60 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 1: senca predmeta pred zaslonom (a < b) je večja od predmeta.
trditev: FIZ-OS-8/sirjenje-svetlobe#kviz-enaka
besedilo: »Senca ni vedno enako velika kot predmet. Žarka od majhne svetilke se razhajata, zato je senca na zaslonu večja.« -/
theorem kviz_enaka (h a b : ℝ) (hh : 0 < h) (ha : 0 < a) (hab : a < b) : h < velikostSence h a b ∧ velikostSence h a b ≠ h :=
  have := (koraki_5 h a b hh ha hab).1
  ⟨this, this.ne'⟩

example := kviz_enaka 3 20 60 (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 1: 1 cm in 1,5 cm dobiš z obrnjenim razmerjem; to je manj od kartona.
trditev: FIZ-OS-8/sirjenje-svetlobe#kviz-obrnjeno
besedilo: »Tu je razmerje obrnjeno ($\dfrac{a}{b}$ namesto $\dfrac{b}{a}$). Senca ne more biti manjša od kartona.« -/
theorem kviz_obrnjeno (h a b : ℝ) (hh : 0 < h) (ha : 0 < a) (hab : a < b) : (3 : ℝ) * (20 / 60) = 1 ∧
    (3 : ℝ) * (30 / 60) = 1.5 ∧ ¬ velikostSence h a b < h := by
  refine ⟨by norm_num, by norm_num, not_lt.mpr (koraki_5 h a b hh ha hab).1.le⟩

example := kviz_obrnjeno 3 20 60 (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 1, izid.
trditev: FIZ-OS-8/sirjenje-svetlobe#kviz-karton
besedilo: »Pri $20\,\text{cm}$ je zaslon $3$-krat dlje, senca je $3 \cdot 3\,\text{cm} = 9\,\text{cm}$. Pri $30\,\text{cm}$ je $2$-krat dlje, senca je $6\,\text{cm}$.« -/
theorem kviz_karton : 60 * cm = 3 * (20 * cm) ∧ velikostSence (3 * cm) (20 * cm) (60 * cm) = 3 * (3 * cm) ∧
    3 * (3 * cm) = 9 * cm ∧ 60 * cm = 2 * (30 * cm) ∧ velikostSence (3 * cm) (30 * cm) (60 * cm) = 6 * cm := by
  rw [velikost _ _ _ (by norm_num [m, cm]) (by norm_num [m, cm]) (by norm_num [m, cm]),
    velikost _ _ _ (by norm_num [m, cm]) (by norm_num [m, cm]) (by norm_num [m, cm])]
  norm_num [m, cm]

/-- Kviz 3: 6 · 1,2 = 7,2 ≈ 7 je napačen račun; ker je senca palice daljša od nje, je drevo nižje od svoje sence s > 0.
trditev: FIZ-OS-8/sirjenje-svetlobe#drevo-1
besedilo: »To dobiš, če dolžino sence pomnožiš z $1{,}2$. Tu so sence daljše od predmetov, zato je drevo nižje od svoje sence.« -/
theorem drevo_1 (q h s : ℝ) (hs : 0 < s) (p : SencaNaTleh q (1 * m) (1.2 * m)) (z : SencaNaTleh q h s) :
    |(6 : ℝ) * 1.2 - 7| < 0.5 ∧ h < s := by
  norm_num [m, cm, SencaNaTleh, abs_lt] at *
  nlinarith

example := drevo_1 (1 / 1.2) 5 6 (by norm_num) (by norm_num [m, cm, SencaNaTleh]) (by norm_num [SencaNaTleh])

/-- Kviz 3: senca palice je daljša od palice.
trditev: FIZ-OS-8/sirjenje-svetlobe#drevo-2
besedilo: »Senca ni nujno enako dolga kot predmet. Palica nam pove, da je tu senca daljša.« -/
theorem drevo_2 (q h s : ℝ) (hs : 0 < s) (p : SencaNaTleh q (1 * m) (1.2 * m)) (z : SencaNaTleh q h s) :
    1 * m < 1.2 * m ∧ s ≠ h := ⟨by norm_num [m, cm], (drevo_1 q h s hs p z).2.ne'⟩

example := drevo_2 (1 / 1.2) 5 6 (by norm_num) (by norm_num [m, cm, SencaNaTleh]) (by norm_num [SencaNaTleh])

/-- Kviz 3: daljša senca (pri istih žarkih, q > 0) pomeni višji predmet.
trditev: FIZ-OS-8/sirjenje-svetlobe#drevo-3
besedilo: »Tako visoka je palica, ne drevo. Drevo ima precej daljšo senco, torej je višje.« -/
theorem drevo_3 (q h₁ h₂ s₁ s₂ : ℝ) (hq : 0 < q) (p : SencaNaTleh q h₁ s₁) (z : SencaNaTleh q h₂ s₂) (h : s₁ < s₂) :
    h₁ < h₂ := by
  unfold SencaNaTleh at *
  nlinarith

example := drevo_3 0.5 1 3 2 6 (by norm_num) (by norm_num [SencaNaTleh]) (by norm_num [SencaNaTleh]) (by norm_num)

/-- Kviz 3, izid: pri senci s malo manj kot 6 m (5,7 < s < 6) je drevo malo nižje od 5 m, na 0,25 m.
trditev: FIZ-OS-8/sirjenje-svetlobe#drevo-4
besedilo: »Senca je $1{,}2$-krat daljša od predmeta, zato je drevo visoko približno $\dfrac{6\,\text{m}}{1{,}2} = 5\,\text{m}$ (malo manj).« -/
theorem drevo_4 (q h s : ℝ) (p : SencaNaTleh q (1 * m) (1.2 * m)) (z : SencaNaTleh q h s) (hs : 5.7 * m < s)
    (hs' : s < 6 * m) : s = 1.2 * h ∧ 6 * m / 1.2 = 5 * m ∧ h < 5 * m ∧ |h - 5 * m| < 0.25 * m := by
  have hq : q = 1 / 1.2 := by
    norm_num [m, cm, SencaNaTleh] at p ⊢
    linarith
  have e : h = 1 / 1.2 * s := by
    unfold SencaNaTleh at z
    rw [hq] at z; linarith
  rw [e]
  norm_num [m, cm, abs_lt] at *
  refine ⟨by ring, by linarith, by linarith, by linarith⟩

example := drevo_4 (1 / 1.2) 4.9 5.88 (by norm_num [m, cm, SencaNaTleh]) (by norm_num [SencaNaTleh]) (by norm_num [m, cm])
  (by norm_num [m, cm])

/-- Kviz 4: 80 · 4 = 320 je več od razdalje do zaslona.
trditev: FIZ-OS-8/sirjenje-svetlobe#kviz-320
besedilo: »Razdaljo si pomnožil s $4$ namesto delil. Karton bi bil potem za zaslonom, kar ni mogoče.« -/
theorem kviz_320 : 80 * cm * 4 = 320 * cm ∧ 80 * cm < 320 * cm := by norm_num [m, cm]

/-- Kviz 4: 80 : 16 = 5; prav je deliti s 16 : 4 = 4, kar da 20.
trditev: FIZ-OS-8/sirjenje-svetlobe#kviz-5
besedilo: »To je $\dfrac{80}{16}$: razdaljo si delil z velikostjo sence. Deliti moraš s tem, kolikokrat je senca večja, to je s $4$.« -/
theorem kviz_5 : (80 : ℝ) / 16 = 5 ∧ 16 * cm / (4 * cm) = 4 ∧ (80 : ℝ) / 4 ≠ 5 ∧
    velikostSence (4 * cm) (5 * cm) (80 * cm) ≠ 16 * cm := by
  rw [velikost _ _ _ (by norm_num [m, cm]) (by norm_num [m, cm]) (by norm_num [m, cm])]
  norm_num [m, cm]

/-- Kviz 4: 80 − 16 = 64; karton na 64 cm bi imel senco 5 cm.
trditev: FIZ-OS-8/sirjenje-svetlobe#kviz-64
besedilo: »Od razdalje si odštel velikost sence. Razdalja in velikost nista isti količini, zato ju ne smeš odštevati.« -/
theorem kviz_64 : (80 : ℝ) - 16 = 64 ∧ velikostSence (4 * cm) (64 * cm) (80 * cm) = 5 * cm ∧ 5 * cm ≠ 16 * cm := by
  rw [velikost _ _ _ (by norm_num [m, cm]) (by norm_num [m, cm]) (by norm_num [m, cm])]
  norm_num [m, cm]

/-- Kviz 4, izid iz podatkov naloge.
trditev: FIZ-OS-8/sirjenje-svetlobe#kviz-20
besedilo: »Senca je $\dfrac{16}{4} = 4$-krat večja, zato je zaslon $4$-krat dlje kot karton: $a = \dfrac{80\,\text{cm}}{4} = 20\,\text{cm}$.« -/
theorem kviz_20 (a : ℝ) (ha : 0 < a) (hab : a ≤ 80 * cm) (h : velikostSence (4 * cm) a (80 * cm) = 16 * cm) :
    16 * cm / (4 * cm) = 4 ∧ 80 * cm = 4 * a ∧ a = 80 * cm / 4 ∧ 80 * cm / 4 = 20 * cm := by
  have e := (zogica_obrazec _ (4 * cm) a (80 * cm) (by norm_num [m, cm]) ha hab h.symm).2
  have e4 : 16 * cm / (4 * cm) = 4 := by norm_num [m, cm]
  rw [e4] at e
  exact ⟨e4, by linarith, e, by norm_num [m, cm]⟩

example := kviz_20 (20 * cm) (by norm_num [m, cm]) (by norm_num [m, cm]) (by
  rw [velikost _ _ _ (by norm_num [m, cm]) (by norm_num [m, cm]) (by norm_num [m, cm])]; norm_num [m, cm])

end Evklid.Lekcije.FIZ_OS_8.SirjenjeSvetlobe
