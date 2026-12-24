/-
vir: content/lessons/UNI-UMFERI-MATER1/polimeri.md
sha256: d413577ad37804850374de4eec480f57564196a8bc1b955b346d6ad3f87cb70e
Model: vzorec polimera je končna množica razredov verig; N i > 0 je število (ali množina) verig, M i > 0 njihova molska masa (`Vzorec`); deleža x (številski, molski), w (masni) in povprečji
Mn, Mw so definirani kot v lekciji. Molekule in ponavljajoče enote so preslikave elementov v število atomov (`mol`), molske mase vsote po atomih (g/mol); masa se ohrani, ker se ohrani število
atomov vsakega elementa. Konci verig so zanemarjeni. Mase so v g, množine v mol. »≈« so meje na pol enote zadnjega zapisanega mesta, za natančno vrednost in za račun z zaokroženimi
vmesnimi vrednostmi, kot jih zapiše lekcija.
Ni v Leanu: zgradba verig in delitev na termoplaste, elastomere in duromere, urejenost verig in steklasti prehod, mehanizma polimerizacije (iniciacija, rast, zaključek; dolge verige šele pri
skoraj popolni pretvorbi; presežek enega monomera), vloga trifunkcionalnih molekul, odcep HCl ali metanola, uporaba v elektrotehniki in temperaturne meje, analogija s sponkami, trditev o neuteženem
povprečju (velja tudi v posebnih primerih z neenakimi razredi), besedila nalog.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

namespace Evklid.Lekcije.UNI_UMFERI_MATER1.Polimeri

open Real MeasureTheory Set

/-! ## Orodje: vzorec verig -/

/-- pomozno -/
theorem delj {a b x e : ℝ} (hb : 0 < b) (h1 : (x - e) * b < a) (h2 : a < (x + e) * b) : |a / b - x| < e := by
  rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ hb, div_lt_iff₀ hb]
  constructor <;> linarith

section
variable {ι : Type*} [Fintype ι]

/-- Številski delež verig razreda i v vzorcu z N i verigami razreda i. -/
noncomputable def x (N : ι → ℝ) (i : ι) : ℝ := N i / ∑ j, N j
/-- Masni delež razreda i: masa vseh verig razreda, deljena z maso vzorca. -/
noncomputable def w (N M : ι → ℝ) (i : ι) : ℝ := N i * M i / ∑ j, N j * M j
/-- Številsko povprečje molske mase. -/
noncomputable def Mn (N M : ι → ℝ) : ℝ := ∑ i, x N i * M i
/-- Masno povprečje molske mase. -/
noncomputable def Mw (N M : ι → ℝ) : ℝ := ∑ i, w N M i * M i
/-- Vzorec: razredov je vsaj en, vsak ima pozitivno število verig in pozitivno molsko maso. -/
def Vzorec (N M : ι → ℝ) : Prop := Nonempty ι ∧ ∀ i, 0 < N i ∧ 0 < M i

/-- pomozno -/
theorem vsoti {N M : ι → ℝ} (h : Vzorec N M) : 0 < ∑ j, N j ∧ 0 < ∑ j, N j * M j := by
  have := h.1
  exact ⟨Finset.sum_pos (fun i _ => (h.2 i).1) Finset.univ_nonempty, Finset.sum_pos (fun i _ => mul_pos (h.2 i).1 (h.2 i).2) Finset.univ_nonempty⟩

/-- pomozno -/
theorem mn_eq (N M : ι → ℝ) : Mn N M = (∑ j, N j * M j) / ∑ j, N j := by
  rw [Mn, Finset.sum_div]; exact Finset.sum_congr rfl fun i _ => by rw [x]; ring

/-- pomozno -/
theorem mw_eq (N M : ι → ℝ) : Mw N M = (∑ j, N j * M j ^ 2) / ∑ j, N j * M j := by
  rw [Mw, Finset.sum_div]; exact Finset.sum_congr rfl fun i _ => by rw [w]; ring

/-- pomozno -/
theorem mn_poz {N M : ι → ℝ} (h : Vzorec N M) : 0 < Mn N M := by rw [mn_eq]; exact div_pos (vsoti h).2 (vsoti h).1

/-- pomozno -/
theorem deleza {N M : ι → ℝ} (h : Vzorec N M) : ∑ i, x N i = 1 ∧ ∑ i, w N M i = 1 ∧ (∀ i, 0 < x N i) ∧ ∀ i, w N M i = x N i * M i / Mn N M := by
  have a := vsoti h
  refine ⟨?_, ?_, fun i => div_pos (h.2 i).1 a.1, fun i => ?_⟩
  · simp only [x]; rw [← Finset.sum_div, div_self a.1.ne']
  · simp only [w]; rw [← Finset.sum_div, div_self a.2.ne']
  · have := a.1; have := a.2
    rw [w, x, mn_eq]; field_simp

/-- pomozno -/
theorem mw_x {N M : ι → ℝ} (h : Vzorec N M) : Mw N M = (∑ i, x N i * M i ^ 2) / Mn N M := by
  rw [Mw, Finset.sum_div]; exact Finset.sum_congr rfl fun i _ => by rw [(deleza h).2.2.2 i]; ring

/-- Varianca porazdelitve števila verig. -/
noncomputable def s2 (N M : ι → ℝ) : ℝ := ∑ i, x N i * (M i - Mn N M) ^ 2

/-- pomozno -/
theorem varianca {N M : ι → ℝ} (h : Vzorec N M) : s2 N M = ∑ i, x N i * M i ^ 2 - 2 * Mn N M * ∑ i, x N i * M i + Mn N M ^ 2 * ∑ i, x N i ∧
    s2 N M = ∑ i, x N i * M i ^ 2 - Mn N M ^ 2 := by
  have a : s2 N M = ∑ i, x N i * M i ^ 2 - 2 * Mn N M * ∑ i, x N i * M i + Mn N M ^ 2 * ∑ i, x N i := by
    rw [s2, Finset.mul_sum, Finset.mul_sum, ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun i _ => by ring
  refine ⟨a, ?_⟩
  rw [a, (deleza h).1, show ∑ i, x N i * M i = Mn N M from rfl]; ring

/-- pomozno -/
theorem s2_nenegativna {N M : ι → ℝ} (h : Vzorec N M) : 0 ≤ s2 N M := Finset.sum_nonneg fun i _ => mul_nonneg ((deleza h).2.2.1 i).le (sq_nonneg _)

/-- pomozno -/
theorem s2_nic {N M : ι → ℝ} (h : Vzorec N M) : (s2 N M = 0 ↔ ∀ i, M i = Mn N M) ∧ ((∀ i, M i = Mn N M) ↔ ∀ i j, M i = M j) := by
  constructor
  · rw [s2, Finset.sum_eq_zero_iff_of_nonneg fun i _ => mul_nonneg ((deleza h).2.2.1 i).le (sq_nonneg _)]
    constructor
    · intro g i
      have := g i (Finset.mem_univ i)
      rcases mul_eq_zero.1 this with k | k
      · exact absurd k ((deleza h).2.2.1 i).ne'
      · exact sub_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 k)
    · intro g i _; rw [g i]; simp
  · constructor
    · intro g i j; rw [g i, g j]
    · intro g i
      have : Mn N M = ∑ j, x N j * M i := Finset.sum_congr rfl fun j _ => by rw [g j i]
      rw [this, ← Finset.sum_mul, (deleza h).1, one_mul]

/-- pomozno -/
theorem razlika {N M : ι → ℝ} (h : Vzorec N M) : Mw N M * Mn N M = Mn N M ^ 2 + s2 N M ∧ Mw N M = Mn N M + s2 N M / Mn N M := by
  have p := mn_poz h
  have a : Mw N M * Mn N M = Mn N M ^ 2 + s2 N M := by rw [mw_x h, (varianca h).2]; field_simp; ring
  refine ⟨a, ?_⟩
  field_simp; linarith

/-- Masno povprečje ni manjše od številskega; enakost velja natanko pri enakih verigah.
pomozno -/
theorem neenakost {N M : ι → ℝ} (h : Vzorec N M) : Mn N M ≤ Mw N M ∧ (Mw N M = Mn N M ↔ ∀ i j, M i = M j) := by
  have p := mn_poz h
  have r := (razlika h).2
  refine ⟨by rw [r]; linarith [div_nonneg (s2_nenegativna h) p.le], ?_⟩
  rw [r, add_eq_left, div_eq_zero_iff, or_iff_left p.ne', (s2_nic h).1, (s2_nic h).2]

/-- Podane so mase razredov m (množina verig razreda je m/M).
pomozno -/
theorem iz_mas {N M m : ι → ℝ} (h : Vzorec N M) (hm : ∀ i, N i = m i / M i) :
    Mn N M = (∑ i, m i) / ∑ i, m i / M i ∧ Mw N M = (∑ i, m i * M i) / ∑ i, m i ∧ ∀ i, w N M i = m i / ∑ j, m j := by
  have e : ∀ i, N i * M i = m i := fun i => by rw [hm i, div_mul_cancel₀ _ (h.2 i).2.ne']
  have k : ∑ i, N i * M i = ∑ i, m i := Finset.sum_congr rfl fun i _ => e i
  refine ⟨by rw [mn_eq, k]; simp only [hm], ?_, fun i => by rw [w, k, e i]⟩
  rw [mw_eq, k]
  congr 1
  exact Finset.sum_congr rfl fun i _ => by rw [sq, ← mul_assoc, e i]
end

/-- pomozno -/
theorem tri {a b c d e f : ℝ} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hd : 0 < d) (he : 0 < e) (hf : 0 < f) : Vzorec ![a, b, c] ![d, e, f] :=
  ⟨⟨0⟩, fun i => by fin_cases i <;> simp [*]⟩

/-- pomozno -/
theorem dva {a b d e : ℝ} (ha : 0 < a) (hb : 0 < b) (hd : 0 < d) (he : 0 < e) : Vzorec ![a, b] ![d, e] :=
  ⟨⟨0⟩, fun i => by fin_cases i <;> simp [*]⟩

/-! ## Orodje: atomi -/

/-- Elementi v molekulah lekcije. -/
inductive El | C | H | O | N | Cl
  deriving DecidableEq

/-- Molekula ali ponavljajoča enota s c atomi C, h atomi H, o atomi O, n atomi N in k atomi Cl. -/
def mol (c h o n k : ℕ) : El → ℕ
  | .C => c | .H => h | .O => o | .N => n | .Cl => k

/-- Molske mase elementov v g/mol: C, H in O iz lekcije, N = 14,007 (z njim je enota najlona 226,32, kot v lekciji); Cl v tej lekciji ni uporabljen. -/
def A : El → ℝ
  | .C => 12.011 | .H => 1.008 | .O => 15.999 | .N => 14.007 | .Cl => 35.45

/-- Molska masa: vsota po atomih. -/
def molska (f : El → ℕ) : ℝ := f .C * A .C + f .H * A .H + f .O * A .O + f .N * A .N + f .Cl * A .Cl

/-- Skupina CH₂. -/
def CH2 : El → ℕ := mol 1 2 0 0 0

/-- Voda H₂O. -/
def voda : El → ℕ := mol 0 2 1 0 0

/-! ## Razlaga -/

/-- Povečava s, pri kateri enota PE (0,25 nm) meri 1 m: veriga z 10 000 enotami je dolga 10 km, debelina 0,5 nm postane 2 m.
trditev: UNI-UMFERI-MATER1/polimeri#povecava
besedilo: »Če bi eno enoto povečal na $1\,\mathrm{m}$, bi bila veriga z $n = 10\,000$ dolga $10\,\mathrm{km}$ in široka le $2\,\mathrm{m}$« -/
theorem povecava (s : ℝ) (h : 0.25e-9 * s = 1) : 10000 * (0.25e-9 * s) = 10 * 1000 ∧ 0.5e-9 * s = 2 := by constructor <;> linarith

example := povecava 4e9 (by norm_num)

/-- Heksametilendiamin H₂N(CH₂)₆NH₂. -/
def diamin : El → ℕ := mol 0 2 0 1 0 + 6 • CH2 + mol 0 2 0 1 0
/-- Adipinska kislina HOOC(CH₂)₄COOH. -/
def kislina : El → ℕ := mol 1 1 2 0 0 + 4 • CH2 + mol 1 1 2 0 0
/-- Ponavljajoča enota najlona 6,6: –NH(CH₂)₆NH–CO(CH₂)₄CO–. -/
def najlon : El → ℕ := mol 0 1 0 1 0 + 6 • CH2 + mol 0 1 0 1 0 + mol 1 0 1 0 0 + 4 • CH2 + mol 1 0 1 0 0

/-- pomozno -/
theorem najlon_atomi : diamin = mol 6 16 0 2 0 ∧ kislina = mol 6 10 4 0 0 ∧ najlon = mol 12 22 2 2 0 ∧ diamin + kislina = najlon + 2 • voda := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> funext e <;> cases e <;> rfl

/-- Enačba je urejena za vsak n: število atomov vsakega elementa je na obeh straneh enako; koeficient 2n pri vodi je edini možen.
trditev: UNI-UMFERI-MATER1/polimeri#najlon-enacba
besedilo: »$$n\,\mathrm{H_2N(CH_2)_6NH_2} + n\,\mathrm{HOOC(CH_2)_4COOH}$$ $$\longrightarrow [\mathrm{-NH(CH_2)_6NH{-}CO(CH_2)_4CO-}]_n + 2n\,\mathrm{H_2O}$$« -/
theorem najlon_enacba (n k : ℕ) : (n • diamin + n • kislina = n • najlon + k • voda) ↔ k = 2 * n := by
  rw [← smul_add, najlon_atomi.2.2.2]
  constructor
  · intro h
    have := congrFun h El.O
    simp [najlon_atomi.2.2.1, voda, mol] at this
    omega
  · rintro rfl
    rw [smul_add, smul_smul, mul_comm]

/-- Število vseh atomov v delcu. -/
def vseh (f : El → ℕ) : ℕ := f .C + f .H + f .O + f .N + f .Cl

/-- Enota najlona ima 38 atomov, monomera skupaj 44 (6 jih odnesta dve molekuli vode).
trditev: UNI-UMFERI-MATER1/polimeri#manj-atomov
besedilo: »Ponavljajoča enota ima zato manj atomov, kot jih imata oba monomera skupaj.« -/
theorem manj_atomov : vseh najlon < vseh diamin + vseh kislina ∧ vseh najlon = 38 ∧ vseh diamin + vseh kislina = 44 := by decide

/-- Veriga iz n enot z molsko maso M₀.
trditev: UNI-UMFERI-MATER1/polimeri#stopnja-polimerizacije
besedilo: »$$n = \frac{M}{M_0}$$« -/
theorem stopnja_polimerizacije (n : ℕ) (M M₀ : ℝ) (h0 : 0 < M₀) : M = ∑ _ : Fin n, M₀ ↔ (n : ℝ) = M / M₀ := by
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  rw [eq_div_iff h0.ne', eq_comm]

example := stopnja_polimerizacije 2000 208300 104.15 (by norm_num)

/-- Številsko povprečje je masa vzorca, deljena s številom verig.
trditev: UNI-UMFERI-MATER1/polimeri#stevilsko-povprecje
besedilo: »$$M_n = \sum x_i M_i$$« -/
theorem stevilsko_povprecje {ι : Type} [Fintype ι] (N M : ι → ℝ) : (∑ i, N i * M i) / ∑ i, N i = ∑ i, N i / (∑ j, N j) * M i := by rw [← mn_eq]; rfl

/-- Masno povprečje: delež mase razreda krat molska masa; enako je ΣNM²/ΣNM.
trditev: UNI-UMFERI-MATER1/polimeri#masno-povprecje
besedilo: »$$M_w = \sum w_i M_i$$« -/
theorem masno_povprecje {ι : Type} [Fintype ι] (N M : ι → ℝ) : (∑ i, N i * M i ^ 2) / ∑ i, N i * M i = ∑ i, N i * M i / (∑ j, N j * M j) * M i := by rw [← mw_eq]; rfl

/-- Neenakost povprečij; indeks je 1 + (relativna varianca dolžin) in je 1 natanko pri enakih verigah.
trditev: UNI-UMFERI-MATER1/polimeri#indeks
besedilo: »Vedno je $M_w \geq M_n$. Količnik $M_w / M_n$ je **indeks polidisperznosti**: bližje kot je $1$, bolj enako dolge so verige.« -/
theorem indeks {ι : Type} [Fintype ι] (N M : ι → ℝ) (h : Vzorec N M) :
    Mw N M ≥ Mn N M ∧ Mw N M / Mn N M = 1 + s2 N M / Mn N M ^ 2 ∧ 1 ≤ Mw N M / Mn N M ∧ (Mw N M / Mn N M = 1 ↔ ∀ i j, M i = M j) := by
  have p := mn_poz h
  have a := neenakost h
  refine ⟨a.1, by rw [(razlika h).2]; field_simp, by rw [le_div_iff₀ p, one_mul]; exact a.1, by rw [div_eq_one_iff_eq p.ne']; exact a.2⟩

example := indeks (![3, 5]) (![1000, 2000]) (dva (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-! ## Primeri -/

/-- Povprečna stopnja polimerizacije vzorca (razred i ima verige z u i enotami) je povprečna molska masa, deljena z M₀.
trditev: UNI-UMFERI-MATER1/polimeri#primer-1-obrazec
besedilo: »$n = \dfrac{M}{M_0}$« -/
theorem primer_1_obrazec {ι : Type} [Fintype ι] (N u : ι → ℝ) (M₀ : ℝ) (h0 : 0 < M₀) : ∑ i, x N i * u i = Mn N (fun i => u i * M₀) / M₀ := by
  rw [Mn, Finset.sum_div]
  exact Finset.sum_congr rfl fun i _ => by field_simp

example := primer_1_obrazec (![3, 5]) (![1000, 2000]) 28.054 (by norm_num)

/-- Molska masa enote PE.
trditev: UNI-UMFERI-MATER1/polimeri#primer-1-enota
besedilo: »Molska masa enote $\mathrm{C_2H_4}$: $M_0 = 2 \cdot 12{,}011 + 4 \cdot 1{,}008 = 28{,}054$ (v g/mol).« -/
theorem primer_1_enota : CH2 + CH2 = mol 2 4 0 0 0 ∧ molska (CH2 + CH2) = 2 * 12.011 + 4 * 1.008 ∧ molska (CH2 + CH2) = 28.054 := by
  refine ⟨by funext e; cases e <;> rfl, ?_, ?_⟩ <;> norm_num [molska, mol, A, CH2]

/-- Stopnja polimerizacije PE.
trditev: UNI-UMFERI-MATER1/polimeri#primer-1-stopnja
besedilo: »$n = \dfrac{280\,000}{28{,}054} \approx 9981$.« -/
theorem primer_1_stopnja (n : ℝ) (h : 280000 = n * molska (CH2 + CH2)) : n = 280000 / 28.054 ∧ |n - 9981| < 0.5 := by
  rw [primer_1_enota.2.2] at h
  have e : n = 280000 / 28.054 := by rw [eq_div_iff (by norm_num)]; exact h.symm
  exact ⟨e, by rw [e]; norm_num [abs_lt]⟩

example := primer_1_stopnja (280000 / 28.054) (by rw [primer_1_enota.2.2]; norm_num)

/-- Povprečji in masni deleži iz številskih deležev.
trditev: UNI-UMFERI-MATER1/polimeri#primer-2-obrazci
besedilo: »$M_n = \sum x_i M_i$, $w_i = \dfrac{x_i M_i}{M_n}$, $M_w = \sum w_i M_i$« -/
theorem primer_2_obrazci {ι : Type} [Fintype ι] (N M : ι → ℝ) (h : Vzorec N M) :
    (∑ i, N i * M i) / ∑ i, N i = ∑ i, x N i * M i ∧ (∀ i, N i * M i / ∑ j, N j * M j = x N i * M i / Mn N M) ∧ (∑ i, N i * M i ^ 2) / ∑ i, N i * M i = ∑ i, w N M i * M i :=
  ⟨(mn_eq N M).symm, (deleza h).2.2.2, (mw_eq N M).symm⟩

example := primer_2_obrazci (![3, 5]) (![1000, 2000]) (dva (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-- Molske mase razredov v primeru 2. -/
def M2 : Fin 3 → ℝ := ![10000, 30000, 50000]

/-- pomozno -/
theorem p2 {N : Fin 3 → ℝ} (h : Vzorec N M2) (h0 : x N 0 = 0.2) (h1 : x N 1 = 0.5) (h2 : x N 2 = 0.3) :
    Mn N M2 = 32000 ∧ w N M2 0 = 0.0625 ∧ w N M2 1 = 0.46875 ∧ w N M2 2 = 0.46875 ∧ Mw N M2 = 38125 := by
  have a : Mn N M2 = 32000 := by rw [Mn, Fin.sum_univ_three, h0, h1, h2]; norm_num [M2]
  have b := (deleza h).2.2.2
  have b0 : w N M2 0 = 0.0625 := by rw [b, h0, a]; norm_num [M2]
  have b1 : w N M2 1 = 0.46875 := by rw [b, h1, a]; norm_num [M2]
  have b2 : w N M2 2 = 0.46875 := by rw [b, h2, a]; norm_num [M2]
  exact ⟨a, b0, b1, b2, by rw [Mw, Fin.sum_univ_three, b0, b1, b2]; norm_num [M2]⟩

/-- Zgled za vzorec z molskimi deleži 0,2, 0,5 in 0,3.
pomozno -/
theorem z2 : Vzorec ![2, 5, 3] M2 ∧ x ![2, 5, 3] 0 = 0.2 ∧ x ![2, 5, 3] 1 = 0.5 ∧ x ![2, 5, 3] 2 = 0.3 :=
  ⟨tri (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num), by norm_num [x, Fin.sum_univ_three], by norm_num [x, Fin.sum_univ_three],
    by norm_num [x, Fin.sum_univ_three]⟩

/-- Številsko povprečje.
trditev: UNI-UMFERI-MATER1/polimeri#primer-2-stevilsko
besedilo: »$M_n = 0{,}2 \cdot 10\,000 + 0{,}5 \cdot 30\,000 + 0{,}3 \cdot 50\,000 = 32\,000$ (v g/mol).« -/
theorem primer_2_stevilsko (N : Fin 3 → ℝ) (h : Vzorec N M2) (h0 : x N 0 = 0.2) (h1 : x N 1 = 0.5) (h2 : x N 2 = 0.3) :
    Mn N M2 = 0.2 * 10000 + 0.5 * 30000 + 0.3 * 50000 ∧ Mn N M2 = 32000 := by rw [(p2 h h0 h1 h2).1]; norm_num

example := primer_2_stevilsko _ z2.1 z2.2.1 z2.2.2.1 z2.2.2.2

/-- Masni deleži razredov.
trditev: UNI-UMFERI-MATER1/polimeri#primer-2-masni-delezi
besedilo: »Masni deleži, ker težje verige nosijo več mase: $w_1 = 2000/32\,000 = 0{,}0625$, $w_2 = 15\,000/32\,000 = 0{,}46875$, $w_3 = 0{,}46875$.« -/
theorem primer_2_masni_delezi (N : Fin 3 → ℝ) (h : Vzorec N M2) (h0 : x N 0 = 0.2) (h1 : x N 1 = 0.5) (h2 : x N 2 = 0.3) :
    w N M2 0 = 2000 / 32000 ∧ w N M2 0 = 0.0625 ∧ w N M2 1 = 15000 / 32000 ∧ w N M2 1 = 0.46875 ∧ w N M2 2 = 0.46875 := by
  have a := p2 h h0 h1 h2
  exact ⟨by rw [a.2.1]; norm_num, a.2.1, by rw [a.2.2.1]; norm_num, a.2.2.1, a.2.2.2.1⟩

example := primer_2_masni_delezi _ z2.1 z2.2.1 z2.2.2.1 z2.2.2.2

/-- Masno povprečje.
trditev: UNI-UMFERI-MATER1/polimeri#primer-2-masno
besedilo: »$M_w = 0{,}0625 \cdot 10\,000 + 0{,}46875 \cdot 30\,000 + 0{,}46875 \cdot 50\,000 = 38\,125$ (v g/mol).« -/
theorem primer_2_masno (N : Fin 3 → ℝ) (h : Vzorec N M2) (h0 : x N 0 = 0.2) (h1 : x N 1 = 0.5) (h2 : x N 2 = 0.3) :
    Mw N M2 = 0.0625 * 10000 + 0.46875 * 30000 + 0.46875 * 50000 ∧ Mw N M2 = 38125 := by rw [(p2 h h0 h1 h2).2.2.2.2]; norm_num

example := primer_2_masno _ z2.1 z2.2.1 z2.2.2.1 z2.2.2.2

/-- Indeks polidisperznosti.
trditev: UNI-UMFERI-MATER1/polimeri#primer-2-indeks
besedilo: »$M_w / M_n = 38\,125 / 32\,000 \approx 1{,}19$.« -/
theorem primer_2_indeks (N : Fin 3 → ℝ) (h : Vzorec N M2) (h0 : x N 0 = 0.2) (h1 : x N 1 = 0.5) (h2 : x N 2 = 0.3) : Mw N M2 / Mn N M2 = 38125 / 32000 ∧ |Mw N M2 / Mn N M2 - 1.19| < 0.005 := by
  have a := p2 h h0 h1 h2
  rw [a.1, a.2.2.2.2]; norm_num [abs_lt]

example := primer_2_indeks _ z2.1 z2.2.1 z2.2.2.1 z2.2.2.2

/-- Odgovor: razred najkrajših verig ima po številu petino, po masi približno 6 % (6,25 %).
trditev: UNI-UMFERI-MATER1/polimeri#primer-2-odgovor
besedilo: »Odgovor: $M_n = 32\,000\,\mathrm{g/mol}$, $M_w \approx 38\,100\,\mathrm{g/mol}$, indeks polidisperznosti je približno $1{,}19$. Najkrajše verige so po številu petina, po masi pa le $6\,\%$.« -/
theorem primer_2_odgovor (N : Fin 3 → ℝ) (h : Vzorec N M2) (h0 : x N 0 = 0.2) (h1 : x N 1 = 0.5) (h2 : x N 2 = 0.3) : Mn N M2 = 32000 ∧ |Mw N M2 - 38100| < 50 ∧
    |Mw N M2 / Mn N M2 - 1.19| < 0.005 ∧ (∀ i, M2 0 ≤ M2 i) ∧ x N 0 = 1 / 5 ∧ |w N M2 0 * 100 - 6| < 0.5 := by
  have a := p2 h h0 h1 h2
  refine ⟨a.1, by rw [a.2.2.2.2]; norm_num [abs_lt], (primer_2_indeks N h h0 h1 h2).2, ?_, by rw [h0]; norm_num, by rw [a.2.1]; norm_num [abs_lt]⟩
  intro i; fin_cases i <;> norm_num [M2]

example := primer_2_odgovor _ z2.1 z2.2.1 z2.2.2.1 z2.2.2.2

/-- Množina enot n v masi m in masa vode: na vsako enoto dve molekuli vode (iz urejene enačbe).
trditev: UNI-UMFERI-MATER1/polimeri#primer-3-obrazca
besedilo: »$n_{\mathrm{enot}} = \dfrac{m}{M_0}$, $m_{\mathrm{H_2O}} = 2\, n_{\mathrm{enot}} \cdot M_{\mathrm{H_2O}}$« -/
theorem primer_3_obrazca (m M₀ MV n v mv : ℝ) (h0 : 0 < M₀) (hm : m = n * M₀) (hv : v = 2 * n) (hmv : mv = v * MV) :
    diamin + kislina = najlon + 2 • voda ∧ n = m / M₀ ∧ mv = 2 * n * MV ∧ mv = 2 * (m / M₀) * MV := by
  have e : n = m / M₀ := by rw [hm]; field_simp
  exact ⟨najlon_atomi.2.2.2, e, by rw [hmv, hv], by rw [hmv, hv, e]⟩

example := primer_3_obrazca 226.32 226.32 18.015 1 2 36.03 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Množina enot v 1 kg; molska masa enote C₁₂H₂₂N₂O₂ je vsota po atomih.
trditev: UNI-UMFERI-MATER1/polimeri#primer-3-enote
besedilo: »Množina enot: $n_{\mathrm{enot}} = 1000 / 226{,}32 \approx 4{,}419$ (v mol).« -/
theorem primer_3_enote (n : ℝ) (h : 1000 = n * molska najlon) : najlon = mol 12 22 2 2 0 ∧ molska najlon = 226.32 ∧ n = 1000 / 226.32 ∧ |n - 4.419| < 0.0005 := by
  have a : molska najlon = 226.32 := by rw [najlon_atomi.2.2.1]; norm_num [molska, mol, A]
  rw [a] at h
  have e : n = 1000 / 226.32 := by rw [eq_div_iff (by norm_num)]; exact h.symm
  exact ⟨najlon_atomi.2.2.1, a, e, by rw [e]; norm_num [abs_lt]⟩

/-- pomozno -/
theorem masa_najlon : molska najlon = 226.32 := by rw [najlon_atomi.2.2.1]; norm_num [molska, mol, A]

example := primer_3_enote (1000 / 226.32) (by rw [masa_najlon]; norm_num)

/-- Množina vode v: natanko 2n (n enot), če so ohranjeni vsi atomi; številka z zaokroženo množino.
trditev: UNI-UMFERI-MATER1/polimeri#primer-3-mnozina-vode
besedilo: »$2 \cdot 4{,}419 = 8{,}838$ (v mol).« -/
theorem primer_3_mnozina_vode (n v : ℝ) (h : ∀ e, n * diamin e + n * kislina e = n * najlon e + v * voda e) : v = 2 * n ∧ (2 : ℝ) * 4.419 = 8.838 := by
  refine ⟨?_, by norm_num⟩
  have := h El.O
  simp [najlon_atomi.1, najlon_atomi.2.1, najlon_atomi.2.2.1, voda, mol] at this
  linarith

example := primer_3_mnozina_vode 1 2 (by intro e; have := congrFun najlon_atomi.2.2.2 e; simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul] at this; exact_mod_cast (by linarith))

/-- Masa vode, natančno in z zaokroženo množino.
trditev: UNI-UMFERI-MATER1/polimeri#primer-3-masa-vode
besedilo: »Masa vode: $8{,}838 \cdot 18{,}015 \approx 159{,}2$ (v g).« -/
theorem primer_3_masa_vode : |(2 : ℝ) * (1000 / 226.32) * 18.015 - 159.2| < 0.05 ∧ |(8.838 : ℝ) * 18.015 - 159.2| < 0.05 := by norm_num [abs_lt]

/-- pomozno -/
theorem masa_vsota (f g : El → ℕ) (k : ℕ) : molska (f + g) = molska f + molska g ∧ molska (k • f) = k * molska f := by
  constructor <;> simp only [molska, Pi.add_apply, Pi.smul_apply, smul_eq_mul] <;> push_cast <;> ring

/-- Ohranitev mase iz ohranitve atomov (za n molov enot) in številke primera.
trditev: UNI-UMFERI-MATER1/polimeri#primer-3-ohranitev
besedilo: »Po zakonu o ohranitvi mase so monomeri težki kot polimer in voda skupaj: $1000 + 159{,}2 = 1159{,}2$ (v g).« -/
theorem primer_3_ohranitev (n : ℝ) : n * molska diamin + n * molska kislina = n * molska najlon + 2 * n * molska voda ∧ (1000 : ℝ) + 159.2 = 1159.2 ∧
    |1000 + 2 * (1000 / 226.32) * 18.015 - (1159.2 : ℝ)| < 0.05 := by
  refine ⟨?_, by norm_num, by norm_num [abs_lt]⟩
  have a := congrArg molska najlon_atomi.2.2.2
  rw [(masa_vsota diamin kislina 1).1, (masa_vsota najlon (2 • voda) 1).1, (masa_vsota voda voda 2).2] at a
  push_cast at a
  linear_combination n * a

/-- Stopnja polimerizacije iz molske mase M verige.
trditev: UNI-UMFERI-MATER1/polimeri#primer-4-obrazec
besedilo: »$n = \dfrac{M}{M_0}$« -/
theorem primer_4_obrazec (n M M₀ : ℝ) (h0 : 0 < M₀) : M = n * M₀ ↔ n = M / M₀ := by rw [eq_div_iff h0.ne', eq_comm]

example := primer_4_obrazec 156 30000 192.17 (by norm_num)

/-- Etilenglikol HO–CH₂CH₂–OH. -/
def glikol : El → ℕ := mol 0 1 1 0 0 + 2 • CH2 + mol 0 1 1 0 0
/-- Tereftalna kislina HOOC–C₆H₄–COOH. -/
def tereftalna : El → ℕ := mol 1 1 2 0 0 + mol 6 4 0 0 0 + mol 1 1 2 0 0
/-- Enota PET C₁₀H₈O₄. -/
def pet : El → ℕ := mol 10 8 4 0 0

/-- pomozno -/
theorem pet_atomi : glikol + tereftalna = pet + 2 • voda := by funext e; cases e <;> rfl

/-- Molska masa enote PET iz atomov.
trditev: UNI-UMFERI-MATER1/polimeri#primer-4-enota
besedilo: »$M_0 = 10 \cdot 12{,}011 + 8 \cdot 1{,}008 + 4 \cdot 15{,}999 = 192{,}17$ (v g/mol).« -/
theorem primer_4_enota : molska pet = 10 * 12.011 + 8 * 1.008 + 4 * 15.999 ∧ molska pet = 192.17 := by constructor <;> norm_num [molska, pet, mol, A]

/-- Stopnja polimerizacije PET v primerjavi s PE (na desetice natančno šestdesetkrat manj); enota PET je več kot šestkrat težja od enote PE.
trditev: UNI-UMFERI-MATER1/polimeri#primer-4-odgovor
besedilo: »$n = 30\,000 / 192{,}17 \approx 156$. To je približno šestdesetkrat manj kot pri PE. Ena enota PET je mnogo težja« -/
theorem primer_4_odgovor (n k : ℝ) (h : 30000 = n * molska pet) (hk : 280000 = k * molska (CH2 + CH2)) : n = 30000 / 192.17 ∧ |n - 156| < 0.5 ∧ |k / n - 60| < 5 ∧
    6 * molska (CH2 + CH2) < molska pet := by
  rw [primer_4_enota.2] at h ⊢
  rw [primer_1_enota.2.2] at hk ⊢
  have e : n = 30000 / 192.17 := by rw [eq_div_iff (by norm_num)]; exact h.symm
  have f : k = 280000 / 28.054 := by rw [eq_div_iff (by norm_num)]; exact hk.symm
  rw [e, f]; norm_num [abs_lt]

example := primer_4_odgovor (30000 / 192.17) (280000 / 28.054) (by rw [primer_4_enota.2]; norm_num) (by rw [primer_1_enota.2.2]; norm_num)

/-! ## Pogoste napake in povzetek -/

/-- Pri kondenzaciji je enota lažja od vsote monomerov (najlon, PET); z maso monomerov Mm > M₀ je izračunani n premajhen.
trditev: UNI-UMFERI-MATER1/polimeri#masa-monomerov
besedilo: »Pri kondenzacijski se odcepi voda, zato je enota lažja od vsote monomerov. Če $n$ računaš z maso monomerov, dobiš premajhen $n$.« -/
theorem masa_monomerov (M M₀ Mm : ℝ) (hM : 0 < M) (h0 : 0 < M₀) (hm : M₀ < Mm) : molska najlon < molska diamin + molska kislina ∧ molska pet < molska glikol + molska tereftalna ∧ M / Mm < M / M₀ := by
  have v : 0 < molska voda := by norm_num [molska, voda, mol, A]
  have a := congrArg molska najlon_atomi.2.2.2
  have b := congrArg molska pet_atomi
  rw [(masa_vsota diamin kislina 1).1, (masa_vsota najlon (2 • voda) 1).1, (masa_vsota voda voda 2).2] at a
  rw [(masa_vsota glikol tereftalna 1).1, (masa_vsota pet (2 • voda) 1).1, (masa_vsota voda voda 2).2] at b
  push_cast at a b
  exact ⟨by linarith, by linarith, by gcongr⟩

example := masa_monomerov 30000 192.17 228.2 (by norm_num) (by norm_num) (by norm_num)

/-- Če sta v vzorcu vsaj dva razreda različno dolgih verig, je neenakost stroga.
trditev: UNI-UMFERI-MATER1/polimeri#razlicne-dolzine
besedilo: »Vzorec vsebuje verige različnih dolžin, zato vedno navedemo povprečje in $M_w \geq M_n$.« -/
theorem razlicne_dolzine {ι : Type} [Fintype ι] (N M : ι → ℝ) (h : Vzorec N M) : Mw N M ≥ Mn N M ∧ ((∃ i j, M i ≠ M j) → Mn N M < Mw N M) := by
  refine ⟨(neenakost h).1, ?_⟩
  rintro ⟨i, j, hij⟩
  exact lt_of_le_of_ne (neenakost h).1 fun e => hij ((neenakost h).2.1 e.symm i j)

example := (razlicne_dolzine (![3, 5]) (![1000, 2000]) (dva (by norm_num) (by norm_num) (by norm_num) (by norm_num))).2 ⟨0, 1, by norm_num⟩

/-- Makromolekula iz n enot f: atomi so n-kratnik atomov enote, molska masa nM₀.
trditev: UNI-UMFERI-MATER1/polimeri#makromolekula
besedilo: »Polimer je makromolekula iz $n$ ponavljajočih enot; monomer je izhodna majhna molekula; $n = M/M_0$.« -/
theorem makromolekula (n : ℕ) (f : El → ℕ) (h0 : 0 < molska f) : molska (∑ _ : Fin n, f) = n * molska f ∧ (n : ℝ) = molska (∑ _ : Fin n, f) / molska f := by
  have e : molska (∑ _ : Fin n, f) = n * molska f := by
    rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin]; exact (masa_vsota f f n).2
  exact ⟨e, by rw [e]; field_simp⟩

example := makromolekula 1000 (CH2 + CH2) (by rw [primer_1_enota.2.2]; norm_num)

/-- Povprečji in neenakost.
trditev: UNI-UMFERI-MATER1/polimeri#povzetek-povprecji
besedilo: »Povprečji: $M_n = \sum x_i M_i$, $M_w = \sum w_i M_i$, $M_w \geq M_n$.« -/
theorem povzetek_povprecji {ι : Type} [Fintype ι] (N M : ι → ℝ) (h : Vzorec N M) : (∑ i, N i * M i) / ∑ i, N i = ∑ i, x N i * M i ∧ (∑ i, N i * M i ^ 2) / ∑ i, N i * M i = ∑ i, w N M i * M i ∧
    ∑ i, w N M i * M i ≥ ∑ i, x N i * M i := ⟨(mn_eq N M).symm, (mw_eq N M).symm, (neenakost h).1⟩

example := povzetek_povprecji (![3, 5]) (![1000, 2000]) (dva (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-- Zveza med masnim in številskim deležem ter dokaz neenakosti prek variance.
trditev: UNI-UMFERI-MATER1/polimeri#za-izpit-dokaz
besedilo: »zvezo $w_i = \frac{x_i M_i}{M_n}$ in dokaz, da je $M_w \geq M_n$.« -/
theorem za_izpit_dokaz {ι : Type} [Fintype ι] (N M : ι → ℝ) (h : Vzorec N M) : (∀ i, w N M i = x N i * M i / Mn N M) ∧ Mw N M * Mn N M - Mn N M ^ 2 = ∑ i, x N i * (M i - Mn N M) ^ 2 ∧ Mw N M ≥ Mn N M :=
  ⟨(deleza h).2.2.2, by rw [(razlika h).1, s2]; ring, (neenakost h).1⟩

example := za_izpit_dokaz (![3, 5]) (![1000, 2000]) (dva (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-! ## Naloga 1 -/

/-- Molske mase razredov v nalogi 1. -/
def M4 : Fin 3 → ℝ := ![10000, 20000, 40000]

/-- Številsko povprečje iz masnih deležev.
trditev: UNI-UMFERI-MATER1/polimeri#naloga-1-iz-masnih
besedilo: »V $1\,\mathrm{g}$ vzorca je množina verig razreda $i$ enaka $\frac{w_i}{M_i}$, skupna množina verig pa $\sum \frac{w_i}{M_i}$. Številsko povprečje je masa, deljena z množino verig: $M_n = \dfrac{1}{\sum \frac{w_i}{M_i}}$.« -/
theorem naloga_1_iz_masnih {ι : Type} [Fintype ι] (N M : ι → ℝ) (h : Vzorec N M) (h1 : ∑ i, N i * M i = 1) : (∀ i, N i = w N M i / M i) ∧ ∑ i, N i = ∑ i, w N M i / M i ∧ Mn N M = 1 / ∑ i, w N M i / M i := by
  have a : ∀ i, N i = w N M i / M i := fun i => by rw [w, h1, div_one, mul_div_cancel_right₀ _ (h.2 i).2.ne']
  have b : ∑ i, N i = ∑ i, w N M i / M i := Finset.sum_congr rfl fun i _ => a i
  exact ⟨a, b, by rw [mn_eq, h1, b]⟩

example := naloga_1_iz_masnih (![0.5 / 1000, 0.5 / 2000]) (![1000, 2000]) (dva (by norm_num) (by norm_num) (by norm_num) (by norm_num)) (by norm_num [Fin.sum_univ_two])

/-- Za vsak vzorec (poljubna masa) je Mn = 1/Σ(w/M) in x = (w/M)·Mn.
pomozno -/
theorem iz_w {ι : Type} [Fintype ι] {N M : ι → ℝ} (h : Vzorec N M) : Mn N M = 1 / ∑ i, w N M i / M i ∧ ∀ i, x N i = w N M i / M i * Mn N M := by
  have a := vsoti h
  have b := mn_poz h
  have e : ∀ i, x N i = w N M i / M i * Mn N M := fun i => by
    have := (h.2 i).2
    rw [(deleza h).2.2.2 i]; field_simp
  refine ⟨?_, e⟩
  have s := (deleza h).1
  simp only [e] at s
  rw [← Finset.sum_mul] at s
  exact eq_one_div_of_mul_eq_one_right s

/-- pomozno -/
theorem p4 {N : Fin 3 → ℝ} (h : Vzorec N M4) (h0 : w N M4 0 = 0.20) (h1 : w N M4 1 = 0.50) (h2 : w N M4 2 = 0.30) :
    Mw N M4 = 24000 ∧ ∑ i, w N M4 i / M4 i = 5.25e-5 ∧ Mn N M4 = 1 / 5.25e-5 := by
  have s : ∑ i, w N M4 i / M4 i = 5.25e-5 := by rw [Fin.sum_univ_three, h0, h1, h2]; norm_num [M4]
  exact ⟨by rw [Mw, Fin.sum_univ_three, h0, h1, h2]; norm_num [M4], s, by rw [(iz_w h).1, s]⟩

/-- Zgled za vzorec z masnimi deleži 0,20, 0,50 in 0,30.
pomozno -/
theorem z4 : Vzorec ![8, 10, 3] M4 ∧ w ![8, 10, 3] M4 0 = 0.20 ∧ w ![8, 10, 3] M4 1 = 0.50 ∧ w ![8, 10, 3] M4 2 = 0.30 :=
  ⟨tri (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num), by norm_num [w, M4, Fin.sum_univ_three], by norm_num [w, M4, Fin.sum_univ_three],
    by norm_num [w, M4, Fin.sum_univ_three]⟩

/-- Masno povprečje iz danih masnih deležev.
trditev: UNI-UMFERI-MATER1/polimeri#naloga-1-masno
besedilo: »(a) Masni deleži so dani, zato je $M_w$ neposredna vsota: $M_w = 0{,}20 \cdot 10\,000 + 0{,}50 \cdot 20\,000 + 0{,}30 \cdot 40\,000 = 24\,000$ (v g/mol).« -/
theorem naloga_1_masno (N : Fin 3 → ℝ) (h : Vzorec N M4) (h0 : w N M4 0 = 0.20) (h1 : w N M4 1 = 0.50) (h2 : w N M4 2 = 0.30) :
    Mw N M4 = 0.20 * 10000 + 0.50 * 20000 + 0.30 * 40000 ∧ Mw N M4 = 24000 := by rw [(p4 h h0 h1 h2).1]; norm_num

example := naloga_1_masno _ z4.1 z4.2.1 z4.2.2.1 z4.2.2.2

/-- Množina verig v 1 g.
trditev: UNI-UMFERI-MATER1/polimeri#naloga-1-mnozina
besedilo: »$\sum \frac{w_i}{M_i} = \frac{0{,}20}{10\,000} + \frac{0{,}50}{20\,000} + \frac{0{,}30}{40\,000} = 5{,}25 \cdot 10^{-5}$ (v mol/g).« -/
theorem naloga_1_mnozina (N : Fin 3 → ℝ) (h : Vzorec N M4) (h0 : w N M4 0 = 0.20) (h1 : w N M4 1 = 0.50) (h2 : w N M4 2 = 0.30) :
    ∑ i, w N M4 i / M4 i = 0.20 / 10000 + 0.50 / 20000 + 0.30 / 40000 ∧ ∑ i, w N M4 i / M4 i = 5.25e-5 := by rw [(p4 h h0 h1 h2).2.1]; norm_num

example := naloga_1_mnozina _ z4.1 z4.2.1 z4.2.2.1 z4.2.2.2

/-- Številsko povprečje.
trditev: UNI-UMFERI-MATER1/polimeri#naloga-1-stevilsko
besedilo: »$M_n = \dfrac{1}{5{,}25 \cdot 10^{-5}} \approx 19\,048$ (v g/mol).« -/
theorem naloga_1_stevilsko (N : Fin 3 → ℝ) (h : Vzorec N M4) (h0 : w N M4 0 = 0.20) (h1 : w N M4 1 = 0.50) (h2 : w N M4 2 = 0.30) : Mn N M4 = 1 / 5.25e-5 ∧ |Mn N M4 - 19048| < 0.5 := by
  have a := (p4 h h0 h1 h2).2.2
  exact ⟨a, by rw [a]; norm_num [abs_lt]⟩

example := naloga_1_stevilsko _ z4.1 z4.2.1 z4.2.2.1 z4.2.2.2

/-- Številski deleži; najkrajših verig je po masi petina, po številu nekaj manj kot dve petini.
trditev: UNI-UMFERI-MATER1/polimeri#naloga-1-preizkus
besedilo: »Preizkus s številskimi deleži $x_i = \frac{w_i}{M_i} M_n$: $x_1 \approx 0{,}381$, $x_2 \approx 0{,}476$, $x_3 \approx 0{,}143$; vsota je $1$. Najkrajših verig je po masi petina, po številu pa skoraj dve petini.« -/
theorem naloga_1_preizkus (N : Fin 3 → ℝ) (h : Vzorec N M4) (h0 : w N M4 0 = 0.20) (h1 : w N M4 1 = 0.50) (h2 : w N M4 2 = 0.30) : (∀ i, x N i = w N M4 i / M4 i * Mn N M4) ∧
    |x N 0 - 0.381| < 0.0005 ∧ |x N 1 - 0.476| < 0.0005 ∧ |x N 2 - 0.143| < 0.0005 ∧ x N 0 + x N 1 + x N 2 = 1 ∧ (∀ i, M4 0 ≤ M4 i) ∧ w N M4 0 = 1 / 5 ∧ x N 0 < 2 / 5 ∧ 2 / 5 - x N 0 < 0.02 := by
  have a := p4 h h0 h1 h2
  have e := (iz_w h).2
  have e0 : x N 0 = 8 / 21 := by rw [e, h0, a.2.2]; norm_num [M4]
  have e1 : x N 1 = 10 / 21 := by rw [e, h1, a.2.2]; norm_num [M4]
  have e2 : x N 2 = 3 / 21 := by rw [e, h2, a.2.2]; norm_num [M4]
  refine ⟨e, ?_, ?_, ?_, ?_, ?_, by rw [h0]; norm_num, by rw [e0]; norm_num, by rw [e0]; norm_num⟩
  · rw [e0]; norm_num [abs_lt]
  · rw [e1]; norm_num [abs_lt]
  · rw [e2]; norm_num [abs_lt]
  · rw [e0, e1, e2]; norm_num
  · intro i; fin_cases i <;> norm_num [M4]

example := naloga_1_preizkus _ z4.1 z4.2.1 z4.2.2.1 z4.2.2.2

/-- Indeks polidisperznosti.
trditev: UNI-UMFERI-MATER1/polimeri#naloga-1-indeks
besedilo: »Indeks polidisperznosti: $\dfrac{24\,000}{19\,048} \approx 1{,}26$.« -/
theorem naloga_1_indeks (N : Fin 3 → ℝ) (h : Vzorec N M4) (h0 : w N M4 0 = 0.20) (h1 : w N M4 1 = 0.50) (h2 : w N M4 2 = 0.30) :
    |Mw N M4 / Mn N M4 - 1.26| < 0.005 ∧ |(24000 : ℝ) / 19048 - 1.26| < 0.005 := by
  have a := p4 h h0 h1 h2
  rw [a.1, a.2.2]; norm_num [abs_lt]

example := naloga_1_indeks _ z4.1 z4.2.1 z4.2.2.1 z4.2.2.2

/-- Številsko povprečna stopnja polimerizacije.
trditev: UNI-UMFERI-MATER1/polimeri#naloga-1-stopnja
besedilo: »(b) $n = \dfrac{M_n}{M_0} = \dfrac{19\,048}{226{,}32} \approx 84$.« -/
theorem naloga_1_stopnja (N : Fin 3 → ℝ) (h : Vzorec N M4) (h0 : w N M4 0 = 0.20) (h1 : w N M4 1 = 0.50) (h2 : w N M4 2 = 0.30) :
    |Mn N M4 / 226.32 - 84| < 0.5 ∧ |(19048 : ℝ) / 226.32 - 84| < 0.5 := by
  rw [(p4 h h0 h1 h2).2.2]; norm_num [abs_lt]

example := naloga_1_stopnja _ z4.1 z4.2.1 z4.2.2.1 z4.2.2.2

/-- Množina enot v 50 kg; enota je iz enega diamina in ene kisline (brez dveh molekul vode).
trditev: UNI-UMFERI-MATER1/polimeri#naloga-1-enote
besedilo: »(c) Množina ponavljajočih enot: $\dfrac{50\,000}{226{,}32} \approx 220{,}93$ (v mol). Vsaka enota vsebuje po en ostanek diamina in kisline, zato porabimo po $220{,}93\,\mathrm{mol}$ vsakega monomera.« -/
theorem naloga_1_enote (n : ℝ) (h : 50000 = n * 226.32) : n = 50000 / 226.32 ∧ |n - 220.93| < 0.005 ∧ diamin + kislina = najlon + 2 • voda := by
  have e : n = 50000 / 226.32 := by rw [eq_div_iff (by norm_num)]; exact h.symm
  exact ⟨e, by rw [e]; norm_num [abs_lt], najlon_atomi.2.2.2⟩

example := naloga_1_enote (50000 / 226.32) (by norm_num)

/-- Masi monomerov z zaokroženo množino 220,93 mol; z nezaokroženo množino se kislina razlikuje za manj kot 1 g.
trditev: UNI-UMFERI-MATER1/polimeri#naloga-1-monomera
besedilo: »Masa heksametilendiamina: $220{,}93 \cdot 116{,}21 \approx 25\,674$ (v g); masa adipinske kisline: $220{,}93 \cdot 146{,}14 \approx 32\,287$ (v g).« -/
theorem naloga_1_monomera : |(220.93 : ℝ) * 116.21 - 25674| < 0.5 ∧ |(220.93 : ℝ) * 146.14 - 32287| < 0.5 ∧ |(50000 : ℝ) / 226.32 * 116.21 - 25674| < 0.5 ∧ |(50000 : ℝ) / 226.32 * 146.14 - 32287| < 1 := by
  norm_num [abs_lt]

/-- Voda.
trditev: UNI-UMFERI-MATER1/polimeri#naloga-1-voda
besedilo: »Voda: na enoto nastaneta dve molekuli, torej $2 \cdot 220{,}93 = 441{,}86$ (v mol) in $441{,}86 \cdot 18{,}015 \approx 7960$ (v g).« -/
theorem naloga_1_voda : (2 : ℝ) * 220.93 = 441.86 ∧ |(441.86 : ℝ) * 18.015 - 7960| < 0.5 ∧ |(2 : ℝ) * (50000 / 226.32) * 18.015 - 7960| < 0.5 := by norm_num [abs_lt]

/-- Vsoti zaokroženih mas se razlikujeta za 1 g; z nezaokroženo množino n enot sta masi monomerov in produktov natanko enaki.
trditev: UNI-UMFERI-MATER1/polimeri#naloga-1-ohranitev
besedilo: »Preizkus z ohranitvijo mase: $25\,674 + 32\,287 = 57\,961$ (v g) monomerov, $50\,000 + 7960 = 57\,960$ (v g) produktov; razlika $1\,\mathrm{g}$ je zaokrožitev.« -/
theorem naloga_1_ohranitev (n : ℝ) : (25674 : ℝ) + 32287 = 57961 ∧ (50000 : ℝ) + 7960 = 57960 ∧ (57961 : ℝ) - 57960 = 1 ∧ n * 116.21 + n * 146.14 = n * 226.32 + 2 * n * 18.015 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by ring⟩

/-- Odgovor.
trditev: UNI-UMFERI-MATER1/polimeri#naloga-1-odgovor
besedilo: »Odgovor: $M_w = 24\,000\,\mathrm{g/mol}$, $M_n \approx 19\,000\,\mathrm{g/mol}$, indeks polidisperznosti $1{,}26$, $n \approx 84$. Za $50\,\mathrm{kg}$ najlona porabimo okoli $25{,}7\,\mathrm{kg}$ diamina in $32{,}3\,\mathrm{kg}$ kisline, nastane pa okoli $7{,}96\,\mathrm{kg}$ vode.« -/
theorem naloga_1_odgovor (N : Fin 3 → ℝ) (h : Vzorec N M4) (h0 : w N M4 0 = 0.20) (h1 : w N M4 1 = 0.50) (h2 : w N M4 2 = 0.30) : Mw N M4 = 24000 ∧ |Mn N M4 - 19000| < 500 ∧
    |Mw N M4 / Mn N M4 - 1.26| < 0.005 ∧ |Mn N M4 / 226.32 - 84| < 0.5 ∧ |50000 / 226.32 * 116.21 / 1000 - (25.7 : ℝ)| < 0.05 ∧ |50000 / 226.32 * 146.14 / 1000 - (32.3 : ℝ)| < 0.05 ∧
    |2 * (50000 / 226.32) * 18.015 / 1000 - (7.96 : ℝ)| < 0.005 := by
  have a := p4 h h0 h1 h2
  exact ⟨a.1, by rw [a.2.2]; norm_num [abs_lt], (naloga_1_indeks N h h0 h1 h2).1, (naloga_1_stopnja N h h0 h1 h2).1, by norm_num [abs_lt], by norm_num [abs_lt], by norm_num [abs_lt]⟩

example := naloga_1_odgovor _ z4.1 z4.2.1 z4.2.2.1 z4.2.2.2

/-! ## Naloga 2 -/

/-- Masno povprečje s številskimi deleži.
trditev: UNI-UMFERI-MATER1/polimeri#naloga-2-vstavimo
besedilo: »(a) V $M_w = \sum w_i M_i$ vstavimo $w_i = \frac{x_i M_i}{M_n}$: $M_w = \dfrac{\sum x_i M_i^2}{M_n}$.« -/
theorem naloga_2_vstavimo {ι : Type} [Fintype ι] (N M : ι → ℝ) (h : Vzorec N M) : (∀ i, w N M i = x N i * M i / Mn N M) ∧ Mw N M = (∑ i, x N i * M i ^ 2) / Mn N M := ⟨(deleza h).2.2.2, mw_x h⟩

example := naloga_2_vstavimo (![3, 5]) (![1000, 2000]) (dva (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-- Razlika.
trditev: UNI-UMFERI-MATER1/polimeri#naloga-2-razlika
besedilo: »Poglejmo razliko $M_w M_n - M_n^2 = \sum x_i M_i^2 - M_n^2$.« -/
theorem naloga_2_razlika {ι : Type} [Fintype ι] (N M : ι → ℝ) (h : Vzorec N M) : Mw N M * Mn N M - Mn N M ^ 2 = ∑ i, x N i * M i ^ 2 - Mn N M ^ 2 := by
  rw [mw_x h, div_mul_cancel₀ _ (mn_poz h).ne']

example := naloga_2_razlika (![3, 5]) (![1000, 2000]) (dva (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-- Razvoj kvadrata.
trditev: UNI-UMFERI-MATER1/polimeri#naloga-2-kvadrat
besedilo: »Ker je $\sum x_i = 1$ in $\sum x_i M_i = M_n$, velja $\sum x_i (M_i - M_n)^2 = \sum x_i M_i^2 - 2M_n \sum x_i M_i + M_n^2 \sum x_i = \sum x_i M_i^2 - M_n^2$.« -/
theorem naloga_2_kvadrat {ι : Type} [Fintype ι] (N M : ι → ℝ) (h : Vzorec N M) : ∑ i, x N i = 1 ∧ ∑ i, x N i * M i = Mn N M ∧
    ∑ i, x N i * (M i - Mn N M) ^ 2 = ∑ i, x N i * M i ^ 2 - 2 * Mn N M * ∑ i, x N i * M i + Mn N M ^ 2 * ∑ i, x N i ∧ ∑ i, x N i * (M i - Mn N M) ^ 2 = ∑ i, x N i * M i ^ 2 - Mn N M ^ 2 :=
  ⟨(deleza h).1, rfl, (varianca h).1, (varianca h).2⟩

example := naloga_2_kvadrat (![3, 5]) (![1000, 2000]) (dva (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-- Sklep dokaza.
trditev: UNI-UMFERI-MATER1/polimeri#naloga-2-sklep
besedilo: »Torej je $M_w M_n - M_n^2 = \sum x_i (M_i - M_n)^2 \geq 0$, ker je vsota nenegativnih členov. Delimo z $M_n > 0$ in dobimo $M_w \geq M_n$.« -/
theorem naloga_2_sklep {ι : Type} [Fintype ι] (N M : ι → ℝ) (h : Vzorec N M) : Mw N M * Mn N M - Mn N M ^ 2 = ∑ i, x N i * (M i - Mn N M) ^ 2 ∧ (∀ i, 0 ≤ x N i * (M i - Mn N M) ^ 2) ∧
    0 ≤ ∑ i, x N i * (M i - Mn N M) ^ 2 ∧ 0 < Mn N M ∧ Mw N M ≥ Mn N M :=
  ⟨by rw [(razlika h).1, s2]; ring, fun i => mul_nonneg ((deleza h).2.2.1 i).le (sq_nonneg _), s2_nenegativna h, mn_poz h, (neenakost h).1⟩

example := naloga_2_sklep (![3, 5]) (![1000, 2000]) (dva (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-- Pogoj enakosti.
trditev: UNI-UMFERI-MATER1/polimeri#naloga-2-enakost
besedilo: »Enakost velja natanko tedaj, ko je vsak člen enak $0$, torej ko imajo vse verige enako molsko maso $M_i = M_n$ (indeks polidisperznosti $1$).« -/
theorem naloga_2_enakost {ι : Type} [Fintype ι] (N M : ι → ℝ) (h : Vzorec N M) : (Mw N M = Mn N M ↔ ∀ i, x N i * (M i - Mn N M) ^ 2 = 0) ∧ (Mw N M = Mn N M ↔ ∀ i, M i = Mn N M) ∧
    (Mw N M = Mn N M ↔ Mw N M / Mn N M = 1) := by
  have a : Mw N M = Mn N M ↔ ∀ i, M i = Mn N M := (neenakost h).2.trans (s2_nic h).2.symm
  refine ⟨a.trans ⟨fun g i => by rw [← g i]; simp, fun g i => ?_⟩, a, by rw [div_eq_one_iff_eq (mn_poz h).ne']⟩
  rcases mul_eq_zero.1 (g i) with k | k
  · exact absurd k ((deleza h).2.2.1 i).ne'
  · exact sub_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 k)

example := naloga_2_enakost (![3, 5]) (![1000, 2000]) (dva (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-- Molski masi vzorcev v mešanici. -/
def M5 : Fin 2 → ℝ := ![10000, 90000]

/-- pomozno -/
theorem p5 {N : Fin 2 → ℝ} (h : Vzorec N M5) (e : N 0 * M5 0 = N 1 * M5 1) :
    N 0 = 9 * N 1 ∧ w N M5 0 = 0.5 ∧ w N M5 1 = 0.5 ∧ Mw N M5 = 50000 ∧ ∑ i, w N M5 i / M5 i = 0.5 / 10000 + 0.5 / 90000 ∧ Mn N M5 = 18000 ∧ x N 0 = 0.9 ∧ x N 1 = 0.1 := by
  have p := (h.2 1).1
  have k : N 0 = 9 * N 1 := by simp [M5] at e; linarith
  have w0 : w N M5 0 = 0.5 := by rw [w, Fin.sum_univ_two, e, ← two_mul]; have := (h.2 1).2; field_simp; norm_num
  have w1 : w N M5 1 = 0.5 := by have := (deleza h).2.1; rw [Fin.sum_univ_two, w0] at this; linarith
  have x0 : x N 0 = 0.9 := by rw [x, Fin.sum_univ_two, k]; field_simp; norm_num
  have x1 : x N 1 = 0.1 := by rw [x, Fin.sum_univ_two, k]; field_simp; norm_num
  exact ⟨k, w0, w1, by rw [Mw, Fin.sum_univ_two, w0, w1]; norm_num [M5], by rw [Fin.sum_univ_two, w0, w1]; norm_num [M5], by rw [Mn, Fin.sum_univ_two, x0, x1]; norm_num [M5], x0, x1⟩

/-- Zgled mešanice: devetkrat več kratkih verig.
pomozno -/
theorem z5 : Vzorec ![9, 1] M5 ∧ (![9, 1] : Fin 2 → ℝ) 0 * M5 0 = (![9, 1] : Fin 2 → ℝ) 1 * M5 1 :=
  ⟨dva (by norm_num) (by norm_num) (by norm_num) (by norm_num), by norm_num [M5]⟩

/-- Enaki masi dveh vzorcev: masno povprečje mešanice.
trditev: UNI-UMFERI-MATER1/polimeri#naloga-2-mesanica-masno
besedilo: »(b) Masna deleža sta $w_1 = w_2 = 0{,}5$, zato $M_w = 0{,}5 \cdot 10\,000 + 0{,}5 \cdot 90\,000 = 50\,000$ (v g/mol).« -/
theorem naloga_2_mesanica_masno (N : Fin 2 → ℝ) (h : Vzorec N M5) (e : N 0 * M5 0 = N 1 * M5 1) : w N M5 0 = 0.5 ∧ w N M5 1 = 0.5 ∧ Mw N M5 = 0.5 * 10000 + 0.5 * 90000 ∧ Mw N M5 = 50000 := by
  have a := p5 h e
  exact ⟨a.2.1, a.2.2.1, by rw [a.2.2.2.1]; norm_num, a.2.2.2.1⟩

example := naloga_2_mesanica_masno _ z5.1 z5.2

/-- Številsko povprečje mešanice (natanko 18 000).
trditev: UNI-UMFERI-MATER1/polimeri#naloga-2-mesanica-stevilsko
besedilo: »Množina verig v $1\,\mathrm{g}$ mešanice: $\frac{0{,}5}{10\,000} + \frac{0{,}5}{90\,000} \approx 5{,}556 \cdot 10^{-5}$ (v mol/g), zato $M_n = \dfrac{1}{5{,}556 \cdot 10^{-5}} \approx 18\,000$ (v g/mol).« -/
theorem naloga_2_mesanica_stevilsko (N : Fin 2 → ℝ) (h : Vzorec N M5) (e : N 0 * M5 0 = N 1 * M5 1) : ∑ i, w N M5 i / M5 i = 0.5 / 10000 + 0.5 / 90000 ∧ |(0.5 : ℝ) / 10000 + 0.5 / 90000 - 5.556e-5| < 0.0005e-5 ∧
    Mn N M5 = 1 / ∑ i, w N M5 i / M5 i ∧ Mn N M5 = 18000 ∧ |(1 : ℝ) / 5.556e-5 - 18000| < 5 := by
  have a := p5 h e
  exact ⟨a.2.2.2.2.1, by norm_num [abs_lt], (iz_w h).1, a.2.2.2.2.2.1, by norm_num [abs_lt]⟩

example := naloga_2_mesanica_stevilsko _ z5.1 z5.2

/-- Številska deleža iz enakih mas.
trditev: UNI-UMFERI-MATER1/polimeri#naloga-2-mesanica-deleza
besedilo: »Številska deleža: v enaki masi je kratkih verig devetkrat več kot dolgih, torej $x_1 = 0{,}9$ in $x_2 = 0{,}1$. Preizkus: $0{,}9 \cdot 10\,000 + 0{,}1 \cdot 90\,000 = 18\,000$ (v g/mol).« -/
theorem naloga_2_mesanica_deleza (N : Fin 2 → ℝ) (h : Vzorec N M5) (e : N 0 * M5 0 = N 1 * M5 1) : N 0 = 9 * N 1 ∧ x N 0 = 0.9 ∧ x N 1 = 0.1 ∧ (0.9 : ℝ) * 10000 + 0.1 * 90000 = 18000 := by
  have a := p5 h e
  exact ⟨a.1, a.2.2.2.2.2.2.1, a.2.2.2.2.2.2.2, by norm_num⟩

example := naloga_2_mesanica_deleza _ z5.1 z5.2

/-- Indeks polidisperznosti mešanice.
trditev: UNI-UMFERI-MATER1/polimeri#naloga-2-mesanica-indeks
besedilo: »Indeks polidisperznosti: $\dfrac{50\,000}{18\,000} \approx 2{,}78$.« -/
theorem naloga_2_mesanica_indeks (N : Fin 2 → ℝ) (h : Vzorec N M5) (e : N 0 * M5 0 = N 1 * M5 1) : Mw N M5 / Mn N M5 = 50000 / 18000 ∧ |Mw N M5 / Mn N M5 - 2.78| < 0.005 := by
  have a := p5 h e
  rw [a.2.2.2.1, a.2.2.2.2.2.1]; norm_num [abs_lt]

example := naloga_2_mesanica_indeks _ z5.1 z5.2

/-- Odgovor.
trditev: UNI-UMFERI-MATER1/polimeri#naloga-2-odgovor
besedilo: »Odgovor: $M_n = 18\,000\,\mathrm{g/mol}$, $M_w = 50\,000\,\mathrm{g/mol}$, indeks $2{,}78$. Vrednost $50\,000\,\mathrm{g/mol}$ je masno povprečje; številsko povprečje je nižje, ker je kratkih verig $90\,\%$ po številu, čeprav jih je po masi le polovica.« -/
theorem naloga_2_odgovor (N : Fin 2 → ℝ) (h : Vzorec N M5) (e : N 0 * M5 0 = N 1 * M5 1) :
    Mn N M5 = 18000 ∧ Mw N M5 = 50000 ∧ |Mw N M5 / Mn N M5 - 2.78| < 0.005 ∧ Mn N M5 < Mw N M5 ∧ x N 0 = 90 / 100 ∧ w N M5 0 = 1 / 2 := by
  have a := p5 h e
  exact ⟨a.2.2.2.2.2.1, a.2.2.2.1, (naloga_2_mesanica_indeks N h e).2, by rw [a.2.2.2.1, a.2.2.2.2.2.1]; norm_num, by rw [a.2.2.2.2.2.2.1]; norm_num, by rw [a.2.1]; norm_num⟩

example := naloga_2_odgovor _ z5.1 z5.2

/-! ## Naloga 3 in kviz -/

/-- Eten CH₂=CH₂ in enota –CH₂–CH₂– imata iste atome (C₂H₄).
trditev: UNI-UMFERI-MATER1/polimeri#enota-in-monomer
besedilo: »enota $\mathrm{C_2H_4}$ ima enake atome kot monomer.« -/
theorem enota_in_monomer (n : ℕ) : CH2 + CH2 = mol 2 4 0 0 0 ∧ ∑ _ : Fin n, (CH2 + CH2) = n • mol 2 4 0 0 0 := by
  have a := primer_1_enota.1
  exact ⟨a, by rw [a, Finset.sum_const, Finset.card_univ, Fintype.card_fin]⟩

/-- Enota PET iz ene molekule glikola in ene kisline brez dveh molekul vode: atomi in molska masa.
trditev: UNI-UMFERI-MATER1/polimeri#naloga-3-enota
besedilo: »Enota nastane iz ene molekule glikola in ene kisline, pri tem nastaneta dve estrski vezi in dve molekuli vode: $M_0 = 62{,}068 + 166{,}132 - 2 \cdot 18{,}015 = 192{,}17$ (v g/mol). To se ujema z enoto $\mathrm{C_{10}H_8O_4}$.« -/
theorem naloga_3_enota (M₀ : ℝ) (h : 62.068 + 166.132 = M₀ + 2 * 18.015) : glikol + tereftalna = mol 10 8 4 0 0 + 2 • voda ∧ M₀ = 62.068 + 166.132 - 2 * 18.015 ∧ M₀ = 192.17 ∧ molska (mol 10 8 4 0 0) = 192.17 ∧
    molska glikol = 62.068 ∧ |molska tereftalna - 166.132| < 0.0005 := by
  refine ⟨pet_atomi, by linarith, by linarith, primer_4_enota.2, ?_, ?_⟩ <;> norm_num [molska, glikol, tereftalna, CH2, mol, A, abs_lt]

example := naloga_3_enota 192.17 (by norm_num)

/-- Molska masa enote PET po ohranitvi mase in po atomih.
trditev: UNI-UMFERI-MATER1/polimeri#naloga-3-odgovor
besedilo: »$M_0(\mathrm{PET}) = 192{,}17\,\mathrm{g/mol}$« -/
theorem naloga_3_odgovor : molska pet = 192.17 ∧ molska pet = molska glikol + molska tereftalna - 2 * molska voda := by
  refine ⟨primer_4_enota.2, ?_⟩
  have b := congrArg molska pet_atomi
  rw [(masa_vsota glikol tereftalna 1).1, (masa_vsota pet (2 • voda) 1).1, (masa_vsota voda voda 2).2] at b
  push_cast at b
  linarith

/-- Polistiren: molska masa enote C₈H₈ je na dve decimalki 104,15; iz M = nM₀ sledi n = 2000.
trditev: UNI-UMFERI-MATER1/polimeri#kviz-polistiren
besedilo: »$n = M/M_0 = 208\,300 / 104{,}15 = 2000$.« -/
theorem kviz_polistiren (n : ℝ) (h : 208300 = n * 104.15) : |molska (mol 8 8 0 0 0) - 104.15| < 0.005 ∧ n = 208300 / 104.15 ∧ n = 2000 := by
  refine ⟨by norm_num [molska, mol, A, abs_lt], by linarith, by linarith⟩

example := kviz_polistiren 2000 (by norm_num)

/-- Številsko povprečje; navadno povprečje (40 000) in masno povprečje (okoli 52 700) sta drugačna.
trditev: UNI-UMFERI-MATER1/polimeri#kviz-povprecje
besedilo: »$M_n = 0{,}4 \cdot 20\,000 + 0{,}6 \cdot 60\,000 = 44\,000\,\mathrm{g/mol}$.« -/
theorem kviz_povprecje (N : Fin 2 → ℝ) (h : Vzorec N ![20000, 60000]) (h0 : x N 0 = 0.4) (h1 : x N 1 = 0.6) : Mn N ![20000, 60000] = 0.4 * 20000 + 0.6 * 60000 ∧ Mn N ![20000, 60000] = 44000 ∧
    ((20000 : ℝ) + 60000) / 2 = 40000 ∧ |Mw N ![20000, 60000] - 52700| < 50 := by
  have a : Mn N ![20000, 60000] = 44000 := by rw [Mn, Fin.sum_univ_two, h0, h1]; norm_num
  refine ⟨by rw [a]; norm_num, a, by norm_num, ?_⟩
  rw [mw_x h, a, Fin.sum_univ_two, h0, h1]; norm_num [abs_lt]

example := kviz_povprecje (![2, 3]) (dva (by norm_num) (by norm_num) (by norm_num) (by norm_num)) (by norm_num [x, Fin.sum_univ_two]) (by norm_num [x, Fin.sum_univ_two])

end Evklid.Lekcije.UNI_UMFERI_MATER1.Polimeri
