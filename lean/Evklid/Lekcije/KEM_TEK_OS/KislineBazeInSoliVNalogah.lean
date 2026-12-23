/-
vir: content/lessons/KEM-TEK-OS/kisline-baze-in-soli-v-nalogah.md
sha256: 95fad9c5712e84437ffb5d8827f722447b81dc3f21413cba715bb6592e9ef035
Model: formula snovi je preslikava elementov v število atomov; `Urejena L D` pomeni enako število atomov vsakega elementa na obeh
straneh. Molska masa (g/mol) je vsota zaokroženih relativnih atomskih mas (H 1, C 12, O 16, Na 23, S 32, Cl 35,5 …; dobimo natanko molske
mase iz lekcije). Množine (mol) in mase (g) so realna števila; `Ohranitev` je predpostavka, da porabljene in nastale množine
vsebujejo enako atomov vsakega elementa. Sol iz kationa z nabojem `p` in aniona z nabojem `-q` je najmanjše razmerje z vsoto
nabojev 0. Kapljanje: v raztopini je `h` mol H⁺, dodamo `x` mol OH⁻; ker se vežeta 1 : 1, je raztopina bazična natanko pri `h < x`, in
takrat (podatek lekcije) je fenolftalein rožnat.
Ni v Leanu: pH snovi, barve indikatorjev, da reakcije potečejo in da nastane plin (izkustvo), imena soli, zgodba o bazenu, analogija s
plesom, vsakdanji zgledi, vrstni red poskusa.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_TEK_OS.KislineBazeInSoliVNalogah

/-- Kemijski elementi, ki nastopajo v lekciji. -/
inductive El
  | H | C | N | O | Na | Mg | P | S | Cl | K | Ca

/-- Formula snovi: koliko atomov vsakega elementa je v enem delcu (molekuli ali formulski enoti). -/
abbrev Snov := El → ℕ

/-- Vsi elementi lekcije. -/
def vsi : List El := [.H, .C, .N, .O, .Na, .Mg, .P, .S, .Cl, .K, .Ca]

/-- Relativne atomske mase, zaokrožene kot v lekciji. -/
noncomputable def Ar : El → ℝ
  | .H => 1
  | .C => 12
  | .N => 14
  | .O => 16
  | .Na => 23
  | .Mg => 24
  | .P => 31
  | .S => 32
  | .Cl => 35.5
  | .K => 39
  | .Ca => 40

/-- Molska masa (g/mol): vsota relativnih atomskih mas vseh atomov v formuli. -/
noncomputable def M (f : Snov) : ℝ := (vsi.map fun e => Ar e * f e).sum

/-- Število atomov elementa `e` na eni strani enačbe s koeficienti. -/
def atomi (s : List (ℕ × Snov)) (e : El) : ℕ := (s.map fun p => p.1 * p.2 e).sum

/-- Enačba je urejena: vsak element ima na obeh straneh enako število atomov. -/
def Urejena (L D : List (ℕ × Snov)) : Prop := ∀ e, atomi L e = atomi D e

/-- Množina (mol) atomov elementa `e` v danih množinah snovi. -/
def molAtomov (s : List (ℝ × Snov)) (e : El) : ℝ := (s.map fun p => p.1 * (p.2 e : ℝ)).sum

/-- Porabljene množine `L` in nastale množine `D` ohranijo atome vsakega elementa. -/
def Ohranitev (L D : List (ℝ × Snov)) : Prop := ∀ e, molAtomov L e = molAtomov D e

/-- Klorovodikova kislina HCl. -/
def HCl : Snov | .H => 1 | .Cl => 1 | _ => 0
/-- Žveplova kislina H₂SO₄. -/
def H2SO4 : Snov | .H => 2 | .S => 1 | .O => 4 | _ => 0
/-- Dušikova(V) kislina HNO₃. -/
def HNO3 : Snov | .H => 1 | .N => 1 | .O => 3 | _ => 0
/-- Fosforjeva kislina H₃PO₄. -/
def H3PO4 : Snov | .H => 3 | .P => 1 | .O => 4 | _ => 0
/-- Natrijev hidroksid NaOH. -/
def NaOH : Snov | .Na => 1 | .O => 1 | .H => 1 | _ => 0
/-- Kalijev hidroksid KOH. -/
def KOH : Snov | .K => 1 | .O => 1 | .H => 1 | _ => 0
/-- Kalcijev hidroksid Ca(OH)₂. -/
def CaOH2 : Snov | .Ca => 1 | .O => 2 | .H => 2 | _ => 0
/-- Magnezijev hidroksid Mg(OH)₂. -/
def MgOH2 : Snov | .Mg => 1 | .O => 2 | .H => 2 | _ => 0
/-- Natrijev klorid NaCl. -/
def NaCl : Snov | .Na => 1 | .Cl => 1 | _ => 0
/-- Kalijev sulfat K₂SO₄. -/
def K2SO4 : Snov | .K => 2 | .S => 1 | .O => 4 | _ => 0
/-- Natrijev sulfat Na₂SO₄. -/
def Na2SO4 : Snov | .Na => 2 | .S => 1 | .O => 4 | _ => 0
/-- Kalcijev nitrat Ca(NO₃)₂. -/
def CaNO32 : Snov | .Ca => 1 | .N => 2 | .O => 6 | _ => 0
/-- Napačna formula CaNO₃ iz kviza. -/
def CaNO3 : Snov | .Ca => 1 | .N => 1 | .O => 3 | _ => 0
/-- Natrijev fosfat Na₃PO₄. -/
def Na3PO4 : Snov | .Na => 3 | .P => 1 | .O => 4 | _ => 0
/-- Magnezijev klorid MgCl₂. -/
def MgCl2 : Snov | .Mg => 1 | .Cl => 2 | _ => 0
/-- Kalcijev klorid CaCl₂. -/
def CaCl2 : Snov | .Ca => 1 | .Cl => 2 | _ => 0
/-- Kalcijev karbonat CaCO₃. -/
def CaCO3 : Snov | .Ca => 1 | .C => 1 | .O => 3 | _ => 0
/-- Soda bikarbona NaHCO₃. -/
def NaHCO3 : Snov | .Na => 1 | .H => 1 | .C => 1 | .O => 3 | _ => 0
/-- Voda H₂O. -/
def H2O : Snov | .H => 2 | .O => 1 | _ => 0
/-- Ogljikov dioksid CO₂. -/
def CO2 : Snov | .C => 1 | .O => 2 | _ => 0
/-- Magnezij Mg. -/
def Mg : Snov | .Mg => 1 | _ => 0
/-- Vodik H₂. -/
def H2 : Snov | .H => 2 | _ => 0
/-- Vodikov ion (atom H, naboj +1). -/
def Hplus : Snov | .H => 1 | _ => 0
/-- Hidroksidni ion (atoma O in H, naboj -1). -/
def OHminus : Snov | .O => 1 | .H => 1 | _ => 0

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mHCl : M HCl = 36.5 := by norm_num [M, vsi, Ar, HCl]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mNaOH : M NaOH = 40 := by norm_num [M, vsi, Ar, NaOH]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mNaCl : M NaCl = 58.5 := by norm_num [M, vsi, Ar, NaCl]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mH2SO4 : M H2SO4 = 98 := by norm_num [M, vsi, Ar, H2SO4]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mNaHCO3 : M NaHCO3 = 84 := by norm_num [M, vsi, Ar, NaHCO3]

/-- Ohranitev atomov (Cl, Na, H, O) kot sistem linearnih enačb za množine.
pomozno -/
theorem oh_nacl (a b c d : ℝ) :
    Ohranitev [(a, HCl), (b, NaOH)] [(c, NaCl), (d, H2O)] ↔ a = c ∧ b = c ∧ a + b = 2 * d ∧ b = d := by
  constructor
  · intro h
    have hCl := h .Cl
    have hNa := h .Na
    have hH := h .H
    have hO := h .O
    simp [molAtomov, HCl, NaOH, NaCl, H2O] at hCl hNa hH hO
    refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨h1, h2, h3, h4⟩ e
    cases e <;> simp [molAtomov, HCl, NaOH, NaCl, H2O] <;> linarith

/-- Ohranitev atomov (Na, S, C, H, O) kot sistem linearnih enačb za množine.
pomozno -/
theorem oh_soda (a b c d f : ℝ) :
    Ohranitev [(a, NaHCO3), (b, H2SO4)] [(c, Na2SO4), (d, H2O), (f, CO2)] ↔ a = 2 * c ∧ b = c ∧ a = f ∧ a + 2 * b = 2 * d ∧ 3 * a + 4 * b = 4 * c + d + 2 * f := by
  constructor
  · intro h
    have hNa := h .Na
    have hS := h .S
    have hC := h .C
    have hH := h .H
    have hO := h .O
    simp [molAtomov, NaHCO3, H2SO4, Na2SO4, H2O, CO2] at hNa hS hC hH hO
    refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨h1, h2, h3, h4, h5⟩ e
    cases e <;> simp [molAtomov, NaHCO3, H2SO4, Na2SO4, H2O, CO2] <;> linarith

/-- Ohranitev atomov (S, Na, H, O) kot sistem linearnih enačb za množine.
pomozno -/
theorem oh_sulfat (a b c d : ℝ) :
    Ohranitev [(a, H2SO4), (b, NaOH)] [(c, Na2SO4), (d, H2O)] ↔ a = c ∧ b = 2 * c ∧ 2 * a + b = 2 * d ∧ 4 * a + b = 4 * c + d := by
  constructor
  · intro h
    have hS := h .S
    have hNa := h .Na
    have hH := h .H
    have hO := h .O
    simp [molAtomov, H2SO4, NaOH, Na2SO4, H2O] at hS hNa hH hO
    refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨h1, h2, h3, h4⟩ e
    cases e <;> simp [molAtomov, H2SO4, NaOH, Na2SO4, H2O] <;> linarith

/-- Najmanjše razmerje `x` kationov z nabojem `p` in `y` anionov z nabojem `-q` z vsoto nabojev 0. -/
def Sol (p q x y : ℕ) : Prop := 0 < x ∧ 0 < y ∧ (x * p + y * (-q) : ℤ) = 0 ∧ x.Coprime y

/-- Nevtralizacija: H⁺ + OH⁻ → H₂O ohrani atome in naboj (+1 - 1 = 0).
trditev: KEM-TEK-OS/kisline-baze-in-soli-v-nalogah#nevtralizacija
besedilo: »$$\mathrm{H^+ + OH^- \rightarrow H_2O}$$« -/
theorem nevtralizacija : Urejena [(1, Hplus), (1, OHminus)] [(1, H2O)] ∧ (1 : ℤ) + (-1) = 0 :=
  ⟨by intro e; cases e <;> rfl, by norm_num⟩

/-- Tabela soli: v vsaki je vsota nabojev 0 v najmanjšem razmerju (Na⁺Cl⁻, K₂SO₄, Ca(NO₃)₂, Na₃PO₄).
trditev: KEM-TEK-OS/kisline-baze-in-soli-v-nalogah#vsota-nabojev
besedilo: »Sol sestaviš kot pri formulah ionskih spojin: kation iz baze, anion iz kisline, vsota nabojev je $0$.« -/
theorem vsota_nabojev : Sol 1 1 1 1 ∧ Sol 1 2 2 1 ∧ Sol 2 1 1 2 ∧ Sol 1 3 3 1 := by unfold Sol; decide

/-- H₂SO₄ (dva H⁺) potrebuje dva KOH; to je tudi edino število `k`, pri katerem je enačba s K₂SO₄ urejena.
trditev: KEM-TEK-OS/kisline-baze-in-soli-v-nalogah#zveplova-kislina
besedilo: »Za vsak $\mathrm{H^+}$ kisline potrebuješ en $\mathrm{OH^-}$ baze. Zato $\mathrm{H_2SO_4}$ potrebuje dva $\mathrm{KOH}$:« -/
theorem zveplova_kislina (k v : ℕ) : H2SO4 .H = 2 ∧ (Urejena [(1, H2SO4), (k, KOH)] [(1, K2SO4), (v, H2O)] ↔ k = 2 ∧ v = 2) := by
  refine ⟨rfl, ⟨fun h => ?_, ?_⟩⟩
  · have h1 := h .K
    have h2 := h .H
    simp [atomi, H2SO4, KOH, K2SO4, H2O] at h1 h2
    omega
  · rintro ⟨rfl, rfl⟩ e; cases e <;> rfl

/-- Urejena enačba žveplove kisline s kalijevim hidroksidom; vse ureditve so njeni večkratniki.
trditev: KEM-TEK-OS/kisline-baze-in-soli-v-nalogah#kalijev-sulfat
besedilo: »$$\mathrm{H_2SO_4 + 2\,KOH \rightarrow K_2SO_4 + 2\,H_2O}$$« -/
theorem kalijev_sulfat : Urejena [(1, H2SO4), (2, KOH)] [(1, K2SO4), (2, H2O)] ∧
    ∀ a b c d : ℕ, Urejena [(a, H2SO4), (b, KOH)] [(c, K2SO4), (d, H2O)] ↔
      ∃ k : ℕ, a = 1 * k ∧ b = 2 * k ∧ c = 1 * k ∧ d = 2 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c d => ⟨fun h => ?_, ?_⟩⟩
  · have hH := h .H
    have hS := h .S
    have hO := h .O
    have hK := h .K
    simp [atomi, H2SO4, KOH, K2SO4, H2O] at hH hS hO hK
    exact ⟨d / 2, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl, rfl⟩ e
    cases e <;> simp [atomi, H2SO4, KOH, K2SO4, H2O] <;> ring

/-- H₃PO₄ potrebuje tri NaOH, nastanejo tri molekule vode.
trditev: KEM-TEK-OS/kisline-baze-in-soli-v-nalogah#fosforjeva-kislina
besedilo: »Tri $\mathrm{NaOH}$ in tri molekule vode. Kislina ima tri vodike, ki se oddajo kot $\mathrm{H^+}$; vsak se z enim $\mathrm{OH^-}$ poveže v molekulo vode. Isto pove formula soli $\mathrm{Na_3PO_4}$: trije $\mathrm{Na}$ pridejo iz treh $\mathrm{NaOH}$.« -/
theorem fosforjeva_kislina (k v : ℕ) : H3PO4 .H = 3 ∧ Na3PO4 .Na = 3 ∧
    (Urejena [(1, H3PO4), (k, NaOH)] [(1, Na3PO4), (v, H2O)] ↔ k = 3 ∧ v = 3) := by
  refine ⟨rfl, rfl, ⟨fun h => ?_, ?_⟩⟩
  · have h1 := h .Na
    have h2 := h .H
    simp [atomi, H3PO4, NaOH, Na3PO4, H2O] at h1 h2
    omega
  · rintro ⟨rfl, rfl⟩ e; cases e <;> rfl

/-- Enačbi magnezija in kalcijevega karbonata s klorovodikovo kislino sta urejeni.
trditev: KEM-TEK-OS/kisline-baze-in-soli-v-nalogah#kovina-in-karbonat
besedilo: »Sol nastane še na dva načina, ki ju naloge rade kombinirajo. Kovina, kot je magnezij, s kislino da sol in vodik ($\mathrm{Mg + 2\,HCl \rightarrow MgCl_2 + H_2}$). Karbonat s kislino da sol, vodo in ogljikov dioksid, ki uhaja v mehurčkih ($\mathrm{CaCO_3 + 2\,HCl \rightarrow CaCl_2 + H_2O + CO_2}$).« -/
theorem kovina_in_karbonat : Urejena [(1, Mg), (2, HCl)] [(1, MgCl2), (1, H2)] ∧
    Urejena [(1, CaCO3), (2, HCl)] [(1, CaCl2), (1, H2O), (1, CO2)] :=
  ⟨by intro e; cases e <;> rfl, by intro e; cases e <;> rfl⟩

/-- Primer 1, korak 2: Mg²⁺ potrebuje dva Cl⁻ za vsoto nabojev 0.
trditev: KEM-TEK-OS/kisline-baze-in-soli-v-nalogah#primer1-sol
besedilo: »Sol: $\mathrm{Mg^{2+}}$ potrebuje dva $\mathrm{Cl^-}$, da je vsota nabojev $0$, torej $\mathrm{MgCl_2}$.« -/
theorem primer1_sol (y : ℕ) : (1 * 2 + y * (-1) : ℤ) = 0 ↔ y = 2 := by omega

/-- Primer 1, korak 3: z dvema OH⁻ na enoto baze sta koeficienta pred HCl in H₂O enaka 2.
trditev: KEM-TEK-OS/kisline-baze-in-soli-v-nalogah#primer1-koeficienta
besedilo: »Dva $\mathrm{OH^-}$ potrebujeta dva $\mathrm{H^+}$, zato pred $\mathrm{HCl}$ in $\mathrm{H_2O}$ pišemo $2$.« -/
theorem primer1_koeficienta (k v : ℕ) : MgOH2 .O = 2 ∧ (Urejena [(1, MgOH2), (k, HCl)] [(1, MgCl2), (v, H2O)] ↔ k = 2 ∧ v = 2) := by
  refine ⟨rfl, ⟨fun h => ?_, ?_⟩⟩
  · have h1 := h .Cl
    have h2 := h .O
    simp [atomi, MgOH2, HCl, MgCl2, H2O] at h1 h2
    omega
  · rintro ⟨rfl, rfl⟩ e; cases e <;> rfl

/-- Primer 1, korak 4: urejena enačba (najmanjši celi koeficienti).
trditev: KEM-TEK-OS/kisline-baze-in-soli-v-nalogah#primer1-enacba
besedilo: »Enačba: $\mathrm{Mg(OH)_2 + 2\,HCl \rightarrow MgCl_2 + 2\,H_2O}$.« -/
theorem primer1_enacba : Urejena [(1, MgOH2), (2, HCl)] [(1, MgCl2), (2, H2O)] ∧
    ∀ a b c d : ℕ, Urejena [(a, MgOH2), (b, HCl)] [(c, MgCl2), (d, H2O)] ↔
      ∃ k : ℕ, a = 1 * k ∧ b = 2 * k ∧ c = 1 * k ∧ d = 2 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c d => ⟨fun h => ?_, ?_⟩⟩
  · have hH := h .H
    have hMg := h .Mg
    have hO := h .O
    have hCl := h .Cl
    simp [atomi, MgOH2, HCl, MgCl2, H2O] at hH hMg hO hCl
    exact ⟨d / 2, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl, rfl⟩ e
    cases e <;> simp [atomi, MgOH2, HCl, MgCl2, H2O] <;> ring

/-- Ostanek OH⁻ (ali H⁺, če je negativen), ko `h` mol H⁺ dodamo `x` mol OH⁻ in se vežeta 1 : 1. -/
def ostanekOH (h x : ℝ) : ℝ := x - h

/-- Primer 2, korak 3: v raztopini brez kisline (h = 0) je že po prvi, še tako majhni kapljici baze odvečen OH⁻.
trditev: KEM-TEK-OS/kisline-baze-in-soli-v-nalogah#primer2-sol
besedilo: »Če se A obarva rožnato že ob prvi kapljici, v A ni ničesar, kar bi porabilo $\mathrm{OH^-}$: to je $\mathrm{NaCl}$« -/
theorem primer2_sol (h : ℝ) (h0 : 0 ≤ h) : (∀ x : ℝ, 0 < x → 0 < ostanekOH h x) ↔ h = 0 := by
  unfold ostanekOH
  constructor
  · intro H
    by_contra hne
    have := H h (lt_of_le_of_ne h0 (Ne.symm hne))
    linarith
  · rintro rfl x hx; linarith

example := (primer2_sol 0 le_rfl).2 rfl 1 one_pos

/-- Primer 2, korak 4: če je v raztopini kislina (h > 0), odvečnega OH⁻ ni, dokler dodana baza ne preseže kisline;
kapljica, po kateri odvečnega OH⁻ še ni, obstaja natanko tedaj, ko je v raztopini kislina.
trditev: KEM-TEK-OS/kisline-baze-in-soli-v-nalogah#primer2-kislina
besedilo: »Če A ostane brezbarvna več kapljic, kislina sproti nevtralizira dodane $\mathrm{OH^-}$: to je $\mathrm{HCl}$.« -/
theorem primer2_kislina (h : ℝ) : (∀ x : ℝ, ostanekOH h x ≤ 0 ↔ x ≤ h) ∧ ((∃ x : ℝ, 0 < x ∧ ostanekOH h x ≤ 0) ↔ 0 < h) := by
  unfold ostanekOH
  exact ⟨fun x => by constructor <;> intro <;> linarith, fun ⟨x, a, b⟩ => by linarith, fun a => ⟨h, a, by linarith⟩⟩

/-- Primer 3, obrazci: enačba je urejena, iz `m = n M` sledi `n = m / M`, masa topljenca je `w · m_r`.
trditev: KEM-TEK-OS/kisline-baze-in-soli-v-nalogah#primer3-obrazci
besedilo: »$\mathrm{HCl + NaOH \rightarrow NaCl + H_2O}$; $n = \dfrac{m}{M}$; $m_{\mathrm{t}} = w \cdot m_{\mathrm{r}}$« -/
theorem primer3_obrazci (n m mM mt mr w : ℝ) (hM : 0 < mM) (hr : 0 < mr) (h1 : m = n * mM) (h2 : w = mt / mr) :
    Urejena [(1, HCl), (1, NaOH)] [(1, NaCl), (1, H2O)] ∧ n = m / mM ∧ mt = w * mr := by
  refine ⟨by intro e; cases e <;> rfl, by rw [eq_div_iff hM.ne', h1], by rw [h2]; field_simp⟩

example := primer3_obrazci 0.05 1.825 36.5 1.825 50 0.0365 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, korak 1: v 50 g raztopine s 3,65 % je 1,825 g HCl.
trditev: KEM-TEK-OS/kisline-baze-in-soli-v-nalogah#primer3-kislina
besedilo: »Masa kisline v raztopini: $0{,}0365 \cdot 50\,\mathrm{g} = 1{,}825\,\mathrm{g}$.« -/
theorem primer3_kislina (m : ℝ) (h : m / 50 = 3.65 / 100) : m = 0.0365 * 50 ∧ m = 1.825 := by
  constructor <;> linarith

example := primer3_kislina 1.825 (by norm_num)

/-- Primer 3, korak 2: to je 0,05 mol HCl.
trditev: KEM-TEK-OS/kisline-baze-in-soli-v-nalogah#primer3-mnozina
besedilo: »Množina: $n(\mathrm{HCl}) = \dfrac{1{,}825\,\mathrm{g}}{36{,}5\,\mathrm{g/mol}} = 0{,}05\,\mathrm{mol}$.« -/
theorem primer3_mnozina (a : ℝ) (h : a * M HCl / 50 = 3.65 / 100) : a = 1.825 / 36.5 ∧ a = 0.05 := by
  rw [mHCl] at h; constructor <;> linarith

example := primer3_mnozina 0.05 (by rw [mHCl]; norm_num)

/-- Primer 3, korak 3: razmerje je 1 : 1, zato je NaOH 0,05 mol oziroma 2 g.
trditev: KEM-TEK-OS/kisline-baze-in-soli-v-nalogah#primer3-baza
besedilo: »Razmerje koeficientov je $1 : 1$, zato je $n(\mathrm{NaOH}) = 0{,}05\,\mathrm{mol}$ in $m(\mathrm{NaOH}) = 0{,}05\,\mathrm{mol} \cdot 40\,\mathrm{g/mol} = 2\,\mathrm{g}$.« -/
theorem primer3_baza (a b c d : ℝ) (hr : Ohranitev [(a, HCl), (b, NaOH)] [(c, NaCl), (d, H2O)])
    (h : a * M HCl / 50 = 3.65 / 100) : b = a ∧ b = 0.05 ∧ b * M NaOH = 0.05 * 40 ∧ b * M NaOH = 2 := by
  obtain ⟨h1, h2, h3, h4⟩ := (oh_nacl a b c d).1 hr
  have ha := (primer3_mnozina a h).2
  have hb : b = 0.05 := by linarith
  rw [mNaOH, hb, ha]; norm_num

example := primer3_baza 0.05 0.05 0.05 0.05 ((oh_nacl _ _ _ _).2 (by norm_num)) (by rw [mHCl]; norm_num)

/-- Primer 3, korak 4: 2 g NaOH je 4 % raztopine natanko pri masi raztopine 50 g.
trditev: KEM-TEK-OS/kisline-baze-in-soli-v-nalogah#primer3-raztopina
besedilo: »Ta baza je $4\,\%$ raztopine: $m_{\mathrm{r}} = \dfrac{2\,\mathrm{g}}{0{,}04} = 50\,\mathrm{g}$.« -/
theorem primer3_raztopina (mr : ℝ) (hr : 0 < mr) : (2 / 0.04 : ℝ) = 50 ∧ (2 / mr = 4 / 100 ↔ mr = 2 / 0.04) := by
  refine ⟨by norm_num, ?_⟩
  rw [div_eq_div_iff hr.ne' (by norm_num)]
  constructor <;> intro h <;> linarith

example := primer3_raztopina 50 (by norm_num)

/-- Primer 3, korak 5: nastane 0,05 mol oziroma 2,925 g NaCl.
trditev: KEM-TEK-OS/kisline-baze-in-soli-v-nalogah#primer3-sol
besedilo: »Soli nastane $0{,}05\,\mathrm{mol}$: $m(\mathrm{NaCl}) = 0{,}05\,\mathrm{mol} \cdot 58{,}5\,\mathrm{g/mol} = 2{,}925\,\mathrm{g}$.« -/
theorem primer3_sol (a b c d : ℝ) (hr : Ohranitev [(a, HCl), (b, NaOH)] [(c, NaCl), (d, H2O)])
    (h : a * M HCl / 50 = 3.65 / 100) : c = 0.05 ∧ c * M NaCl = 0.05 * 58.5 ∧ c * M NaCl = 2.925 := by
  obtain ⟨h1, h2, h3, h4⟩ := (oh_nacl a b c d).1 hr
  have ha := (primer3_mnozina a h).2
  have hc : c = 0.05 := by linarith
  rw [mNaCl, hc]; norm_num

example := primer3_sol 0.05 0.05 0.05 0.05 ((oh_nacl _ _ _ _).2 (by norm_num)) (by rw [mHCl]; norm_num)

/-- Primer 3, korak 6: vse raztopine je 100 g, delež soli je približno 2,9 %.
trditev: KEM-TEK-OS/kisline-baze-in-soli-v-nalogah#primer3-delez
besedilo: »Pri tej reakciji ne nastane plin, zato nič ne uide in je vsa raztopina $50\,\mathrm{g} + 50\,\mathrm{g} = 100\,\mathrm{g}$ in $w(\mathrm{NaCl}) = \dfrac{2{,}925\,\mathrm{g}}{100\,\mathrm{g}} \approx 2{,}9\,\%$.« -/
theorem primer3_delez (a b c d mr : ℝ) (hr : Ohranitev [(a, HCl), (b, NaOH)] [(c, NaCl), (d, H2O)])
    (h : a * M HCl / 50 = 3.65 / 100) (hm : 0 < mr) (hb : b * M NaOH / mr = 4 / 100) :
    50 + mr = 50 + 50 ∧ (50 + 50 : ℝ) = 100 ∧ c * M NaCl / (50 + mr) = 2.925 / 100 ∧
      |c * M NaCl / (50 + mr) * 100 - 2.9| < 0.05 := by
  rw [(primer3_baza a b c d hr h).2.2.2] at hb
  have h1 : mr = 50 := by rw [(primer3_raztopina mr hm).2.1 hb]; norm_num
  rw [(primer3_sol a b c d hr h).2.2, h1]
  refine ⟨rfl, by norm_num, by norm_num, by rw [abs_lt]; constructor <;> norm_num⟩

example := primer3_delez 0.05 0.05 0.05 0.05 50 ((oh_nacl _ _ _ _).2 (by norm_num)) (by rw [mHCl]; norm_num) (by norm_num)
  (by rw [mNaOH]; norm_num)

/-- Primer 4, obrazec: enačba sode bikarbone z žveplovo kislino je urejena z najmanjšimi celimi koeficienti.
trditev: KEM-TEK-OS/kisline-baze-in-soli-v-nalogah#primer4-enacba
besedilo: »$\mathrm{2\,NaHCO_3 + H_2SO_4 \rightarrow Na_2SO_4 + 2\,H_2O + 2\,CO_2}$« -/
theorem primer4_enacba : Urejena [(2, NaHCO3), (1, H2SO4)] [(1, Na2SO4), (2, H2O), (2, CO2)] ∧
    ∀ a b c d f : ℕ, Urejena [(a, NaHCO3), (b, H2SO4)] [(c, Na2SO4), (d, H2O), (f, CO2)] ↔
      ∃ k : ℕ, a = 2 * k ∧ b = 1 * k ∧ c = 1 * k ∧ d = 2 * k ∧ f = 2 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c d f => ⟨fun h => ?_, ?_⟩⟩
  · have hNa := h .Na
    have hS := h .S
    have hC := h .C
    have hH := h .H
    have hO := h .O
    simp [atomi, NaHCO3, H2SO4, Na2SO4, H2O, CO2] at hNa hS hC hH hO
    exact ⟨f / 2, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl, rfl, rfl⟩ e
    cases e <;> simp [atomi, NaHCO3, H2SO4, Na2SO4, H2O, CO2] <;> ring

/-- Primer 4, korak 2: 4,9 g žveplove kisline je 0,05 mol.
trditev: KEM-TEK-OS/kisline-baze-in-soli-v-nalogah#primer4-kislina
besedilo: »$n(\mathrm{H_2SO_4}) = \dfrac{4{,}9\,\mathrm{g}}{98\,\mathrm{g/mol}} = 0{,}05\,\mathrm{mol}$.« -/
theorem primer4_kislina (b : ℝ) (h : b * M H2SO4 = 4.9) : b = 4.9 / 98 ∧ b = 0.05 := by
  rw [mH2SO4] at h; constructor <;> linarith

example := primer4_kislina 0.05 (by rw [mH2SO4]; norm_num)

/-- Primer 4, korak 3: sode je dvakrat toliko, 0,1 mol.
trditev: KEM-TEK-OS/kisline-baze-in-soli-v-nalogah#primer4-soda
besedilo: »Razmerje koeficientov je $2 : 1$, zato $n(\mathrm{NaHCO_3}) = 2 \cdot 0{,}05\,\mathrm{mol} = 0{,}1\,\mathrm{mol}$.« -/
theorem primer4_soda (a b c d f : ℝ) (hr : Ohranitev [(a, NaHCO3), (b, H2SO4)] [(c, Na2SO4), (d, H2O), (f, CO2)])
    (h : b * M H2SO4 = 4.9) : a = 2 * b ∧ a = 2 * 0.05 ∧ a = 0.1 := by
  obtain ⟨h1, h2, -⟩ := (oh_soda a b c d f).1 hr
  have hb := (primer4_kislina b h).2
  refine ⟨by linarith, by linarith, by linarith⟩

example := primer4_soda 0.1 0.05 0.05 0.1 0.1 ((oh_soda _ _ _ _ _).2 (by norm_num)) (by rw [mH2SO4]; norm_num)

/-- Primer 4, odgovor: 8,4 g sode bikarbone; brez koeficienta 2 dobiš napačnih 4,2 g.
trditev: KEM-TEK-OS/kisline-baze-in-soli-v-nalogah#primer4-odgovor
besedilo: »$m = 0{,}1\,\mathrm{mol} \cdot 84\,\mathrm{g/mol} = 8{,}4\,\mathrm{g}$. Če pozabiš na koeficient $2$, dobiš napačnih $4{,}2\,\mathrm{g}$.« -/
theorem primer4_odgovor (a b c d f : ℝ) (hr : Ohranitev [(a, NaHCO3), (b, H2SO4)] [(c, Na2SO4), (d, H2O), (f, CO2)])
    (h : b * M H2SO4 = 4.9) : a * M NaHCO3 = 0.1 * 84 ∧ a * M NaHCO3 = 8.4 ∧ b * M NaHCO3 = 4.2 ∧
      a * M NaHCO3 ≠ b * M NaHCO3 := by
  rw [(primer4_soda a b c d f hr h).2.2, (primer4_kislina b h).2, mNaHCO3]; norm_num

example := primer4_odgovor 0.1 0.05 0.05 0.1 0.1 ((oh_soda _ _ _ _ _).2 (by norm_num)) (by rw [mH2SO4]; norm_num)

/-- Napaka »formula soli brez nabojev«: Ca²⁺ in NO₃⁻ dasta natanko razmerje 1 : 2.
trditev: KEM-TEK-OS/kisline-baze-in-soli-v-nalogah#napaka-naboji
besedilo: »*Formula soli brez nabojev.* Iz $\mathrm{Ca(OH)_2}$ in $\mathrm{HNO_3}$ nastane $\mathrm{Ca(NO_3)_2}$, ne $\mathrm{CaNO_3}$. Kalcij ima naboj $2+$, nitrat $1-$, zato potrebuješ dva nitrata.« -/
theorem napaka_naboji (x y : ℕ) : (Sol 2 1 x y ↔ x = 1 ∧ y = 2) ∧ ¬ Sol 2 1 1 1 := by
  have h : ∀ x y : ℕ, Sol 2 1 x y ↔ x = 1 ∧ y = 2 := by
    intro x y
    unfold Sol
    constructor
    · rintro ⟨hx, hy, h0, hc⟩
      have h1 : y = 2 * x := by push_cast at h0; omega
      subst h1
      have : x = 1 := Nat.Coprime.eq_one_of_dvd hc (Dvd.intro_left 2 rfl)
      omega
    · rintro ⟨rfl, rfl⟩; decide
  exact ⟨h x y, by rw [h]; decide⟩

/-- Napaka »enake mase«: za 1,825 g HCl potrebuješ 2 g NaOH (enaki sta množini, ne masi).
trditev: KEM-TEK-OS/kisline-baze-in-soli-v-nalogah#napaka-mase
besedilo: »*Enake mase kisline in baze.* Za nevtralizacijo $1{,}825\,\mathrm{g}$ $\mathrm{HCl}$ ne rabiš $1{,}825\,\mathrm{g}$ $\mathrm{NaOH}$, ampak $2\,\mathrm{g}$. Enaki morata biti množini $\mathrm{H^+}$ in $\mathrm{OH^-}$, ne masi.« -/
theorem napaka_mase (a b c d : ℝ) (hr : Ohranitev [(a, HCl), (b, NaOH)] [(c, NaCl), (d, H2O)]) (h : a * M HCl = 1.825) :
    b = a ∧ b * M NaOH = 2 ∧ b * M NaOH ≠ 1.825 := by
  obtain ⟨h1, h2, h3, h4⟩ := (oh_nacl a b c d).1 hr
  rw [mHCl] at h
  have hb : b * M NaOH = 2 := by rw [mNaOH]; linarith
  refine ⟨by linarith, hb, by rw [hb]; norm_num⟩

example := napaka_mase 0.05 0.05 0.05 0.05 ((oh_nacl _ _ _ _).2 (by norm_num)) (by rw [mHCl]; norm_num)

/-- Napaka »pozabljeni koeficient«: NaOH je dvakrat toliko kot H₂SO₄; brez koeficienta je rezultat polovica pravega.
trditev: KEM-TEK-OS/kisline-baze-in-soli-v-nalogah#napaka-koeficient
besedilo: »*Pozabljeni koeficient.* $\mathrm{H_2SO_4}$ odda dva $\mathrm{H^+}$, zato potrebuje dvakrat večjo množino $\mathrm{NaOH}$. Brez koeficienta $2$ je rezultat polovičen.« -/
theorem napaka_koeficient (a b c d : ℝ) (hr : Ohranitev [(a, H2SO4), (b, NaOH)] [(c, Na2SO4), (d, H2O)]) :
    H2SO4 .H = 2 ∧ b = 2 * a ∧ a * M NaOH = b * M NaOH / 2 := by
  obtain ⟨h1, h2, h3, h4⟩ := (oh_sulfat a b c d).1 hr
  have h5 : b = 2 * a := by linarith
  exact ⟨rfl, h5, by rw [h5]; ring⟩

example := napaka_koeficient 0.1 0.2 0.1 0.2 ((oh_sulfat _ _ _ _).2 (by norm_num))

/-- Povzetek, pot računa za kislino, ki na mol potrebuje `k` mol baze: iz mase raztopine kisline do mase raztopine baze.
trditev: KEM-TEK-OS/kisline-baze-in-soli-v-nalogah#povzetek-racun
besedilo: »Račun: masa kisline, množina kisline, razmerje koeficientov, množina baze, masa baze; pri raztopinah še $m_{\mathrm{t}} = w \cdot m_{\mathrm{r}}$.« -/
theorem povzetek_racun (mk wk Mk nk k nb Mb mb wb mr : ℝ) (hMk : 0 < Mk) (hwb : 0 < wb) (h1 : nk * Mk = wk * mk)
    (h2 : nb = k * nk) (h3 : mb = nb * Mb) (h4 : mb = wb * mr) :
    nk = wk * mk / Mk ∧ mb = k * (wk * mk / Mk) * Mb ∧ mr = k * (wk * mk / Mk) * Mb / wb := by
  have h5 : nk = wk * mk / Mk := by rw [eq_div_iff hMk.ne', h1]
  have h6 : mb = k * (wk * mk / Mk) * Mb := by rw [h3, h2, h5]
  exact ⟨h5, h6, by rw [eq_div_iff hwb.ne', ← h6, h4, mul_comm]⟩

example := povzetek_racun 50 0.0365 36.5 0.05 1 0.05 40 2 0.04 50 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-- Kviz 2, napačni odgovor 4 g: brez koeficienta 2; na 1 mol kisline sta potrebna 2 mol NaOH.
trditev: KEM-TEK-OS/kisline-baze-in-soli-v-nalogah#kviz2-koeficient
besedilo: »Pozabil si, da $\mathrm{H_2SO_4}$ odda dva $\mathrm{H^+}$. Na $1\,\mathrm{mol}$ kisline rabiš $2\,\mathrm{mol}$ $\mathrm{NaOH}$.« -/
theorem kviz2_koeficient (a b c d : ℝ) (hr : Ohranitev [(a, H2SO4), (b, NaOH)] [(c, Na2SO4), (d, H2O)])
    (h : a * M H2SO4 = 9.8) : a * M NaOH = 4 ∧ b = 2 * a ∧ b * M NaOH ≠ 4 := by
  have h5 := (napaka_koeficient a b c d hr).2.1
  rw [mH2SO4] at h
  have ha : a = 0.1 := by linarith
  rw [h5, ha, mNaOH]; norm_num

example := kviz2_koeficient 0.1 0.2 0.1 0.2 ((oh_sulfat _ _ _ _).2 (by norm_num)) (by rw [mH2SO4]; norm_num)

/-- Kviz 2: 9,8 g kisline je 0,1 mol, NaOH 0,2 mol, to je 8 g.
trditev: KEM-TEK-OS/kisline-baze-in-soli-v-nalogah#kviz2
besedilo: »$\mathrm{H_2SO_4 + 2\,NaOH \rightarrow Na_2SO_4 + 2\,H_2O}$. $n(\mathrm{H_2SO_4}) = 0{,}1\,\mathrm{mol}$, $n(\mathrm{NaOH}) = 0{,}2\,\mathrm{mol}$, $m = 0{,}2 \cdot 40 = 8\,\mathrm{g}$.« -/
theorem kviz2 (a b c d : ℝ) (hr : Ohranitev [(a, H2SO4), (b, NaOH)] [(c, Na2SO4), (d, H2O)]) (h : a * M H2SO4 = 9.8) :
    Urejena [(1, H2SO4), (2, NaOH)] [(1, Na2SO4), (2, H2O)] ∧ a = 0.1 ∧ b = 0.2 ∧ b * M NaOH = 0.2 * 40 ∧ b * M NaOH = 8 := by
  have h5 := (napaka_koeficient a b c d hr).2.1
  rw [mH2SO4] at h
  have ha : a = 0.1 := by linarith
  refine ⟨by intro e; cases e <;> rfl, ha, by rw [h5, ha]; norm_num, by rw [h5, ha, mNaOH]; norm_num,
    by rw [h5, ha, mNaOH]; norm_num⟩

example := kviz2 0.1 0.2 0.1 0.2 ((oh_sulfat _ _ _ _).2 (by norm_num)) (by rw [mH2SO4]; norm_num)

/-- Kviz 3: dokler je OH⁻ (x) več kot dodanega H⁺ (h), je raztopina bazična; ko ga nevtraliziramo, ni več.
trditev: KEM-TEK-OS/kisline-baze-in-soli-v-nalogah#kviz3
besedilo: »Fenolftalein je rožnat le, dokler so v raztopini odvečni $\mathrm{OH^-}$. Ko jih kislina nevtralizira, postane brezbarven.« -/
theorem kviz3 (h x : ℝ) : (0 < ostanekOH h x ↔ h < x) ∧ ostanekOH x x = 0 := by
  unfold ostanekOH
  exact ⟨by constructor <;> intro <;> linarith, by ring⟩

/-- Kviz 4: CaNO₃ bi imel vsoto nabojev 2 - 1 = +1.
trditev: KEM-TEK-OS/kisline-baze-in-soli-v-nalogah#kviz4-naboj
besedilo: »$\mathrm{CaNO_3}$ ima vsoto nabojev $2 - 1 = +1$, ne $0$.« -/
theorem kviz4_naboj : (1 * 2 + 1 * (-1) : ℤ) = 2 - 1 ∧ (2 - 1 : ℤ) = 1 ∧ (2 - 1 : ℤ) ≠ 0 := by norm_num

/-- Kviz 4: sol je Ca(NO₃)₂ (naboj 0), prava enačba je urejena; enačbe s CaNO₃ v koraku 3 štetje atomov ne potrdi.
trditev: KEM-TEK-OS/kisline-baze-in-soli-v-nalogah#kviz4
besedilo: »Sol je $\mathrm{Ca(NO_3)_2}$. Prava enačba: $\mathrm{Ca(OH)_2 + 2\,HNO_3 \rightarrow Ca(NO_3)_2 + 2\,H_2O}$.« -/
theorem kviz4 : Sol 2 1 1 2 ∧ Urejena [(1, CaOH2), (2, HNO3)] [(1, CaNO32), (2, H2O)] ∧
    ¬ Urejena [(1, CaOH2), (1, HNO3)] [(1, CaNO3), (1, H2O)] :=
  ⟨by unfold Sol; decide, by intro e; cases e <;> rfl, fun h => absurd (h .H) (by decide)⟩

end Evklid.Lekcije.KEM_TEK_OS.KislineBazeInSoliVNalogah
