/-
vir: content/lessons/MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka.md
sha256: 4a0131c539549722e231fb1c0ae0ea3328d6b22dabfc221eb70da54f425e52d6
Model: `Mer x̄ Δ` je interval meritve [x̄ − Δ, x̄ + Δ]; `Vred f`, `Napake f` in `RelNapake f` so množice vseh možnih vrednosti, absolutnih in
relativnih napak rezultata f(x, y), ko x in y pretečeta intervala meritev; »napaka je Δ« pomeni, da je Δ največji element množice napak
(`IsGreatest`). `delez Δ x` = Δ/|x| je relativna napaka. Ploščina `pl` je ploščinska (Lebesgueova) mera pravokotnika v ℝ × ℝ. Pravilo
zaokroževanja je Mathlibov `round` (zaokrožanje navzgor pri 5: round y = ⌊y + ½⌋), zaokrožanje na n decimalk oz. mest je
round(x·10ⁿ)/10ⁿ. Približki so |točna − približek| < pol enote zadnjega mesta; »= 1,41421…« pomeni 1,41421 ≤ vrednost < 1,41422.
Pravili δ(xy) ≈ δx + δy in δ(x/y) ≈ δx + δy: dokazani sta natančni največji napaki δx + δy + δx·δy in (δx + δy)/(1 − δy), njuna
razlika od vsote in asimptotska enakost z vsoto, ko gresta δx in δy proti 0. Enote so izpuščene; »brez enote« je dokazano kot
neodvisnost od faktorja, s katerim zamenjamo enoto. Decimalna števila so točna racionalna števila v ℝ.
Ni v Leanu: risbe in simulacija; besedila zgledov in nalog z danimi meritvami (sneg, potok, plošča), vprašanja, ponujeni odgovori,
točkovanje; »meja napake je pol najmanjšega razdelka« in izbira merila kot praksa; »decimalni zapis iracionalnega števila je neskončen
in neperiodičen« (dokazano je le, da sta √2 in π iracionalni); Primer 3 b) in Naloga 2 b), c) uporabljajo približno pravilo (dokazani so
računi po oceni; pri Δt = 0,4 s je natančna največja napaka hitrosti malo nad 2 %, 0,02/0,99); besedne utemeljitve (»komu bi zaupal«,
»metri in kvadratni metri se ne seštevajo«) in »razlika podobnih števil ima veliko relativno napako« kot opis (dokazan je primer:
2/7 ≈ 29 % proti 1/42 ≈ 2,4 %); postopek in »Pazi na« v Ponovitvi; besedilo napačnih odgovorov v Preveri se (kjer gre, je dokazano, da
napačna vrednost ni pravilna).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_1.PriblizkiTerAbsolutnaInRelativnaNapaka

open Real

/-! ## Zaokroževanje -/

/-- Zaokrožanje števila x na n decimalk (n < 0: na mesta, npr. n = −2 na stotice). -/
noncomputable def zaokrozi (x : ℝ) (n : ℤ) : ℝ := round (x * 10 ^ n) / 10 ^ n

/-- Pomožno: če je k − ½ ≤ x·10ⁿ < k + ½, je zaokrožena vrednost k/10ⁿ (prva odvržena števka 0–4 navzdol,
5–9 navzgor).
pomozno – orodje za izračun zaokrožitev (pravilo »0–4 navzdol, 5–9 navzgor« kot interval okoli k) -/
theorem zaokrozi_eq (x : ℝ) (n k : ℤ) (h1 : (k : ℝ) - 1 / 2 ≤ x * 10 ^ n) (h2 : x * 10 ^ n < k + 1 / 2) :
    zaokrozi x n = k / 10 ^ n := by
  unfold zaokrozi
  congr 1
  have : round (x * 10 ^ n) = k := by
    rw [round_eq, Int.floor_eq_iff]
    constructor <;> linarith
  rw [this]

/-- Predpostavki `zaokrozi_eq` se dasta izpolniti (x = 2,449, n = 1, k = 24). -/
example : ((24:ℤ) : ℝ) - 1 / 2 ≤ 2.449 * 10 ^ (1:ℤ) ∧ (2.449:ℝ) * 10 ^ (1:ℤ) < (24:ℤ) + 1 / 2 := by norm_num

/-- Razlaga 3: pri zaokroževanju na n decimalk absolutna napaka nikoli ne preseže pol enote zadnjega mesta
(½·10⁻ⁿ; na dve decimalki 0,005, na eno 0,05).
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#pol-enote
besedilo: »Pri zaokroževanju na dve decimalki absolutna napaka nikoli ne preseže $0{,}005$, na eno decimalko pa ne $0{,}05$: to je pol enote zadnje ohranjene decimalke.« -/
theorem pol_enote (x : ℝ) (n : ℤ) : |zaokrozi x n - x| ≤ 1 / 2 * 10 ^ (-n) := by
  have hp : (0:ℝ) < 10 ^ n := zpow_pos (by norm_num) n
  have h := abs_sub_round (x * 10 ^ n)
  have e : zaokrozi x n - x = (round (x * 10 ^ n) - x * 10 ^ n) / 10 ^ n := by
    unfold zaokrozi; field_simp
  rw [e, abs_div, abs_of_pos hp, div_le_iff₀ hp, zpow_neg, mul_assoc, inv_mul_cancel₀ hp.ne', mul_one,
    abs_sub_comm]
  exact h

/-- Razlaga 3: na dve decimalki je meja 0,005, na eno 0,05.
pomozno – izrek le preračuna ½·10⁻² = 0,005 in ½·10⁻¹ = 0,05; stavek o meji napake je trditev pol_enote -/
theorem pol_enote_primera : (1 / 2 : ℝ) * 10 ^ (-(2:ℤ)) = 0.005 ∧ (1 / 2 : ℝ) * 10 ^ (-(1:ℤ)) = 0.05 := by
  norm_num

/-- Razlaga 1: √2 in π sta iracionalni števili.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#iracionalni
besedilo: »Iracionalnih števil, kot sta $\sqrt{2}$ in $\pi$« -/
theorem iracionalni : Irrational (√2) ∧ Irrational π := ⟨irrational_sqrt_two, irrational_pi⟩

/-- Razlaga 1, tabela: √2 ≈ 1,4; 1,41; 1,414.
pomozno – vsaka vrstica tabele ima v istem stavku tudi približek π (tega dokaže pi_priblizki), zato navedek le o √2 ni mogoč -/
theorem koren2 : zaokrozi (√2) 1 = 1.4 ∧ zaokrozi (√2) 2 = 1.41 ∧ zaokrozi (√2) 3 = 1.414 := by
  have h1 : (1.41421:ℝ) < √2 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have h2 : √2 < (1.41422:ℝ) := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  refine ⟨?_, ?_, ?_⟩
  · rw [zaokrozi_eq _ _ 14 (by norm_num; linarith) (by norm_num; linarith)]; norm_num
  · rw [zaokrozi_eq _ _ 141 (by norm_num; linarith) (by norm_num; linarith)]; norm_num
  · rw [zaokrozi_eq _ _ 1414 (by norm_num; linarith) (by norm_num; linarith)]; norm_num

/-- Razlaga 1: decimalna zapisa √2 = 1,41421… in π = 3,14159… (prvih pet decimalk).
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#zapisa
besedilo: »$\sqrt{2} = 1{,}41421\ldots$ in $\pi = 3{,}14159\ldots$« -/
theorem zapisa : (1.41421 ≤ √2 ∧ √2 < 1.41422) ∧ (3.14159 ≤ π ∧ π < 3.14160) := by
  have h1 := Real.pi_gt_d6
  have h2 := Real.pi_lt_d6
  refine ⟨⟨Real.le_sqrt_of_sq_le (by norm_num), ?_⟩, by linarith, by linarith⟩
  rw [Real.sqrt_lt' (by norm_num)]; norm_num

/-- Razlaga 1, tabela: π ≈ 3,1; 3,14; 3,142 (na tri decimalke je odvržena števka 5, zato 3,142).
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#pi-priblizki
besedilo: »| $1$ | $1{,}4$ | $3{,}1$ | | $2$ | $1{,}41$ | $3{,}14$ | | $3$ | $1{,}414$ | $3{,}142$ |« -/
theorem pi_priblizki : zaokrozi π 1 = 3.1 ∧ zaokrozi π 2 = 3.14 ∧ zaokrozi π 3 = 3.142 := by
  have h1 := Real.pi_gt_d6
  have h2 := Real.pi_lt_d6
  refine ⟨?_, ?_, ?_⟩
  · rw [zaokrozi_eq _ _ 31 (by norm_num; linarith) (by norm_num; linarith)]; norm_num
  · rw [zaokrozi_eq _ _ 314 (by norm_num; linarith) (by norm_num; linarith)]; norm_num
  · rw [zaokrozi_eq _ _ 3142 (by norm_num; linarith) (by norm_num; linarith)]; norm_num

/-- Razlaga 1, preizkus: 2,71828 na dve decimalki je 2,72.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#preizkus-e
besedilo: »Rešitev: $2{,}72$, ker je odvržena števka $8$.« -/
theorem preizkus_e : zaokrozi 2.71828 2 = 2.72 := by
  rw [zaokrozi_eq _ _ 272 (by norm_num) (by norm_num)]; norm_num

/-- Razlaga 2, Primer 1: 2864 na stotice je 2900, na tisočice 3000, na desetice 2860 (29 ni 2900).
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#triglav
besedilo: »Na stotice je to $2900\,\mathrm{m}$, na tisočice $3000\,\mathrm{m}$. Odrezana mesta zapolnimo z ničlami, da število ostane enako veliko: $29$ bi bil napačen zapis.« -/
theorem triglav : zaokrozi 2864 (-2) = 2900 ∧ zaokrozi 2864 (-3) = 3000 ∧ zaokrozi 2864 (-1) = 2860 ∧
    (29:ℝ) ≠ 2900 := by
  refine ⟨?_, ?_, ?_, by norm_num⟩
  · rw [zaokrozi_eq _ _ 29 (by norm_num) (by norm_num)]; norm_num
  · rw [zaokrozi_eq _ _ 3 (by norm_num) (by norm_num)]; norm_num
  · rw [zaokrozi_eq _ _ 286 (by norm_num) (by norm_num)]; norm_num

/-- Razlaga 2, Pogoste napake 5: 2,449 na eno decimalko je 2,4; v dveh korakih (2,45, nato 2,5) dobimo
napačno 2,5.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#dva-koraka
besedilo: »Število $2{,}449$ na eno decimalko je $2{,}4$. Kdor najprej zaokroži na $2{,}45$ in nato še enkrat, dobi napačno $2{,}5$.« -/
theorem dva_koraka : zaokrozi 2.449 1 = 2.4 ∧ zaokrozi 2.449 2 = 2.45 ∧ zaokrozi 2.45 1 = 2.5 := by
  refine ⟨?_, ?_, ?_⟩
  · rw [zaokrozi_eq _ _ 24 (by norm_num) (by norm_num)]; norm_num
  · rw [zaokrozi_eq _ _ 245 (by norm_num) (by norm_num)]; norm_num
  · rw [zaokrozi_eq _ _ 25 (by norm_num) (by norm_num)]; norm_num

/-- Razlaga 3 (simulacija): 3 405 127 na tisočice je 3 405 000, na desettisočice 3 410 000; absolutni napaki
127 in 4873.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#simulacija
besedilo: »Odloča števka desno od izbranega mesta, zato dobiš $3\,405\,000$ in $3\,410\,000$. Izračunaj še absolutni napaki obeh približkov: $127$ in $4873$.« -/
theorem simulacija : zaokrozi 3405127 (-3) = 3405000 ∧ zaokrozi 3405127 (-4) = 3410000 ∧
    |(3405000:ℝ) - 3405127| = 127 ∧ |(3410000:ℝ) - 3405127| = 4873 := by
  refine ⟨?_, ?_, by norm_num [abs_of_neg], by norm_num [abs_of_pos]⟩
  · rw [zaokrozi_eq _ _ 3405 (by norm_num) (by norm_num)]; norm_num
  · rw [zaokrozi_eq _ _ 341 (by norm_num) (by norm_num)]; norm_num

/-! ## Interval meritve in množica možnih napak rezultata -/

/-- Meritev x̄ ± Δ: vse možne točne vrednosti, interval [x̄ − Δ, x̄ + Δ]. -/
def Mer (xb D : ℝ) : Set ℝ := Set.Icc (xb - D) (xb + D)

/-- Delež (relativna napaka) Δ/|x|. -/
noncomputable def delez (D x : ℝ) : ℝ := D / |x|

/-- Možne vrednosti rezultata f(x, y), ko sta x in y v intervalih x̄ ± Δx in ȳ ± Δy. -/
def Vred (f : ℝ → ℝ → ℝ) (xb Dx yb Dy : ℝ) : Set ℝ := {w | ∃ x ∈ Mer xb Dx, ∃ y ∈ Mer yb Dy, w = f x y}

/-- Možne absolutne napake rezultata f(x̄, ȳ). -/
def Napake (f : ℝ → ℝ → ℝ) (xb Dx yb Dy : ℝ) : Set ℝ :=
  {e | ∃ x ∈ Mer xb Dx, ∃ y ∈ Mer yb Dy, e = |f x y - f xb yb|}

/-- Možne relativne napake rezultata f(x̄, ȳ). -/
def RelNapake (f : ℝ → ℝ → ℝ) (xb Dx yb Dy : ℝ) : Set ℝ :=
  {e | ∃ x ∈ Mer xb Dx, ∃ y ∈ Mer yb Dy, e = |f x y - f xb yb| / |f xb yb|}

/-- Lik [x₀, x₁] × [y₀, y₁] v ravnini. -/
def prav (x0 x1 y0 y1 : ℝ) : Set (ℝ × ℝ) := Set.Icc x0 x1 ×ˢ Set.Icc y0 y1

/-- Ploščina lika (Lebesgueova mera). -/
noncomputable def pl (S : Set (ℝ × ℝ)) : ℝ := (MeasureTheory.volume S).toReal

/-- Ploščina pravokotnika je produkt stranic.
pomozno – orodje: mera pravokotnika -/
theorem pl_prav {x0 x1 y0 y1 : ℝ} (hx : x0 ≤ x1) (hy : y0 ≤ y1) : pl (prav x0 x1 y0 y1) = (x1 - x0) * (y1 - y0) := by
  rw [pl, prav, MeasureTheory.Measure.volume_eq_prod, MeasureTheory.Measure.prod_prod, Real.volume_Icc,
    Real.volume_Icc, ENNReal.toReal_mul, ENNReal.toReal_ofReal (by linarith), ENNReal.toReal_ofReal (by linarith)]

/-- Pripadnost intervalu meritve z absolutno vrednostjo.
pomozno – orodje -/
theorem mem_Mer {x xb D : ℝ} : x ∈ Mer xb D ↔ |x - xb| ≤ D := by
  rw [Mer, abs_le, Set.mem_Icc]; constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith

/-- Največja možna absolutna napaka vsote in razlike je Δx + Δy.
pomozno – orodje -/
theorem najv_vsota_razlika {xb Dx yb Dy : ℝ} (hx : 0 ≤ Dx) (hy : 0 ≤ Dy) :
    IsGreatest (Napake (· + ·) xb Dx yb Dy) (Dx + Dy) ∧ IsGreatest (Napake (· - ·) xb Dx yb Dy) (Dx + Dy) := by
  refine ⟨⟨⟨xb + Dx, ?_, yb + Dy, ?_, ?_⟩, ?_⟩, ⟨⟨xb + Dx, ?_, yb - Dy, ?_, ?_⟩, ?_⟩⟩
  · constructor <;> linarith
  · constructor <;> linarith
  · rw [show xb + Dx + (yb + Dy) - (xb + yb) = Dx + Dy by ring, abs_of_nonneg (by linarith)]
  · rintro _ ⟨x, ⟨h1, h2⟩, y, ⟨h3, h4⟩, rfl⟩; rw [abs_le]; constructor <;> linarith
  · constructor <;> linarith
  · constructor <;> linarith
  · rw [show xb + Dx - (yb - Dy) - (xb - yb) = Dx + Dy by ring, abs_of_nonneg (by linarith)]
  · rintro _ ⟨x, ⟨h1, h2⟩, y, ⟨h3, h4⟩, rfl⟩; rw [abs_le]; constructor <;> linarith

/-- Največja možna absolutna napaka produkta je b·Δa + a·Δb + Δa·Δb.
pomozno – orodje -/
theorem najv_produkt {a b Da Db : ℝ} (ha : 0 < a) (hb : 0 < b) (hA : 0 ≤ Da) (hB : 0 ≤ Db) :
    IsGreatest (Napake (· * ·) a Da b Db) (b * Da + a * Db + Da * Db) := by
  refine ⟨⟨a + Da, ⟨by linarith, le_rfl⟩, b + Db, ⟨by linarith, le_rfl⟩, ?_⟩, ?_⟩
  · rw [show (a + Da) * (b + Db) - a * b = b * Da + a * Db + Da * Db by ring, abs_of_nonneg (by positivity)]
  · rintro _ ⟨x, hx, y, hy, rfl⟩
    rw [mem_Mer] at hx hy
    have e : x * y - a * b = b * (x - a) + a * (y - b) + (x - a) * (y - b) := by ring
    have h1 : |b * (x - a)| ≤ b * Da := by
      rw [abs_mul, abs_of_pos hb]; exact mul_le_mul_of_nonneg_left hx hb.le
    have h2 : |a * (y - b)| ≤ a * Db := by
      rw [abs_mul, abs_of_pos ha]; exact mul_le_mul_of_nonneg_left hy ha.le
    have h3 : |(x - a) * (y - b)| ≤ Da * Db := by
      rw [abs_mul]; exact mul_le_mul hx hy (abs_nonneg _) hA
    show |x * y - a * b| ≤ _
    rw [e]
    exact (abs_add_three _ _ _).trans (by linarith)

/-- Največja možna relativna napaka produkta je δa + δb + δa·δb.
pomozno – orodje -/
theorem najv_rel_produkt {a b Da Db : ℝ} (ha : 0 < a) (hb : 0 < b) (hA : 0 ≤ Da) (hB : 0 ≤ Db) :
    IsGreatest (RelNapake (· * ·) a Da b Db) (delez Da a + delez Db b + delez Da a * delez Db b) := by
  have hab : 0 < a * b := mul_pos ha hb
  have e : delez Da a + delez Db b + delez Da a * delez Db b = (b * Da + a * Db + Da * Db) / |a * b| := by
    rw [delez, delez, abs_of_pos ha, abs_of_pos hb, abs_of_pos hab]; field_simp
  obtain ⟨⟨x, hx, y, hy, h⟩, hu⟩ := najv_produkt ha hb hA hB
  rw [e]
  refine ⟨⟨x, hx, y, hy, by rw [h]⟩, ?_⟩
  rintro _ ⟨x, hx, y, hy, rfl⟩
  exact div_le_div_of_nonneg_right (hu ⟨x, hx, y, hy, rfl⟩) (abs_nonneg _)

/-- Razlaga 3, Povzetek: absolutna napaka |x̄ − x| je razdalja med približkom in točno vrednostjo; enaka je D natanko
tedaj, ko je približek za D desno ali levo od točne vrednosti.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#absolutna-napaka
besedilo: »$$\Delta x = |\bar{x} - x|$$« -/
theorem absolutna_napaka (x xb D : ℝ) (hD : 0 ≤ D) :
    |xb - x| = dist xb x ∧ (|xb - x| = D ↔ xb = x + D ∨ xb = x - D) := by
  refine ⟨rfl, ?_⟩
  rw [abs_eq hD]
  constructor <;> rintro (h | h) <;> [left; right; left; right] <;> linarith

example := absolutna_napaka 4.3 4.0 0.3 (by norm_num)

/-- Ponovitev: |x̄ − x| ≤ Δ pomeni, da je točna vrednost x v intervalu x̄ ± Δ; |x̄ − x| = Δ pa, da je x na krajišču,
x = x̄ + Δ ali x = x̄ − Δ.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#absolutna-ponovitev
besedilo: »$\Delta x = |\bar{x} - x|$, $x = \bar{x} \pm \Delta x$ (na pamet)« -/
theorem absolutna_ponovitev (x xb D : ℝ) (hD : 0 ≤ D) :
    (|xb - x| ≤ D ↔ x ∈ Mer xb D) ∧ (|xb - x| = D ↔ x = xb + D ∨ x = xb - D) := by
  refine ⟨by rw [mem_Mer, abs_sub_comm], ?_⟩
  rw [abs_eq hD]
  constructor <;> rintro (h | h) <;> [right; left; right; left] <;> linarith

example := absolutna_ponovitev 41.5 42 1 (by norm_num)

/-! ## Absolutna napaka -/

/-- Razlaga 3, RACUN: za π ≈ 3,14 je Δx = |3,14 − π| ≈ 0,0016.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#napaka-pi
besedilo: »Za $\pi \approx 3{,}14$ je $\Delta x = |3{,}14 - 3{,}14159\ldots| \approx 0{,}0016$.« -/
theorem napaka_pi : |(|3.14 - π|) - 0.0016| < 0.00005 := by
  have h1 := Real.pi_gt_d6
  have h2 := Real.pi_lt_d6
  rw [abs_of_neg (by linarith : (3.14:ℝ) - π < 0), abs_sub_lt_iff]
  constructor <;> linarith

/-- Razlaga 3, Povzetek: x = x̄ ± Δx (|x − x̄| ≤ Δx) pomeni x ∈ [x̄ − Δx, x̄ + Δx].
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#interval
besedilo: »$x = \bar{x} \pm \Delta x$ pomeni interval $[\bar{x} - \Delta x, \bar{x} + \Delta x]$.« -/
theorem interval (x xb D : ℝ) : |x - xb| ≤ D ↔ x ∈ Set.Icc (xb - D) (xb + D) := by
  rw [abs_le, Set.mem_Icc]
  constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith

/-- Razlaga 3, preizkus, Preveri se 1: (42 ± 1) cm je [41, 43], (12,0 ± 0,2) s je [11,8; 12,2],
(12,4 ± 0,2) cm je [12,2; 12,6] (napaka je 0,2, polovica dolžine 0,4 intervala).
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#intervali
besedilo: »Zapis $h = (42 \pm 1)\,\mathrm{cm}$ za višino snežne odeje pomeni, da točna vrednost leži v intervalu $[41, 43]$« -/
theorem intervali (x : ℝ) : (|x - 42| ≤ 1 ↔ x ∈ Set.Icc (41:ℝ) 43) ∧
    (|x - 12.0| ≤ 0.2 ↔ x ∈ Set.Icc (11.8:ℝ) 12.2) ∧ (|x - 12.4| ≤ 0.2 ↔ x ∈ Set.Icc (12.2:ℝ) 12.6) ∧
    ((12.6:ℝ) - 12.2) / 2 = 0.2 := by
  refine ⟨?_, ?_, ?_, by norm_num⟩
  · rw [interval]; norm_num
  · rw [interval]; norm_num
  · rw [interval]; norm_num

/-- Razlaga 3 (preizkus): točne vrednosti za t = 12,0 ± 0,2 so natanko interval [11,8; 12,2].
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#interval-t
besedilo: »Rešitev: $[11{,}8;\ 12{,}2]$.« -/
theorem interval_t : {t : ℝ | |t - 12.0| ≤ 0.2} = Set.Icc 11.8 12.2 ∧ Mer 12.0 0.2 = Set.Icc 11.8 12.2 := by
  have h : Mer 12.0 0.2 = Set.Icc 11.8 12.2 := by rw [Mer]; norm_num
  refine ⟨?_, h⟩
  rw [← h]; ext t; rw [mem_Mer]; rfl

/-! ## Relativna napaka -/

/-- Razlaga 4: relativna napaka je delež r, za katerega je Δx = r·|x| (x ≠ 0); ob zamenjavi enote (x in Δx krat |c|) se
ne spremeni.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#relativna-napaka
besedilo: »$$\delta x = \frac{\Delta x}{|x|}$$« -/
theorem relativna_napaka (x D : ℝ) (hx : x ≠ 0) :
    (∀ r, r = D / |x| ↔ D = r * |x|) ∧ ∀ c : ℝ, c ≠ 0 → |c| * D / |c * x| = D / |x| := by
  have h := abs_pos.mpr hx
  refine ⟨fun r => by rw [eq_div_iff h.ne', eq_comm], fun c hc => ?_⟩
  rw [abs_mul, mul_div_mul_left _ _ (abs_pos.mpr hc).ne']

example := (relativna_napaka 4.3 0.3 (by norm_num)).2 1000 (by norm_num)

/-- Povzetek: relativna napaka r = Δ/|x̄|, izračunana s približkom, in relativna napaka Δ/|x| s točno vrednostjo se malo
razlikujeta: r/(1 + r) ≤ Δ/|x| ≤ r/(1 − r) (za Δ < |x̄|).
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#relativna-povzetek
besedilo: »$$\delta x = \dfrac{\Delta x}{|x|} \approx \dfrac{\Delta x}{|\bar{x}|}$$« -/
theorem relativna_povzetek (x xb D : ℝ) (h0 : 0 ≤ D) (h : |xb - x| ≤ D) (hD : D < |xb|) :
    D / |xb| / (1 + D / |xb|) ≤ D / |x| ∧ D / |x| ≤ D / |xb| / (1 - D / |xb|) := by
  have hb : 0 < |xb| := lt_of_le_of_lt h0 hD
  have h1 := (abs_le.mp ((abs_abs_sub_abs_le xb x).trans h))
  have hx : 0 < |x| := by linarith [h1.2]
  have e1 : D / |xb| / (1 + D / |xb|) = D / (|xb| + D) := by field_simp
  have hm : 0 < |xb| - D := by linarith
  have e2 : D / |xb| / (1 - D / |xb|) = D / (|xb| - D) := by
    rw [one_sub_div hb.ne', div_div_div_cancel_right₀ hb.ne']
  rw [e1, e2]
  exact ⟨div_le_div_of_nonneg_left h0 hx (by linarith [h1.1]), div_le_div_of_nonneg_left h0 hm (by linarith [h1.2])⟩

example := relativna_povzetek 4.3 4.0 0.3 (by norm_num) (by norm_num [abs_le]) (by norm_num)

/-- Ponovitev: ko gre točna vrednost x proti približku x̄ ≠ 0, sta |x̄ − x|/|x| in |x̄ − x|/|x̄| asimptotsko enaki
(njuno razmerje gre proti 1).
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#relativna-ponovitev
besedilo: »$\delta x = \frac{\Delta x}{|x|} \approx \frac{\Delta x}{|\bar{x}|}$ (na pamet)« -/
theorem relativna_ponovitev (xb : ℝ) (h : xb ≠ 0) :
    Asymptotics.IsEquivalent (nhds xb) (fun x => |xb - x| / |x|) (fun x => |xb - x| / |xb|) := by
  refine Asymptotics.IsEquivalent.div Asymptotics.IsEquivalent.refl ?_
  exact (Asymptotics.isEquivalent_const_iff_tendsto (abs_pos.mpr h).ne').mpr (continuous_abs.tendsto xb)

example := relativna_ponovitev 4.0 (by norm_num)

/-- Ustno vprašanje 1: ista absolutna napaka D > 0 je pri manjši količini večji delež kot pri večji.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#enaka-napaka
besedilo: »Enaka absolutna napaka je pri majhni količini velik delež, pri veliki pa majhen.« -/
theorem enaka_napaka (x y D : ℝ) (hD : 0 < D) (hx : x ≠ 0) (hxy : |x| < |y|) : D / |y| < D / |x| :=
  div_lt_div_of_pos_left hD (abs_pos.mpr hx) hxy

example := enaka_napaka 4.3 105.3 0.3 (by norm_num) (by norm_num) (by norm_num)

/-- Zakaj se tega učimo, Razlaga 4, RACUN: obakrat 0,3 km (4,3 − 4,0 = 105,3 − 105 = 0,3), relativno
0,3/4,3 ≈ 7,0 % in 0,3/105,3 ≈ 0,28 %.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#telefon
besedilo: »Pri koči je $\dfrac{0{,}3}{4{,}3} \approx 7{,}0\,\%$, pri morju $\dfrac{0{,}3}{105{,}3} \approx 0{,}28\,\%$.« -/
theorem telefon : (4.3:ℝ) - 4.0 = 0.3 ∧ (105.3:ℝ) - 105 = 0.3 ∧
    |(0.3:ℝ) / 4.3 * 100 - 7.0| < 0.05 ∧ |(0.3:ℝ) / 105.3 * 100 - 0.28| < 0.005 := by
  norm_num [abs_lt]

/-- Razlaga 4, Premisli, Pogoste napake 4, RACUN: pero 0,5/18 ≈ 2,8 %, drevo 0,5/24 ≈ 2,1 %; relativna napaka
peresa je večja, čeprav je absolutna manjša (0,5 cm < 0,5 m = 50 cm).
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#pero-drevo
besedilo: »Absolutna napaka pri peresu je manjša ($0{,}5\,\mathrm{cm}$ proti $0{,}5\,\mathrm{m}$), relativna pa je večja: $\dfrac{0{,}5}{18} \approx 2{,}8\,\%$ proti $\dfrac{0{,}5}{24} \approx 2{,}1\,\%$.« -/
theorem pero_drevo : |(0.5:ℝ) / 18 * 100 - 2.8| < 0.05 ∧ |(0.5:ℝ) / 24 * 100 - 2.1| < 0.05 ∧
    (0.5:ℝ) / 24 < 0.5 / 18 ∧ (0.5:ℝ) < 50 := by
  norm_num [abs_lt]

/-- Razlaga 4, Bolj natančno: deljenje s približkom namesto s točno vrednostjo spremeni relativno napako
največ za δx·Δ/|x̄| (pri majhnem δx precej manj od same napake).
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#deljenje-s-priblizkom
besedilo: »Če je $\delta x$ majhen, je razlika med $\dfrac{\Delta x}{|x|}$ in $\dfrac{\Delta x}{|\bar{x}|}$ še veliko manjša od same napake, zato je deljenje s približkom dovolj dobro.« -/
theorem deljenje_s_priblizkom (x xb D : ℝ) (hx : x ≠ 0) (hxb : xb ≠ 0) (hD : 0 ≤ D) (h : |xb - x| ≤ D) :
    abs (D / |x| - D / |xb|) ≤ (D / |x|) * (D / |xb|) := by
  have ha : 0 < |x| := abs_pos.mpr hx
  have hb : 0 < |xb| := abs_pos.mpr hxb
  have e : D / |x| - D / |xb| = D * (|xb| - |x|) / (|x| * |xb|) := by field_simp
  rw [e, abs_div, abs_mul, abs_of_nonneg hD, abs_of_pos (mul_pos ha hb), div_mul_div_comm]
  apply div_le_div_of_nonneg_right _ (mul_pos ha hb).le
  exact mul_le_mul_of_nonneg_left ((abs_abs_sub_abs_le xb x).trans h) hD

/-- Predpostavke `deljenje_s_priblizkom` se dajo izpolniti (x = 4,3, x̄ = 4,0, Δ = 0,3). -/
example : (4.3:ℝ) ≠ 0 ∧ (4.0:ℝ) ≠ 0 ∧ (0:ℝ) ≤ 0.3 ∧ |(4.0:ℝ) - 4.3| ≤ 0.3 := by norm_num [abs_le]

/-! ## Napaka vsote in razlike -/

example := deljenje_s_priblizkom 4.3 4.0 0.3 (by norm_num) (by norm_num) (by norm_num) (by norm_num [abs_le])

/-- Razlaga 5, Ustno 2, Povzetek: Δ(x + y) ≤ Δx + Δy.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#napaka-vsote
besedilo: »zato se od $\bar{x} + \bar{y}$ razlikuje največ za $\Delta x + \Delta y$.« -/
theorem napaka_vsote (x xb y yb Dx Dy : ℝ) (hx : |x - xb| ≤ Dx) (hy : |y - yb| ≤ Dy) :
    |(x + y) - (xb + yb)| ≤ Dx + Dy := by
  rw [abs_le] at *; constructor <;> linarith

/-- Predpostavki `napaka_vsote` se dasta izpolniti (dež: x = 12, y = 8). -/
example : |(12:ℝ) - 12| ≤ 1 ∧ |(8:ℝ) - 8| ≤ 1 := by norm_num

example := napaka_vsote 13 12 7 8 1 1 (by norm_num) (by norm_num)

/-- Razlaga 5, Ustno 2, Pogoste napake 1: Δ(x − y) ≤ Δx + Δy (napaki se seštejeta, ne odštejeta).
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#napaka-razlike
besedilo: »zato je tudi njena napaka največ $\Delta x + \Delta y$.« -/
theorem napaka_razlike (x xb y yb Dx Dy : ℝ) (hx : |x - xb| ≤ Dx) (hy : |y - yb| ≤ Dy) :
    |(x - y) - (xb - yb)| ≤ Dx + Dy := by
  rw [abs_le] at *; constructor <;> linarith

/-- Predpostavki `napaka_razlike` se dasta izpolniti (sneg: x = 42, y = 35). -/
example : |(42:ℝ) - 42| ≤ 1 ∧ |(35:ℝ) - 35| ≤ 1 := by norm_num

example := napaka_razlike 43 42 34 35 1 1 (by norm_num) (by norm_num)

/-- Razlaga 5: najmanjša možna razlika je pri najmanjšem x = x̄ − Δx in največjem y = ȳ + Δy; od x̄ − ȳ je oddaljena
natanko Δx + Δy (enako največja pri x̄ + Δx in ȳ − Δy), zato se napaki seštejeta.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#razlika-najslabse
besedilo: »Tudi pri razliki se napaki *seštejeta*: najmanjši $x$ in največji $y$ dasta najmanjšo razliko.« -/
theorem razlika_najslabse (xb yb Dx Dy : ℝ) (hx : 0 ≤ Dx) (hy : 0 ≤ Dy) :
    IsLeast {d | ∃ x ∈ Mer xb Dx, ∃ y ∈ Mer yb Dy, d = x - y} ((xb - Dx) - (yb + Dy)) ∧
    |((xb - Dx) - (yb + Dy)) - (xb - yb)| = Dx + Dy ∧ |((xb + Dx) - (yb - Dy)) - (xb - yb)| = Dx + Dy := by
  refine ⟨⟨⟨_, ⟨le_rfl, by linarith⟩, _, ⟨by linarith, le_rfl⟩, rfl⟩, ?_⟩, ?_, ?_⟩
  · rintro _ ⟨x, ⟨h1, h2⟩, y, ⟨h3, h4⟩, rfl⟩; linarith
  · rw [show (xb - Dx) - (yb + Dy) - (xb - yb) = -(Dx + Dy) by ring, abs_neg, abs_of_nonneg (by linarith)]
  · rw [show (xb + Dx) - (yb - Dy) - (xb - yb) = Dx + Dy by ring, abs_of_nonneg (by linarith)]

/-- Predpostavki `razlika_najslabse` se dasta izpolniti (Δx = Δy = 1). -/
example : (0:ℝ) ≤ 1 := by norm_num

example := razlika_najslabse 42 35 1 1 (by norm_num) (by norm_num)

/-- Razlaga 5: dež (12 ± 1) + (8 ± 1) = (20 ± 2) mm; preizkus (30 ± 0,5) − (10 ± 0,5) = (20 ± 1) m.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#r5-primera
besedilo: »Vsota je $(20 \pm 2)\,\mathrm{mm}$.« -/
theorem r5_primera : (12:ℝ) + 8 = 20 ∧ (1:ℝ) + 1 = 2 ∧ (30:ℝ) - 10 = 20 ∧ (0.5:ℝ) + 0.5 = 1 := by norm_num

/-- Razlaga 5: možna napaka vsote je največ Δx + Δy, doseže pa se, ko sta oba podatka na zgornji ali oba na spodnji meji.
Pri dežju 12 ± 1 in 8 ± 1 je to 2.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#najslabsi-primer
besedilo: »V najslabšem primeru se obe napaki zgodita v isto smer, zato se **absolutni napaki seštejeta**« -/
theorem najslabsi_primer (xb yb Dx Dy : ℝ) (hx : 0 ≤ Dx) (hy : 0 ≤ Dy) :
    IsGreatest (Napake (· + ·) xb Dx yb Dy) (Dx + Dy) ∧ |(xb + Dx) + (yb + Dy) - (xb + yb)| = Dx + Dy ∧
    |(xb - Dx) + (yb - Dy) - (xb + yb)| = Dx + Dy ∧ IsGreatest (Napake (· + ·) 12 1 8 1) 2 := by
  refine ⟨(najv_vsota_razlika hx hy).1, ?_, ?_, ?_⟩
  · rw [show xb + Dx + (yb + Dy) - (xb + yb) = Dx + Dy by ring, abs_of_nonneg (by linarith)]
  · rw [show xb - Dx + (yb - Dy) - (xb + yb) = -(Dx + Dy) by ring, abs_neg, abs_of_nonneg (by linarith)]
  · have := (najv_vsota_razlika (xb := 12) (yb := 8) (zero_le_one' ℝ) (zero_le_one' ℝ)).1
    norm_num at this; exact this

example := najslabsi_primer 12 8 1 1 (by norm_num) (by norm_num)

/-- Razlaga 5: za vse x v x̄ ± Δx in y v ȳ ± Δy je napaka vsote in napaka razlike največ Δx + Δy; manjše skupne meje ni.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#vsota-razlika
besedilo: »$$\Delta(x + y) \le \Delta x + \Delta y \qquad \Delta(x - y) \le \Delta x + \Delta y$$« -/
theorem vsota_razlika (xb yb Dx Dy : ℝ) (hx : 0 ≤ Dx) (hy : 0 ≤ Dy) :
    (∀ x ∈ Mer xb Dx, ∀ y ∈ Mer yb Dy, |(x + y) - (xb + yb)| ≤ Dx + Dy ∧ |(x - y) - (xb - yb)| ≤ Dx + Dy) ∧
    IsLeast (upperBounds (Napake (· + ·) xb Dx yb Dy)) (Dx + Dy) ∧
    IsLeast (upperBounds (Napake (· - ·) xb Dx yb Dy)) (Dx + Dy) := by
  obtain ⟨h1, h2⟩ := najv_vsota_razlika (xb := xb) (yb := yb) hx hy
  exact ⟨fun x hx y hy => ⟨h1.2 ⟨x, hx, y, hy, rfl⟩, h2.2 ⟨x, hx, y, hy, rfl⟩⟩, h1.isLUB, h2.isLUB⟩

example := (vsota_razlika 30 10 0.5 0.5 (by norm_num) (by norm_num)).1 30.5 (by norm_num [Mer]) 9.5
  (by norm_num [Mer])

/-- Ponovitev: Δ(x ± y) ≤ Δx + Δy, zapisano s predznakom s = 1 ali s = −1.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#vsota-razlika-ponovitev
besedilo: »$\Delta(x \pm y) \le \Delta x + \Delta y$ (na pamet)« -/
theorem vsota_razlika_ponovitev (xb yb Dx Dy x y s : ℝ) (hs : s = 1 ∨ s = -1) (hx : x ∈ Mer xb Dx)
    (hy : y ∈ Mer yb Dy) : |(x + s * y) - (xb + s * yb)| ≤ Dx + Dy := by
  obtain ⟨h1, h2⟩ := hx; obtain ⟨h3, h4⟩ := hy
  rw [abs_le]
  rcases hs with rfl | rfl <;> constructor <;> linarith

example := vsota_razlika_ponovitev 42 35 1 1 43 34 (-1) (by norm_num) (by norm_num [Mer]) (by norm_num [Mer])

/-- Ustno vprašanje 2: vsota je največja pri x̄ + Δx in ȳ + Δy, najmanjša pri x̄ − Δx in ȳ − Δy; razlika je največja
pri x̄ + Δx in ȳ − Δy, najmanjša pri x̄ − Δx in ȳ + Δy; obe odstopata od x̄ ± ȳ največ za Δx + Δy.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#ustno2
besedilo: »Vsota je največja, ko sta oba podatka na zgornji meji, in najmanjša, ko sta oba na spodnji, zato se od $\bar{x} + \bar{y}$ razlikuje največ za $\Delta x + \Delta y$. Razlika $x - y$ je največja, ko je $x$ na zgornji meji in $y$ na spodnji, in najmanjša v obratnem primeru, zato je tudi njena napaka največ $\Delta x + \Delta y$.« -/
theorem ustno2 (xb yb Dx Dy : ℝ) (hx : 0 ≤ Dx) (hy : 0 ≤ Dy) :
    (IsGreatest (Vred (· + ·) xb Dx yb Dy) ((xb + Dx) + (yb + Dy)) ∧
      IsLeast (Vred (· + ·) xb Dx yb Dy) ((xb - Dx) + (yb - Dy))) ∧
    (IsGreatest (Vred (· - ·) xb Dx yb Dy) ((xb + Dx) - (yb - Dy)) ∧
      IsLeast (Vred (· - ·) xb Dx yb Dy) ((xb - Dx) - (yb + Dy))) ∧
    IsGreatest (Napake (· + ·) xb Dx yb Dy) (Dx + Dy) ∧ IsGreatest (Napake (· - ·) xb Dx yb Dy) (Dx + Dy) := by
  have p : xb + Dx ∈ Mer xb Dx ∧ xb - Dx ∈ Mer xb Dx := by constructor <;> constructor <;> linarith
  have q : yb + Dy ∈ Mer yb Dy ∧ yb - Dy ∈ Mer yb Dy := by constructor <;> constructor <;> linarith
  refine ⟨⟨⟨⟨_, p.1, _, q.1, rfl⟩, ?_⟩, ⟨⟨_, p.2, _, q.2, rfl⟩, ?_⟩⟩,
    ⟨⟨⟨_, p.1, _, q.2, rfl⟩, ?_⟩, ⟨⟨_, p.2, _, q.1, rfl⟩, ?_⟩⟩, najv_vsota_razlika hx hy⟩ <;>
  · rintro _ ⟨x, ⟨h1, h2⟩, y, ⟨h3, h4⟩, rfl⟩
    show _ ≤ _
    linarith

example := ustno2 42 35 1 1 (by norm_num) (by norm_num)

/-! ## Napaka produkta in količnika -/

/-- Ustno 3, Bolj natančno: ab(1 + δa)(1 + δb) = ab(1 + δa + δb + δa·δb).
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#produkt-identiteta
besedilo: »$$ab(1 + \delta a)(1 + \delta b) = ab(1 + \delta a + \delta b + \delta a\,\delta b)$$« -/
theorem produkt_identiteta (a b da db : ℝ) :
    a * (1 + da) * (b * (1 + db)) = a * b * (1 + da + db + da * db) := by ring

/-- Razlaga 6, Ustno 3 (natančna meja): za a, b > 0, |x − a| ≤ δa·a in |y − b| ≤ δb·b je relativna napaka
produkta največ δa + δb + δa·δb (približno pravilo izpusti člen δa·δb).
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#napaka-produkta
besedilo: »Relativna napaka produkta je torej $\delta a + \delta b + \delta a\,\delta b$.« -/
theorem napaka_produkta (a b x y da db : ℝ) (ha : 0 < a) (hb : 0 < b) (hda : 0 ≤ da)
    (hx : |x - a| ≤ da * a) (hy : |y - b| ≤ db * b) : |x * y - a * b| / (a * b) ≤ da + db + da * db := by
  have hab : 0 < a * b := mul_pos ha hb
  rw [div_le_iff₀ hab]
  have e : x * y - a * b = (x - a) * (y - b) + a * (y - b) + b * (x - a) := by ring
  rw [e]
  have h1 : |(x - a) * (y - b)| ≤ da * a * (db * b) := by
    rw [abs_mul]; exact mul_le_mul hx hy (abs_nonneg _) (by positivity)
  have h2 : |a * (y - b)| ≤ a * (db * b) := by
    rw [abs_mul, abs_of_pos ha]; exact mul_le_mul_of_nonneg_left hy ha.le
  have h3 : |b * (x - a)| ≤ b * (da * a) := by
    rw [abs_mul, abs_of_pos hb]; exact mul_le_mul_of_nonneg_left hx hb.le
  calc |(x - a) * (y - b) + a * (y - b) + b * (x - a)|
      ≤ |(x - a) * (y - b)| + |a * (y - b)| + |b * (x - a)| := abs_add_three _ _ _
    _ ≤ da * a * (db * b) + a * (db * b) + b * (da * a) := by linarith
    _ = (da + db + da * db) * (a * b) := by ring

/-- Predpostavke `napaka_produkta` se dajo izpolniti (travnik: a = 40, b = 25, δa = 0,5/40, δb = 0,5/25). -/
example : (0:ℝ) < 40 ∧ (0:ℝ) < 25 ∧ (0:ℝ) ≤ 0.5 / 40 ∧
    |(40.5:ℝ) - 40| ≤ 0.5 / 40 * 40 ∧ |(25.5:ℝ) - 25| ≤ 0.5 / 25 * 25 := by norm_num [abs_le]

example := napaka_produkta 40 25 40.5 25.5 (0.5 / 40) (0.5 / 25) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num [abs_le]) (by norm_num [abs_le])

/-- Bolj natančno (količnik): največja vrednost x(1 + δx)/(y(1 − δy)) ima relativno napako
(1 + δx)/(1 − δy) − 1 = (δx + δy)/(1 − δy), kar je ≥ δx + δy (pri δy < 1).
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#napaka-kolicnika
besedilo: »Pri produktu in količniku je vsota relativnih napak le ocena; natančna meja je malo večja.« -/
theorem napaka_kolicnika (dx dy : ℝ) (hx : 0 ≤ dx) (hy0 : 0 ≤ dy) (hy : dy < 1) :
    (1 + dx) / (1 - dy) - 1 = (dx + dy) / (1 - dy) ∧ dx + dy ≤ (dx + dy) / (1 - dy) := by
  have hd : 0 < 1 - dy := by linarith
  refine ⟨by field_simp; ring, ?_⟩
  rw [le_div_iff₀ hd]
  nlinarith

/-- Predpostavke `napaka_kolicnika` se dajo izpolniti (δx = 0,01, δy = 0,025). -/
example : (0:ℝ) ≤ 0.01 ∧ (0:ℝ) ≤ 0.025 ∧ (0.025:ℝ) < 1 := by norm_num

example := napaka_kolicnika 0.01 0.025 (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 6, Bolj natančno (natančna meja količnika): za a, b > 0, |x − a| ≤ δx·a, |y − b| ≤ δy·b in
0 ≤ δy < 1 je relativna napaka količnika x/y največ (δx + δy)/(1 − δy).
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#napaka-kolicnika-meja
besedilo: »Pri količniku je največja vrednost $\dfrac{x(1 + \delta x)}{y(1 - \delta y)}$.« -/
theorem napaka_kolicnika_meja (a b x y dx dy : ℝ) (ha : 0 < a) (hb : 0 < b) (hdx : 0 ≤ dx) (hdy : 0 ≤ dy)
    (hdy1 : dy < 1) (hx : |x - a| ≤ dx * a) (hy : |y - b| ≤ dy * b) :
    |x / y - a / b| / (a / b) ≤ (dx + dy) / (1 - dy) := by
  have hd : 0 < 1 - dy := by linarith
  have hyl : b * (1 - dy) ≤ y := by have := (abs_le.mp hy).1; nlinarith
  have hy0 : 0 < y := lt_of_lt_of_le (mul_pos hb hd) hyl
  have e : x / y - a / b = (b * (x - a) - a * (y - b)) / (y * b) := by field_simp; ring
  have hn : |b * (x - a) - a * (y - b)| ≤ a * b * (dx + dy) := by
    calc |b * (x - a) - a * (y - b)| ≤ |b * (x - a)| + |a * (y - b)| := abs_sub _ _
      _ = b * |x - a| + a * |y - b| := by rw [abs_mul, abs_mul, abs_of_pos ha, abs_of_pos hb]
      _ ≤ b * (dx * a) + a * (dy * b) := by gcongr
      _ = a * b * (dx + dy) := by ring
  rw [e, abs_div, abs_of_pos (mul_pos hy0 hb), div_div_eq_mul_div, div_le_div_iff₀ (by positivity) hd]
  have hs : |b * (x - a) - a * (y - b)| / (y * b) * b = |b * (x - a) - a * (y - b)| / y := by
    field_simp
  rw [hs, div_mul_eq_mul_div, div_le_iff₀ hy0]
  have hk : 0 ≤ a * (dx + dy) := by positivity
  calc |b * (x - a) - a * (y - b)| * (1 - dy) ≤ a * b * (dx + dy) * (1 - dy) := by gcongr
    _ = a * (dx + dy) * (b * (1 - dy)) := by ring
    _ ≤ a * (dx + dy) * y := by gcongr
    _ = (dx + dy) * a * y := by ring

/-- Predpostavke `napaka_kolicnika_meja` se dajo izpolniti (Primer 3: a = 50, b = 40, x = 50,5, y = 39,
δx = 0,01, δy = 0,025). -/
example : (0:ℝ) < 50 ∧ (0:ℝ) < 40 ∧ (0:ℝ) ≤ 0.01 ∧ (0:ℝ) ≤ 0.025 ∧ (0.025:ℝ) < 1 ∧
    |(50.5:ℝ) - 50| ≤ 0.01 * 50 ∧ |(39:ℝ) - 40| ≤ 0.025 * 40 := by norm_num [abs_le]

example := napaka_kolicnika_meja 50 40 50.5 39 0.01 0.025 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num [abs_le]) (by norm_num [abs_le])

/-- Največja možna relativna napaka količnika je (δx + δy)/(1 − δy), če je Δy < y.
pomozno – orodje -/
theorem najv_rel_kolicnik {a b Da Db : ℝ} (ha : 0 < a) (hb : 0 < b) (hA : 0 ≤ Da) (hB : 0 ≤ Db) (hB1 : Db < b) :
    IsGreatest (RelNapake (· / ·) a Da b Db) ((delez Da a + delez Db b) / (1 - delez Db b)) := by
  have hq : 0 < a / b := div_pos ha hb
  have h1 : Db / b < 1 := (div_lt_one hb).mpr hB1
  have hbd : 0 < b - Db := by linarith
  rw [delez, delez, abs_of_pos ha, abs_of_pos hb]
  refine ⟨⟨a + Da, ⟨by linarith, le_rfl⟩, b - Db, ⟨le_rfl, by linarith⟩, ?_⟩, ?_⟩
  · show _ = |(a + Da) / (b - Db) - a / b| / |a / b|
    have e : (a + Da) / (b - Db) - a / b = (b * Da + a * Db) / ((b - Db) * b) := by field_simp; ring
    rw [e, abs_of_nonneg (by positivity), abs_of_pos hq]
    have : 1 - Db / b = (b - Db) / b := by field_simp
    rw [this]
    field_simp
  · rintro _ ⟨x, hx, y, hy, rfl⟩
    rw [mem_Mer] at hx hy
    show |x / y - a / b| / |a / b| ≤ _
    rw [abs_of_pos hq]
    exact napaka_kolicnika_meja a b x y (Da / a) (Db / b) ha hb (by positivity) (by positivity) h1
      (by rwa [div_mul_cancel₀ _ ha.ne']) (by rwa [div_mul_cancel₀ _ hb.ne'])

/-- Razlaga 6: ploščina travnika 40 × 25 je 1000.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#travnik-ploscina
besedilo: »Ploščina je $S = 1000\,\mathrm{m^2}$.« -/
theorem travnik_ploscina : pl (prav 0 40 0 25) = 1000 := by
  rw [pl_prav (by norm_num) (by norm_num)]; norm_num

/-- Razlaga 6: največji možni relativni napaki produkta in količnika sta δx + δy + δx·δy in (δx + δy)/(1 − δy); »≈« pomeni,
da sta za majhni δx, δy ≥ 0 asimptotsko enaki vsoti δx + δy (razmerje gre proti 1).
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#priblizno-pravilo
besedilo: »$$\delta(x \cdot y) \approx \delta x + \delta y \qquad \delta\!\left(\frac{x}{y}\right) \approx \delta x + \delta y$$« -/
theorem priblizno_pravilo :
    (∀ a b Da Db : ℝ, 0 < a → 0 < b → 0 ≤ Da → 0 ≤ Db → Db < b →
      IsGreatest (RelNapake (· * ·) a Da b Db) (delez Da a + delez Db b + delez Da a * delez Db b) ∧
      IsGreatest (RelNapake (· / ·) a Da b Db) ((delez Da a + delez Db b) / (1 - delez Db b))) ∧
    Asymptotics.IsEquivalent (nhdsWithin (0 : ℝ × ℝ) {p | 0 ≤ p.1 ∧ 0 ≤ p.2})
      (fun p => p.1 + p.2 + p.1 * p.2) (fun p => p.1 + p.2) ∧
    Asymptotics.IsEquivalent (nhdsWithin (0 : ℝ × ℝ) {p | 0 ≤ p.1 ∧ 0 ≤ p.2})
      (fun p => (p.1 + p.2) / (1 - p.2)) (fun p => p.1 + p.2) := by
  have ev : ∀ e : ℝ, 0 < e → ∀ᶠ p : ℝ × ℝ in nhdsWithin 0 {p | 0 ≤ p.1 ∧ 0 ≤ p.2}, p.2 < e := fun e he =>
    nhdsWithin_le_nhds ((continuous_snd.tendsto' (0 : ℝ × ℝ) 0 rfl).eventually_lt_const he)
  refine ⟨fun a b Da Db ha hb hA hB hB1 => ⟨najv_rel_produkt ha hb hA hB, najv_rel_kolicnik ha hb hA hB hB1⟩, ?_, ?_⟩
  · refine Asymptotics.isLittleO_iff.mpr fun c hc => ?_
    filter_upwards [ev c hc, self_mem_nhdsWithin] with p h1 ⟨h2, h3⟩
    simp only [Pi.sub_apply, add_sub_cancel_left, Real.norm_eq_abs]
    rw [abs_of_nonneg (by positivity), abs_of_nonneg (by positivity)]
    nlinarith
  · refine Asymptotics.isLittleO_iff.mpr fun c hc => ?_
    filter_upwards [ev (c / 2) (by linarith), ev (1 / 2) (by norm_num), self_mem_nhdsWithin] with p h1 h4 ⟨h2, h3⟩
    have hd : 0 < 1 - p.2 := by linarith
    have e : (p.1 + p.2) / (1 - p.2) - (p.1 + p.2) = (p.1 + p.2) * p.2 / (1 - p.2) := by field_simp; ring
    simp only [Pi.sub_apply, Real.norm_eq_abs]
    rw [e, abs_of_nonneg (by positivity), abs_of_nonneg (by positivity), div_le_iff₀ hd]
    have hs : 0 ≤ p.1 + p.2 := by positivity
    have : p.2 ≤ c * (1 - p.2) := by nlinarith
    calc (p.1 + p.2) * p.2 ≤ (p.1 + p.2) * (c * (1 - p.2)) := mul_le_mul_of_nonneg_left this hs
      _ = _ := by ring

example := priblizno_pravilo.1 40 25 0.5 0.5 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Ponovitev: če sta δx in δy največ t ≤ 1/2, se natančna največja relativna napaka od ocene δx + δy razlikuje največ za
t-kratnik (produkt) oziroma 2t-kratnik (količnik) te ocene.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#priblizno-ponovitev
besedilo: »$\delta(x \cdot y) \approx \delta x + \delta y$, $\delta\left(\frac{x}{y}\right) \approx \delta x + \delta y$ (na pamet)« -/
theorem priblizno_ponovitev (dx dy t : ℝ) (hx : 0 ≤ dx) (hy : 0 ≤ dy) (hyt : dy ≤ t) (ht : t ≤ 1 / 2) :
    |(dx + dy + dx * dy) - (dx + dy)| ≤ t * (dx + dy) ∧
    |(dx + dy) / (1 - dy) - (dx + dy)| ≤ 2 * t * (dx + dy) := by
  have hd : 0 < 1 - dy := by linarith
  have e : (dx + dy) / (1 - dy) - (dx + dy) = (dx + dy) * dy / (1 - dy) := by field_simp; ring
  have hs : 0 ≤ dx + dy := by positivity
  refine ⟨?_, ?_⟩
  · rw [add_sub_cancel_left, abs_of_nonneg (by positivity)]; nlinarith
  · rw [e, abs_of_nonneg (by positivity), div_le_iff₀ hd]
    have : dy ≤ 2 * t * (1 - dy) := by nlinarith
    calc (dx + dy) * dy ≤ (dx + dy) * (2 * t * (1 - dy)) := mul_le_mul_of_nonneg_left this hs
      _ = _ := by ring

example := priblizno_ponovitev 0.01 0.025 0.03 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Bolj natančno: 1/0,98 = 1,0204… ≈ 1 + 0,02.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#obratna
besedilo: »Za majhen $\delta y$ je $\dfrac{1}{1 - \delta y} \approx 1 + \delta y$ (npr. $\dfrac{1}{0{,}98} = 1{,}0204\ldots$)« -/
theorem obratna : |(1:ℝ) / 0.98 - 1.0204| < 0.00005 ∧ |(1:ℝ) / 0.98 - (1 + 0.02)| < 0.001 := by
  norm_num [abs_lt]

/-- Razlaga 6 (natančno): pri a v 40 ± 0,5 in b v 25 ± 0,5 je najmanjša ploščina 39,5·24,5 = 967,75, največja
40,5·25,5 = 1032,75, največja napaka glede na 1000 pa 32,75.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#travnik-natancno
besedilo: »natančno: spodnja meja $39{,}5 \cdot 24{,}5 = 967{,}75$, zgornja meja $40{,}5 \cdot 25{,}5 = 1032{,}75$, napaka $S$ do $32{,}75\,\mathrm{m^2}$;« -/
theorem travnik_natancno : IsLeast (Vred (· * ·) 40 0.5 25 0.5) (39.5 * 24.5) ∧ (39.5 : ℝ) * 24.5 = 967.75 ∧
    IsGreatest (Vred (· * ·) 40 0.5 25 0.5) (40.5 * 25.5) ∧ (40.5 : ℝ) * 25.5 = 1032.75 ∧
    IsGreatest (Napake (· * ·) 40 0.5 25 0.5) 32.75 := by
  refine ⟨⟨⟨39.5, by norm_num [Mer], 24.5, by norm_num [Mer], rfl⟩, ?_⟩, by norm_num,
    ⟨⟨40.5, by norm_num [Mer], 25.5, by norm_num [Mer], rfl⟩, ?_⟩, by norm_num, ?_⟩
  · rintro _ ⟨x, ⟨h1, h2⟩, y, ⟨h3, h4⟩, rfl⟩
    exact mul_le_mul (by linarith) (by linarith) (by norm_num) (by linarith)
  · rintro _ ⟨x, ⟨h1, h2⟩, y, ⟨h3, h4⟩, rfl⟩
    exact mul_le_mul (by linarith) (by linarith) (by linarith) (by norm_num)
  · have := najv_produkt (a := 40) (b := 25) (Da := 0.5) (Db := 0.5) (by norm_num) (by norm_num) (by norm_num)
      (by norm_num)
    norm_num at this ⊢; exact this

/-- Razlaga 6 (ocena): ocenjena napaka je S·(δa + δb) = 1000·(0,5/40 + 0,5/25) = 32,5, ocenjeni meji pa 967,5 in 1032,5.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#travnik-ocena
besedilo: »ocena: spodnja meja $1000 - 32{,}5 = 967{,}5$, zgornja meja $1000 + 32{,}5 = 1032{,}5$, napaka $S$ je $32{,}5\,\mathrm{m^2}$.« -/
theorem travnik_ocena : (1000 : ℝ) * (delez 0.5 40 + delez 0.5 25) = 32.5 ∧ (1000 : ℝ) - 32.5 = 967.5 ∧
    (1000 : ℝ) + 32.5 = 1032.5 := by
  norm_num [delez]

/-- Razlaga 6: največja relativna napaka hitrosti s/t je R = (δs + δt)/(1 − δt), od vsote δs + δt se razlikuje le za
δt·R.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#hitrost-napaka
besedilo: »relativna napaka hitrosti je približno vsota relativnih napak poti in časa« -/
theorem hitrost_napaka (s t Ds Dt : ℝ) (hs : 0 < s) (ht : 0 < t) (hDs : 0 ≤ Ds) (hDt : 0 ≤ Dt) (h : Dt < t) :
    IsGreatest (RelNapake (· / ·) s Ds t Dt) ((delez Ds s + delez Dt t) / (1 - delez Dt t)) ∧
    (delez Ds s + delez Dt t) / (1 - delez Dt t) - (delez Ds s + delez Dt t) =
      delez Dt t * ((delez Ds s + delez Dt t) / (1 - delez Dt t)) := by
  refine ⟨najv_rel_kolicnik hs ht hDs hDt h, ?_⟩
  have h1 : delez Dt t < 1 := by rw [delez, abs_of_pos ht]; exact (div_lt_one ht).mpr h
  have : (1 - delez Dt t) ≠ 0 := by linarith
  field_simp; ring

example := hitrost_napaka 50 40 0.5 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 6, Na sliki, RACUN: travnik 40·25 = 1000; meji 39,5·24,5 = 967,75 in 40,5·25,5 = 1032,75;
ocena 0,5/40 + 0,5/25 = 0,0325, 3,25 % od 1000 je 32,5 (meji 967,5 in 1032,5); natančno 32,75; razlika
0,25 = 0,5·0,5; za a ∈ [39,5; 40,5], b ∈ [24,5; 25,5] je ab ∈ [967,75; 1032,75].
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#travnik
besedilo: »Ocena: $\delta a + \delta b = \dfrac{0{,}5}{40} + \dfrac{0{,}5}{25} = 0{,}0325$, torej $3{,}25\,\%$ od $1000\,\mathrm{m^2}$, kar je $32{,}5\,\mathrm{m^2}$. Natančna meja je $1032{,}75 - 1000 = 32{,}75\,\mathrm{m^2}$. Razlika $0{,}25\,\mathrm{m^2}$ je ravno $0{,}5 \cdot 0{,}5$« -/
theorem travnik : (40:ℝ) * 25 = 1000 ∧ (39.5:ℝ) * 24.5 = 967.75 ∧ (40.5:ℝ) * 25.5 = 1032.75 ∧
    (0.5:ℝ) / 40 + 0.5 / 25 = 0.0325 ∧ (0.0325:ℝ) * 1000 = 32.5 ∧ (1000:ℝ) - 32.5 = 967.5 ∧
    (1000:ℝ) + 32.5 = 1032.5 ∧ (1032.75:ℝ) - 1000 = 32.75 ∧ (32.75:ℝ) - 32.5 = 0.5 * 0.5 ∧
    ∀ a b : ℝ, a ∈ Set.Icc (39.5:ℝ) 40.5 → b ∈ Set.Icc (24.5:ℝ) 25.5 → a * b ∈ Set.Icc (967.75:ℝ) 1032.75 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num,
    by norm_num, by norm_num, ?_⟩
  rintro a b ⟨ha1, ha2⟩ ⟨hb1, hb2⟩
  constructor <;> nlinarith

example := travnik.2.2.2.2.2.2.2.2.2 40.5 24.5 (by norm_num) (by norm_num)

/-- Razlaga 6, Premisli, RACUN: prekratka stranica a za 0,5 m zmanjša ploščino za pas b·Δa = 25·0,5 = 12,5 m²
(40·25 − 39,5·25 = 12,5).
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#pas
besedilo: »Za cel pas $b \cdot \Delta a = 25 \cdot 0{,}5 = 12{,}5\,\mathrm{m^2}$, ne le za $0{,}5$.« -/
theorem pas : (25:ℝ) * 0.5 = 12.5 ∧ (40:ℝ) * 25 - 39.5 * 25 = 12.5 := by norm_num

/-- Na sliki: (a + Δa)(b + Δb) = ab + b·Δa + a·Δb + Δa·Δb; pas b·Δa je delež Δa/a = δa ploščine, pas a·Δb
delež δb.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#na-sliki
besedilo: »Pas desno ima ploščino $b \cdot \Delta a$. Deljeno z $ab$ je to $\dfrac{\Delta a}{a} = \delta a$. - Pas zgoraj ima ploščino $a \cdot \Delta b$. Deljeno z $ab$ je to $\delta b$.« -/
theorem na_sliki (a b Da Db : ℝ) (ha : a ≠ 0) (hb : b ≠ 0) :
    (a + Da) * (b + Db) = a * b + b * Da + a * Db + Da * Db ∧ b * Da / (a * b) = Da / a ∧
    a * Db / (a * b) = Db / b := by
  refine ⟨by ring, by field_simp, by field_simp⟩

/-- Predpostavki `na_sliki` se dasta izpolniti (a = 40, b = 25). -/
example : (40:ℝ) ≠ 0 ∧ (25:ℝ) ≠ 0 := by norm_num

example := na_sliki 40 25 0.5 0.5 (by norm_num) (by norm_num)

/-- Na sliki: pas desno [a, a + Δa] × [0, b] ima ploščino b·Δa, kar je delež Δa/a = δa ploščine a·b; pas zgoraj ima delež δb.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#pasova
besedilo: »Pas desno ima ploščino $b \cdot \Delta a$. Deljeno z $ab$ je to $\dfrac{\Delta a}{a} = \delta a$.« -/
theorem pasova (a b Da Db : ℝ) (ha : 0 < a) (hb : 0 < b) (hA : 0 ≤ Da) (hB : 0 ≤ Db) :
    pl (prav a (a + Da) 0 b) = b * Da ∧ pl (prav a (a + Da) 0 b) / pl (prav 0 a 0 b) = Da / a ∧
    pl (prav 0 a b (b + Db)) = a * Db ∧ pl (prav 0 a b (b + Db)) / pl (prav 0 a 0 b) = Db / b := by
  rw [pl_prav (by linarith) hb.le, pl_prav ha.le hb.le, pl_prav ha.le (by linarith)]
  refine ⟨by ring, ?_, by ring, ?_⟩
  · rw [sub_zero, sub_zero, add_sub_cancel_left]; field_simp
  · rw [sub_zero, sub_zero, add_sub_cancel_left]; field_simp

example := pasova 40 25 0.5 0.5 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Na sliki: kotiček [40; 40,5] × [25; 25,5] ima ploščino 0,5·0,5 = 0,25 = 32,75 − 32,5.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#koticek
besedilo: »Pri travniku je kotiček $0{,}5 \cdot 0{,}5 = 0{,}25\,\mathrm{m^2}$: točno razlika med $32{,}75$ in $32{,}5$.« -/
theorem koticek : pl (prav 40 40.5 25 25.5) = 0.5 * 0.5 ∧ (0.5 : ℝ) * 0.5 = 0.25 ∧ (32.75 : ℝ) - 32.5 = 0.25 := by
  rw [pl_prav (by norm_num) (by norm_num)]; norm_num

/-! ## Primeri -/

/-- Formuli v Primeru 1: |x̄ − x| je razdalja od približka do točne vrednosti, δx pa edino število z Δx = δx·|x| (x ≠ 0).
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#formuli-p1
besedilo: »$\Delta x = |\bar{x} - x|$, $\quad \delta x = \dfrac{\Delta x}{|x|}$« -/
theorem formuli_p1 (x xb r : ℝ) (hx : x ≠ 0) :
    |xb - x| = dist xb x ∧ (r = |xb - x| / |x| ↔ |xb - x| = r * |x|) :=
  ⟨rfl, (relativna_napaka x _ hx).1 r⟩

example := formuli_p1 2864 2900 (36 / 2864) (by norm_num)

/-- Primer 1, 1. korak: števka desetic števila 2864 je 6, zaokroženo na stotice je 2900.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#p1-stotice
besedilo: »Na stotice: odvržena števka desetic je $6$, zato $\bar{x} = 2900\,\mathrm{m}$.« -/
theorem p1_stotice : 2864 / 10 % 10 = 6 ∧ zaokrozi 2864 (-2) = 2900 := ⟨by norm_num, triglav.1⟩

/-- Primer 1, 2. korak: Δx = |2900 − 2864| = 36, razdalja med številoma.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#p1-absolutna
besedilo: »$\Delta x = |2900 - 2864| = 36\,\mathrm{m}$, ker merimo razdaljo med številoma.« -/
theorem p1_absolutna : |(2900 : ℝ) - 2864| = 36 ∧ dist (2900 : ℝ) 2864 = 36 := by
  rw [Real.dist_eq]; norm_num

/-- Primer 1, 3. korak: δx = 36/2864 ≈ 0,013, to je 1,3 %.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#p1-relativna
besedilo: »$\delta x = \dfrac{36}{2864} \approx 0{,}013 = 1{,}3\,\%$.« -/
theorem p1_relativna : |zaokrozi 2864 (-2) - 2864| / |2864| = 36 / 2864 ∧ |(36 : ℝ) / 2864 - 0.013| < 0.0005 ∧
    (0.013 : ℝ) * 100 = 1.3 := by
  rw [triglav.1]; norm_num [abs_lt]

/-- Primer 1, 4. korak: na tisočice 3000, Δx = 136, δx = 136/2864 ≈ 4,7 %.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#p1-tisocice
besedilo: »Na tisočice: $\bar{x} = 3000\,\mathrm{m}$, $\Delta x = 136\,\mathrm{m}$, $\delta x = \dfrac{136}{2864} \approx 4{,}7\,\%$.« -/
theorem p1_tisocice : zaokrozi 2864 (-3) = 3000 ∧ |zaokrozi 2864 (-3) - 2864| = 136 ∧
    |zaokrozi 2864 (-3) - 2864| / |2864| = 136 / 2864 ∧ |(136 : ℝ) / 2864 * 100 - 4.7| < 0.05 := by
  rw [triglav.2.1]; norm_num [abs_lt]

/-- Formuli v Primeru 2: napaka razlike d = h₁ − h₂ > 0 je največ Δh₁ + Δh₂, njena relativna napaka zato največ
(Δh₁ + Δh₂)/d; obe meji se dosežeta.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#formuli-p2
besedilo: »$\Delta(h_1 - h_2) \le \Delta h_1 + \Delta h_2$, $\quad \delta d = \dfrac{\Delta d}{d}$« -/
theorem formuli_p2 (h1 h2 D1 D2 : ℝ) (hD1 : 0 ≤ D1) (hD2 : 0 ≤ D2) (hd : 0 < h1 - h2) :
    IsGreatest (Napake (· - ·) h1 D1 h2 D2) (D1 + D2) ∧
    IsGreatest (RelNapake (· - ·) h1 D1 h2 D2) ((D1 + D2) / (h1 - h2)) := by
  have h := (najv_vsota_razlika (xb := h1) (yb := h2) hD1 hD2).2
  refine ⟨h, ?_⟩
  obtain ⟨⟨x, hx, y, hy, e⟩, hu⟩ := h
  refine ⟨⟨x, hx, y, hy, by rw [e]; exact congrArg _ (abs_of_pos hd).symm⟩, ?_⟩
  rintro _ ⟨x, hx, y, hy, rfl⟩
  show _ / |h1 - h2| ≤ _
  rw [abs_of_pos hd]
  exact div_le_div_of_nonneg_right (hu ⟨x, hx, y, hy, rfl⟩) hd.le

example := formuli_p2 42 35 1 1 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 2, 1. korak: 42 − 35 = 7; vse možne razlike h₁ − h₂ so natanko interval okoli 7, [5, 9].
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#p2-razlika
besedilo: »$d = 42 - 35 = 7\,\mathrm{cm}$.« -/
theorem p2_razlika : (42 : ℝ) - 35 = 7 ∧ Vred (· - ·) 42 1 35 1 = Mer 7 2 := by
  refine ⟨by norm_num, ?_⟩
  ext d
  constructor
  · rintro ⟨x, ⟨h1, h2⟩, y, ⟨h3, h4⟩, rfl⟩
    constructor <;> show _ ≤ _ <;> norm_num at * <;> linarith
  · rintro ⟨h1, h2⟩
    refine ⟨42 + (d - 7) / 2, ⟨by linarith, by linarith⟩, 35 - (d - 7) / 2, ⟨by linarith, by linarith⟩, ?_⟩
    show d = _; ring

/-- Primer 2, 2. korak: največja možna napaka razlike je Δd = 1 + 1 = 2.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#p2-absolutna
besedilo: »Pri razliki se absolutni napaki seštejeta: $\Delta d = 1 + 1 = 2\,\mathrm{cm}$.« -/
theorem p2_absolutna : IsGreatest (Napake (· - ·) 42 1 35 1) (1 + 1) ∧ (1 : ℝ) + 1 = 2 :=
  ⟨(najv_vsota_razlika zero_le_one zero_le_one).2, by norm_num⟩

/-- Primer 2, 3. korak: največja možna relativna napaka razlike je 2/7 ≈ 0,29, to je 29 %.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#p2-relativna
besedilo: »$\delta d = \dfrac{2}{7} \approx 0{,}29 = 29\,\%$.« -/
theorem p2_relativna : IsGreatest (RelNapake (· - ·) 42 1 35 1) (2 / 7) ∧ |(2 : ℝ) / 7 - 0.29| < 0.005 ∧
    (0.29 : ℝ) * 100 = 29 := by
  refine ⟨?_, by norm_num [abs_lt], by norm_num⟩
  have := (formuli_p2 42 35 1 1 (by norm_num) (by norm_num) (by norm_num)).2
  norm_num at this ⊢; exact this

/-- Primer 1, RACUN: Δx = |2900 − 2864| = 36 m, δx = 36/2864 ≈ 0,013 = 1,3 %; |3000 − 2864| = 136 m,
136/2864 ≈ 4,7 %.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#p1
besedilo: »Odgovor: letak se zmoti za $36\,\mathrm{m}$ ($1{,}3\,\%$), knjiga za $136\,\mathrm{m}$ ($4{,}7\,\%$).« -/
theorem p1 : |(2900:ℝ) - 2864| = 36 ∧ |(36:ℝ) / 2864 - 0.013| < 0.0005 ∧ |(36:ℝ) / 2864 * 100 - 1.3| < 0.05 ∧
    |(3000:ℝ) - 2864| = 136 ∧ |(136:ℝ) / 2864 * 100 - 4.7| < 0.05 := by
  norm_num [abs_lt]

/-- Primer 2: d = 42 − 35 = 7 cm, Δd = 1 + 1 = 2 cm, δd = 2/7 ≈ 0,29 = 29 %; posamezni meritvi 1/42 ≈ 2,4 % in
1/35 ≈ 2,9 %; iz h₁ ∈ [41, 43], h₂ ∈ [34, 36] je d ∈ [5, 9], tj. d = 7 ± 2, meji se dosežeta.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#p2
besedilo: »stopilo se je $(7 \pm 2)\,\mathrm{cm}$ snega. Relativna napaka razlike je skoraj $30\,\%$, ker smo odšteli dve podobni števili.« -/
theorem p2 : (42:ℝ) - 35 = 7 ∧ (1:ℝ) + 1 = 2 ∧ |(2:ℝ) / 7 - 0.29| < 0.005 ∧
    |(1:ℝ) / 42 * 100 - 2.4| < 0.05 ∧ |(1:ℝ) / 35 * 100 - 2.9| < 0.05 ∧
    (∀ h₁ h₂ : ℝ, |h₁ - 42| ≤ 1 → |h₂ - 35| ≤ 1 → |(h₁ - h₂) - 7| ≤ 2) ∧ (43:ℝ) - 34 = 9 ∧ (41:ℝ) - 36 = 5 := by
  refine ⟨by norm_num, by norm_num, by norm_num [abs_lt], by norm_num [abs_lt], by norm_num [abs_lt],
    fun h₁ h₂ h1 h2 => ?_, by norm_num, by norm_num⟩
  have := napaka_razlike h₁ 42 h₂ 35 1 1 h1 h2
  norm_num at this ⊢; linarith

example := p2.2.2.2.2.2.1 43 34 (by norm_num) (by norm_num)

/-- Pogoste napake 1: (42 ± 1) − (35 ± 1) ni 7 ± 0: razlika je lahko 9 ali 5.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#napaka-odstej
besedilo: »Napačno, ker se lahko prva meritev zmoti navzgor, druga navzdol.« -/
theorem napaka_odstej : (43:ℝ) - 34 ≠ 7 ∧ (41:ℝ) - 36 ≠ 7 := by norm_num

/-- Formule v Primeru 3: v = s/t; največja relativna napaka je (δs + δt)/(1 − δt), kar je od δs + δt večje le za delež
δt; absolutna napaka vsake možne hitrosti je njena relativna napaka krat v.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#formule-p3
besedilo: »$v = \dfrac{s}{t}$, $\quad \delta v \approx \delta s + \delta t$, $\quad \Delta v \approx \delta v \cdot v$« -/
theorem formule_p3 (s t Ds Dt : ℝ) (hs : 0 < s) (ht : 0 < t) (hDs : 0 ≤ Ds) (hDt : 0 ≤ Dt) (h : Dt < t) :
    (∀ v, v = s / t ↔ s = v * t) ∧
    IsGreatest (RelNapake (· / ·) s Ds t Dt) ((delez Ds s + delez Dt t) / (1 - delez Dt t)) ∧
    delez Ds s + delez Dt t = (1 - delez Dt t) * ((delez Ds s + delez Dt t) / (1 - delez Dt t)) ∧
    ∀ w, |w - s / t| = |w - s / t| / |s / t| * (s / t) := by
  have h1 : delez Dt t < 1 := by rw [delez, abs_of_pos ht]; exact (div_lt_one ht).mpr h
  have hq := div_pos hs ht
  refine ⟨fun v => by rw [eq_div_iff ht.ne', eq_comm], najv_rel_kolicnik hs ht hDs hDt h, ?_, fun w => ?_⟩
  · rw [mul_div_cancel₀ _ (by linarith)]
  · rw [abs_of_pos hq, div_mul_cancel₀ _ hq.ne']

example := formule_p3 50 40 0.5 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, 1. korak: hitrost, s katero list v 40 s preplava 50 m, je 50/40 = 1,25.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#p3-hitrost
besedilo: »$v = \dfrac{50}{40} = 1{,}25\,\mathrm{m/s}$.« -/
theorem p3_hitrost : (50 : ℝ) / 40 = 1.25 ∧ ∀ v : ℝ, v * 40 = 50 ↔ v = 1.25 := by
  refine ⟨by norm_num, fun v => ⟨fun h => by norm_num; linarith, fun h => by rw [h]; norm_num⟩⟩

/-- Primer 3, 2. korak: δs = 0,5/50 = 0,01 = 1 %, δt = 1/40 = 0,025 = 2,5 %.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#p3-delez
besedilo: »$\delta s = \dfrac{0{,}5}{50} = 0{,}01 = 1\,\%$ in $\delta t = \dfrac{1}{40} = 0{,}025 = 2{,}5\,\%$.« -/
theorem p3_delez : delez 0.5 50 = 0.5 / 50 ∧ (0.5 : ℝ) / 50 = 0.01 ∧ (0.01 : ℝ) * 100 = 1 ∧ delez 1 40 = 1 / 40 ∧
    (1 : ℝ) / 40 = 0.025 ∧ (0.025 : ℝ) * 100 = 2.5 := by
  norm_num [delez]

/-- Primer 3, 3. korak: ocena δv je 0,01 + 0,025 = 0,035 = 3,5 %; največja možna relativna napaka hitrosti je
0,035/0,975 in se od ocene razlikuje za manj kot 0,001.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#p3-vsota
besedilo: »Količnik: relativni napaki seštejemo, $\delta v \approx 1\,\% + 2{,}5\,\% = 3{,}5\,\%$.« -/
theorem p3_vsota : delez 0.5 50 + delez 1 40 = 0.035 ∧ (1 : ℝ) + 2.5 = 3.5 ∧
    IsGreatest (RelNapake (· / ·) 50 0.5 40 1) (0.035 / 0.975) ∧ |(0.035 : ℝ) / 0.975 - 0.035| < 0.001 := by
  refine ⟨by norm_num [delez], by norm_num, ?_, by norm_num [abs_lt]⟩
  have := najv_rel_kolicnik (a := 50) (b := 40) (Da := 0.5) (Db := 1) (by norm_num) (by norm_num) (by norm_num)
    (by norm_num) (by norm_num)
  norm_num [delez] at this ⊢; exact this

/-- Primer 3 b), 5. korak: ocena δs + δt ≤ 2 % z δs = 1 % velja natanko pri δt ≤ 1 %.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#p3-ostane
besedilo: »b) Pot ostane enaka, $\delta s = 1\,\%$, zato za čas ostane največ $2\,\% - 1\,\% = 1\,\%$.« -/
theorem p3_ostane (dt : ℝ) : (delez 0.5 50 + dt ≤ 0.02 ↔ dt ≤ 0.02 - 0.01) ∧ (0.02 : ℝ) - 0.01 = 0.01 := by
  have : delez 0.5 50 = 0.01 := by norm_num [delez]
  rw [this]
  exact ⟨⟨fun h => by linarith, fun h => by linarith⟩, by norm_num⟩

/-- Primer 3 b), 6. korak: relativna napaka časa Δt/40 je največ 0,01 natanko pri Δt ≤ 0,01·40 = 0,4; to je tudi natanko
pogoj, da je ocena δv ≤ 2 %.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#p3-dovoljena
besedilo: »$\Delta t \le 0{,}01 \cdot 40 = 0{,}4\,\mathrm{s}$.« -/
theorem p3_dovoljena (Dt : ℝ) : (delez Dt 40 ≤ 0.01 ↔ Dt ≤ 0.01 * 40) ∧ (0.01 : ℝ) * 40 = 0.4 ∧
    (delez 0.5 50 + delez Dt 40 ≤ 0.02 ↔ Dt ≤ 0.4) := by
  have h1 : delez 0.5 50 = 0.01 := by norm_num [delez]
  have h2 : delez Dt 40 = Dt / 40 := by norm_num [delez]
  rw [h1, h2]
  refine ⟨div_le_iff₀ (by norm_num), by norm_num, ?_⟩
  constructor <;> intro h <;> norm_num at h ⊢ <;> linarith

/-- Primer 3, RACUN: v = 50/40 = 1,25 m/s; δs = 0,5/50 = 0,01, δt = 1/40 = 0,025; δv ≈ 0,035;
Δv ≈ 0,035·1,25 ≈ 0,044 ≈ 0,04; b) 0,02 − 0,01 = 0,01, Δt ≤ 0,01·40 = 0,4 s.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#p3
besedilo: »Odgovor: potok teče s hitrostjo približno $(1{,}25 \pm 0{,}04)\,\mathrm{m/s}$. Večji del napake prinese čas; za $2\,\%$ bi morala čas izmeriti na $0{,}4\,\mathrm{s}$ natančno.« -/
theorem p3 : (50:ℝ) / 40 = 1.25 ∧ (0.5:ℝ) / 50 = 0.01 ∧ (1:ℝ) / 40 = 0.025 ∧ (0.01:ℝ) + 0.025 = 0.035 ∧
    |(0.035:ℝ) * 1.25 - 0.044| < 0.0005 ∧ |(0.035:ℝ) * 1.25 - 0.04| < 0.005 ∧ (0.02:ℝ) - 0.01 = 0.01 ∧
    (0.01:ℝ) * 40 = 0.4 := by
  norm_num [abs_lt]

/-- Primer 3 (natančna meja, račun): (1 + δs)/(1 − δt) − 1 = (δs + δt)/(1 − δt) = 0,035/0,975 ≈ 3,6 %
(približno pravilo da 3,5 %); to mejo doseže s = 50,5, t = 39 (meja za vse s, t je `p3_meja`).
pomozno – Primer 3 navaja le oceno δv ≈ 3,5 %; natančne meje 3,6 % lekcija ne navede -/
theorem p3_natancno : ((1 + 0.01) / (1 - 0.025) - 1 : ℝ) = (0.01 + 0.025) / (1 - 0.025) ∧
    |((0.01:ℝ) + 0.025) / (1 - 0.025) * 100 - 3.6| < 0.05 ∧ (50.5:ℝ) / 39 / 1.25 = (1 + 0.01) / (1 - 0.025) := by
  norm_num [abs_lt]

/-- Primer 3 (natančna meja za vse vrednosti): za s ∈ [49,5; 50,5] in t ∈ [39; 41] je relativna napaka
hitrosti s/t glede na 1,25 največ (0,01 + 0,025)/(1 − 0,025).
pomozno – Primer 3 navaja le oceno δv ≈ 3,5 %; natančne meje (δs + δt)/(1 − δt) za vse s, t lekcija ne navede -/
theorem p3_meja (s t : ℝ) (hs : s ∈ Set.Icc (49.5:ℝ) 50.5) (ht : t ∈ Set.Icc (39:ℝ) 41) :
    |s / t - 1.25| / 1.25 ≤ ((0.01:ℝ) + 0.025) / (1 - 0.025) := by
  have h := napaka_kolicnika_meja 50 40 s t 0.01 0.025 (by norm_num) (by norm_num) (by norm_num)
    (by norm_num) (by norm_num) (by rw [abs_le]; constructor <;> linarith [hs.1, hs.2])
    (by rw [abs_le]; constructor <;> linarith [ht.1, ht.2])
  norm_num at h ⊢
  exact h

/-- Predpostavki `p3_meja` se dasta izpolniti (s = 50, t = 40). -/
example : (50:ℝ) ∈ Set.Icc (49.5:ℝ) 50.5 ∧ (40:ℝ) ∈ Set.Icc (39:ℝ) 41 := by norm_num

/-- Formule v Primeru 4: ploščina je a·b, največja možna absolutna napaka je S·(δa + δb) + Δa·Δb, ocena δS·S izpusti le
Δa·Δb; enako največja relativna napaka preseže δa + δb le za δa·δb.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#formule-p4
besedilo: »$S = a \cdot b$, $\quad \delta S \approx \delta a + \delta b$, $\quad \Delta S \approx \delta S \cdot S$« -/
theorem formule_p4 (a b Da Db : ℝ) (ha : 0 < a) (hb : 0 < b) (hA : 0 ≤ Da) (hB : 0 ≤ Db) :
    pl (prav 0 a 0 b) = a * b ∧
    IsGreatest (RelNapake (· * ·) a Da b Db) (delez Da a + delez Db b + delez Da a * delez Db b) ∧
    IsGreatest (Napake (· * ·) a Da b Db) ((delez Da a + delez Db b) * (a * b) + Da * Db) := by
  refine ⟨by rw [pl_prav ha.le hb.le]; ring, najv_rel_produkt ha hb hA hB, ?_⟩
  have e : (delez Da a + delez Db b) * (a * b) + Da * Db = b * Da + a * Db + Da * Db := by
    rw [delez, delez, abs_of_pos ha, abs_of_pos hb]; field_simp
  rw [e]; exact najv_produkt ha hb hA hB

example := formule_p4 120 80 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 4, 1. korak: ploščina pravokotnika 120 × 80 je 9600.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#p4-ploscina
besedilo: »$S = 120 \cdot 80 = 9600\,\mathrm{m^2}$.« -/
theorem p4_ploscina : pl (prav 0 120 0 80) = 120 * 80 ∧ (120 : ℝ) * 80 = 9600 := by
  rw [pl_prav (by norm_num) (by norm_num)]; norm_num

/-- Pomožno: največja možna relativna napaka |x − x̄|/x̄ meritve x̄ ± Δ (x̄ > 0) je Δ/x̄.
pomozno – orodje za `p4_delez` -/
theorem najv_rel {xb D : ℝ} (hx : 0 < xb) (hD : 0 ≤ D) :
    IsGreatest {e | ∃ x ∈ Mer xb D, e = |x - xb| / xb} (delez D xb) := by
  constructor
  · exact ⟨xb + D, ⟨by linarith, le_rfl⟩, by rw [add_sub_cancel_left, abs_of_nonneg hD, delez, abs_of_pos hx]⟩
  · rintro e ⟨x, hx', rfl⟩
    rw [delez, abs_of_pos hx]
    exact div_le_div_of_nonneg_right (mem_Mer.mp hx') hx.le

/-- Predpostavki `najv_rel` se dasta izpolniti. -/
example := najv_rel (xb := 120) (D := 1) (by norm_num) (by norm_num)

/-- Primer 4, 2. korak: relativni napaki stranic 120 ± 1 in 80 ± 1 sta 1/120 in 1/80; to sta največji možni relativni
napaki meritev.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#p4-delez
besedilo: »$\delta a = \dfrac{1}{120}$ in $\delta b = \dfrac{1}{80}$.« -/
theorem p4_delez : (delez 1 120 = 1 / 120 ∧ IsGreatest {e | ∃ x ∈ Mer 120 1, e = |x - 120| / 120} (1 / 120)) ∧
    (delez 1 80 = 1 / 80 ∧ IsGreatest {e | ∃ x ∈ Mer 80 1, e = |x - 80| / 80} (1 / 80)) := by
  have h1 : delez 1 120 = 1 / 120 := by norm_num [delez]
  have h2 : delez 1 80 = 1 / 80 := by norm_num [delez]
  exact ⟨⟨h1, h1 ▸ najv_rel (by norm_num) (by norm_num)⟩, ⟨h2, h2 ▸ najv_rel (by norm_num) (by norm_num)⟩⟩

example := And.intro (p4_delez.1.2.2 ⟨121, by norm_num [Mer], rfl⟩) (p4_delez.2.2.2 ⟨79, by norm_num [Mer], rfl⟩)

/-- Primer 4, Premisli, RACUN: S = 120·80 = 9600 m²; δS ≈ 1/120 + 1/80 ≈ 0,021 = 2,1 %; ΔS ≈ 9600·(1/120 + 1/80)
= 200 m²; natančni meji 119·79 = 9401 in 121·81 = 9801 (oddaljeni 199 in 201 od 9600).
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#p4
besedilo: »$\delta S \approx \dfrac{1}{120} + \dfrac{1}{80} \approx 0{,}021 = 2{,}1\,\%$ in $\Delta S \approx 9600 \cdot \left(\dfrac{1}{120} + \dfrac{1}{80}\right) = 200\,\mathrm{m^2}$. Ploščina je $(9600 \pm 200)\,\mathrm{m^2}$. Natančne meje so $119 \cdot 79 = 9401$ in $121 \cdot 81 = 9801$« -/
theorem p4 : (120:ℝ) * 80 = 9600 ∧ |(1:ℝ) / 120 + 1 / 80 - 0.021| < 0.0005 ∧
    |((1:ℝ) / 120 + 1 / 80) * 100 - 2.1| < 0.05 ∧ (9600:ℝ) * (1 / 120 + 1 / 80) = 200 ∧
    (119:ℝ) * 79 = 9401 ∧ (121:ℝ) * 81 = 9801 ∧ (9600:ℝ) - 9401 = 199 ∧ (9801:ℝ) - 9600 = 201 := by
  norm_num [abs_lt]

/-- Pogoste napake 2: absolutni napaki stranic travnika 0,5 + 0,5 = 1 nista napaka ploščine (ta je do 32,75 m²).
pomozno – izrek le 0,5 + 0,5 = 1 < 1032,75 − 1000; pravila o enotah in množenju napake z drugo stranico ne dokaže -/
theorem napaka_produkt_abs : (0.5:ℝ) + 0.5 = 1 ∧ (1:ℝ) < 1032.75 - 1000 := by norm_num

/-- Pogoste napake 2: napaka Δa stranice a spremeni ploščino za Δa·b, napaka Δb za a·Δb; S·(δa + δb) je vsota obeh. Pri
travniku je to 32,5 (največja možna napaka 32,75), ne 0,5 + 0,5 = 1.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#napaka-z-drugo-stranico
besedilo: »napaka stranice se pomnoži z drugo stranico. Popravek: seštej relativni napaki, nato pomnoži s $S$.« -/
theorem napaka_z_drugo_stranico (a b Da Db : ℝ) (ha : 0 < a) (hb : 0 < b) :
    (a + Da) * b - a * b = Da * b ∧ a * (b + Db) - a * b = a * Db ∧
    (delez Da a + delez Db b) * (a * b) = Da * b + a * Db ∧
    (delez 0.5 40 + delez 0.5 25) * (40 * 25) = 32.5 ∧ ¬ IsGreatest (Napake (· * ·) 40 0.5 25 0.5) (0.5 + 0.5) := by
  refine ⟨by ring, by ring, ?_, by norm_num [delez], fun h => ?_⟩
  · rw [delez, delez, abs_of_pos ha, abs_of_pos hb]; field_simp
  · have := h.unique travnik_natancno.2.2.2.2
    norm_num at this

example := napaka_z_drugo_stranico 40 25 0.5 0.5 (by norm_num) (by norm_num)

/-- Pogoste napake 3: pri vsoti (12 ± 1) + (8 ± 1) je relativna napaka 2/20 = 10 %, ne 1/12 + 1/8 ≈ 21 %.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#napaka-vsota-rel
besedilo: »Pri $(12 \pm 1) + (8 \pm 1)$ dobiš $\dfrac{1}{12} + \dfrac{1}{8} \approx 21\,\%$ namesto pravih $\dfrac{2}{20} = 10\,\%$.« -/
theorem napaka_vsota_rel : (2:ℝ) / 20 * 100 = 10 ∧ |((1:ℝ) / 12 + 1 / 8) * 100 - 21| < 0.5 := by
  norm_num [abs_lt]

/-! ## Za maturo -/

/-- Naloga 1, RACUN: 2/3 ≈ 0,67; Δx = |67/100 − 2/3| = |(201 − 200)/300| = 1/300; δx = (1/300) : (2/3) =
1/300 · 3/2 = 1/200 = 0,005 = 0,5 %.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#m1
besedilo: »Odgovor: $\dfrac{2}{3} \approx 0{,}67$, absolutna napaka je $\dfrac{1}{300}$, relativna napaka $0{,}5\,\%$.« -/
theorem m1 : zaokrozi (2 / 3) 2 = 0.67 ∧ |(0.67:ℝ) - 2 / 3| = |(67:ℝ) / 100 - 2 / 3| ∧
    |(67:ℝ) / 100 - 2 / 3| = |((201:ℝ) - 200) / 300| ∧ |((201:ℝ) - 200) / 300| = 1 / 300 ∧
    ((1:ℝ) / 300) / (2 / 3) = 1 / 300 * (3 / 2) ∧ (1:ℝ) / 300 * (3 / 2) = 1 / 200 ∧ (1:ℝ) / 200 = 0.005 ∧
    (1:ℝ) / 200 * 100 = 0.5 := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num [abs_of_pos], by norm_num, by norm_num, by norm_num,
    by norm_num⟩
  rw [zaokrozi_eq _ _ 67 (by norm_num) (by norm_num)]; norm_num

/-- Naloga 1, 1. korak: 2/3 = 0,666…, na dve decimalki 0,67.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#m1-priblizek
besedilo: »$\dfrac{2}{3} = 0{,}666\ldots$; prva odvržena števka je $6$, zato je približek $\bar{x} = 0{,}67$.« -/
theorem m1_priblizek : (0.666 ≤ (2 : ℝ) / 3 ∧ (2 : ℝ) / 3 < 0.667) ∧ ⌊(2 : ℚ) / 3 * 1000⌋ % 10 = 6 ∧
    zaokrozi (2 / 3) 2 = 0.67 := by
  refine ⟨by norm_num, ?_, m1.1⟩
  norm_num

/-- Naloga 1, 2. korak: absolutna napaka približka 0,67 je |67/100 − 2/3| = |(201 − 200)/300| = 1/300.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#m1-absolutna
besedilo: »$\Delta x = \left|0{,}67 - \dfrac{2}{3}\right| = \left|\dfrac{67}{100} - \dfrac{2}{3}\right| = \left|\dfrac{201 - 200}{300}\right| = \dfrac{1}{300}$.« -/
theorem m1_absolutna : |zaokrozi (2 / 3) 2 - 2 / 3| = |(0.67 : ℝ) - 2 / 3| ∧
    |(0.67 : ℝ) - 2 / 3| = |(67 : ℝ) / 100 - 2 / 3| ∧ |(67 : ℝ) / 100 - 2 / 3| = |((201 : ℝ) - 200) / 300| ∧
    |((201 : ℝ) - 200) / 300| = 1 / 300 :=
  ⟨by rw [m1.1], m1.2.1, m1.2.2.1, m1.2.2.2.1⟩

/-- Naloga 1, 3. korak: δx = |x̄ − x|/|x| = (1/300) : (2/3) = 1/300 · 3/2 = 1/200 = 0,005 = 0,5 %.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#m1-relativna
besedilo: »$\delta x = \dfrac{\Delta x}{|x|} = \dfrac{1}{300} : \dfrac{2}{3} = \dfrac{1}{300} \cdot \dfrac{3}{2} = \dfrac{1}{200} = 0{,}005 = 0{,}5\,\%$.« -/
theorem m1_relativna : |zaokrozi (2 / 3) 2 - 2 / 3| / |(2 : ℝ) / 3| = 1 / 300 / (2 / 3) ∧
    (1 : ℝ) / 300 / (2 / 3) = 1 / 300 * (3 / 2) ∧ (1 : ℝ) / 300 * (3 / 2) = 1 / 200 ∧ (1 : ℝ) / 200 = 0.005 ∧
    (0.005 : ℝ) * 100 = 0.5 := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num, by norm_num⟩
  rw [m1_absolutna.1, m1.2.1, m1.2.2.1, m1.2.2.2.1, abs_of_pos (by norm_num : (0 : ℝ) < 2 / 3)]

/-- Obseg pravokotnika: vsota štirih stranic. -/
def obseg (a b : ℝ) : ℝ := a + a + b + b

/-- Naloga 2 a): obseg je 2a + 2b, pri a = 2,40 in b = 0,85 je 6,50.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#m2-obseg
besedilo: »a) $o = 2a + 2b = 2 \cdot 2{,}40 + 2 \cdot 0{,}85 = 6{,}50\,\mathrm{m}$.« -/
theorem m2_obseg : (∀ a b, obseg a b = 2 * a + 2 * b) ∧ obseg 2.40 0.85 = 2 * 2.40 + 2 * 0.85 ∧
    (2 : ℝ) * 2.40 + 2 * 0.85 = 6.50 := by
  refine ⟨fun a b => by unfold obseg; ring, by norm_num [obseg], by norm_num⟩

/-- Naloga 2 a), RACUN: o = 2·2,40 + 2·0,85 = 6,50 m; Δo = 0,01·4 = 0,04 m (obseg kot vsota a + a + b + b).
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#m2-a
besedilo: »zato se absolutne napake seštejejo: $\Delta o = 0{,}01 \cdot 4 = 0{,}04\,\mathrm{m}$. Torej $o = (6{,}50 \pm 0{,}04)\,\mathrm{m}$.« -/
theorem m2_a : (2:ℝ) * 2.40 + 2 * 0.85 = 6.50 ∧ (0.01:ℝ) * 4 = 0.04 ∧
    ∀ a b : ℝ, |a - 2.40| ≤ 0.01 → |b - 0.85| ≤ 0.01 → |(2 * a + 2 * b) - 6.50| ≤ 0.04 := by
  refine ⟨by norm_num, by norm_num, fun a b ha hb => ?_⟩
  rw [abs_le] at *; constructor <;> linarith

example := m2_a.2.2 2.41 0.84 (by norm_num [abs_le]) (by norm_num [abs_le])

/-- Naloga 2 b), 3. korak: ploščina plošče 2,40 × 0,85 je 2,04.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#m2-ploscina
besedilo: »b) $S = 2{,}40 \cdot 0{,}85 = 2{,}04\,\mathrm{m^2}$.« -/
theorem m2_ploscina : pl (prav 0 2.40 0 0.85) = 2.40 * 0.85 ∧ (2.40 : ℝ) * 0.85 = 2.04 := by
  rw [pl_prav (by norm_num) (by norm_num)]; norm_num

/-- Naloga 2 b), 4. korak: δa ≈ 0,004167, δb ≈ 0,011765, δS ≈ δa + δb ≈ 0,015931 ≈ 1,59 %; največja možna relativna napaka
ploščine je δa + δb + δa·δb in se od vsote razlikuje za manj kot 0,00005.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#m2-delez
besedilo: »b) $\delta a = \dfrac{0{,}01}{2{,}40} \approx 0{,}004167$ in $\delta b = \dfrac{0{,}01}{0{,}85} \approx 0{,}011765$. Pri produktu se relativni napaki seštejeta: $\delta S \approx 0{,}015931 \approx 1{,}59\,\%$.« -/
theorem m2_delez : |delez 0.01 2.40 - 0.004167| < 0.0000005 ∧ |delez 0.01 0.85 - 0.011765| < 0.0000005 ∧
    |delez 0.01 2.40 + delez 0.01 0.85 - 0.015931| < 0.0000005 ∧
    |(delez 0.01 2.40 + delez 0.01 0.85) * 100 - 1.59| < 0.005 ∧
    IsGreatest (RelNapake (· * ·) 2.40 0.01 0.85 0.01)
      (delez 0.01 2.40 + delez 0.01 0.85 + delez 0.01 2.40 * delez 0.01 0.85) ∧
    delez 0.01 2.40 * delez 0.01 0.85 < 0.00005 := by
  refine ⟨?_, ?_, ?_, ?_, najv_rel_produkt (by norm_num) (by norm_num) (by norm_num) (by norm_num), ?_⟩ <;>
  norm_num [delez, abs_lt]

/-- Naloga 2 b), RACUN: S = 2,40·0,85 = 2,04 m²; δa = 0,01/2,40 ≈ 0,004167, δb = 0,01/0,85 ≈ 0,011765,
δS ≈ 0,015931 ≈ 1,59 %, ΔS ≈ 0,015931·2,04 ≈ 0,0325 ≈ 0,03 m².
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#m2-b
besedilo: »$S = 2{,}04\,\mathrm{m^2}$, $\delta S \approx 1{,}59\,\%$, $\Delta S \approx 0{,}03\,\mathrm{m^2}$« -/
theorem m2_b : (2.40:ℝ) * 0.85 = 2.04 ∧ |(0.01:ℝ) / 2.40 - 0.004167| < 0.0000005 ∧
    |(0.01:ℝ) / 0.85 - 0.011765| < 0.0000005 ∧ |(0.01:ℝ) / 2.40 + 0.01 / 0.85 - 0.015931| < 0.0000005 ∧
    |((0.01:ℝ) / 2.40 + 0.01 / 0.85) * 100 - 1.59| < 0.005 ∧
    |((0.01:ℝ) / 2.40 + 0.01 / 0.85) * 2.04 - 0.0325| < 0.00005 ∧
    |((0.01:ℝ) / 2.40 + 0.01 / 0.85) * 2.04 - 0.03| < 0.005 := by
  norm_num [abs_lt]

/-- Naloga 2 c), 6. korak: q = 30,6/2,04 = 15 je edino število z m = q·S.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#m2-gostota
besedilo: »c) $q = \dfrac{30{,}6}{2{,}04} = 15\,\mathrm{kg/m^2}$.« -/
theorem m2_gostota : (30.6 : ℝ) / 2.04 = 15 ∧ ∀ q : ℝ, q * 2.04 = 30.6 ↔ q = 15 := by
  refine ⟨by norm_num, fun q => ⟨fun h => ?_, fun h => by rw [h]; norm_num⟩⟩
  norm_num at h; linarith

/-- Naloga 2 c), 7. korak: δm ≈ 0,006536, δm + δS ≈ 0,006536 + 0,015931 = 0,022467 ≈ 2,25 %, z δS = δa + δb.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#m2-delez-q
besedilo: »c) $\delta m = \dfrac{0{,}2}{30{,}6} \approx 0{,}006536$. Pri količniku se relativni napaki seštejeta: $\delta q \approx \delta m + \delta S \approx 0{,}006536 + 0{,}015931 = 0{,}022467 \approx 2{,}25\,\%$.« -/
theorem m2_delez_q : |delez 0.2 30.6 - 0.006536| < 0.0000005 ∧ (0.006536 : ℝ) + 0.015931 = 0.022467 ∧
    |delez 0.2 30.6 + (delez 0.01 2.40 + delez 0.01 0.85) - 0.022467| < 0.0000005 ∧
    |(delez 0.2 30.6 + (delez 0.01 2.40 + delez 0.01 0.85)) * 100 - 2.25| < 0.005 := by
  norm_num [delez, abs_lt]

/-- Naloga 2 c), RACUN: q = 30,6/2,04 = 15 kg/m²; δm = 0,2/30,6 ≈ 0,006536; δq ≈ 0,006536 + 0,015931 = 0,022467
≈ 2,25 %; Δq ≈ 0,022467·15 ≈ 0,337 ≈ 0,34 kg/m².
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#m2-c
besedilo: »$q = 15\,\mathrm{kg/m^2}$, $\delta q \approx 2{,}25\,\%$, $\Delta q \approx 0{,}34\,\mathrm{kg/m^2}$« -/
theorem m2_c : (30.6:ℝ) / 2.04 = 15 ∧ |(0.2:ℝ) / 30.6 - 0.006536| < 0.0000005 ∧ (0.006536:ℝ) + 0.015931 = 0.022467 ∧
    |(0.2:ℝ) / 30.6 + 0.01 / 2.40 + 0.01 / 0.85 - 0.022467| < 0.0000005 ∧
    |((0.2:ℝ) / 30.6 + 0.01 / 2.40 + 0.01 / 0.85) * 100 - 2.25| < 0.005 ∧
    |((0.2:ℝ) / 30.6 + 0.01 / 2.40 + 0.01 / 0.85) * 15 - 0.337| < 0.0005 ∧
    |((0.2:ℝ) / 30.6 + 0.01 / 2.40 + 0.01 / 0.85) * 15 - 0.34| < 0.005 := by
  norm_num [abs_lt]

/-! ## Preveri se -/

/-- Preveri se 1: interval [12,2; 12,6] ima središče 12,4, do obeh krajišč je 0,2, zato je to zapis 12,4 ± 0,2.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#preveri-1
besedilo: »Interval $[12{,}2;\ 12{,}6]$ ima središče $12{,}4$, do vsakega krajišča je $0{,}2\,\mathrm{cm}$: $\ell = (12{,}4 \pm 0{,}2)\,\mathrm{cm}$.« -/
theorem preveri_1 : midpoint ℝ (12.2 : ℝ) 12.6 = 12.4 ∧ dist (12.4 : ℝ) 12.2 = 0.2 ∧ dist (12.4 : ℝ) 12.6 = 0.2 ∧
    Set.Icc (12.2 : ℝ) 12.6 = Mer 12.4 0.2 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [midpoint_eq_smul_add]; norm_num
  · rw [Real.dist_eq]; norm_num [abs_of_pos]
  · rw [Real.dist_eq]; norm_num [abs_of_neg]
  · rw [Mer]; norm_num

/-- Preveri se 3: (17 ± 1) + (8 ± 1) = (25 ± 2) mm, relativna napaka 2/25 = 8/100 = 8 % (ne 1/17 + 1/8 ≈ 18 %,
ne 1/25 = 4 %).
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#preveri-3
besedilo: »Vsota je $(25 \pm 2)\,\mathrm{mm}$, relativna napaka $\dfrac{2}{25} = \dfrac{8}{100} = 8\,\%$.« -/
theorem preveri_3 : (17:ℝ) + 8 = 25 ∧ (2:ℝ) / 25 = 8 / 100 ∧ (2:ℝ) / 25 * 100 = 8 ∧
    |((1:ℝ) / 17 + 1 / 8) * 100 - 18| < 0.5 ∧ (1:ℝ) / 25 * 100 = 4 := by
  norm_num [abs_lt]

/-- Preveri se 4: pri kvadratu je relativna napaka ploščine (1 + δa)² − 1 = 2δa + δa² ≈ 2δa; iz 4 % dobimo
δa ≈ 2 % (natančno √1,04 − 1 ≈ 1,98 %, v toleranci 0,1).
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#preveri-4
besedilo: »$\delta S \approx \delta a + \delta a = 2\,\delta a = 4\,\%$, zato $\delta a \approx 2\,\%$.« -/
theorem preveri_4 (da : ℝ) : (1 + da) ^ 2 - 1 = 2 * da + da ^ 2 ∧ (2 * da = 0.04 ↔ da = 0.02) ∧
    |(√1.04 - 1) * 100 - 2| < 0.1 := by
  have h1 : (1.0198:ℝ) < √1.04 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have h2 : √1.04 < (1.0199:ℝ) := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  refine ⟨by ring, ⟨fun h => by linarith, fun h => by subst h; norm_num⟩, ?_⟩
  rw [abs_sub_lt_iff]; constructor <;> linarith

/-- Preveri se 5: 12,8 − 12,3 = 0,5 °C, Δ = 0,1 + 0,1 = 0,2 °C, relativno 0,2/0,5 = 40 %.
trditev: MAT-SS-1/priblizki-ter-absolutna-in-relativna-napaka#preveri-5
besedilo: »$\Delta = 0{,}1 + 0{,}1 = 0{,}2\,^\circ\mathrm{C}$ in $\dfrac{0{,}2}{0{,}5} = 40\,\%$.« -/
theorem preveri_5 : (12.8:ℝ) - 12.3 = 0.5 ∧ (0.1:ℝ) + 0.1 = 0.2 ∧ (0.2:ℝ) / 0.5 * 100 = 40 := by norm_num

end Evklid.Lekcije.MAT_SS_1.PriblizkiTerAbsolutnaInRelativnaNapaka
