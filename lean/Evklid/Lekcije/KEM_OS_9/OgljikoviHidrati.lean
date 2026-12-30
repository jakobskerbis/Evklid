/-
vir: content/lessons/KEM-OS-9/ogljikovi-hidrati.md
sha256: 8bae4f5eb3999f4c1b30d2f905f98f3de905451ec214ef31c0b468864e20fc89
Model: formula snovi je preslikava elementov v število atomov, molska masa `M` (g/mol) je vsota relativnih atomskih mas C 12, H 1, O 16;
enačba je urejena, ko ima vsak element na obeh straneh enako atomov. Veriga iz n glukoz (`veriga n`) ima atome n glukoz brez n − 1 molekul vode
(ena na vez med sosednjima členoma). Mase so v g, množine v mol; pri hidrolizi iz množine n členov C₆H₁₀O₅ nastane množina n glukoze. Formuli
saharoze C₁₂H₂₂O₁₁ in fruktoze C₆H₁₂O₆ v lekciji nista zapisani (lekcija poda le M saharoze 342). Škrob kot veriga tisočev členov je `veriga n`, n ≥ 1000.
Ni v Leanu: zgradba obroča in število skupin OH, topnost, okus, oblika verig škroba in celuloze, kje ju najdemo, prebava in encimi, dokazne
reakcije, analogija s tirnicami (razen mase), nasveti iz vsakdanjega življenja, simulacija, besedila nalog.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false

@[expose] public section

namespace Evklid.Lekcije.KEM_OS_9.OgljikoviHidrati

/-- Kemijski elementi, ki nastopajo v lekciji. -/
inductive El
  | C | H | O

/-- Formula snovi: koliko atomov vsakega elementa je v enem delcu (molekuli ali formulski enoti). -/
abbrev Snov := El → ℕ

/-- Vsi elementi lekcije. -/
def vsi : List El := [.C, .H, .O]

/-- Relativne atomske mase, zaokrožene kot v lekciji. -/
def Ar : El → ℕ
  | .C => 12
  | .H => 1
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

/-- Glukoza C₆H₁₂O₆. -/
def glukoza : Snov | .C => 6 | .H => 12 | .O => 6
/-- Fruktoza C₆H₁₂O₆. -/
def fruktoza : Snov | .C => 6 | .H => 12 | .O => 6
/-- Saharoza C₁₂H₂₂O₁₁. -/
def saharoza : Snov | .C => 12 | .H => 22 | .O => 11
/-- Člen verige C₆H₁₀O₅. -/
def clen : Snov | .C => 6 | .H => 10 | .O => 5
/-- Voda H₂O. -/
def H2O : Snov | .C => 0 | .H => 2 | .O => 1
/-- Kisik O₂. -/
def O2 : Snov | .C => 0 | .H => 0 | .O => 2
/-- Ogljikov dioksid CO₂. -/
def CO2 : Snov | .C => 1 | .H => 0 | .O => 2

/-- Veriga iz `n` povezanih glukoz: atomi `n` glukoz brez atomov `n - 1` molekul vode. -/
def veriga (n : ℕ) : Snov := fun e => n * glukoza e - (n - 1) * H2O e

/-- Pari sosednjih gradnikov v verigi iz `n` gradnikov: med njimi so vezi. -/
def vezi (n : ℕ) : List (ℕ × ℕ) := (List.range n).zip (List.range n).tail

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mglukoza : M glukoza = 180 := rfl

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem msaharoza : M saharoza = 342 := rfl

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mclen : M clen = 162 := rfl

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mH2O : M H2O = 18 := rfl

/-- Vezi je za eno manj kot gradnikov.
pomozno -/
theorem st_vezi (n : ℕ) : (vezi n).length = n - 1 := by simp [vezi]

/-- Veriga in odšla voda imata skupaj atome vseh glukoz.
pomozno -/
theorem veriga_atomi (n : ℕ) (e : El) : veriga n e + (n - 1) * H2O e = n * glukoza e := by
  have : (n - 1) * H2O e ≤ n * glukoza e := Nat.mul_le_mul (Nat.sub_le n 1) (by cases e <;> decide)
  unfold veriga; omega

/-- Molska masa verige z odšlo vodo je masa vseh glukoz.
pomozno -/
theorem veriga_masa (n : ℕ) : M (veriga n) + (n - 1) * 18 = n * 180 := by
  have hC := veriga_atomi n .C
  have hH := veriga_atomi n .H
  have hO := veriga_atomi n .O
  simp only [glukoza, H2O] at hC hH hO
  simp only [M, vsi, Ar, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  omega

/-- Molska masa verige je 162 na člen in 18 za konca.
pomozno -/
theorem veriga_masa' (n : ℕ) (hn : 1 ≤ n) : M (veriga n) = 162 * n + 18 := by
  have := veriga_masa n
  omega

/-! ## Razlaga -/

/-- Razlaga: enačba fotosinteze je urejena.
trditev: KEM-OS-9/ogljikovi-hidrati#fotosinteza
besedilo: »$$\mathrm{6\,CO_2 + 6\,H_2O \rightarrow C_6H_{12}O_6 + 6\,O_2}$$« -/
theorem fotosinteza : Urejena [(6, CO2), (6, H2O)] [(1, glukoza), (6, O2)] := by intro e; cases e <;> rfl

/-- Razlaga: v glukozi, fruktozi in saharozi je atomov vodika dvakrat toliko kot kisika; poleg njiju je le še ogljik.
trditev: KEM-OS-9/ogljikovi-hidrati#dvakrat-vodik
besedilo: »Glukoza in njej podobne spojine (fruktoza v sadju, saharoza v sladkorju) so **ogljikovi hidrati**: spojine ogljika, vodika in kisika, v katerih je vodika dvakrat toliko kot kisika« -/
theorem dvakrat_vodik : ∀ f ∈ [glukoza, fruktoza, saharoza], f .H = 2 * f .O ∧ 0 < f .C ∧ 0 < f .O := by
  intro f hf
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hf
  rcases hf with rfl | rfl | rfl <;> decide

example := dvakrat_vodik glukoza (by simp)

/-- Razlaga: saharoza nastane iz glukoze in fruktoze, pri vezi odide ena molekula vode.
trditev: KEM-OS-9/ogljikovi-hidrati#saharoza
besedilo: »Saharoza je **disaharid** (glukoza + fruktoza)« -/
theorem saharoza_iz : Urejena [(1, glukoza), (1, fruktoza)] [(1, saharoza), (1, H2O)] := by intro e; cases e <;> rfl

/-- Razlaga: enačba nastanka verige z n členi C₆H₁₀O₅ je urejena za vsak n.
trditev: KEM-OS-9/ogljikovi-hidrati#polimerizacija
besedilo: »$$\mathrm{n\,C_6H_{12}O_6 \rightarrow (C_6H_{10}O_5)_n + n\,H_2O}$$« -/
theorem polimerizacija (n : ℕ) : Urejena [(n, glukoza)] [(1, fun e => n * clen e), (n, H2O)] := by
  intro e; cases e <;> simp [atomi, glukoza, clen, H2O] <;> ring

/-- Razlaga: člen je glukoza brez ene molekule vode.
trditev: KEM-OS-9/ogljikovi-hidrati#clen
besedilo: »Vsak člen verige je torej glukoza brez ene molekule vode: $\mathrm{C_6H_{10}O_5}$.« -/
theorem clen_iz : ∀ e, clen e = glukoza e - H2O e ∧ clen e + H2O e = glukoza e := by intro e; cases e <;> decide

/-- Premisli: pri 3 glukozah dve vezi, pri 1000 pa 999; delež vode na glukozo gre pri dolgi verigi proti 1.
trditev: KEM-OS-9/ogljikovi-hidrati#tri-in-tisoc
besedilo: »Pri treh glukozah sta nastali dve vezi, zato sta odšli $2$ molekuli vode. Pri $1000$ glukozah je vezi $999$. Pri zelo dolgi verigi je to praktično ena voda na glukozo, zato pišemo $n$.« -/
theorem tri_in_tisoc : (vezi 3).length = 2 ∧ (vezi 1000).length = 999 ∧
    Filter.Tendsto (fun n : ℕ => ((vezi n).length : ℝ) / n) Filter.atTop (nhds 1) := by
  refine ⟨by rw [st_vezi], by rw [st_vezi], ?_⟩
  have h : Filter.Tendsto (fun n : ℕ => 1 - 1 / (n : ℝ)) Filter.atTop (nhds (1 - 0)) :=
    tendsto_const_nhds.sub tendsto_one_div_atTop_nhds_zero_nat
  rw [sub_zero] at h
  refine h.congr' ?_
  filter_upwards [Filter.eventually_ge_atTop 1] with n hn
  have : (n : ℝ) ≠ 0 := by positivity
  rw [st_vezi, Nat.cast_sub hn]; field_simp; push_cast; ring

/-! ## Rešeni primeri -/

/-- Primer 1, obrazec za molsko maso.
trditev: KEM-OS-9/ogljikovi-hidrati#p1-molska
besedilo: »$M = 6 \cdot A_r(\mathrm{C}) + 12 \cdot A_r(\mathrm{H}) + 6 \cdot A_r(\mathrm{O})$« -/
theorem p1_molska : M glukoza = 6 * Ar .C + 12 * Ar .H + 6 * Ar .O := rfl

/-- Primer 1, obrazec za delež: masa ogljikovih atomov v 1 mol glukoze, deljena z molsko maso, za množino n ≠ 0.
trditev: KEM-OS-9/ogljikovi-hidrati#p1-delez
besedilo: »$w(\mathrm{C}) = \dfrac{6 \cdot A_r(\mathrm{C})}{M}$« -/
theorem p1_delez (n : ℝ) (hn : n ≠ 0) :
    molAtomov [(n, glukoza)] .C * Ar .C / masa [(n, glukoza)] = 6 * Ar .C / M glukoza := by
  simp only [molAtomov, masa, mglukoza, glukoza, Ar, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  push_cast; field_simp; ring

example := p1_delez 1 one_ne_zero

/-- Primer 1, korak 1.
trditev: KEM-OS-9/ogljikovi-hidrati#p1-prispevki
besedilo: »Ogljik prispeva $6 \cdot 12 = 72$, vodik $12 \cdot 1 = 12$, kisik $6 \cdot 16 = 96$.« -/
theorem p1_prispevki : glukoza .C * Ar .C = 6 * 12 ∧ 6 * 12 = 72 ∧ glukoza .H * Ar .H = 12 * 1 ∧ 12 * 1 = 12 ∧
    glukoza .O * Ar .O = 6 * 16 ∧ 6 * 16 = 96 := by decide

/-- Primer 1, korak 2.
trditev: KEM-OS-9/ogljikovi-hidrati#p1-vsota
besedilo: »Seštejemo, ker molska masa vključuje vse atome: $72 + 12 + 96 = 180$, torej $M = 180\,\text{g/mol}$.« -/
theorem p1_vsota : 72 + 12 + 96 = 180 ∧ M glukoza = 72 + 12 + 96 := ⟨rfl, rfl⟩

/-- Primer 1, korak 3.
trditev: KEM-OS-9/ogljikovi-hidrati#p1-kolicnik
besedilo: »Delež ogljika: $\dfrac{72}{180} = 0{,}4$.« -/
theorem p1_kolicnik : ((glukoza .C * Ar .C : ℕ) : ℝ) / M glukoza = 72 / 180 ∧ (72 / 180 : ℝ) = 0.4 := by
  rw [mglukoza]; norm_num [glukoza, Ar]

/-- Primer 1, odgovor.
trditev: KEM-OS-9/ogljikovi-hidrati#p1-odgovor
besedilo: »Odgovor: glukoza ima molsko maso $180\,\text{g/mol}$, ogljik je $40\,\%$ njene mase.« -/
theorem p1_odgovor : M glukoza = 180 ∧ ((glukoza .C * Ar .C : ℕ) : ℝ) = 40 / 100 * M glukoza := by
  rw [mglukoza]; norm_num [glukoza, Ar]

/-- Primer 2, obrazec za verigo treh glukoz.
trditev: KEM-OS-9/ogljikovi-hidrati#p2-obrazec
besedilo: »$M = 3 \cdot M(\mathrm{glukoza}) - 2 \cdot M(\mathrm{H_2O})$« -/
theorem p2_obrazec : (M (veriga 3) : ℤ) = 3 * M glukoza - 2 * M H2O := by decide

/-- Primer 2, korak 1: dve vezi, dve molekuli vode.
trditev: KEM-OS-9/ogljikovi-hidrati#p2-vezi
besedilo: »Tri glukoze povežeta dve vezi, pri vsaki odide ena molekula vode.« -/
theorem p2_vezi : vezi 3 = [(0, 1), (1, 2)] ∧ Urejena [(3, glukoza)] [(1, veriga 3), (2, H2O)] := by
  refine ⟨by decide, ?_⟩
  intro e; cases e <;> rfl

/-- Primer 2, korak 2.
trditev: KEM-OS-9/ogljikovi-hidrati#p2-glukoze
besedilo: »Masa treh glukoz: $3 \cdot 180 = 540$.« -/
theorem p2_glukoze : 3 * M glukoza = 3 * 180 ∧ 3 * 180 = 540 := ⟨rfl, rfl⟩

/-- Primer 2, korak 3.
trditev: KEM-OS-9/ogljikovi-hidrati#p2-voda
besedilo: »Odšla voda: $2 \cdot 18 = 36$.« -/
theorem p2_voda : (vezi 3).length * M H2O = 2 * 18 ∧ 2 * 18 = 36 := by decide

/-- Primer 2, korak 4.
trditev: KEM-OS-9/ogljikovi-hidrati#p2-razlika
besedilo: »$M = 540 - 36 = 504$.« -/
theorem p2_razlika : (M (veriga 3) : ℤ) = 540 - 36 ∧ (540 - 36 : ℤ) = 504 := by decide

/-- Primer 2, odgovor.
trditev: KEM-OS-9/ogljikovi-hidrati#p2-odgovor
besedilo: »Odgovor: veriga iz treh glukoz ima molsko maso $504\,\text{g/mol}$, ne $540\,\text{g/mol}$.« -/
theorem p2_odgovor : M (veriga 3) = 504 ∧ M (veriga 3) ≠ 540 := by decide

/-- Primer 3, obrazec: masa m₀ celuloze s členi C₆H₁₀O₅ da ob vezavi vode toliko molov glukoze, kot je členov.
trditev: KEM-OS-9/ogljikovi-hidrati#p3-obrazec
besedilo: »$n = \dfrac{m(\mathrm{celuloza})}{M(\text{člen})}$, vsak člen da eno glukozo: $m = n \cdot M(\mathrm{glukoza})$« -/
theorem p3_obrazec (m₀ n v g m : ℝ) (h₀ : masa [(n, clen)] = m₀) (h : Ohranitev [(n, clen), (v, H2O)] [(g, glukoza)])
    (hm : m = masa [(g, glukoza)]) : n = m₀ / M clen ∧ g = n ∧ v = n ∧ m = n * M glukoza := by
  have hC := h .C
  have hH := h .H
  simp [molAtomov, clen, H2O, glukoza] at hC hH
  simp [masa, mclen] at h₀
  have hg : g = n := by linarith
  refine ⟨?_, hg, by linarith, ?_⟩
  · rw [mclen, ← h₀]; push_cast; ring
  · rw [hm, hg]; simp [masa]

/-- Pogoji hidrolize so izpolnjeni pri n = v = g.
pomozno -/
theorem hidroliza_ok (n : ℝ) : Ohranitev [(n, clen), (n, H2O)] [(n, glukoza)] := by
  intro e; cases e <;> simp [molAtomov, clen, H2O, glukoza] <;> ring

/-- Masa glukoze iz mase škroba ali celuloze.
pomozno -/
theorem masa_glukoze (m₀ n v g m : ℝ) (h₀ : masa [(n, clen)] = m₀) (h : Ohranitev [(n, clen), (v, H2O)] [(g, glukoza)])
    (hm : m = masa [(g, glukoza)]) : m = m₀ * (180 / 162) := by
  obtain ⟨a, _, _, d⟩ := p3_obrazec m₀ n v g m h₀ h hm
  rw [d, a, mclen, mglukoza]; push_cast; ring

example := p3_obrazec 162 1 1 1 180 (by norm_num [masa, mclen]) (hidroliza_ok 1) (by norm_num [masa, mglukoza])

/-- Primer 3, korak 1.
trditev: KEM-OS-9/ogljikovi-hidrati#p3-clen
besedilo: »Molska masa člena: $6 \cdot 12 + 10 \cdot 1 + 5 \cdot 16 = 162$, v $\text{g/mol}$.« -/
theorem p3_clen : M clen = 6 * 12 + 10 * 1 + 5 * 16 ∧ 6 * 12 + 10 * 1 + 5 * 16 = 162 := ⟨rfl, rfl⟩

/-- Primer 3, korak 2.
trditev: KEM-OS-9/ogljikovi-hidrati#p3-mnozina
besedilo: »Število molov členov: $n = \dfrac{10}{162} \approx 0{,}0617\,\text{mol}$.« -/
theorem p3_mnozina (n : ℝ) (h : masa [(n, clen)] = 10) : n = 10 / 162 ∧ |n - 0.0617| < 0.00005 := by
  simp [masa, mclen] at h
  have : n = 10 / 162 := by linarith
  refine ⟨this, ?_⟩
  rw [this, abs_lt]; constructor <;> norm_num

example := p3_mnozina (10 / 162) (by norm_num [masa, mclen])

/-- Primer 3, korak 3: iz ohranitve atomov je vode in glukoze prav toliko molov kot členov.
trditev: KEM-OS-9/ogljikovi-hidrati#p3-enako-molov
besedilo: »Pri hidrolizi se vsak člen veže z eno molekulo vode in postane glukoza, zato je glukoze prav toliko molov.« -/
theorem p3_enako_molov (n v g : ℝ) : Ohranitev [(n, clen), (v, H2O)] [(g, glukoza)] ↔ v = n ∧ g = n := by
  constructor
  · intro h
    have hC := h .C
    have hH := h .H
    simp [molAtomov, clen, H2O, glukoza] at hC hH
    constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; exact hidroliza_ok _

/-- Primer 3, korak 4: račun z zaokroženo množino.
trditev: KEM-OS-9/ogljikovi-hidrati#p3-masa
besedilo: »$m = 0{,}0617 \cdot 180 \approx 11{,}1$, v gramih.« -/
theorem p3_masa : |(0.0617 * 180 : ℝ) - 11.1| < 0.05 := by rw [abs_lt]; constructor <;> norm_num

/-- Primer 3, odgovor: natančna masa se zaokroži na 11,1 g; razlika nad 10 g je masa vezane vode.
trditev: KEM-OS-9/ogljikovi-hidrati#p3-odgovor
besedilo: »Odgovor: dobimo približno $11{,}1\,\text{g}$ glukoze. To je več kot $10\,\text{g}$, ker se je vezala voda.« -/
theorem p3_odgovor (n v g m : ℝ) (h₀ : masa [(n, clen)] = 10) (h : Ohranitev [(n, clen), (v, H2O)] [(g, glukoza)])
    (hm : m = masa [(g, glukoza)]) : |m - 11.1| < 0.05 ∧ 10 < m ∧ m = 10 + masa [(v, H2O)] := by
  have e := masa_glukoze 10 n v g m h₀ h hm
  obtain ⟨a, _, c, _⟩ := p3_obrazec 10 n v g m h₀ h hm
  refine ⟨?_, ?_, ?_⟩
  · rw [e, abs_lt]; constructor <;> norm_num
  · rw [e]; norm_num
  · rw [e, c, a, mclen]; norm_num [masa, mH2O]

example := p3_odgovor (10 / 162) (10 / 162) (10 / 162) (10 / 162 * 180) (by norm_num [masa, mclen]) (hidroliza_ok _)
  (by norm_num [masa, mglukoza])

/-- Primer 4, obrazec za maso glukoze iz mase škroba.
trditev: KEM-OS-9/ogljikovi-hidrati#p4-obrazec
besedilo: »$m = m(\mathrm{škrob}) \cdot \dfrac{180}{162}$« -/
theorem p4_obrazec (s n v g m : ℝ) (h₀ : masa [(n, clen)] = s) (h : Ohranitev [(n, clen), (v, H2O)] [(g, glukoza)])
    (hm : m = masa [(g, glukoza)]) : m = s * (180 / 162) := masa_glukoze s n v g m h₀ h hm

example := p4_obrazec 162 1 1 1 180 (by norm_num [masa, mclen]) (hidroliza_ok 1) (by norm_num [masa, mglukoza])

/-- Primer 4, korak 1: 45 % od 60 g.
trditev: KEM-OS-9/ogljikovi-hidrati#p4-skrob
besedilo: »Masa škroba: $0{,}45 \cdot 60 = 27$, torej $27\,\text{g}$.« -/
theorem p4_skrob (s : ℝ) (h : s / 60 = 45 / 100) : s = 0.45 * 60 ∧ (0.45 * 60 : ℝ) = 27 := by constructor <;> linarith

example := p4_skrob 27 (by norm_num)

/-- Primer 4, korak 2: 162 g členov in 18 g vode da 180 g glukoze.
trditev: KEM-OS-9/ogljikovi-hidrati#p4-razmerje
besedilo: »Vsakih $162\,\text{g}$ škroba da $180\,\text{g}$ glukoze, ker se doda voda.« -/
theorem p4_razmerje (n v g : ℝ) (h₀ : masa [(n, clen)] = 162) (h : Ohranitev [(n, clen), (v, H2O)] [(g, glukoza)]) :
    masa [(g, glukoza)] = 180 ∧ masa [(v, H2O)] = 18 := by
  obtain ⟨a, _, c, _⟩ := p3_obrazec 162 n v g _ h₀ h rfl
  refine ⟨by rw [masa_glukoze 162 n v g _ h₀ h rfl]; norm_num, by rw [c, a, mclen]; norm_num [masa, mH2O]⟩

example := p4_razmerje 1 1 1 (by norm_num [masa, mclen]) (hidroliza_ok 1)

/-- Primer 4, rešitev: natanko 30 g; vmesni vrednosti sta zaokroženi (27/162 je 1/6, ne natanko 0,1667).
trditev: KEM-OS-9/ogljikovi-hidrati#p4-resitev
besedilo: »$m = 30\,\text{g}$ glukoze, saj je $\dfrac{27}{162} \approx 0{,}1667\,\text{mol}$ in $0{,}1667 \cdot 180 \approx 30$.« -/
theorem p4_resitev (n v g m : ℝ) (h₀ : masa [(n, clen)] = 27) (h : Ohranitev [(n, clen), (v, H2O)] [(g, glukoza)])
    (hm : m = masa [(g, glukoza)]) : m = 30 ∧ |(27 / 162 : ℝ) - 0.1667| < 0.00005 ∧ |(0.1667 * 180 : ℝ) - 30| < 0.05 := by
  refine ⟨by rw [masa_glukoze 27 n v g m h₀ h hm]; norm_num, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> norm_num

example := p4_resitev (1 / 6) (1 / 6) (1 / 6) 30 (by norm_num [masa, mclen]) (hidroliza_ok _) (by norm_num [masa, mglukoza])

/-! ## Pogoste napake, povzetek, analogija -/

/-- Napaka 1: razmerje H : O v glukozi je 2 : 1, enako kot v vodi.
trditev: KEM-OS-9/ogljikovi-hidrati#n-razmerje
besedilo: »Razmerje $\mathrm{H : O = 2 : 1}$ je enako kot v vodi« -/
theorem n_razmerje : (glukoza .H : ℚ) / glukoza .O = 2 / 1 ∧ (H2O .H : ℚ) / H2O .O = 2 / 1 := by norm_num [glukoza, H2O]

/-- Napaka 4: vsota 540 ni masa verige treh glukoz in iz 10 g celuloze ne nastane 10 g glukoze.
trditev: KEM-OS-9/ogljikovi-hidrati#n-voda
besedilo: »**Pozabljena voda.** Pri gradnji verige seštejejo samo mase glukoz ($3 \cdot 180 = 540$) ali pri hidrolizi trdijo, da iz $10\,\text{g}$ celuloze nastane $10\,\text{g}$ glukoze. Pri povezovanju voda odide, pri hidrolizi se doda.« -/
theorem n_voda (n v g : ℝ) (h₀ : masa [(n, clen)] = 10) (h : Ohranitev [(n, clen), (v, H2O)] [(g, glukoza)]) :
    3 * 180 = 540 ∧ M (veriga 3) + 2 * M H2O = 540 ∧ M (veriga 3) ≠ 540 ∧ masa [(g, glukoza)] ≠ 10 ∧
      masa [(g, glukoza)] = 10 + masa [(v, H2O)] := by
  obtain ⟨_, b, c⟩ := p3_odgovor n v g _ h₀ h rfl
  exact ⟨rfl, by decide, by decide, b.ne', c⟩

example := n_voda (10 / 162) (10 / 162) (10 / 162) (by norm_num [masa, mclen]) (hidroliza_ok _)

/-- Povzetek: sestava in molska masa glukoze.
trditev: KEM-OS-9/ogljikovi-hidrati#povzetek-glukoza
besedilo: »glukoza $\mathrm{C_6H_{12}O_6}$, $M = 180\,\text{g/mol}$« -/
theorem povzetek_glukoza : glukoza .C = 6 ∧ glukoza .H = 12 ∧ glukoza .O = 6 ∧ M glukoza = 180 := by decide

/-- Povzetek: pri vsaki vezi odide voda; člen je C₆H₁₀O₅ z maso 162, veriga brez koncev je iz samih členov.
trditev: KEM-OS-9/ogljikovi-hidrati#povzetek-veriga
besedilo: »pri vsaki vezi odide molekula vode, člen verige je $\mathrm{C_6H_{10}O_5}$ ($162\,\text{g/mol}$).« -/
theorem povzetek_veriga : (∀ n, M (veriga n) + (vezi n).length * M H2O = n * M glukoza) ∧ clen .C = 6 ∧ clen .H = 10 ∧
    clen .O = 5 ∧ M clen = 162 ∧ ∀ n e, 1 ≤ n → veriga n e = n * clen e + H2O e := by
  refine ⟨fun n => by rw [st_vezi, mH2O, mglukoza]; exact veriga_masa n, rfl, rfl, rfl, rfl, fun n e hn => ?_⟩
  have := veriga_atomi n e
  cases e <;> simp only [glukoza, H2O, clen] at this ⊢ <;> omega

example := povzetek_veriga.2.2.2.2.2 3 .C (by norm_num)

/-- Analogija: ločeni gradniki so skupaj težji od verige za vso odšlo vodo.
trditev: KEM-OS-9/ogljikovi-hidrati#kosi-tezji
besedilo: »Pri vsakem spoju dveh kosov odpade drobna ploščica (molekula vode). Ko progo razstavljaš, moraš vsako ploščico vrniti nazaj, zato so kosi skupaj težji od zložene proge.« -/
theorem kosi_tezji (n : ℕ) (hn : 2 ≤ n) : M (veriga n) < n * M glukoza ∧ n * M glukoza = M (veriga n) + (vezi n).length * M H2O := by
  have := veriga_masa n
  rw [st_vezi, mH2O, mglukoza]; omega

example := kosi_tezji 2 le_rfl

/-! ## Preveri se -/

/-- Preveri se 2: veriga s tisoč ali več členi je težja od glukoze in saharoze.
trditev: KEM-OS-9/ogljikovi-hidrati#k2-skrob
besedilo: »Škrob ima na tisoče členov, zato je največji.« -/
theorem k2_skrob (n : ℕ) (hn : 1000 ≤ n) : M saharoza < M (veriga n) ∧ M glukoza < M (veriga n) := by
  rw [veriga_masa' n (by omega), msaharoza, mglukoza]; omega

example := k2_skrob 1000 le_rfl

/-- Preveri se 2: saharoza je težja od glukoze.
trditev: KEM-OS-9/ogljikovi-hidrati#k2-saharoza
besedilo: »Saharoza je iz dveh gradnikov ($342\,\text{g/mol}$), zato je večja od glukoze ($180\,\text{g/mol}$).« -/
theorem k2_saharoza : Urejena [(1, glukoza), (1, fruktoza)] [(1, saharoza), (1, H2O)] ∧ M saharoza = 342 ∧ M glukoza = 180 ∧
    M glukoza < M saharoza := ⟨saharoza_iz, by decide⟩

/-- Preveri se 2: vrstni red molskih mas; veriga glukoz preseže vsako mejo K, če je dovolj dolga.
trditev: KEM-OS-9/ogljikovi-hidrati#k2-prav
besedilo: »Glukoza ($180\,\text{g/mol}$) je monosaharid, saharoza ($342\,\text{g/mol}$) disaharid, škrob polisaharid z ogromno molsko maso.« -/
theorem k2_prav (n : ℕ) (hn : 1000 ≤ n) : M glukoza = 180 ∧ M saharoza = 342 ∧ M glukoza < M saharoza ∧ M saharoza < M (veriga n) ∧
    ∀ K, ∃ k, K < M (veriga k) :=
  ⟨rfl, rfl, by decide, (k2_skrob n hn).1, fun K => ⟨K + 1, by rw [veriga_masa' _ (by omega)]; omega⟩⟩

example := k2_prav 1000 le_rfl

/-- Preveri se 4: vsak element enkrat da 29, kar ni molska masa.
trditev: KEM-OS-9/ogljikovi-hidrati#k4-enkrat
besedilo: »To je $12 + 1 + 16$: seštel si vsak element le enkrat, brez števila atomov.« -/
theorem k4_enkrat : Ar .C + Ar .H + Ar .O = 12 + 1 + 16 ∧ 12 + 1 + 16 = 29 ∧ M glukoza ≠ 29 := by decide

/-- Preveri se 4: 162 je molska masa člena, torej glukoze brez vode.
trditev: KEM-OS-9/ogljikovi-hidrati#k4-clen
besedilo: »To je molska masa člena verige $\mathrm{C_6H_{10}O_5}$, ko voda že odide.« -/
theorem k4_clen : M clen = 162 ∧ M clen + M H2O = M glukoza := by decide

/-- Preveri se 4: 198 dobimo s prišteto vodo.
trditev: KEM-OS-9/ogljikovi-hidrati#k4-voda
besedilo: »Vode ne prištevaš: glukoza je ena molekula, vodik in kisik sta že všteta.« -/
theorem k4_voda : M glukoza + M H2O = 198 ∧ M glukoza ≠ 198 ∧ glukoza .H = 12 ∧ glukoza .O = 6 := by decide

/-- Preveri se 4: pravilni račun.
trditev: KEM-OS-9/ogljikovi-hidrati#k4-prav
besedilo: »$6 \cdot 12 + 12 \cdot 1 + 6 \cdot 16 = 72 + 12 + 96 = 180\,\text{g/mol}$.« -/
theorem k4_prav : M glukoza = 6 * 12 + 12 * 1 + 6 * 16 ∧ 6 * 12 + 12 * 1 + 6 * 16 = 72 + 12 + 96 ∧ 72 + 12 + 96 = 180 := by decide

/-- Preveri se 5: glukoze je vedno več kot škroba.
trditev: KEM-OS-9/ogljikovi-hidrati#k5-vec
besedilo: »Pri hidrolizi se doda voda, zato je glukoze več kot škroba.« -/
theorem k5_vec (s n v g : ℝ) (hs : 0 < s) (h₀ : masa [(n, clen)] = s) (h : Ohranitev [(n, clen), (v, H2O)] [(g, glukoza)]) :
    s < masa [(g, glukoza)] := by
  rw [masa_glukoze s n v g _ h₀ h rfl]; linarith

example := k5_vec 162 1 1 1 (by norm_num) (by norm_num [masa, mclen]) (hidroliza_ok 1)

/-- Preveri se 5: obrnjeni ulomek da 72,9, manj kot 81.
trditev: KEM-OS-9/ogljikovi-hidrati#k5-obrnjen
besedilo: »To je $81 \cdot \dfrac{162}{180}$: ulomek je obrnjen, kot da bi voda odšla.« -/
theorem k5_obrnjen : (81 * (162 / 180) : ℝ) = 72.9 ∧ (81 * (162 / 180) : ℝ) < 81 ∧ (81 * (162 / 180) : ℝ) ≠ 81 * (180 / 162) := by
  norm_num

/-- Preveri se 5: 0,5 je množina členov in glukoze v mol.
trditev: KEM-OS-9/ogljikovi-hidrati#k5-mnozina
besedilo: »To je množina $n = 0{,}5\,\text{mol}$, ne masa; pomnoži jo še z $180\,\text{g/mol}$.« -/
theorem k5_mnozina (n v g : ℝ) (h₀ : masa [(n, clen)] = 81) (h : Ohranitev [(n, clen), (v, H2O)] [(g, glukoza)]) :
    g = 0.5 ∧ masa [(g, glukoza)] = 0.5 * 180 ∧ masa [(g, glukoza)] ≠ 0.5 := by
  obtain ⟨a, b, _, d⟩ := p3_obrazec 81 n v g _ h₀ h rfl
  have hn : n = 0.5 := by rw [a, mclen]; norm_num
  rw [d, b, hn, mglukoza]; norm_num

example := k5_mnozina 0.5 0.5 0.5 (by norm_num [masa, mclen]) (hidroliza_ok _)

/-- Preveri se 5: pravilni račun.
trditev: KEM-OS-9/ogljikovi-hidrati#k5-prav
besedilo: »$n = \dfrac{81}{162} = 0{,}5\,\text{mol}$ členov, vsak da eno glukozo: $m = 0{,}5 \cdot 180 = 90\,\text{g}$.« -/
theorem k5_prav (n v g : ℝ) (h₀ : masa [(n, clen)] = 81) (h : Ohranitev [(n, clen), (v, H2O)] [(g, glukoza)]) :
    n = 81 / 162 ∧ (81 / 162 : ℝ) = 0.5 ∧ g = n ∧ masa [(g, glukoza)] = 0.5 * 180 ∧ (0.5 * 180 : ℝ) = 90 := by
  obtain ⟨a, b, _, _⟩ := p3_obrazec 81 n v g _ h₀ h rfl
  exact ⟨by rw [a, mclen]; norm_num, by norm_num, b, (k5_mnozina n v g h₀ h).2.1, by norm_num⟩

example := k5_prav 0.5 0.5 0.5 (by norm_num [masa, mclen]) (hidroliza_ok _)

end Evklid.Lekcije.KEM_OS_9.OgljikoviHidrati
