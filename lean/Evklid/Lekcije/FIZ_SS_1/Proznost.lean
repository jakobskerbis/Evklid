/-
vir: content/lessons/FIZ-SS-1/proznost.md
sha256: 04a7d931fad9c4e460eabf73784afbd59c2a0c6da792cb093ef74104ced66f99
Model: `Hook k F x` je Hookov zakon F = k·x (naravni zakon, v predpostavkah; x je raztezek, ne dolžina; vse velja pod mejo prožnosti).
Zaporedna vezava `Zap k₁ k₂ F x`: obe vzmeti nosita celo silo F, raztezka se seštejeta; vzporedna `Vzp k₁ k₂ F x`: raztezek je enak,
sili se seštejeta. Da pri lahkih vzmeteh obe nosita celo težo, je izpeljano iz ravnovesja sil (`zaporedno_ravnovesje`). Koeficienti so
pozitivni (> 0). Količine so realna števila v N, m, N/m, kg; `cm`, `mm` sta faktorja 1/100 in 1/1000, zato je 1 N/cm = 1/cm N/m.
g = 9,81. »≈« je dokazan z mejami (napaka največ pol zadnjega zapisanega mesta oziroma na mesto, ki ga lekcija pove).
Ni v Leanu: da vzmeti Hookov zakon res upoštevajo in do katere meje (meja prožnosti, trajna deformacija), razlaga z zvijanjem žice,
izmerjeni podatki, poimenovanje koeficienta in enote, zapis zakona F = k·x sam (predpostavka), poenostavitve pri avtomobilu, risbe,
simulacije, zgodba (razen njenih razmerij), nasveti.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_SS_1.Proznost

/-- Hookov zakon: sila F raztegne (ali skrči) vzmet s koeficientom k za x. -/
def Hook (k F x : ℝ) : Prop := F = k * x
/-- Zaporedna vezava lahkih vzmeti: vsaka nosi celo silo, raztezka se seštejeta. -/
def Zap (k₁ k₂ F x : ℝ) : Prop := ∃ x₁ x₂, Hook k₁ F x₁ ∧ Hook k₂ F x₂ ∧ x = x₁ + x₂
/-- Vzporedna vezava: enak raztezek, sili se seštejeta. -/
def Vzp (k₁ k₂ F x : ℝ) : Prop := ∃ F₁ F₂, Hook k₁ F₁ x ∧ Hook k₂ F₂ x ∧ F = F₁ + F₂
/-- Centimeter v metrih. -/
noncomputable def cm : ℝ := 1 / 100
/-- Milimeter v metrih. -/
noncomputable def mm : ℝ := 1 / 1000

/-- pomozno -/
theorem hook_x {k F x : ℝ} (hk : 0 < k) : Hook k F x ↔ x = F / k := by
  unfold Hook; rw [eq_div_iff hk.ne']; constructor <;> intro h <;> linarith

/-- pomozno -/
theorem zap_x {k₁ k₂ F x : ℝ} (h1 : 0 < k₁) (h2 : 0 < k₂) : Zap k₁ k₂ F x ↔ x = F / k₁ + F / k₂ := by
  constructor
  · rintro ⟨a, b, ha, hb, rfl⟩
    rw [(hook_x h1).1 ha, (hook_x h2).1 hb]
  · intro h; exact ⟨F / k₁, F / k₂, (hook_x h1).2 rfl, (hook_x h2).2 rfl, h⟩

/-- pomozno -/
theorem zap_k {k₁ k₂ F x : ℝ} (h1 : 0 < k₁) (h2 : 0 < k₂) : Zap k₁ k₂ F x ↔ Hook (k₁ * k₂ / (k₁ + k₂)) F x := by
  rw [zap_x h1 h2, hook_x (by positivity)]
  have : F / k₁ + F / k₂ = F / (k₁ * k₂ / (k₁ + k₂)) := by field_simp; ring
  rw [this]

/-- pomozno -/
theorem vzp_k {k₁ k₂ F x : ℝ} : Vzp k₁ k₂ F x ↔ Hook (k₁ + k₂) F x := by
  constructor
  · rintro ⟨a, b, ha, hb, rfl⟩
    unfold Hook at *; rw [ha, hb]; ring
  · intro h; exact ⟨k₁ * x, k₂ * x, rfl, rfl, by unfold Hook at h; rw [h]; ring⟩

local macro "ocena" : tactic => `(tactic| (rw [abs_lt]; constructor <;> norm_num))

/-! ## Merimo in pravilo -/

/-- Vrstice tabele: količnik F/x v N/cm je v vseh štirih meritvah 0,8.
trditev: FIZ-SS-1/proznost#tabela
besedilo: »| 1 | 1,25 | 0,8 | | 2 | 2,5 | 0,8 | | 3 | 3,75 | 0,8 | | 4 | 5 | 0,8 |« -/
theorem tabela : (1 / 1.25 : ℝ) = 0.8 ∧ (2 / 2.5 : ℝ) = 0.8 ∧ (3 / 3.75 : ℝ) = 0.8 ∧ (4 / 5 : ℝ) = 0.8 := by norm_num

/-- Dvakratna in trikratna sila, splošno za vsako vzmet (k > 0).
trditev: FIZ-SS-1/proznost#sorazmerje
besedilo: »Ko sila naraste na dvakratno, se tudi raztezek podvoji. Pri trikratni sili je raztezek trikraten« -/
theorem sorazmerje (k F x y z : ℝ) (hk : 0 < k) (h : Hook k F x) (h2 : Hook k (2 * F) y) (h3 : Hook k (3 * F) z) :
    y = 2 * x ∧ z = 3 * x := by
  rw [hook_x hk] at h h2 h3
  rw [h, h2, h3]; constructor <;> ring

example := sorazmerje 80 1 (1 / 80) (2 / 80) (3 / 80) (by norm_num) (by norm_num [Hook]) (by norm_num [Hook]) (by norm_num [Hook])

/-- Lonček 6 N na vzmeti z 0,8 N/cm: x je raztezek v cm; za silo F newtonov je 1,25·F.
trditev: FIZ-SS-1/proznost#loncek
besedilo: »$7{,}5\,\mathrm{cm}$. Vsak newton raztegne vzmet za $1{,}25\,\mathrm{cm}$, šest newtonov torej šestkrat toliko. Do istega pridemo s $6\,\mathrm{N} : 0{,}8\,\mathrm{N/cm}$.« -/
theorem loncek (x : ℝ) (h : Hook 0.8 6 x) : x = 7.5 ∧ (∀ F y, Hook 0.8 F y → y = F * 1.25) ∧ x = 6 * 1.25 ∧ x = 6 / 0.8 := by
  have H : ∀ F y, Hook 0.8 F y → y = F * 1.25 := fun F y hy => by
    rw [(hook_x (by norm_num)).1 hy]; norm_num; ring
  rw [(hook_x (by norm_num)).1 h]
  exact ⟨by norm_num, H, by norm_num, rfl⟩

example := loncek 7.5 (by norm_num [Hook])
example := (loncek 7.5 (by norm_num [Hook])).2.1 1 1.25 (by norm_num [Hook])

/-- Premo sorazmerje: pri vsaki vzmeti je količnik sile in raztezka stalen (za x, y ≠ 0).
trditev: FIZ-SS-1/proznost#premo-sorazmerna
besedilo: »sila, s katero raztezamo vzmet, je premo sorazmerna z raztezkom« -/
theorem premo_sorazmerna (k F G x y : ℝ) (hx : x ≠ 0) (hy : y ≠ 0) (h1 : Hook k F x) (h2 : Hook k G y) :
    F / x = G / y ∧ F / x = k ∧ ∀ c, Hook k (c * F) (c * x) := by
  unfold Hook at *
  rw [h1, h2, mul_div_cancel_right₀ _ hx, mul_div_cancel_right₀ _ hy]
  exact ⟨rfl, rfl, fun c => by ring⟩

example := premo_sorazmerna 80 80 160 1 2 (by norm_num) (by norm_num) (by norm_num [Hook]) (by norm_num [Hook])

/-- Pretvorba koeficienta: 0,8 N na centimeter je 80 N/m.
trditev: FIZ-SS-1/proznost#koeficient-pretvorba
besedilo: »Naša vzmet ima $k = 0{,}8\,\mathrm{N/cm} = 80\,\mathrm{N/m}$« -/
theorem koeficient_pretvorba : 0.8 / cm = 80 ∧ ∀ F y, Hook 0.8 F y ↔ Hook 80 F (y * cm) := by
  refine ⟨by norm_num [cm], fun F y => ?_⟩
  unfold Hook cm
  rw [show (80 : ℝ) * (y * (1 / 100)) = 0.8 * y by norm_num; ring]

/-- Vse štiri točke tabele ležijo na grafu F = 80·x, ki gre skozi izhodišče.
trditev: FIZ-SS-1/proznost#tocke-na-premici
besedilo: »Graf $F(x)$ je zato premica skozi izhodišče. Štiri točke iz tabele ležijo natanko na njej« -/
theorem tocke_na_premici : Hook 80 0 0 ∧ Hook 80 1 (1.25 * cm) ∧ Hook 80 2 (2.5 * cm) ∧ Hook 80 3 (3.75 * cm) ∧ Hook 80 4 (5 * cm) := by
  norm_num [Hook, cm]

/-- Večji k: strmejša premica skozi izhodišče in manjši raztezek pri isti sili F > 0; 4 N pri 160 in 80 N/m; točke tabele
določijo k = 80.
trditev: FIZ-SS-1/proznost#drsnik-k
besedilo: »premica se vrti, a vedno ostane pritrjena v izhodišču, in pri večjem $k$ je bolj strma. Pri trši vzmeti ista sila $4\,\mathrm{N}$ da manjši raztezek: pri $k = 160\,\mathrm{N/m}$ le $2{,}5\,\mathrm{cm}$, pri $80\,\mathrm{N/m}$ pa $5\,\mathrm{cm}$. Izmerjene točke ležijo na premici le pri $k = 80\,\mathrm{N/m}$, ker je to koeficient naše vzmeti« -/
theorem drsnik_k (k₁ k₂ : ℝ) (h1 : 0 < k₁) (h : k₁ < k₂) :
    (Hook k₁ 0 0 ∧ Hook k₂ 0 0) ∧ (∀ x > 0, k₁ * x < k₂ * x) ∧
      (∀ F x y, 0 < F → Hook k₁ F x → Hook k₂ F y → y < x) ∧ (∀ x, Hook 160 4 x ↔ x = 2.5 * cm) ∧
      (∀ x, Hook 80 4 x ↔ x = 5 * cm) ∧
      ∀ k, (Hook k 1 (1.25 * cm) ∧ Hook k 2 (2.5 * cm) ∧ Hook k 3 (3.75 * cm) ∧ Hook k 4 (5 * cm)) ↔ k = 80 := by
  refine ⟨by simp [Hook], fun x hx => mul_lt_mul_of_pos_right h hx, fun F x y hF hx hy => ?_, fun x => ?_, fun x => ?_, fun k => ?_⟩
  · rw [hook_x h1] at hx
    rw [hook_x (h1.trans h)] at hy
    rw [hx, hy]; exact div_lt_div_of_pos_left hF h1 h
  · rw [hook_x (by norm_num)]; norm_num [cm]
  · rw [hook_x (by norm_num)]; norm_num [cm]
  · constructor
    · rintro ⟨h, -⟩; unfold Hook cm at h; norm_num at h; linarith
    · rintro rfl; exact tocke_na_premici.2

example := drsnik_k 80 160 (by norm_num) (by norm_num)
example := (drsnik_k 80 160 (by norm_num) (by norm_num)).2.2.1 4 (5 * cm) (2.5 * cm) (by norm_num) (by norm_num [Hook, cm]) (by norm_num [Hook, cm])

/-- Vzmet s 70 N na milimeter: koeficient v N/m.
trditev: FIZ-SS-1/proznost#avto-vzmet
besedilo: »ima npr. $70\,\mathrm{N/mm}$, kar je $70\,000\,\mathrm{N/m}$« -/
theorem avto_vzmet : 70 / mm = 70000 := by norm_num [mm]

/-- Odrasel človek s težo 800 N.
trditev: FIZ-SS-1/proznost#odrasel-clovek
besedilo: »Odrasel človek s težo okoli $800\,\mathrm{N}$ bi jo stisnil le za približno $1{,}1\,\mathrm{cm}$« -/
theorem odrasel_clovek (x : ℝ) (h : Hook 70000 800 x) : |x / cm - 1.1| < 0.05 := by
  rw [(hook_x (by norm_num)).1 h]; unfold cm; ocena

example := odrasel_clovek (800 / 70000) (by norm_num [Hook])

/-! ## Dve vzmeti -/

/-- Lahki vzmeti (teža 0): iz ravnovesja bremena (F₂ − F = 0) in spodnje vzmeti (F₁ − F₂ = 0) obe nosita celo težo F; skupno
podaljšanje je vsota (l₁, l₂ sta dolžini brez bremena).
trditev: FIZ-SS-1/proznost#zaporedno
besedilo: »Če sta vzmeti lahki (njuna teža je zanemarljiva), obe nosita **celotno** težo bremena, zato se raztegne vsaka zase. Skupni raztezek je vsota obeh: $x = x_1 + x_2$« -/
theorem zaporedno (F F₁ F₂ l₁ l₂ x₁ x₂ x : ℝ) (breme : F₂ - F = 0) (spodnja : F₁ - F₂ = 0)
    (hx : l₁ + l₂ + x = (l₁ + x₁) + (l₂ + x₂)) : F₁ = F ∧ F₂ = F ∧ x = x₁ + x₂ :=
  ⟨by linarith, by linarith, by linarith⟩

example := zaporedno 6 6 6 5 5 3 3 6 (by norm_num) (by norm_num) (by norm_num)

/-- Vzporedno: prečka vodoravna (enak raztezek x > 0), ravnovesje sil in navorov okrog obesišča bremena (a, b > 0 sta
razdalji do vzmeti): sili se seštejeta, trša nosi več in je bližje bremenu.
trditev: FIZ-SS-1/proznost#vzporedno
besedilo: »Obe se raztegneta **enako**, teža pa se razdeli: $F = F_1 + F_2$. Trša vzmet nosi več, zato breme za vodoravno prečko obesimo bližje njej« -/
theorem vzporedno (k₁ k₂ F F₁ F₂ x a b : ℝ) (hk : 0 < k₁) (h : k₁ < k₂) (hx : 0 < x) (ha : 0 < a) (h1 : Hook k₁ F₁ x)
    (h2 : Hook k₂ F₂ x) (sile : F₁ + F₂ - F = 0) (navori : F₁ * a = F₂ * b) : F = F₁ + F₂ ∧ F₁ < F₂ ∧ b < a := by
  unfold Hook at h1 h2
  have h3 : F₁ < F₂ := by rw [h1, h2]; exact mul_lt_mul_of_pos_right h hx
  have h4 : 0 < F₁ := by rw [h1]; positivity
  refine ⟨by linarith, h3, ?_⟩
  by_contra hc
  nlinarith [mul_le_mul_of_nonneg_left (not_lt.1 hc) (h4.trans h3).le, mul_lt_mul_of_pos_right h3 ha]

example := vzporedno 1 2 3 1 2 1 2 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num [Hook]) (by norm_num [Hook])
  (by norm_num) (by norm_num)

/-- Vzmeti s 200 N/m in breme 6 N: ena 3 cm, zaporedno 6 cm (dvakrat), vzporedno 1,5 cm (pol).
trditev: FIZ-SS-1/proznost#tri-postavitve
besedilo: »Zaporedna postavitev se raztegne za $6\,\mathrm{cm}$, dvakrat bolj kot ena vzmet. Vzporedna le za $1{,}5\,\mathrm{cm}$, pol manj« -/
theorem tri_postavitve (x y z : ℝ) (h1 : Hook 200 6 x) (h2 : Zap 200 200 6 y) (h3 : Vzp 200 200 6 z) :
    y = 6 * cm ∧ y = 2 * x ∧ z = 1.5 * cm ∧ z = x / 2 := by
  rw [hook_x (by norm_num)] at h1
  rw [zap_x (by norm_num) (by norm_num)] at h2
  rw [vzp_k, hook_x (by norm_num)] at h3
  rw [h1, h2, h3]; norm_num [cm]

/-- Priče za 200 N/m in 6 N.
pomozno -/
theorem price : Hook 200 6 0.03 ∧ Zap 200 200 6 0.06 ∧ Vzp 200 200 6 0.015 :=
  ⟨by norm_num [Hook], (zap_x (by norm_num) (by norm_num)).2 (by norm_num), vzp_k.2 (by norm_num [Hook])⟩

example := tri_postavitve _ _ _ price.1 price.2.1 price.2.2

/-- Vzporedna vezava (x ≠ 0): sila je k₁x + k₂x, edini koeficient sestava je k₁ + k₂.
trditev: FIZ-SS-1/proznost#vzporedno-izpeljava
besedilo: »Pri vzporedni vezavi je $F = k_1 x + k_2 x$, zato se koeficienta seštejeta« -/
theorem vzporedno_izpeljava (k₁ k₂ k F x : ℝ) (hx : x ≠ 0) (h : Vzp k₁ k₂ F x) :
    F = k₁ * x + k₂ * x ∧ (Hook k F x ↔ k = k₁ + k₂) := by
  have e : F = k₁ * x + k₂ * x := by have := vzp_k.1 h; unfold Hook at this; linarith
  refine ⟨e, ?_⟩
  unfold Hook; rw [e, ← add_mul, mul_left_inj' hx, eq_comm]

example := vzporedno_izpeljava 200 200 400 6 0.015 (by norm_num) price.2.2

/-- Vzporedni sestav se pri vsaki sili in raztezku obnaša kot ena vzmet s koeficientom k natanko za k = k₁ + k₂.
trditev: FIZ-SS-1/proznost#koeficient-vzporedno
besedilo: »$$k_\mathrm{v} = k_1 + k_2$$« -/
theorem koeficient_vzporedno (k₁ k₂ k : ℝ) : (∀ F x, Vzp k₁ k₂ F x ↔ Hook k F x) ↔ k = k₁ + k₂ := by
  constructor
  · intro H
    have := (H (k₁ + k₂) 1).1 (vzp_k.2 (by simp [Hook])); unfold Hook at this; linarith
  · rintro rfl F x; exact vzp_k

/-- Zaporedna vezava (F ≠ 0): iz obeh zapisov raztezka po deljenju s F sledi vsota obratnih vrednosti.
trditev: FIZ-SS-1/proznost#zaporedno-izpeljava
besedilo: »Pri zaporedni je $x = \dfrac{F}{k_1} + \dfrac{F}{k_2}$ in hkrati $x = \dfrac{F}{k_\mathrm{z}}$. Ko obe strani delimo s $F$, se seštejeta obratni vrednosti:« -/
theorem zaporedno_izpeljava (k₁ k₂ k F x : ℝ) (h1 : 0 < k₁) (h2 : 0 < k₂) (hF : F ≠ 0) (h : Zap k₁ k₂ F x) (hk : x = F / k) :
    x = F / k₁ + F / k₂ ∧ 1 / k = 1 / k₁ + 1 / k₂ := by
  have e := (zap_x h1 h2).1 h
  refine ⟨e, mul_left_cancel₀ hF ?_⟩
  rw [mul_add, mul_one_div, mul_one_div, mul_one_div, ← hk, e]

example := zaporedno_izpeljava 200 200 100 6 0.06 (by norm_num) (by norm_num) (by norm_num) price.2.1 (by norm_num)

/-- Zaporedni sestav je enakovreden eni vzmeti s k > 0 natanko tedaj, ko je 1/k = 1/k₁ + 1/k₂.
trditev: FIZ-SS-1/proznost#koeficient-zaporedno
besedilo: »$$\frac{1}{k_\mathrm{z}} = \frac{1}{k_1} + \frac{1}{k_2}$$« -/
theorem koeficient_zaporedno (k₁ k₂ k : ℝ) (h1 : 0 < k₁) (h2 : 0 < k₂) (hk : 0 < k) :
    (∀ F x, Zap k₁ k₂ F x ↔ Hook k F x) ↔ 1 / k = 1 / k₁ + 1 / k₂ := by
  constructor
  · intro H
    have h3 := (hook_x hk).1 ((H 1 (1 / k₁ + 1 / k₂)).1 ((zap_x h1 h2).2 rfl))
    exact h3.symm
  · intro e F x
    rw [zap_x h1 h2, hook_x hk]
    have : F / k₁ + F / k₂ = F / k := by rw [← mul_one_div F k, e]; ring
    rw [this]

example := koeficient_zaporedno 200 200 100 (by norm_num) (by norm_num) (by norm_num)

/-- Poljubno mnogo zaporednih vzmeti (vsaka nosi F, raztezki se seštejejo): x = F·Σ 1/kᵢ; vsaka doda svoj člen. Za dve je
koeficient k₁k₂/(k₁ + k₂).
trditev: FIZ-SS-1/proznost#vec-vzmeti
besedilo: »Pri treh ali več vzmeteh zaporedno se doda še en člen za vsako vzmet. Za dve vzmeti lahko to zapišemo tudi kot $k_\mathrm{z} = \dfrac{k_1 k_2}{k_1 + k_2}$.« -/
theorem vec_vzmeti {ι : Type*} [Fintype ι] (k x : ι → ℝ) (F k₁ k₂ : ℝ) (hk : ∀ i, 0 < k i) (h : ∀ i, Hook (k i) F (x i))
    (h1 : 0 < k₁) (h2 : 0 < k₂) : ∑ i, x i = F * ∑ i, 1 / k i ∧ 1 / (k₁ * k₂ / (k₁ + k₂)) = 1 / k₁ + 1 / k₂ ∧
      ∀ G y, Zap k₁ k₂ G y ↔ Hook (k₁ * k₂ / (k₁ + k₂)) G y := by
  refine ⟨?_, by field_simp; ring, fun G y => zap_k h1 h2⟩
  rw [Finset.mul_sum]
  exact Finset.sum_congr rfl fun i _ => by rw [(hook_x (hk i)).1 (h i)]; ring

example := vec_vzmeti (ι := Fin 3) (fun _ => 200) (fun _ => 0.03) 6 200 200 (fun _ => by norm_num) (fun _ => by norm_num [Hook])
  (by norm_num) (by norm_num)

/-- Janovi vzmeti (k > 0, F > 0): zaporedno koeficient k/2 in dvakratni raztezek (mehkejše), vzporedno 2k (trše).
trditev: FIZ-SS-1/proznost#janova-zmota
besedilo: »Mehkejša, s koeficientom $\dfrac{k}{2}$. Vsaka vzmet nosi celo breme in se raztegne toliko kot sama, skupni raztezek je torej dvakraten. Ista sila, dvakratni raztezek: koeficient je pol manjši. Jan bi imel prav pri vzporedni vezavi.« -/
theorem janova_zmota (k F x y : ℝ) (hk : 0 < k) (h1 : Hook k F x) (h2 : Zap k k F y) :
    Hook (k / 2) F y ∧ k / 2 < k ∧ y = 2 * x ∧ ∀ G z, Vzp k k G z ↔ Hook (2 * k) G z := by
  have e : k * k / (k + k) = k / 2 := by field_simp; ring
  refine ⟨by rw [← e]; exact (zap_k hk hk).1 h2, by linarith, ?_, fun G z => by rw [vzp_k, two_mul]⟩
  rw [(zap_x hk hk).1 h2, (hook_x hk).1 h1]; ring

example := janova_zmota 200 6 _ _ (by norm_num) price.1 price.2.1

/-- Polovici vzmeti, vezani zaporedno, dasta celo vzmet s k: koeficient polovice je 2k, raztezek pol manjši.
trditev: FIZ-SS-1/proznost#prerezana-vzmet
besedilo: »vsaka nosi celo silo in da pol raztezka. Če vzmet prerežeš na pol, ima polovica zato pri isti sili pol manjši raztezek in koeficient $2k$« -/
theorem prerezana_vzmet (k p : ℝ) (hp : 0 < p) (h : ∀ F x, Zap p p F x ↔ Hook k F x) :
    p = 2 * k ∧ ∀ F x y, Hook k F x → Hook p F y → y = x / 2 := by
  have e : p * p / (p + p) = p / 2 := by field_simp; ring
  have h1 : p = 2 * k := by
    have := (h (p / 2) 1).1 ((zap_k hp hp).2 (by unfold Hook; rw [e]; ring))
    unfold Hook at this; linarith
  refine ⟨h1, fun F x y hx hy => ?_⟩
  rw [(hook_x (by linarith)).1 hx, (hook_x hp).1 hy, h1]; field_simp

example := prerezana_vzmet 100 200 (by norm_num) (fun F x => by rw [zap_k (by norm_num) (by norm_num)]; norm_num)

/-- 400 in 600 N/m pri 12 N: vzporedno 1000 N/m in 1,2 cm, zaporedno 240 N/m in 5 cm.
trditev: FIZ-SS-1/proznost#zacetno-stanje
besedilo: »pri $12\,\mathrm{N}$ se vzporedni sestav ($1000\,\mathrm{N/m}$) raztegne za $1{,}2\,\mathrm{cm}$, zaporedni ($240\,\mathrm{N/m}$) za $5\,\mathrm{cm}$« -/
theorem zacetno_stanje (x y : ℝ) (h1 : Vzp 400 600 12 x) (h2 : Zap 400 600 12 y) :
    Hook 1000 12 x ∧ x = 1.2 * cm ∧ Hook 240 12 y ∧ y = 5 * cm := by
  have e1 : Hook 1000 12 x := by have := vzp_k.1 h1; norm_num at this; exact this
  have e2 : Hook 240 12 y := by have := (zap_k (by norm_num) (by norm_num)).1 h2; norm_num at this; exact this
  refine ⟨e1, ?_, e2, ?_⟩
  · rw [(hook_x (by norm_num)).1 e1]; norm_num [cm]
  · rw [(hook_x (by norm_num)).1 e2]; norm_num [cm]

example := zacetno_stanje 0.012 0.05 (vzp_k.2 (by norm_num [Hook])) ((zap_x (by norm_num) (by norm_num)).2 (by norm_num))

/-- Pri k₁ = k₂ pol in dvakrat; zaporedni sestav je vedno mehkejši od najmehkejše, vzporedni trši od najtrše vzmeti.
trditev: FIZ-SS-1/proznost#mehkejsi-trsi
besedilo: »zaporedna premica je natanko pol tako strma kot ena vzmet, vzporedna dvakrat bolj. Nato pusti $k_1 = 400\,\mathrm{N/m}$ in $k_2$ povečuj do $900\,\mathrm{N/m}$. Opazi, da zaporedna premica ostane pod premico mehkejše vzmeti: zaporedni sestav je vedno mehkejši od najmehkejše vzmeti, vzporedni vedno trši od najtrše« -/
theorem mehkejsi_trsi (k₁ k₂ : ℝ) (h1 : 0 < k₁) (h2 : 0 < k₂) :
    k₁ * k₁ / (k₁ + k₁) = k₁ / 2 ∧ k₁ + k₁ = 2 * k₁ ∧ k₁ * k₂ / (k₁ + k₂) < min k₁ k₂ ∧ max k₁ k₂ < k₁ + k₂ := by
  refine ⟨by field_simp; ring, by ring, lt_min ?_ ?_, max_lt (by linarith) (by linarith)⟩ <;>
    (rw [div_lt_iff₀ (by linarith)]; nlinarith [mul_pos h1 h1, mul_pos h2 h2])

example := mehkejsi_trsi 400 600 (by norm_num) (by norm_num)

/-! ## Rešeni primeri -/

/-- Primer 1, 1. korak.
trditev: FIZ-SS-1/proznost#cebula-metri
besedilo: »Raztezek pretvorimo v metre, ker je $k$ podan v $\mathrm{N/m}$: $x = 3\,\mathrm{cm} = 0{,}03\,\mathrm{m}$.« -/
theorem cebula_metri : 3 * cm = 0.03 := by norm_num [cm]

/-- Primer 1, 2. korak: sila pri raztezku 3 cm.
trditev: FIZ-SS-1/proznost#cebula-sila
besedilo: »Vstavimo: $F = 400\,\mathrm{N/m} \cdot 0{,}03\,\mathrm{m} = 12\,\mathrm{N}$.« -/
theorem cebula_sila (F : ℝ) (h : Hook 400 F (3 * cm)) : F = 400 * 0.03 ∧ (400 * 0.03 : ℝ) = 12 := by
  unfold Hook at h; rw [h, cebula_metri]; norm_num

example := cebula_sila 12 (by norm_num [Hook, cm])

/-- Primer 1, odgovor: masa iz m·g = F, g = 9,81.
trditev: FIZ-SS-1/proznost#cebula-odgovor
besedilo: »Odgovor: čebula vleče vzmet s silo $12\,\mathrm{N}$, kar ustreza masi približno $1{,}2\,\mathrm{kg}$.« -/
theorem cebula_odgovor (F m : ℝ) (h : Hook 400 F (3 * cm)) (hm : m * 9.81 = F) : F = 12 ∧ |m - 1.2| < 0.05 := by
  have e : F = 12 := (cebula_sila F h).1.trans (cebula_sila F h).2
  rw [e] at hm
  have e2 : m = 12 / 9.81 := by rw [eq_div_iff (by norm_num)]; exact hm
  exact ⟨e, by rw [e2]; ocena⟩

example := cebula_odgovor 12 (12 / 9.81) (by norm_num [Hook, cm]) (by norm_num)

/-- Primer 2, obrazec: štiri enake sile F držijo težo m·g; k iz Hookovega zakona (x ≠ 0).
trditev: FIZ-SS-1/proznost#obrazec-avto
besedilo: »Teža avta $F_\mathrm{g} = m\,g$, na eno vzmet $F = \dfrac{F_\mathrm{g}}{4}$; nato $k = \dfrac{F}{x}$« -/
theorem obrazec_avto (m g F k x : ℝ) (hx : x ≠ 0) (ravnovesje : F + F + F + F = m * g) (h : Hook k F x) :
    F = m * g / 4 ∧ k = F / x := by
  unfold Hook at h
  exact ⟨by linarith, by rw [eq_div_iff hx, h]⟩

example := obrazec_avto 4 10 10 5 2 (by norm_num) (by norm_num) (by norm_num [Hook])

/-- Primer 2, 1. korak: teža avta.
trditev: FIZ-SS-1/proznost#avto-teza
besedilo: »Avto miruje, zato vzmeti skupaj držijo njegovo težo: $F_\mathrm{g} = 1200\,\mathrm{kg} \cdot 9{,}81\,\mathrm{m/s^2} = 11\,772\,\mathrm{N}$.« -/
theorem avto_teza (V : ℝ) (ravnovesje : V - 1200 * 9.81 = 0) : V = 1200 * 9.81 ∧ (1200 * 9.81 : ℝ) = 11772 :=
  ⟨by linarith, by norm_num⟩

example := avto_teza 11772 (by norm_num)

/-- Primer 2, 2. korak: sila na eno vzmet.
trditev: FIZ-SS-1/proznost#avto-cetrtina
besedilo: »Vsaka vzmet nosi četrtino: $F = \dfrac{11\,772\,\mathrm{N}}{4} = 2943\,\mathrm{N}$.« -/
theorem avto_cetrtina (F : ℝ) (h : F + F + F + F = 1200 * 9.81) : F = 11772 / 4 ∧ (11772 / 4 : ℝ) = 2943 := by
  refine ⟨?_, by norm_num⟩
  norm_num at h ⊢; linarith

example := avto_cetrtina 2943 (by norm_num)

/-- Primer 2, 3. korak: 4,2 cm v metrih.
trditev: FIZ-SS-1/proznost#avto-skrcek
besedilo: »Skrček v metrih: $x = 0{,}042\,\mathrm{m}$« -/
theorem avto_skrcek : 4.2 * cm = 0.042 := by norm_num [cm]

/-- Primer 2, 4. korak: koeficient, natančno na enoto.
trditev: FIZ-SS-1/proznost#avto-koeficient
besedilo: »$k = \dfrac{2943\,\mathrm{N}}{0{,}042\,\mathrm{m}} \approx 70\,071\,\mathrm{N/m}$.« -/
theorem avto_koeficient (k F : ℝ) (h : F + F + F + F = 1200 * 9.81) (hk : Hook k F (4.2 * cm)) :
    k = 2943 / 0.042 ∧ |k - 70071| < 0.5 := by
  have e := (obrazec_avto 1200 9.81 F k (4.2 * cm) (by norm_num [cm]) h hk).2
  rw [(avto_cetrtina F h).1, (avto_cetrtina F h).2, avto_skrcek] at e
  exact ⟨e, by rw [e]; ocena⟩

example := avto_koeficient (2943 / 0.042) 2943 (by norm_num) (by norm_num [Hook, cm])

/-- Primer 2, odgovor: na dve mesti 70 000 N/m, to je 70 N/mm.
trditev: FIZ-SS-1/proznost#avto-odgovor
besedilo: »Odgovor: koeficient ene vzmeti je približno $70\,000\,\mathrm{N/m} = 70\,\mathrm{N/mm}$ (na dve mesti, kot je podan skrček)« -/
theorem avto_odgovor (k F : ℝ) (h : F + F + F + F = 1200 * 9.81) (hk : Hook k F (4.2 * cm)) :
    |k - 70000| < 500 ∧ (70000 : ℝ) = 70 / mm := by
  refine ⟨?_, by norm_num [mm]⟩
  rw [(avto_koeficient k F h hk).1]; ocena

example := avto_odgovor (2943 / 0.042) 2943 (by norm_num) (by norm_num [Hook, cm])

/-- Primer 3, obrazec (vsi koeficienti > 0): raztezki, skupni koeficient, obrat za k₂′.
trditev: FIZ-SS-1/proznost#obrazec-kosarica
besedilo: »Vsaka vzmet nosi celo težo: $x_1 = \dfrac{F}{k_1}$, $x_2 = \dfrac{F}{k_2}$, $x = x_1 + x_2$; preizkus s $k_\mathrm{z} = \dfrac{k_1 k_2}{k_1 + k_2}$; za obrat $\dfrac{1}{k_2'} = \dfrac{1}{k_\mathrm{z}'} - \dfrac{1}{k_1}$« -/
theorem obrazec_kosarica (k₁ k₂ F x₁ x₂ k k₂' : ℝ) (h1 : 0 < k₁) (h2 : 0 < k₂) (hx₁ : Hook k₁ F x₁) (hx₂ : Hook k₂ F x₂) :
    x₁ = F / k₁ ∧ x₂ = F / k₂ ∧ Zap k₁ k₂ F (x₁ + x₂) ∧ Hook (k₁ * k₂ / (k₁ + k₂)) F (x₁ + x₂) ∧
      (1 / k = 1 / k₁ + 1 / k₂' ↔ 1 / k₂' = 1 / k - 1 / k₁) := by
  have H : Zap k₁ k₂ F (x₁ + x₂) := ⟨x₁, x₂, hx₁, hx₂, rfl⟩
  exact ⟨(hook_x h1).1 hx₁, (hook_x h2).1 hx₂, H, (zap_k h1 h2).1 H, by constructor <;> intro e <;> linarith⟩

example := obrazec_kosarica 300 600 24 0.08 0.04 150 300 (by norm_num) (by norm_num) (by norm_num [Hook]) (by norm_num [Hook])

/-- Primer 3, 1. korak: zgornja vzmet; spodnja je v ravnovesju in brez teže, zato zgornjo vleče enaka sila.
trditev: FIZ-SS-1/proznost#kosarica-zgornja
besedilo: »zato tudi zgornjo vleče $24\,\mathrm{N}$: $x_1 = \dfrac{24\,\mathrm{N}}{300\,\mathrm{N/m}} = 0{,}08\,\mathrm{m}$« -/
theorem kosarica_zgornja (F₁ x₁ : ℝ) (ravnovesje : F₁ - 24 = 0) (h : Hook 300 F₁ x₁) :
    F₁ = 24 ∧ x₁ = 24 / 300 ∧ (24 / 300 : ℝ) = 0.08 := by
  have e : F₁ = 24 := by linarith
  rw [e] at h
  exact ⟨e, (hook_x (by norm_num)).1 h, by norm_num⟩

example := kosarica_zgornja 24 0.08 (by norm_num) (by norm_num [Hook])

/-- Primer 3, 2. korak: spodnja vzmet; trša se raztegne manj.
trditev: FIZ-SS-1/proznost#kosarica-spodnja
besedilo: »Spodnja vzmet: $x_2 = \dfrac{24\,\mathrm{N}}{600\,\mathrm{N/m}} = 0{,}04\,\mathrm{m}$. Trša vzmet se raztegne manj.« -/
theorem kosarica_spodnja (x₁ x₂ : ℝ) (h1 : Hook 300 24 x₁) (h2 : Hook 600 24 x₂) :
    x₂ = 24 / 600 ∧ (24 / 600 : ℝ) = 0.04 ∧ x₂ < x₁ := by
  rw [hook_x (by norm_num)] at h1 h2
  rw [h1, h2]; norm_num

example := kosarica_spodnja 0.08 0.04 (by norm_num [Hook]) (by norm_num [Hook])

/-- Primer 3, 3. korak: skupni raztezek.
trditev: FIZ-SS-1/proznost#kosarica-skupaj
besedilo: »Skupaj: $x = 0{,}08\,\mathrm{m} + 0{,}04\,\mathrm{m} = 0{,}12\,\mathrm{m}$.« -/
theorem kosarica_skupaj (x : ℝ) (h : Zap 300 600 24 x) : x = 0.08 + 0.04 ∧ (0.08 + 0.04 : ℝ) = 0.12 := by
  rw [(zap_x (by norm_num) (by norm_num)).1 h]; norm_num

/-- pomozno -/
theorem prica_kosarica : Zap 300 600 24 0.12 := (zap_x (by norm_num) (by norm_num)).2 (by norm_num)

example := kosarica_skupaj _ prica_kosarica

/-- Primer 3, 4. korak: preizkus s skupnim koeficientom.
trditev: FIZ-SS-1/proznost#kosarica-preizkus
besedilo: »Preizkus: $k_\mathrm{z} = \dfrac{300 \cdot 600}{300 + 600} = 200$, torej $200\,\mathrm{N/m}$, in $\dfrac{24\,\mathrm{N}}{200\,\mathrm{N/m}} = 0{,}12\,\mathrm{m}$. Ujema se.« -/
theorem kosarica_preizkus (x : ℝ) (h : Zap 300 600 24 x) :
    (300 * 600 / (300 + 600) : ℝ) = 200 ∧ Hook 200 24 x ∧ (24 / 200 : ℝ) = 0.12 ∧ x = 24 / 200 := by
  have e := (zap_k (by norm_num) (by norm_num)).1 h
  have e2 : (300 * 600 / (300 + 600) : ℝ) = 200 := by norm_num
  rw [e2] at e
  exact ⟨e2, e, by norm_num, (hook_x (by norm_num)).1 e⟩

example := kosarica_preizkus _ prica_kosarica

/-- Primer 3, 5. korak: nova spodnja vzmet je natanko 300 N/m, mehkejša od prejšnje.
trditev: FIZ-SS-1/proznost#kosarica-obrat
besedilo: »Obrat: iz $\dfrac{1}{k_\mathrm{z}'} = \dfrac{1}{k_1} + \dfrac{1}{k_2'}$ izrazimo $\dfrac{1}{k_2'} = \dfrac{1}{150} - \dfrac{1}{300} = \dfrac{1}{300}$, torej $k_2' = 300\,\mathrm{N/m}$. Mehkejši sestav zahteva mehkejšo spodnjo vzmet.« -/
theorem kosarica_obrat (k : ℝ) :
    ((1 : ℝ) / 150 = 1 / 300 + 1 / k ↔ 1 / k = 1 / 150 - 1 / 300) ∧ (1 / 150 - 1 / 300 : ℝ) = 1 / 300 ∧
      (1 / k = 1 / 300 ↔ k = 300) ∧ (300 : ℝ) < 600 ∧ (150 : ℝ) < 200 := by
  refine ⟨by constructor <;> intro e <;> linarith, by norm_num, ?_, by norm_num, by norm_num⟩
  rw [one_div, one_div, inv_inj]

/-- Primer 3, odgovor.
trditev: FIZ-SS-1/proznost#kosarica-odgovor
besedilo: »Odgovor: zgornja vzmet se raztegne za $8\,\mathrm{cm}$, spodnja za $4\,\mathrm{cm}$, košarica se spusti za $12\,\mathrm{cm}$. Sestavljena vzmet je mehkejša od vsake posebej. Za $150\,\mathrm{N/m}$ potrebuješ spodnjo vzmet s $300\,\mathrm{N/m}$, enako zgornji: dve enaki vzmeti zaporedno dasta pol koeficienta.« -/
theorem kosarica_odgovor (x₁ x₂ x : ℝ) (h1 : Hook 300 24 x₁) (h2 : Hook 600 24 x₂) (h : Zap 300 600 24 x) :
    x₁ = 8 * cm ∧ x₂ = 4 * cm ∧ x = 12 * cm ∧ (200 : ℝ) < 300 ∧ (200 : ℝ) < 600 ∧
      (∀ k > 0, (∀ F y, Zap 300 k F y ↔ Hook 150 F y) ↔ k = 300) ∧ ∀ k > 0, ∀ F y, Zap k k F y ↔ Hook (k / 2) F y := by
  rw [hook_x (by norm_num)] at h1 h2
  rw [(kosarica_skupaj x h).1, h1, h2]
  refine ⟨by norm_num [cm], by norm_num [cm], by norm_num [cm], by norm_num, by norm_num, fun k hk => ?_, fun k hk F y => ?_⟩
  · rw [koeficient_zaporedno 300 k 150 (by norm_num) hk (by norm_num), (kosarica_obrat k).1, (kosarica_obrat k).2.1,
      (kosarica_obrat k).2.2.1]
  · rw [zap_k hk hk, show k * k / (k + k) = k / 2 by field_simp; ring]

example := kosarica_odgovor 0.08 0.04 0.12 (by norm_num [Hook]) (by norm_num [Hook]) prica_kosarica
example := (kosarica_odgovor 0.08 0.04 0.12 (by norm_num [Hook]) (by norm_num [Hook]) prica_kosarica).2.2.2.2.2.1 300 (by norm_num)
example := (kosarica_odgovor 0.08 0.04 0.12 (by norm_num [Hook]) (by norm_num [Hook]) prica_kosarica).2.2.2.2.2.2 300 (by norm_num)

/-- Primer 4, obrazec (k₁, k₂ > 0).
trditev: FIZ-SS-1/proznost#obrazec-precka
besedilo: »$k_\mathrm{v} = k_1 + k_2$, nato $x = \dfrac{F}{k_\mathrm{v}}$« -/
theorem obrazec_precka (k₁ k₂ F x : ℝ) (h1 : 0 < k₁) (h2 : 0 < k₂) : Vzp k₁ k₂ F x ↔ x = F / (k₁ + k₂) := by
  rw [vzp_k, hook_x (by linarith)]

example := obrazec_precka 300 600 24 1 (by norm_num) (by norm_num)

/-- Primer 4, 1. korak: koeficient sestava.
trditev: FIZ-SS-1/proznost#precka-koeficient
besedilo: »Vzmeti se raztegneta enako, sila se razdeli, zato koeficienta seštejemo: $k_\mathrm{v} = 300\,\mathrm{N/m} + 600\,\mathrm{N/m} = 900\,\mathrm{N/m}$.« -/
theorem precka_koeficient (F x : ℝ) (h : Vzp 300 600 F x) : (300 + 600 : ℝ) = 900 ∧ Hook 900 F x := by
  have := vzp_k.1 h; norm_num at this; exact ⟨by norm_num, this⟩

/-- pomozno -/
theorem prica_precka : Vzp 300 600 24 (24 / 900) := vzp_k.2 (by norm_num [Hook])

example := precka_koeficient _ _ prica_precka

/-- Primer 4, rezultat; sili sta natanko 16 N in 8 N; zaporedno (12 cm) je več kot štirikrat toliko.
trditev: FIZ-SS-1/proznost#precka-rezultat
besedilo: »$x \approx 0{,}027\,\mathrm{m} \approx 2{,}7\,\mathrm{cm}$. To je več kot štirikrat manj kot pri zaporedni vezavi ($12\,\mathrm{cm}$). Sila se razdeli v razmerju koeficientov: trša vzmet nosi $600 \cdot 0{,}0267 \approx 16\,\mathrm{N}$, mehkejša $8\,\mathrm{N}$.« -/
theorem precka_rezultat (x : ℝ) (h : Vzp 300 600 24 x) :
    |x - 0.027| < 0.0005 ∧ |x / cm - 2.7| < 0.05 ∧ 4 * x < 12 * cm ∧ |(600 * 0.0267 : ℝ) - 16| < 0.5 ∧ Hook 600 16 x ∧
      Hook 300 8 x ∧ (16 / 8 : ℝ) = 600 / 300 := by
  rw [(obrazec_precka _ _ _ _ (by norm_num) (by norm_num)).1 h]
  exact ⟨by ocena, by unfold cm; ocena, by norm_num [cm], by ocena, by norm_num [Hook], by norm_num [Hook], by norm_num⟩

example := precka_rezultat _ prica_precka

/-! ## Pogoste napake in povzetek -/

/-- Raztezek je razlika dolžin, 4 cm; z dolžino namesto raztezka bi pri k > 0 dobili preveliko silo.
trditev: FIZ-SS-1/proznost#dolzina-napaka
besedilo: »Vzmet je brez bremena dolga $10\,\mathrm{cm}$, z bremenom $14\,\mathrm{cm}$. Kdor v $F = k\,x$ vstavi $14\,\mathrm{cm}$, misli, da je $x$ dolžina vzmeti. Sila pa je sorazmerna s **podaljšanjem**: $x = 4\,\mathrm{cm}$« -/
theorem dolzina_napaka (k F x : ℝ) (hk : 0 < k) (hx : 10 * cm + x = 14 * cm) (h : Hook k F x) :
    x = 4 * cm ∧ F < k * (14 * cm) := by
  have e : x = 4 * cm := by linarith
  refine ⟨e, ?_⟩
  unfold Hook at h; rw [h, e]; exact mul_lt_mul_of_pos_left (by norm_num [cm]) hk

example := dolzina_napaka 80 3.2 0.04 (by norm_num) (by norm_num [cm]) (by norm_num [Hook])

/-- Masa namesto teže da 30; pravilno 1,2·9,81/0,04 = 294,3, na dve mesti 290.
trditev: FIZ-SS-1/proznost#masa-napaka
besedilo: »Pri loncu z $1{,}2\,\mathrm{kg}$ in raztezku $0{,}04\,\mathrm{m}$ nekdo izračuna $\dfrac{1{,}2}{0{,}04} = 30$ in zapiše $30\,\mathrm{N/m}$. Masa ni sila. Vzmet vleče teža $m\,g$, zato je pravilno približno $290\,\mathrm{N/m}$« -/
theorem masa_napaka (k : ℝ) (h : Hook k (1.2 * 9.81) 0.04) : (1.2 / 0.04 : ℝ) = 30 ∧ |k - 290| < 5 ∧ k ≠ 30 := by
  have e : k = 1.2 * 9.81 / 0.04 := by unfold Hook at h; rw [eq_div_iff (by norm_num), h]
  rw [e]; exact ⟨by norm_num, by ocena, by norm_num⟩

example := masa_napaka (1.2 * 9.81 / 0.04) (by norm_num [Hook])

/-- 3 cm, vstavljeni kot 3: stokrat prevelika sila pri vsakem k.
trditev: FIZ-SS-1/proznost#centimetri-napaka
besedilo: »Kdor $3\,\mathrm{cm}$ vstavi kot $3$, dobi stokrat preveliko silo« -/
theorem centimetri_napaka (k : ℝ) : k * 3 = 100 * (k * (3 * cm)) := by unfold cm; ring

/-- Zaporedni sestav je mehkejši (večji raztezek kot pri vsaki vzmeti sami), vzporedni trši; F > 0.
trditev: FIZ-SS-1/proznost#ne-vedno-trse
besedilo: »Res je le pri vzporedni vezavi. Pri zaporedni vsaka vzmet nosi celotno breme in raztezka se seštejeta, zato je sestav mehkejši« -/
theorem ne_vedno_trse (k₁ k₂ F x₁ x₂ y z : ℝ) (h1 : 0 < k₁) (h2 : 0 < k₂) (hF : 0 < F) (a : Hook k₁ F x₁) (b : Hook k₂ F x₂)
    (c : Zap k₁ k₂ F y) (d : Vzp k₁ k₂ F z) : y = x₁ + x₂ ∧ x₁ < y ∧ x₂ < y ∧ z < x₁ ∧ z < x₂ := by
  rw [(zap_x h1 h2).1 c, (hook_x h1).1 a, (hook_x h2).1 b, (obrazec_precka k₁ k₂ F z h1 h2).1 d]
  have p1 : 0 < F / k₁ := div_pos hF h1
  have p2 : 0 < F / k₂ := div_pos hF h2
  exact ⟨rfl, by linarith, by linarith, div_lt_div_of_pos_left hF h1 (by linarith), div_lt_div_of_pos_left hF h2 (by linarith)⟩

example := ne_vedno_trse 200 200 6 _ _ _ _ (by norm_num) (by norm_num) (by norm_num) price.1 price.1 price.2.1 price.2.2

/-- Povzetek: sorazmernost; graf F(x) = k·x je premica skozi izhodišče, naklon med poljubnima točkama je k.
trditev: FIZ-SS-1/proznost#povzetek-hook
besedilo: »Hookov zakon: $F = k\,x$; sila in raztezek sta premo sorazmerna, graf $F(x)$ je premica skozi izhodišče.« -/
theorem povzetek_hook (k F G x y : ℝ) (hxy : x ≠ y) (h1 : Hook k F x) (h2 : Hook k G y) :
    F = k * x ∧ Hook k 0 0 ∧ (G - F) / (y - x) = k ∧ ∀ c, Hook k (c * F) (c * x) := by
  unfold Hook at *
  refine ⟨h1, by simp, ?_, fun c => by rw [h1]; ring⟩
  rw [div_eq_iff (sub_ne_zero.2 hxy.symm), h1, h2]; ring

example := povzetek_hook 80 80 160 1 2 (by norm_num) (by norm_num [Hook]) (by norm_num [Hook])

/-- Povzetek: vzporedno (k₁, k₂ > 0) je trše od obeh.
trditev: FIZ-SS-1/proznost#povzetek-vzporedno
besedilo: »Vzporedna vezava: enak raztezek, sili se seštejeta, $k_\mathrm{v} = k_1 + k_2$ (trše).« -/
theorem povzetek_vzporedno (k₁ k₂ : ℝ) (h1 : 0 < k₁) (h2 : 0 < k₂) :
    (∀ F x, Vzp k₁ k₂ F x ↔ ∃ F₁ F₂, F₁ = k₁ * x ∧ F₂ = k₂ * x ∧ F = F₁ + F₂) ∧
      (∀ F x, Vzp k₁ k₂ F x ↔ Hook (k₁ + k₂) F x) ∧ k₁ < k₁ + k₂ ∧ k₂ < k₁ + k₂ :=
  ⟨fun _ _ => Iff.rfl, fun _ _ => vzp_k, by linarith, by linarith⟩

example := povzetek_vzporedno 300 600 (by norm_num) (by norm_num)

/-- Povzetek: zaporedno (k₁, k₂, k > 0) je mehkejše od obeh.
trditev: FIZ-SS-1/proznost#povzetek-zaporedno
besedilo: »Zaporedna vezava: enaka sila, raztezka se seštejeta, $\dfrac{1}{k_\mathrm{z}} = \dfrac{1}{k_1} + \dfrac{1}{k_2}$ (mehkejše).« -/
theorem povzetek_zaporedno (k₁ k₂ k : ℝ) (h1 : 0 < k₁) (h2 : 0 < k₂) (hk : 0 < k) (h : ∀ F x, Zap k₁ k₂ F x ↔ Hook k F x) :
    1 / k = 1 / k₁ + 1 / k₂ ∧ k < k₁ ∧ k < k₂ := by
  have e := (koeficient_zaporedno k₁ k₂ k h1 h2 hk).1 h
  have p1 : 0 < 1 / k₁ := by positivity
  have p2 : 0 < 1 / k₂ := by positivity
  exact ⟨e, (one_div_lt_one_div h1 hk).1 (by linarith), (one_div_lt_one_div h2 hk).1 (by linarith)⟩

example := povzetek_zaporedno 200 200 100 (by norm_num) (by norm_num) (by norm_num)
  ((koeficient_zaporedno 200 200 100 (by norm_num) (by norm_num) (by norm_num)).2 (by norm_num))

/-! ## Korak za korakom -/

/-- Ena vzmet.
trditev: FIZ-SS-1/proznost#ena-vzmet
besedilo: »Ena vzmet: $x = \dfrac{6\,\mathrm{N}}{200\,\mathrm{N/m}} = 0{,}03\,\mathrm{m}$, torej $3\,\mathrm{cm}$.« -/
theorem ena_vzmet (x : ℝ) (h : Hook 200 6 x) : x = 6 / 200 ∧ (6 / 200 : ℝ) = 0.03 ∧ x = 3 * cm := by
  rw [(hook_x (by norm_num)).1 h]; norm_num [cm]

example := ena_vzmet _ price.1

/-- Dve zaporedno: koeficient iz sile in raztezka.
trditev: FIZ-SS-1/proznost#dve-zaporedno
besedilo: »Dve taki vzmeti zaporedno: vsaka nosi $6\,\mathrm{N}$ in se raztegne za $3\,\mathrm{cm}$. Skupaj $6\,\mathrm{cm}$. Sila $6\,\mathrm{N}$ in raztezek $0{,}06\,\mathrm{m}$ dasta $k_\mathrm{z} = 100\,\mathrm{N/m}$, pol manj.« -/
theorem dve_zaporedno (x₁ x k : ℝ) (h1 : Hook 200 6 x₁) (h : Zap 200 200 6 x) :
    x₁ = 3 * cm ∧ x = 6 * cm ∧ x = 0.06 ∧ (Hook k 6 x ↔ k = 100) ∧ (100 : ℝ) = 200 / 2 := by
  have e : x = 0.06 := by rw [(zap_x (by norm_num) (by norm_num)).1 h]; norm_num
  refine ⟨(ena_vzmet x₁ h1).2.2, by rw [e]; norm_num [cm], e, ?_, by norm_num⟩
  unfold Hook; rw [e]; constructor <;> intro H
  · norm_num at H; linarith
  · rw [H]; norm_num

example := dve_zaporedno _ _ 100 price.1 price.2.1

/-- Dve vzporedno: vsaka nosi 3 N; koeficient iz sile in raztezka.
trditev: FIZ-SS-1/proznost#dve-vzporedno
besedilo: »Dve taki vzmeti vzporedno: vsaka nosi polovico, $3\,\mathrm{N}$, in se raztegne za $1{,}5\,\mathrm{cm}$. Sila $6\,\mathrm{N}$ in raztezek $0{,}015\,\mathrm{m}$ dasta $k_\mathrm{v} = 400\,\mathrm{N/m}$, dvakrat več.« -/
theorem dve_vzporedno (x k : ℝ) (h : Vzp 200 200 6 x) :
    Hook 200 (6 / 2) x ∧ (6 / 2 : ℝ) = 3 ∧ x = 1.5 * cm ∧ x = 0.015 ∧ (Hook k 6 x ↔ k = 400) ∧ (400 : ℝ) = 2 * 200 := by
  have e : x = 0.015 := by rw [(obrazec_precka _ _ _ _ (by norm_num) (by norm_num)).1 h]; norm_num
  rw [e]
  refine ⟨by norm_num [Hook], by norm_num, by norm_num [cm], rfl, ?_, by norm_num⟩
  unfold Hook; constructor <;> intro H
  · norm_num at H; linarith
  · rw [H]; norm_num

example := dve_vzporedno _ 400 price.2.2

/-- Vrstice preglednice: sila na vzmet, raztezek v cm, koeficient sestava.
trditev: FIZ-SS-1/proznost#preglednica-vezav
besedilo: »| ena | 6 N | 3 cm | 200 | | zaporedno | 6 N | 6 cm | 100 | | vzporedno | 3 N | 1,5 cm | 400 |« -/
theorem preglednica_vezav : Hook 200 6 (3 * cm) ∧ (Zap 200 200 6 (6 * cm) ∧ Hook 100 6 (6 * cm)) ∧
    Vzp 200 200 6 (1.5 * cm) ∧ Hook 200 3 (1.5 * cm) ∧ Hook 400 6 (1.5 * cm) := by
  refine ⟨by norm_num [Hook, cm], ⟨(zap_x (by norm_num) (by norm_num)).2 (by norm_num [cm]), by norm_num [Hook, cm]⟩,
    vzp_k.2 (by norm_num [Hook, cm]), by norm_num [Hook, cm], by norm_num [Hook, cm]⟩

/-- Metina lestvica: vzmet, ki se pri 0,5 kg raztegne za 2 cm (sila m·g, g > 0), se pri 2 kg za 8 cm, pri 1 kg za 4 cm; x
centimetrov pomeni x četrtin kilograma.
trditev: FIZ-SS-1/proznost#metina-lestvica
besedilo: »vsak centimeter pomeni četrt kilograma« -/
theorem metina_lestvica (k g : ℝ) (hg : 0 < g) (h : Hook k (0.5 * g) (2 * cm)) :
    (∀ m x, Hook k (m * g) (x * cm) ↔ m = x * (1 / 4)) ∧ Hook k (2 * g) (8 * cm) ∧ Hook k (1 * g) (4 * cm) := by
  have e : k * cm = g * (1 / 4) := by unfold Hook at h; linarith
  have H : ∀ m x, Hook k (m * g) (x * cm) ↔ m = x * (1 / 4) := fun m x => by
    unfold Hook
    rw [show k * (x * cm) = x * (1 / 4) * g by linear_combination x * e, mul_left_inj' hg.ne']
  exact ⟨H, (H _ _).2 (by norm_num), (H _ _).2 (by norm_num)⟩

example := metina_lestvica 250 10 (by norm_num) (by norm_num [Hook, cm])

/-- Dve enaki vzmeti ob sebi: vsaka nosi polovico, sestav je dvakrat trši.
trditev: FIZ-SS-1/proznost#metina-precka
besedilo: »Zdaj je vsaka nosila polovico in sestav je bil dvakrat trši od ene vzmeti« -/
theorem metina_precka (k F x : ℝ) (h : Vzp k k F x) : Hook k (F / 2) x ∧ Hook (2 * k) F x := by
  have := vzp_k.1 h
  unfold Hook at *; constructor <;> linarith

example := metina_precka 200 6 _ price.2.2

/-! ## Preveri se -/

/-- Za dolžino vzmeti l + x (l > 0) noben količnik c ≠ 0 ne da sorazmerja: pri sili nič je dolžina l, ne 0.
trditev: FIZ-SS-1/proznost#dolzina-ni-sorazmerna
besedilo: »Sorazmerje velja za raztezek, ne za dolžino. Neobremenjena vzmet ima dolžino, sila nanjo pa je nič.« -/
theorem dolzina_ni_sorazmerna (k l : ℝ) (hl : 0 < l) :
    Hook k 0 0 ∧ 0 < l + 0 ∧ ¬ ∃ c, c ≠ 0 ∧ ∀ F x, Hook k F x → F = c * (l + x) := by
  refine ⟨by simp [Hook], by linarith, ?_⟩
  rintro ⟨c, hc, H⟩
  have := H 0 0 (by simp [Hook])
  rw [add_zero] at this
  exact mul_ne_zero hc hl.ne' this.symm

example := dolzina_ni_sorazmerna 80 0.1 (by norm_num)

/-- Večji k da pri isti sili F > 0 manjši raztezek.
trditev: FIZ-SS-1/proznost#trda-vzmet
besedilo: »Ravno obratno: velik $k$ pomeni trdo vzmet, ki se pri isti sili raztegne manj.« -/
theorem trda_vzmet (k₁ k₂ F x y : ℝ) (h1 : 0 < k₁) (h : k₁ < k₂) (hF : 0 < F) (hx : Hook k₁ F x) (hy : Hook k₂ F y) : y < x :=
  (drsnik_k k₁ k₂ h1 h).2.2.1 F x y hF hx hy

example := trda_vzmet 1 2 2 2 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num [Hook]) (by norm_num [Hook])

/-- Napačen odgovor 2,5 je koeficient v N/cm.
trditev: FIZ-SS-1/proznost#kviz-enote
besedilo: »To je $\dfrac{10}{4}$ v $\mathrm{N/cm}$. Raztezek pretvori v metre: $4\,\mathrm{cm} = 0{,}04\,\mathrm{m}$.« -/
theorem kviz_enote : (10 / 4 : ℝ) = 2.5 ∧ 4 * cm = 0.04 ∧ 2.5 / cm = 250 := by norm_num [cm]

/-- Napačen odgovor 0,004 je obratna vrednost pravega (F, x ≠ 0).
trditev: FIZ-SS-1/proznost#kviz-obratno
besedilo: »To je $\dfrac{x}{F}$, deljenje v obratni smeri. Sila je v števcu: $k = \dfrac{F}{x}$.« -/
theorem kviz_obratno (k F x : ℝ) (hx : x ≠ 0) (h : Hook k F x) :
    (0.04 / 10 : ℝ) = 0.004 ∧ k = F / x ∧ x / F = 1 / k ∧ (0.004 : ℝ) ≠ 250 := by
  unfold Hook at h
  refine ⟨by norm_num, by rw [eq_div_iff hx, h], ?_, by norm_num⟩
  rw [h, div_mul_cancel_right₀ hx, one_div]

example := kviz_obratno 250 10 0.04 (by norm_num) (by norm_num [Hook])

/-- Napačen odgovor 40 je produkt, količnik je 250.
trditev: FIZ-SS-1/proznost#kviz-produkt
besedilo: »To je $10 \cdot 4$. Koeficient je količnik sile in raztezka, ne produkt.« -/
theorem kviz_produkt (k : ℝ) (h : Hook k 10 (4 * cm)) : (10 * 4 : ℝ) = 40 ∧ k = 10 / (4 * cm) ∧ k ≠ 40 := by
  have e := (kviz_obratno k 10 (4 * cm) (by norm_num [cm]) h).2.1
  exact ⟨by norm_num, e, by rw [e]; norm_num [cm]⟩

example := kviz_produkt 250 (by norm_num [Hook, cm])

/-- Vzmet B: 10 N pri 10 cm da 100 N/m.
trditev: FIZ-SS-1/proznost#kviz-vzmet-b
besedilo: »To je vzmet B, ne A: pri $10\,\mathrm{N}$ se raztegne za $10\,\mathrm{cm}$.« -/
theorem kviz_vzmet_b (k : ℝ) : Hook k 10 (10 * cm) ↔ k = 100 := by
  unfold Hook cm; constructor <;> intro h <;> linarith

/-- Koeficient vzmeti A.
trditev: FIZ-SS-1/proznost#kviz-vzmet-a
besedilo: »Z grafa: pri $x = 4\,\mathrm{cm} = 0{,}04\,\mathrm{m}$ je $F = 10\,\mathrm{N}$, zato $k = \dfrac{10\,\mathrm{N}}{0{,}04\,\mathrm{m}} = 250\,\mathrm{N/m}$.« -/
theorem kviz_vzmet_a (k : ℝ) (h : Hook k 10 (4 * cm)) : 4 * cm = 0.04 ∧ k = 10 / 0.04 ∧ (10 / 0.04 : ℝ) = 250 := by
  have e : 4 * cm = 0.04 := by norm_num [cm]
  rw [e] at h
  exact ⟨e, (kviz_obratno k 10 0.04 (by norm_num) h).2.1, by norm_num⟩

example := kviz_vzmet_a 250 (by norm_num [Hook, cm])

/-- Koeficienta se pri zaporedni vezavi nikoli ne seštejeta (k₁, k₂ > 0).
trditev: FIZ-SS-1/proznost#kviz-sestevanje
besedilo: »Seštejeta se le pri vzporedni vezavi. Pri zaporedni nosi vsaka vzmet celo breme.« -/
theorem kviz_sestevanje (k₁ k₂ : ℝ) (h1 : 0 < k₁) (h2 : 0 < k₂) :
    (∀ F x, Vzp k₁ k₂ F x ↔ Hook (k₁ + k₂) F x) ∧ ¬ (∀ F x, Zap k₁ k₂ F x ↔ Hook (k₁ + k₂) F x) ∧
      ∀ F x, Zap k₁ k₂ F x → ∃ x₁ x₂, F = k₁ * x₁ ∧ F = k₂ * x₂ ∧ x = x₁ + x₂ := by
  refine ⟨fun _ _ => vzp_k, fun H => ?_, fun _ _ h => h⟩
  linarith [(povzetek_zaporedno k₁ k₂ (k₁ + k₂) h1 h2 (by linarith) H).2.1]

example := kviz_sestevanje 200 200 (by norm_num) (by norm_num)
example := (kviz_sestevanje 200 200 (by norm_num) (by norm_num)).2.2 _ _ price.2.1

/-- Pretvorba Lukovega (napačnega) raztezka je pravilna; pravi raztezek pri zaporedni vezavi je drugačen.
trditev: FIZ-SS-1/proznost#kviz-pretvorba
besedilo: »Pretvorba je pravilna: $\dfrac{6}{400}\,\mathrm{m} = 1{,}5\,\mathrm{cm}$. Napaka je že pri koeficientu.« -/
theorem kviz_pretvorba (x : ℝ) (h : Zap 200 200 6 x) : (6 / 400 : ℝ) = 1.5 * cm ∧ x ≠ 6 / 400 := by
  rw [(dve_zaporedno 0.03 x 100 price.1 h).2.2.1]; norm_num [cm]

example := kviz_pretvorba _ price.2.1

/-- Enaki vzmeti zaporedno: raztezka se seštejeta (dvakratni raztezek ene), koeficient je pol manjši.
trditev: FIZ-SS-1/proznost#kviz-razpolovi
besedilo: »Enaki vzmeti skupaj nista enaki eni: raztezka se seštejeta, koeficient se razpolovi.« -/
theorem kviz_razpolovi (k F x y : ℝ) (hk : 0 < k) (h1 : Hook k F x) (h2 : Zap k k F y) : y = x + x ∧ Hook (k / 2) F y := by
  have e := janova_zmota k F x y hk h1 h2
  exact ⟨by rw [e.2.2.1]; ring, e.1⟩

example := kviz_razpolovi 200 6 _ _ (by norm_num) price.1 price.2.1

/-- Lukova naloga pravilno (k > 0).
trditev: FIZ-SS-1/proznost#kviz-luka
besedilo: »$\dfrac{1}{k_\mathrm{z}} = \dfrac{1}{200} + \dfrac{1}{200}$, torej $k_\mathrm{z} = 100\,\mathrm{N/m}$ in $x = \dfrac{6\,\mathrm{N}}{100\,\mathrm{N/m}} = 0{,}06\,\mathrm{m}$.« -/
theorem kviz_luka (k x : ℝ) (h : Zap 200 200 6 x) :
    (1 / k = 1 / 200 + 1 / 200 ↔ k = 100) ∧ x = 6 / 100 ∧ (6 / 100 : ℝ) = 0.06 := by
  refine ⟨?_, by rw [(dve_zaporedno 0.03 x 100 price.1 h).2.2.1]; norm_num, by norm_num⟩
  rw [show (1 / 200 + 1 / 200 : ℝ) = 1 / 100 by norm_num, one_div, one_div, inv_inj]

example := kviz_luka 100 _ price.2.1

/-- Štirje sestavi vzmeti po 200 N/m pri istem bremenu F > 0: koeficienti in vrstni red raztezkov; vsaka zaporedno dodana vzmet
raztegne sestav še za F/200.
trditev: FIZ-SS-1/proznost#kviz-razvrsti
besedilo: »Manjši raztezek pomeni tršo vzmet. Vzporedno: $k = 400\,\mathrm{N/m}$; ena: $200\,\mathrm{N/m}$; dve zaporedno: $100\,\mathrm{N/m}$; tri zaporedno: $\dfrac{1}{k} = \dfrac{3}{200}$, torej $k \approx 67\,\mathrm{N/m}$. Pri zaporedni vezavi se vsaka dodana vzmet raztegne za enako, zato raztezek raste.« -/
theorem kviz_razvrsti (F x₁ x₂ x₃ x₄ k : ℝ) (hF : 0 < F) (h1 : Vzp 200 200 F x₁) (h2 : Hook 200 F x₂) (h3 : Zap 200 200 F x₃)
    (h4 : x₄ = F / 200 + F / 200 + F / 200) :
    Hook 400 F x₁ ∧ Hook 100 F x₃ ∧ (1 / k = 1 / 200 + 1 / 200 + 1 / 200 ↔ 1 / k = 3 / 200) ∧ (Hook k F x₄ ↔ k = 200 / 3) ∧
      |(200 / 3 : ℝ) - 67| < 0.5 ∧ x₃ - x₂ = F / 200 ∧ x₄ - x₃ = F / 200 ∧ x₁ < x₂ ∧ x₂ < x₃ ∧ x₃ < x₄ := by
  have e1 := (obrazec_precka _ _ _ _ (by norm_num) (by norm_num)).1 h1
  have e2 := (hook_x (by norm_num)).1 h2
  have e3 := (zap_x (by norm_num) (by norm_num)).1 h3
  norm_num at e1
  refine ⟨by unfold Hook; linarith, by unfold Hook; linarith, by norm_num, ?_, by ocena, by linarith, by linarith, by linarith,
    by linarith, by linarith⟩
  unfold Hook
  rw [show k * x₄ = F * (k * 3 / 200) by rw [h4]; ring]
  constructor
  · intro H
    have : F * (k * 3 / 200) = F * 1 := by linarith
    linarith [mul_left_cancel₀ hF.ne' this]
  · rintro rfl; ring

example := kviz_razvrsti 6 _ _ _ (6 / 200 + 6 / 200 + 6 / 200) (200 / 3) (by norm_num) price.2.2 price.1 price.2.1 rfl

/-- Brez sile je raztezek nič pri vsakem k > 0.
trditev: FIZ-SS-1/proznost#kviz-nicla
besedilo: »Brez bremena je raztezek nič pri vsakem $k$« -/
theorem kviz_nicla (k x : ℝ) (hk : 0 < k) : Hook k 0 x ↔ x = 0 := by
  rw [hook_x hk, zero_div]

example := kviz_nicla 80 0 (by norm_num)

/-- Napačen odgovor 7,4 pride iz zaporedne vezave; vzporedna ima 900 N/m.
trditev: FIZ-SS-1/proznost#moka-zaporedno
besedilo: »Uporabil si zaporedno formulo, $k_\mathrm{z} = 200\,\mathrm{N/m}$. Vzmeti sta vzporedni: $k_\mathrm{v} = 300 + 600 = 900\,\mathrm{N/m}$.« -/
theorem moka_zaporedno (y : ℝ) (h : Zap 300 600 (1.5 * 9.81) y) :
    Hook 200 (1.5 * 9.81) y ∧ |y / cm - 7.4| < 0.05 ∧ (300 + 600 : ℝ) = 900 ∧ ∀ F x, Vzp 300 600 F x ↔ Hook 900 F x := by
  have e : Hook 200 (1.5 * 9.81) y := by
    have := (zap_k (by norm_num) (by norm_num)).1 h
    rwa [(kosarica_preizkus _ prica_kosarica).1] at this
  refine ⟨e, ?_, by norm_num, fun F x => ?_⟩
  · rw [(hook_x (by norm_num)).1 e]; unfold cm; ocena
  · rw [vzp_k, show (300 + 600 : ℝ) = 900 by norm_num]

example := moka_zaporedno (1.5 * 9.81 / 300 + 1.5 * 9.81 / 600) ((zap_x (by norm_num) (by norm_num)).2 rfl)

/-- Napačen odgovor 0,17: masa namesto teže.
trditev: FIZ-SS-1/proznost#moka-masa
besedilo: »Delil si maso namesto teže: $\dfrac{1{,}5}{900}\,\mathrm{m}$. Na vzmeti deluje teža $m\,g = 14{,}715\,\mathrm{N}$.« -/
theorem moka_masa : |(1.5 / 900 : ℝ) / cm - 0.17| < 0.005 ∧ (1.5 * 9.81 : ℝ) = 14.715 := by
  refine ⟨by unfold cm; ocena, by norm_num⟩

/-- Pravilni rezultat; 0,016 je isti raztezek v metrih.
trditev: FIZ-SS-1/proznost#moka-metri
besedilo: »To je rezultat v metrih. Vprašanje sprašuje po centimetrih: pomnoži s $100$.« -/
theorem moka_metri (x : ℝ) (h : Vzp 300 600 (1.5 * 9.81) x) :
    |x - 0.016| < 0.0005 ∧ (∀ y, y / cm = y * 100) ∧ |x * 100 - 1.6| < 0.05 := by
  rw [(obrazec_precka _ _ _ _ (by norm_num) (by norm_num)).1 h]
  exact ⟨by ocena, fun y => by unfold cm; ring, by ocena⟩

/-- pomozno -/
theorem prica_moka : Vzp 300 600 (1.5 * 9.81) (1.5 * 9.81 / 900) := vzp_k.2 (by norm_num [Hook])

example := moka_metri _ prica_moka

/-- Vrečka moke na prečki.
trditev: FIZ-SS-1/proznost#moka-resitev
besedilo: »$F = m\,g = 1{,}5\,\mathrm{kg} \cdot 9{,}81\,\mathrm{m/s^2} = 14{,}715\,\mathrm{N}$; $k_\mathrm{v} = 900\,\mathrm{N/m}$; $x = \dfrac{14{,}715\,\mathrm{N}}{900\,\mathrm{N/m}} \approx 0{,}016\,\mathrm{m} \approx 1{,}6\,\mathrm{cm}$ (na dve mesti, kot je podana masa).« -/
theorem moka_resitev (F x : ℝ) (hF : F = 1.5 * 9.81) (h : Vzp 300 600 F x) :
    F = 14.715 ∧ (300 + 600 : ℝ) = 900 ∧ x = 14.715 / 900 ∧ |x - 0.016| < 0.0005 ∧ |x / cm - 1.6| < 0.05 := by
  rw [hF] at h
  have e : x = 14.715 / 900 := by rw [(obrazec_precka _ _ _ _ (by norm_num) (by norm_num)).1 h]; norm_num
  exact ⟨by rw [hF]; norm_num, by norm_num, e, (moka_metri x h).1, by rw [e]; unfold cm; ocena⟩

example := moka_resitev _ _ rfl prica_moka

end Evklid.Lekcije.FIZ_SS_1.Proznost
