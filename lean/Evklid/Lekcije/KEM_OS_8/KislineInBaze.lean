/-
vir: content/lessons/KEM-OS-8/kisline-in-baze.md
sha256: 0baab6246860349f3df2ca5e007e409cf4d718f5d3a3a88850a6bdad2add1506
Model: raztopino opisuje koncentracija oksonijevih ionov `c > 0` (mol/L), `pH c = -log₁₀ c`; nevtralna je tista s toliko ioni kot čista voda
pri 25 °C (10⁻⁷), kisla ima ionov več, bazična manj; pravila s pH 7 so iz tega izpeljana. Lakmus in fenolftalein sta funkciji vrste
raztopine po tabeli lekcije (podatek); kaj sme učenec iz barv sklepati, je dokazano. Formula snovi: število atomov vsakega elementa.
Ni v Leanu: da ima indikator v resnici take barve (in območje preskoka), katere snovi so kisline ali baze (voda, metan, amonijak),
lastnosti, jedkost, penjenje na apnencu, prevodnost, varnost, nastanek kislin in baz iz oksidov kot dejstvo, zgodbe, simulacija.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_OS_8.KislineInBaze

/-- Kemijski elementi, ki nastopajo v lekciji. -/
inductive El
  | H | O | Na

/-- Formula snovi: koliko atomov vsakega elementa je v enem delcu (molekuli ali formulski enoti). -/
abbrev Snov := El → ℕ

/-- Število atomov elementa `e` na eni strani enačbe s koeficienti. -/
def atomi (s : List (ℕ × Snov)) (e : El) : ℕ := (s.map fun p => p.1 * p.2 e).sum

/-- Enačba je urejena: vsak element ima na obeh straneh enako število atomov. -/
def Urejena (L D : List (ℕ × Snov)) : Prop := ∀ e, atomi L e = atomi D e

/-- Množina (mol) atomov elementa `e` v danih množinah snovi. -/
def molAtomov (s : List (ℝ × Snov)) (e : El) : ℝ := (s.map fun p => p.1 * (p.2 e : ℝ)).sum

/-- Porabljene množine `L` in nastale množine `D` ohranijo atome vsakega elementa. -/
def Ohranitev (L D : List (ℝ × Snov)) : Prop := ∀ e, molAtomov L e = molAtomov D e

/-- Natrij. -/
def Na : Snov | .Na => 1 | _ => 0
/-- Voda. -/
def H2O : Snov | .H => 2 | .O => 1 | _ => 0
/-- Natrijev hidroksid. -/
def NaOH : Snov | .Na => 1 | .O => 1 | .H => 1
/-- Vodik. -/
def H2 : Snov | .H => 2 | _ => 0

/-- pH raztopine s koncentracijo oksonijevih ionov `c` (v mol/L). -/
noncomputable def pH (c : ℝ) : ℝ := -Real.logb 10 c

/-- Koncentracija oksonijevih ionov v čisti vodi pri 25 °C. -/
noncomputable def voda : ℝ := 10 ^ (-7 : ℤ)

/-- Kisla: več oksonijevih ionov kot v čisti vodi. -/
def Kisla (c : ℝ) : Prop := voda < c
/-- Nevtralna: toliko oksonijevih ionov kot v čisti vodi. -/
def Nevtralna (c : ℝ) : Prop := c = voda
/-- Bazična: manj oksonijevih ionov kot v čisti vodi. -/
def Bazicna (c : ℝ) : Prop := c < voda


/-- Koncentracija čiste vode je pozitivna.
pomozno -/
theorem voda_poz : 0 < voda := by unfold voda; positivity

/-- pH desetiške potence.
pomozno -/
theorem pH_pot (n : ℤ) : pH ((10 : ℝ) ^ n) = -n := by
  unfold pH
  rw [← Real.rpow_intCast, Real.logb_rpow (by norm_num) (by norm_num)]

/-- pH potence z realnim eksponentom.
pomozno -/
theorem pH_rpot (x : ℝ) : pH ((10 : ℝ) ^ (-x)) = x := by
  unfold pH
  rw [Real.logb_rpow (by norm_num) (by norm_num), neg_neg]

/-- pH čiste vode.
pomozno -/
theorem pH_voda : pH voda = 7 := by unfold voda; rw [pH_pot]; norm_num

/-- Manjši pH pomeni večjo koncentracijo.
pomozno -/
theorem manjsi (a b : ℝ) (ha : 0 < a) (hb : 0 < b) : pH a < pH b ↔ b < a := by
  unfold pH
  rw [neg_lt_neg_iff, Real.logb_lt_logb_iff (by norm_num) hb ha]

/-- Enak pH pomeni enako koncentracijo.
pomozno -/
theorem enak (a b : ℝ) (ha : 0 < a) (hb : 0 < b) : pH a = pH b ↔ a = b := by
  have h1 := manjsi a b ha hb
  have h2 := manjsi b a hb ha
  constructor
  · intro h
    exact le_antisymm (not_lt.1 fun h' => absurd (h1.2 h') (by rw [h]; exact lt_irrefl _))
      (not_lt.1 fun h' => absurd (h2.2 h') (by rw [h]; exact lt_irrefl _))
  · rintro rfl; rfl

/-- pH je za `n` manjši natanko tedaj, ko je oksonijevih ionov `10ⁿ`-krat več.
pomozno -/
theorem koraki (a b : ℝ) (ha : 0 < a) (hb : 0 < b) (n : ℕ) : pH a = pH b - n ↔ a = 10 ^ n * b := by
  have h : pH (10 ^ n * b) = pH b - n := by
    unfold pH
    rw [Real.logb_mul (by positivity) hb.ne', Real.logb_pow, Real.logb_self_eq_one (by norm_num)]
    ring
  rw [← h, enak a _ ha (by positivity)]

/-- Vrsta raztopine iz pH.
pomozno -/
theorem vrsta (c : ℝ) (hc : 0 < c) : (pH c < 7 ↔ Kisla c) ∧ (pH c = 7 ↔ Nevtralna c) ∧ (7 < pH c ↔ Bazicna c) := by
  rw [← pH_voda]
  exact ⟨manjsi c voda hc voda_poz, enak c voda hc voda_poz, manjsi voda c voda_poz hc⟩

/-- Vrsta raztopine. -/
inductive Vrsta
  | kislo | nevtralno | bazicno

/-- Barve lakmusa in fenolftaleina. -/
inductive Barva
  | rdec | vijolicen | moder | roza | brezbarven

/-- Barva lakmusa. -/
def lakmus : Vrsta → Barva
  | .kislo => .rdec | .nevtralno => .vijolicen | .bazicno => .moder

/-- Barva fenolftaleina. -/
def fenolftalein : Vrsta → Barva
  | .bazicno => .roza | _ => .brezbarven

/-- Vrsta raztopine z danim pH. -/
noncomputable def razred (p : ℝ) : Vrsta := if p < 7 then .kislo else if p = 7 then .nevtralno else .bazicno

/-- Natrij z vodo: urejena enačba, vse rešitve so večkratniki 2, 2, 2, 1.
trditev: KEM-OS-8/kisline-in-baze#natrij-voda
besedilo: »$$\mathrm{2\,Na + 2\,H_2O \rightarrow 2\,NaOH + H_2}$$« -/
theorem natrij_voda : Urejena [(2, Na), (2, H2O)] [(2, NaOH), (1, H2)] ∧
    ∀ a b c d : ℕ, Urejena [(a, Na), (b, H2O)] [(c, NaOH), (d, H2)] ↔
      ∃ k : ℕ, a = 2 * k ∧ b = 2 * k ∧ c = 2 * k ∧ d = 1 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c d => ⟨fun h => ?_, ?_⟩⟩
  · have hH := h .H
    have hO := h .O
    have hNa := h .Na
    simp [atomi, Na, H2O, NaOH, H2] at hH hO hNa
    exact ⟨d / 1, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl, rfl⟩ e
    cases e <;> simp [atomi, Na, H2O, NaOH, H2] <;> ring

/-- pH < 7 natanko pri kislih raztopinah; manjši pH pomeni več oksonijevih ionov.
trditev: KEM-OS-8/kisline-in-baze#ph-kisla
besedilo: »$\mathrm{pH} < 7$: kisla raztopina (manjši pH pomeni močneje kislo),« -/
theorem ph_kisla (a b : ℝ) (ha : 0 < a) (hb : 0 < b) : (pH a < 7 ↔ Kisla a) ∧ (pH a < pH b ↔ b < a) :=
  ⟨(vrsta a ha).1, manjsi a b ha hb⟩

example := ph_kisla 1 2 (by norm_num) (by norm_num)

/-- pH = 7 natanko pri nevtralnih raztopinah, čista voda ima pH 7.
trditev: KEM-OS-8/kisline-in-baze#ph-nevtralna
besedilo: »$\mathrm{pH} = 7$: nevtralna raztopina (npr. čista voda),« -/
theorem ph_nevtralna (c : ℝ) (hc : 0 < c) : (pH c = 7 ↔ Nevtralna c) ∧ pH voda = 7 := ⟨(vrsta c hc).2.1, pH_voda⟩

example := ph_nevtralna 1 one_pos

/-- pH > 7 natanko pri bazičnih raztopinah; večji pH pomeni manj oksonijevih ionov.
trditev: KEM-OS-8/kisline-in-baze#ph-bazicna
besedilo: »$\mathrm{pH} > 7$: bazična raztopina (večji pH pomeni močneje bazično).« -/
theorem ph_bazicna (a b : ℝ) (ha : 0 < a) (hb : 0 < b) : (7 < pH a ↔ Bazicna a) ∧ (pH b < pH a ↔ a < b) :=
  ⟨(vrsta a ha).2.2, manjsi b a hb ha⟩

example := ph_bazicna 1 2 (by norm_num) (by norm_num)

/-- Povzetek: vsa tri pravila hkrati.
trditev: KEM-OS-8/kisline-in-baze#ph-lestvica
besedilo: »pH lestvica: $\mathrm{pH} < 7$ kislo, $\mathrm{pH} = 7$ nevtralno, $\mathrm{pH} > 7$ bazično.« -/
theorem ph_lestvica (c : ℝ) (hc : 0 < c) : (pH c < 7 ↔ Kisla c) ∧ (pH c = 7 ↔ Nevtralna c) ∧ (7 < pH c ↔ Bazicna c) := vrsta c hc

example := ph_lestvica 1 one_pos

/-- Iz barve lakmusa je vrsta raztopine določena, roza fenolftalein pa je le v bazičnem.
trditev: KEM-OS-8/kisline-in-baze#indikatorja
besedilo: »Lakmus: rdeč pomeni kislo, vijoličen nevtralno, moder bazično. Fenolftalein: škrlatno roza samo v bazičnem, sicer brezbarven.« -/
theorem indikatorja (v : Vrsta) : (lakmus v = .rdec ↔ v = .kislo) ∧ (lakmus v = .vijolicen ↔ v = .nevtralno) ∧
    (lakmus v = .moder ↔ v = .bazicno) ∧ (fenolftalein v = .roza ↔ v = .bazicno) ∧
    (fenolftalein v = .brezbarven ↔ v ≠ .bazicno) := by
  cases v <;> simp [lakmus, fenolftalein]

/-- Raztopina A: rdeč lakmus pomeni kislo, fenolftalein je tedaj res brezbarven.
trditev: KEM-OS-8/kisline-in-baze#raztopina-a
besedilo: »**Raztopina A.** Rdeč lakmus pomeni kislo, brezbarven fenolftalein se s tem ujema. A je **kisla**.« -/
theorem raztopina_a (v : Vrsta) : (lakmus v = .rdec ↔ v = .kislo) ∧ fenolftalein .kislo = .brezbarven := by
  cases v <;> simp [lakmus, fenolftalein]

/-- Raztopina B: moder lakmus pomeni bazično, prav tako roza fenolftalein.
trditev: KEM-OS-8/kisline-in-baze#raztopina-b
besedilo: »**Raztopina B.** Lakmus je moder in fenolftalein je roza, oboje kaže na bazično raztopino. Torej je B **bazična**.« -/
theorem raztopina_b (v : Vrsta) : (lakmus v = .moder ↔ v = .bazicno) ∧ (fenolftalein v = .roza ↔ v = .bazicno) := by
  cases v <;> simp [lakmus, fenolftalein]

/-- Raztopina C: vijoličen lakmus pomeni nevtralno, fenolftalein je tedaj res brezbarven.
trditev: KEM-OS-8/kisline-in-baze#raztopina-c
besedilo: »**Raztopina C.** Vijoličen lakmus pomeni nevtralno, brezbarven fenolftalein se s tem ujema. C je **nevtralna**.« -/
theorem raztopina_c (v : Vrsta) : (lakmus v = .vijolicen ↔ v = .nevtralno) ∧ fenolftalein .nevtralno = .brezbarven := by
  cases v <;> simp [lakmus, fenolftalein]

/-- Fenolftalein sam kislega in nevtralnega ne loči, lakmus pa loči vse tri vrste.
trditev: KEM-OS-8/kisline-in-baze#dva-indikatorja
besedilo: »Fenolftalein sam pove le, ali je raztopina bazična ali ne. Brezbarven je tako v kislem kot v nevtralnem. Šele lakmus loči kislo od nevtralnega.« -/
theorem dva_indikatorja : (∀ v, fenolftalein v = .roza ↔ v = .bazicno) ∧ fenolftalein .kislo = fenolftalein .nevtralno ∧
    lakmus .kislo ≠ lakmus .nevtralno ∧ Function.Injective lakmus := by
  refine ⟨fun v => by cases v <;> simp [fenolftalein], rfl, by simp [lakmus], fun a b h => ?_⟩
  cases a <;> cases b <;> simp_all [lakmus]

/-- Brezbarven fenolftalein pove le, da raztopina ni bazična; da bi bila kisla, iz tega ne sledi.
trditev: KEM-OS-8/kisline-in-baze#brezbarven
besedilo: »Fenolftalein je brezbarven v kislem in v nevtralnem. Obarva se samo v bazičnem. Popravek: iz brezbarvnega fenolftaleina sklepaš le, da raztopina ni bazična.« -/
theorem brezbarven : (∀ v, fenolftalein v = .brezbarven ↔ v ≠ .bazicno) ∧
    ¬ ∀ v, fenolftalein v = .brezbarven → v = .kislo := by
  refine ⟨fun v => by cases v <;> simp [fenolftalein], fun h => ?_⟩
  have := h .nevtralno rfl
  simp at this

/-- Povzetek barv.
trditev: KEM-OS-8/kisline-in-baze#barve
besedilo: »Indikatorji: lakmus je rdeč v kislem, vijoličen v nevtralnem, moder v bazičnem. Fenolftalein je roza samo v bazičnem.« -/
theorem barve (v : Vrsta) : lakmus .kislo = .rdec ∧ lakmus .nevtralno = .vijolicen ∧ lakmus .bazicno = .moder ∧
    (fenolftalein v = .roza ↔ v = .bazicno) := by
  refine ⟨rfl, rfl, rfl, by cases v <;> simp [fenolftalein]⟩

/-- pH 7 (nevtralna raztopina): fenolftalein brezbarven, lakmus vijoličen.
trditev: KEM-OS-8/kisline-in-baze#kviz-nevtralna
besedilo: »V nevtralni raztopini je fenolftalein brezbarven, lakmus pa vijoličen.« -/
theorem kviz_nevtralna : razred 7 = .nevtralno ∧ fenolftalein (razred 7) = .brezbarven ∧ lakmus (razred 7) = .vijolicen := by
  have h : razred 7 = .nevtralno := by simp [razred]
  rw [h]; exact ⟨rfl, rfl, rfl⟩

/-- Moder lakmus in roza fenolftalein pomenita pH > 7; od 3, 7 in 11 ustreza le 11.
trditev: KEM-OS-8/kisline-in-baze#kviz-bazicna
besedilo: »Oba indikatorja kažeta bazično raztopino, torej $\mathrm{pH} > 7$. Od ponujenih vrednosti je bazična le $11$.« -/
theorem kviz_bazicna (p : ℝ) : ((lakmus (razred p) = .moder ∧ fenolftalein (razred p) = .roza) ↔ 7 < p) ∧
    ¬ (7 : ℝ) < 3 ∧ ¬ (7 : ℝ) < 7 ∧ (7 : ℝ) < 11 := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num⟩
  unfold razred
  split_ifs with h1 h2
  · simp [lakmus]; linarith
  · simp [lakmus, h2]
  · simp only [lakmus, fenolftalein, true_and, true_iff]
    exact lt_of_le_of_ne (not_lt.1 h1) (Ne.symm h2)

end Evklid.Lekcije.KEM_OS_8.KislineInBaze
