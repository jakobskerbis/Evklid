/-
vir: content/lessons/KEM-TEK-OS/lastnosti-snovi-in-locevanje-zmesi.md
sha256: c04c9e2f2ee4662cd13dccf3072f2afac29d9a192023565ef4c9992356a04b99
Model: mase v g, prostornine v cm³ (1 mL = 1 cm³), gostota `ρ = m / V` v g/cm³, cene v evrih. Topnost `s` je masa topljenca, ki
nasiti 100 g vode; v `v` gramih vode se od mase `m` raztopi `raztopljeno s v m = min m (s · v / 100)`, izločeni kristali so razlika
raztopljenega pred ohlajanjem in po njem. Topnosti soli v isti vodi sta neodvisni (predpostavka lekcije). Masa raztopine je vsota
mas vode in topljenca. Gostote, topnosti in cene so podatki iz lekcije.
Pravilo lekcije »telo plava na tekočini, ki ima večjo gostoto« je tu definicija `Plava`.
Ni v Leanu: zakaj pravilo o plavanju velja (vzgon), izmerjene gostote, topnosti, vrelišča (podatki), postopki ločevanja in kateri postopek
izkorišča katero lastnost (izkustvo), določitev medenine, simulacija, analogije, vrstni red korakov ločevanja.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_TEK_OS.LastnostiSnoviInLocevanjeZmesi

/-- Gostota telesa z maso `m` in prostornino `V`. -/
noncomputable def gostota (m V : ℝ) : ℝ := m / V

/-- Pravilo iz lekcije: telo z gostoto `ρ` plava na tekočini z gostoto `ρt` natanko tedaj, ko je `ρ < ρt`. -/
def Plava (ρ ρt : ℝ) : Prop := ρ < ρt

/-- Masa snovi, ki se od `m` gramov raztopi v `v` gramih vode pri topnosti `s` (g na 100 g vode). -/
noncomputable def raztopljeno (s v m : ℝ) : ℝ := min m (s * v / 100)

/-- Masa kristalov, ko raztopino iz `m` gramov snovi in `v` gramov vode ohladimo s topnosti `s₁` na topnost `s₂`. -/
noncomputable def kristali (s₁ s₂ v m : ℝ) : ℝ := raztopljeno s₁ v m - raztopljeno s₂ v (raztopljeno s₁ v m)

/-- Gostote na premici naraščajo: voda, aluminij, železo, srebro, zlato; zlato je 1,84-krat gostejše od srebra, zato ima pri enaki
masi manjšo prostornino.
trditev: KEM-TEK-OS/lastnosti-snovi-in-locevanje-zmesi#zlato-srebro
besedilo: »Zlato je skoraj dvakrat gostejše od srebra. Zato zlata verižica pri enaki masi zavzame precej manj prostora kot ponaredek.« -/
theorem zlato_srebro : |19.3 / 10.5 - (1.84 : ℝ)| < 0.005 ∧ (19.3 : ℝ) < 2 * 10.5 ∧
    ∀ m ρ : ℝ, 0 < m → 0 < ρ → ρ < 19.3 → m / 19.3 < m / ρ := by
  refine ⟨by rw [abs_lt]; constructor <;> norm_num, by norm_num, fun m ρ hm hρ h => ?_⟩
  exact div_lt_div_of_pos_left hm hρ h

example := zlato_srebro.2.2 38.6 8.6 (by norm_num) (by norm_num) (by norm_num)

/-- Gostota ni odvisna od velikosti kosa: `k`-kratni kos ima isto gostoto, tudi prerezan (k = 1/2); telesi iste snovi se
razlikujeta v masi v razmerju prostornin.
trditev: KEM-TEK-OS/lastnosti-snovi-in-locevanje-zmesi#lastnost-snovi
besedilo: »Če kos prerežeš, se masa in prostornina razpolovita, gostota ostane.« -/
theorem lastnost_snovi (m V : ℝ) : gostota (m / 2) (V / 2) = gostota m V ∧ ∀ k : ℝ, k ≠ 0 → gostota (k * m) (k * V) = gostota m V := by
  unfold gostota
  refine ⟨?_, fun k hk => mul_div_mul_left _ _ hk⟩
  rw [div_div_div_cancel_right₀ two_ne_zero]

example := (lastnost_snovi 7.9 1).2 1000 (by norm_num)

/-- Po pravilu o gostotah olje (0,9) na vodi (1) plava, železo (7,9) pa ne.
trditev: KEM-TEK-OS/lastnosti-snovi-in-locevanje-zmesi#olje-voda
besedilo: »Olje ($0{,}9\,\mathrm{g/cm^3}$) je levo od vode, zato plava na njej. Železo je desno, zato potone.« -/
theorem olje_voda : Plava 0.9 1 ∧ ¬ Plava 7.9 1 ∧ (0.9 : ℝ) < 1 ∧ (1 : ℝ) < 7.9 := by norm_num [Plava]

/-- Led (0,92) v alkoholu (0,79) ne plava, v vodi (1) pa plava.
trditev: KEM-TEK-OS/lastnosti-snovi-in-locevanje-zmesi#led
besedilo: »Potone. Gostota ledu je večja od gostote alkohola, zato je led na premici desno od alkohola. V vodi pa led plava, ker je voda gostejša od njega.« -/
theorem led : ¬ Plava 0.92 0.79 ∧ Plava 0.92 1 ∧ (0.79 : ℝ) < 0.92 ∧ (0.92 : ℝ) < 1 := by norm_num [Plava]

/-- Pri ohlajanju nasičene raztopine NaCl z 80 °C (topnost 38) na 20 °C (36) se na 100 g vode izločita 2 g.
trditev: KEM-TEK-OS/lastnosti-snovi-in-locevanje-zmesi#nacl-hlajenje
besedilo: »izloči le okoli $2\,\mathrm{g}$ na $100\,\mathrm{g}$ vode« -/
theorem nacl_hlajenje (m : ℝ) (h : 38 ≤ m) : kristali 38 36 100 m = 2 := by
  have h1 : raztopljeno 38 100 m = 38 := by rw [raztopljeno, min_eq_right (by linarith)]; norm_num
  rw [kristali, h1, raztopljeno, min_eq_right (by norm_num)]; norm_num

example := nacl_hlajenje 40 (by norm_num)

/-- Gostota: `ρ = m / V` natanko tedaj, ko je `m = ρ V` (V > 0); pri V = 1 cm³ je gostota kar masa.
trditev: KEM-TEK-OS/lastnosti-snovi-in-locevanje-zmesi#gostota
besedilo: »$$\rho = \frac{m}{V}$$« -/
theorem gostota_obrazec (m V ρ : ℝ) (hV : 0 < V) : (ρ = m / V ↔ m = ρ * V) ∧ gostota m 1 = m :=
  ⟨by rw [eq_div_iff hV.ne', eq_comm], div_one m⟩

example := gostota_obrazec 38.6 2 19.3 (by norm_num)

/-- Nasičena raztopina s topnostjo `s` iz `v` gramov vode: `m_s = s v / 100`, na vsakih 100 g vode je `s` gramov topljenca, masni
delež pa je `s / (100 + s)`, ne glede na količino.
trditev: KEM-TEK-OS/lastnosti-snovi-in-locevanje-zmesi#nasicena
besedilo: »Pri raztopinah velja, da se masa ohrani: masa raztopine je vsota mase vode in mase topljenca, $m_r = m_v + m_s$. Delež topljenca v raztopini je **masni delež** $w = \frac{m_s}{m_r}$. V nasičeni raztopini je na vsakih $100\,\mathrm{g}$ vode toliko gramov topljenca, kolikor znaša topnost.« -/
theorem nasicena (s v mr ms w : ℝ) (hs : 0 ≤ s) (hv : 0 < v) (h1 : ms = s * v / 100) (h2 : mr = v + ms) (h3 : ms = w * mr) :
    mr = v + ms ∧ w = ms / mr ∧ ms / v * 100 = s ∧ w = s / (100 + s) := by
  have hms : 0 ≤ ms := by rw [h1]; positivity
  have hr : 0 < mr := by rw [h2]; positivity
  have hw : w = ms / mr := by rw [eq_div_iff hr.ne', h3]
  refine ⟨h2, hw, by rw [h1]; field_simp, ?_⟩
  have h0 : 100 + s ≠ 0 := by positivity
  rw [hw, div_eq_div_iff hr.ne' h0, h2, h1]; ring

example := nasicena 36 250 340 90 (90 / 340) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 1, obrazec: prostornina je dvig gladine, gostota pa `m / (V₂ - V₁)`; velja `m = ρ (V₂ - V₁)`.
trditev: KEM-TEK-OS/lastnosti-snovi-in-locevanje-zmesi#primer1-obrazec
besedilo: »$V = V_2 - V_1$, nato $\rho = \dfrac{m}{V}$« -/
theorem primer1_obrazec (m V V₁ V₂ ρ : ℝ) (hV : 0 < V) (h1 : V₁ + V = V₂) (h2 : m = ρ * V) :
    V = V₂ - V₁ ∧ ρ = m / V ∧ ρ = m / (V₂ - V₁) := by
  have h3 : V = V₂ - V₁ := by linarith
  have h4 := (gostota_obrazec m V ρ hV).1.2 h2
  exact ⟨h3, h4, by rw [← h3]; exact h4⟩

example := primer1_obrazec 9 4.5 50 54.5 2 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 1, korak 1: dvig gladine s 50,0 na 54,5 mL pomeni 4,5 cm³.
trditev: KEM-TEK-OS/lastnosti-snovi-in-locevanje-zmesi#primer1-prostornina
besedilo: »Prostornina verižice je dvig gladine: $54{,}5 - 50{,}0 = 4{,}5\,\mathrm{mL} = 4{,}5\,\mathrm{cm^3}$.« -/
theorem primer1_prostornina (V : ℝ) (h : 50.0 + V = 54.5) : V = 54.5 - 50.0 ∧ V = 4.5 := by
  constructor <;> linarith

example := primer1_prostornina 4.5 (by norm_num)

/-- Primer 1, korak 2: gostota verižice je približno 8,6 g/cm³.
trditev: KEM-TEK-OS/lastnosti-snovi-in-locevanje-zmesi#primer1-gostota
besedilo: »Gostota: $\rho = \frac{38{,}6\,\mathrm{g}}{4{,}5\,\mathrm{cm^3}} \approx 8{,}6\,\mathrm{g/cm^3}$.« -/
theorem primer1_gostota (V : ℝ) (h : 50.0 + V = 54.5) : gostota 38.6 V = 38.6 / 4.5 ∧ |gostota 38.6 V - 8.6| < 0.05 := by
  rw [(primer1_prostornina V h).2, gostota]
  exact ⟨rfl, by rw [abs_lt]; constructor <;> norm_num⟩

example := primer1_gostota 4.5 (by norm_num)

/-- Primer 1, korak 3: gostota je med železom (7,9) in srebrom (10,5); zlata verižica z isto maso bi imela 2 cm³.
trditev: KEM-TEK-OS/lastnosti-snovi-in-locevanje-zmesi#primer1-zlato
besedilo: »Na premici je to med železom in srebrom, daleč od zlata. Zlata verižica z enako maso bi imela le $\frac{38{,}6}{19{,}3} = 2\,\mathrm{cm^3}$.« -/
theorem primer1_zlato (V : ℝ) (hV : 0 < V) : (7.9 : ℝ) < 38.6 / 4.5 ∧ (38.6 / 4.5 : ℝ) < 10.5 ∧ (38.6 / 4.5 : ℝ) < 19.3 ∧
    (38.6 / 19.3 : ℝ) = 2 ∧ (gostota 38.6 V = 19.3 ↔ V = 2) := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, ?_⟩
  rw [gostota, div_eq_iff hV.ne']
  constructor <;> intro h <;> linarith

example := primer1_zlato 2 (by norm_num)

/-- Primer 2, obrazec: v `m_v` gramih vode se pri topnosti 36 raztopi največ `m_v / 100 · 36` gramov soli.
trditev: KEM-TEK-OS/lastnosti-snovi-in-locevanje-zmesi#primer2-obrazec
besedilo: »$m_s = \dfrac{m_v}{100\,\mathrm{g}} \cdot 36\,\mathrm{g}$, $m_r = m_v + m_s$, $w = \dfrac{m_s}{m_r}$« -/
theorem primer2_obrazec (mv ms mr w m : ℝ) (hv : 0 < mv) (hm : mv / 100 * 36 ≤ m) (h1 : ms = raztopljeno 36 mv m)
    (h2 : mr = mv + ms) (h3 : ms = w * mr) : ms = mv / 100 * 36 ∧ mr = mv + ms ∧ w = ms / mr := by
  have h4 : ms = mv / 100 * 36 := by rw [h1, raztopljeno, min_eq_right (by linarith)]; ring
  have hr : 0 < mr := by rw [h2, h4]; positivity
  exact ⟨h4, h2, by rw [eq_div_iff hr.ne', h3]⟩

example := primer2_obrazec 250 90 340 (90 / 340) 1000 (by norm_num) (by norm_num)
  (by rw [raztopljeno, min_eq_right (by norm_num)]; norm_num) (by norm_num) (by norm_num)

/-- Primer 2, korak 1: od 1000 g soli se v 250 g vode raztopi 36 · 2,5 = 90 g.
trditev: KEM-TEK-OS/lastnosti-snovi-in-locevanje-zmesi#primer2-sol
besedilo: »Vode je $2{,}5$-krat več kot $100\,\mathrm{g}$, zato se raztopi $2{,}5$-krat več soli: $36 \cdot 2{,}5 = 90\,\mathrm{g}$.« -/
theorem primer2_sol : (250 / 100 : ℝ) = 2.5 ∧ raztopljeno 36 250 1000 = 36 * 2.5 ∧ (36 * 2.5 : ℝ) = 90 := by
  refine ⟨by norm_num, by rw [raztopljeno, min_eq_right (by norm_num)]; norm_num, by norm_num⟩

/-- Primer 2, korak 2: 90 g soli po 0,60 € na 1000 g stane 0,054 €, približno 5 centov.
trditev: KEM-TEK-OS/lastnosti-snovi-in-locevanje-zmesi#primer2-cena
besedilo: »Cena: $\frac{90}{1000} \cdot 0{,}60\,€ = 0{,}054\,€$, okoli $5$ centov.« -/
theorem primer2_cena (c : ℝ) (h : c / 90 = 0.60 / 1000) : c = 90 / 1000 * 0.60 ∧ c = 0.054 ∧ |c * 100 - 5| < 0.5 := by
  have h1 : c = 0.054 := by linarith
  refine ⟨by rw [h1]; norm_num, h1, by rw [h1, abs_lt]; constructor <;> norm_num⟩

example := primer2_cena 0.054 (by norm_num)

/-- Primer 2, korak 3: masa slanice je 340 g.
trditev: KEM-TEK-OS/lastnosti-snovi-in-locevanje-zmesi#primer2-raztopina
besedilo: »Masa raztopine: $250 + 90 = 340\,\mathrm{g}$, saj se masa pri raztapljanju ohrani.« -/
theorem primer2_raztopina : 250 + raztopljeno 36 250 1000 = 250 + 90 ∧ (250 + 90 : ℝ) = 340 := by
  rw [primer2_sol.2.1]; norm_num

/-- Primer 2, korak 4: masni delež soli je približno 0,265 = 26,5 %.
trditev: KEM-TEK-OS/lastnosti-snovi-in-locevanje-zmesi#primer2-delez
besedilo: »Masni delež: $w = \frac{90}{340} \approx 0{,}265 = 26{,}5\,\%$.« -/
theorem primer2_delez (w : ℝ) (h : 90 = w * 340) : w = 90 / 340 ∧ |w - 0.265| < 0.0005 ∧ (0.265 : ℝ) = 26.5 / 100 := by
  have h1 : w = 90 / 340 := by linarith
  refine ⟨h1, by rw [h1, abs_lt]; constructor <;> norm_num, by norm_num⟩

example := primer2_delez (90 / 340) (by norm_num)

/-- Primer 3, obrazec: iz 100 g vode se izloči raztopljena masa minus topnost pri nižji temperaturi, če je raztopljenega vsaj
toliko, kot je ta topnost (sicer se ne izloči nič).
trditev: KEM-TEK-OS/lastnosti-snovi-in-locevanje-zmesi#primer3-obrazec
besedilo: »masa kristalov $=$ raztopljena masa $-$ topnost pri nižji temperaturi (za $100\,\mathrm{g}$ vode, če je raztopljenega vsaj toliko)« -/
theorem primer3_obrazec (s₁ s₂ m : ℝ) (h : m ≤ s₁) : raztopljeno s₁ 100 m = m ∧ (s₂ ≤ m → kristali s₁ s₂ 100 m = m - s₂) ∧
    (m ≤ s₂ → kristali s₁ s₂ 100 m = 0) := by
  have h1 : raztopljeno s₁ 100 m = m := by rw [raztopljeno, min_eq_left (by linarith)]
  refine ⟨h1, fun h2 => ?_, fun h2 => ?_⟩
  · rw [kristali, h1, raztopljeno, min_eq_right (by linarith)]; ring
  · rw [kristali, h1, raztopljeno, min_eq_left (by linarith), sub_self]

example := (primer3_obrazec 169 32 150 (by norm_num)).2.1 (by norm_num)

/-- Primer 3, korak 1: pri 80 °C se raztopi vse (150 < 169 in 10 < 38).
trditev: KEM-TEK-OS/lastnosti-snovi-in-locevanje-zmesi#primer3-raztopi
besedilo: »Pri $80\,°\mathrm{C}$ se raztopi vse: $150 < 169$ in $10 < 38$.« -/
theorem primer3_raztopi : (150 : ℝ) < 169 ∧ (10 : ℝ) < 38 ∧ raztopljeno 169 100 150 = 150 ∧ raztopljeno 38 100 10 = 10 :=
  ⟨by norm_num, by norm_num, (primer3_obrazec 169 32 150 (by norm_num)).1, (primer3_obrazec 38 36 10 (by norm_num)).1⟩

/-- Primer 3, korak 2: izloči se 150 - 32 = 118 g KNO₃.
trditev: KEM-TEK-OS/lastnosti-snovi-in-locevanje-zmesi#primer3-kristali
besedilo: »Pri $20\,°\mathrm{C}$ voda zadrži le $32\,\mathrm{g}$ $\mathrm{KNO_3}$, zato se izloči $150 - 32 = 118\,\mathrm{g}$.« -/
theorem primer3_kristali : raztopljeno 32 100 150 = 32 ∧ kristali 169 32 100 150 = 150 - 32 ∧ (150 - 32 : ℝ) = 118 := by
  refine ⟨by rw [raztopljeno, min_eq_right (by norm_num)]; norm_num,
    (primer3_obrazec 169 32 150 (by norm_num)).2.1 (by norm_num), by norm_num⟩

/-- Primer 3, korak 3: NaCl ostane raztopljen, ker je 10 < 36; med kristali ga ni.
trditev: KEM-TEK-OS/lastnosti-snovi-in-locevanje-zmesi#primer3-nacl
besedilo: »$\mathrm{NaCl}$ ostane raztopljen, ker je $10\,\mathrm{g}$ manj od $36\,\mathrm{g}$. Kristali so zato čisti.« -/
theorem primer3_nacl : (10 : ℝ) < 36 ∧ kristali 38 36 100 10 = 0 :=
  ⟨by norm_num, (primer3_obrazec 38 36 10 (by norm_num)).2.2 (by norm_num)⟩

/-- Primer 3, korak 4: 118 g kristalov po 6 € na 100 g je vrednih 7,08 €.
trditev: KEM-TEK-OS/lastnosti-snovi-in-locevanje-zmesi#primer3-vrednost
besedilo: »Vrednost: $\frac{118}{100} \cdot 6\,€ = 7{,}08\,€$.« -/
theorem primer3_vrednost (c : ℝ) (h : c / kristali 169 32 100 150 = 6 / 100) : c = 118 / 100 * 6 ∧ c = 7.08 := by
  rw [primer3_kristali.2.1] at h
  norm_num at h
  constructor <;> linarith

example := primer3_vrednost 7.08 (by rw [primer3_kristali.2.1]; norm_num)

/-- Primer 3, odgovor: 118 g kristalov, vrednih približno 7 €, v raztopini ostane 32 g KNO₃.
trditev: KEM-TEK-OS/lastnosti-snovi-in-locevanje-zmesi#primer3-odgovor
besedilo: »Odgovor: Tim dobi $118\,\mathrm{g}$ čistega $\mathrm{KNO_3}$, vrednega približno $7\,€$. Nečistoča in $32\,\mathrm{g}$ $\mathrm{KNO_3}$ ostanejo v raztopini.« -/
theorem primer3_odgovor : kristali 169 32 100 150 = 118 ∧ |118 / 100 * 6 - (7 : ℝ)| < 0.5 ∧
    150 - kristali 169 32 100 150 = 32 ∧ 10 - kristali 38 36 100 10 = 10 := by
  rw [primer3_kristali.2.1, primer3_nacl.2]
  refine ⟨by norm_num, by rw [abs_lt]; constructor <;> norm_num, by norm_num, by norm_num⟩

/-- Primer 4, obrazec: zmes je vsota železa, peska in soli, zato je sol razlika; masni delež je `m(sol) / m(zmes)`.
trditev: KEM-TEK-OS/lastnosti-snovi-in-locevanje-zmesi#primer4-obrazec
besedilo: »$m(\text{sol}) = m_\text{zmes} - m(\mathrm{Fe}) - m(\text{pesek})$, $w = \dfrac{m(\text{sol})}{m_\text{zmes}}$« -/
theorem primer4_obrazec (z fe p s w : ℝ) (hz : 0 < z) (h : z = fe + p + s) (hw : s = w * z) :
    s = z - fe - p ∧ w = s / z := by
  exact ⟨by linarith, by rw [eq_div_iff hz.ne', hw]⟩

example := primer4_obrazec 50 8 30 12 0.24 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 4, odgovor: soli je 12 g, delež 24 %.
trditev: KEM-TEK-OS/lastnosti-snovi-in-locevanje-zmesi#primer4-odgovor
besedilo: »$m(\text{sol}) = 50 - 8 - 30 = 12\,\mathrm{g}$, $w = \frac{12}{50} = 0{,}24 = 24\,\%$« -/
theorem primer4_odgovor (s w : ℝ) (h : 50 = 8 + 30 + s) (hw : s = w * 50) :
    s = 50 - 8 - 30 ∧ s = 12 ∧ w = 12 / 50 ∧ w = 0.24 ∧ w = 24 / 100 := by
  have h1 : s = 12 := by linarith
  refine ⟨by linarith, h1, by linarith, by linarith, by linarith⟩

example := primer4_odgovor 12 0.24 (by norm_num) (by norm_num)

/-- Napaka »težji predmet ima večjo gostoto«: iz mase same gostote ne primerjamo; obstajata telesi, kjer je težje redkejše.
trditev: KEM-TEK-OS/lastnosti-snovi-in-locevanje-zmesi#napaka-tezji
besedilo: »»Težji predmet ima večjo gostoto.«** Velik kos lesa je težji od kovanca, a ima manjšo gostoto. Gostota je masa na enoto prostornine, zato primerjaš $\frac{m}{V}$, ne samih mas« -/
theorem napaka_tezji : ¬ ∀ m₁ V₁ m₂ V₂ : ℝ, 0 < V₁ → 0 < V₂ → m₁ < m₂ → gostota m₁ V₁ < gostota m₂ V₂ := by
  intro h
  have := h 8 1 600 1000 (by norm_num) (by norm_num) (by norm_num)
  norm_num [gostota] at this

/-- Napaka »topnost na 100 g raztopine«: 36 g soli na 100 g vode je 136 g raztopine; v 100 g raztopine je soli manj kot 36 g.
trditev: KEM-TEK-OS/lastnosti-snovi-in-locevanje-zmesi#napaka-topnost
besedilo: »**Topnost na $100\,\mathrm{g}$ raztopine.** Topnost $36\,\mathrm{g}$ velja za $100\,\mathrm{g}$ **vode**, kar da $136\,\mathrm{g}$ raztopine. Kdor misli, da je v $100\,\mathrm{g}$ raztopine $36\,\mathrm{g}$ soli, dobi preveč soli.« -/
theorem napaka_topnost (x : ℝ) (h : x / 100 = 36 / 136) : (100 + 36 : ℝ) = 136 ∧ x < 36 := by
  constructor <;> linarith

example := napaka_topnost (3600 / 136) (by norm_num)

/-- Masa raztopine je vsota mas, zato pri raztapljanju nič ne izgine: `m_s = m_r - m_v` in `m_r > m_v`.
trditev: KEM-TEK-OS/lastnosti-snovi-in-locevanje-zmesi#napaka-izgine
besedilo: »**»Pri raztapljanju snov izgine.«** Sol se le razprši med molekule vode. Masa raztopine je vsota mas, $m_r = m_v + m_s$.« -/
theorem napaka_izgine (mv ms mr : ℝ) (hs : 0 < ms) (h : mr - mv = ms) : mr = mv + ms ∧ mv < mr := by
  constructor <;> linarith

example := napaka_izgine 250 90 340 (by norm_num) (by norm_num)

/-- Povzetek: `ρ = m / V` je lastnost snovi, ker je pri vseh kosih z maso `m = ρ V` enaka.
trditev: KEM-TEK-OS/lastnosti-snovi-in-locevanje-zmesi#povzetek-gostota
besedilo: »Gostota $\rho = \frac{m}{V}$ (v $\mathrm{g/cm^3}$) je lastnost snovi.« -/
theorem povzetek_gostota (ρ V₁ V₂ : ℝ) (h₁ : 0 < V₁) (h₂ : 0 < V₂) : gostota (ρ * V₁) V₁ = ρ ∧ gostota (ρ * V₁) V₁ = gostota (ρ * V₂) V₂ := by
  unfold gostota
  rw [mul_div_cancel_right₀ _ h₁.ne', mul_div_cancel_right₀ _ h₂.ne']
  exact ⟨rfl, rfl⟩

example := povzetek_gostota 7.9 1 1000 (by norm_num) (by norm_num)

/-- Povzetek: kristali so raztopljena masa minus topnost pri nižji temperaturi (nasičena raztopina iz 100 g vode).
trditev: KEM-TEK-OS/lastnosti-snovi-in-locevanje-zmesi#povzetek-kristali
besedilo: »Kristali pri hlajenju: raztopljena masa minus topnost pri nižji temperaturi.« -/
theorem povzetek_kristali (s₁ s₂ : ℝ) (h : s₂ ≤ s₁) : kristali s₁ s₂ 100 s₁ = s₁ - s₂ :=
  (primer3_obrazec s₁ s₂ s₁ le_rfl).2.1 h

example := povzetek_kristali 110 32 (by norm_num)

/-- Povzetek: `m_r = m_v + m_s` in `w = m_s / m_r`; delež je med 0 in 1.
trditev: KEM-TEK-OS/lastnosti-snovi-in-locevanje-zmesi#povzetek-delez
besedilo: »$m_r = m_v + m_s$, masni delež $w = \frac{m_s}{m_r}$.« -/
theorem povzetek_delez (mv ms mr w : ℝ) (hv : 0 < mv) (hs : 0 < ms) (h : mr - mv = ms) (hw : ms = w * mr) :
    mr = mv + ms ∧ w = ms / mr ∧ 0 < w ∧ w < 1 := by
  have h1 : mr = mv + ms := by linarith
  have hr : 0 < mr := by rw [h1]; positivity
  have h2 : w = ms / mr := by rw [eq_div_iff hr.ne', hw]
  refine ⟨h1, h2, by rw [h2]; positivity, by rw [h2, div_lt_one hr]; linarith⟩

example := povzetek_delez 250 90 340 (90 / 340) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 2, napačni odgovor 110 g: to je raztopljena masa pri 60 °C; 32 g ostane raztopljenih.
trditev: KEM-TEK-OS/lastnosti-snovi-in-locevanje-zmesi#kviz2-vse
besedilo: »To je vsa raztopljena masa pri $60\,°\mathrm{C}$. Del ($32\,\mathrm{g}$) ostane raztopljen tudi pri $20\,°\mathrm{C}$.« -/
theorem kviz2_vse : raztopljeno 110 100 110 = 110 ∧ raztopljeno 32 100 110 = 32 ∧ kristali 110 32 100 110 ≠ 110 := by
  refine ⟨(primer3_obrazec 110 32 110 le_rfl).1, by rw [raztopljeno, min_eq_right (by norm_num)]; norm_num, ?_⟩
  rw [povzetek_kristali 110 32 (by norm_num)]; norm_num

/-- Kviz 2, napačni odgovor 32 g: to ostane raztopljeno, kristali so razlika 110 - 32.
trditev: KEM-TEK-OS/lastnosti-snovi-in-locevanje-zmesi#kviz2-ostane
besedilo: »To ostane raztopljeno pri $20\,°\mathrm{C}$. Kristali so razlika $110 - 32$.« -/
theorem kviz2_ostane : raztopljeno 32 100 110 = 32 ∧ kristali 110 32 100 110 = 110 - 32 ∧ (110 - 32 : ℝ) ≠ 32 :=
  ⟨kviz2_vse.2.1, povzetek_kristali 110 32 (by norm_num), by norm_num⟩

/-- Kviz 2, napačni odgovor 142 g: vsota topnosti namesto razlike.
trditev: KEM-TEK-OS/lastnosti-snovi-in-locevanje-zmesi#kviz2-vsota
besedilo: »Topnosti si seštel. Kristali so razlika: raztopljeno prej minus raztopljeno potem.« -/
theorem kviz2_vsota : (110 + 32 : ℝ) = 142 ∧ kristali 110 32 100 110 = 110 - 32 ∧ (110 - 32 : ℝ) ≠ 142 :=
  ⟨by norm_num, povzetek_kristali 110 32 (by norm_num), by norm_num⟩

/-- Kviz 2: izloči se 110 - 32 = 78 g kristalov.
trditev: KEM-TEK-OS/lastnosti-snovi-in-locevanje-zmesi#kviz2
besedilo: »Pri $60\,°\mathrm{C}$ je raztopljenih $110\,\mathrm{g}$, pri $20\,°\mathrm{C}$ voda zadrži $32\,\mathrm{g}$: izloči se $110 - 32 = 78\,\mathrm{g}$.« -/
theorem kviz2 : raztopljeno 110 100 110 = 110 ∧ raztopljeno 32 100 110 = 32 ∧ kristali 110 32 100 110 = 110 - 32 ∧
    (110 - 32 : ℝ) = 78 :=
  ⟨kviz2_vse.1, kviz2_vse.2.1, povzetek_kristali 110 32 (by norm_num), by norm_num⟩

/-- Kviz 4: račun 3,4 · 36 = 122,4 je pravilen, a sloni na napačnem deležu 36/100 (pravi je 36/136).
trditev: KEM-TEK-OS/lastnosti-snovi-in-locevanje-zmesi#kviz4-racun
besedilo: »Račun $3{,}4 \cdot 36$ je pravilen, a sloni na napačnem koraku 2.« -/
theorem kviz4_racun : (340 / 100 : ℝ) = 3.4 ∧ (3.4 * 36 : ℝ) = 122.4 ∧ (36 / 100 : ℝ) ≠ 36 / (100 + 36) := by norm_num

/-- Kviz 4: 340 g nasičene raztopine vsebuje 90 g soli, 122,4 g je preveč.
trditev: KEM-TEK-OS/lastnosti-snovi-in-locevanje-zmesi#kviz4-prevelik
besedilo: »Rezultat $122{,}4\,\mathrm{g}$ je prevelik: $340\,\mathrm{g}$ raztopine vsebuje $90\,\mathrm{g}$ soli.« -/
theorem kviz4_prevelik (v s : ℝ) (h1 : v + s = 340) (h2 : s = 36 * v / 100) : s = 90 ∧ s < 122.4 := by
  constructor <;> linarith

example := kviz4_prevelik 250 90 (by norm_num) (by norm_num)

/-- Kviz 4: 100 g vode in 36 g soli je 136 g raztopine; v 340 g je 340/136 · 36 = 90 g soli.
trditev: KEM-TEK-OS/lastnosti-snovi-in-locevanje-zmesi#kviz4
besedilo: »$100\,\mathrm{g}$ vode in $36\,\mathrm{g}$ soli dasta $136\,\mathrm{g}$ raztopine. V $340\,\mathrm{g}$ raztopine je $\frac{340}{136} \cdot 36 = 90\,\mathrm{g}$ soli.« -/
theorem kviz4 (v s : ℝ) : (100 + 36 : ℝ) = 136 ∧ (340 / 136 * 36 : ℝ) = 90 ∧
    (v + s = 340 ∧ s = 36 * v / 100 ↔ v = 250 ∧ s = 340 / 136 * 36) := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith

end Evklid.Lekcije.KEM_TEK_OS.LastnostiSnoviInLocevanjeZmesi
