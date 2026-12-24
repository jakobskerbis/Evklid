/-
vir: content/lessons/KEM-OS-8/snovi-in-njihove-lastnosti.md
sha256: 079ce54598adefbfb625ec53cc446f15f41f2c155e5a3b8d79e81352d0ffa2f3
Model: mase (g, mg) in prostornine (mL, L) so realna števila. Raztopina je homogena, zato je masa soli `m = k · V` z istim `k` za vsako
prostornino iste vode; pravilo za m₂ je iz tega izpeljano. Ločevanje zmesi: masa zmesi je vsota mas sestavin (masa se ohrani).
Ni v Leanu: lastnosti snovi (gostota, topnost, magnetnost, vrelišče), razvrščanje na zmesi in čiste snovi, izbira postopka ločevanja,
fizikalne in kemijske spremembe, »približno pol čajne žličke«, da je slanost povsod enaka, simulacije, zgodbe.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_OS_8.SnoviInNjihoveLastnosti

/-- Ista voda, ista vsebnost soli `k`: iz m₁ = k V₁ in m₂ = k V₂ sledi obrazec za m₂.
trditev: KEM-OS-8/snovi-in-njihove-lastnosti#sorazmernost
besedilo: »Masa soli je premo sorazmerna s prostornino vode: $m_2 = m_1 \cdot \dfrac{V_2}{V_1}$« -/
theorem sorazmernost (k m1 m2 V1 V2 : ℝ) (hV : V1 ≠ 0) (h1 : m1 = k * V1) (h2 : m2 = k * V2) : m2 = m1 * (V2 / V1) := by
  rw [h1, h2]; field_simp

example := sorazmernost 0.036 9 72 250 2000 (by norm_num) (by norm_num) (by norm_num)

/-- Pretvorba: 1 L = 1000 mL, zato 2 L = 2000 mL.
trditev: KEM-OS-8/snovi-in-njihove-lastnosti#primer1-enote
besedilo: »Enoti poenotimo: $2\,\mathrm{L} = 2000\,\mathrm{mL}$.« -/
theorem primer1_enote (mL L : ℝ) (h : L = 1000 * mL) : 2 * L = 2000 * mL := by rw [h]; ring

example := primer1_enote 1 1000 (by norm_num)

/-- Primer 1: vode je 8-krat več.
trditev: KEM-OS-8/snovi-in-njihove-lastnosti#primer1-krat
besedilo: »Kolikokrat več vode: $\dfrac{2000\,\mathrm{mL}}{250\,\mathrm{mL}} = 8$.« -/
theorem primer1_krat : (2000 / 250 : ℝ) = 8 ∧ (2000 : ℝ) = 8 * 250 := by norm_num

/-- Primer 1: 250 mL da 9 g, zato 2000 mL da 8-krat toliko, 72 g.
trditev: KEM-OS-8/snovi-in-njihove-lastnosti#primer1-masa
besedilo: »Zato je tudi soli $8$-krat več: $m_2 = 9\,\mathrm{g} \cdot 8 = 72\,\mathrm{g}$.« -/
theorem primer1_masa (k m2 : ℝ) (h1 : 9 = k * 250) (h2 : m2 = k * 2000) : m2 = 9 * 8 ∧ m2 = 72 := by
  constructor <;> linarith

example := primer1_masa 0.036 72 (by norm_num) (by norm_num)

/-- Primer 1, odgovor: iz 2 L (2000 mL) vode ostane 72 g, če iz 250 mL ostane 9 g.
trditev: KEM-OS-8/snovi-in-njihove-lastnosti#primer1-odgovor
besedilo: »z izparevanjem $2\,\mathrm{L}$ morske vode dobiš $72\,\mathrm{g}$ soli.« -/
theorem primer1_odgovor (k L m2 : ℝ) (h1 : 9 = k * 250) (hL : L = 1000) (h2 : m2 = k * (2 * L)) : m2 = 72 := by
  rw [h2, hL]; linarith

example := primer1_odgovor 0.036 1000 72 (by norm_num) rfl (by norm_num)

/-- Masa zmesi je vsota mas, zato je masa soli razlika, delež soli in delež peska pa skupaj dasta 1.
trditev: KEM-OS-8/snovi-in-njihove-lastnosti#obrazec-delez
besedilo: »$m_\text{soli} = m_\text{zmesi} - m_\text{peska}$, delež $= \dfrac{m_\text{soli}}{m_\text{zmesi}}$« -/
theorem obrazec_delez (sol pesek zmes : ℝ) (h : zmes = sol + pesek) (hz : 0 < zmes) :
    sol = zmes - pesek ∧ sol / zmes = 1 - pesek / zmes := by
  refine ⟨by linarith, ?_⟩
  field_simp; linarith

example := obrazec_delez 18 32 50 (by norm_num) (by norm_num)

/-- Primer 2: masa soli.
trditev: KEM-OS-8/snovi-in-njihove-lastnosti#primer2-masa
besedilo: »Masa se pri ločevanju ne izgubi, zato: $m_\text{soli} = 50\,\mathrm{g} - 32\,\mathrm{g} = 18\,\mathrm{g}$.« -/
theorem primer2_masa (sol : ℝ) (h : sol + 32 = 50) : sol = 50 - 32 ∧ sol = 18 := by constructor <;> linarith

example := primer2_masa 18 (by norm_num)

/-- Primer 2: delež 18/50 = 0,36, torej 36 odstotkov.
trditev: KEM-OS-8/snovi-in-njihove-lastnosti#primer2-delez
besedilo: »Delež: $\dfrac{18\,\mathrm{g}}{50\,\mathrm{g}} = 0{,}36 = 36\,\%$.« -/
theorem primer2_delez : (18 / 50 : ℝ) = 0.36 ∧ (0.36 : ℝ) = 36 / 100 := by norm_num

/-- Primer 2, odgovor.
trditev: KEM-OS-8/snovi-in-njihove-lastnosti#primer2-odgovor
besedilo: »dobiš $18\,\mathrm{g}$ soli, ki je bila $36\,\%$ zmesi.« -/
theorem primer2_odgovor (sol : ℝ) (h : sol + 32 = 50) : sol = 18 ∧ sol / 50 = 36 / 100 := by
  have : sol = 18 := by linarith
  rw [this]; norm_num

example := primer2_odgovor 18 (by norm_num)

/-- Ostanek na liter `r` je masa v enem litru; masa v `V` litrih je r · V.
trditev: KEM-OS-8/snovi-in-njihove-lastnosti#ostanek
besedilo: »masa ostanka $=$ (ostanek na liter) $\cdot$ prostornina« -/
theorem ostanek (r V m : ℝ) (hV : V ≠ 0) (h : r = m / V) : m = r * V := by rw [h]; field_simp

example := ostanek 300 1.5 450 (by norm_num) (by norm_num)

/-- Primer 3: 450 mg v plastenki, 2700 mg = 2,7 g v paketu (1 g = 1000 mg).
trditev: KEM-OS-8/snovi-in-njihove-lastnosti#primer3
besedilo: »V eni plastenki: $300\,\mathrm{mg/L} \cdot 1{,}5\,\mathrm{L} = 450\,\mathrm{mg}$. V paketu: $6 \cdot 450\,\mathrm{mg} = 2700\,\mathrm{mg} = 2{,}7\,\mathrm{g}$« -/
theorem primer3 (mg g : ℝ) (h : g = 1000 * mg) :
    300 * 1.5 * mg = 450 * mg ∧ 6 * (450 * mg) = 2700 * mg ∧ 2700 * mg = 2.7 * g := by
  refine ⟨by ring, by ring, by rw [h]; ring⟩

example := primer3 1 1000 (by norm_num)

/-- Izziv, korak 1: brez 15 g opilkov ostane 85 g soli in peska.
trditev: KEM-OS-8/snovi-in-njihove-lastnosti#izziv-magnet
besedilo: »Ostane $100\,\mathrm{g} - 15\,\mathrm{g} = 85\,\mathrm{g}$ soli in peska« -/
theorem izziv_magnet (zelezo pesek sol : ℝ) (h : zelezo + pesek + sol = 100) (h1 : zelezo = 15) :
    sol + pesek = 100 - 15 ∧ sol + pesek = 85 := by constructor <;> linarith

example := izziv_magnet 15 60 25 (by norm_num) rfl

/-- Izziv, korak 4: masa soli 25 g.
trditev: KEM-OS-8/snovi-in-njihove-lastnosti#izziv-sol
besedilo: »Ostane sol: $85\,\mathrm{g} - 60\,\mathrm{g} = 25\,\mathrm{g}$« -/
theorem izziv_sol (pesek sol : ℝ) (h : sol + pesek = 85) (h1 : pesek = 60) : sol = 85 - 60 ∧ sol = 25 := by
  constructor <;> linarith

example := izziv_sol 60 25 (by norm_num) rfl

/-- Izziv, korak 5: vsota vseh treh mas.
trditev: KEM-OS-8/snovi-in-njihove-lastnosti#izziv-vsota
besedilo: »$15\,\mathrm{g} + 60\,\mathrm{g} + 25\,\mathrm{g} = 100\,\mathrm{g}$« -/
theorem izziv_vsota : (15 + 60 + 25 : ℝ) = 100 := by norm_num

/-- Napačen odgovor 4 g: 38/10 = 3,8; pri 10 L je soli več kot pri 1 L, ker je k > 0.
trditev: KEM-OS-8/snovi-in-njihove-lastnosti#kviz-deljenje
besedilo: »Tako dobiš, če $38\,\mathrm{g}$ deliš z $10$. Več vode pomeni več soli, zato množiš.« -/
theorem kviz_deljenje (k V W : ℝ) (hk : 0 < k) (h : V < W) : k * V < k * W ∧ (38 / 10 : ℝ) = 3.8 ∧ (3.8 : ℝ) < 38 :=
  ⟨mul_lt_mul_of_pos_left h hk, by norm_num, by norm_num⟩

example := kviz_deljenje 38 1 10 (by norm_num) (by norm_num)

/-- 38 g je sol enega litra; deset litrov je da desetkrat toliko, kar ni 38 g.
trditev: KEM-OS-8/snovi-in-njihove-lastnosti#kviz-en-liter
besedilo: »To je sol iz enega litra, ne iz desetih.« -/
theorem kviz_en_liter (k : ℝ) (h : k * 1 = 38) : k * 10 ≠ 38 ∧ k * 10 = 10 * 38 := by
  constructor
  · intro h2; linarith
  · linarith

example := kviz_en_liter 38 (by norm_num)

/-- Sol v 10 litrih: 380 g, na stotice zaokroženo 400 g (odmik pod 50 g).
trditev: KEM-OS-8/snovi-in-njihove-lastnosti#kviz-sol
besedilo: »$10 \cdot 38\,\mathrm{g} = 380\,\mathrm{g}$, kar je približno $400\,\mathrm{g}$.« -/
theorem kviz_sol (k : ℝ) (h : k * 1 = 38) : k * 10 = 10 * 38 ∧ k * 10 = 380 ∧ |k * 10 - 400| < 50 := by
  have : k = 38 := by linarith
  rw [this]; norm_num [abs_lt]

example := kviz_sol 38 (by norm_num)

end Evklid.Lekcije.KEM_OS_8.SnoviInNjihoveLastnosti
