/-
vir: content/lessons/KEM-SS-2/redoks-reakcije.md
sha256: 162a6848474ff0976f1a829a6e99cafab6085d2e18bdf908f0623f9dbd64bd32
Model: delec je preslikava elementov v število atomov skupaj z nabojem `q` (elektron ima q = −1), enačba je urejena, če ohranja atome vsakega elementa in naboj. Seštevanje
polreakcij je seštevanje strani s koeficienti. Oksidacijsko število je celo število; v ionu ali molekuli je njihova vsota enaka naboju (pravilo prejšnje lekcije), kisik ima −2
(v peroksidu −1), vodik +1. Število prenesenih elektronov je razlika oksidacijskih števil. Množine so v mol, prostornine v L, mase v g; enote so izpuščene, »≈« (0,0648 g; 64,8 mg) je
dokazan z mejo pol enote zadnjega mesta.
Ni v Leanu: da reakcije potečejo in kaj nastane (izkustvo), zakaj elektroni v raztopini ne ostanejo prosti, zgodovina, barve in točka ekvivalence, gole definicije (oksidant, reducent,
polreakcija), vsakdanji primeri, analogija z bančnim nakazilom, simulacija, slika in vprašanja.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_SS_2.RedoksReakcije

/-- Elementi in naboj q. -/
inductive El | H | C | O | Mn | Fe | Cu | Zn | Ag | I | Al | q

/-- Delec kot preslikava: število atomov vsakega elementa in naboj (`q`). -/
abbrev Delec := El → ℤ

/-- Skupno število atomov elementa oziroma skupni naboj na eni strani enačbe s koeficienti. -/
def skupaj (s : List (ℤ × Delec)) (e : El) : ℤ := (s.map fun p => p.1 * p.2 e).sum

/-- Enačba je urejena: ohranjeni so atomi vsakega elementa in naboj. -/
def Urejena (L D : List (ℤ × Delec)) : Prop := ∀ e, skupaj L e = skupaj D e

/-- Elektron. -/
def em : Delec | .q => -1 | _ => 0
/-- Vodikov ion H⁺. -/
def H : Delec | .H => 1 | .q => 1 | _ => 0
/-- Voda. -/
def H2O : Delec | .H => 2 | .O => 1 | _ => 0
/-- Ion Fe²⁺. -/
def Fe2 : Delec | .Fe => 1 | .q => 2 | _ => 0
/-- Ion Fe³⁺. -/
def Fe3 : Delec | .Fe => 1 | .q => 3 | _ => 0
/-- Permanganatni ion. -/
def MnO4 : Delec | .Mn => 1 | .O => 4 | .q => -1 | _ => 0
/-- Ion Mn²⁺. -/
def Mn2 : Delec | .Mn => 1 | .q => 2 | _ => 0
/-- Cink. -/
def Zn : Delec | .Zn => 1 | _ => 0
/-- Ion Zn²⁺. -/
def Zn2 : Delec | .Zn => 1 | .q => 2 | _ => 0
/-- Baker. -/
def Cu : Delec | .Cu => 1 | _ => 0
/-- Ion Cu²⁺. -/
def Cu2 : Delec | .Cu => 1 | .q => 2 | _ => 0
/-- Srebro. -/
def Ag : Delec | .Ag => 1 | _ => 0
/-- Ion Ag⁺. -/
def Ag1 : Delec | .Ag => 1 | .q => 1 | _ => 0
/-- Jod. -/
def I2 : Delec | .I => 2 | _ => 0
/-- Jodidni ion. -/
def Im : Delec | .I => 1 | .q => -1 | _ => 0
/-- Vitamin C, C₆H₈O₆. -/
def VitC : Delec | .C => 6 | .H => 8 | .O => 6 | _ => 0
/-- Dehidroaskorbinska kislina C₆H₆O₆. -/
def DVitC : Delec | .C => 6 | .H => 6 | .O => 6 | _ => 0
/-- Vodikov peroksid. -/
def H2O2 : Delec | .H => 2 | .O => 2 | _ => 0
/-- Aluminij. -/
def Al : Delec | .Al => 1 | _ => 0
/-- Ion Al³⁺. -/
def Al3 : Delec | .Al => 1 | .q => 3 | _ => 0

/-! ## Razlaga -/

/-- Oksidacijsko število mangana v MnO₄⁻.
trditev: KEM-SS-2/redoks-reakcije#mangan-7
besedilo: »V njem ima mangan število $+7$ (iz $x + 4 \cdot (-2) = -1$« -/
theorem mangan_7 (x : ℤ) : x + 4 * (-2) = -1 ↔ x = 7 := by omega

/-- Železo +2 → +3 (en korak), mangan +7 → +2 (pet korakov); oddanih je toliko elektronov kot sprejetih natanko pri petih Fe²⁺ na en MnO₄⁻.
trditev: KEM-SS-2/redoks-reakcije#koraki
besedilo: »Železo se premakne za en korak v desno, mangan za pet korakov v levo. Mangan torej potrebuje pet elektronov, vsak ion železa pa da le enega. Zato mora na vsak $\mathrm{MnO_4^-}$ reagirati pet ionov $\mathrm{Fe^{2+}}$« -/
theorem koraki (n m : ℤ) : (3 : ℤ) - 2 = 1 ∧ (2 : ℤ) - 7 = -5 ∧ (m * (7 - 2) = n * (3 - 2) ↔ n = 5 * m) ∧ (m = 1 → m * (7 - 2) = n * (3 - 2) → n = 5) := by
  refine ⟨by norm_num, by norm_num, by omega, by omega⟩

example := (koraki 5 1).2.2.2 rfl (by norm_num)

/-- Oksidacija cinka: elektrona sta desno.
trditev: KEM-SS-2/redoks-reakcije#cink
besedilo: »| oksidacija | $\mathrm{Zn \rightarrow Zn^{2+} + 2\,e^-}$ | desno |« -/
theorem cink : Urejena [(1, Zn)] [(1, Zn2), (2, em)] := by intro e; cases e <;> rfl

/-- Redukcija bakrovih ionov: elektrona sta levo.
trditev: KEM-SS-2/redoks-reakcije#baker
besedilo: »| redukcija | $\mathrm{Cu^{2+} + 2\,e^- \rightarrow Cu}$ | levo |« -/
theorem baker : Urejena [(1, Cu2), (2, em)] [(1, Cu)] := by intro e; cases e <;> rfl

/-- Koraka z vodo in H⁺: iz ohranitve O in H sledijo 4 H₂O in 8 H⁺, naboj pa je tedaj 7 levo in 2 desno (brez elektronov ni urejen).
trditev: KEM-SS-2/redoks-reakcije#permanganat-koraki
besedilo: »Na levi so štirje atomi O, zato desno dodamo $4\,\mathrm{H_2O}$. Ti prinesejo osem atomov H, zato levo dodamo $8\,\mathrm{H^+}$. Naboj levo je $-1 + 8 = 7$, desno $2$.« -/
theorem permanganat_koraki (w h : ℤ) : ((skupaj [(1, MnO4), (h, H)] .O = skupaj [(1, Mn2), (w, H2O)] .O ∧ skupaj [(1, MnO4), (h, H)] .H = skupaj [(1, Mn2), (w, H2O)] .H) ↔
      w = 4 ∧ h = 8) ∧ skupaj [(1, MnO4), (8, H)] .q = -1 + 8 ∧ (-1 + 8 : ℤ) = 7 ∧ skupaj [(1, Mn2), (4, H2O)] .q = 2 := by
  refine ⟨?_, rfl, rfl, rfl⟩
  simp [skupaj, MnO4, H, Mn2, H2O]; omega

/-- Elektronov je natanko pet; polreakcija je urejena.
trditev: KEM-SS-2/redoks-reakcije#permanganat-elektroni
besedilo: »Pet: $-1 + 8 - 5 = 2$. Polreakcija je $\mathrm{MnO_4^- + 8\,H^+ + 5\,e^- \rightarrow Mn^{2+} + 4\,H_2O}$. Enako pove dolgi lok na premici od $+7$ do $+2$.« -/
theorem permanganat_elektroni : (∀ e : ℤ, -1 + 8 - e = 2 ↔ e = 5) ∧ Urejena [(1, MnO4), (8, H), (5, em)] [(1, Mn2), (4, H2O)] ∧ (7 : ℤ) - 5 = 2 :=
  ⟨by omega, by intro e; cases e <;> rfl, rfl⟩

/-- Polreakcija železa in njen petkratnik s petimi elektroni.
trditev: KEM-SS-2/redoks-reakcije#zelezo
besedilo: »Polreakcija železa je $\mathrm{Fe^{2+} \rightarrow Fe^{3+} + e^-}$. Pomnožimo jo s $5$, da odda pet elektronov« -/
theorem zelezo : Urejena [(1, Fe2)] [(1, Fe3), (1, em)] ∧ Urejena [(5 * 1, Fe2)] [(5 * 1, Fe3), (5 * 1, em)] ∧ (5 * 1 : ℤ) = 5 :=
  ⟨by intro e; cases e <;> rfl, by intro e; cases e <;> rfl, rfl⟩

/-- Urejena enačba; vsaka rešitev je večkratnik zapisane (zato so koeficienti najmanjši), razmerje MnO₄⁻ : Fe²⁺ je 1 : 5. Brez pogoja o naboju ureditev ni enolična.
trditev: KEM-SS-2/redoks-reakcije#permanganat-zelezo
besedilo: »$$\mathrm{MnO_4^- + 5\,Fe^{2+} + 8\,H^+ \rightarrow Mn^{2+} + 5\,Fe^{3+} + 4\,H_2O}$$« -/
theorem permanganat_zelezo : Urejena [(1, MnO4), (5, Fe2), (8, H)] [(1, Mn2), (5, Fe3), (4, H2O)] ∧
    ∀ a b c d e f : ℤ, Urejena [(a, MnO4), (b, Fe2), (c, H)] [(d, Mn2), (e, Fe3), (f, H2O)] ↔ b = 5 * a ∧ c = 8 * a ∧ d = a ∧ e = 5 * a ∧ f = 4 * a := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c d e f => ⟨fun h => ?_, ?_⟩⟩
  · have h1 := h .Mn; have h2 := h .Fe; have h3 := h .O; have h4 := h .H; have h5 := h .q
    simp [skupaj, MnO4, Fe2, H, Mn2, Fe3, H2O] at h1 h2 h3 h4 h5
    omega
  · rintro ⟨rfl, rfl, rfl, rfl, rfl⟩ k
    cases k <;> simp [skupaj, MnO4, Fe2, H, Mn2, Fe3, H2O] <;> ring

/-- Skupni naboj na obeh straneh je 17.
trditev: KEM-SS-2/redoks-reakcije#permanganat-naboj
besedilo: »levo $-1 + 10 + 8 = 17$, desno $2 + 15 = 17$.« -/
theorem permanganat_naboj : skupaj [(1, MnO4), (5, Fe2), (8, H)] .q = -1 + 10 + 8 ∧ (-1 + 10 + 8 : ℤ) = 17 ∧
    skupaj [(1, Mn2), (5, Fe3), (4, H2O)] .q = 2 + 15 ∧ (2 + 15 : ℤ) = 17 := ⟨rfl, rfl, rfl, rfl⟩

/-- Vsota dveh urejenih polreakcij z enakim številom elektronov je urejena enačba brez elektronov.
pomozno -/
theorem sestevek (L D L' D' : List (ℤ × Delec)) (n : ℤ) (h : Urejena L (D ++ [(n, em)])) (h' : Urejena (L' ++ [(n, em)]) D') : Urejena (L ++ L') (D ++ D') := by
  intro e
  have a := h e; have b := h' e
  simp only [skupaj, List.map_append, List.sum_append, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] at a b ⊢
  linarith

/-! ## Primer 1 -/

/-- Baker iz 0 v +2 odda dva elektrona.
trditev: KEM-SS-2/redoks-reakcije#p1-oksidacija
besedilo: »Oksidacija (baker iz $0$ v $+2$): $\mathrm{Cu \rightarrow Cu^{2+} + 2\,e^-}$.« -/
theorem p1_oksidacija : (2 : ℤ) - 0 = 2 ∧ Urejena [(1, Cu)] [(1, Cu2), (2, em)] := ⟨rfl, by intro e; cases e <;> rfl⟩

/-- Srebro iz +1 v 0 sprejme en elektron.
trditev: KEM-SS-2/redoks-reakcije#p1-redukcija
besedilo: »Redukcija (srebro iz $+1$ v $0$): $\mathrm{Ag^+ + e^- \rightarrow Ag}$.« -/
theorem p1_redukcija : (1 : ℤ) - 0 = 1 ∧ Urejena [(1, Ag1), (1, em)] [(1, Ag)] := ⟨rfl, by intro e; cases e <;> rfl⟩

/-- Faktor redukcije k je določen z enakim številom elektronov: k = 2.
trditev: KEM-SS-2/redoks-reakcije#p1-mnozenje
besedilo: »Baker odda dva elektrona, srebrov ion sprejme enega, zato redukcijo pomnožimo z $2$: $\mathrm{2\,Ag^+ + 2\,e^- \rightarrow 2\,Ag}$.« -/
theorem p1_mnozenje : (∀ k : ℤ, k * 1 = 2 ↔ k = 2) ∧ Urejena [(2, Ag1), (2, em)] [(2, Ag)] := ⟨by omega, by intro e; cases e <;> rfl⟩

/-- Seštevek polreakcij.
trditev: KEM-SS-2/redoks-reakcije#p1-sestevek
besedilo: »Seštejemo, elektroni se pokrajšajo: $\mathrm{Cu + 2\,Ag^+ \rightarrow Cu^{2+} + 2\,Ag}$.« -/
theorem p1_sestevek : Urejena [(1, Cu), (2, Ag1)] [(1, Cu2), (2, Ag)] := sestevek [(1, Cu)] [(1, Cu2)] [(2, Ag1)] [(2, Ag)] 2 p1_oksidacija.2 p1_mnozenje.2

/-- Naboj je na obeh straneh 2.
trditev: KEM-SS-2/redoks-reakcije#p1-naboj
besedilo: »Preverimo naboj: levo $2 \cdot 1 = 2$, desno tudi $2$.« -/
theorem p1_naboj : skupaj [(1, Cu), (2, Ag1)] .q = 2 * 1 ∧ (2 * 1 : ℤ) = 2 ∧ skupaj [(1, Cu2), (2, Ag)] .q = 2 := ⟨rfl, rfl, rfl⟩

/-- Vsaka urejena enačba s temi snovmi je večkratnik zapisane.
trditev: KEM-SS-2/redoks-reakcije#p1-odgovor
besedilo: »$\mathrm{Cu + 2\,Ag^+ \rightarrow Cu^{2+} + 2\,Ag}$« -/
theorem p1_odgovor (a b c d : ℤ) : Urejena [(a, Cu), (b, Ag1)] [(c, Cu2), (d, Ag)] ↔ b = 2 * a ∧ c = a ∧ d = 2 * a := by
  constructor
  · intro h
    have h1 := h .Cu; have h2 := h .Ag; have h3 := h .q
    simp [skupaj, Cu, Ag1, Cu2, Ag] at h1 h2 h3
    omega
  · rintro ⟨rfl, rfl, rfl⟩ e
    cases e <;> simp [skupaj, Cu, Ag1, Cu2, Ag] <;> ring

/-! ## Primer 2 -/

/-- Jod iz 0 v −1: molekula sprejme dva elektrona.
trditev: KEM-SS-2/redoks-reakcije#p2-jod
besedilo: »Jod gre iz $0$ v $-1$, torej se reducira: $\mathrm{I_2 + 2\,e^- \rightarrow 2\,I^-}$.« -/
theorem p2_jod : 2 * ((0 : ℤ) - (-1)) = 2 ∧ Urejena [(1, I2), (2, em)] [(2, Im)] := ⟨rfl, by intro e; cases e <;> rfl⟩

/-- C in O sta urejena (po šest), H manjkata dva: natanko 2 H⁺.
trditev: KEM-SS-2/redoks-reakcije#p2-vodik
besedilo: »Pri vitaminu C sta ogljik in kisik že urejena (po šest atomov na vsaki strani). Desno manjkata dva atoma H, dodamo $\mathrm{2\,H^+}$: $\mathrm{C_6H_8O_6 \rightarrow C_6H_6O_6 + 2\,H^+}$.« -/
theorem p2_vodik (h : ℤ) : VitC .C = 6 ∧ DVitC .C = 6 ∧ VitC .O = 6 ∧ DVitC .O = 6 ∧ VitC .H - DVitC .H = 2 ∧
    ((∀ e, e ≠ .q → skupaj [(1, VitC)] e = skupaj [(1, DVitC), (h, H)] e) ↔ h = 2) := by
  refine ⟨rfl, rfl, rfl, rfl, rfl, fun k => ?_, ?_⟩
  · have := k .H (by intro q; cases q)
    simp [skupaj, VitC, DVitC, H] at this; omega
  · rintro rfl e he
    cases e <;> first | rfl | exact absurd rfl he

example := (p2_vodik 2).2.2.2.2.2.2 rfl

/-- Naboj 0 levo in 2 desno zahteva natanko dva elektrona desno.
trditev: KEM-SS-2/redoks-reakcije#p2-elektroni
besedilo: »Naboj levo $0$, desno $2$; desno dodamo dva elektrona: $\mathrm{C_6H_8O_6 \rightarrow C_6H_6O_6 + 2\,H^+ + 2\,e^-}$« -/
theorem p2_elektroni : skupaj [(1, VitC)] .q = 0 ∧ skupaj [(1, DVitC), (2, H)] .q = 2 ∧
    ∀ n : ℤ, Urejena [(1, VitC)] [(1, DVitC), (2, H), (n, em)] ↔ n = 2 := by
  refine ⟨rfl, rfl, fun n => ⟨fun h => ?_, ?_⟩⟩
  · have := h .q
    simp [skupaj, VitC, DVitC, H, em] at this; omega
  · rintro rfl e; cases e <;> rfl

/-- Seštevek polreakcij s po dvema elektronoma.
trditev: KEM-SS-2/redoks-reakcije#p2-sestevek
besedilo: »Seštejemo: $\mathrm{C_6H_8O_6 + I_2 \rightarrow C_6H_6O_6 + 2\,I^- + 2\,H^+}$.« -/
theorem p2_sestevek : Urejena [(1, VitC), (1, I2)] [(1, DVitC), (2, Im), (2, H)] := by intro e; cases e <;> rfl

/-! ## Primer 3 -/

/-- Množini iz porabe in iz razmerja 1 : 5 urejene enačbe, masa m = n M.
trditev: KEM-SS-2/redoks-reakcije#p3-formula
besedilo: »$n(\mathrm{MnO_4^-}) = c \cdot V$; iz urejene enačbe $n(\mathrm{Fe^{2+}}) = 5 \cdot n(\mathrm{MnO_4^-})$; $m = n \cdot M$« -/
theorem p3_formula (nMn nFe c V m M : ℝ) (hV : V ≠ 0) (hn : nFe ≠ 0) (hc : c = nMn / V) (e : nMn * (7 - 2) = nFe * (3 - 2)) (hM : M = m / nFe) :
    nMn = c * V ∧ nFe = 5 * nMn ∧ m = nFe * M := by
  refine ⟨by rw [hc]; field_simp, by linarith, by rw [hM]; field_simp⟩

example := p3_formula 1 5 1 1 5 1 one_ne_zero (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Enačba in razmerje 1 : 5.
trditev: KEM-SS-2/redoks-reakcije#p3-razmerje
besedilo: »Najprej enačba. Iz razlage: $\mathrm{MnO_4^- + 5\,Fe^{2+} + 8\,H^+ \rightarrow Mn^{2+} + 5\,Fe^{3+} + 4\,H_2O}$. Razmerje je $1 : 5$.« -/
theorem p3_razmerje : Urejena [(1, MnO4), (5, Fe2), (8, H)] [(1, Mn2), (5, Fe3), (4, H2O)] ∧
    ∀ a b c d e f : ℤ, Urejena [(a, MnO4), (b, Fe2), (c, H)] [(d, Mn2), (e, Fe3), (f, H2O)] → b = 5 * a :=
  ⟨permanganat_zelezo.1, fun a b c d e f h => ((permanganat_zelezo.2 a b c d e f).1 h).1⟩

example := p3_razmerje.2 1 5 8 1 5 4 permanganat_zelezo.1

/-- Množina permanganata.
trditev: KEM-SS-2/redoks-reakcije#p3-permanganat
besedilo: »Množina permanganata: $0{,}0200 \cdot 0{,}0116 = 0{,}000232$, torej $n(\mathrm{MnO_4^-}) = 2{,}32 \cdot 10^{-4}\,\mathrm{mol}$.« -/
theorem p3_permanganat (n : ℝ) (e : n = 0.0200 * (11.6 / 1000)) : (0.0200 * 0.0116 : ℝ) = 0.000232 ∧ n = 2.32 * (10 : ℝ) ^ (-4 : ℤ) := by
  rw [e]; norm_num

example := p3_permanganat 0.000232 (by norm_num)

/-- Množina železa iz enakega števila elektronov.
trditev: KEM-SS-2/redoks-reakcije#p3-zelezo
besedilo: »Vsak permanganat sprejme pet elektronov, vsak železov ion odda enega: $5 \cdot 0{,}000232 = 0{,}00116$, torej $n(\mathrm{Fe^{2+}}) = 1{,}16 \cdot 10^{-3}\,\mathrm{mol}$.« -/
theorem p3_zelezo (nMn nFe : ℝ) (h : nMn = 0.000232) (e : nMn * 5 = nFe * 1) : (5 * 0.000232 : ℝ) = 0.00116 ∧ nFe = 1.16 * (10 : ℝ) ^ (-3 : ℤ) := by
  refine ⟨by norm_num, ?_⟩
  rw [h] at e; norm_num at e ⊢; linarith

example := p3_zelezo 0.000232 0.00116 rfl (by norm_num)

/-- Masa železa.
trditev: KEM-SS-2/redoks-reakcije#p3-masa
besedilo: »Masa: $0{,}00116 \cdot 55{,}85 = 0{,}064786$, torej $m(\mathrm{Fe}) \approx 0{,}0648\,\mathrm{g}$.« -/
theorem p3_masa (m : ℝ) (e : m = 0.00116 * 55.85) : m = 0.064786 ∧ |m - 0.0648| < 0.00005 := by
  have : m = 0.064786 := by rw [e]; norm_num
  exact ⟨this, by rw [this, abs_lt]; norm_num⟩

example := p3_masa 0.064786 (by norm_num)

/-- ≈ 64,8 mg; z razmerjem 1 : 1 bi dobili petkrat manj.
trditev: KEM-SS-2/redoks-reakcije#p3-odgovor
besedilo: »Odgovor: tableta vsebuje okoli $64{,}8\,\mathrm{mg}$ železa. Brez urejene enačbe bi lahko vzeli razmerje $1 : 1$ in dobili petkrat premalo.« -/
theorem p3_odgovor (nMn nFe : ℝ) (h : nMn = 0.0200 * 0.0116) (e : nMn * 5 = nFe * 1) :
    |nFe * 55.85 * 1000 - 64.8| < 0.05 ∧ nFe * 55.85 = 5 * (nMn * 55.85) := by
  have k : nFe = 5 * nMn := by linarith
  refine ⟨?_, by rw [k]; ring⟩
  rw [k, h, abs_lt]; norm_num

example := p3_odgovor (0.0200 * 0.0116) (5 * (0.0200 * 0.0116)) rfl (by norm_num)

/-! ## Primer 4 -/

/-- Oksidacija jodida.
trditev: KEM-SS-2/redoks-reakcije#p4-oksidacija
besedilo: »Oksidacija: $\mathrm{2\,I^- \rightarrow I_2 + 2\,e^-}$.« -/
theorem p4_oksidacija : Urejena [(2, Im)] [(1, I2), (2, em)] := by intro e; cases e <;> rfl

/-- Peroksid: kisik iz −1 v −2; iz ohranitve O, H in naboja sledijo 2 H₂O, 2 H⁺ in dva elektrona.
trditev: KEM-SS-2/redoks-reakcije#p4-redukcija
besedilo: »Redukcija: kisik gre iz $-1$ v $-2$. Dva atoma O dasta desno dve vodi. Ti imata štiri atome H, $\mathrm{H_2O_2}$ le dva, zato levo dodamo $\mathrm{2\,H^+}$. Naboj levo je potem $2$, desno $0$, zato levo dodamo še dva elektrona: $\mathrm{H_2O_2 + 2\,H^+ + 2\,e^- \rightarrow 2\,H_2O}$.« -/
theorem p4_redukcija : (∀ x : ℤ, 2 * 1 + 2 * x = 0 ↔ x = -1) ∧ (∀ x : ℤ, 2 * 1 + x = 0 ↔ x = -2) ∧ H2O2 .H = 2 ∧ 2 * H2O .H = 4 ∧
    skupaj [(1, H2O2), (2, H)] .q = 2 ∧ skupaj [(2, H2O)] .q = 0 ∧ ∀ w h n : ℤ, Urejena [(1, H2O2), (h, H), (n, em)] [(w, H2O)] ↔ w = 2 ∧ h = 2 ∧ n = 2 := by
  refine ⟨by omega, by omega, rfl, rfl, rfl, rfl, fun w h n => ⟨fun k => ?_, ?_⟩⟩
  · have h1 := k .O; have h2 := k .H; have h3 := k .q
    simp [skupaj, H2O2, H, em, H2O] at h1 h2 h3
    omega
  · rintro ⟨rfl, rfl, rfl⟩ e; cases e <;> rfl

/-- Seštevek in naboj 0 na obeh straneh.
trditev: KEM-SS-2/redoks-reakcije#p4-resitev
besedilo: »Elektronov je na obeh straneh po dva, zato le seštejemo: $\mathrm{H_2O_2 + 2\,I^- + 2\,H^+ \rightarrow I_2 + 2\,H_2O}$. Naboj: levo $-2 + 2 = 0$, desno $0$.« -/
theorem p4_resitev : Urejena [(1, H2O2), (2, Im), (2, H)] [(1, I2), (2, H2O)] ∧ skupaj [(1, H2O2), (2, Im), (2, H)] .q = -2 + 2 ∧ (-2 + 2 : ℤ) = 0 ∧
    skupaj [(1, I2), (2, H2O)] .q = 0 := ⟨by intro e; cases e <;> rfl, rfl, rfl, rfl⟩

/-! ## Pogoste napake in povzetek -/

/-- Atomi so urejeni, naboj (1 in 2) pa ne.
trditev: KEM-SS-2/redoks-reakcije#napaka-naboj
besedilo: »Zapis $\mathrm{Cu + Ag^+ \rightarrow Cu^{2+} + Ag}$ ima na obeh straneh enake atome, a naboj levo je $1$, desno $2$« -/
theorem napaka_naboj : (∀ e, e ≠ .q → skupaj [(1, Cu), (1, Ag1)] e = skupaj [(1, Cu2), (1, Ag)] e) ∧ skupaj [(1, Cu), (1, Ag1)] .q = 1 ∧
    skupaj [(1, Cu2), (1, Ag)] .q = 2 ∧ ¬ Urejena [(1, Cu), (1, Ag1)] [(1, Cu2), (1, Ag)] := by
  refine ⟨fun e he => ?_, rfl, rfl, fun h => ?_⟩
  · cases e <;> first | rfl | exact absurd rfl he
  · have := h .q; exact absurd this (by decide)

example := napaka_naboj.1 El.Cu (by intro h; cases h)

/-- Polreakcija železa.
trditev: KEM-SS-2/redoks-reakcije#povzetek-polreakcija
besedilo: »$\mathrm{Fe^{2+} \rightarrow Fe^{3+} + e^-}$.« -/
theorem povzetek_polreakcija : Urejena [(1, Fe2)] [(1, Fe3), (1, em)] := by intro e; cases e <;> rfl

/-- Povzetek: enačba in razmerje za titracijo.
trditev: KEM-SS-2/redoks-reakcije#povzetek-permanganat
besedilo: »Permanganat in železo: $\mathrm{MnO_4^- + 5\,Fe^{2+} + 8\,H^+ \rightarrow Mn^{2+} + 5\,Fe^{3+} + 4\,H_2O}$, razmerje $1 : 5$ za titracijo.« -/
theorem povzetek_permanganat : Urejena [(1, MnO4), (5, Fe2), (8, H)] [(1, Mn2), (5, Fe3), (4, H2O)] ∧
    ∀ nMn nFe : ℚ, nMn * (7 - 2) = nFe * (3 - 2) → nFe = 5 * nMn := ⟨permanganat_zelezo.1, fun _ _ h => by linarith⟩

example := povzetek_permanganat.2 1 5 (by norm_num)

/-! ## Preveri se -/

/-- Peroksid: x = −1 (H +1), v vodi −2, v O₂ 0.
trditev: KEM-SS-2/redoks-reakcije#k2-peroksid
besedilo: »kisik v njej gre iz $-1$ hkrati v $-2$ in v $0$. Oksidacijska števila se spremenijo.« -/
theorem k2_peroksid (x y z : ℤ) (h1 : 2 * 1 + 2 * x = 0) (h2 : 2 * 1 + y = 0) (h3 : 2 * z = 0) : x = -1 ∧ y = -2 ∧ z = 0 ∧ y < x ∧ x < z := by omega

example := k2_peroksid (-1) (-2) 0 (by norm_num) (by norm_num) (by norm_num)

/-- Za H⁺, OH⁻ in H₂O dajo pravila (H +1) isto oksidacijsko število kisika −2.
trditev: KEM-SS-2/redoks-reakcije#k2-razlaga
besedilo: »ostanejo vsa oksidacijska števila enaka (H $+1$, O $-2$), prenese se proton, ne elektron.« -/
theorem k2_razlaga (hp x y : ℤ) (h1 : hp = 1) (h2 : x + 1 = -1) (h3 : 2 * 1 + y = 0) : hp = 1 ∧ x = -2 ∧ y = -2 := by omega

example := k2_razlaga 1 (-2) (-2) rfl (by norm_num) (by norm_num)

/-- Mangan iz +7 v +2 je pet korakov, ne sedem.
trditev: KEM-SS-2/redoks-reakcije#k4-sedem
besedilo: »$+7$ je oksidacijsko število mangana na začetku, ne sprememba. Šteje premik od $+7$ do $+2$.« -/
theorem k4_sedem (x : ℤ) (h : x + 4 * (-2) = -1) : x = 7 ∧ x - 2 = 5 ∧ x - 2 ≠ 7 := by omega

example := k4_sedem 7 (by norm_num)

/-- Pet elektronov; polreakcija je urejena.
trditev: KEM-SS-2/redoks-reakcije#k4-razlaga
besedilo: »Mangan gre iz $+7$ v $+2$, kar je pet korakov: $\mathrm{MnO_4^- + 8\,H^+ + 5\,e^- \rightarrow Mn^{2+} + 4\,H_2O}$.« -/
theorem k4_razlaga : (7 : ℤ) - 2 = 5 ∧ ∀ n : ℤ, Urejena [(1, MnO4), (8, H), (n, em)] [(1, Mn2), (4, H2O)] ↔ n = 5 := by
  refine ⟨rfl, fun n => ⟨fun h => ?_, ?_⟩⟩
  · have := h .q
    simp [skupaj, MnO4, H, em, Mn2, H2O] at this; omega
  · rintro rfl e; cases e <;> rfl

/-- Aluminij iz 0 v +3 odda tri elektrone.
trditev: KEM-SS-2/redoks-reakcije#k5-aluminij
besedilo: »Aluminij gre iz $0$ v $+3$ in odda tri elektrone; ti so pravilno desno.« -/
theorem k5_aluminij : (3 : ℤ) - 0 = 3 ∧ Urejena [(1, Al)] [(1, Al3), (3, em)] := ⟨rfl, by intro e; cases e <;> rfl⟩

/-- Bakrov ion sprejme dva elektrona.
trditev: KEM-SS-2/redoks-reakcije#k5-baker
besedilo: »Bakrov ion sprejme dva elektrona; ti so pravilno levo.« -/
theorem k5_baker (n : ℤ) : Urejena [(1, Cu2), (n, em)] [(1, Cu)] ↔ n = 2 := by
  constructor
  · intro h
    have := h .q
    simp [skupaj, Cu2, em, Cu] at this; omega
  · rintro rfl e; cases e <;> rfl

/-- Atomi se ujemajo, naboja 2 in 3 pa ne.
trditev: KEM-SS-2/redoks-reakcije#k5-naboj
besedilo: »Atomi se res ujemajo, naboj pa ne: levo $2$, desno $3$.« -/
theorem k5_naboj : (∀ e, e ≠ .q → skupaj [(1, Al), (1, Cu2)] e = skupaj [(1, Al3), (1, Cu)] e) ∧ skupaj [(1, Al), (1, Cu2)] .q = 2 ∧ skupaj [(1, Al3), (1, Cu)] .q = 3 := by
  refine ⟨fun e he => ?_, rfl, rfl⟩
  cases e <;> first | rfl | exact absurd rfl he

example := k5_naboj.1 El.Al (by intro h; cases h)

/-- 3 oddani, 2 sprejeta elektrona: faktorja 2 in 3 (najmanjša), enačba 2 Al + 3 Cu²⁺.
trditev: KEM-SS-2/redoks-reakcije#k5-razlaga
besedilo: »Oddanih elektronov je $3$, sprejetih $2$. Prvo polreakcijo pomnožimo z $2$, drugo s $3$: $\mathrm{2\,Al + 3\,Cu^{2+} \rightarrow 2\,Al^{3+} + 3\,Cu}$.« -/
theorem k5_razlaga : (∀ a b : ℤ, a * 3 = b * 2 ↔ ∃ k, a = 2 * k ∧ b = 3 * k) ∧ Urejena [(2, Al), (3, Cu2)] [(2, Al3), (3, Cu)] := by
  refine ⟨fun a b => ⟨fun h => ⟨b / 3, by omega⟩, ?_⟩, by intro e; cases e <;> rfl⟩
  rintro ⟨k, rfl, rfl⟩; ring

/-- 0,2 mmol je permanganata, železa je petkrat več.
trditev: KEM-SS-2/redoks-reakcije#k6-permanganat
besedilo: »To je množina permanganata. En ion $\mathrm{MnO_4^-}$ oksidira pet ionov $\mathrm{Fe^{2+}}$.« -/
theorem k6_permanganat (nMn nFe : ℝ) (h : nMn = 0.0200 * 10.0) (e : nMn * 5 = nFe * 1) : nMn = 0.2 ∧ nFe = 5 * nMn ∧ nFe ≠ nMn := by
  have a : nMn = 0.2 := by rw [h]; norm_num
  refine ⟨a, by linarith, fun k => ?_⟩
  rw [k, a] at e; norm_num at e

example := k6_permanganat 0.2 1 (by norm_num) (by norm_num)

/-- 0,04 dobiš z deljenjem s 5 namesto množenjem.
trditev: KEM-SS-2/redoks-reakcije#k6-obrnjeno
besedilo: »Razmerje si obrnil: železovih ionov je petkrat več kot permanganata, ne petkrat manj.« -/
theorem k6_obrnjeno (nMn nFe : ℝ) (h : nMn = 0.0200 * 10.0) (e : nMn * 5 = nFe * 1) : nMn / 5 = 0.04 ∧ nFe = 5 * nMn ∧ nFe ≠ nMn / 5 := by
  have a : nMn = 0.2 := by rw [h]; norm_num
  refine ⟨by rw [a]; norm_num, by linarith, fun k => ?_⟩
  rw [k, a] at e; norm_num at e

example := k6_obrnjeno 0.2 1 (by norm_num) (by norm_num)

/-- 1,00 mmol Fe²⁺.
trditev: KEM-SS-2/redoks-reakcije#k6-razlaga
besedilo: »$n(\mathrm{MnO_4^-}) = 0{,}0200\,\mathrm{mol/L} \cdot 0{,}0100\,\mathrm{L} = 2{,}00 \cdot 10^{-4}\,\mathrm{mol}$, $n(\mathrm{Fe^{2+}}) = 5 \cdot 2{,}00 \cdot 10^{-4}\,\mathrm{mol} = 1{,}00 \cdot 10^{-3}\,\mathrm{mol} = 1{,}00\,\mathrm{mmol}$.« -/
theorem k6_razlaga (nMn nFe : ℝ) (h : nMn = 0.0200 * 0.0100) (e : nMn * 5 = nFe * 1) :
    nMn = 2.00 * (10 : ℝ) ^ (-4 : ℤ) ∧ nFe = 5 * (2.00 * (10 : ℝ) ^ (-4 : ℤ)) ∧ nFe = 1.00 * (10 : ℝ) ^ (-3 : ℤ) ∧ 1000 * nFe = 1.00 := by
  have a : nMn = 0.0002 := by rw [h]; norm_num
  have b : nFe = 0.001 := by rw [a] at e; norm_num at e ⊢; linarith
  refine ⟨by rw [a]; norm_num, by rw [b]; norm_num, by rw [b]; norm_num, by rw [b]; norm_num⟩

example := k6_razlaga 0.0002 0.001 (by norm_num) (by norm_num)

/-- 0,70 bi dalo sedem elektronov na ion, pravilno je pet.
trditev: KEM-SS-2/redoks-reakcije#k7-sedem
besedilo: »Mangan ne gre do $0$: iz $+7$ preide v $+2$, kar je $5$ elektronov na ion.« -/
theorem k7_sedem : (0.10 * 7 : ℝ) = 0.70 ∧ (7 : ℤ) - 2 = 5 ∧ (0.10 * 7 : ℝ) ≠ 0.10 * 5 := by norm_num

/-- 0,20 bi dalo končno oksidacijsko število 2.
trditev: KEM-SS-2/redoks-reakcije#k7-dva
besedilo: »$2$ je končno oksidacijsko število mangana, ne število sprejetih elektronov.« -/
theorem k7_dva : (0.10 * 2 : ℝ) = 0.20 ∧ (0.10 * 2 : ℝ) ≠ 0.10 * (7 - 2) := by norm_num

/-- 0,10 mol · 5 = 0,50 mol elektronov.
trditev: KEM-SS-2/redoks-reakcije#k7-razlaga
besedilo: »Mangan preide iz $+7$ v $+2$: vsak ion sprejme $5$ elektronov, $0{,}10\,\mathrm{mol} \cdot 5 = 0{,}50\,\mathrm{mol}$ elektronov.« -/
theorem k7_razlaga (n ne : ℝ) (h : n = 0.10) (e : ne = n * (7 - 2)) : ne = 0.10 * 5 ∧ (0.10 * 5 : ℝ) = 0.50 := by
  subst h; rw [e]; norm_num

example := k7_razlaga 0.10 0.5 rfl (by norm_num)

end Evklid.Lekcije.KEM_SS_2.RedoksReakcije
