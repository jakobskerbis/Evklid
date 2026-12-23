/-
vir: content/lessons/KEM-OS-9/alkoholi.md
sha256: 26d6f47c084445dc915d19da57c3a6e469d21c23fd5bd26a00828d5563a23576
Model: formula snovi je preslikava elementov v število atomov, molska masa `M` (g/mol) je vsota relativnih atomskih mas H 1, C 12, O 16;
enačba je urejena, ko ima vsak element na obeh straneh enako atomov. Alkan z n atomi C je CₙH₂ₙ₊₂, alkohol nastane iz njega, ko en atom H nadomesti
skupina OH. Porabljene in nastale množine (mol) ohranijo atome vsakega elementa (`Ohranitev`), masa (g) je vsota n · M. Masni delež je w = m/m(raztopine),
masna koncentracija γ = m/V (g/L), hitrost razgradnje v = m/t (g/h, stalna). Vrelišča v °C so podatki tabele lekcije. »Približno« ima meje pol zadnjega
zapisanega mesta; »skoraj 3 ure« pomeni med 2,5 in 3, »približno 10 ur« 10 ± 0,5.
Ni v Leanu: da –OH dvigne vrelišče za več kot 100 °C tudi pri daljših verigah (dokazano za tri vrstice tabele), privlak med skupinami OH in vodikove vezi, topnost, nevtralnost raztopine, vpliv na telo, strupenost, razkuževanje, izvor besede, poimenovanje,
vrednost 7 g/h (podatek), da kava ali spanje ne pospešita razgradnje, analogija z jeziki, risba, simulacija, besedila nalog.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false

@[expose] public section

namespace Evklid.Lekcije.KEM_OS_9.Alkoholi

/-- Kemijski elementi, ki nastopajo v lekciji. -/
inductive El
  | H | C | O

/-- Formula snovi: koliko atomov vsakega elementa je v enem delcu (molekuli ali formulski enoti). -/
abbrev Snov := El → ℕ

/-- Vsi elementi lekcije. -/
def vsi : List El := [.H, .C, .O]

/-- Relativne atomske mase, zaokrožene kot v lekciji. -/
def Ar : El → ℕ
  | .H => 1
  | .C => 12
  | .O => 16

/-- Molska masa (g/mol): vsota relativnih atomskih mas vseh atomov v formuli. -/
def M (f : Snov) : ℕ := (vsi.map fun e => Ar e * f e).sum

/-- Število atomov elementa `e` na eni strani enačbe s koeficienti. -/
def atomi (s : List (ℕ × Snov)) (e : El) : ℕ := (s.map fun p => p.1 * p.2 e).sum

/-- Enačba je urejena: vsak element ima na obeh straneh enako število atomov. -/
def Urejena (L D : List (ℕ × Snov)) : Prop := ∀ e, atomi L e = atomi D e

/-- Množina (mol) atomov elementa `e` v danih množinah snovi. -/
def molAtomov (s : List (ℝ × Snov)) (e : El) : ℝ := (s.map fun p => p.1 * (p.2 e : ℝ)).sum

/-- Porabljene množine `L` in nastale množine `D` ohranijo atome vsakega elementa. -/
def Ohranitev (L D : List (ℝ × Snov)) : Prop := ∀ e, molAtomov L e = molAtomov D e

/-- Skupna masa (g) danih množin snovi: vsota `n · M`. -/
def masa (s : List (ℝ × Snov)) : ℝ := (s.map fun p => p.1 * (M p.2 : ℝ)).sum

/-- Alkan z `n` atomi C: CₙH₂ₙ₊₂. -/
def alkan (n : ℕ) : Snov | .H => 2 * n + 2 | .C => n | .O => 0
/-- En atom H. -/
def H : Snov | .H => 1 | .C => 0 | .O => 0
/-- Hidroksilna skupina OH. -/
def OH : Snov | .H => 1 | .C => 0 | .O => 1
/-- Alkohol iz alkana z `n` atomi C: en H odstranimo in dodamo skupino OH. -/
def alkohol (n : ℕ) : Snov := fun e => alkan n e - H e + OH e
/-- Skupina CₙH₂ₙ₊₁. -/
def alkil (n : ℕ) : Snov | .H => 2 * n + 1 | .C => n | .O => 0
/-- Skupina CH₂. -/
def CH2 : Snov | .H => 2 | .C => 1 | .O => 0
/-- Skupina CH₃. -/
def CH3 : Snov | .H => 3 | .C => 1 | .O => 0
/-- Etanol C₂H₅OH. -/
def etanol : Snov := fun e => alkil 2 e + OH e
/-- Glukoza C₆H₁₂O₆. -/
def glukoza : Snov | .H => 12 | .C => 6 | .O => 6
/-- Kisik O₂. -/
def O2 : Snov | .H => 0 | .C => 0 | .O => 2
/-- Ogljikov dioksid CO₂. -/
def CO2 : Snov | .H => 0 | .C => 1 | .O => 2
/-- Voda H₂O. -/
def H2O : Snov | .H => 2 | .C => 0 | .O => 1

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem metanol : M etanol = 46 := rfl

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mglukoza : M glukoza = 180 := rfl

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mCO2 : M CO2 = 44 := rfl

/-- Alkohol je alkilna skupina s skupino OH.
pomozno -/
theorem alkohol_eq (n : ℕ) : alkohol n = fun e => alkil n e + OH e := by
  funext e; cases e <;> simp [alkohol, alkan, alkil, H, OH]

/-! ## Razlaga -/

/-- Korak 1: racionalna formula CH₃–CH₂–OH ima iste atome kot C₂H₅OH.
trditev: KEM-OS-9/alkoholi#racionalna
besedilo: »Racionalna formula je $\mathrm{CH_3{-}CH_2{-}OH}$, pogosto pišemo $\mathrm{C_2H_5OH}$.« -/
theorem racionalna : ∀ e, CH3 e + CH2 e + OH e = etanol e := by intro e; cases e <;> rfl

/-- Korak 3: iz metana CH₃OH, iz propana C₃H₇OH.
trditev: KEM-OS-9/alkoholi#metanol-propanol
besedilo: »Iz metana dobimo metanol, $\mathrm{CH_3OH}$. Iz propana propanol, $\mathrm{C_3H_7OH}$« -/
theorem metanol_propanol : (∀ e, alkohol 1 e = CH3 e + OH e) ∧ (∀ e, alkohol 3 e = alkil 3 e + OH e) ∧ alkil 3 .C = 3 ∧ alkil 3 .H = 7 := by
  refine ⟨?_, ?_, rfl, rfl⟩ <;> intro e <;> cases e <;> rfl

/-- Korak 4: zamenjava enega H v alkanu s skupino OH da splošno formulo CₙH₂ₙ₊₁OH.
trditev: KEM-OS-9/alkoholi#splosna
besedilo: »Alkoholi brez obročev z eno skupino $\mathrm{{-}OH}$ in samo enojnimi vezmi imajo splošno formulo $\mathrm{C}_n\mathrm{H}_{2n+1}\mathrm{OH}$.« -/
theorem splosna (n : ℕ) : alkohol n = (fun e => alkil n e + OH e) ∧ alkil n .C = n ∧ alkil n .H = 2 * n + 1 ∧
    alkohol n .C = n ∧ alkohol n .O = 1 := by
  refine ⟨alkohol_eq n, rfl, rfl, ?_, ?_⟩ <;> simp [alkohol, alkan, H, OH]

/-- Simulacija: etanol ima eno skupino CH₂ več kot metanol, skupina OH je pri obeh ista.
trditev: KEM-OS-9/alkoholi#razlika-ch2
besedilo: »molekuli se razlikujeta le za eno skupino $\mathrm{CH_2}$, skupina $\mathrm{{-}OH}$ pa je pri obeh enaka.« -/
theorem razlika_ch2 : (∀ e, alkohol 2 e = alkohol 1 e + CH2 e) ∧ alkohol 1 = (fun e => alkil 1 e + OH e) ∧
    alkohol 2 = (fun e => alkil 2 e + OH e) := by
  refine ⟨?_, alkohol_eq 1, alkohol_eq 2⟩
  intro e; cases e <;> rfl

/-- Tabela vrelišč (alkan, alkohol) v °C za 1, 2 in 3 atome C. -/
def vrelisca : List (ℤ × ℤ) := [(-162, 65), (-89, 78), (-42, 97)]

/-- Razlaga: v vseh treh vrsticah tabele je razlika vrelišč večja od 100 °C.
trditev: KEM-OS-9/alkoholi#vrelisce
besedilo: »V tabeli je vrelišče alkohola povsod za več kot $100\,^\circ\text{C}$ višje kot pri alkanu« -/
theorem vrelisce : ∀ p ∈ vrelisca, 100 < p.2 - p.1 := by decide

example := vrelisce (-162, 65) (by decide)

/-- Lastnosti etanola: enačba gorenja je urejena.
trditev: KEM-OS-9/alkoholi#gorenje
besedilo: »$$\mathrm{C_2H_5OH + 3\,O_2 \rightarrow 2\,CO_2 + 3\,H_2O}$$« -/
theorem gorenje : Urejena [(1, etanol), (3, O2)] [(2, CO2), (3, H2O)] := by intro e; cases e <;> rfl

/-- Alkoholno vrenje: enačba je urejena.
trditev: KEM-OS-9/alkoholi#vrenje
besedilo: »$$\mathrm{C_6H_{12}O_6 \rightarrow 2\,C_2H_5OH + 2\,CO_2}$$« -/
theorem vrenje : Urejena [(1, glukoza)] [(2, etanol), (2, CO2)] := by intro e; cases e <;> rfl

/-- Vrenje v množinah: ohranitev atomov C, H in O da dvakrat toliko etanola (in CO₂) kot glukoze.
pomozno -/
theorem vrenje_mnozine (g e c : ℝ) : Ohranitev [(g, glukoza)] [(e, etanol), (c, CO2)] ↔ e = 2 * g ∧ c = 2 * g := by
  constructor
  · intro h
    have hC := h .C
    have hH := h .H
    simp [molAtomov, glukoza, etanol, alkil, OH, CO2] at hC hH
    constructor <;> linarith
  · rintro ⟨rfl, rfl⟩ x
    cases x <;> simp [molAtomov, glukoza, etanol, alkil, OH, CO2] <;> ring

/-! ## Rešeni primeri -/

/-- Primer 1, korak 1.
trditev: KEM-OS-9/alkoholi#p1-atomi
besedilo: »Preštejemo atome: C $2$, O $1$, H $5 + 1 = 6$ (en H je v skupini $\mathrm{{-}OH}$).« -/
theorem p1_atomi : etanol .C = 2 ∧ etanol .O = 1 ∧ etanol .H = 5 + 1 ∧ 5 + 1 = 6 ∧ alkil 2 .H = 5 ∧ OH .H = 1 := by decide

/-- Primer 1, korak 2.
trditev: KEM-OS-9/alkoholi#p1-vsota
besedilo: »Seštejemo: $M = 2 \cdot 12 + 6 \cdot 1 + 16 = 46\,\text{g/mol}$.« -/
theorem p1_vsota : M etanol = 2 * 12 + 6 * 1 + 16 ∧ 2 * 12 + 6 * 1 + 16 = 46 := by decide

/-- Primer 1, odgovor.
trditev: KEM-OS-9/alkoholi#p1-odgovor
besedilo: »Odgovor: molska masa etanola je $46\,\text{g/mol}$.« -/
theorem p1_odgovor : M etanol = 46 := metanol

/-- Primer 2, obrazca: iz w = m/m(raztopine) in m = n · M.
trditev: KEM-OS-9/alkoholi#p2-obrazec
besedilo: »$m(\text{etanola}) = w \cdot m(\text{raztopine})$, nato $n = \dfrac{m}{M}$« -/
theorem p2_obrazec (w m r n μ : ℝ) (hr : r ≠ 0) (hμ : μ ≠ 0) (hw : w = m / r) (hm : m = n * μ) : m = w * r ∧ n = m / μ := by
  rw [hw, div_mul_cancel₀ _ hr, hm, mul_div_cancel_right₀ _ hμ]; exact ⟨rfl, rfl⟩

example := p2_obrazec 0.5 46 92 1 46 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 2, korak 1: 70 % od 200 g.
trditev: KEM-OS-9/alkoholi#p2-masa
besedilo: »Masa etanola: $m = 0{,}70 \cdot 200\,\text{g} = 140\,\text{g}$.« -/
theorem p2_masa (m : ℝ) (h : m / 200 = 70 / 100) : m = 0.70 * 200 ∧ (0.70 * 200 : ℝ) = 140 := by constructor <;> linarith

example := p2_masa 140 (by norm_num)

/-- Primer 2, korak 2: množina 140 g etanola.
trditev: KEM-OS-9/alkoholi#p2-mnozina
besedilo: »Množina, ker $\dfrac{140}{46} \approx 3{,}04$: $n \approx 3{,}04\,\text{mol}$.« -/
theorem p2_mnozina (n : ℝ) (h : masa [(n, etanol)] = 140) : n = 140 / 46 ∧ |(140 / 46 : ℝ) - 3.04| < 0.005 ∧ |n - 3.04| < 0.005 := by
  simp [masa, metanol] at h
  have e : n = 140 / 46 := by linarith
  have a : |(140 / 46 : ℝ) - 3.04| < 0.005 := by rw [abs_lt]; constructor <;> norm_num
  exact ⟨e, a, by rw [e]; exact a⟩

example := p2_mnozina (140 / 46) (by norm_num [masa, metanol])

/-- Primer 2, odgovor iz obeh podatkov.
trditev: KEM-OS-9/alkoholi#p2-odgovor
besedilo: »Odgovor: v steklenički je $140\,\text{g}$ etanola, to je približno $3{,}04\,\text{mol}$.« -/
theorem p2_odgovor (m n : ℝ) (hw : m / 200 = 70 / 100) (h : masa [(n, etanol)] = m) : m = 140 ∧ |n - 3.04| < 0.005 := by
  have e : m = 140 := by linarith
  rw [e] at h
  exact ⟨e, (p2_mnozina n h).2.2⟩

example := p2_odgovor 140 (140 / 46) (by norm_num) (by norm_num [masa, metanol])

/-- Primer 3, obrazca: iz γ = m/V in v = m/t.
trditev: KEM-OS-9/alkoholi#p3-obrazec
besedilo: »$m = \gamma \cdot V$, nato $t = \dfrac{m}{v}$« -/
theorem p3_obrazec (γ m V v t : ℝ) (hV : V ≠ 0) (_ht : t ≠ 0) (hm : m ≠ 0) (hγ : γ = m / V) (hv : v = m / t) : m = γ * V ∧ t = m / v := by
  rw [hγ, hv, div_mul_cancel₀ _ hV, div_div_cancel₀ hm]; exact ⟨rfl, rfl⟩

example := p3_obrazec 95 19 0.2 9.5 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, korak 1.
trditev: KEM-OS-9/alkoholi#p3-masa
besedilo: »Masa etanola v kozarcu: $m = 95\,\text{g/L} \cdot 0{,}2\,\text{L} = 19\,\text{g}$.« -/
theorem p3_masa (m : ℝ) (h : m / 0.2 = 95) : m = 95 * 0.2 ∧ (95 * 0.2 : ℝ) = 19 := by
  rw [div_eq_iff (by norm_num)] at h
  exact ⟨h, by norm_num⟩

example := p3_masa 19 (by norm_num)

/-- Primer 3, korak 2: čas, v katerem se razgradi 19 g po 7 g na uro.
trditev: KEM-OS-9/alkoholi#p3-cas
besedilo: »Vsako uro izgine $7\,\text{g}$, zato delimo: $t = \dfrac{19\,\text{g}}{7\,\text{g/h}} \approx 2{,}7\,\text{h}$.« -/
theorem p3_cas (t : ℝ) (h : 7 * t = 19) : t = 19 / 7 ∧ |t - 2.7| < 0.05 := by
  have e : t = 19 / 7 := by linarith
  refine ⟨e, ?_⟩
  rw [e, abs_lt]; constructor <;> norm_num

example := p3_cas (19 / 7) (by norm_num)

/-- Primer 3, odgovor: skoraj 3 ure; do takrat je v telesu še etanol.
trditev: KEM-OS-9/alkoholi#p3-odgovor
besedilo: »jetra potrebujejo skoraj $3$ ure. Ves ta čas je etanol v krvi« -/
theorem p3_odgovor (m t : ℝ) (hm : m / 0.2 = 95) (h : 7 * t = m) : 2.5 < t ∧ t < 3 ∧ ∀ s, s < t → 0 < m - 7 * s := by
  have e := (p3_masa m hm).1
  refine ⟨by linarith, by linarith, fun s hs => by linarith⟩

example := p3_odgovor 19 (19 / 7) (by norm_num) (by norm_num)
example := (p3_odgovor 19 (19 / 7) (by norm_num) (by norm_num)).2.2 1 (by norm_num)

/-- Primer 4, obrazec: razmerje množin iz ohranitve atomov in zveza med maso, množino in molsko maso (M ≠ 0).
trditev: KEM-OS-9/alkoholi#p4-obrazec
besedilo: »$n = \dfrac{m}{M}$; po enačbi vrenja $n(\text{etanola}) = 2 \cdot n(\text{glukoze})$; $m = n \cdot M$« -/
theorem p4_obrazec (g e c : ℝ) (h : Ohranitev [(g, glukoza)] [(e, etanol), (c, CO2)]) :
    e = 2 * g ∧ ∀ (n m : ℝ) (f : Snov), M f ≠ 0 → (n = m / M f ↔ m = n * M f) := by
  refine ⟨((vrenje_mnozine g e c).1 h).1, fun n m f hf => ?_⟩
  have : (M f : ℝ) ≠ 0 := by exact_mod_cast hf
  rw [eq_div_iff this, eq_comm]

example := (p4_obrazec 1 2 2 ((vrenje_mnozine _ _ _).2 (by norm_num))).2 1 46 etanol (by decide)

/-- Primer 4, korak 1.
trditev: KEM-OS-9/alkoholi#p4-glukoza
besedilo: »Množina glukoze: $n = \dfrac{90\,\text{g}}{180\,\text{g/mol}} = 0{,}5\,\text{mol}$.« -/
theorem p4_glukoza (g : ℝ) (h : masa [(g, glukoza)] = 90) : g = 90 / 180 ∧ (90 / 180 : ℝ) = 0.5 := by
  simp [masa, mglukoza] at h
  constructor <;> linarith

example := p4_glukoza 0.5 (by norm_num [masa, mglukoza])

/-- Primer 4, korak 2.
trditev: KEM-OS-9/alkoholi#p4-etanol
besedilo: »Iz ene molekule glukoze nastaneta dve molekuli etanola: $n(\text{etanola}) = 2 \cdot 0{,}5\,\text{mol} = 1\,\text{mol}$.« -/
theorem p4_etanol (g e c : ℝ) (hg : g = 0.5) (h : Ohranitev [(g, glukoza)] [(e, etanol), (c, CO2)]) : e = 2 * 0.5 ∧ (2 * 0.5 : ℝ) = 1 := by
  rw [((vrenje_mnozine g e c).1 h).1, hg]; norm_num

example := p4_etanol 0.5 1 1 rfl ((vrenje_mnozine _ _ _).2 (by norm_num))

/-- Primer 4, rešitev: iz 90 g glukoze 46 g etanola, preostalih 44 g je CO₂.
trditev: KEM-OS-9/alkoholi#p4-resitev
besedilo: »$m = 1\,\text{mol} \cdot 46\,\text{g/mol} = 46\,\text{g}$. Nastane $46\,\text{g}$ etanola, preostanek mase glukoze odide kot $\mathrm{CO_2}$.« -/
theorem p4_resitev (g e c : ℝ) (hg : masa [(g, glukoza)] = 90) (h : Ohranitev [(g, glukoza)] [(e, etanol), (c, CO2)]) :
    (1 * 46 : ℝ) = 46 ∧ e = 1 ∧ masa [(e, etanol)] = 46 ∧ masa [(c, CO2)] = 90 - masa [(e, etanol)] := by
  obtain ⟨h₁, h₂⟩ := (vrenje_mnozine g e c).1 h
  obtain ⟨a, b⟩ := p4_glukoza g hg
  rw [h₁, h₂, a]; norm_num [masa, metanol, mCO2]

example := p4_resitev 0.5 1 1 (by norm_num [masa, mglukoza]) ((vrenje_mnozine _ _ _).2 (by norm_num))

/-! ## Pogoste napake in povzetek -/

/-- Napaka 2: etanol C₂H₆O ima 6 atomov H, ne 5.
trditev: KEM-OS-9/alkoholi#n-vodik
besedilo: »Etanol ima $6$ atomov H, ne $5$. Najprej napiši molekulsko formulo $\mathrm{C_2H_6O}$« -/
theorem n_vodik : etanol .H = 6 ∧ etanol .H ≠ 5 ∧ etanol .C = 2 ∧ etanol .O = 1 := by decide

/-- Povzetek: alkohol iz alkana z zamenjavo atoma H s skupino OH (atomi se ujemajo).
trditev: KEM-OS-9/alkoholi#povzetek-zamenjava
besedilo: »Alkohol nastane iz alkana, ko atom H zamenjamo s hidroksilno skupino $\mathrm{{-}OH}$« -/
theorem povzetek_zamenjava (n : ℕ) : ∀ e, alkohol n e + H e = alkan n e + OH e := by
  intro e; cases e <;> simp [alkohol, alkan, H, OH]

/-- Povzetek: splošna formula, etanol in njegova molska masa.
trditev: KEM-OS-9/alkoholi#povzetek-formula
besedilo: »Splošna formula (ena skupina $\mathrm{{-}OH}$, samo enojne vezi, brez obročev): $\mathrm{C}_n\mathrm{H}_{2n+1}\mathrm{OH}$; etanol je $\mathrm{C_2H_5OH}$, $M = 46\,\text{g/mol}$.« -/
theorem povzetek_formula : (∀ n e, alkohol n e = alkil n e + OH e) ∧ alkohol 2 = etanol ∧ M etanol = 46 :=
  ⟨fun n e => congrFun (alkohol_eq n) e, alkohol_eq 2, rfl⟩

/-! ## Preveri se -/

/-- Preveri se 1: metanol ima en atom C in skupino OH.
trditev: KEM-OS-9/alkoholi#k1-metanol
besedilo: »To je metanol. Ima skupino $\mathrm{{-}OH}$, čeprav ima en sam atom C.« -/
theorem k1_metanol : alkohol 1 = (fun e => CH3 e + OH e) ∧ alkohol 1 .C = 1 := by
  refine ⟨?_, rfl⟩
  funext e; cases e <;> rfl

/-- Preveri se 1: propanol ima tri atome C.
trditev: KEM-OS-9/alkoholi#k1-propanol
besedilo: »To je propanol, alkohol s tremi atomi C.« -/
theorem k1_propanol : (∀ e, alkohol 3 e = alkil 3 e + OH e) ∧ alkohol 3 .C = 3 := by
  refine ⟨?_, rfl⟩
  intro e; cases e <;> rfl

/-- Preveri se 1: C₂H₆ je alkan z dvema C in brez kisika, zato nima skupine OH; druge tri snovi so oblike CₙH₂ₙ₊₁OH.
trditev: KEM-OS-9/alkoholi#k1-etan
besedilo: »$\mathrm{C_2H_6}$ je etan, ogljikovodik brez skupine $\mathrm{{-}OH}$. Ostali trije so alkoholi.« -/
theorem k1_etan : alkan 2 .C = 2 ∧ alkan 2 .H = 6 ∧ (¬ ∃ f : Snov, alkan 2 = fun e => f e + OH e) ∧
    ∀ n ∈ [1, 3, 4], alkohol n = fun e => alkil n e + OH e := by
  refine ⟨rfl, rfl, ?_, fun n _ => alkohol_eq n⟩
  rintro ⟨f, h⟩
  have := congrFun h .O
  simp [alkan, OH] at this

example := k1_etan.2.2.2 1 (by decide)

/-- Preveri se 2: 44 je molska masa propana, propanol ima še atom O skupine OH.
trditev: KEM-OS-9/alkoholi#k2-propan
besedilo: »To je molska masa propana. Skupine $\mathrm{{-}OH}$ nisi prištel.« -/
theorem k2_propan : M (alkan 3) = 44 ∧ M (alkohol 3) ≠ 44 ∧ M (alkohol 3) + M H = 44 + M OH := by decide

/-- Preveri se 2: brez vodika skupine OH dobimo 59.
trditev: KEM-OS-9/alkoholi#k2-vodik
besedilo: »Pozabil si vodik v skupini $\mathrm{{-}OH}$. Propanol ima $8$ atomov H.« -/
theorem k2_vodik : 3 * 12 + 7 * 1 + 16 = 59 ∧ alkohol 3 .H = 8 ∧ M (alkohol 3) = 59 + 1 := by decide

/-- Preveri se 2: z dvakrat štetim kisikom dobimo 76.
trditev: KEM-OS-9/alkoholi#k2-kisik
besedilo: »Kisik si štel dvakrat. V molekuli je en sam atom O.« -/
theorem k2_kisik : 3 * 12 + 8 * 1 + 2 * 16 = 76 ∧ alkohol 3 .O = 1 ∧ M (alkohol 3) ≠ 76 := by decide

/-- Preveri se 2: pravilni račun.
trditev: KEM-OS-9/alkoholi#k2-prav
besedilo: »$M = 3 \cdot 12 + 8 \cdot 1 + 16 = 60\,\text{g/mol}$.« -/
theorem k2_prav : M (alkohol 3) = 3 * 12 + 8 * 1 + 16 ∧ 3 * 12 + 8 * 1 + 16 = 60 := by decide

/-- Preveri se 3: etan in etanol imata po dva atoma C, razlikujeta se za H proti OH.
trditev: KEM-OS-9/alkoholi#k3-ogljik
besedilo: »Obe molekuli imata po $2$ atoma C. Razlika je samo v skupini $\mathrm{{-}OH}$.« -/
theorem k3_ogljik : alkan 2 .C = 2 ∧ etanol .C = 2 ∧ ∀ e, etanol e + H e = alkan 2 e + OH e := by
  refine ⟨rfl, rfl, ?_⟩
  intro e; cases e <;> rfl

/-- Preveri se 4: masa topljenca je w · m(raztopine).
trditev: KEM-OS-9/alkoholi#k4-masa
besedilo: »Masa topljenca je res $w \cdot m(\text{raztopine})$. Ta korak je pravilen.« -/
theorem k4_masa (w m r : ℝ) (hr : r ≠ 0) (hw : w = m / r) : m = w * r ∧ (0.40 * 250 : ℝ) = 100 := by
  rw [hw, div_mul_cancel₀ _ hr]; norm_num

example := k4_masa 0.4 100 250 (by norm_num) (by norm_num)

/-- Preveri se 4: molska masa etanola.
trditev: KEM-OS-9/alkoholi#k4-molska
besedilo: »$2 \cdot 12 + 6 \cdot 1 + 16 = 46$, molska masa je pravilna.« -/
theorem k4_molska : 2 * 12 + 6 * 1 + 16 = 46 ∧ M etanol = 46 := by decide

/-- Preveri se 4: 4600 mol etanola ima maso nad 200 kg (200 · 1000 g), veliko več kot vsa raztopina.
trditev: KEM-OS-9/alkoholi#k4-prevec
besedilo: »$4600\,\text{mol}$ bi tehtalo več kot $200\,\text{kg}$, kar ni mogoče iz $250\,\text{g}$ raztopine.« -/
theorem k4_prevec : 200 * 1000 < masa [(4600, etanol)] ∧ (250 : ℝ) < masa [(4600, etanol)] := by norm_num [masa, metanol]

/-- Preveri se 4: pravilna množina 100 g etanola.
trditev: KEM-OS-9/alkoholi#k4-prav
besedilo: »Množino dobimo z deljenjem: $n = \dfrac{m}{M} = \dfrac{100\,\text{g}}{46\,\text{g/mol}} \approx 2{,}17\,\text{mol}$.« -/
theorem k4_prav (n : ℝ) (h : masa [(n, etanol)] = 100) : n = 100 / 46 ∧ |n - 2.17| < 0.005 := by
  simp [masa, metanol] at h
  have e : n = 100 / 46 := by linarith
  refine ⟨e, ?_⟩
  rw [e, abs_lt]; constructor <;> norm_num

example := k4_prav (100 / 46) (by norm_num [masa, metanol])

/-- Preveri se 5: v 4 urah se pri stalni hitrosti razgradi 28 g od 95 g.
trditev: KEM-OS-9/alkoholi#k5-spanje
besedilo: »V $4$ urah se razgradi le okoli $28\,\text{g}$.« -/
theorem k5_spanje (ostane : ℝ → ℝ) (h : ∀ t, 0 ≤ t → 7 * t ≤ 95 → ostane t = 95 - 7 * t) : 95 - ostane 4 = 28 := by
  rw [h 4 (by norm_num) (by norm_num)]; norm_num

example := k5_spanje (fun t => 95 - 7 * t) (fun _ _ _ => rfl)

/-- Preveri se 5: preostanek izgine v približno 10 urah, prej kot v enem dnevu.
trditev: KEM-OS-9/alkoholi#k5-preostanek
besedilo: »Ni tako dolgo: preostanek se razgradi v približno $10$ urah, ne v več dneh.« -/
theorem k5_preostanek (t : ℝ) (h : 7 * t = 95 - 4 * 7) : |t - 10| < 0.5 ∧ t < 24 := by
  have e : t = 67 / 7 := by linarith
  rw [e, abs_lt]; norm_num

example := k5_preostanek (67 / 7) (by norm_num)

/-- Preveri se 5: 28 g razgrajenih, 67 g ostane, za to je treba še skoraj 10 ur.
trditev: KEM-OS-9/alkoholi#k5-prav
besedilo: »V $4$ urah jetra razgradijo $4 \cdot 7\,\text{g} = 28\,\text{g}$. Ostane $95\,\text{g} - 28\,\text{g} = 67\,\text{g}$, za kar potrebujejo še skoraj $10$ ur.« -/
theorem k5_prav (t : ℝ) (h : 7 * t = 95 - 4 * 7) : (4 * 7 : ℝ) = 28 ∧ (95 - 28 : ℝ) = 67 ∧ 9.5 < t ∧ t < 10 := by
  refine ⟨by norm_num, by norm_num, by linarith, by linarith⟩

example := k5_prav (67 / 7) (by norm_num)

end Evklid.Lekcije.KEM_OS_9.Alkoholi
