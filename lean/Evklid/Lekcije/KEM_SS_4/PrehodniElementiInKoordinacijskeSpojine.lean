/-
vir: content/lessons/KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine.md
sha256: ec19326988d24c5daa25af68ae404ba60dea8c20af8b3c215dd96794fadfa6e0
Model: zunanja konfiguracija prehodne kovine [Ar] 3dᵈ 4sˢ je par (d, s); pri tvorbi iona (`odvzemi`) po pravilu lekcije najprej odidejo elektroni 4s, nato 3d.
Število d + s je vrstno število − 18 (Ar); konfiguracije Ni 3d⁸4s², Zn 3d¹⁰4s² in Sc 3d¹4s² so iz periodnega sistema. Skok ionizacijske energije je pri k-tem elektronu, če
je razlika E_k − E_(k−1) večja od vseh drugih zaporednih razlik (energije so podatki lekcije). Kompleks je centralni ion z oksidacijskim številom `x` in seznam nabojev
ligandov; naboj kompleksa je vsota vseh nabojev, koordinacijsko število pa število ligandov (vsak ligand lekcije tvori eno vez). Rimska številka v imenu je `x`, predpona
(tetra, heksa …) je število ligandov. Oborina AgCl je iz kloridov zunaj oklepaja, po en na Ag⁺. Množine so realna števila v mol, mase v g; vrednosti pri »≈« so
dokazane z mejo pol enote zadnjega zapisanega mesta.
Ni v Leanu: barve in njihov vzrok, lastnosti kovin in obstojnost ionov, zakaj 4s odide pred 3d, bloki periodnega sistema, katera snov je lahko ligand, dokazne reakcije in
Tollensov poskus, mesto skoka pri manganu (energij v lekciji ni), pravila poimenovanja, risbe, zgodovina, analogija in primeri iz življenja.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section
namespace Evklid.Lekcije.KEM_SS_4.PrehodniElementiInKoordinacijskeSpojine

/-- Konjunkcija številskih enakosti in neenakosti: linearna aritmetika iz predpostavk. -/
local macro "racun" : tactic => `(tactic| (
  repeat' apply And.intro
  all_goals first
    | linarith
    | (norm_num; done)
    | (intro hx; linarith)
    | (norm_num at *; linarith)
    | (rw [abs_le]; constructor <;> linarith)
    | (rw [abs_le]; constructor <;> norm_num at * <;> linarith)))

/-- Število elektronov (3d, 4s) po odvzemu `k` elektronov: najprej 4s, nato 3d. -/
def odvzemi (a : ℕ × ℕ) (k : ℕ) : ℕ × ℕ := (a.1 - (k - a.2), a.2 - k)

/-- Skupni naboj delcev: centralni ion `x` in ligandi z naboji `L`. -/
def naboj (x : ℤ) (L : List ℤ) : ℤ := (x :: L).sum

/-- Skok zaporednih energij je pri `k`-tem elektronu: tam je prirast večji od vseh drugih. -/
def Skok (E : List ℤ) (k : ℕ) : Prop :=
  ∀ i < E.length - 1, i + 2 ≠ k → E.getD (i + 1) 0 - E.getD i 0 < E.getD (k - 1) 0 - E.getD (k - 2) 0

/-- Šest ligandov CN⁻ okoli železa. -/
def cn6 : List ℤ := List.replicate 6 (-1)

/-- pomozno -/
theorem mnozina (n m M : ℝ) (hM : 0 < M) : m = n * M ↔ n = m / M := by rw [eq_div_iff hM.ne', eq_comm]

/-! ## Elektronske konfiguracije -/

/-- Železo [Ar] 3d⁶ 4s² brez dveh elektronov.
trditev: KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine#fe2
besedilo: »$\mathrm{Fe^{2+}}$: $[\mathrm{Ar}]\,3d^6$« -/
theorem fe2 : odvzemi (6, 2) 2 = (6, 0) := rfl

/-- Tretji elektron železa je iz 3d; pet elektronov je polovica od desetih mest podlupine d.
trditev: KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine#fe3
besedilo: »$\mathrm{Fe^{3+}}$: $[\mathrm{Ar}]\,3d^5$ (polovično zapolnjena podlupina« -/
theorem fe3 : odvzemi (6, 2) 3 = (5, 0) ∧ 2 * 5 = 10 := ⟨rfl, rfl⟩

/-- trditev: KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine#baker
besedilo: »Baker $[\mathrm{Ar}]\,3d^{10}\,4s^1$ tvori $\mathrm{Cu^+}$ ($3d^{10}$) in $\mathrm{Cu^{2+}}$ ($3d^9$)« -/
theorem baker : odvzemi (10, 1) 1 = (10, 0) ∧ odvzemi (10, 1) 2 = (9, 0) := ⟨rfl, rfl⟩

/-- Oksidacijsko število mangana iz vsote števil (O −2).
trditev: KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine#mangan
besedilo: »$\mathrm{MnO_2}$ (+4) in vijolični $\mathrm{MnO_4^-}$ (+7)« -/
theorem mangan (x : ℤ) : (naboj x (List.replicate 2 (-2)) = 0 ↔ x = 4) ∧ (naboj x (List.replicate 4 (-2)) = -1 ↔ x = 7) := by
  constructor <;> simp [naboj] <;> omega

/-- trditev: KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine#mangan-elektroni
besedilo: »Zunaj argonove lupine ima mangan $2 + 5 = 7$ elektronov.« -/
theorem mangan_elektroni : 2 + 5 = 7 ∧ 25 - 18 = 5 + 2 ∧ odvzemi (5, 2) 7 = (0, 0) := ⟨rfl, rfl, rfl⟩

/-! ## Ionizacijske energije -/

/-- trditev: KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine#skok-ca-ti
besedilo: »Pri titanu energija raste postopno do četrtega elektrona, skok je šele pri petem.« -/
theorem skok_ca_ti : Skok [590, 1145, 4912, 6491, 8153] 3 ∧ Skok [659, 1310, 2653, 4175, 9581] 5 ∧
    List.Pairwise (· < ·) [(659 : ℤ), 1310, 2653, 4175] := by
  refine ⟨?_, ?_, by decide⟩ <;> unfold Skok <;> decide

/-! ## Elektroni d v ionih -/

/-- trditev: KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine#d-cu2
besedilo: »$\mathrm{Cu^{2+}}$ | $3d^9$« -/
theorem d_cu2 : 10 + 1 = 29 - 18 ∧ odvzemi (10, 1) 2 = (9, 0) := ⟨rfl, rfl⟩

/-- trditev: KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine#d-fe2
besedilo: »$\mathrm{Fe^{2+}}$ | $3d^6$« -/
theorem d_fe2 : 6 + 2 = 26 - 18 ∧ odvzemi (6, 2) 2 = (6, 0) := ⟨rfl, rfl⟩

/-- trditev: KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine#d-fe3
besedilo: »$\mathrm{Fe^{3+}}$ | $3d^5$« -/
theorem d_fe3 : 6 + 2 = 26 - 18 ∧ odvzemi (6, 2) 3 = (5, 0) := ⟨rfl, rfl⟩

/-- trditev: KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine#d-ni2
besedilo: »$\mathrm{Ni^{2+}}$ | $3d^8$« -/
theorem d_ni2 : 8 + 2 = 28 - 18 ∧ odvzemi (8, 2) 2 = (8, 0) := ⟨rfl, rfl⟩

/-- trditev: KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine#d-cu1-zn2
besedilo: »$\mathrm{Cu^+}$, $\mathrm{Zn^{2+}}$ | $3d^{10}$« -/
theorem d_cu1_zn2 : odvzemi (10, 1) 1 = (10, 0) ∧ 10 + 2 = 30 - 18 ∧ odvzemi (10, 2) 2 = (10, 0) := ⟨rfl, rfl, rfl⟩

/-- trditev: KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine#d-sc3
besedilo: »$\mathrm{Sc^{3+}}$ | $3d^0$« -/
theorem d_sc3 : 1 + 2 = 21 - 18 ∧ odvzemi (1, 2) 3 = (0, 0) := ⟨rfl, rfl⟩

/-! ## Naboj kompleksa -/

/-- Naboj kompleksa je x + Σ z_L, zato je x = z_k − Σ z_L.
trditev: KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine#naboj-kompleksa
besedilo: »$$z_\mathrm{k} = x + \sum z_\mathrm{L}$$« -/
theorem naboj_kompleksa (x z : ℤ) (L : List ℤ) : naboj x L = x + L.sum ∧ (naboj x L = z ↔ x = z - L.sum) := by
  have h : naboj x L = x + L.sum := by simp [naboj]
  exact ⟨h, by rw [h]; omega⟩

/-- Spojina kobalta(III) s `c` kloridi zunaj oklepaja je nevtralna; na mol se obori `c` molov AgCl.
trditev: KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine#werner
besedilo: »Iz prve spojine 3 mol, iz druge 2 mol.« -/
theorem werner (c₁ c₂ : ℕ) (h1 : naboj 3 (List.replicate 6 0) + c₁ * (-1) = 0) (h2 : naboj 3 (-1 :: List.replicate 5 0) + c₂ * (-1) = 0) :
    c₁ = 3 ∧ c₂ = 2 ∧ c₂ + 1 = 3 := by
  simp [naboj] at h1 h2; omega

example := werner 3 2 (by decide) (by decide)

/-- trditev: KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine#ime-tetraamin
besedilo: »$[\mathrm{Cu(NH_3)_4}]^{2+}$ | tetraaminbakrov(II) ion | 4 |« -/
theorem ime_tetraamin (x : ℤ) : (naboj x (List.replicate 4 0) = 2 ↔ x = 2) ∧ (List.replicate 4 (0 : ℤ)).length = 4 := by
  simp [naboj]

/-- trditev: KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine#ime-diamin
besedilo: »$[\mathrm{Ag(NH_3)_2}]^{+}$ | diaminsrebrov(I) ion | 2 |« -/
theorem ime_diamin (x : ℤ) : (naboj x (List.replicate 2 0) = 1 ↔ x = 1) ∧ (List.replicate 2 (0 : ℤ)).length = 2 := by
  simp [naboj]

/-- trditev: KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine#ime-ferat3
besedilo: »$[\mathrm{Fe(CN)_6}]^{3-}$ | heksacianoferat(III) ion | 6 |« -/
theorem ime_ferat3 (x : ℤ) : (naboj x cn6 = -3 ↔ x = 3) ∧ cn6.length = 6 := by
  refine ⟨?_, rfl⟩
  simp [naboj, cn6]; omega

/-- trditev: KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine#ime-ferat2
besedilo: »$[\mathrm{Fe(CN)_6}]^{4-}$ | heksacianoferat(II) ion | 6 |« -/
theorem ime_ferat2 (x : ℤ) : (naboj x cn6 = -4 ↔ x = 2) ∧ cn6.length = 6 := by
  refine ⟨?_, rfl⟩
  simp [naboj, cn6]; omega

/-- Trije K⁺ in kompleks so skupaj nevtralni.
trditev: KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine#kalijev-ferat
besedilo: »$\mathrm{K_3[Fe(CN)_6]}$ je kalijev heksacianoferat(III)« -/
theorem kalijev_ferat (x : ℤ) : 3 * 1 + naboj x cn6 = 0 ↔ x = 3 := by
  simp [naboj, cn6]; omega

/-! ## Primer 1 -/

/-- Pri `n` enakih ligandih z nabojem `q` je naboj kompleksa x + n · q.
trditev: KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine#p1-obrazec
besedilo: »$z_\mathrm{k} = x + \sum z_\mathrm{L}$« -/
theorem p1_obrazec (x q z : ℤ) (n : ℕ) : naboj x (List.replicate n q) = x + n * q ∧ (naboj x (List.replicate n q) = z ↔ x = z - n * q) := by
  have h : naboj x (List.replicate n q) = x + n * q := by simp [naboj]
  exact ⟨h, by rw [h]; omega⟩

/-- trditev: KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine#p1-ks
besedilo: »Ligandi so štiri molekule $\mathrm{NH_3}$; vsaka tvori eno vez, zato je koordinacijsko število 4« -/
theorem p1_ks (L : List ℤ) (h : L = List.replicate 4 0) : L.length = 4 := by rw [h]; rfl

example := p1_ks [0, 0, 0, 0] rfl

/-- trditev: KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine#p1-naboj
besedilo: »Amoniak nima naboja: $x + 4 \cdot 0 = +2$, torej $x = +2$.« -/
theorem p1_naboj (x : ℤ) : (naboj x (List.replicate 4 0) = 2 ↔ x + 4 * 0 = 2) ∧ (x + 4 * 0 = 2 ↔ x = 2) := by
  constructor <;> simp [naboj]

/-! ## Primer 2 -/

/-- Kompleks z nabojem `z` in trije K⁺.
trditev: KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine#p2-nevtralna
besedilo: »Trije $\mathrm{K^+}$ dajo $+3$, spojina je nevtralna, zato ima kompleks naboj $-3$.« -/
theorem p2_nevtralna (z : ℤ) : 3 * 1 = 3 ∧ (3 * 1 + z = 0 ↔ z = -3) := ⟨rfl, by omega⟩

/-- trditev: KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine#p2-zelezo
besedilo: »Šest ligandov $\mathrm{CN^-}$: $x + 6 \cdot (-1) = -3$, torej $x = +3$.« -/
theorem p2_zelezo (x : ℤ) : (naboj x cn6 = -3 ↔ x + 6 * (-1) = -3) ∧ (x + 6 * (-1) = -3 ↔ x = 3) := by
  constructor
  · simp [naboj, cn6]
  · omega

/-- trditev: KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine#p2-odgovor
besedilo: »v reagentu ima železo oksidacijsko število +3« -/
theorem p2_odgovor (x : ℤ) (h : 3 * 1 + naboj x cn6 = 0) : x = 3 := (kalijev_ferat x).1 h

example := p2_odgovor 3 (by decide)

/-! ## Primer 3 -/

/-- Na mol spojine se obori toliko molov AgCl, kolikor je prostih kloridov `k`.
trditev: KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine#p3-obrazec
besedilo: »$n = \dfrac{m}{M}$; število prostih kloridov $= \dfrac{n(\mathrm{AgCl})}{n(\mathrm{spojina})}$« -/
theorem p3_obrazec (nS nA mS mA MS MA k : ℝ) (h1 : mS = nS * MS) (h2 : mA = nA * MA) (hS : 0 < MS) (hA : 0 < MA) (hn : 0 < nS)
    (hk : nA = k * nS) : nS = mS / MS ∧ nA = mA / MA ∧ k = nA / nS :=
  ⟨(mnozina _ _ _ hS).1 h1, (mnozina _ _ _ hA).1 h2, by rw [hk]; field_simp⟩

example := p3_obrazec 1 2 10 20 10 10 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- trditev: KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine#p3-spojina
besedilo: »$n(\mathrm{spojina}) = \dfrac{2{,}50\,\mathrm{g}}{250{,}4\,\mathrm{g/mol}} \approx 9{,}98 \cdot 10^{-3}\,\mathrm{mol}$.« -/
theorem p3_spojina (n : ℝ) (h : 2.50 = n * 250.4) : n = 2.50 / 250.4 ∧ |n - 9.98 / 10 ^ 3| ≤ 0.005 / 10 ^ 3 := by racun

example := p3_spojina (2.50 / 250.4) (by norm_num)

/-- trditev: KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine#p3-agcl
besedilo: »$n(\mathrm{AgCl}) = \dfrac{2{,}86\,\mathrm{g}}{143{,}3\,\mathrm{g/mol}} \approx 2{,}00 \cdot 10^{-2}\,\mathrm{mol}$.« -/
theorem p3_agcl (n : ℝ) (h : 2.86 = n * 143.3) : n = 2.86 / 143.3 ∧ |n - 2.00 / 10 ^ 2| ≤ 0.005 / 10 ^ 2 := by racun

example := p3_agcl (2.86 / 143.3) (by norm_num)

/-- Razmerje je 2,00 na dve decimalki; edino celo število prostih kloridov v tej meji je 2.
trditev: KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine#p3-razmerje
besedilo: »Razmerje je $\dfrac{2{,}00 \cdot 10^{-2}}{9{,}98 \cdot 10^{-3}} \approx 2$: vsak $\mathrm{Ag^+}$ ujame en prost $\mathrm{Cl^-}$, zato sta zunaj oklepaja dva klorida.« -/
theorem p3_razmerje (nS nA : ℝ) (h1 : 2.50 = nS * 250.4) (h2 : 2.86 = nA * 143.3) :
    |2.00 / 10 ^ 2 / (9.98 / 10 ^ 3) - (2 : ℝ)| ≤ 0.005 ∧ |nA / nS - 2| ≤ 0.005 ∧ ∀ k : ℕ, |nA / nS - k| < 0.5 → k = 2 := by
  obtain rfl : nS = 2.50 / 250.4 := by linarith
  obtain rfl : nA = 2.86 / 143.3 := by linarith
  refine ⟨by racun, by racun, fun k hk => ?_⟩
  rw [abs_lt] at hk
  norm_num at hk
  have a : (k : ℝ) < 3 := by linarith [hk.1]
  have b : (1 : ℝ) < k := by linarith [hk.2]
  have a' : k < 3 := by exact_mod_cast a
  have b' : 1 < k := by exact_mod_cast b
  omega

example := (p3_razmerje (2.50 / 250.4) (2.86 / 143.3) (by norm_num) (by norm_num)).2.2 2 (by norm_num [abs_lt])

/-- trditev: KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine#p3-kobalt
besedilo: »$[\mathrm{CoCl(NH_3)_5}]\mathrm{Cl_2}$. Kompleks ima naboj $+2$ (dva $\mathrm{Cl^-}$ zunaj). Iz $x + 5 \cdot 0 + (-1) = +2$ sledi $x = +3$. Koordinacijsko število je 6.« -/
theorem p3_kobalt (x z : ℤ) (h1 : z + 2 * (-1) = 0) (h2 : naboj x (-1 :: List.replicate 5 0) = z) :
    z = 2 ∧ x + 5 * 0 + (-1) = 2 ∧ x = 3 ∧ (-1 :: List.replicate 5 (0 : ℤ)).length = 6 := by
  simp [naboj] at h2
  refine ⟨?_, ?_, ?_, rfl⟩ <;> omega

example := p3_kobalt 3 2 (by decide) (by decide)

/-! ## Pogoste napake -/

/-- Napačni vrstni red bi dal 3d⁴ 4s²; pravilno je 3d⁶.
trditev: KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine#napaka-3d
besedilo: »Pri tvorbi iona atom najprej izgubi elektrone 4s. Pravilno: $\mathrm{Fe^{2+}}$ je $[\mathrm{Ar}]\,3d^6$« -/
theorem napaka_3d : odvzemi (6, 2) 2 = (6, 0) ∧ odvzemi (6, 2) 2 ≠ (4, 2) := ⟨rfl, by decide⟩

/-- trditev: KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine#napaka-naboj
besedilo: »Naboj kompleksa vsebuje tudi naboje ligandov. Šest $\mathrm{CN^-}$ da $-6$, zato je železo $+3$.« -/
theorem napaka_naboj (x : ℤ) (h : naboj x cn6 = -3) : cn6.sum = -6 ∧ x = 3 ∧ x ≠ naboj x cn6 := by
  have k := (ime_ferat3 x).1.1 h
  subst k; decide

example := napaka_naboj 3 (by decide)

/-- Dvakratnik naboja iona se ujema pri Ag⁺ (2) in Cu²⁺ (4), pri Fe²⁺ s šestimi ligandi pa ne.
trditev: KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine#napaka-ks
besedilo: »Pri $\mathrm{Ag^+}$ (2) in $\mathrm{Cu^{2+}}$ (4) se res ujema, a $\mathrm{Fe^{2+}}$ ima v $[\mathrm{Fe(CN)_6}]^{4-}$ koordinacijsko število 6« -/
theorem napaka_ks (x : ℤ) (h : naboj x cn6 = -4) :
    ((List.replicate 2 (0 : ℤ)).length : ℤ) = 2 * 1 ∧ ((List.replicate 4 (0 : ℤ)).length : ℤ) = 2 * 2 ∧ x = 2 ∧ (cn6.length : ℤ) = 6 ∧
      (cn6.length : ℤ) ≠ 2 * x := by
  have k := (ime_ferat2 x).1.1 h
  subst k; decide

example := napaka_ks 2 (by decide)

/-- trditev: KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine#povzetek-ioni
besedilo: »Pri tvorbi iona najprej odidejo elektroni **4s**, nato 3d: $\mathrm{Fe^{2+}}$ je $[\mathrm{Ar}]\,3d^6$, $\mathrm{Fe^{3+}}$ $[\mathrm{Ar}]\,3d^5$.« -/
theorem povzetek_ioni : (∀ d s k : ℕ, k ≤ s → odvzemi (d, s) k = (d, s - k)) ∧ (∀ d s k : ℕ, s ≤ k → odvzemi (d, s) k = (d - (k - s), 0)) ∧
    odvzemi (6, 2) 2 = (6, 0) ∧ odvzemi (6, 2) 3 = (5, 0) := by
  refine ⟨fun d s k h => ?_, fun d s k h => ?_, rfl, rfl⟩
  · show (d - (k - s), s - k) = _
    rw [Prod.mk.injEq]; omega
  · show (d - (k - s), s - k) = _
    rw [Prod.mk.injEq]; omega

example := povzetek_ioni.1 6 2 1 (by norm_num)

example := povzetek_ioni.2.1 6 2 3 (by norm_num)

/-! ## Preveri se -/

/-- Zaporedne ionizacijske energije vanadija iz grafa. -/
def vanadij : List ℤ := [651, 1414, 2830, 4507, 6299, 12363]

/-- pomozno -/
theorem skok_v : Skok vanadij 6 := by unfold Skok; decide

/-- trditev: KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine#kviz2-samo-4s
besedilo: »Energija raste postopno še do petega elektrona; skok je šele pri šestem.« -/
theorem kviz2_samo_4s : List.Pairwise (· < ·) (vanadij.take 5) ∧ Skok vanadij 6 ∧ ¬ Skok vanadij 3 := by
  refine ⟨by decide, skok_v, ?_⟩
  unfold Skok; decide

/-- Skok je pri šestem elektronu, torej pet elektronov pred njim; v V₂O₅ je oksidacijsko število vanadija +5.
trditev: KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine#kviz2
besedilo: »Skok je med $E_5$ in $E_6$, zato vanadij odda največ 5 elektronov: oksidacijsko število +5, kot v $\mathrm{V_2O_5}$.« -/
theorem kviz2 (x : ℤ) : Skok vanadij 6 ∧ (∀ k ∈ [2, 3, 4, 5], ¬ Skok vanadij k) ∧ 6 - 1 = 5 ∧ (2 * x + 5 * (-2) = 0 ↔ x = 5) := by
  refine ⟨skok_v, ?_, rfl, by omega⟩
  unfold Skok; decide

example := (kviz2 5).2.1 5 (by decide)

/-- trditev: KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine#kviz3-naboj
besedilo: »Rimska številka (II) je oksidacijsko število niklja. Voda je nevtralna, zato je naboj kompleksa $+2$.« -/
theorem kviz3_naboj (L : List ℤ) (h : L = List.replicate 6 0) : naboj 2 L = 2 ∧ naboj 2 L ≠ 3 := by subst h; decide

example := kviz3_naboj [0, 0, 0, 0, 0, 0] rfl

/-- trditev: KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine#kviz3
besedilo: »Heksa = 6, akva = $\mathrm{H_2O}$ (naboj 0), nikljev(II) = Ni s +2: $z_\mathrm{k} = +2 + 6 \cdot 0 = +2$.« -/
theorem kviz3 : (List.replicate 6 (0 : ℤ)).length = 6 ∧ naboj 2 (List.replicate 6 0) = 2 + 6 * 0 ∧ (2 + 6 * 0 : ℤ) = 2 := by decide

/-- trditev: KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine#kviz4-cink
besedilo: »Ima elektrone d, a je njegova podlupina 3d polna.« -/
theorem kviz4_cink : odvzemi (10, 2) 2 = (10, 0) ∧ (odvzemi (10, 2) 2).1 = 2 * 5 := ⟨rfl, rfl⟩

/-- trditev: KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine#kviz5-korak1
besedilo: »Korak 1 je pravilen: spojina je nevtralna, dva $\mathrm{Cl^-}$ zunaj zahtevata kompleks z nabojem $+2$.« -/
theorem kviz5_korak1 (z : ℤ) : z + 2 * (-1) = 0 ↔ z = 2 := by omega

/-- trditev: KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine#kviz5-korak2
besedilo: »Korak 2 je pravilen: v oklepaju je šest ligandov, vsak z eno vezjo.« -/
theorem kviz5_korak2 : (-1 :: List.replicate 5 (0 : ℤ)).length = 6 := rfl

/-- trditev: KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine#kviz5-korak3
besedilo: »Naboj kompleksa ni enak oksidacijskemu številu: šteti je treba tudi klorid v oklepaju.« -/
theorem kviz5_korak3 (x : ℤ) (h : naboj x (-1 :: List.replicate 5 0) = 2) : naboj x (-1 :: List.replicate 5 0) ≠ x ∧ x ≠ 2 := by
  rw [h]; simp [naboj] at h; omega

example := kviz5_korak3 3 (by decide)

/-- trditev: KEM-SS-4/prehodni-elementi-in-koordinacijske-spojine#kviz5
besedilo: »V oklepaju je tudi $\mathrm{Cl^-}$: $x + 5 \cdot 0 + (-1) = +2$, zato je $x = +3$.« -/
theorem kviz5 (x : ℤ) : (naboj x (-1 :: List.replicate 5 0) = 2 ↔ x + 5 * 0 + (-1) = 2) ∧ (x + 5 * 0 + (-1) = 2 ↔ x = 3) := by
  constructor
  · simp [naboj]
  · omega

end Evklid.Lekcije.KEM_SS_4.PrehodniElementiInKoordinacijskeSpojine
