/-
vir: content/lessons/KEM-OS-8/urejanje-kemijskih-enacb.md
sha256: 181eb64d332bf18564da65d5be29c76ebb568e388553091946c15bd3abb797ac
Model: formula snovi je preslikava elementov v število atomov (indeksi). `atomi s e` je število atomov elementa `e` v seznamu členov
(koeficient, formula), `Urejena L D` pomeni, da je za vsak element enako na levi in desni. »Najmanjši celi koeficienti« so dokazani kot:
enačba je urejena natanko pri večkratnikih navedenih koeficientov.
Ni v Leanu: da se pri reakciji atomi ohranijo (naravni zakon; tu predpostavka `Urejena`), da reakcije potekajo in da so snovi res iz teh molekul (izkustvo), nasvet, s katerim elementom začeti, navodila za simulacijo,
imena in lastnosti snovi, analogija s kockami, varnost.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_OS_8.UrejanjeKemijskihEnacb

/-- Kemijski elementi, ki nastopajo v lekciji. -/
inductive El
  | H | C | N | O | Mg | Fe | Cu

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

/-- Vodik H₂. -/
def H2 : Snov | .H => 2 | _ => 0
/-- Kisik O₂. -/
def O2 : Snov | .O => 2 | _ => 0
/-- Posamezen atom kisika. -/
def O1 : Snov | .O => 1 | _ => 0
/-- Voda H₂O. -/
def H2O : Snov | .H => 2 | .O => 1 | _ => 0
/-- Vodikov peroksid H₂O₂. -/
def H2O2 : Snov | .H => 2 | .O => 2 | _ => 0
/-- Baker Cu. -/
def Cu : Snov | .Cu => 1 | _ => 0
/-- Bakrov(II) oksid CuO. -/
def CuO : Snov | .Cu => 1 | .O => 1 | _ => 0
/-- Metan CH₄. -/
def CH4 : Snov | .C => 1 | .H => 4 | _ => 0
/-- Ogljikov dioksid CO₂. -/
def CO2 : Snov | .C => 1 | .O => 2 | _ => 0
/-- Železo Fe. -/
def Fe : Snov | .Fe => 1 | _ => 0
/-- Železov(III) oksid Fe₂O₃. -/
def Fe2O3 : Snov | .Fe => 2 | .O => 3 | _ => 0
/-- Magnezij Mg. -/
def Mg : Snov | .Mg => 1 | _ => 0
/-- Magnezijev oksid MgO. -/
def MgO : Snov | .Mg => 1 | .O => 1 | _ => 0
/-- Napačna formula MgO₂ iz kviza. -/
def MgO2 : Snov | .Mg => 1 | .O => 2 | _ => 0
/-- Dušik N₂. -/
def N2 : Snov | .N => 2 | _ => 0
/-- Amonijak NH₃. -/
def NH3 : Snov | .N => 1 | .H => 3 | _ => 0
/-- Propan C₃H₈. -/
def C3H8 : Snov | .C => 3 | .H => 8 | _ => 0

/-- Po ena molekula vsake snovi: vodik se ujema, na desni manjka en atom O, zato enačba ni urejena.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#manjka-kisik
besedilo: »Ena kroglica O bi na desni izginila. To ni mogoče: atomi pri reakciji ne nastajajo in ne izginjajo.« -/
theorem manjka_kisik : atomi [(1, H2), (1, O2)] .O = atomi [(1, H2O)] .O + 1 ∧ atomi [(1, H2), (1, O2)] .H = atomi [(1, H2O)] .H ∧
    ¬ Urejena [(1, H2), (1, O2)] [(1, H2O)] := ⟨rfl, rfl, fun h => absurd (h .O) (by decide)⟩

/-- Z vodikovim peroksidom bi se atomi ujemali, a formula ni formula vode.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#peroksid
besedilo: »Atomi bi se ujemali, a (H–O–O–H) ni voda. To je druga snov, vodikov peroksid.« -/
theorem peroksid : Urejena [(1, H2), (1, O2)] [(1, H2O2)] ∧ H2O2 ≠ H2O :=
  ⟨by intro e; cases e <;> rfl, fun h => absurd (congrFun h .O) (by decide)⟩

/-- Dve molekuli vode: 4 H in 2 O; kisik se ujema, vodika je desno preveč (4 proti 2), zato levo dve molekuli vodika.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#vec-molekul
besedilo: »Desno narišemo dve molekuli vode: skupaj imata 4 kroglice H in 2 kroglici O. Kisik se zdaj ujema, vodika pa je desno preveč (4 proti 2). Zato tudi levo narišemo dve molekuli vodika. Levo je zdaj 2 × (H–H) + 1 × (O=O), desno 2 × (H–O–H)« -/
theorem vec_molekul (a : ℕ) : atomi [(2, H2O)] .H = 4 ∧ atomi [(2, H2O)] .O = 2 ∧ atomi [(1, H2), (1, O2)] .O = 2 ∧
    atomi [(1, H2), (1, O2)] .H = 2 ∧ (Urejena [(a, H2), (1, O2)] [(2, H2O)] ↔ a = 2) := by
  refine ⟨rfl, rfl, rfl, rfl, fun h => ?_, ?_⟩
  · have := h .H
    simp [atomi, H2, O2, H2O] at this; omega
  · rintro rfl e; cases e <;> rfl

/-- Pri 2 H₂ + O₂ → 2 H₂O se ujemajo vsi atomi.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#vse-se-ujemajo
besedilo: »Vse kroglice se ujemajo.« -/
theorem vse_se_ujemajo : Urejena [(2, H2), (1, O2)] [(2, H2O)] := by intro e; cases e <;> rfl

/-- Nastanek vode: enačba je urejena, koeficienti 2, 1, 2 so najmanjši celi (vse ureditve so njihovi večkratniki).
trditev: KEM-OS-8/urejanje-kemijskih-enacb#voda
besedilo: »$$2\,\mathrm{H_2} + \mathrm{O_2} \longrightarrow 2\,\mathrm{H_2O}$$« -/
theorem voda : Urejena [(2, H2), (1, O2)] [(2, H2O)] ∧
    ∀ a b c : ℕ, Urejena [(a, H2), (b, O2)] [(c, H2O)] ↔
      ∃ k : ℕ, a = 2 * k ∧ b = 1 * k ∧ c = 2 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c => ⟨fun h => ?_, ?_⟩⟩
  · have hH := h .H
    have hO := h .O
    simp [atomi, H2, O2, H2O] at hH hO
    exact ⟨c / 2, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl⟩ e
    cases e <;> simp [atomi, H2, O2, H2O] <;> ring

/-- Dve molekuli vodika potrebujeta natanko eno molekulo kisika.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#dve-na-eno
besedilo: »dve molekuli vodika potrebujeta eno molekulo kisika.« -/
theorem dve_na_eno (b c : ℕ) : Urejena [(2, H2), (b, O2)] [(c, H2O)] ↔ b = 1 ∧ c = 2 := by
  constructor
  · intro h
    have h1 := h .H
    have h2 := h .O
    simp [atomi, H2, O2, H2O] at h1 h2; omega
  · rintro ⟨rfl, rfl⟩ e; cases e <;> rfl

/-- Število atomov v členu je koeficient krat indeks, `N = k · i`.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#clen
besedilo: »Število atomov elementa v enem členu dobiš tako, da koeficient pomnožiš z indeksom« -/
theorem clen (k : ℕ) (f : Snov) (e : El) : atomi [(k, f)] e = k * f e := by simp [atomi]

/-- V 3 H₂O je 6 atomov H in 3 atomi O; atomi istega elementa v več členih se seštejejo.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#tri-vode
besedilo: »V $3\,\mathrm{H_2O}$ je $3 \cdot 2 = 6$ atomov H in $3 \cdot 1 = 3$ atomi O. Če je element v več členih na isti strani, števila seštej.« -/
theorem tri_vode (s t : List (ℕ × Snov)) (e : El) : atomi [(3, H2O)] .H = 3 * 2 ∧ 3 * 2 = 6 ∧ atomi [(3, H2O)] .O = 3 * 1 ∧
    3 * 1 = 3 ∧ atomi (s ++ t) e = atomi s e + atomi t e := by
  refine ⟨rfl, rfl, rfl, rfl, by simp [atomi]⟩

/-- Postopek, korak 5: urejeno enačbo, v kateri so vsi koeficienti večkratniki števila `d > 0`, smemo deliti z `d`.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#deljenje
besedilo: »Če lahko vse koeficiente deliš z istim številom, jih deli« -/
theorem deljenje (d : ℕ) (hd : 0 < d) (L D : List (ℕ × Snov)) :
    Urejena (L.map fun p => (d * p.1, p.2)) (D.map fun p => (d * p.1, p.2)) ↔ Urejena L D := by
  have h : ∀ (s : List (ℕ × Snov)) (e : El), atomi (s.map fun p => (d * p.1, p.2)) e = d * atomi s e := by
    intro s e
    induction s with
    | nil => simp [atomi]
    | cons p s ih => simp only [atomi, List.map_cons, List.sum_cons, List.map_map] at *; rw [ih]; ring
  unfold Urejena
  simp only [h]
  exact forall_congr' fun e => Nat.mul_right_inj hd.ne'

example := deljenje 2 (by norm_num) [(2, H2), (1, O2)] [(2, H2O)]

/-- Zapis s koeficienti 4, 2, 4 je urejen in ima isto razmerje kot 2, 1, 2, le z dvakrat večjimi števili.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#dvojni-zapis
besedilo: »Urejena je, saj se atomi ujemajo. Pove pa isto razmerje (2 : 1 : 2), le z dvakrat večjimi števili. Dogovorjeno pišemo najmanjše cele koeficiente, da je zapis enoličen.« -/
theorem dvojni_zapis (a b c : ℕ) : Urejena [(4, H2), (2, O2)] [(4, H2O)] ∧ (4, 2, 4) = (2 * 2, 2 * 1, 2 * 2) ∧
    (Urejena [(a, H2), (b, O2)] [(c, H2O)] ↔ ∃ k, a = 2 * k ∧ b = 1 * k ∧ c = 2 * k) :=
  ⟨by intro e; cases e <;> rfl, rfl, voda.2 a b c⟩

/-- Amonijak: z 2 pred NH₃ se ujema dušik, vodika je levo 2 in desno 6; oba se ujemata natanko pri koeficientu 3 pred H₂.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#amonijak
besedilo: »Z gumbom + najprej daj 2 pred $\mathrm{NH_3}$. Opazuj tabelo: dušik dobi ✓, pri vodiku pa je zdaj levo 2, desno 6. Nato poišči koeficient pred $\mathrm{H_2}$, pri katerem dobita ✓ oba elementa.« -/
theorem amonijak (b : ℕ) : atomi [(1, N2), (1, H2)] .N = atomi [(2, NH3)] .N ∧ atomi [(1, N2), (1, H2)] .H = 2 ∧
    atomi [(2, NH3)] .H = 6 ∧ (Urejena [(1, N2), (b, H2)] [(2, NH3)] ↔ b = 3) := by
  refine ⟨rfl, rfl, rfl, fun h => ?_, ?_⟩
  · have := h .H
    simp [atomi, H2, N2, NH3] at this; omega
  · rintro rfl e; cases e <;> rfl

/-- Obrazec `N = k · i` in pogoj urejenosti za vsak element.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#primer1-obrazec
besedilo: »$N = k \cdot i$; za vsak element: atomi levo $=$ atomi desno« -/
theorem primer1_obrazec (k : ℕ) (f : Snov) (e : El) (L D : List (ℕ × Snov)) :
    atomi [(k, f)] e = k * f e ∧ (Urejena L D ↔ ∀ e, atomi L e = atomi D e) := ⟨clen k f e, Iff.rfl⟩

/-- Primer 1: levo Cu 1, O 2, desno Cu 1, O 1: kisik se ne ujema.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#primer1-stetje
besedilo: »Štejemo: levo Cu 1, O 2; desno Cu 1, O 1. Kisik se ne ujema.« -/
theorem primer1_stetje : atomi [(1, Cu), (1, O2)] .Cu = 1 ∧ atomi [(1, Cu), (1, O2)] .O = 2 ∧ atomi [(1, CuO)] .Cu = 1 ∧
    atomi [(1, CuO)] .O = 1 ∧ ¬ Urejena [(1, Cu), (1, O2)] [(1, CuO)] :=
  ⟨rfl, rfl, rfl, rfl, fun h => absurd (h .O) (by decide)⟩

/-- Primer 1: v 2 CuO sta 2 · 1 = 2 atoma Cu in 2 · 1 = 2 atoma O; kisik se zdaj ujema.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#primer1-kisik
besedilo: »Kisika je desno premalo, zato pred $\mathrm{CuO}$ damo 2: $\mathrm{Cu + O_2 \rightarrow 2\,CuO}$. Desno sta zdaj $2 \cdot 1 = 2$ atoma Cu in $2 \cdot 1 = 2$ atoma O.« -/
theorem primer1_kisik (c : ℕ) : (atomi [(1, Cu), (1, O2)] .O = atomi [(c, CuO)] .O ↔ c = 2) ∧
    atomi [(2, CuO)] .Cu = 2 * 1 ∧ atomi [(2, CuO)] .O = 2 * 1 ∧ 2 * 1 = 2 := by
  refine ⟨?_, rfl, rfl, rfl⟩
  simp [atomi, Cu, O2, CuO]; omega

/-- Primer 1: bakra je levo 1 proti 2; ujema se natanko s koeficientom 2 pred Cu.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#primer1-baker
besedilo: »Bakra je zdaj levo premalo (1 proti 2), zato pred Cu damo 2.« -/
theorem primer1_baker (a : ℕ) : atomi [(1, Cu), (1, O2)] .Cu = 1 ∧ atomi [(2, CuO)] .Cu = 2 ∧
    (Urejena [(a, Cu), (1, O2)] [(2, CuO)] ↔ a = 2) := by
  refine ⟨rfl, rfl, fun h => ?_, ?_⟩
  · have := h .Cu
    simp [atomi, Cu, O2, CuO] at this; omega
  · rintro rfl e; cases e <;> rfl

/-- Primer 1, preverjanje: Cu 2 = 2, O 2 = 2.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#primer1-preverjanje
besedilo: »Preverimo: Cu 2 = 2, O 2 = 2. ✓« -/
theorem primer1_preverjanje : (atomi [(2, Cu), (1, O2)] .Cu = 2 ∧ atomi [(2, CuO)] .Cu = 2) ∧
    atomi [(2, Cu), (1, O2)] .O = 2 ∧ atomi [(2, CuO)] .O = 2 := ⟨⟨rfl, rfl⟩, rfl, rfl⟩

/-- Primer 1: urejena enačba z najmanjšimi celimi koeficienti.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#primer1
besedilo: »$$\mathrm{2\,Cu + O_2 \rightarrow 2\,CuO}$$« -/
theorem primer1 : Urejena [(2, Cu), (1, O2)] [(2, CuO)] ∧
    ∀ a b c : ℕ, Urejena [(a, Cu), (b, O2)] [(c, CuO)] ↔
      ∃ k : ℕ, a = 2 * k ∧ b = 1 * k ∧ c = 2 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c => ⟨fun h => ?_, ?_⟩⟩
  · have hCu := h .Cu
    have hO := h .O
    simp [atomi, Cu, O2, CuO] at hCu hO
    exact ⟨c / 2, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl⟩ e
    cases e <;> simp [atomi, Cu, O2, CuO] <;> ring

/-- Primer 2: kisik je na desni v dveh formulah, zato se števila seštejejo; v vsakem členu `N = k · i`.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#primer2-obrazec
besedilo: »$N = k \cdot i$; element, ki je v več formulah (tu kisik)« -/
theorem primer2_obrazec (c d : ℕ) : atomi [(c, CO2), (d, H2O)] .O = c * 2 + d * 1 ∧ atomi [(c, CO2), (d, H2O)] .C = c * 1 ∧
    atomi [(c, CO2), (d, H2O)] .H = d * 2 := by simp [atomi, CO2, H2O]

/-- Primer 2: 4 atomi H levo zahtevajo koeficient 2 pred vodo.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#primer2-vodik
besedilo: »Vodik: levo 4, desno 2. Pred vodo damo 2, da so desno $2 \cdot 2 = 4$ atomi H: $\mathrm{CH_4 + O_2 \rightarrow CO_2 + 2\,H_2O}$.« -/
theorem primer2_vodik (d : ℕ) : atomi [(1, CH4), (1, O2)] .H = 4 ∧ atomi [(1, CO2), (1, H2O)] .H = 2 ∧
    (atomi [(1, CH4), (1, O2)] .H = atomi [(1, CO2), (d, H2O)] .H ↔ d = 2) ∧ 2 * 2 = 4 := by
  refine ⟨rfl, rfl, ?_, rfl⟩
  simp [atomi, CH4, O2, CO2, H2O]; omega

/-- Primer 2: kisika je desno 2 + 2 · 1 = 4, levo 2; pred O₂ mora stati 2.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#primer2-kisik
besedilo: »Kisik nazadnje, ker je v dveh produktih: desno $2 + 2 \cdot 1 = 4$, levo 2. Pred kisik damo 2, da je levo $2 \cdot 2 = 4$.« -/
theorem primer2_kisik (b : ℕ) : atomi [(1, CO2), (2, H2O)] .O = 2 + 2 * 1 ∧ 2 + 2 * 1 = 4 ∧ atomi [(1, CH4), (1, O2)] .O = 2 ∧
    (Urejena [(1, CH4), (b, O2)] [(1, CO2), (2, H2O)] ↔ b = 2) ∧ 2 * 2 = 4 := by
  refine ⟨rfl, rfl, rfl, ⟨fun h => ?_, ?_⟩, rfl⟩
  · have := h .O
    simp [atomi, CH4, O2, CO2, H2O] at this; omega
  · rintro rfl e; cases e <;> rfl

/-- Primer 2, preverjanje: C 1 = 1, H 4 = 4, O 4 = 4.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#primer2-preverjanje
besedilo: »Preverimo: C 1 = 1, H 4 = 4, O 4 = 4. ✓« -/
theorem primer2_preverjanje : (atomi [(1, CH4), (2, O2)] .C = 1 ∧ atomi [(1, CO2), (2, H2O)] .C = 1) ∧
    (atomi [(1, CH4), (2, O2)] .H = 4 ∧ atomi [(1, CO2), (2, H2O)] .H = 4) ∧
    atomi [(1, CH4), (2, O2)] .O = 4 ∧ atomi [(1, CO2), (2, H2O)] .O = 4 := ⟨⟨rfl, rfl⟩, ⟨rfl, rfl⟩, rfl, rfl⟩

/-- Primer 2: gorenje metana z najmanjšimi celimi koeficienti.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#primer2
besedilo: »$$\mathrm{CH_4 + 2\,O_2 \rightarrow CO_2 + 2\,H_2O}$$« -/
theorem primer2 : Urejena [(1, CH4), (2, O2)] [(1, CO2), (2, H2O)] ∧
    ∀ a b c d : ℕ, Urejena [(a, CH4), (b, O2)] [(c, CO2), (d, H2O)] ↔
      ∃ k : ℕ, a = 1 * k ∧ b = 2 * k ∧ c = 1 * k ∧ d = 2 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c d => ⟨fun h => ?_, ?_⟩⟩
  · have hC := h .C
    have hH := h .H
    have hO := h .O
    simp [atomi, CH4, O2, CO2, H2O] at hC hH hO
    exact ⟨d / 2, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl, rfl⟩ e
    cases e <;> simp [atomi, CH4, O2, CO2, H2O] <;> ring

/-- Primer 3, pravilo: pri indeksih 2 in 3 je najmanjši skupni večkratnik 6.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#primer3-pravilo
besedilo: »$N = k \cdot i$; pri indeksih 2 in 3 poiščemo najmanjši skupni večkratnik« -/
theorem primer3_pravilo (k : ℕ) (f : Snov) (e : El) : atomi [(k, f)] e = k * f e ∧ Nat.lcm 2 3 = 6 := ⟨clen k f e, by decide⟩

/-- Primer 3: naboja 3 in 2 dasta indeksa 2 (Fe) in 3 (O): vsota nabojev je 0, indeksov 2 in 3 ne moremo skrajšati.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#primer3-formula
besedilo: »Pri oksidu po križnem pravilu naboj železa (3) postane indeks kisika, naboj kisika (2) indeks železa: $\mathrm{Fe_2O_3}$. Indeksov $2$ in $3$ ne moremo skrajšati (pri $\mathrm{Mg_2O_2}$ bi skrajšali v $\mathrm{MgO}$)« -/
theorem primer3_formula : (Fe2O3 .Fe * 3 + Fe2O3 .O * (-2) : ℤ) = 0 ∧ Fe2O3 .Fe = 2 ∧ Fe2O3 .O = 3 ∧ Nat.Coprime 2 3 ∧
    Nat.gcd 2 2 = 2 ∧ 2 / 2 = 1 := ⟨rfl, rfl, rfl, by decide, by decide, rfl⟩

/-- Primer 3: enačba s samimi enicami ni urejena.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#primer3-neurejena
besedilo: »Neurejena enačba: $\mathrm{Fe + O_2 \rightarrow Fe_2O_3}$.« -/
theorem primer3_neurejena : ¬ Urejena [(1, Fe), (1, O2)] [(1, Fe2O3)] := fun h => absurd (h .O) (by decide)

/-- Primer 3: kisika je levo 2, desno 3; najmanjši skupni večkratnik 6 dobimo s 3 O₂ in 2 Fe₂O₃.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#primer3-kisik
besedilo: »Kisik: levo 2, desno 3. Najmanjši skupni večkratnik 2 in 3 je 6, zato $3\,\mathrm{O_2}$ ($3 \cdot 2 = 6$) in $2\,\mathrm{Fe_2O_3}$ ($2 \cdot 3 = 6$): $\mathrm{Fe + 3\,O_2 \rightarrow 2\,Fe_2O_3}$.« -/
theorem primer3_kisik (b c : ℕ) : atomi [(1, O2)] .O = 2 ∧ atomi [(1, Fe2O3)] .O = 3 ∧ Nat.lcm 2 3 = 6 ∧
    (atomi [(b, O2)] .O = 6 ↔ b = 3) ∧ (atomi [(c, Fe2O3)] .O = 6 ↔ c = 2) ∧ 3 * 2 = 6 ∧ 2 * 3 = 6 := by
  refine ⟨rfl, rfl, by decide, ?_, ?_, rfl, rfl⟩ <;> simp [atomi, O2, Fe2O3] <;> omega

/-- Primer 3: desno so 2 · 2 = 4 atomi Fe, zato 4 pred Fe; koeficienti 4, 3, 2 so najmanjši celi.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#primer3
besedilo: »Desno so $2 \cdot 2 = 4$ atomi Fe, zato pred Fe damo 4: $\mathrm{4\,Fe + 3\,O_2 \rightarrow 2\,Fe_2O_3}$. Preverimo: Fe 4 = 4, O 6 = 6.« -/
theorem primer3 : atomi [(2, Fe2O3)] .Fe = 2 * 2 ∧ 2 * 2 = 4 ∧ Urejena [(4, Fe), (3, O2)] [(2, Fe2O3)] ∧
    (atomi [(4, Fe), (3, O2)] .Fe = 4 ∧ atomi [(4, Fe), (3, O2)] .O = 6 ∧ atomi [(2, Fe2O3)] .O = 6) ∧
    ∀ a b c : ℕ, Urejena [(a, Fe), (b, O2)] [(c, Fe2O3)] ↔ ∃ k, a = 4 * k ∧ b = 3 * k ∧ c = 2 * k := by
  refine ⟨rfl, rfl, by intro e; cases e <;> rfl, ⟨rfl, rfl, rfl⟩, fun a b c => ⟨fun h => ?_, ?_⟩⟩
  · have h1 := h .Fe
    have h2 := h .O
    simp [atomi, Fe, O2, Fe2O3] at h1 h2
    exact ⟨c / 2, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl⟩ e
    cases e <;> simp [atomi, Fe, O2, Fe2O3] <;> ring

/-- Napaka »spreminjanje indeksov«: s H₂O₂ se atomi ujemajo, a to je druga formula kot H₂O.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#napaka-indeksi
besedilo: »Atomi se res ujemajo, a $\mathrm{H_2O_2}$ je vodikov peroksid, ne voda: indeks določa snov.« -/
theorem napaka_indeksi : Urejena [(1, H2), (1, O2)] [(1, H2O2)] ∧ H2O2 ≠ H2O := peroksid

/-- Napaka »koeficient samo za prvi element«: v 3 CO₂ so 3 atomi C in 6 atomov O (ne 2).
trditev: KEM-OS-8/urejanje-kemijskih-enacb#napaka-prvi
besedilo: »Koeficient velja za celo formulo. Popravek: za vsak element računaj $N = k \cdot i$; v $3\,\mathrm{CO_2}$ je 6 atomov O.« -/
theorem napaka_prvi (k : ℕ) (f : Snov) (e : El) : atomi [(k, f)] e = k * f e ∧ atomi [(3, CO2)] .C = 3 ∧ atomi [(3, CO2)] .O = 6 ∧
    atomi [(3, CO2)] .O ≠ 2 := ⟨clen k f e, rfl, rfl, by decide⟩

/-- Napaka »pozabljeno štetje«: 2 pred H₂O uredi kisik, a pokvari vodik.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#napaka-stetje
besedilo: »pri vodi koeficient 2 pred $\mathrm{H_2O}$ uredi kisik, a pokvari vodik.« -/
theorem napaka_stetje : atomi [(1, H2), (1, O2)] .O = atomi [(2, H2O)] .O ∧ atomi [(1, H2), (1, O2)] .H = atomi [(1, H2O)] .H ∧
    atomi [(1, H2), (1, O2)] .H ≠ atomi [(2, H2O)] .H := ⟨rfl, rfl, by decide⟩

/-- Napaka »prevelike številke«: 4, 2, 4 je urejeno, skupni delitelj je 2; po deljenju ostane 2, 1, 2 brez skupnega delitelja.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#napaka-velike
besedilo: »**Prevelike številke.** $\mathrm{4\,H_2 + 2\,O_2 \rightarrow 4\,H_2O}$ je urejena, a vse koeficiente lahko deliš z 2. Popravek: na koncu preveri, ali imajo vsi koeficienti skupni delitelj, in deli z njim.« -/
theorem napaka_velike : Urejena [(4, H2), (2, O2)] [(4, H2O)] ∧ Nat.gcd 4 (Nat.gcd 2 4) = 2 ∧
    Urejena [(4 / 2, H2), (2 / 2, O2)] [(4 / 2, H2O)] ∧ Nat.gcd 2 (Nat.gcd 1 2) = 1 :=
  ⟨by intro e; cases e <;> rfl, by decide, by intro e; cases e <;> rfl, by decide⟩

/-- Povzetek: število atomov v členu je koeficient krat indeks.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#povzetek-clen
besedilo: »Število atomov elementa v členu: $N = k \cdot i$ (koeficient krat indeks).« -/
theorem povzetek_clen (k : ℕ) (f : Snov) (e : El) : atomi [(k, f)] e = k * f e := clen k f e

/-- Recept: za `n` sendvičev po 2 kosa kruha in 1 rezino potrebuješ `2n` in `n`; pri n = 3 je to 6 in 3.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#recept
besedilo: »Za 3 sendviče potrebuješ 6 kosov kruha in 3 rezine sira: vse količine pomnožiš s 3.« -/
theorem recept (n kruh sir : ℕ) (h1 : kruh = n * 2) (h2 : sir = n * 1) (hn : n = 3) : kruh = 6 ∧ sir = 3 := by omega

example := recept 3 6 3 rfl rfl rfl

/-- Za 2 molekuli vode sta potrebni natanko 2 molekuli vodika in 1 kisika.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#dve-vodi
besedilo: »za 2 molekuli vode potrebuješ 2 molekuli vodika in 1 molekulo kisika.« -/
theorem dve_vodi (a b : ℕ) : Urejena [(a, H2), (b, O2)] [(2, H2O)] ↔ a = 2 ∧ b = 1 := by
  constructor
  · intro h
    have h1 := h .H
    have h2 := h .O
    simp [atomi, H2, O2, H2O] at h1 h2; omega
  · rintro ⟨rfl, rfl⟩ e; cases e <;> rfl

/-- Gorenje propana: urejena enačba z najmanjšimi celimi koeficienti.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#propan
besedilo: »$$\mathrm{C_3H_8 + 5\,O_2 \rightarrow 3\,CO_2 + 4\,H_2O}$$« -/
theorem propan : Urejena [(1, C3H8), (5, O2)] [(3, CO2), (4, H2O)] ∧
    ∀ a b c d : ℕ, Urejena [(a, C3H8), (b, O2)] [(c, CO2), (d, H2O)] ↔
      ∃ k : ℕ, a = 1 * k ∧ b = 5 * k ∧ c = 3 * k ∧ d = 4 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c d => ⟨fun h => ?_, ?_⟩⟩
  · have hC := h .C
    have hH := h .H
    have hO := h .O
    simp [atomi, C3H8, O2, CO2, H2O] at hC hH hO
    exact ⟨d / 4, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl, rfl⟩ e
    cases e <;> simp [atomi, C3H8, O2, CO2, H2O] <;> ring

/-- Ena molekula propana potrebuje natanko 5 molekul kisika.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#propan-kisik
besedilo: »Vsaka molekula propana potrebuje 5 molekul kisika.« -/
theorem propan_kisik (b c d : ℕ) (h : Urejena [(1, C3H8), (b, O2)] [(c, CO2), (d, H2O)]) : b = 5 := by
  obtain ⟨k, h1, h2, -, -⟩ := (propan.2 1 b c d).1 h; omega

example := propan_kisik 5 3 4 propan.1

/-- Formuli H₂O₂ in H₂O se razlikujeta natanko pri enem indeksu (kisik).
trditev: KEM-OS-8/urejanje-kemijskih-enacb#en-indeks
besedilo: »Voda ($\mathrm{H_2O}$) se od njega v formuli razlikuje le po enem indeksu.« -/
theorem en_indeks (e : El) : H2O2 e ≠ H2O e ↔ e = .O := by
  cases e <;> simp [H2O2, H2O]

/-- Kviz 1, napačni odgovor 2: to je indeks; molekule so tri.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#kviz1-indeks
besedilo: »To je le indeks. Koeficient 3 pove, da so molekule tri.« -/
theorem kviz1_indeks : CO2 .O = 2 ∧ atomi [(3, CO2)] .O = CO2 .O + CO2 .O + CO2 .O ∧ atomi [(3, CO2)] .O ≠ 2 :=
  ⟨rfl, rfl, by decide⟩

/-- Kviz 1, napačni odgovor 5: seštevek 3 + 2 namesto zmnožka 3 · 2.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#kviz1-vsota
besedilo: »Koeficienta in indeksa ne seštevamo, ampak množimo.« -/
theorem kviz1_vsota : 3 + CO2 .O = 5 ∧ atomi [(3, CO2)] .O = 3 * CO2 .O ∧ atomi [(3, CO2)] .O ≠ 5 := ⟨rfl, rfl, by decide⟩

/-- Kviz 1: 3 · 2 = 6 atomov kisika.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#kviz1
besedilo: »$N = k \cdot i = 3 \cdot 2 = 6$ atomov kisika.« -/
theorem kviz1 : atomi [(3, CO2)] .O = 3 * 2 ∧ 3 * 2 = 6 := ⟨rfl, rfl⟩

/-- Kviz 2: enačba vode je urejena, H 4 = 4, O 2 = 2.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#kviz2-voda
besedilo: »Ta je urejena: H 4 = 4, O 2 = 2.« -/
theorem kviz2_voda : Urejena [(2, H2), (1, O2)] [(2, H2O)] ∧ atomi [(2, H2), (1, O2)] .H = 4 ∧ atomi [(2, H2), (1, O2)] .O = 2 :=
  ⟨vse_se_ujemajo, rfl, rfl⟩

/-- Kviz 2: enačba amonijaka je urejena, N 2 = 2, H 6 = 6.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#kviz2-amonijak
besedilo: »Ta je urejena: N 2 = 2, H 6 = 6.« -/
theorem kviz2_amonijak : Urejena [(1, N2), (3, H2)] [(2, NH3)] ∧ atomi [(2, NH3)] .N = 2 ∧ atomi [(2, NH3)] .H = 6 :=
  ⟨by intro e; cases e <;> rfl, rfl, rfl⟩

/-- Kviz 2: enačba magnezija je urejena, Mg 2 = 2, O 2 = 2.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#kviz2-magnezij
besedilo: »Ta je urejena: Mg 2 = 2, O 2 = 2.« -/
theorem kviz2_magnezij : Urejena [(2, Mg), (1, O2)] [(2, MgO)] ∧ atomi [(2, MgO)] .Mg = 2 ∧ atomi [(2, MgO)] .O = 2 :=
  ⟨by intro e; cases e <;> rfl, rfl, rfl⟩

/-- Kviz 2: pri metanu sta levo 2 atoma O, desno 4; enačba postane urejena natanko s koeficientom 2 pred O₂.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#kviz2
besedilo: »Pri metanu sta levo 2 atoma O, desno $2 + 2 \cdot 1 = 4$. Pred $\mathrm{O_2}$ manjka koeficient 2.« -/
theorem kviz2 (b : ℕ) : atomi [(1, CH4), (1, O2)] .O = 2 ∧ atomi [(1, CO2), (2, H2O)] .O = 2 + 2 * 1 ∧ 2 + 2 * 1 = 4 ∧
    ¬ Urejena [(1, CH4), (1, O2)] [(1, CO2), (2, H2O)] ∧ (Urejena [(1, CH4), (b, O2)] [(1, CO2), (2, H2O)] ↔ b = 2) :=
  ⟨rfl, rfl, rfl, fun h => absurd (h .O) (by decide), (primer2_kisik b).2.2.2.1⟩

/-- Kviz 3: s H₂O₂ se atomi ujemajo, a formula ni formula vode.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#kviz3-peroksid
besedilo: »Atomi se res ujemajo, a $\mathrm{H_2O_2}$ ni voda. Indeks določa snov.« -/
theorem kviz3_peroksid : Urejena [(1, H2), (1, O2)] [(1, H2O2)] ∧ H2O2 ≠ H2O := peroksid

/-- Kviz 3: s koeficienti 2, 1, 2 je enačba vode urejena, brez spreminjanja indeksov.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#kviz3
besedilo: »Enačbo uredimo s koeficienti: $\mathrm{2\,H_2 + O_2 \rightarrow 2\,H_2O}$« -/
theorem kviz3 : Urejena [(2, H2), (1, O2)] [(2, H2O)] ∧ ¬ Urejena [(1, H2), (1, O2)] [(1, H2O)] :=
  ⟨vse_se_ujemajo, manjka_kisik.2.2⟩

/-- Kviz 4: korak 1 je pravilen: 3 O₂ in 2 Fe₂O₃ imajo po 6 atomov O.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#kviz4-korak1
besedilo: »Korak 1 je pravilen: $3 \cdot 2 = 6$ in $2 \cdot 3 = 6$ atomov O.« -/
theorem kviz4_korak1 : atomi [(3, O2)] .O = 3 * 2 ∧ atomi [(2, Fe2O3)] .O = 2 * 3 ∧ 3 * 2 = 6 ∧ 2 * 3 = 6 := ⟨rfl, rfl, rfl, rfl⟩

/-- Kviz 4: z 2 pred Fe je levo 2, desno 4 atomi Fe: ni urejena.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#kviz4-neurejena
besedilo: »Desno so $2 \cdot 2 = 4$ atomi Fe, levo le 2. Enačba ni urejena.« -/
theorem kviz4_neurejena : atomi [(2, Fe2O3)] .Fe = 2 * 2 ∧ 2 * 2 = 4 ∧ atomi [(2, Fe), (3, O2)] .Fe = 2 ∧
    ¬ Urejena [(2, Fe), (3, O2)] [(2, Fe2O3)] := ⟨rfl, rfl, rfl, fun h => absurd (h .Fe) (by decide)⟩

/-- Kviz 4: v 2 Fe₂O₃ so 4 atomi Fe, zato pred Fe natanko 4.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#kviz4
besedilo: »V $2\,\mathrm{Fe_2O_3}$ so $2 \cdot 2 = 4$ atomi Fe, zato pred Fe damo 4: $\mathrm{4\,Fe + 3\,O_2 \rightarrow 2\,Fe_2O_3}$.« -/
theorem kviz4 (a : ℕ) : atomi [(2, Fe2O3)] .Fe = 2 * 2 ∧ 2 * 2 = 4 ∧ (Urejena [(a, Fe), (3, O2)] [(2, Fe2O3)] ↔ a = 4) := by
  refine ⟨rfl, rfl, fun h => ?_, ?_⟩
  · have := h .Fe
    simp [atomi, Fe, O2, Fe2O3] at this; omega
  · rintro rfl e; cases e <;> rfl

/-- Kviz 5: zapis z MgO₂ se po atomih ujema, a formula ni MgO; pri Mg²⁺ in O²⁻ je vsota nabojev 0 v MgO, v MgO₂ pa ne.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#kviz5-indeks
besedilo: »Tu je spremenjen indeks v formuli oksida. Magnezijev oksid je $\mathrm{MgO}$ ($\mathrm{Mg^{2+}}$ in $\mathrm{O^{2-}}$).« -/
theorem kviz5_indeks : Urejena [(1, Mg), (1, O2)] [(1, MgO2)] ∧ MgO2 ≠ MgO ∧ (MgO .Mg * 2 + MgO .O * (-2) : ℤ) = 0 ∧
    (MgO2 .Mg * 2 + MgO2 .O * (-2) : ℤ) ≠ 0 :=
  ⟨by intro e; cases e <;> rfl, fun h => absurd (congrFun h .O) (by decide), rfl, by decide⟩

/-- Kviz 5: 4, 2, 4 je urejeno, a vsi koeficienti so deljivi z 2.
trditev: KEM-OS-8/urejanje-kemijskih-enacb#kviz5-dvakrat
besedilo: »Atomi se ujemajo, a koeficiente lahko deliš z 2. Uporabimo najmanjše cele koeficiente.« -/
theorem kviz5_dvakrat : Urejena [(4, Mg), (2, O2)] [(4, MgO)] ∧ 2 ∣ 4 ∧ 2 ∣ 2 ∧ Urejena [(4 / 2, Mg), (2 / 2, O2)] [(4 / 2, MgO)] :=
  ⟨by intro e; cases e <;> rfl, by decide, by decide, by intro e; cases e <;> rfl⟩

/-- Kviz 5: 2 Mg + O₂ → 2 MgO je urejena z najmanjšimi celimi koeficienti (Mg 2 = 2, O 2 = 2).
trditev: KEM-OS-8/urejanje-kemijskih-enacb#kviz5
besedilo: »Formule ostanejo pravilne ($\mathrm{O_2}$, $\mathrm{MgO}$), uredimo s koeficienti: Mg 2 = 2, O 2 = 2.« -/
theorem kviz5 : Urejena [(2, Mg), (1, O2)] [(2, MgO)] ∧
    ∀ a b c : ℕ, Urejena [(a, Mg), (b, O2)] [(c, MgO)] ↔
      ∃ k : ℕ, a = 2 * k ∧ b = 1 * k ∧ c = 2 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c => ⟨fun h => ?_, ?_⟩⟩
  · have hMg := h .Mg
    have hO := h .O
    simp [atomi, Mg, O2, MgO] at hMg hO
    exact ⟨c / 2, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl⟩ e
    cases e <;> simp [atomi, Mg, O2, MgO] <;> ring

end Evklid.Lekcije.KEM_OS_8.UrejanjeKemijskihEnacb
