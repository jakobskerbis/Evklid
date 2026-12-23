/-
vir: content/lessons/FIZ-OS-8/merske-napake.md
sha256: 5d5930bf67beeb052d082a1d49e4428698f2cb45a8070e7c5a7db088af75e119
Model: meritve so seznam realnih števil (v enoti naloge: s, mm, cm), povprečje sr je vsota, deljena s številom meritev;
absolutna napaka okoli p je največja absolutna vrednost odmika (`Napaka l p d`: vsi odmiki so ≤ d in eden je enak d); zapis
(p ± d) pomeni razmik od p − d do p + d. Sistematična napaka je isti premik c pri vsaki meritvi. »≈« je zaokrožitev na
zapisana mesta (napaka največ pol zadnjega mesta), Δt v Primeru 3 je zaokrožen navzgor. Seznam brez meritev je izključen
(Lean: x/0 = 0).
Ni v Leanu: prava vrednost količine in da leži »najverjetneje« v razmiku, povprečje kot najboljši približek in zanesljivost
pri več meritvah (verjetnostne trditve brez modela), vzroki napak, odločitev, katera meritev je groba napaka (dokazano je,
za koliko odstopa in kako premakne povprečje), zaokroževanje kot navodilo, risba, simulacija, zgodba o Rømerju, navodila.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_OS_8.MerskeNapake

/-- Povprečje meritev. -/
noncomputable def sr (l : List ℝ) : ℝ := l.sum / l.length

/-- d je največji odmik meritve iz l od vrednosti p. -/
def Napaka (l : List ℝ) (p d : ℝ) : Prop := (∀ x ∈ l, |x - p| ≤ d) ∧ ∃ x ∈ l, |x - p| = d

/-- pomozno -/
theorem dolzina {l : List ℝ} (h : l ≠ []) : (0 : ℝ) < l.length := by
  exact_mod_cast List.length_pos_iff.mpr h

/-- Če se vsaka meritev premakne za c, se povprečje premakne za c.
pomozno -/
theorem premik {l : List ℝ} (h : l ≠ []) (c : ℝ) : sr (l.map (· + c)) = sr l + c := by
  have h0 := dolzina h
  have hs : (l.map (· + c)).sum = l.sum + l.length * c := by
    clear h h0
    induction l with
    | nil => simp
    | cons a l ih => simp only [List.map_cons, List.sum_cons, ih, List.length_cons]; push_cast; ring
  unfold sr
  rw [hs, List.length_map]
  field_simp

/-- Časi krožka: Ana, Žan, Maja, Tim, Lea. -/
noncomputable def casi : List ℝ := [41.8, 42.4, 42.1, 41.6, 42.6]

/-- pomozno -/
theorem casi_sr : sr casi = 42.1 := by norm_num [sr, casi]

/-! ## Razlaga -/

/-- Razlaga, tabela: odmiki od 42,1 so −0,3; +0,3; 0; −0,5; +0,5, po velikosti v parih enaki, vsota je 0.
trditev: FIZ-OS-8/merske-napake#odmiki
besedilo: »Odmiki navzgor in navzdol so si podobni po velikosti; če jih seštejemo, dobimo $0$.« -/
theorem odmiki : casi.map (· - 42.1) = [-0.3, 0.3, 0, -0.5, 0.5] ∧ (casi.map (· - 42.1)).sum = 0 := by
  norm_num [casi]

/-- Povprečje: vsota, deljena s številom meritev, je edina vrednost p, od katere imajo odmiki vsoto 0.
trditev: FIZ-OS-8/merske-napake#povprecje
besedilo: »$$\bar{t} = \frac{t_1 + t_2 + \dots + t_n}{n}$$« -/
theorem povprecje (l : List ℝ) (h : l ≠ []) (p : ℝ) : p = l.sum / l.length ↔ (l.map (· - p)).sum = 0 := by
  have h0 := dolzina h
  have hs : (l.map (· - p)).sum = l.sum - l.length * p := by
    clear h h0
    induction l with
    | nil => simp
    | cons a l ih => simp only [List.map_cons, List.sum_cons, ih, List.length_cons]; push_cast; ring
  rw [hs, eq_div_iff h0.ne']
  constructor <;> intro h <;> linarith

example := povprecje [1, 3] (by simp) 2

/-- Povprečje krožka.
trditev: FIZ-OS-8/merske-napake#povprecje-krozka
besedilo: »Za krožek: $\bar{t} = \dfrac{210{,}5\,\text{s}}{5} = 42{,}1\,\text{s}$.« -/
theorem povprecje_krozka : casi.sum = 210.5 ∧ sr casi = 210.5 / 5 ∧ (210.5 : ℝ) / 5 = 42.1 := by
  norm_num [sr, casi]

/-- Slika: od povprečja sta najbolj oddaljeni meritvi 41,6 (Tim) in 42,6 (Lea), obe za 0,5; druge so bliže.
trditev: FIZ-OS-8/merske-napake#najbolj-oddaljena
besedilo: »Najbolj oddaljeni sta Tim in Lea, oba za $0{,}5\,\text{s}$.« -/
theorem najbolj_oddaljena : |(41.6 : ℝ) - 42.1| = 0.5 ∧ |(42.6 : ℝ) - 42.1| = 0.5 ∧
    ∀ x ∈ casi, x ≠ 41.6 → x ≠ 42.6 → |x - 42.1| < 0.5 := by
  refine ⟨by norm_num [abs_of_neg], by norm_num [abs_of_pos], ?_⟩
  norm_num [casi, abs_lt]

example := najbolj_oddaljena.2.2 42.4 (by simp [casi]) (by norm_num) (by norm_num)

/-- Absolutna napaka: Δt = 0,5 s.
trditev: FIZ-OS-8/merske-napake#absolutna-napaka
besedilo: »Tu je $\Delta t = 0{,}5\,\text{s}$« -/
theorem absolutna_napaka : Napaka casi (sr casi) 0.5 := by
  rw [casi_sr]
  refine ⟨by norm_num [casi, abs_le], 42.6, by simp [casi], by norm_num [abs_of_pos]⟩

/-- Zapis rezultata: povprečje 42,1 in absolutna napaka 0,5 (ta je ena sama).
trditev: FIZ-OS-8/merske-napake#zapis-krozka
besedilo: »$$t = (42{,}1 \pm 0{,}5)\,\text{s}$$« -/
theorem zapis_krozka : sr casi = 42.1 ∧ ∀ d, Napaka casi 42.1 d ↔ d = 0.5 := by
  refine ⟨casi_sr, fun d => ⟨fun ⟨h, x, hx, hd⟩ => ?_, fun h => ?_⟩⟩
  · have h1 := absolutna_napaka
    rw [casi_sr] at h1
    obtain ⟨h2, y, hy, he⟩ := h1
    exact le_antisymm (hd ▸ h2 x hx) (he ▸ h y hy)
  · have := absolutna_napaka
    rwa [casi_sr, ← h] at this

/-- Razmik (42,1 ± 0,5) s je od 41,6 s do 42,6 s; vse meritve krožka so v njem.
trditev: FIZ-OS-8/merske-napake#razmik
besedilo: »med $41{,}6\,\text{s}$ in $42{,}6\,\text{s}$.« -/
theorem razmik (t : ℝ) : (|t - 42.1| ≤ 0.5 ↔ 41.6 ≤ t ∧ t ≤ 42.6) ∧ ∀ x ∈ casi, 41.6 ≤ x ∧ x ≤ 42.6 := by
  refine ⟨?_, by norm_num [casi]⟩
  rw [abs_le]
  constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith

example := (razmik 42).2 42.1 (by simp [casi])

/-- Premisli: nova meritev, enaka povprečju, povprečja ne spremeni (splošno in za 42,1).
trditev: FIZ-OS-8/merske-napake#sesta-meritev
besedilo: »Ostane $42{,}1\,\text{s}$. Nova meritev je enaka povprečju, zato sredine ne premakne ne navzgor ne navzdol.« -/
theorem sesta_meritev : sr (42.1 :: casi) = 42.1 ∧ ∀ l : List ℝ, l ≠ [] → sr (sr l :: l) = sr l := by
  refine ⟨by norm_num [sr, casi], fun l h => ?_⟩
  have h0 := dolzina h
  unfold sr
  simp only [List.sum_cons, List.length_cons]
  push_cast
  field_simp
  ring

example := sesta_meritev.2 casi (by simp [casi])

/-- Sistematična napaka: če je vsaka meritev za c > 0 predolga, je povprečje za isti c predolgo.
trditev: FIZ-OS-8/merske-napake#sistematicna
besedilo: »Taka **sistematična napaka** vse meritve premakne v isto smer, zato je povprečje ne izniči.« -/
theorem sistematicna (l : List ℝ) (h : l ≠ []) (c : ℝ) (hc : c ≠ 0) :
    sr (l.map (· + c)) = sr l + c ∧ sr (l.map (· + c)) ≠ sr l :=
  ⟨premik h c, by rw [premik h c]; simpa using hc⟩

example := sistematicna casi (by simp [casi]) 1 (by norm_num)

/-- Zaokrožanje: vrednost s kalkulatorja, ki se začne z 42,133, je na desetinke 42,1.
trditev: FIZ-OS-8/merske-napake#zaokrozitev
besedilo: »Če kalkulator pokaže $42{,}133\ldots\,\text{s}$, zapišemo $42{,}1\,\text{s}$.« -/
theorem zaokrozitev (x : ℝ) (h : 42.133 ≤ x) (h' : x < 42.134) :
    |x - 42.1| < 0.05 ∧ ∀ n : ℤ, |x - n / 10| < 0.05 → n = 421 := by
  refine ⟨by rw [abs_lt]; constructor <;> linarith, fun n hn => ?_⟩
  rw [abs_lt] at hn
  have h1 : (420 : ℝ) < n := by linarith
  have h2 : (n : ℝ) < 422 := by linarith
  have h1' : (420 : ℤ) < n := by exact_mod_cast h1
  have h2' : n < 422 := by exact_mod_cast h2
  omega

example := (zaokrozitev 42.1333 (by norm_num) (by norm_num)).2 421 (by norm_num [abs_lt])

/-! ## Primer 1: premer Jupitra -/

/-- Primer 1, obrazec: povprečje štirih meritev (n = 4).
trditev: FIZ-OS-8/merske-napake#formula-1
besedilo: »$\bar{d} = \dfrac{d_1 + d_2 + d_3 + d_4}{n}$« -/
theorem formula_1 (d₁ d₂ d₃ d₄ n : ℝ) (hn : n = 4) :
    sr [d₁, d₂, d₃, d₄] = (d₁ + d₂ + d₃ + d₄) / n ∧ n * sr [d₁, d₂, d₃, d₄] = d₁ + d₂ + d₃ + d₄ := by
  subst hn
  have : sr [d₁, d₂, d₃, d₄] = (d₁ + d₂ + d₃ + d₄) / 4 := by simp [sr]; ring
  exact ⟨this, by rw [this]; ring⟩

example := formula_1 24 25 23 24 4 rfl

/-- Primer 1, 1. korak.
trditev: FIZ-OS-8/merske-napake#jupiter-1
besedilo: »Seštejemo vse meritve: $24 + 25 + 23 + 24 = 96$, torej $96\,\text{mm}$.« -/
theorem jupiter_1 : ([24, 25, 23, 24] : List ℝ).sum = 24 + 25 + 23 + 24 ∧ (24 : ℝ) + 25 + 23 + 24 = 96 := by
  norm_num

/-- Primer 1, 2. korak.
trditev: FIZ-OS-8/merske-napake#jupiter-2
besedilo: »Vsoto delimo s številom meritev, ker iščemo sredino: $\dfrac{96}{4} = 24$, torej $24\,\text{mm}$.« -/
theorem jupiter_2 : sr [24, 25, 23, 24] = 96 / 4 ∧ (96 : ℝ) / 4 = 24 := by norm_num [sr]

/-- Primer 1, odgovor.
trditev: FIZ-OS-8/merske-napake#jupiter-3
besedilo: »Odgovor: povprečni premer Jupitra na fotografiji je $24\,\text{mm}$.« -/
theorem jupiter_3 : sr [24, 25, 23, 24] = 24 := by norm_num [sr]

/-! ## Primer 2: sled meteorja -/

/-- Dolžine sledi. -/
noncomputable def sled : List ℝ := [6.4, 6.7, 6.5, 6.6, 6.3]

/-- pomozno -/
theorem sled_sr : sr sled = 6.5 := by norm_num [sr, sled]

/-- Primer 2, obrazec: povprečje petih; vsaka meritev je v razmiku od l̄ − Δl do l̄ + Δl.
trditev: FIZ-OS-8/merske-napake#formula-2
besedilo: »$\bar{l} = \dfrac{l_1 + l_2 + \dots + l_5}{n}$, $\Delta l$ = največji odmik od $\bar{l}$, rezultat $l = (\bar{l} \pm \Delta l)$« -/
theorem formula_2 (l₁ l₂ l₃ l₄ l₅ d : ℝ) (h : Napaka [l₁, l₂, l₃, l₄, l₅] (sr [l₁, l₂, l₃, l₄, l₅]) d) :
    sr [l₁, l₂, l₃, l₄, l₅] = (l₁ + l₂ + l₃ + l₄ + l₅) / 5 ∧
    ∀ x ∈ [l₁, l₂, l₃, l₄, l₅], sr [l₁, l₂, l₃, l₄, l₅] - d ≤ x ∧ x ≤ sr [l₁, l₂, l₃, l₄, l₅] + d := by
  refine ⟨by simp [sr]; ring, fun x hx => ?_⟩
  have := abs_le.mp (h.1 x hx)
  constructor <;> linarith

/-- pomozno -/
theorem sled_napaka : Napaka sled 6.5 0.2 :=
  ⟨by norm_num [sled, abs_le], 6.7, by simp [sled], by norm_num [abs_of_pos]⟩

example := formula_2 6.4 6.7 6.5 6.6 6.3 0.2 (by have := sled_napaka; rw [← sled_sr] at this; exact this)

/-- Primer 2, 1. korak.
trditev: FIZ-OS-8/merske-napake#sled-1
besedilo: »Vsota: $6{,}4 + 6{,}7 + 6{,}5 + 6{,}6 + 6{,}3 = 32{,}5$, torej $32{,}5\,\text{cm}$.« -/
theorem sled_1 : sled.sum = 6.4 + 6.7 + 6.5 + 6.6 + 6.3 ∧ (6.4 : ℝ) + 6.7 + 6.5 + 6.6 + 6.3 = 32.5 := by
  norm_num [sled]

/-- Primer 2, 2. korak.
trditev: FIZ-OS-8/merske-napake#sled-2
besedilo: »Povprečje: $\dfrac{32{,}5}{5} = 6{,}5$, torej $\bar{l} = 6{,}5\,\text{cm}$.« -/
theorem sled_2 : sr sled = 32.5 / 5 ∧ (32.5 : ℝ) / 5 = 6.5 := by norm_num [sr, sled]

/-- Primer 2, 3. korak.
trditev: FIZ-OS-8/merske-napake#sled-3
besedilo: »Odmiki od povprečja so $-0{,}1$; $+0{,}2$; $0$; $+0{,}1$ in $-0{,}2\,\text{cm}$. Gledamo velikost odmika, ne predznaka.« -/
theorem sled_3 : sled.map (· - sr sled) = [-0.1, 0.2, 0, 0.1, -0.2] := by
  rw [sled_sr]; norm_num [sled]

/-- Primer 2, 4. korak.
trditev: FIZ-OS-8/merske-napake#sled-4
besedilo: »Največji odmik je $0{,}2\,\text{cm}$, zato je $\Delta l = 0{,}2\,\text{cm}$.« -/
theorem sled_4 : Napaka sled (sr sled) 0.2 := by rw [sled_sr]; exact sled_napaka

/-- Primer 2, odgovor: povprečje in edina možna absolutna napaka.
trditev: FIZ-OS-8/merske-napake#sled-5
besedilo: »Odgovor: dolžina sledi je $l = (6{,}5 \pm 0{,}2)\,\text{cm}$.« -/
theorem sled_5 : sr sled = 6.5 ∧ ∀ d, Napaka sled 6.5 d ↔ d = 0.2 := by
  refine ⟨sled_sr, fun d => ⟨fun ⟨h, x, hx, hd⟩ => ?_, fun h => h ▸ sled_napaka⟩⟩
  obtain ⟨h2, y, hy, he⟩ := sled_napaka
  exact le_antisymm (hd ▸ h2 x hx) (he ▸ h y hy)

/-! ## Primer 3: prelet postaje in groba napaka -/

/-- Meritve brez grobe napake. -/
noncomputable def prelet : List ℝ := [58.2, 57.9, 58.4, 58.0, 58.3]

/-- pomozno -/
theorem prelet_sr : sr prelet = 58.16 := by norm_num [sr, prelet]

/-- Primer 3, 1. korak: 63,1 odstopa od povprečja drugih za 4,94 (skoraj 5) s; druge se med sabo razlikujejo za največ 0,5 s;
ostane jih 5.
trditev: FIZ-OS-8/merske-napake#prelet-1
besedilo: »Meritev $63{,}1\,\text{s}$ odstopa za skoraj $5\,\text{s}$, druge so znotraj pol sekunde. To je groba napaka, zato jo izločimo. Ostane $n = 5$.« -/
theorem prelet_1 : 63.1 - sr prelet = 4.94 ∧ (∀ x ∈ prelet, ∀ y ∈ prelet, |x - y| ≤ 0.5) ∧
    ([58.2, 57.9, 58.4, 63.1, 58.0, 58.3] : List ℝ).length - 1 = 5 ∧ prelet.length = 5 := by
  refine ⟨by rw [prelet_sr]; norm_num, ?_, by simp, by simp [prelet]⟩
  norm_num [prelet, abs_le]

example := prelet_1.2.1 58.2 (by simp [prelet]) 57.9 (by simp [prelet])

/-- Primer 3, 2. korak.
trditev: FIZ-OS-8/merske-napake#prelet-2
besedilo: »Vsota preostalih: $58{,}2 + 57{,}9 + 58{,}4 + 58{,}0 + 58{,}3 = 290{,}8$, torej $290{,}8\,\text{s}$.« -/
theorem prelet_2 : prelet.sum = 58.2 + 57.9 + 58.4 + 58.0 + 58.3 ∧
    (58.2 : ℝ) + 57.9 + 58.4 + 58.0 + 58.3 = 290.8 := by norm_num [prelet]

/-- Primer 3, 3. korak: na desetinke je 58,16 enako 58,2.
trditev: FIZ-OS-8/merske-napake#prelet-3
besedilo: »Povprečje: $\dfrac{290{,}8}{5} = 58{,}16$; zaokrožimo na desetinke kot meritve: $\bar{t} \approx 58{,}2\,\text{s}$.« -/
theorem prelet_3 : sr prelet = 290.8 / 5 ∧ (290.8 : ℝ) / 5 = 58.16 ∧ |(58.16 : ℝ) - 58.2| < 0.05 := by
  norm_num [sr, prelet, abs_lt]

/-- Primer 3, 4. korak: največji odmik je 0,26 pri 57,9; 0,3 je najmanjše število desetink, ki ni manjše.
trditev: FIZ-OS-8/merske-napake#prelet-4
besedilo: »Odmiki od $58{,}16\,\text{s}$: največji je pri $57{,}9\,\text{s}$, in sicer $58{,}16 - 57{,}9 = 0{,}26$. Zaokrožimo navzgor, da napake ne podcenimo: $\Delta t = 0{,}3\,\text{s}$.« -/
theorem prelet_4 : Napaka prelet 58.16 0.26 ∧ (58.16 : ℝ) - 57.9 = 0.26 ∧ ∀ n : ℤ, (0.26 : ℝ) ≤ n / 10 ↔ 3 ≤ n := by
  refine ⟨⟨by norm_num [prelet, abs_le], 57.9, by simp [prelet], by norm_num [abs_of_neg]⟩, by norm_num, fun n => ?_⟩
  constructor
  · intro h
    have : (2 : ℝ) < n := by linarith
    have : (2 : ℤ) < n := by exact_mod_cast this
    omega
  · intro h
    have : (3 : ℝ) ≤ n := by exact_mod_cast h
    linarith

/-- Primer 3, 5. korak: s pokvarjeno meritvijo 353,9/6 ≈ 58,98, to je za 0,82 s preveč.
trditev: FIZ-OS-8/merske-napake#prelet-5
besedilo: »Za primerjavo: s pokvarjeno meritvijo bi bilo povprečje $\dfrac{353{,}9}{6} \approx 58{,}98\,\text{s}$, skoraj sekundo preveč.« -/
theorem prelet_5 : sr [58.2, 57.9, 58.4, 63.1, 58.0, 58.3] = 353.9 / 6 ∧ |(353.9 : ℝ) / 6 - 58.98| < 0.005 ∧
    |353.9 / 6 - sr prelet - 0.82| < 0.005 := by
  rw [prelet_sr]
  norm_num [sr, abs_lt]

/-- Primer 3, odgovor: vsa zaokroževanja skupaj; razmik (58,2 ± 0,3) s vsebuje vseh pet meritev.
trditev: FIZ-OS-8/merske-napake#prelet-6
besedilo: »Odgovor: prelet traja $t = (58{,}2 \pm 0{,}3)\,\text{s}$.« -/
theorem prelet_6 : |sr prelet - 58.2| < 0.05 ∧ (∃ d, Napaka prelet (sr prelet) d ∧ d ≤ 0.3 ∧ 0.2 < d) ∧
    ∀ x ∈ prelet, |x - 58.2| ≤ 0.3 := by
  rw [prelet_sr]
  exact ⟨by norm_num [abs_lt], ⟨0.26, prelet_4.1, by norm_num, by norm_num⟩, by norm_num [prelet, abs_le]⟩

example := prelet_6.2.2 57.9 (by simp [prelet])

/-! ## Primer 4: premer Lune -/

/-- Primer 4, obrazec: iz povprečja p štirih meritev.
trditev: FIZ-OS-8/merske-napake#formula-4
besedilo: »Vsota vseh meritev $= n \cdot \bar{d}$, zato $d_4 = n \cdot \bar{d} - (d_1 + d_2 + d_3)$« -/
theorem formula_4 (d₁ d₂ d₃ d₄ p : ℝ) : p = sr [d₁, d₂, d₃, d₄] ↔ d₄ = 4 * p - (d₁ + d₂ + d₃) := by
  rw [(formula_1 d₁ d₂ d₃ d₄ 4 rfl).1]
  constructor <;> intro h <;> linarith

/-- Primer 4, 1. korak: vsota vseh štirih.
trditev: FIZ-OS-8/merske-napake#luna-1
besedilo: »Iz povprečja dobimo vsoto vseh štirih: $4 \cdot 38{,}5 = 154$, torej $154{,}0\,\text{mm}$.« -/
theorem luna_1 (d₄ : ℝ) (h : sr [38.2, 38.9, 38.6, d₄] = 38.5) :
    38.2 + 38.9 + 38.6 + d₄ = 4 * 38.5 ∧ (4 : ℝ) * 38.5 = 154 := by
  have := (formula_1 38.2 38.9 38.6 d₄ 4 rfl).2
  rw [h] at this
  exact ⟨this.symm, by norm_num⟩

example := luna_1 38.3 (by norm_num [sr])

/-- Primer 4, 2. korak.
trditev: FIZ-OS-8/merske-napake#luna-2
besedilo: »Vsota znanih treh: $38{,}2 + 38{,}9 + 38{,}6 = 115{,}7$, torej $115{,}7\,\text{mm}$.« -/
theorem luna_2 : (38.2 : ℝ) + 38.9 + 38.6 = 115.7 := by norm_num

/-- Primer 4: četrta meritev je natanko 38,3 mm.
trditev: FIZ-OS-8/merske-napake#luna-3
besedilo: »$d_4 = 154{,}0\,\text{mm} - 115{,}7\,\text{mm} = 38{,}3\,\text{mm}$. Preizkus: $\dfrac{38{,}2 + 38{,}9 + 38{,}6 + 38{,}3}{4} = 38{,}5$.« -/
theorem luna_3 : (154.0 : ℝ) - 115.7 = 38.3 ∧ ((38.2 : ℝ) + 38.9 + 38.6 + 38.3) / 4 = 38.5 ∧
    ∀ d₄, sr [38.2, 38.9, 38.6, d₄] = 38.5 ↔ d₄ = 38.3 := by
  refine ⟨by norm_num, by norm_num, fun d₄ => ?_⟩
  rw [eq_comm, formula_4]
  norm_num

/-! ## Pogoste napake -/

/-- Kalkulatorjevih 58,16 in 42,1333 je na desetinke 58,2 in 42,1.
trditev: FIZ-OS-8/merske-napake#decimalke
besedilo: »Kalkulator da $58{,}16$ ali $42{,}1333$, a štoparica s človeškim prstom ne meri na stotinke sekunde. Povprečje zaokroži na natančnost meritev.« -/
theorem decimalke : |(58.16 : ℝ) - 58.2| < 0.05 ∧ |(42.1333 : ℝ) - 42.1| < 0.05 := by norm_num [abs_lt]

/-- Pokvarjena meritev y namesto y₀ premakne povprečje za (y − y₀)/n.
trditev: FIZ-OS-8/merske-napake#pokvarjena
besedilo: »Meritev, ki je očitno pokvarjena (prepozno ustavljena štoparica, napačno odčitan razdelek), povprečje močno premakne. Grobo napako najprej izloči.« -/
theorem pokvarjena (l : List ℝ) (y₀ y : ℝ) : sr (y :: l) - sr (y₀ :: l) = (y - y₀) / (l.length + 1) := by
  unfold sr
  simp only [List.sum_cons, List.length_cons]
  push_cast
  ring

/-- Če so vse dolžine za c > 0 predolge, je povprečje predolgo za isti c.
trditev: FIZ-OS-8/merske-napake#obrabljeno-ravnilo
besedilo: »Če vsi merijo z ravnilom, ki ima obrabljen začetek, so vse dolžine predolge, in povprečje je predolgo prav tako.« -/
theorem obrabljeno_ravnilo (l : List ℝ) (h : l ≠ []) (c : ℝ) (hc : 0 < c) :
    (∀ x ∈ l, x < x + c) ∧ sr l < sr (l.map (· + c)) := by
  refine ⟨fun x _ => by linarith, by rw [premik h c]; linarith⟩

example := obrabljeno_ravnilo [6.4, 6.7] (by simp) 0.2 (by norm_num)

/-! ## Povzetek -/

/-- Povzetek, obrazec za povprečje: n·x̄ je vsota meritev.
trditev: FIZ-OS-8/merske-napake#povzetek-povprecje
besedilo: »$\bar{x} = \dfrac{x_1 + x_2 + \dots + x_n}{n}$« -/
theorem povzetek_povprecje (x : List ℝ) (h : x ≠ []) (p : ℝ) : p = x.sum / x.length ↔ x.length * p = x.sum := by
  rw [eq_div_iff (dolzina h).ne', mul_comm]

example := povzetek_povprecje [3, 5] (by simp) 4

/-- Povzetek: Δx je največji odmik; vse meritve so v razmiku od x̄ − Δx do x̄ + Δx in manjši razmik ni dovolj.
trditev: FIZ-OS-8/merske-napake#povzetek-napaka
besedilo: »Absolutna napaka $\Delta x$ je največji odmik meritve od povprečja. Rezultat: $x = (\bar{x} \pm \Delta x)$ z enoto.« -/
theorem povzetek_napaka (x : List ℝ) (d : ℝ) (h : Napaka x (sr x) d) :
    (∀ y ∈ x, sr x - d ≤ y ∧ y ≤ sr x + d) ∧ ∀ e, (∀ y ∈ x, sr x - e ≤ y ∧ y ≤ sr x + e) → d ≤ e := by
  obtain ⟨h1, z, hz, hd⟩ := h
  refine ⟨fun y hy => ?_, fun e he => ?_⟩
  · have := abs_le.mp (h1 y hy); constructor <;> linarith
  · rw [← hd, abs_le]
    have := he z hz
    constructor <;> linarith

example := (povzetek_napaka casi 0.5 absolutna_napaka).2 0.5 (by rw [casi_sr]; norm_num [casi])

/-! ## Drugače: korak za korakom -/

/-- Pet časov iz recepta (isti kot v kvizu). -/
noncomputable def recept : List ℝ := [12.4, 12.7, 12.5, 12.6, 12.3]

/-- pomozno -/
theorem recept_sr : sr recept = 12.5 := by norm_num [sr, recept]

/-- 1. korak: vse meritve so med 12,3 in 12,7.
trditev: FIZ-OS-8/merske-napake#recept-1
besedilo: »vse so med $12{,}3$ in $12{,}7\,\text{s}$.« -/
theorem recept_1 : ∀ x ∈ recept, 12.3 ≤ x ∧ x ≤ 12.7 := by norm_num [recept]

example := recept_1 12.4 (by simp [recept])

/-- 2. korak.
trditev: FIZ-OS-8/merske-napake#recept-2
besedilo: »**Seštej.** $12{,}4 + 12{,}7 + 12{,}5 + 12{,}6 + 12{,}3 = 62{,}5$« -/
theorem recept_2 : recept.sum = 12.4 + 12.7 + 12.5 + 12.6 + 12.3 ∧ (12.4 : ℝ) + 12.7 + 12.5 + 12.6 + 12.3 = 62.5 := by
  norm_num [recept]

/-- 3. korak.
trditev: FIZ-OS-8/merske-napake#recept-3
besedilo: »**Deli s številom meritev.** $\dfrac{62{,}5}{5} = 12{,}5$, torej $\bar{t} = 12{,}5\,\text{s}$.« -/
theorem recept_3 : sr recept = 62.5 / 5 ∧ (62.5 : ℝ) / 5 = 12.5 := by norm_num [sr, recept]

/-- 4. korak.
trditev: FIZ-OS-8/merske-napake#recept-4
besedilo: »**Poišči največji odmik.** $12{,}7 - 12{,}5 = 0{,}2$ in $12{,}5 - 12{,}3 = 0{,}2$, torej $\Delta t = 0{,}2\,\text{s}$.« -/
theorem recept_4 : (12.7 : ℝ) - 12.5 = 0.2 ∧ (12.5 : ℝ) - 12.3 = 0.2 ∧ Napaka recept 12.5 0.2 :=
  ⟨by norm_num, by norm_num, by norm_num [recept, abs_le], 12.7, by simp [recept], by norm_num [abs_of_pos]⟩

/-- 5. korak: povprečje 12,5 in absolutna napaka 0,2.
trditev: FIZ-OS-8/merske-napake#recept-5
besedilo: »**Zapiši.** $t = (12{,}5 \pm 0{,}2)\,\text{s}$.« -/
theorem recept_5 : sr recept = 12.5 ∧ Napaka recept (sr recept) 0.2 := by
  rw [recept_sr]; exact ⟨rfl, recept_4.2.2⟩

/-- 6. korak: povprečje je med najmanjšo (a) in največjo (b) meritvijo; 12,3 < 12,5 < 12,7.
trditev: FIZ-OS-8/merske-napake#recept-6
besedilo: »**Preveri smisel.** Povprečje mora ležati med najmanjšo in največjo meritvijo. $12{,}5$ leži med $12{,}3$ in $12{,}7$.« -/
theorem recept_6 (l : List ℝ) (h : l ≠ []) (a b : ℝ) (ha : ∀ x ∈ l, a ≤ x) (hb : ∀ x ∈ l, x ≤ b) :
    (a ≤ sr l ∧ sr l ≤ b) ∧ (12.3 : ℝ) < 12.5 ∧ (12.5 : ℝ) < 12.7 := by
  have h0 := dolzina h
  have h1 := List.length_nsmul_le_sum l a ha
  have h2 := List.sum_le_length_nsmul l b hb
  rw [nsmul_eq_mul] at h1 h2
  refine ⟨⟨?_, ?_⟩, by norm_num, by norm_num⟩
  · unfold sr; rw [le_div_iff₀ h0]; linarith
  · unfold sr; rw [div_le_iff₀ h0]; linarith

example := recept_6 recept (by simp [recept]) 12.3 12.7 (by norm_num [recept]) (by norm_num [recept])

/-! ## Preveri se -/

/-- Kviz 2: 62,5 je vsota, povprečje je vsota, deljena s 5.
trditev: FIZ-OS-8/merske-napake#kviz-2-vsota
besedilo: »To je vsota. Vsoto moraš še deliti s številom meritev, $5$.« -/
theorem kviz_2_vsota : recept.sum = 62.5 ∧ sr recept = 62.5 / 5 ∧ sr recept ≠ 62.5 := by norm_num [sr, recept]

/-- Kviz 2: 12,7 je največja meritev, ne povprečje.
trditev: FIZ-OS-8/merske-napake#kviz-2-najvecja
besedilo: »To je največja meritev. Povprečje je sredina, ne največja vrednost.« -/
theorem kviz_2_najvecja : 12.7 ∈ recept ∧ (∀ x ∈ recept, x ≤ 12.7) ∧ sr recept < 12.7 := by
  norm_num [sr, recept]

example := kviz_2_najvecja.2.1 12.4 (by simp [recept])

/-- Kviz 2: 12,4 je prva meritev, ne povprečje.
trditev: FIZ-OS-8/merske-napake#kviz-2-prva
besedilo: »To je le prva meritev. Povprečje upošteva vse meritve.« -/
theorem kviz_2_prva : recept.head? = some 12.4 ∧ sr recept ≠ 12.4 := by norm_num [sr, recept]

/-- Kviz 2, razlaga.
trditev: FIZ-OS-8/merske-napake#kviz-2
besedilo: »$\bar{t} = \dfrac{62{,}5\,\text{s}}{5} = 12{,}5\,\text{s}$.« -/
theorem kviz_2 : sr recept = 62.5 / 5 ∧ (62.5 : ℝ) / 5 = 12.5 := recept_3

/-- Kviz 3: vsota Mihovih meritev.
trditev: FIZ-OS-8/merske-napake#miha-vsota
besedilo: »Vsota $19{,}2\,\text{cm}$ je pravilna.« -/
theorem miha_vsota : ([3.2, 3.4, 3.3, 9.3] : List ℝ).sum = 19.2 ∧ sr [3.2, 3.4, 3.3, 9.3] = 19.2 / 4 := by
  norm_num [sr]

/-- Kviz 3: povprečje 4,8 je večje od natanko treh od štirih meritev.
trditev: FIZ-OS-8/merske-napake#miha-povprecje
besedilo: »Povprečje $4{,}8\,\text{cm}$ je večje od treh od štirih meritev« -/
theorem miha_povprecje : sr [3.2, 3.4, 3.3, 9.3] = 4.8 ∧ (3.2 : ℝ) < 4.8 ∧ (3.4 : ℝ) < 4.8 ∧ (3.3 : ℝ) < 4.8 ∧
    (4.8 : ℝ) < 9.3 := by norm_num [sr]

/-- Kviz 3, razlaga: brez 9,3 je povprečje 3,3; 9,3 je od njega oddaljena 6, druge največ 0,1.
trditev: FIZ-OS-8/merske-napake#miha
besedilo: »$9{,}3\,\text{cm}$ močno odstopa od drugih (verjetno je odčital napačno oznako). Brez nje: $\bar{l} = \dfrac{9{,}9\,\text{cm}}{3} = 3{,}3\,\text{cm}$.« -/
theorem miha : sr [3.2, 3.4, 3.3] = 9.9 / 3 ∧ (9.9 : ℝ) / 3 = 3.3 ∧ (9.3 : ℝ) - 3.3 = 6 ∧
    Napaka [3.2, 3.4, 3.3] 3.3 0.1 := by
  refine ⟨by norm_num [sr], by norm_num, by norm_num, by norm_num [abs_le], 3.4, by simp, by norm_num [abs_of_pos]⟩

/-- Kviz 4, razlaga: pri skupini A so vse meritve največ 0,1 s od povprečja, pri B je ena oddaljena 0,6 s; razmik je pri A
ožji.
trditev: FIZ-OS-8/merske-napake#skupini
besedilo: »Manjša absolutna napaka pomeni, da so meritve tesneje zbrane okoli povprečja. A ima $0{,}1\,\text{s}$, B kar $0{,}6\,\text{s}$.« -/
theorem skupini (A B : List ℝ) (a b : ℝ) (hA : Napaka A a 0.1) (hB : Napaka B b 0.6) :
    (∀ x ∈ A, |x - a| ≤ 0.1) ∧ (∃ y ∈ B, |y - b| = 0.6) ∧ ∃ y ∈ B, ∀ x ∈ A, |x - a| < |y - b| := by
  refine ⟨hA.1, hB.2, ?_⟩
  obtain ⟨y, hy, he⟩ := hB.2
  exact ⟨y, hy, fun x hx => by rw [he]; have := hA.1 x hx; linarith⟩

example := skupini [20.0, 20.2] [19.8, 21.0] 20.1 20.4
  ⟨by norm_num [abs_le], 20.2, by simp, by norm_num [abs_of_pos]⟩
  ⟨by norm_num [abs_le], 21.0, by simp, by norm_num [abs_of_pos]⟩

/-- Kviz 5: zagon z zamudo z > 0 (ob s + z) in pravočasna ustavitev ob k da manj časa kot k − s.
trditev: FIZ-OS-8/merske-napake#pozen-zagon
besedilo: »Če štoparico zaženeš prepozno, ustaviš pa ob pravem času, izmeriš manj časa, ne več.« -/
theorem pozen_zagon (s k z izmerjeno : ℝ) (hz : 0 < z) (h : izmerjeno = k - (s + z)) :
    izmerjeno < k - s ∧ izmerjeno = (k - s) - z := by
  subst h; constructor <;> linarith

example := pozen_zagon 0 58 1 57 (by norm_num) (by norm_num)

/-- Kviz 5, razlaga: če zamuda z > 0 skrajša vsako meritev, skrajša za z tudi povprečje.
trditev: FIZ-OS-8/merske-napake#zamuda
besedilo: »Pozni zagon vsako meritev skrajša za približno enako. Povprečje te sistematične napake ne odpravi« -/
theorem zamuda (l : List ℝ) (h : l ≠ []) (z : ℝ) (hz : 0 < z) :
    sr (l.map (· - z)) = sr l - z ∧ sr (l.map (· - z)) < sr l := by
  have := premik h (-z)
  simp only [← sub_eq_add_neg] at this
  exact ⟨this, by rw [this]; linarith⟩

example := zamuda casi (by simp [casi]) 1 (by norm_num)

end Evklid.Lekcije.FIZ_OS_8.MerskeNapake
