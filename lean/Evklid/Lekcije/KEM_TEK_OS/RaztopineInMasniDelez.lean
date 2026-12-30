/-
vir: content/lessons/KEM-TEK-OS/raztopine-in-masni-delez.md
sha256: 6b5da2e3e61495cbfd64ced73dafa0a2d75ceed38b22d0142c55fc696df5c3d0
Model: mase so realna števila v gramih, masni deleži števila (5 % = 5/100). Masa raztopine je vsota mase topljenca in vode,
`delez t r = t / r` je masni delež, `zmes w₁ m₁ w₂ m₂` masni delež zmesi dveh raztopin (vsota topljencev, deljena z vsoto mas).
Pri redčenju in izparevanju vode je masa topljenca ista pred spremembo in po njej (predpostavka iz lekcije). Molski masi galice
in brezvodne soli sta vsoti zaokroženih relativnih atomskih mas iz lekcije (Cu 64, S 32, O 16, H 1).
Ni v Leanu: da je masa raztopine vsota mas sestavin (zakon, tu predpostavka), občutek sladkosti, imena topljenec/topilo, risba
križa, simulacija, zgodbi o postaji in kuharici, približek 3,5 % za morsko vodo (merjen podatek), navodila za tabelo.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_TEK_OS.RaztopineInMasniDelez

/-- Masni delež topljenca: masa topljenca `t`, deljena z maso raztopine `r`. -/
noncomputable def delez (t r : ℝ) : ℝ := t / r

/-- Masni delež zmesi `m₁` gramov raztopine z deležem `w₁` in `m₂` gramov raztopine z deležem `w₂`. -/
noncomputable def zmes (w₁ m₁ w₂ m₂ : ℝ) : ℝ := delez (w₁ * m₁ + w₂ * m₂) (m₁ + m₂)

/-- Kemijski elementi, ki nastopajo v lekciji. -/
inductive El
  | H | O | S | Cu

/-- Formula snovi: koliko atomov vsakega elementa je v enem delcu (molekuli ali formulski enoti). -/
abbrev Snov := El → ℕ

/-- Vsi elementi lekcije. -/
def vsi : List El := [.H, .O, .S, .Cu]

/-- Relativne atomske mase, zaokrožene kot v lekciji. -/
def Ar : El → ℕ
  | .H => 1
  | .O => 16
  | .S => 32
  | .Cu => 64

/-- Molska masa (g/mol): vsota relativnih atomskih mas vseh atomov v formuli. -/
def M (f : Snov) : ℕ := (vsi.map fun e => Ar e * f e).sum

/-- Voda H₂O. -/
def H2O : Snov | .H => 2 | .O => 1 | _ => 0
/-- Bakrov(II) sulfat CuSO₄. -/
def CuSO4 : Snov | .Cu => 1 | .S => 1 | .O => 4 | _ => 0
/-- Modra galica CuSO₄ · 5 H₂O: enota soli in pet molekul vode. -/
def galica : Snov := fun e => CuSO4 e + 5 * H2O e

/-- Kozarca A (5 g sladkorja, 95 g vode) in B (10 g, 190 g) imata enak delež, C (10 g, 90 g) večjega.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#kozarci
besedilo: »Enako sladka sta A in B: v B je dvakrat več sladkorja, a tudi dvakrat več raztopine. Najslajši je C« -/
theorem kozarci : delez 5 (5 + 95) = delez 10 (10 + 190) ∧ delez 10 (10 + 190) < delez 10 (10 + 90) ∧
    (10 : ℝ) = 2 * 5 ∧ (10 + 190 : ℝ) = 2 * (5 + 95) := by
  norm_num [delez]

/-- Deleži sladkorja v kozarcih: A 5/100 in B 10/200 sta 0,05, C je 10/100 = 0,1.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#delezi-kozarcev
besedilo: »Sladkost torej ni odvisna od same mase sladkorja, ampak od tega, kolikšen del raztopine je sladkor. Pri A je to $\dfrac{5}{100}$, pri B $\dfrac{10}{200}$, oboje $0{,}05$. Pri C je $\dfrac{10}{100} = 0{,}1$.« -/
theorem delezi_kozarcev : delez 5 (5 + 95) = 5 / 100 ∧ delez 10 (10 + 190) = 10 / 200 ∧ (5 / 100 : ℝ) = 0.05 ∧
    (10 / 200 : ℝ) = 0.05 ∧ delez 10 (10 + 90) = 10 / 100 ∧ (10 / 100 : ℝ) = 0.1 := by
  norm_num [delez]

/-- Masni delež `w` topljenca v raztopini z maso `r > 0`: `w = t / r` natanko tedaj, ko je `t = w · r`.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#masni-delez
besedilo: »$$w = \frac{m_{\mathrm{t}}}{m_{\mathrm{r}}}$$« -/
theorem masni_delez (w t r : ℝ) (hr : 0 < r) : w = t / r ↔ t = w * r := by
  rw [eq_div_iff hr.ne', eq_comm]

example := masni_delez 0.05 5 100 (by norm_num)

/-- Raztopina A je 5-odstotna; delitev z maso vode (95 g) bi dala drugačno število.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#odstotki
besedilo: »Pogosto ga zapišemo v odstotkih: $0{,}05 = 5\,\%$. Raztopina A je torej $5$-odstotna. V imenovalcu je vedno masa **raztopine**, ne masa vode.« -/
theorem odstotki : (0.05 : ℝ) = 5 / 100 ∧ delez 5 (5 + 95) = 5 / 100 ∧ delez 5 (5 + 95) ≠ 5 / 95 := by
  norm_num [delez]

/-- Redčenje kozarca A: sladkorja ostane 5 g, raztopine je 200 g, delež pade na 0,025.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#redcenje-kozarca
besedilo: »Kozarcu A dolijemo $100\,\mathrm{g}$ vode. Sladkorja ostane $5\,\mathrm{g}$, raztopine je zdaj $200\,\mathrm{g}$, zato je $w = \dfrac{5}{200} = 0{,}025$« -/
theorem redcenje_kozarca (v r w : ℝ) (hv : v = 95 + 100) (hr : r = 5 + v) (hw : w = delez 5 r) :
    r = 200 ∧ w = 5 / 200 ∧ w = 0.025 := by
  subst hv; subst hr; subst hw; norm_num [delez]

example := redcenje_kozarca 195 200 0.025 (by norm_num) (by norm_num) (by norm_num [delez])

/-- Redčenje ali izparevanje: ista masa topljenca `t` v raztopinah z masama `m₁` in `m₂` da `w₁ m₁ = w₂ m₂`.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#redcenje
besedilo: »$$w_1 \cdot m_1 = w_2 \cdot m_2$$« -/
theorem redcenje (t m₁ m₂ w₁ w₂ : ℝ) (h₁ : 0 < m₁) (h₂ : 0 < m₂) (hw₁ : w₁ = delez t m₁) (hw₂ : w₂ = delez t m₂) :
    w₁ * m₁ = w₂ * m₂ := by
  rw [← (masni_delez w₁ t m₁ h₁).1 hw₁, ← (masni_delez w₂ t m₂ h₂).1 hw₂]

example := redcenje 5 100 200 0.05 0.025 (by norm_num) (by norm_num) (by norm_num [delez]) (by norm_num [delez])

/-- Mešanje: masi topljenca in masi raztopin se seštejeta, zato je `w₁ m₁ + w₂ m₂ = w (m₁ + m₂)`.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#mesanje
besedilo: »$$w_1 m_1 + w_2 m_2 = w\,(m_1 + m_2)$$« -/
theorem mesanje (t₁ t₂ m₁ m₂ w₁ w₂ w : ℝ) (h₁ : 0 < m₁) (h₂ : 0 < m₂) (hw₁ : w₁ = delez t₁ m₁) (hw₂ : w₂ = delez t₂ m₂)
    (hw : w = delez (t₁ + t₂) (m₁ + m₂)) : w₁ * m₁ + w₂ * m₂ = w * (m₁ + m₂) := by
  rw [← (masni_delez w₁ t₁ m₁ h₁).1 hw₁, ← (masni_delez w₂ t₂ m₂ h₂).1 hw₂,
    ← (masni_delez w (t₁ + t₂) (m₁ + m₂) (by positivity)).1 hw]

example := mesanje 10 30 100 100 0.1 0.3 0.2 (by norm_num) (by norm_num) (by norm_num [delez]) (by norm_num [delez])
  (by norm_num [delez])

/-- Povprečje deležev je pravilen odgovor natanko tedaj, ko sta masi enaki (ali pa sta že deleža enaka).
pomozno -/
theorem povprecje (w₁ m₁ w₂ m₂ : ℝ) (h₁ : 0 < m₁) (h₂ : 0 < m₂) :
    zmes w₁ m₁ w₂ m₂ = (w₁ + w₂) / 2 ↔ m₁ = m₂ ∨ w₁ = w₂ := by
  have h : m₁ + m₂ ≠ 0 := by positivity
  rw [zmes, delez, div_eq_div_iff h two_ne_zero]
  constructor
  · intro h
    have : (m₁ - m₂) * (w₁ - w₂) = 0 := by linear_combination h
    rcases mul_eq_zero.1 this with h | h
    · exact Or.inl (by linarith)
    · exact Or.inr (by linarith)
  · rintro (rfl | rfl) <;> ring

/-- 100 g z 10 % in 100 g s 30 % da 40 g topljenca v 200 g, torej 20 %. Pri enakih masah je delež zmesi povprečje, pri
različnih masah (in različnih deležih) ni.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#mesanje-primer
besedilo: »Primer: $100\,\mathrm{g}$ raztopine z $10\,\%$ in $100\,\mathrm{g}$ raztopine s $30\,\%$ imata skupaj $10\,\mathrm{g} + 30\,\mathrm{g} = 40\,\mathrm{g}$ topljenca v $200\,\mathrm{g}$, torej $20\,\%$. Pri enakih masah dobimo povprečje. Pri različnih masah in različnih deležih ne.« -/
theorem mesanje_primer : (0.1 : ℝ) * 100 + 0.3 * 100 = 10 + 30 ∧ (10 + 30 : ℝ) = 40 ∧ (100 + 100 : ℝ) = 200 ∧
    zmes 0.1 100 0.3 100 = 20 / 100 ∧
    (∀ w₁ w₂ m : ℝ, 0 < m → zmes w₁ m w₂ m = (w₁ + w₂) / 2) ∧
    ∀ w₁ m₁ w₂ m₂ : ℝ, 0 < m₁ → 0 < m₂ → w₁ ≠ w₂ → m₁ ≠ m₂ → zmes w₁ m₁ w₂ m₂ ≠ (w₁ + w₂) / 2 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num [zmes, delez], fun w₁ w₂ m hm => ?_,
    fun w₁ m₁ w₂ m₂ h₁ h₂ hw hm h => ?_⟩
  · exact (povprecje w₁ m w₂ m hm hm).2 (Or.inl rfl)
  · rcases (povprecje w₁ m₁ w₂ m₂ h₁ h₂).1 h with h | h
    exacts [hm h, hw h]

example := mesanje_primer.2.2.2.2.2 0.1 100 0.3 300 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Odmika zmesi od obeh začetnih deležev.
pomozno -/
theorem odmika (w₁ m₁ w₂ m₂ : ℝ) (h₁ : 0 < m₁) (h₂ : 0 < m₂) :
    zmes w₁ m₁ w₂ m₂ - w₁ = m₂ / (m₁ + m₂) * (w₂ - w₁) ∧ w₂ - zmes w₁ m₁ w₂ m₂ = m₁ / (m₁ + m₂) * (w₂ - w₁) := by
  have h : m₁ + m₂ ≠ 0 := by positivity
  unfold zmes delez
  constructor <;> field_simp <;> ring

/-- Zmes 10-odstotne in 30-odstotne raztopine ima delež strogo med 10 % in 30 %, zato 35 % ni mogoče; bližje je tisti, ki
je je več, in z več 30-odstotne se delež poveča.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#med-deleza
besedilo: »Ne. Zmes ima vedno masni delež med obema začetnima, torej med $10\,\%$ in $30\,\%$. Bližje je tisti raztopini, ki je je več: z več $30$-odstotne se pomakne proti $30\,\%$.« -/
theorem med_deleza (m₁ m₂ : ℝ) (h₁ : 0 < m₁) (h₂ : 0 < m₂) :
    zmes 0.1 m₁ 0.3 m₂ ≠ 0.35 ∧ 0.1 < zmes 0.1 m₁ 0.3 m₂ ∧ zmes 0.1 m₁ 0.3 m₂ < 0.3 ∧
    (m₁ < m₂ → 0.3 - zmes 0.1 m₁ 0.3 m₂ < zmes 0.1 m₁ 0.3 m₂ - 0.1) ∧
    (m₂ < m₁ → zmes 0.1 m₁ 0.3 m₂ - 0.1 < 0.3 - zmes 0.1 m₁ 0.3 m₂) ∧
    ∀ m₃, m₂ < m₃ → zmes 0.1 m₁ 0.3 m₂ < zmes 0.1 m₁ 0.3 m₃ := by
  obtain ⟨a, b⟩ := odmika 0.1 m₁ 0.3 m₂ h₁ h₂
  have p₁ : 0 < m₁ / (m₁ + m₂) := by positivity
  have p₂ : 0 < m₂ / (m₁ + m₂) := by positivity
  have hs : 0 < m₁ + m₂ := by positivity
  refine ⟨by intro h; linarith, by linarith, by linarith, fun h => ?_, fun h => ?_, fun m₃ h => ?_⟩
  · have := (div_lt_div_iff_of_pos_right hs).2 h
    linarith
  · have := (div_lt_div_iff_of_pos_right hs).2 h
    linarith
  · have b' := (odmika 0.1 m₁ 0.3 m₃ h₁ (h₂.trans h)).2
    have : m₁ / (m₁ + m₃) < m₁ / (m₁ + m₂) := div_lt_div_of_pos_left h₁ hs (by linarith)
    linarith

example := med_deleza 100 300 (by norm_num) (by norm_num)

/-- Mešalni križ: iz raztopin z deležema `w₁` in `w₂` dobiš delež `w < w₁` natanko tedaj, ko je
`m₁ : m₂ = (w - w₂) : (w₁ - w)` (ker sta masi pozitivni, je potem `w₂ < w` samodejno).
trditev: KEM-TEK-OS/raztopine-in-masni-delez#mesalni-kriz
besedilo: »Mešalni križ: $m_1 : m_2 = (w - w_2) : (w_1 - w)$« -/
theorem mesalni_kriz (w₁ w₂ w m₁ m₂ : ℝ) (h₁ : 0 < m₁) (h₂ : 0 < m₂) (ha : w < w₁) :
    zmes w₁ m₁ w₂ m₂ = w ↔ m₁ / m₂ = (w - w₂) / (w₁ - w) := by
  have h : m₁ + m₂ ≠ 0 := by positivity
  rw [zmes, delez, div_eq_iff h, div_eq_div_iff h₂.ne' (sub_pos.2 ha).ne']
  constructor <;> intro h <;> linear_combination h

example := mesalni_kriz 0.25 0.05 0.1 75 225 (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga križa: 25 % in 5 % v 10 %: dela 5 in 15, razmerje 1 : 3, zato 5-odstotne (bližje želenemu) trikrat več.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#kriz-razlaga
besedilo: »Desno zgoraj je število delov zgornje raztopine ($10 - 5 = 5$), desno spodaj spodnje ($25 - 10 = 15$). Razmerje mas je $5 : 15 = 1 : 3$. Vedno odštevaš manjše število od večjega. Več vzameš tiste raztopine, katere delež je bližje želenemu: $5\,\%$ je od $10\,\%$ oddaljen za $5$, $25\,\%$ pa za $15$, zato vzameš $5$-odstotne trikrat več.« -/
theorem kriz_razlaga (m₁ m₂ : ℝ) (h₁ : 0 < m₁) (h₂ : 0 < m₂) :
    (10 : ℝ) - 5 = 5 ∧ (25 : ℝ) - 10 = 15 ∧ (5 / 15 : ℝ) = 1 / 3 ∧ |(5 : ℝ) - 10| = 5 ∧ |(25 : ℝ) - 10| = 15 ∧
      (zmes (25 / 100) m₁ (5 / 100) m₂ = 10 / 100 ↔ m₁ / m₂ = 5 / 15) ∧
      (zmes (25 / 100) m₁ (5 / 100) m₂ = 10 / 100 ↔ m₂ = 3 * m₁) := by
  have h := mesalni_kriz (25 / 100) (5 / 100) (10 / 100) m₁ m₂ h₁ h₂ (by norm_num)
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num [abs_of_neg], by norm_num [abs_of_pos], ?_, ?_⟩
  · rw [h]; norm_num
  · rw [h, div_eq_div_iff h₂.ne' (by norm_num)]
    constructor <;> intro h <;> linarith

example := kriz_razlaga 75 225 (by norm_num) (by norm_num)

/-- Primer 1, obrazec: `m_r = m_t + m_v`, nato `w = m_t / m_r`; delež je torej `m_t / (m_t + m_v)` in leži med 0 in 1.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#primer1-obrazec
besedilo: »$m_{\mathrm{r}} = m_{\mathrm{t}} + m_{\mathrm{v}}$, nato $w = \dfrac{m_{\mathrm{t}}}{m_{\mathrm{r}}}$« -/
theorem primer1_obrazec (t v r w : ℝ) (ht : 0 < t) (hv : 0 < v) (hr : r = t + v) (hw : t = w * r) :
    w = t / r ∧ w = t / (t + v) ∧ 0 < w ∧ w < 1 := by
  have h0 : 0 < r := by rw [hr]; positivity
  have h1 : w = t / r := (masni_delez w t r h0).2 hw
  refine ⟨h1, by rw [h1, hr], by rw [h1]; positivity, ?_⟩
  rw [h1, div_lt_one h0]; linarith

example := primer1_obrazec 4.5 495.5 500 0.009 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 1, korak 1: masa raztopine je 500 g.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#primer1-masa
besedilo: »Masa raztopine, ker v imenovalec sodi vsa raztopina: $m_{\mathrm{r}} = 4{,}5\,\mathrm{g} + 495{,}5\,\mathrm{g} = 500\,\mathrm{g}$.« -/
theorem primer1_masa (t v r : ℝ) (ht : t = 4.5) (hv : v = 495.5) (hr : r = t + v) : r = 4.5 + 495.5 ∧ r = 500 := by
  subst ht; subst hv; subst hr; norm_num

example := primer1_masa 4.5 495.5 500 rfl rfl (by norm_num)

/-- Primer 1, korak 2: masni delež soli je 4,5 / 500 = 0,009.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#primer1-delez
besedilo: »$w = \dfrac{4{,}5\,\mathrm{g}}{500\,\mathrm{g}} = 0{,}009$.« -/
theorem primer1_delez (t v w : ℝ) (ht : t = 4.5) (hv : v = 495.5) (hw : w = delez t (t + v)) :
    w = 4.5 / 500 ∧ w = 0.009 := by
  subst ht; subst hv; subst hw; norm_num [delez]

example := primer1_delez 4.5 495.5 0.009 rfl rfl (by norm_num [delez])

/-- Primer 1, korak 3 in odgovor: delež soli je 0,9 %.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#primer1-odstotki
besedilo: »V odstotkih: $0{,}009 = 0{,}9\,\%$.« -/
theorem primer1_odstotki : delez 4.5 (4.5 + 495.5) = 0.009 ∧ (0.009 : ℝ) = 0.9 / 100 := by
  norm_num [delez]

/-- Primer 2, obrazec: masa topljenca `t` je pred redčenjem in po njem ista, zato je `w₁ m₁ = w₂ m₂`; od tod izrazimo maso po redčenju, dolita voda je `m₂ - m₁` in je pri `w₂ < w₁` pozitivna.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#primer2-obrazec
besedilo: »$w_1 \cdot m_1 = w_2 \cdot m_2$; dolita voda je $m_2 - m_1$« -/
theorem primer2_obrazec (t m₁ m₂ v w₁ w₂ : ℝ) (h₁ : 0 < m₁) (h₂ : 0 < m₂) (hw₂ : 0 < w₂) (hw : w₂ < w₁) (hm : m₂ = m₁ + v)
    (e₁ : w₁ = delez t m₁) (e₂ : w₂ = delez t m₂) : w₁ * m₁ = w₂ * m₂ ∧ v = m₂ - m₁ ∧ m₂ = w₁ * m₁ / w₂ ∧ 0 < v := by
  have h := redcenje t m₁ m₂ w₁ w₂ h₁ h₂ e₁ e₂
  refine ⟨h, by linarith, by rw [eq_div_iff hw₂.ne']; linarith, ?_⟩
  nlinarith

example := primer2_obrazec 12 200 800 600 0.06 0.015 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num [delez]) (by norm_num [delez])

/-- Primer 2, korak 1: v 200 g napitka s 6 % je 12 g soli.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#primer2-sol
besedilo: »Masa soli, ki se pri redčenju ne spremeni: $0{,}06 \cdot 200\,\mathrm{g} = 12\,\mathrm{g}$.« -/
theorem primer2_sol (t : ℝ) (h : 0.06 = delez t 200) : t = 0.06 * 200 ∧ t = 12 := by
  have := (masni_delez _ t 200 (by norm_num)).1 h
  constructor <;> linarith

example := primer2_sol 12 (by norm_num [delez])

/-- Primer 2, korak 2: 12 g soli je 1,5 % nove raztopine natanko tedaj, ko je njena masa 800 g.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#primer2-masa
besedilo: »Ta sol mora biti $1{,}5\,\%$ nove raztopine: $m_2 = \dfrac{12\,\mathrm{g}}{0{,}015} = 800\,\mathrm{g}$.« -/
theorem primer2_masa (m₂ : ℝ) (hm : 0 < m₂) : (12 / 0.015 : ℝ) = 800 ∧ (0.015 = delez 12 m₂ ↔ m₂ = 12 / 0.015) := by
  refine ⟨by norm_num, ?_⟩
  rw [delez, masni_delez _ _ _ hm]
  constructor <;> intro h <;> linarith

example := primer2_masa 800 (by norm_num)

/-- Primer 2, korak 3: dolita voda `v` je razlika 800 - 200 = 600 g (sol ostane ista).
trditev: KEM-TEK-OS/raztopine-in-masni-delez#primer2-voda
besedilo: »Doliti mora razliko: $800\,\mathrm{g} - 200\,\mathrm{g} = 600\,\mathrm{g}$.« -/
theorem primer2_voda (v : ℝ) (h : 0.06 * 200 = 0.015 * (200 + v)) : v = 800 - 200 ∧ v = 600 := by
  constructor <;> linarith

example := primer2_voda 600 (by norm_num)

/-- Primer 2, odgovor: delež se zmanjša štirikrat, raztopine je štirikrat več; splošno je pri redčenju razmerje mas obratno
razmerju deležev.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#primer2-odgovor
besedilo: »Odgovor: doliti mora $600\,\mathrm{g}$ vode. Delež se je zmanjšal štirikrat, zato je raztopine štirikrat več.« -/
theorem primer2_odgovor : (0.06 / 0.015 : ℝ) = 4 ∧ ((200 + 600) / 200 : ℝ) = 4 ∧
    ∀ w₁ m₁ w₂ m₂ : ℝ, 0 < m₁ → 0 < w₂ → w₁ * m₁ = w₂ * m₂ → w₁ / w₂ = m₂ / m₁ := by
  refine ⟨by norm_num, by norm_num, fun w₁ m₁ w₂ m₂ h₁ h₂ h => ?_⟩
  rw [div_eq_div_iff h₂.ne' h₁.ne', h, mul_comm]

example := primer2_odgovor.2.2 0.06 200 0.015 800 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, korak 1: dela v mešalnem križu za 25 %, 5 % in želenih 10 %.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#primer3-deli
besedilo: »Deli $25$-odstotne raztopine: $10 - 5 = 5$. Deli $5$-odstotne: $25 - 10 = 15$.« -/
theorem primer3_deli (m₁ m₂ : ℝ) (h₁ : 0 < m₁) (h₂ : 0 < m₂) (h : zmes (25 / 100) m₁ (5 / 100) m₂ = 10 / 100) :
    m₁ / m₂ = (10 - 5) / (25 - 10) ∧ (10 - 5 : ℝ) = 5 ∧ (25 - 10 : ℝ) = 15 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  rw [(kriz_razlaga m₁ m₂ h₁ h₂).2.2.2.2.2.1.1 h]; norm_num

example := primer3_deli 75 225 (by norm_num) (by norm_num) (by norm_num [zmes, delez])

/-- Primer 3, korak 2: razmerje je 1 : 3, vseh delov je 4 (skupna masa je štirikratnik mase `m₁`).
trditev: KEM-TEK-OS/raztopine-in-masni-delez#primer3-razmerje
besedilo: »Razmerje $5 : 15 = 1 : 3$, skupaj $4$ deli.« -/
theorem primer3_razmerje (m₁ m₂ : ℝ) (h₁ : 0 < m₁) (h₂ : 0 < m₂) (h : zmes (25 / 100) m₁ (5 / 100) m₂ = 10 / 100) :
    (5 / 15 : ℝ) = 1 / 3 ∧ m₁ / m₂ = 1 / 3 ∧ m₁ + m₂ = (1 + 3) * m₁ ∧ (1 + 3 : ℝ) = 4 := by
  have h3 := (kriz_razlaga m₁ m₂ h₁ h₂).2.2.2.2.2.2.1 h
  refine ⟨by norm_num, ?_, by linarith, by norm_num⟩
  rw [h3, div_eq_div_iff (by positivity) (by norm_num)]; ring

example := primer3_razmerje 75 225 (by norm_num) (by norm_num) (by norm_num [zmes, delez])

/-- Primer 3, korak 3 in odgovor: sistem `m₁ + m₂ = 300`, delež zmesi 10 %, ima edino rešitev 75 g in 225 g.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#primer3-masi
besedilo: »En del je $\dfrac{300\,\mathrm{g}}{4} = 75\,\mathrm{g}$, zato $m_1 = 75\,\mathrm{g}$ in $m_2 = 3 \cdot 75\,\mathrm{g} = 225\,\mathrm{g}$.« -/
theorem primer3_masi (m₁ m₂ : ℝ) (h₁ : 0 < m₁) (h₂ : 0 < m₂) :
    (300 / 4 : ℝ) = 75 ∧ (3 * 75 : ℝ) = 225 ∧
      (m₁ + m₂ = 300 ∧ zmes (25 / 100) m₁ (5 / 100) m₂ = 10 / 100 ↔ m₁ = 75 ∧ m₂ = 225) := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  rw [(kriz_razlaga m₁ m₂ h₁ h₂).2.2.2.2.2.2]
  constructor <;> rintro ⟨h, h'⟩ <;> constructor <;> linarith

example := primer3_masi 75 225 (by norm_num) (by norm_num)

/-- Primer 3, preizkus s soljo: obakrat 30 g.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#primer3-preizkus
besedilo: »Preizkus s soljo: $0{,}25 \cdot 75\,\mathrm{g} + 0{,}05 \cdot 225\,\mathrm{g} = 30\,\mathrm{g}$, in $0{,}1 \cdot 300\,\mathrm{g} = 30\,\mathrm{g}$. Ujema se.« -/
theorem primer3_preizkus : (0.25 : ℝ) * 75 + 0.05 * 225 = 30 ∧ (0.1 : ℝ) * 300 = 30 ∧ zmes 0.25 75 0.05 225 = 0.1 := by
  norm_num [zmes, delez]

/-- Primer 3 brez križa: enačba za sol ima natanko rešitev x = 75.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#primer3-enacba
besedilo: »Brez križa: če je $x$ masa $25$-odstotne raztopine, velja enačba $0{,}25x + 0{,}05\,(300 - x) = 30$, od tod $x = 75$.« -/
theorem primer3_enacba (x : ℝ) : (0.25 * x + 0.05 * (300 - x) = 30 ↔ x = 75) ∧
    (zmes 0.25 x 0.05 (300 - x) = 0.1 ↔ 0.25 * x + 0.05 * (300 - x) = 30) := by
  constructor
  · constructor <;> intro h <;> linarith
  · rw [zmes, delez, div_eq_iff (by norm_num)]
    constructor <;> intro h <;> linarith

/-- Primer 4, obrazec: v `n` mol modre galice je `n` mol brezvodnega CuSO₄, zato je njegova masa enaka masi galice, krat
razmerje molskih mas; masni delež je nato masa topljenca, deljena z maso raztopine.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#primer4-obrazec
besedilo: »$m(\mathrm{CuSO_4}) = m(\text{galice}) \cdot \dfrac{M(\mathrm{CuSO_4})}{M(\mathrm{CuSO_4 \cdot 5H_2O})}$, nato $w = \dfrac{m_{\mathrm{t}}}{m_{\mathrm{r}}}$« -/
theorem primer4_obrazec (n mg t r w : ℝ) (hg : mg = n * M galica) (ht : t = n * M CuSO4) (hr : 0 < r) (hw : t = w * r) :
    t = mg * (M CuSO4 / M galica) ∧ w = t / r := by
  refine ⟨?_, (masni_delez w t r hr).2 hw⟩
  have : (M galica : ℝ) ≠ 0 := by norm_num [show M galica = 250 from rfl]
  rw [hg, ht]; field_simp

example := primer4_obrazec 0.1 25 16 100 0.16 (by norm_num [show M galica = 250 from rfl])
  (by norm_num [show M CuSO4 = 160 from rfl]) (by norm_num) (by norm_num)

/-- Primer 4, korak 1: molski masi brezvodne soli in modre galice.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#primer4-molski
besedilo: »$M(\mathrm{CuSO_4}) = 64 + 32 + 4 \cdot 16 = 160\,\mathrm{g/mol}$, $M(\mathrm{CuSO_4 \cdot 5H_2O}) = 160 + 5 \cdot 18 = 250\,\mathrm{g/mol}$.« -/
theorem primer4_molski : M CuSO4 = 64 + 32 + 4 * 16 ∧ M CuSO4 = 160 ∧ M galica = 160 + 5 * 18 ∧ M galica = 250 ∧
    M H2O = 18 := ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Primer 4, korak 2: v 25 g galice je 16 g brezvodnega CuSO₄ (na enoto soli pet molekul vode).
trditev: KEM-TEK-OS/raztopine-in-masni-delez#primer4-topljenec
besedilo: »Topljenec je samo $\mathrm{CuSO_4}$: $m_{\mathrm{t}} = 25\,\mathrm{g} \cdot \dfrac{160}{250} = 16\,\mathrm{g}$« -/
theorem primer4_topljenec (n t : ℝ) (hg : 25 = n * M galica) (ht : t = n * M CuSO4) :
    t = 25 * (160 / 250) ∧ t = 16 := by
  norm_num [show M galica = 250 from rfl, show M CuSO4 = 160 from rfl] at hg ht ⊢
  linarith

example := primer4_topljenec 0.1 16 (by norm_num [show M galica = 250 from rfl])
  (by norm_num [show M CuSO4 = 160 from rfl])

/-- Primer 4, korak 3: masa raztopine je 100 g; je tudi vsota soli (16 g), kristalne vode (9 g) in dodane vode (75 g).
trditev: KEM-TEK-OS/raztopine-in-masni-delez#primer4-raztopina
besedilo: »Masa raztopine je vsota vsega, kar je v čaši: $25\,\mathrm{g} + 75\,\mathrm{g} = 100\,\mathrm{g}$.« -/
theorem primer4_raztopina (n : ℝ) (hg : 25 = n * M galica) :
    n * M CuSO4 + n * (5 * M H2O) + 75 = 25 + 75 ∧ (25 + 75 : ℝ) = 100 := by
  norm_num [show M galica = 250 from rfl, show M CuSO4 = 160 from rfl, show M H2O = 18 from rfl] at hg ⊢
  linarith

example := primer4_raztopina 0.1 (by norm_num [show M galica = 250 from rfl])

/-- Primer 4, odgovor: delež CuSO₄ je 16 %; kdor za topljenec vzame vso galico, dobi napačnih 25 %.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#primer4-odgovor
besedilo: »$w = \dfrac{16\,\mathrm{g}}{100\,\mathrm{g}} = 0{,}16 = 16\,\%$. Kdor vzame za topljenec vseh $25\,\mathrm{g}$ galice, dobi napačnih $25\,\%$.« -/
theorem primer4_odgovor (n w : ℝ) (hg : 25 = n * M galica) (hw : w = delez (n * M CuSO4) (25 + 75)) :
    w = 16 / 100 ∧ w = 0.16 ∧ delez 25 (25 + 75) = 25 / 100 ∧ delez 25 (25 + 75) ≠ w := by
  have h := (primer4_topljenec n _ hg rfl).2
  rw [hw, h]; norm_num [delez]

example := primer4_odgovor 0.1 0.16 (by norm_num [show M galica = 250 from rfl])
  (by norm_num [delez, show M CuSO4 = 160 from rfl])

/-- Napaka »delitev z maso vode«: 12 g soli v 228 g vode je 12/240 = 5 % in ne 12/228.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#napaka-voda
besedilo: »$12\,\mathrm{g}$ soli v $228\,\mathrm{g}$ vode ni $\dfrac{12}{228}$. V imenovalec sodi raztopina: $\dfrac{12}{240} = 5\,\%$« -/
theorem napaka_voda : delez 12 (12 + 228) ≠ 12 / 228 ∧ delez 12 (12 + 228) = 12 / 240 ∧ (12 / 240 : ℝ) = 5 / 100 := by
  norm_num [delez]

/-- Napaka »povprečje odstotkov«: 100 g z 20 % in 300 g s 4 % da 8 % in ne 12 %; povprečje velja (pri različnih deležih) le pri
enakih masah.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#napaka-povprecje
besedilo: »**Povprečje odstotkov pri mešanju.** $100\,\mathrm{g}$ raztopine z $20\,\%$ in $300\,\mathrm{g}$ s $4\,\%$ ne dasta $12\,\%$. Povprečje pri različnih deležih velja le, če sta masi enaki. Seštej mase topljenca ($20\,\mathrm{g} + 12\,\mathrm{g}$) in deli s skupno maso ($400\,\mathrm{g}$): $8\,\%$.« -/
theorem napaka_povprecje : (0.2 : ℝ) * 100 = 20 ∧ (0.04 : ℝ) * 300 = 12 ∧ (100 + 300 : ℝ) = 400 ∧
    zmes 0.2 100 0.04 300 = 8 / 100 ∧ zmes 0.2 100 0.04 300 ≠ 12 / 100 ∧
    ∀ w₁ m₁ w₂ m₂ : ℝ, 0 < m₁ → 0 < m₂ → w₁ ≠ w₂ → (zmes w₁ m₁ w₂ m₂ = (w₁ + w₂) / 2 ↔ m₁ = m₂) := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num [zmes, delez], by norm_num [zmes, delez], ?_⟩
  intro w₁ m₁ w₂ m₂ h₁ h₂ hw
  rw [povprecje w₁ m₁ w₂ m₂ h₁ h₂]
  exact or_iff_left hw

example := napaka_povprecje.2.2.2.2.2 0.2 100 0.04 300 (by norm_num) (by norm_num) (by norm_num)

/-- Napaka »končna masa«: pri redčenju 200 g raztopine s 6 % na 1,5 % je 800 g končna masa, dolije se 600 g.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#napaka-koncna
besedilo: »Pri redčenju iz $6\,\%$ na $1{,}5\,\%$ je $800\,\mathrm{g}$ masa *končne* raztopine. Doliti je treba le $600\,\mathrm{g}$« -/
theorem napaka_koncna (m₂ : ℝ) (hm : 0 < m₂) : delez (0.06 * 200) m₂ = 1.5 / 100 ↔ m₂ = 800 ∧ m₂ - 200 = 600 := by
  rw [delez, eq_comm, masni_delez _ _ _ hm]
  constructor
  · intro h; constructor <;> linarith
  · rintro ⟨h, -⟩; linarith

example := napaka_koncna 800 (by norm_num)

/-- Napaka pri pretvorbi odstotkov: 3,5 % = 3,5 / 100 = 0,035 in ne 0,35.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#napaka-odstotek
besedilo: »**Napačno pretvorjen odstotek.** $3{,}5\,\%$ je $0{,}035$, ne $0{,}35$. Pred množenjem deli s $100$.« -/
theorem napaka_odstotek : (3.5 / 100 : ℝ) = 0.035 ∧ (3.5 / 100 : ℝ) ≠ 0.35 := by norm_num

/-- Povzetek: `w = m_t / m_r`, kjer je `m_r = m_t + m_v`, je rešitev zveze `m_t = w (m_t + m_v)`.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#povzetek-delez
besedilo: »Masni delež: $w = \dfrac{m_{\mathrm{t}}}{m_{\mathrm{r}}}$, kjer je $m_{\mathrm{r}} = m_{\mathrm{t}} + m_{\mathrm{v}}$. Brez enote, pogosto v odstotkih.« -/
theorem povzetek_delez (t v w : ℝ) (ht : 0 < t) (hv : 0 < v) : t = w * (t + v) ↔ w = delez t (t + v) :=
  (masni_delez w t (t + v) (by positivity)).symm

example := povzetek_delez 4.5 495.5 0.009 (by norm_num) (by norm_num)

/-- Povzetek, redčenje: če `v` gramov dolite vode ne spremeni mase topljenca `t`, je `w₁ m₁ = w₂ m₂` in `v = m₂ - m₁`.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#povzetek-redcenje
besedilo: »Redčenje in izparevanje: masa topljenca ostane enaka, $w_1 m_1 = w_2 m_2$. Dolita voda je $m_2 - m_1$.« -/
theorem povzetek_redcenje (t m₁ m₂ v w₁ w₂ : ℝ) (h₁ : 0 < m₁) (h₂ : 0 < m₂) (hv : m₁ + v = m₂) (hw₁ : w₁ = delez t m₁)
    (hw₂ : w₂ = delez t m₂) : w₁ * m₁ = t ∧ w₂ * m₂ = t ∧ w₁ * m₁ = w₂ * m₂ ∧ v = m₂ - m₁ :=
  ⟨((masni_delez w₁ t m₁ h₁).1 hw₁).symm, ((masni_delez w₂ t m₂ h₂).1 hw₂).symm,
    redcenje t m₁ m₂ w₁ w₂ h₁ h₂ hw₁ hw₂, by linarith⟩

example := povzetek_redcenje 12 200 800 600 0.06 0.015 (by norm_num) (by norm_num) (by norm_num) (by norm_num [delez])
  (by norm_num [delez])

/-- Povzetek, mešalni križ: masi v razmerju `(w - w₂) : (w₁ - w)` dasta natanko želeni delež `w`.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#povzetek-kriz
besedilo: »Mešalni križ: razmerje mas $m_1 : m_2 = (w - w_2) : (w_1 - w)$.« -/
theorem povzetek_kriz (w₁ w₂ w m₁ m₂ : ℝ) (h₁ : 0 < m₁) (h₂ : 0 < m₂) (ha : w < w₁) :
    w₁ * m₁ + w₂ * m₂ = w * (m₁ + m₂) ↔ m₁ / m₂ = (w - w₂) / (w₁ - w) := by
  rw [← mesalni_kriz w₁ w₂ w m₁ m₂ h₁ h₂ ha, zmes, delez, div_eq_iff (by positivity)]

example := povzetek_kriz 0.25 0.05 0.1 75 225 (by norm_num) (by norm_num) (by norm_num)

/-- Tabela, vrstica voda: pred 200 - 12 = 188 g, po dolitju 600 g je 788 g = 800 - 12.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#tabela-voda
besedilo: »| voda | $188\,\mathrm{g}$ | $600\,\mathrm{g}$ | $788\,\mathrm{g}$ |« -/
theorem tabela_voda : (200 : ℝ) - 0.06 * 200 = 188 ∧ (188 : ℝ) + 600 = 788 ∧ (200 + 600 : ℝ) - 0.06 * 200 = 788 := by
  norm_num

/-- Tabela, korak 1: topljenec pred redčenjem je 6 % od 200 g, to je 12 g.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#tabela-topljenec
besedilo: »Topljenec pred: $0{,}06 \cdot 200\,\mathrm{g} = 12\,\mathrm{g}$« -/
theorem tabela_topljenec (t : ℝ) (h : delez t 200 = 6 / 100) : t = 0.06 * 200 ∧ t = 12 := by
  have := (masni_delez _ t 200 (by norm_num)).1 h.symm
  constructor <;> linarith

example := tabela_topljenec 12 (by norm_num [delez])

/-- Tabela, korak 3: po redčenju je delež 12/800 = 1,5 %.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#tabela-delez
besedilo: »Na koncu deli v stolpcu »po«: $\dfrac{12}{800} = 0{,}015 = 1{,}5\,\%$.« -/
theorem tabela_delez : delez (0.06 * 200) (200 + 600) = 12 / 800 ∧ (12 / 800 : ℝ) = 0.015 ∧ (0.015 : ℝ) = 1.5 / 100 := by
  norm_num [delez]

/-- Zgodba: 1000 g juhe z 2 % ima 20 g soli; delež 1 % dosežeš pri 2000 g juhe, torej z 1000 g vode.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#juha-redcenje
besedilo: »Če hoče $1\,\%$, mora biti $20\,\mathrm{g}$ ena stotina juhe, torej $2000\,\mathrm{g}$ juhe. Doda $1000\,\mathrm{g}$ vode« -/
theorem juha_redcenje (v : ℝ) (hv : 0 ≤ v) : (0.02 : ℝ) * 1000 = 20 ∧ (20 : ℝ) = 1 / 100 * 2000 ∧
    (delez (0.02 * 1000) (1000 + v) = 1 / 100 ↔ v = 1000) := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  rw [delez, eq_comm, masni_delez _ _ _ (by linarith)]
  constructor <;> intro h <;> linarith

example := juha_redcenje 1000 (by norm_num)

/-- Zgodba: 2000 g juhe z 1 % in 500 g juhe s 4 % da 40 g soli v 2500 g, to je 1,6 % in ne povprečje 2,5 %.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#juha-mesanje
besedilo: »Maja ima še $500\,\mathrm{g}$ goste juhe s $4\,\%$ soli. Zmeša ju: soli je $20\,\mathrm{g} + 20\,\mathrm{g} = 40\,\mathrm{g}$ v $2500\,\mathrm{g}$, to je $1{,}6\,\%$. Ne $2{,}5\,\%$, kot bi dalo povprečje, ker je redke juhe veliko več.« -/
theorem juha_mesanje : (0.01 : ℝ) * 2000 = 20 ∧ (0.04 : ℝ) * 500 = 20 ∧ (20 + 20 : ℝ) = 40 ∧ (2000 + 500 : ℝ) = 2500 ∧
    zmes 0.01 2000 0.04 500 = 1.6 / 100 ∧ ((1 + 4) / 2 : ℝ) = 2.5 ∧ zmes 0.01 2000 0.04 500 ≠ 2.5 / 100 := by
  norm_num [zmes, delez]

/-- Kviz 1, napačna delitev z vodo: 12/228 je okoli 5,3 %, raztopine pa je 12 + 228 = 240 g.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#kviz1-voda
besedilo: »Delil si z maso vode ($\frac{12}{228}$). V imenovalec sodi vsa raztopina, $12 + 228 = 240\,\mathrm{g}$.« -/
theorem kviz1_voda : |12 / 228 * 100 - (5.3 : ℝ)| < 0.05 ∧ (12 + 228 : ℝ) = 240 ∧ (12 / 228 : ℝ) ≠ delez 12 (12 + 228) := by
  refine ⟨by rw [abs_lt]; constructor <;> norm_num, by norm_num, by norm_num [delez]⟩

/-- Kviz 1: masni delež soli je 12/240 = 0,05 = 5 %.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#kviz1
besedilo: »$m_{\mathrm{r}} = 12\,\mathrm{g} + 228\,\mathrm{g} = 240\,\mathrm{g}$, $w = \dfrac{12}{240} = 0{,}05 = 5\,\%$.« -/
theorem kviz1 (r w : ℝ) (hr : r = 12 + 228) (hw : w = delez 12 r) :
    r = 240 ∧ w = 12 / 240 ∧ w = 0.05 ∧ w = 5 / 100 := by
  subst hr; subst hw; norm_num [delez]

example := kviz1 240 0.05 (by norm_num) (by norm_num [delez])

/-- Kviz 2, napačni račun z 0,35: dobiš 700 g; prav je 3,5 % = 0,035.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#kviz2-odstotek
besedilo: »Odstotek si vzel kot $0{,}35$. $3{,}5\,\%$ je $0{,}035$.« -/
theorem kviz2_odstotek : (2000 : ℝ) * 0.35 = 700 ∧ (3.5 / 100 : ℝ) = 0.035 ∧ (2000 : ℝ) * 0.035 ≠ 700 := by norm_num

/-- Kviz 2, napačni račun z 1 kg: dobiš 35 g; 2 kg je 2000 g.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#kviz2-kilogram
besedilo: »Računal si z $1\,\mathrm{kg}$. Vode je $2\,\mathrm{kg} = 2000\,\mathrm{g}$.« -/
theorem kviz2_kilogram (g kg : ℝ) (hkg : kg = 1000 * g) : 2 * kg = 2000 * g ∧ (1000 : ℝ) * 0.035 = 35 ∧
    (2000 : ℝ) * 0.035 ≠ 35 :=
  ⟨by rw [hkg]; ring, by norm_num, by norm_num⟩

example := kviz2_kilogram 1 1000 (by norm_num)

/-- Kviz 2: v 2000 g morske vode s 3,5 % soli je 70 g soli.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#kviz2
besedilo: »$2000\,\mathrm{g} \cdot 0{,}035 = 70\,\mathrm{g}$ soli.« -/
theorem kviz2 (t : ℝ) (h : delez t 2000 = 3.5 / 100) : t = 2000 * 0.035 ∧ t = 70 := by
  have := (masni_delez _ t 2000 (by norm_num)).1 h.symm
  constructor <;> linarith

example := kviz2 70 (by norm_num [delez])

/-- Kviz 3: delež zmesi dveh različno koncentriranih raztopin je strogo med obema deležema in bližje deležu raztopine z
večjo maso.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#kviz3
besedilo: »$w = \dfrac{w_1 m_1 + w_2 m_2}{m_1 + m_2}$ je pri različnih deležih vedno med $w_1$ in $w_2$, bližje tistemu z večjo maso.« -/
theorem kviz3 (w₁ m₁ w₂ m₂ w : ℝ) (h₁ : 0 < m₁) (h₂ : 0 < m₂) (hw : w₁ ≠ w₂) (h : w * (m₁ + m₂) = w₁ * m₁ + w₂ * m₂) :
    w = (w₁ * m₁ + w₂ * m₂) / (m₁ + m₂) ∧ min w₁ w₂ < w ∧ w < max w₁ w₂ ∧
      (m₁ < m₂ → |w - w₂| < |w - w₁|) ∧ (m₂ < m₁ → |w - w₁| < |w - w₂|) := by
  have hs : 0 < m₁ + m₂ := by positivity
  have hz : w = (w₁ * m₁ + w₂ * m₂) / (m₁ + m₂) := by rw [eq_div_iff hs.ne', h]
  obtain ⟨a, b⟩ := odmika w₁ m₁ w₂ m₂ h₁ h₂
  rw [show zmes w₁ m₁ w₂ m₂ = w from hz.symm] at a b
  have p₁ : 0 < m₁ / (m₁ + m₂) := by positivity
  have p₂ : 0 < m₂ / (m₁ + m₂) := by positivity
  have hd : 0 < |w₂ - w₁| := abs_pos.2 (sub_ne_zero.2 hw.symm)
  have a' : |w - w₁| = m₂ / (m₁ + m₂) * |w₂ - w₁| := by rw [a, abs_mul, abs_of_pos p₂]
  have b' : |w - w₂| = m₁ / (m₁ + m₂) * |w₂ - w₁| := by rw [abs_sub_comm, b, abs_mul, abs_of_pos p₁]
  refine ⟨hz, ?_, ?_, fun hm => ?_, fun hm => ?_⟩
  · rcases lt_or_gt_of_ne hw with q | q
    · rw [min_eq_left q.le]; nlinarith [mul_pos p₂ (sub_pos.2 q)]
    · rw [min_eq_right q.le]; nlinarith [mul_pos p₁ (sub_pos.2 q)]
  · rcases lt_or_gt_of_ne hw with q | q
    · rw [max_eq_right q.le]; nlinarith [mul_pos p₁ (sub_pos.2 q)]
    · rw [max_eq_left q.le]; nlinarith [mul_pos p₂ (sub_pos.2 q)]
  · rw [a', b']; exact mul_lt_mul_of_pos_right ((div_lt_div_iff_of_pos_right hs).2 hm) hd
  · rw [a', b']; exact mul_lt_mul_of_pos_right ((div_lt_div_iff_of_pos_right hs).2 hm) hd

example := kviz3 0.2 100 0.04 300 0.08 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 4, napačni odgovor 120 g: to je masa končne raztopine; izpariti je treba 300 - 120 = 180 g.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#kviz4-koncna
besedilo: »To je masa končne raztopine. Izpariti moraš razliko $300 - 120$.« -/
theorem kviz4_koncna : delez (0.04 * 300) 120 = 10 / 100 ∧ (300 - 120 : ℝ) = 180 ∧ (120 : ℝ) ≠ 300 - 120 := by
  norm_num [delez]

/-- Kviz 4, zamenjana deleža: 300 · 10/4 = 750 g, minus 300 g je 450 g; pri izparevanju pa je končna masa manjša od 300 g.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#kviz4-zamenjana
besedilo: »Deleža si zamenjal ($300 \cdot \frac{10}{4} = 750$) in odštel $300$. Pri izparevanju raztopine ne more biti več kot prej.« -/
theorem kviz4_zamenjana (v m₂ : ℝ) (hv : 0 < v) (hm : m₂ = 300 - v) :
    (300 : ℝ) * (10 / 4) = 750 ∧ (750 - 300 : ℝ) = 450 ∧ m₂ < 300 ∧ m₂ ≠ 750 := by
  refine ⟨by norm_num, by norm_num, by linarith, by intro h; linarith⟩

example := kviz4_zamenjana 180 120 (by norm_num) (by norm_num)

/-- Kviz 4: z izparitvijo `v` gramov vode iz 300 g raztopine s 4 % dobiš 10 % natanko pri `v = 180`.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#kviz4
besedilo: »Topljenca je $0{,}04 \cdot 300\,\mathrm{g} = 12\,\mathrm{g}$. To naj bo $10\,\%$: $m_2 = 120\,\mathrm{g}$. Izpari $300\,\mathrm{g} - 120\,\mathrm{g} = 180\,\mathrm{g}$.« -/
theorem kviz4 (v : ℝ) (hv : v < 300) : (0.04 : ℝ) * 300 = 12 ∧ delez 12 120 = 10 / 100 ∧ (300 - 120 : ℝ) = 180 ∧
    (delez (0.04 * 300) (300 - v) = 10 / 100 ↔ v = 180) := by
  refine ⟨by norm_num, by norm_num [delez], by norm_num, ?_⟩
  rw [delez, eq_comm, masni_delez _ _ _ (by linarith)]
  constructor <;> intro h <;> linarith

example := kviz4 180 (by norm_num)

/-- Kviz 5, napačno povprečje: (20 + 4)/2 = 12; velja le pri enakih masah, tu je druge raztopine trikrat več.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#kviz5-povprecje
besedilo: »To je povprečje $\frac{20 + 4}{2}$. Velja le pri enakih masah, tu je druge raztopine trikrat več.« -/
theorem kviz5_povprecje : ((20 + 4) / 2 : ℝ) = 12 ∧ (300 : ℝ) = 3 * 100 ∧ zmes 0.2 100 0.04 300 ≠ 12 / 100 ∧
    zmes 0.2 100 0.04 100 = 12 / 100 := by
  norm_num [zmes, delez]

/-- Kviz 5, napačni odgovor 6 %: (20 + 4) g v 400 g; prav je 12 g iz druge raztopine, skupaj 32 g.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#kviz5-sest
besedilo: »Iz druge raztopine si vzel le $4\,\mathrm{g}$ gnojila, kot da bi je bilo $100\,\mathrm{g}$. V $300\,\mathrm{g}$ ga je $12\,\mathrm{g}$, skupaj torej $32\,\mathrm{g}$.« -/
theorem kviz5_sest : (0.04 : ℝ) * 100 = 4 ∧ delez (20 + 4) 400 = 6 / 100 ∧ (0.04 : ℝ) * 300 = 12 ∧ (20 + 12 : ℝ) = 32 := by
  norm_num [delez]

/-- Kviz 5: 20 g + 12 g = 32 g gnojila v 400 g zmesi je 8 %.
trditev: KEM-TEK-OS/raztopine-in-masni-delez#kviz5
besedilo: »Gnojila je $20\,\mathrm{g} + 12\,\mathrm{g} = 32\,\mathrm{g}$ v $400\,\mathrm{g}$, $w = \dfrac{32}{400} = 8\,\%$.« -/
theorem kviz5 (w : ℝ) (hw : w = zmes 0.2 100 0.04 300) : (0.2 : ℝ) * 100 + 0.04 * 300 = 20 + 12 ∧ (20 + 12 : ℝ) = 32 ∧
    (100 + 300 : ℝ) = 400 ∧ w = 32 / 400 ∧ w = 8 / 100 := by
  subst hw; norm_num [zmes, delez]

example := kviz5 0.08 (by norm_num [zmes, delez])

end Evklid.Lekcije.KEM_TEK_OS.RaztopineInMasniDelez
