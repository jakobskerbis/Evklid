/-
vir: content/lessons/FIZ-SS-2/temperatura-in-raztezanje.md
sha256: 49763e3dba1a0191194be0cb053252be3e6274d52f83fbf05b25a4873ab70f2d
Model: količine so realna števila, enote so izpuščene; osnovne enote SI, `mm`, `cm` sta faktorja (v metrih), prostornine so
v enoti, ki jo pove docstring (mm³, cm³, L; enota se krajša). `Raz k x d` = k·x·d je raztezek (α, L₀, ΔT ali β, V₀, ΔT);
obrazec je izpeljan iz sorazmernosti, ki jo lekcija povzame iz meritev. Telo se v vse smeri raztegne za isti faktor 1 + αΔT
(predpostavka lekcije); votel prostor je zato skaliran z istim faktorjem. `K t` = t + 273. Približek β ≈ 3α je dokazan z oceno
napake. »≈« je dokazan z mejami na zapisana mesta.
Ni v Leanu: izmerjeni koeficienti, nihanje delcev, da se telesa res tako raztezajo (izkustvo), anomalija vode, sile pri
preprečenem raztezanju, trajnost zalivk, debelina lasu, termoskop, simulacija, analogija z vrsto ljudi.
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false

namespace Evklid.Lekcije.FIZ_SS_2.TemperaturaInRaztezanje

open scoped Pointwise

/-- Raztezek: koeficient k, začetna dolžina ali prostornina x, sprememba temperature d. -/
def Raz (k x d : ℝ) : ℝ := k * x * d
/-- Absolutna temperatura za t stopinj Celzija. -/
def K (t : ℝ) : ℝ := t + 273
/-- Milimeter v metrih. -/
noncomputable def mm : ℝ := 1 / 1000
/-- Centimeter v metrih. -/
noncomputable def cm : ℝ := 1 / 100
/-- Milijoninka: enota 10⁻⁶ na kelvin. -/
noncomputable def mio : ℝ := 1 / 1000000

/-! ## Razlaga: dolžinsko raztezanje -/

/-- Razlika temperatur je v kelvinih ista kot v °C.
trditev: FIZ-SS-2/temperatura-in-raztezanje#razlika-temperatur
besedilo: »Razlika temperatur je v obeh lestvicah enaka: segrevanje z $20\,^\circ\mathrm{C}$ na $37\,^\circ\mathrm{C}$ je sprememba $\Delta T = 17\,\mathrm{K}$« -/
theorem razlika : (∀ s t, K t - K s = t - s) ∧ K 37 - K 20 = 17 := ⟨fun _ _ => by unfold K; ring, by norm_num [K]⟩

/-- Količina f(x, d), sorazmerna z x in z d, je f(1, 1)·x·d.
pomozno -/
theorem sorazmeren (f : ℝ → ℝ → ℝ) (k : ℝ) (h₁ : ∀ a x d, f (a * x) d = a * f x d) (h₂ : ∀ a x d, f x (a * d) = a * f x d)
    (hk : f 1 1 = k) : ∀ x d, f x d = Raz k x d := fun x d => by
  have e₁ := h₁ x 1 d
  have e₂ := h₂ d 1 1
  rw [mul_one] at e₁ e₂
  rw [e₁, e₂, hk, Raz]; ring

/-- Sklepanje v dveh korakih za ploščico 0,12 m.
trditev: FIZ-SS-2/temperatura-in-raztezanje#dva-koraka
besedilo: »Sklepamo v dveh korakih. Če se en meter pri $1\,\mathrm{K}$ podaljša za $0{,}012\,\mathrm{mm}$, se pri $17\,\mathrm{K}$ podaljša $17$-krat več. Ploščica pa je dolga le $0{,}12$ metra, zato je njen podaljšek le $0{,}12$-krat tolikšen:« -/
theorem dva_koraka (f : ℝ → ℝ → ℝ) (h₁ : ∀ a x d, f (a * x) d = a * f x d) (h₂ : ∀ a x d, f x (a * d) = a * f x d)
    (hk : f 1 1 = 0.012 * mm) : f 1 17 = 17 * (0.012 * mm) ∧ f 0.12 17 = 0.12 * f 1 17 := by
  simp only [sorazmeren f _ h₁ h₂ hk, Raz]; constructor <;> ring

example := dva_koraka (fun x d => 0.012 * mm * x * d) (fun _ _ _ => by ring) (fun _ _ _ => by ring) (by ring)

/-- Tabela: vse tri vrstice; zadnja je zaokrožena na tisočinko milimetra.
trditev: FIZ-SS-2/temperatura-in-raztezanje#tabela
besedilo: »| $1\,\mathrm{m}$ | $1\,\mathrm{K}$ | $0{,}012\,\mathrm{mm}$ | | $1\,\mathrm{m}$ | $17\,\mathrm{K}$ | $0{,}204\,\mathrm{mm}$ | | $0{,}12\,\mathrm{m}$ | $17\,\mathrm{K}$ | $0{,}024\,\mathrm{mm}$ |« -/
theorem tabela (f : ℝ → ℝ → ℝ) (h₁ : ∀ a x d, f (a * x) d = a * f x d) (h₂ : ∀ a x d, f x (a * d) = a * f x d)
    (hk : f 1 1 = 0.012 * mm) : f 1 1 = 0.012 * mm ∧ f 1 17 = 0.204 * mm ∧ |f 0.12 17 / mm - 0.024| < 0.0005 := by
  simp only [sorazmeren f _ h₁ h₂ hk, Raz]; norm_num [mm, abs_lt]

example := tabela (fun x d => 0.012 * mm * x * d) (fun _ _ _ => by ring) (fun _ _ _ => by ring) (by ring)

/-- Ploščica 12 cm od 20 °C do 37 °C.
trditev: FIZ-SS-2/temperatura-in-raztezanje#ploscica
besedilo: »Ploščica se v telesu podaljša za približno $0{,}024\,\mathrm{mm}$« -/
theorem ploscica : |Raz (12 * mio) (12 * cm) (37 - 20) / mm - 0.024| < 0.0005 := by norm_num [Raz, mio, cm, mm, abs_lt]

/-- Koeficient je relativni podaljšek pri 1 K, enak za vsako dolžino x ≠ 0; za jeklo 0,012 mm na meter.
trditev: FIZ-SS-2/temperatura-in-raztezanje#koeficient
besedilo: »**linearni razteznostni koeficient** $\alpha$: relativni podaljšek (podaljšek, deljen z začetno dolžino) pri segrevanju za $1\,\mathrm{K}$. Za naše jeklo je $\alpha = 12 \cdot 10^{-6}\,\mathrm{K^{-1}}$, ker je $0{,}012\,\mathrm{mm}$ dvanajst milijonink metra.« -/
theorem koeficient (f : ℝ → ℝ → ℝ) (α : ℝ) (h₁ : ∀ a x d, f (a * x) d = a * f x d) (h₂ : ∀ a x d, f x (a * d) = a * f x d)
    (hα : f 1 1 = α) (x : ℝ) (hx : x ≠ 0) : f x 1 / x = α ∧ (f 1 1 = 0.012 * mm → α = 12 * mio) := by
  refine ⟨?_, fun h => by rw [← hα, h]; norm_num [mm, mio]⟩
  rw [sorazmeren f _ h₁ h₂ hα, Raz]; field_simp

example := (koeficient (fun x d => 0.012 * mm * x * d) (0.012 * mm) (fun _ _ _ => by ring) (fun _ _ _ => by ring) (by ring)
  2 (by norm_num)).2 (by ring)

/-- Podaljšek, sorazmeren z L₀ in ΔT, s koeficientom α (podaljšek enote dolžine za 1 K).
trditev: FIZ-SS-2/temperatura-in-raztezanje#podaljsek
besedilo: »$$\Delta L = \alpha L_0 \Delta T$$« -/
theorem podaljsek (f : ℝ → ℝ → ℝ) (α : ℝ) (h₁ : ∀ a x d, f (a * x) d = a * f x d) (h₂ : ∀ a x d, f x (a * d) = a * f x d)
    (hα : f 1 1 = α) (L₀ d : ℝ) : f L₀ d = α * L₀ * d := sorazmeren f α h₁ h₂ hα L₀ d

example := podaljsek (fun x d => 3 * x * d) 3 (fun _ _ _ => by ring) (fun _ _ _ => by ring) (by norm_num) 5 7

/-- Nova dolžina je začetna dolžina skupaj s podaljškom.
trditev: FIZ-SS-2/temperatura-in-raztezanje#nova-dolzina
besedilo: »$$L = L_0 (1 + \alpha \Delta T)$$« -/
theorem nova_dolzina (L L₀ α d : ℝ) (h : L - L₀ = Raz α L₀ d) : L = L₀ * (1 + α * d) := by unfold Raz at h; linarith

example := nova_dolzina 8 2 1 3 (by norm_num [Raz])

/-- Pri ohlajanju (ΔT < 0) je podaljšek negativen (α, L₀ > 0).
trditev: FIZ-SS-2/temperatura-in-raztezanje#ohlajanje
besedilo: »Pri ohlajanju je $\Delta T$ negativna in telo se skrči.« -/
theorem ohlajanje (α L₀ t₁ t₂ : ℝ) (hα : 0 < α) (hL : 0 < L₀) (h : t₂ < t₁) : t₂ - t₁ < 0 ∧ L₀ + Raz α L₀ (t₂ - t₁) < L₀ := by
  have := mul_neg_of_pos_of_neg (mul_pos hα hL) (sub_neg.2 h)
  exact ⟨by linarith, by unfold Raz; linarith⟩

example := ohlajanje 1 1 2 1 (by norm_num) (by norm_num) (by norm_num)

/-- Premisli: zalivka (večji koeficient) se pri segrevanju razširi in pri ohlajanju skrči bolj kot zob enake mere V > 0.
trditev: FIZ-SS-2/temperatura-in-raztezanje#zalivka-in-zob
besedilo: »Ob vročem čaju bi se zalivka razširila bolj kot zob in pritiskala na steno. Ob sladoledu bi se skrčila bolj kot zob, zato bi ob robu nastala reža.« -/
theorem zalivka_zob (a b V d : ℝ) (hb : 0 < b) (h : b < a) (hV : 0 < V) :
    (0 < d → 0 < Raz b V d ∧ Raz b V d < Raz a V d) ∧ (d < 0 → Raz b V d < 0 ∧ Raz a V d < Raz b V d) := by
  have h1 := mul_pos hb hV
  have h2 := mul_pos (sub_pos.2 h) hV
  unfold Raz
  refine ⟨fun hd => ⟨mul_pos h1 hd, ?_⟩, fun hd => ⟨mul_neg_of_pos_of_neg h1 hd, ?_⟩⟩
  · linarith [mul_pos h2 hd]
  · linarith [mul_neg_of_pos_of_neg h2 hd]

example := (zalivka_zob 25 11 1 20 (by norm_num) (by norm_num) (by norm_num)).1 (by norm_num)
example := (zalivka_zob 25 11 1 (-20) (by norm_num) (by norm_num) (by norm_num)).2 (by norm_num)

/-! ## Prostorninsko raztezanje -/

/-- Jeklena kocka z robom a, segreta za 100 K.
trditev: FIZ-SS-2/temperatura-in-raztezanje#jeklena-kocka
besedilo: »Vsak rob se poveča za faktor $1 + \alpha \Delta T = 1{,}0012$. Prostornina kocke je rob na tretjo, zato se poveča za faktor $1{,}0012^3 \approx 1{,}0036$. To je skoraj natanko $1 + 3 \cdot 0{,}0012$: prostornina zraste trikrat toliko kot posamezni rob.« -/
theorem kocka (a : ℝ) (ha : 0 < a) : (a + Raz (12 * mio) a 100) / a = 1.0012 ∧
    (a + Raz (12 * mio) a 100) ^ 3 / a ^ 3 = 1.0012 ^ 3 ∧ |(1.0012 : ℝ) ^ 3 - 1.0036| < 0.00005 ∧
      |(1.0012 : ℝ) ^ 3 - (1 + 3 * 0.0012)| < 0.00001 := by
  have e : a + Raz (12 * mio) a 100 = a * 1.0012 := by norm_num [Raz, mio]; ring
  rw [e, mul_pow]
  exact ⟨by field_simp, by field_simp, by norm_num [abs_lt], by norm_num [abs_lt]⟩

example := kocka 2 (by norm_num)

/-- Povečanje prostornine, sorazmerno z V₀ in ΔT; β je povečanje enote prostornine za 1 K.
trditev: FIZ-SS-2/temperatura-in-raztezanje#prostorninsko
besedilo: »$$\Delta V = \beta V_0 \Delta T$$« -/
theorem prostorninsko (f : ℝ → ℝ → ℝ) (β : ℝ) (h₁ : ∀ a x d, f (a * x) d = a * f x d) (h₂ : ∀ a x d, f x (a * d) = a * f x d)
    (hβ : f 1 1 = β) (V₀ d : ℝ) : f V₀ d = β * V₀ * d := sorazmeren f β h₁ h₂ hβ V₀ d

example := prostorninsko (fun x d => 3 * x * d) 3 (fun _ _ _ => by ring) (fun _ _ _ => by ring) (by norm_num) 5 7

/-- Prostorninski koeficient telesa, ki se v vse smeri raztegne za 1 + αΔT: natančna vrednost in ocena odstopanja od 3α.
pomozno -/
theorem beta {α β V₀ d : ℝ} (hV : V₀ ≠ 0) (hd : d ≠ 0) (h : V₀ * (1 + α * d) ^ 3 - V₀ = Raz β V₀ d) :
    β = 3 * α + 3 * α ^ 2 * d + α ^ 3 * d ^ 2 := by
  have : V₀ * d * (β - (3 * α + 3 * α ^ 2 * d + α ^ 3 * d ^ 2)) = 0 := by unfold Raz at h; linear_combination -h
  linarith [(mul_eq_zero.1 this).resolve_left (mul_ne_zero hV hd)]

/-- pomozno -/
theorem beta_ocena {α β V₀ d x : ℝ} (hα : 0 < α) (hV : V₀ ≠ 0) (hd : d ≠ 0) (h : V₀ * (1 + α * d) ^ 3 - V₀ = Raz β V₀ d)
    (h1 : |α * d| ≤ x) : |β / (3 * α) - 1| ≤ x + x ^ 2 / 3 := by
  have e : β / (3 * α) - 1 = α * d + (α * d) ^ 2 / 3 := by rw [beta hV hd h]; field_simp; ring
  have h0 := abs_nonneg (α * d)
  rw [e]
  refine (abs_add_le _ _).trans ?_
  rw [abs_of_nonneg (by positivity : 0 ≤ (α * d) ^ 2 / 3), ← sq_abs]
  nlinarith

/-- Za trdnine: dokler je relativno podaljšanje |αΔT| pod 1 %, se β od 3α razlikuje za manj kot 1,1 %.
trditev: FIZ-SS-2/temperatura-in-raztezanje#beta-tri-alfa
besedilo: »Za trdnine velja $\beta \approx 3\alpha$.« -/
theorem beta_tri (α β V₀ d : ℝ) (hα : 0 < α) (hV : V₀ ≠ 0) (hd : d ≠ 0) (h : V₀ * (1 + α * d) ^ 3 - V₀ = Raz β V₀ d)
    (h1 : |α * d| ≤ 0.01) : |β / (3 * α) - 1| < 0.011 :=
  (beta_ocena hα hV hd h h1).trans_lt (by norm_num)

example := beta_tri 0.01 0.030301 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num [Raz]) (by norm_num [abs_of_pos])

/-- Telo se raztegne za faktor c = 1 + αΔT okoli izhodišča: prostornina vsake množice točk, tudi votline H, zraste za isti
faktor c³ kot prostornina snovi M.
trditev: FIZ-SS-2/temperatura-in-raztezanje#votel-prostor
besedilo: »Votel prostor v telesu (luknja v plošči, notranjost steklene bučke) se pri segrevanju poveča, kot da bi bil napolnjen z isto snovjo.« -/
theorem votel_prostor (α d : ℝ) (hα : 0 < α) (hd : 0 < d) (H M : Set (EuclideanSpace ℝ (Fin 3))) :
    MeasureTheory.volume ((1 + α * d) • H) = ENNReal.ofReal ((1 + α * d) ^ 3) * MeasureTheory.volume H ∧
      MeasureTheory.volume ((1 + α * d) • M) = ENNReal.ofReal ((1 + α * d) ^ 3) * MeasureTheory.volume M ∧
        1 < (1 + α * d) ^ 3 := by
  have h : 0 < α * d := mul_pos hα hd
  have k : ∀ S : Set (EuclideanSpace ℝ (Fin 3)), MeasureTheory.volume ((1 + α * d) • S) =
      ENNReal.ofReal ((1 + α * d) ^ 3) * MeasureTheory.volume S := fun S => by
    rw [MeasureTheory.Measure.addHaar_smul, finrank_euclideanSpace, Fintype.card_fin,
      abs_of_pos (pow_pos (by linarith) 3)]
  exact ⟨k H, k M, one_lt_pow₀ (by linarith) (by norm_num)⟩

example := votel_prostor 1 1 (by norm_num) (by norm_num) (Metric.ball 0 1) (Metric.ball 0 2)

/-- Kapljevine iz lekcije (voda, živo srebro, alkohol) proti trdninam iz tabele (3α): največja trdnina je amalgam.
trditev: FIZ-SS-2/temperatura-in-raztezanje#kapljevine
besedilo: »Za vodo pri sobni temperaturi je $\beta \approx 2{,}1 \cdot 10^{-4}\,\mathrm{K^{-1}}$, za živo srebro $1{,}8 \cdot 10^{-4}\,\mathrm{K^{-1}}$, za alkohol $1{,}1 \cdot 10^{-3}\,\mathrm{K^{-1}}$. Kapljevine se torej raztezajo precej bolj kot trdnine.« -/
theorem kapljevine : ∀ b ∈ ({2.1 / 10 ^ 4, 1.8 / 10 ^ 4, 1.1 / 10 ^ 3} : Set ℝ),
    ∀ a ∈ ({8.6, 9, 11, 12, 23, 25} : Set ℝ), 2 * (3 * (a * mio)) < b := by
  intro b hb a ha
  simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hb ha
  rcases hb with rfl | rfl | rfl <;> rcases ha with rfl | rfl | rfl | rfl | rfl | rfl <;> norm_num [mio]

example := kapljevine (2.1 / 10 ^ 4) (by simp) 9 (by simp)

/-- Premisli: steklo in alkohol; ista prostornina V > 0, isto segrevanje d > 0.
trditev: FIZ-SS-2/temperatura-in-raztezanje#alkohol-in-steklo
besedilo: »Bo. Za steklo je $\beta \approx 3 \cdot 9 \cdot 10^{-6}\,\mathrm{K^{-1}} = 2{,}7 \cdot 10^{-5}\,\mathrm{K^{-1}}$, za alkohol $1{,}1 \cdot 10^{-3}\,\mathrm{K^{-1}}$, kar je približno $40$-krat več. Bučka pridobi malo prostora, alkohol pa mnogo več prostornine, zato višek potisne v cevko.« -/
theorem alkohol_steklo (V d : ℝ) (hV : 0 < V) (hd : 0 < d) : 3 * (9 * mio) = 2.7 / 10 ^ 5 ∧
    |1.1 / 10 ^ 3 / (2.7 / 10 ^ 5) - (40 : ℝ)| < 1 ∧ Raz (3 * (9 * mio)) V d < Raz (1.1 / 10 ^ 3) V d := by
  refine ⟨by norm_num [mio], by norm_num [abs_lt], ?_⟩
  have := mul_pos hV hd
  norm_num [Raz, mio]; linarith

example := alkohol_steklo 1 1 (by norm_num) (by norm_num)

/-! ## Rešeni primeri -/

/-- Primer 1, korak 1.
trditev: FIZ-SS-2/temperatura-in-raztezanje#vsadek-razlika
besedilo: »Sprememba temperature: $\Delta T = 37\,^\circ\mathrm{C} - 20\,^\circ\mathrm{C} = 17\,\mathrm{K}$, ker je razlika v kelvinih enaka kot v stopinjah.« -/
theorem vsadek_razlika : (37 - 20 : ℝ) = 17 ∧ K 37 - K 20 = 17 := by norm_num [K]

/-- Primer 1, korak 2.
trditev: FIZ-SS-2/temperatura-in-raztezanje#vsadek
besedilo: »Vstavimo: $\Delta L = 8{,}6 \cdot 10^{-6}\,\mathrm{K^{-1}} \cdot 0{,}15\,\mathrm{m} \cdot 17\,\mathrm{K} \approx 2{,}2 \cdot 10^{-5}\,\mathrm{m}$.« -/
theorem vsadek : Raz (8.6 * mio) (15 * cm) (37 - 20) = 8.6 / 10 ^ 6 * 0.15 * 17 ∧
    |Raz (8.6 * mio) (15 * cm) (37 - 20) - 2.2 / 10 ^ 5| < 0.05 / 10 ^ 5 := by norm_num [Raz, mio, cm, abs_lt]

/-- Primer 1, korak 3.
trditev: FIZ-SS-2/temperatura-in-raztezanje#vsadek-milimetri
besedilo: »V milimetrih: $2{,}2 \cdot 10^{-5}\,\mathrm{m} = 0{,}022\,\mathrm{mm}$.« -/
theorem vsadek_mm : (2.2 / 10 ^ 5 : ℝ) = 0.022 * mm := by norm_num [mm]

/-- Primer 1, odgovor.
trditev: FIZ-SS-2/temperatura-in-raztezanje#vsadek-odgovor
besedilo: »vsadek se podaljša za približno $0{,}022\,\mathrm{mm}$« -/
theorem vsadek_odgovor : |Raz (8.6 * mio) (15 * cm) (37 - 20) / mm - 0.022| < 0.0005 := by
  norm_num [Raz, mio, cm, mm, abs_lt]

/-- Primer 2, korak 1.
trditev: FIZ-SS-2/temperatura-in-raztezanje#zalivka-razlika
besedilo: »$\Delta T = 57\,^\circ\mathrm{C} - 37\,^\circ\mathrm{C} = 20\,\mathrm{K}$.« -/
theorem zalivka_razlika : (57 - 37 : ℝ) = 20 ∧ K 57 - K 37 = 20 := by norm_num [K]

/-- Primer 2, korak 2: vrednosti 3α; pri 20 K je prava vrednost za kocko od 3α oddaljena za manj kot 0,1 %.
trditev: FIZ-SS-2/temperatura-in-raztezanje#zalivka-koeficienta
besedilo: »Obe snovi sta trdnini, zato $\beta \approx 3\alpha$: amalgam $\beta = 75 \cdot 10^{-6}\,\mathrm{K^{-1}}$, sklenina $\beta = 33 \cdot 10^{-6}\,\mathrm{K^{-1}}$.« -/
theorem zalivka_koef : 3 * (25 * mio) = 75 * mio ∧ 3 * (11 * mio) = 33 * mio ∧
    ∀ α ∈ ({25 * mio, 11 * mio} : Set ℝ), ∀ β V₀ : ℝ, V₀ ≠ 0 → V₀ * (1 + α * 20) ^ 3 - V₀ = Raz β V₀ 20 →
      |β / (3 * α) - 1| < 0.001 := by
  refine ⟨by ring, by ring, fun α hα β V₀ hV h => ?_⟩
  have hp : 0 < α ∧ |α * 20| ≤ 0.0005 := by
    rcases hα with rfl | hα
    · norm_num [mio, abs_of_pos]
    · rw [Set.mem_singleton_iff] at hα; subst hα; norm_num [mio, abs_of_pos]
  exact (beta_ocena hp.1 hV (by norm_num) h hp.2).trans_lt (by norm_num)

example := zalivka_koef.2.2 (25 * mio) (by simp) (((1 + 25 * mio * 20) ^ 3 - 1) / 20) 1 (by norm_num)
  (by unfold Raz; ring)

/-- Primer 2, korak 3 (mm³).
trditev: FIZ-SS-2/temperatura-in-raztezanje#amalgam
besedilo: »Amalgam: $\Delta V = 75 \cdot 10^{-6}\,\mathrm{K^{-1}} \cdot 20\,\mathrm{mm^3} \cdot 20\,\mathrm{K} = 0{,}03\,\mathrm{mm^3}$.« -/
theorem amalgam : Raz (3 * (25 * mio)) 20 20 = 75 / 10 ^ 6 * 20 * 20 ∧ Raz (3 * (25 * mio)) 20 20 = 0.03 := by
  norm_num [Raz, mio]

/-- Primer 2, korak 4 (mm³).
trditev: FIZ-SS-2/temperatura-in-raztezanje#sklenina
besedilo: »Sklenina: $\Delta V = 33 \cdot 10^{-6}\,\mathrm{K^{-1}} \cdot 20\,\mathrm{mm^3} \cdot 20\,\mathrm{K} = 0{,}0132\,\mathrm{mm^3}$.« -/
theorem sklenina : Raz (3 * (11 * mio)) 20 20 = 33 / 10 ^ 6 * 20 * 20 ∧ Raz (3 * (11 * mio)) 20 20 = 0.0132 := by
  norm_num [Raz, mio]

/-- Primer 2, korak 5.
trditev: FIZ-SS-2/temperatura-in-raztezanje#zalivka-presezek
besedilo: »Razlika: $0{,}03\,\mathrm{mm^3} - 0{,}0132\,\mathrm{mm^3} = 0{,}0168\,\mathrm{mm^3}$.« -/
theorem presezek : Raz (3 * (25 * mio)) 20 20 - Raz (3 * (11 * mio)) 20 20 = 0.03 - 0.0132 ∧ (0.03 - 0.0132 : ℝ) = 0.0168 := by
  norm_num [Raz, mio]

/-- Primer 2, odgovor.
trditev: FIZ-SS-2/temperatura-in-raztezanje#zalivka-odgovor
besedilo: »zalivka se poveča za $0{,}03\,\mathrm{mm^3}$, sklenina le za $0{,}013\,\mathrm{mm^3}$. Zalivka ima ob vsakem vročem požirku okoli $0{,}017\,\mathrm{mm^3}$« -/
theorem zalivka_odgovor : Raz (3 * (25 * mio)) 20 20 = 0.03 ∧ |Raz (3 * (11 * mio)) 20 20 - 0.013| < 0.0005 ∧
    |Raz (3 * (25 * mio)) 20 20 - Raz (3 * (11 * mio)) 20 20 - 0.017| < 0.0005 := by norm_num [Raz, mio, abs_lt]

/-- Primer 3, obrazci (β, ΔT ≠ 0): višek zapolni valj s presekom S in višino Δh.
trditev: FIZ-SS-2/temperatura-in-raztezanje#bucka-obrazci
besedilo: »$\Delta V = S \, \Delta h$, nato iz $\Delta V = \beta V_0 \Delta T$ izrazimo $V_0 = \dfrac{\Delta V}{\beta \, \Delta T}$« -/
theorem bucka_obrazci (V₀ β d S h : ℝ) (hβ : β ≠ 0) (hd : d ≠ 0) : S * h = β * V₀ * d ↔ V₀ = S * h / (β * d) := by
  rw [eq_div_iff (mul_ne_zero hβ hd)]; constructor <;> intro h <;> linarith

example := bucka_obrazci 6 1 1 2 3 (by norm_num) (by norm_num)

/-- Primer 3, korak 1: prostornina valja s krožnim presekom πr² = 0,02 mm² in višino 15 mm.
trditev: FIZ-SS-2/temperatura-in-raztezanje#bucka-visek
besedilo: »Višek alkohola zapolni del kapilare, ki je valj z osnovno ploskvijo $S$ in višino $\Delta h$: $\Delta V = 0{,}02\,\mathrm{mm^2} \cdot 15\,\mathrm{mm} = 0{,}3\,\mathrm{mm^3}$.« -/
theorem bucka_visek (r : ℝ) (hr : Real.pi * r ^ 2 = 0.02) : Real.pi * r ^ 2 * 15 = 0.02 * 15 ∧ Real.pi * r ^ 2 * 15 = 0.3 := by
  rw [hr]; norm_num

example := bucka_visek (√(0.02 / Real.pi)) (by
  rw [Real.sq_sqrt (div_nonneg (by norm_num) Real.pi_pos.le)]; field_simp)

/-- Primer 3, korak 2 (mm³).
trditev: FIZ-SS-2/temperatura-in-raztezanje#bucka
besedilo: »Ta višek nastane z raztezanjem alkohola v bučki, zato $V_0 = \dfrac{0{,}3\,\mathrm{mm^3}}{1{,}1 \cdot 10^{-3}\,\mathrm{K^{-1}} \cdot 1\,\mathrm{K}} \approx 273\,\mathrm{mm^3}$.« -/
theorem bucka (V₀ : ℝ) (h : 0.02 * 15 = Raz (1.1 / 10 ^ 3) V₀ 1) : V₀ = 0.3 / (1.1 / 10 ^ 3 * 1) ∧ |V₀ - 273| < 0.5 := by
  have e : V₀ = 0.3 / (1.1 / 10 ^ 3 * 1) := by norm_num [Raz] at h ⊢; linarith
  exact ⟨e, by rw [e]; norm_num [abs_lt]⟩

example := bucka (0.3 / (1.1 / 10 ^ 3 * 1)) (by norm_num [Raz])

/-- Primer 3, korak 3: 1 cm = 10 mm, zato je 1 cm³ = 1000 mm³.
trditev: FIZ-SS-2/temperatura-in-raztezanje#bucka-pretvorba
besedilo: »$273\,\mathrm{mm^3}$ je približno $0{,}27\,\mathrm{cm^3}$« -/
theorem bucka_pretvorba : cm ^ 3 = 1000 * mm ^ 3 ∧ |273 * mm ^ 3 / cm ^ 3 - 0.27| < 0.005 := by norm_num [cm, mm, abs_lt]

/-- Primer 3, odgovor; razmerje raztezanja alkohola in stekla je približno 40.
trditev: FIZ-SS-2/temperatura-in-raztezanje#bucka-odgovor
besedilo: »v bučki mora biti okoli $0{,}27\,\mathrm{cm^3}$ alkohola. Steklo smemo zanemariti, ker se razteza $40$-krat manj.« -/
theorem bucka_odgovor (V₀ : ℝ) (h : 0.02 * 15 = Raz (1.1 / 10 ^ 3) V₀ 1) : |V₀ / 1000 - 0.27| < 0.005 ∧
    |Raz (1.1 / 10 ^ 3) V₀ 1 / Raz (3 * (9 * mio)) V₀ 1 - 40| < 1 := by
  rw [(bucka V₀ h).1]; norm_num [Raz, mio, abs_lt]

example := bucka_odgovor (0.3 / (1.1 / 10 ^ 3 * 1)) (by norm_num [Raz])

/-- Primer 4, korak 1.
trditev: FIZ-SS-2/temperatura-in-raztezanje#bergla-razlika
besedilo: »Sprememba temperature: $\Delta T = 22\,^\circ\mathrm{C} - (-10\,^\circ\mathrm{C}) = 32\,\mathrm{K}$. Pazi na minus: odštevanje negativne temperature je prištevanje.« -/
theorem bergla_razlika : (22 - (-10) : ℝ) = 32 ∧ K 22 - K (-10) = 32 ∧ ∀ a b : ℝ, a - (-b) = a + b :=
  ⟨by norm_num, by norm_num [K], fun _ _ => sub_neg_eq_add _ _⟩

/-- Primer 4, izid.
trditev: FIZ-SS-2/temperatura-in-raztezanje#bergla
besedilo: »$\Delta L = 23 \cdot 10^{-6}\,\mathrm{K^{-1}} \cdot 1{,}2\,\mathrm{m} \cdot 32\,\mathrm{K} \approx 8{,}8 \cdot 10^{-4}\,\mathrm{m}$, to je približno $0{,}88\,\mathrm{mm}$.« -/
theorem bergla : Raz (23 * mio) 1.2 (22 - (-10)) = 23 / 10 ^ 6 * 1.2 * 32 ∧
    |Raz (23 * mio) 1.2 (22 - (-10)) - 8.8 / 10 ^ 4| < 0.05 / 10 ^ 4 ∧
      |Raz (23 * mio) 1.2 (22 - (-10)) / mm - 0.88| < 0.005 := by norm_num [Raz, mio, mm, abs_lt]

/-! ## Pogoste napake, povzetek, natančneje -/

/-- Napaka: 17 + 273 = 290; pri odštevanju absolutnih temperatur se 273 odšteje.
trditev: FIZ-SS-2/temperatura-in-raztezanje#napaka-kelvini
besedilo: »namesto $\Delta T = 17\,\mathrm{K}$ vstavi $290\,\mathrm{K}$. Napačno je, ker se $273$ pri odštevanju temperatur odšteje: razlika je v obeh lestvicah enaka.« -/
theorem napaka_kelvini : (17 + 273 : ℝ) = 290 ∧ ∀ t₁ t₂ : ℝ, (t₂ + 273) - (t₁ + 273) = t₂ - t₁ :=
  ⟨by norm_num, fun _ _ => by ring⟩

/-- Napaka: z α namesto 3α dobiš tretjino.
trditev: FIZ-SS-2/temperatura-in-raztezanje#napaka-alfa
besedilo: »Brez faktorja $3$ dobiš trikrat premajhno spremembo prostornine.« -/
theorem napaka_alfa (α V₀ d : ℝ) : Raz α V₀ d = Raz (3 * α) V₀ d / 3 := by unfold Raz; ring

/-- Napaka: odprtina v plošči (krog s polmerom r v ravnini) se pri razteznem faktorju c = 1 + αΔT > 1 poveča.
trditev: FIZ-SS-2/temperatura-in-raztezanje#napaka-luknja
besedilo: »zato se luknja poveča, kot da bi bila iz iste snovi.« -/
theorem napaka_luknja (α d r : ℝ) (hα : 0 < α) (hd : 0 < d) (hr : 0 < r) :
    (1 + α * d) • Metric.ball (0 : EuclideanSpace ℝ (Fin 2)) r = Metric.ball 0 ((1 + α * d) * r) ∧
      r < (1 + α * d) * r ∧ (1 + α * d) * r - r = Raz α r d := by
  have h := mul_pos hα hd
  refine ⟨?_, by nlinarith, by unfold Raz; ring⟩
  have hc : 1 + α * d ≠ 0 := by positivity
  rw [smul_ball hc, smul_zero, Real.norm_of_nonneg (by linarith)]

example := napaka_luknja 1 1 1 (by norm_num) (by norm_num) (by norm_num)

/-- Napaka: podaljšek ni nova dolžina.
trditev: FIZ-SS-2/temperatura-in-raztezanje#napaka-nova-dolzina
besedilo: »Nova dolžina je $L = L_0 + \Delta L$.« -/
theorem napaka_nova (α L₀ L d : ℝ) (h : L = L₀ * (1 + α * d)) : L = L₀ + Raz α L₀ d := by rw [h, Raz]; ring

example := napaka_nova 1 2 8 3 (by norm_num)

/-- Napaka: z α = 12 je že pri 1 K ali več podaljšek daljši od palice.
trditev: FIZ-SS-2/temperatura-in-raztezanje#napaka-milijoninka
besedilo: »Če vstaviš $\alpha = 12$ namesto $12 \cdot 10^{-6}\,\mathrm{K^{-1}}$, dobiš podaljšek, daljši od same palice.« -/
theorem napaka_mio (L₀ d : ℝ) (hL : 0 < L₀) (hd : 1 ≤ d) : L₀ < Raz 12 L₀ d := by unfold Raz; nlinarith

example := napaka_mio 2 50 (by norm_num) (by norm_num)

/-- Povzetek: podaljšek in nova dolžina sta enakovreden zapis; koeficienti iz tabele so med 10⁻⁶ in 10⁻⁴.
trditev: FIZ-SS-2/temperatura-in-raztezanje#povzetek-dolzina
besedilo: »Linearno raztezanje: $\Delta L = \alpha L_0 \Delta T$, nova dolžina $L = L_0 (1 + \alpha \Delta T)$; $\alpha$ v $\mathrm{K^{-1}}$, za trdnine reda $10^{-5}\,\mathrm{K^{-1}}$.« -/
theorem povzetek_dolzina (L L₀ α d : ℝ) : (L - L₀ = α * L₀ * d ↔ L = L₀ * (1 + α * d)) ∧
    ∀ a ∈ ({8.6, 9, 11, 12, 23, 25} : Set ℝ), 0.5 / 10 ^ 5 < a * mio ∧ a * mio < 5 / 10 ^ 5 := by
  refine ⟨by constructor <;> intro h <;> linarith, fun a ha => ?_⟩
  simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at ha
  rcases ha with rfl | rfl | rfl | rfl | rfl | rfl <;> norm_num [mio]

example := (povzetek_dolzina 8 2 1 3).2 12 (by simp)

/-- Povzetek: koeficient trdnine; meja napake se zmanjšuje z |αΔT|.
trditev: FIZ-SS-2/temperatura-in-raztezanje#povzetek-prostornina
besedilo: »Prostorninsko raztezanje: $\Delta V = \beta V_0 \Delta T$; za trdnine $\beta \approx 3\alpha$« -/
theorem povzetek_prostornina (α β V₀ d x : ℝ) (hα : 0 < α) (hV : V₀ ≠ 0) (hd : d ≠ 0) (h : V₀ * (1 + α * d) ^ 3 - V₀ = β * V₀ * d)
    (h1 : |α * d| ≤ x) : |β / (3 * α) - 1| ≤ x + x ^ 2 / 3 := beta_ocena hα hV hd h h1

example := povzetek_prostornina 0.01 0.030301 1 1 0.01 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num [abs_of_pos])

/-- Povzetek: razlika temperatur.
trditev: FIZ-SS-2/temperatura-in-raztezanje#povzetek-razlika
besedilo: »$\Delta T$ je razlika temperatur; v kelvinih in stopinjah Celzija je enaka ($T = t + 273\,\mathrm{K}$).« -/
theorem povzetek_razlika (t₁ t₂ T₁ T₂ : ℝ) (h₁ : T₁ = t₁ + 273) (h₂ : T₂ = t₂ + 273) : T₂ - T₁ = t₂ - t₁ := by
  rw [h₁, h₂]; ring

example := povzetek_razlika 20 37 293 310 (by norm_num) (by norm_num)

/-- Natančneje: rob a = L₀(1 + αΔT), prostornina kocke V = a³, V₀ = L₀³.
trditev: FIZ-SS-2/temperatura-in-raztezanje#kocka-prostornina
besedilo: »Iz $L = L_0 (1 + \alpha \Delta T)$ za vsak rob kocke dobimo $V = V_0 (1 + \alpha \Delta T)^3$. Ko potenco razvijemo:« -/
theorem kocka_prostornina (a L₀ V V₀ α d : ℝ) (ha : a = L₀ * (1 + α * d)) (hV : V = a ^ 3) (h₀ : V₀ = L₀ ^ 3) :
    V = V₀ * (1 + α * d) ^ 3 := by rw [hV, ha, h₀, mul_pow]

example := kocka_prostornina 8 2 512 8 1 3 (by norm_num) (by norm_num) (by norm_num)

/-- Razvita potenca.
trditev: FIZ-SS-2/temperatura-in-raztezanje#razvoj
besedilo: »$$V = V_0 \left(1 + 3\alpha \Delta T + 3\alpha^2 \Delta T^2 + \alpha^3 \Delta T^3\right)$$« -/
theorem razvoj (V₀ α d : ℝ) : V₀ * (1 + α * d) ^ 3 = V₀ * (1 + 3 * α * d + 3 * α ^ 2 * d ^ 2 + α ^ 3 * d ^ 3) := by ring

/-- Pri αΔT = 10⁻³ je (αΔT)² = 10⁻⁶; povečanje prostornine se od 3αΔT razlikuje za manj kot 4 milijoninke, β od 3α za
manj kot 0,11 %.
trditev: FIZ-SS-2/temperatura-in-raztezanje#zanemaritev
besedilo: »Ker je $\alpha \Delta T$ tipično okoli $10^{-3}$, je $\alpha^2 \Delta T^2$ reda $10^{-6}$ in ga zanemarimo. Ostane $\beta \approx 3\alpha$.« -/
theorem zanemaritev (α β V₀ d : ℝ) (hα : 0 < α) (hV : V₀ ≠ 0) (hd : d ≠ 0) (h : V₀ * (1 + α * d) ^ 3 - V₀ = Raz β V₀ d)
    (h1 : α * d = 1 / 10 ^ 3) : α ^ 2 * d ^ 2 = 1 / 10 ^ 6 ∧ |(1 + α * d) ^ 3 - (1 + 3 * α * d)| < 4 / 10 ^ 6 ∧
      |β / (3 * α) - 1| < 0.0011 := by
  refine ⟨by rw [← mul_pow, h1]; norm_num, by rw [show 3 * α * d = 3 * (α * d) by ring, h1]; norm_num [abs_lt], ?_⟩
  exact (beta_ocena hα hV hd h (x := 1 / 10 ^ 3) (by rw [h1]; norm_num [abs_of_pos])).trans_lt (by norm_num)

example := zanemaritev 0.001 0.003003001 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num [Raz]) (by norm_num)

/-! ## Preveri se -/

/-- Kviz 2, napaka s prištetim 273: 7,8 mm.
trditev: FIZ-SS-2/temperatura-in-raztezanje#kviz-pristeto
besedilo: »Tu je k spremembi temperature prišteto $273$. Razlika je v kelvinih enaka kot v stopinjah: $\Delta T = 50\,\mathrm{K}$.« -/
theorem kviz_pristeto : |Raz (12 * mio) 2 (50 + 273) / mm - 7.8| < 0.05 ∧ K 70 - K 20 = 50 ∧ (70 - 20 : ℝ) = 50 := by
  norm_num [Raz, mio, mm, K, abs_lt]

/-- Kviz 2, napaka brez milijoninke: 1200 m pri palici 2 m.
trditev: FIZ-SS-2/temperatura-in-raztezanje#kviz-brez-milijoninke
besedilo: »Pozabljen je faktor $10^{-6}$. Podaljšek, daljši od palice, je očitno nemogoč.« -/
theorem kviz_brez : Raz 12 2 50 = 1200 ∧ (2 : ℝ) < Raz 12 2 50 := by norm_num [Raz]

/-- Kviz 2.
trditev: FIZ-SS-2/temperatura-in-raztezanje#kviz-palica
besedilo: »$\Delta L = 12 \cdot 10^{-6}\,\mathrm{K^{-1}} \cdot 2\,\mathrm{m} \cdot 50\,\mathrm{K} = 1{,}2 \cdot 10^{-3}\,\mathrm{m} = 1{,}2\,\mathrm{mm}$.« -/
theorem kviz_palica : Raz (12 * mio) 2 (70 - 20) = 12 / 10 ^ 6 * 2 * 50 ∧ Raz (12 * mio) 2 (70 - 20) = 1.2 / 10 ^ 3 ∧
    Raz (12 * mio) 2 (70 - 20) = 1.2 * mm := by norm_num [Raz, mio, mm]

/-- Kviz 3: za isto dolžino in isto d ≠ 0 je skrček odvisen od koeficienta.
trditev: FIZ-SS-2/temperatura-in-raztezanje#kviz-enaka-sprememba
besedilo: »Enaka sprememba temperature še ne pomeni enakega skrčka: ta je odvisen tudi od $\alpha$.« -/
theorem kviz_enaka (a b V d : ℝ) (hV : V ≠ 0) (hd : d ≠ 0) : Raz a V d = Raz b V d ↔ a = b := by
  unfold Raz; rw [mul_left_inj' hd, mul_left_inj' hV]

example := kviz_enaka 25 11 1 (-20) (by norm_num) (by norm_num)

/-- Kviz 3: pri ohlajanju je raztezek vsake snovi s pozitivnim koeficientom negativen.
trditev: FIZ-SS-2/temperatura-in-raztezanje#kviz-obe-se-skrcita
besedilo: »Pri ohlajanju se obe snovi skrčita, nobena se ne razširi.« -/
theorem kviz_obe (a b V d : ℝ) (ha : 0 < a) (hb : 0 < b) (hV : 0 < V) (hd : d < 0) : Raz a V d < 0 ∧ Raz b V d < 0 :=
  ⟨mul_neg_of_pos_of_neg (mul_pos ha hV) hd, mul_neg_of_pos_of_neg (mul_pos hb hV) hd⟩

example := kviz_obe 25 11 1 (-20) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 3: skrček zalivke a je po velikosti večji od skrčka sklenine b.
trditev: FIZ-SS-2/temperatura-in-raztezanje#kviz-sladoled
besedilo: »Pri ohlajanju je $\Delta T$ negativen. Večji $\alpha$ pomeni večji skrček« -/
theorem kviz_sladoled (a b V t₁ t₂ : ℝ) (hb : 0 < b) (h : b < a) (hV : 0 < V) (ht : t₂ < t₁) :
    t₂ - t₁ < 0 ∧ |Raz b V (t₂ - t₁)| < |Raz a V (t₂ - t₁)| := by
  have hd : t₂ - t₁ < 0 := by linarith
  have k := (zalivka_zob a b V _ hb h hV).2 hd
  exact ⟨hd, by rw [abs_of_neg k.1, abs_of_neg (k.2.trans k.1)]; linarith [k.2]⟩

example := kviz_sladoled 25 11 1 37 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 4, napaka: z β = α dobi 0,012 cm³, z β = 3α pravih 0,036 cm³.
trditev: FIZ-SS-2/temperatura-in-raztezanje#kviz-napacen-beta
besedilo: »Formula $\Delta V = \beta V_0 \Delta T$ je pravilna, le vanjo vstavi napačen $\beta$.« -/
theorem kviz_beta : Raz (12 * mio) 10 100 = 0.012 ∧ Raz (3 * (12 * mio)) 10 100 = 0.036 := by norm_num [Raz, mio]

/-- Kviz 4 (cm³).
trditev: FIZ-SS-2/temperatura-in-raztezanje#kviz-krogla
besedilo: »Za trdnine je $\beta \approx 3\alpha = 36 \cdot 10^{-6}\,\mathrm{K^{-1}}$. Pravilno je $\Delta V = 36 \cdot 10^{-6}\,\mathrm{K^{-1}} \cdot 10\,\mathrm{cm^3} \cdot 100\,\mathrm{K} = 0{,}036\,\mathrm{cm^3}$.« -/
theorem kviz_krogla : 3 * (12 * mio) = 36 / 10 ^ 6 ∧ Raz (3 * (12 * mio)) 10 100 = 36 / 10 ^ 6 * 10 * 100 ∧
    Raz (3 * (12 * mio)) 10 100 = 0.036 := by norm_num [Raz, mio]

/-- Kviz 5: premer odprtine D > 0 iz kovine (α > 0) se pri ohlajanju zmanjša, pri segrevanju poveča.
trditev: FIZ-SS-2/temperatura-in-raztezanje#kviz-odprtina
besedilo: »Odprtina se obnaša, kot da bi bila iz iste kovine: pri ohlajanju se skrči, pri segrevanju poveča.« -/
theorem kviz_odprtina (α D d : ℝ) (hα : 0 < α) (hD : 0 < D) : (d < 0 → D + Raz α D d < D) ∧ (0 < d → D < D + Raz α D d) :=
  ⟨fun h => by linarith [mul_neg_of_pos_of_neg (mul_pos hα hD) h, show Raz α D d = α * D * d from rfl],
    fun h => by linarith [mul_pos (mul_pos hα hD) h, show Raz α D d = α * D * d from rfl]⟩

example := (kviz_odprtina 1 1 (-1) (by norm_num) (by norm_num)).1 (by norm_num)
example := (kviz_odprtina 1 1 1 (by norm_num) (by norm_num)).2 (by norm_num)

/-- Kviz 6, rezultat v metrih.
trditev: FIZ-SS-2/temperatura-in-raztezanje#kviz-metri
besedilo: »To je rezultat v metrih. Pretvori ga v milimetre: $1\,\mathrm{m} = 1000\,\mathrm{mm}$.« -/
theorem kviz_metri : Raz (12 * mio) 25 40 = 0.012 ∧ 1 = 1000 * mm ∧ 0.012 = 12 * mm := by norm_num [Raz, mio, mm]

/-- Kviz 6, napaka s 3α: 36 mm.
trditev: FIZ-SS-2/temperatura-in-raztezanje#kviz-tri-alfa
besedilo: »Za dolžino velja linearni koeficient $\alpha$; $3\alpha$ je le za prostornino.« -/
theorem kviz_tri : Raz (3 * (12 * mio)) 25 40 = 36 * mm ∧ Raz (3 * (12 * mio)) 25 40 = 3 * Raz (12 * mio) 25 40 := by
  norm_num [Raz, mio, mm]

/-- Kviz 6: tirnici se stakneta, ko je podaljšek (po pol od vsake strani, skupaj ena dolžina) enak reži.
trditev: FIZ-SS-2/temperatura-in-raztezanje#kviz-tirnice
besedilo: »$\Delta L = \alpha L_0 \Delta T = 12 \cdot 10^{-6}\,\mathrm{K^{-1}} \cdot 25\,\mathrm{m} \cdot 40\,\mathrm{K} = 0{,}012\,\mathrm{m} = 12\,\mathrm{mm}$.« -/
theorem kviz_tirnice (reza : ℝ) (h : reza = Raz (12 * mio) 25 (40 - 0) / 2 + Raz (12 * mio) 25 (40 - 0) / 2) :
    reza = 12 / 10 ^ 6 * 25 * 40 ∧ reza = 0.012 ∧ reza = 12 * mm := by rw [h]; norm_num [Raz, mio, mm]

example := kviz_tirnice 0.012 (by norm_num [Raz, mio])

/-- Kviz 7, napaka s 3β: 3,0 L.
trditev: FIZ-SS-2/temperatura-in-raztezanje#kviz-bencin-trikrat
besedilo: »Kapljevine imajo samo prostorninski koeficient $\beta$, zato ga ne množiš s $3$.« -/
theorem kviz_trikrat : Raz (3 * (1.0 / 10 ^ 3)) 50 20 = 3.0 ∧ Raz (1.0 / 10 ^ 3) 50 20 ≠ 3.0 := by norm_num [Raz]

/-- Kviz 7, napaka s končno temperaturo: 1,5 L.
trditev: FIZ-SS-2/temperatura-in-raztezanje#kviz-bencin-koncna
besedilo: »$\Delta T$ je razlika temperatur, $30 - 10 = 20\,\mathrm{K}$, ne končna temperatura.« -/
theorem kviz_koncna : (30 - 10 : ℝ) = 20 ∧ Raz (1.0 / 10 ^ 3) 50 30 = 1.5 := by norm_num [Raz]

/-- Kviz 7 (v litrih).
trditev: FIZ-SS-2/temperatura-in-raztezanje#kviz-bencin
besedilo: »$\Delta V = \beta V_0 \Delta T = 1{,}0 \cdot 10^{-3}\,\mathrm{K^{-1}} \cdot 50\,\mathrm{L} \cdot 20\,\mathrm{K} = 1{,}0\,\mathrm{L}$.« -/
theorem kviz_bencin : Raz (1.0 / 10 ^ 3) 50 (30 - 10) = 1.0 / 10 ^ 3 * 50 * 20 ∧ Raz (1.0 / 10 ^ 3) 50 (30 - 10) = 1.0 := by
  norm_num [Raz]

end Evklid.Lekcije.FIZ_SS_2.TemperaturaInRaztezanje
