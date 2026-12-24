/-
vir: content/lessons/KEM-TEK-SS/redoks-reakcije-in-elektrokemija.md
sha256: 6361b653c15e88ed247b9a8e170d15dfeff01a38b5d5db98cc51af4d66f82abf
Model: potenciali in napetosti (V), množine (mol), koncentracije (mol/L), prostornine (L), mase (g) in molske mase (g/mol) so realna števila; enote so izpuščene, mL → L je faktor 1/1000.
Delec je preslikava elementov v število atomov skupaj z nabojem `q` (elektron ima q = −1); enačba je urejena, če ohranja atome vsakega elementa in naboj. `Par` so redoks pari lekcije,
`E` njihovi standardni potenciali (podatki), `clen k a` je napetost člena s katodo k in anodo a. »Reakcija poteka sama« (pri standardnih pogojih) pomeni pozitivno napetost, »močnejši
reducent« manjši potencial. Energija prenesenih elektronov je naboj krat napetost. Oksidacijsko število: vsota je naboj delca, kisik −2 (v peroksidu −1), vodik +1.
Zaokrožene vrednosti (tudi pri »=«) so dokazane z mejo pol enote zadnjega mesta.
Ni v Leanu: vrednosti potencialov in napetosti baterij (podatki), da ima litij najmanjši potencial med vsemi kovinami, da reakcije potečejo in kaj nastane, solni most, pola elektrod in smer
elektronov, zapis člena, gradnja akumulatorja, vpliv koncentracij na potencial, oksidacija z definicijami oksidanta in reducenta, folija in plomba, srebrna verižica, rja, risbe, vprašanja.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_TEK_SS.RedoksReakcijeInElektrokemija

/-- Elementi in naboj q. -/
inductive El | H | O | S | Mn | Fe | Ni | Cu | Zn | Ag | q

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
/-- Hidroksidni ion OH⁻. -/
def OH : Delec | .H => 1 | .O => 1 | .q => -1 | _ => 0
/-- Voda. -/
def H2O : Delec | .H => 2 | .O => 1 | _ => 0
/-- Vodikov peroksid. -/
def H2O2 : Delec | .H => 2 | .O => 2 | _ => 0
/-- Kisik. -/
def O2 : Delec | .O => 2 | _ => 0
/-- Permanganatni ion. -/
def MnO4 : Delec | .Mn => 1 | .O => 4 | .q => -1 | _ => 0
/-- Ion Mn²⁺. -/
def Mn2 : Delec | .Mn => 1 | .q => 2 | _ => 0
/-- Manganov dioksid. -/
def MnO2 : Delec | .Mn => 1 | .O => 2 | _ => 0
/-- Sulfitni ion. -/
def SO3 : Delec | .S => 1 | .O => 3 | .q => -2 | _ => 0
/-- Sulfatni ion. -/
def SO4 : Delec | .S => 1 | .O => 4 | .q => -2 | _ => 0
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
/-- Nikelj. -/
def Ni : Delec | .Ni => 1 | _ => 0
/-- Ion Ni²⁺. -/
def Ni2 : Delec | .Ni => 1 | .q => 2 | _ => 0
/-- Ion Fe²⁺. -/
def Fe2 : Delec | .Fe => 1 | .q => 2 | _ => 0
/-- Ion Fe³⁺. -/
def Fe3 : Delec | .Fe => 1 | .q => 3 | _ => 0

/-- Redoks pari lekcije: Li⁺/Li, Zn²⁺/Zn, Fe²⁺/Fe, Ni²⁺/Ni, 2H⁺/H₂, Cu²⁺/Cu, Fe³⁺/Fe²⁺, Ag⁺/Ag. -/
inductive Par | Li | Zn | Fe | Ni | H | Cu | Fe3 | Ag

/-- Standardni potenciali iz lekcije (V). -/
noncomputable def E : Par → ℝ
  | .Li => -3.04
  | .Zn => -0.76
  | .Fe => -0.44
  | .Ni => -0.26
  | .H => 0
  | .Cu => 0.34
  | .Fe3 => 0.77
  | .Ag => 0.80

/-- Napetost člena s katodo k in anodo a. -/
noncomputable def clen (k a : Par) : ℝ := E k - E a

/-- Vsota dveh polreakcij z enakim številom elektronov (n na desni prve, n na levi druge) je urejena enačba brez elektronov.
pomozno -/
theorem sestevek (L D L' D' : List (ℤ × Delec)) (n : ℤ) (h : Urejena L (D ++ [(n, em)])) (h' : Urejena (L' ++ [(n, em)]) D') : Urejena (L ++ L') (D ++ D') := by
  intro e
  have a := h e; have b := h' e
  simp only [skupaj, List.map_append, List.sum_append, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] at a b ⊢
  linarith

/-! ## Uvod in urejanje -/

/-- Napetosti zaporedno vezanih členov se seštejejo (n · 1,10): 3,7 V dosežemo natanko z n ≥ 4 členi.
trditev: KEM-TEK-SS/redoks-reakcije-in-elektrokemija#uvod
besedilo: »Trije dajo $3{,}30\,\mathrm{V}$, kar je premalo, štirje pa $4{,}40\,\mathrm{V}$« -/
theorem uvod : (3 * 1.10 : ℝ) = 3.30 ∧ (3.30 : ℝ) < 3.7 ∧ (4 * 1.10 : ℝ) = 4.40 ∧ ∀ n : ℕ, 3.7 ≤ (n : ℝ) * 1.10 ↔ 4 ≤ n := by
  refine ⟨by norm_num, by norm_num, by norm_num, fun n => ⟨fun h => ?_, fun h => ?_⟩⟩
  · by_contra q
    have : (n : ℝ) ≤ 3 := by exact_mod_cast (by omega : n ≤ 3)
    linarith
  · have : (4 : ℝ) ≤ n := by exact_mod_cast h
    linarith

/-- Atomi so urejeni, naboj je levo 1, desno 2, zato enačba ni urejena.
trditev: KEM-TEK-SS/redoks-reakcije-in-elektrokemija#neurejena
besedilo: »Enačba $\mathrm{Cu + Ag^+ \rightarrow Cu^{2+} + Ag}$ ima atome urejene, a levo je naboj $+1$, desno $+2$. Zato je napačna.« -/
theorem neurejena : (∀ e, e ≠ .q → skupaj [(1, Cu), (1, Ag1)] e = skupaj [(1, Cu2), (1, Ag)] e) ∧ skupaj [(1, Cu), (1, Ag1)] .q = 1 ∧ skupaj [(1, Cu2), (1, Ag)] .q = 2 ∧
    ¬ Urejena [(1, Cu), (1, Ag1)] [(1, Cu2), (1, Ag)] := by
  refine ⟨?_, rfl, rfl, fun h => absurd (h .q) (by decide)⟩
  intro e h; cases e <;> first | rfl | exact absurd rfl h

example := neurejena.1 El.Cu (by intro h; cases h)

/-- pomozno -/
theorem sulfit_p : Urejena [(2, MnO4), (3, SO3), (1, H2O)] [(2, MnO2), (3, SO4), (2, OH)] ∧ ∀ a b c d e' f : ℤ, Urejena [(a, MnO4), (b, SO3), (c, H2O)] [(d, MnO2), (e', SO4), (f, OH)] ↔
    ∃ k : ℤ, a = 2 * k ∧ b = 3 * k ∧ c = 1 * k ∧ d = 2 * k ∧ e' = 3 * k ∧ f = 2 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c d e' f => ⟨fun h => ?_, ?_⟩⟩
  · have hMn := h .Mn
    have hS := h .S
    have hO := h .O
    have hH := h .H
    have hq := h .q
    simp [skupaj, MnO4, SO3, H2O, MnO2, SO4, OH] at hMn hS hO hH hq
    exact ⟨c, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl, rfl, rfl, rfl⟩ e
    cases e <;> simp [skupaj, MnO4, SO3, H2O, MnO2, SO4, OH] <;> ring

/-- Urejena enačba (vsaka druga ureditev je večkratnik) in naboj na obeh straneh.
trditev: KEM-TEK-SS/redoks-reakcije-in-elektrokemija#sulfit
besedilo: »$\mathrm{2\,MnO_4^- + 3\,SO_3^{2-} + H_2O \rightarrow 2\,MnO_2 + 3\,SO_4^{2-} + 2\,OH^-}$. Na koncu vedno preveri atome in naboj: tu je naboj levo $-8$ in desno $-8$.« -/
theorem sulfit : (Urejena [(2, MnO4), (3, SO3), (1, H2O)] [(2, MnO2), (3, SO4), (2, OH)] ∧ ∀ a b c d e' f : ℤ, Urejena [(a, MnO4), (b, SO3), (c, H2O)] [(d, MnO2), (e', SO4), (f, OH)] ↔
      ∃ k : ℤ, a = 2 * k ∧ b = 3 * k ∧ c = 1 * k ∧ d = 2 * k ∧ e' = 3 * k ∧ f = 2 * k) ∧
    skupaj [(2, MnO4), (3, SO3), (1, H2O)] .q = -8 ∧ skupaj [(2, MnO2), (3, SO4), (2, OH)] .q = -8 := ⟨sulfit_p, rfl, rfl⟩

/-! ## Galvanski člen in potenciali -/

/-- Oksidacija na anodi: atomi in naboj so ohranjeni natanko z dvema elektronoma.
trditev: KEM-TEK-SS/redoks-reakcije-in-elektrokemija#anoda
besedilo: »$\mathrm{Zn \rightarrow Zn^{2+} + 2\,e^-}$« -/
theorem anoda (n : ℤ) : Urejena [(1, Zn)] [(1, Zn2), (n, em)] ↔ n = 2 := by
  constructor
  · intro h; have := h .q; simp [skupaj, Zn, Zn2, em] at this; omega
  · rintro rfl e; cases e <;> rfl

/-- Redukcija na katodi: atomi in naboj so ohranjeni natanko z dvema elektronoma.
trditev: KEM-TEK-SS/redoks-reakcije-in-elektrokemija#katoda
besedilo: »$\mathrm{Cu^{2+} + 2\,e^- \rightarrow Cu}$« -/
theorem katoda (n : ℤ) : Urejena [(1, Cu2), (n, em)] [(1, Cu)] ↔ n = 2 := by
  constructor
  · intro h; have := h .q; simp [skupaj, Cu, Cu2, em] at this; omega
  · rintro rfl e; cases e <;> rfl

/-- Člen iz para p in vodikove elektrode (potencial 0) ima napetost E(p); absolutni potencial φ je določen le do konstante c, napetost med dvema elektrodama pa ne.
trditev: KEM-TEK-SS/redoks-reakcije-in-elektrokemija#vodikova
besedilo: »Potenciala ene same elektrode ne moremo izmeriti, merimo le napetost med dvema. Zato vse elektrode primerjamo z isto: **standardna vodikova elektroda** ima po dogovoru $E^\circ = 0{,}00\,\mathrm{V}$. **Standardni potencial** $E^\circ$ redoks para je napetost člena iz tega para in vodikove elektrode« -/
theorem vodikova : E .H = 0 ∧ (∀ p, clen p .H = E p) ∧ ∀ (φ : Par → ℝ) (c : ℝ) (k a : Par), (φ k + c) - (φ a + c) = φ k - φ a := by
  refine ⟨rfl, fun p => ?_, fun φ c k a => by ring⟩
  simp [clen, E]

/-- Napetost člena je pozitivna natanko tedaj, ko ima katoda večji potencial od anode.
trditev: KEM-TEK-SS/redoks-reakcije-in-elektrokemija#vecji-potencial
besedilo: »V členu je zato katoda par z večjim potencialom, anoda par z manjšim:« -/
theorem vecji_potencial (k a : Par) : 0 < clen k a ↔ E a < E k := sub_pos

/-- Potenciala Ek, Ea sta merjena proti isti vodikovi elektrodi (φH); napetost U med katodo in anodo je njuna razlika.
trditev: KEM-TEK-SS/redoks-reakcije-in-elektrokemija#napetost
besedilo: »\Delta E^\circ = E^\circ_\mathrm{katoda} - E^\circ_\mathrm{anoda}« -/
theorem napetost {φk φa φH Ek Ea U : ℝ} (hk : Ek = φk - φH) (ha : Ea = φa - φH) (hU : U = φk - φa) : U = Ek - Ea := by rw [hk, ha, hU]; ring

example := napetost (φk := 5) (φa := 3) (φH := 1) (Ek := 4) (Ea := 2) (U := 2) (by norm_num) (by norm_num) (by norm_num)

/-- trditev: KEM-TEK-SS/redoks-reakcije-in-elektrokemija#zn-cu
besedilo: »Za cink in baker: $\Delta E^\circ = 0{,}34 - (-0{,}76) = 1{,}10$, torej $1{,}10\,\mathrm{V}$« -/
theorem zn_cu : clen .Cu .Zn = 0.34 - (-0.76) ∧ (0.34 - (-0.76) : ℝ) = 1.10 := ⟨rfl, by norm_num⟩

/-- z elektronov z nabojem e₀ pri napetosti U opravi delo z·e₀·U: na elektron večja napetost da več dela; pri dvakratniku polreakcije je elektronov in dela dvakrat več,
delo na elektron in napetost sta enaka.
trditev: KEM-TEK-SS/redoks-reakcije-in-elektrokemija#energija
besedilo: »Čim večja je, tem več električnega dela opravi vsak preneseni elektron, saj je potencial energija na enoto naboja. Ko polreakcijo pomnožiš z 2, se prenese dvakrat več elektronov, energija na elektron pa ostane enaka« -/
theorem energija {z e₀ U U' : ℝ} (hz : 0 < z) (he : 0 < e₀) : (U < U' ↔ z * e₀ * U / z < z * e₀ * U' / z) ∧ 2 * z * e₀ * U = 2 * (z * e₀ * U) ∧
    2 * z * e₀ * U / (2 * z) = z * e₀ * U / z ∧ 2 * z * e₀ * U / (2 * z * e₀) = U := by
  have a : ∀ V : ℝ, z * e₀ * V / z = e₀ * V := fun V => by field_simp
  refine ⟨by rw [a, a]; exact (mul_lt_mul_iff_right₀ he).symm, by ring, ?_, ?_⟩ <;> field_simp

example := energija (z := 1) (e₀ := 1) (U := 1) (U' := 2) one_pos one_pos

/-- pomozno -/
theorem cu_ag_p : Urejena [(1, Cu), (2, Ag1)] [(1, Cu2), (2, Ag)] ∧ ∀ a b c d : ℤ, Urejena [(a, Cu), (b, Ag1)] [(c, Cu2), (d, Ag)] ↔
    ∃ k : ℤ, a = 1 * k ∧ b = 2 * k ∧ c = 1 * k ∧ d = 2 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c d => ⟨fun h => ?_, ?_⟩⟩
  · have hCu := h .Cu
    have hAg := h .Ag
    have hq := h .q
    simp [skupaj, Cu, Ag1, Cu2, Ag] at hCu hAg hq
    exact ⟨a, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl, rfl⟩ e
    cases e <;> simp [skupaj, Cu, Ag1, Cu2, Ag] <;> ring

/-- Baker ima manjši potencial od srebra, napetost je pozitivna, enačba urejena.
trditev: KEM-TEK-SS/redoks-reakcije-in-elektrokemija#cu-ag
besedilo: »Zgodi se. Baker ima manjši potencial, zato je anoda: $\Delta E^\circ = 0{,}80 - 0{,}34 = 0{,}46$, torej $0{,}46\,\mathrm{V} > 0$. Na žici rastejo srebrni kristalčki, raztopina postaja modra: $\mathrm{Cu + 2\,Ag^+ \rightarrow Cu^{2+} + 2\,Ag}$.« -/
theorem cu_ag : E .Cu < E .Ag ∧ clen .Ag .Cu = 0.80 - 0.34 ∧ (0.80 - 0.34 : ℝ) = 0.46 ∧ 0 < clen .Ag .Cu ∧ Urejena [(1, Cu), (2, Ag1)] [(1, Cu2), (2, Ag)] := by
  refine ⟨by norm_num [E], rfl, by norm_num, by norm_num [clen, E], cu_ag_p.1⟩

/-! ## Primer 1: nikelj in srebro -/

/-- Od obeh možnih členov ima pozitivno napetost le tisti z nikljem kot anodo.
trditev: KEM-TEK-SS/redoks-reakcije-in-elektrokemija#p1-anoda
besedilo: »Nikelj ima manjši potencial, zato je močnejši reducent in se oksidira: nikljeva elektroda je anoda, srebrna katoda.« -/
theorem p1_anoda : E .Ni < E .Ag ∧ 0 < clen .Ag .Ni ∧ ¬ 0 < clen .Ni .Ag := by norm_num [clen, E]

/-- trditev: KEM-TEK-SS/redoks-reakcije-in-elektrokemija#p1-napetost
besedilo: »$\Delta E^\circ = 0{,}80 - (-0{,}26) = 1{,}06$, torej $1{,}06\,\mathrm{V}$.« -/
theorem p1_napetost : clen .Ag .Ni = 0.80 - (-0.26) ∧ (0.80 - (-0.26) : ℝ) = 1.06 := ⟨rfl, by norm_num⟩

/-- Polreakciji; elektronov je enako (1·2 = m·1) natanko za m = 2.
trditev: KEM-TEK-SS/redoks-reakcije-in-elektrokemija#p1-polreakciji
besedilo: »Polreakciji: $\mathrm{Ni \rightarrow Ni^{2+} + 2\,e^-}$ in $\mathrm{Ag^+ + e^- \rightarrow Ag}$. Drugo pomnožimo z 2, da je elektronov enako.« -/
theorem p1_polreakciji : Urejena [(1, Ni)] [(1, Ni2), (2, em)] ∧ Urejena [(1, Ag1), (1, em)] [(1, Ag)] ∧ Urejena [(2 * 1, Ag1), (2 * 1, em)] [(2 * 1, Ag)] ∧ ∀ m : ℤ, m * 1 = 2 ↔ m = 2 :=
  ⟨by intro e; cases e <;> rfl, by intro e; cases e <;> rfl, by intro e; cases e <;> rfl, by omega⟩

/-- Seštevek polreakcij z dvema elektronoma; napetost iz energije na elektron ostane pri podvojeni polreakciji enaka.
trditev: KEM-TEK-SS/redoks-reakcije-in-elektrokemija#p1-skupaj
besedilo: »Skupaj: $\mathrm{Ni + 2\,Ag^+ \rightarrow Ni^{2+} + 2\,Ag}$. Potenciala srebra ne pomnožimo z 2, ker je energija na elektron enaka.« -/
theorem p1_skupaj {e₀ : ℝ} (he : 0 < e₀) : Urejena [(1, Ni), (2, Ag1)] [(1, Ni2), (2, Ag)] ∧ 2 * e₀ * E .Ag / 2 = 1 * e₀ * E .Ag / 1 ∧ 2 * e₀ * E .Ag / (2 * e₀) = E .Ag :=
  ⟨sestevek [(1, Ni)] [(1, Ni2)] [(2, Ag1)] [(2, Ag)] 2 p1_polreakciji.1 p1_polreakciji.2.2.1, by ring, by field_simp⟩

example := p1_skupaj one_pos

/-- trditev: KEM-TEK-SS/redoks-reakcije-in-elektrokemija#p1-odgovor
besedilo: »anoda je nikelj, $\Delta E^\circ = 1{,}06\,\mathrm{V}$« -/
theorem p1_odgovor : 0 < clen .Ag .Ni ∧ ¬ 0 < clen .Ni .Ag ∧ clen .Ag .Ni = 1.06 := by norm_num [clen, E]

/-! ## Primer 2: permanganat in vodikov peroksid -/

/-- Oksidacijska števila iz naboja: Mn v MnO₄⁻ je +7 (v Mn²⁺ +2), O v H₂O₂ je −1; molekula odda 2·(0 − (−1)) = 2 elektrona.
trditev: KEM-TEK-SS/redoks-reakcije-in-elektrokemija#p2-stevila
besedilo: »Oksidacijska števila: Mn pade s $+7$ na $+2$ (redukcija, 5 elektronov). Kisik v $\mathrm{H_2O_2}$ naraste z $-1$ na $0$; ker sta v molekuli dva atoma O, molekula odda 2 elektrona.« -/
theorem p2_stevila (x y : ℤ) : (x + 4 * (-2) = -1 ↔ x = 7) ∧ (7 - 2 : ℤ) = 5 ∧ (2 * 1 + 2 * y = 0 ↔ y = -1) ∧ 2 * (0 - (-1) : ℤ) = 2 := by omega

/-- Štiri vode, osem H⁺ in pet elektronov so natanko določeni z ohranitvijo O, H in naboja.
trditev: KEM-TEK-SS/redoks-reakcije-in-elektrokemija#p2-redukcija
besedilo: »Redukcija: $\mathrm{MnO_4^- + 8\,H^+ + 5\,e^- \rightarrow Mn^{2+} + 4\,H_2O}$. Štiri atome O smo vezali v vodo, osem H smo dodali kot $\mathrm{H^+}$, naboj levo $-1 + 8 - 5 = +2$ je enak desnemu.« -/
theorem p2_redukcija : (∀ h n w : ℤ, Urejena [(1, MnO4), (h, H), (n, em)] [(1, Mn2), (w, H2O)] ↔ h = 8 ∧ n = 5 ∧ w = 4) ∧ skupaj [(1, MnO4), (8, H), (5, em)] .q = -1 + 8 - 5 ∧
    (-1 + 8 - 5 : ℤ) = 2 ∧ skupaj [(1, Mn2), (4, H2O)] .q = 2 := by
  refine ⟨fun h n w => ⟨fun k => ?_, ?_⟩, rfl, rfl, rfl⟩
  · have a := k .O; have b := k .H; have c := k .q
    simp [skupaj, MnO4, H, em, Mn2, H2O] at a b c
    omega
  · rintro ⟨rfl, rfl, rfl⟩ e; cases e <;> rfl

/-- trditev: KEM-TEK-SS/redoks-reakcije-in-elektrokemija#p2-oksidacija
besedilo: »Oksidacija: $\mathrm{H_2O_2 \rightarrow O_2 + 2\,H^+ + 2\,e^-}$.« -/
theorem p2_oksidacija : Urejena [(1, H2O2)] [(1, O2), (2, H), (2, em)] := by intro e; cases e <;> rfl

/-- Najmanjši skupni večkratnik; elektronov je enako (5m = 2n) natanko za m = 2k, n = 5k, najmanj 2 in 5.
trditev: KEM-TEK-SS/redoks-reakcije-in-elektrokemija#p2-veckratnik
besedilo: »Najmanjši skupni večkratnik 5 in 2 je 10: redukcijo pomnožimo z 2, oksidacijo s 5.« -/
theorem p2_veckratnik : Nat.lcm 5 2 = 10 ∧ (5 * 2 = 10 ∧ 2 * 5 = 10) ∧ ∀ m n : ℕ, 5 * m = 2 * n ↔ ∃ k, m = 2 * k ∧ n = 5 * k := by
  refine ⟨by decide, by decide, fun m n => ⟨fun h => ⟨m / 2, by omega, by omega⟩, ?_⟩⟩
  rintro ⟨k, rfl, rfl⟩; ring

/-- Dvakratna redukcija in petkratna oksidacija imata po 10 elektronov; njun seštevek je urejen.
trditev: KEM-TEK-SS/redoks-reakcije-in-elektrokemija#p2-sestevek
besedilo: »Seštejemo: $\mathrm{2\,MnO_4^- + 16\,H^+ + 5\,H_2O_2 \rightarrow 2\,Mn^{2+} + 8\,H_2O + 5\,O_2 + 10\,H^+}$.« -/
theorem p2_sestevek : Urejena [(2 * 1, MnO4), (2 * 8, H), (2 * 5, em)] [(2 * 1, Mn2), (2 * 4, H2O)] ∧ Urejena [(5 * 1, H2O2)] [(5 * 1, O2), (5 * 2, H), (5 * 2, em)] ∧
    Urejena [(2, MnO4), (16, H), (5, H2O2)] [(2, Mn2), (8, H2O), (5, O2), (10, H)] := by
  refine ⟨?_, ?_, ?_⟩ <;> intro e <;> cases e <;> rfl

/-- Odštejemo 10 H⁺ na obeh straneh (16 − 10 = 6); enačba je urejena, koeficienti nimajo skupnega delitelja.
trditev: KEM-TEK-SS/redoks-reakcije-in-elektrokemija#p2-odgovor
besedilo: »$\mathrm{2\,MnO_4^- + 5\,H_2O_2 + 6\,H^+ \rightarrow 2\,Mn^{2+} + 5\,O_2 + 8\,H_2O}$.« -/
theorem p2_odgovor : Urejena [(2, MnO4), (5, H2O2), (6, H)] [(2, Mn2), (5, O2), (8, H2O)] ∧ (16 - 10 : ℤ) = 6 ∧
    (∀ e, skupaj [(2, MnO4), (16, H), (5, H2O2)] e - 10 * H e = skupaj [(2, MnO4), (5, H2O2), (6, H)] e) ∧ Nat.gcd 2 5 = 1 := by
  refine ⟨?_, rfl, ?_, by decide⟩ <;> intro e <;> cases e <;> rfl

/-- trditev: KEM-TEK-SS/redoks-reakcije-in-elektrokemija#p2-naboj
besedilo: »Preizkus naboja: levo $2 \cdot (-1) + 6 = 4$, desno $2 \cdot 2 = 4$. Ujema se.« -/
theorem p2_naboj : skupaj [(2, MnO4), (5, H2O2), (6, H)] .q = 2 * (-1) + 6 ∧ (2 * (-1) + 6 : ℤ) = 4 ∧ skupaj [(2, Mn2), (5, O2), (8, H2O)] .q = 2 * 2 ∧ (2 * 2 : ℤ) = 4 := ⟨rfl, rfl, rfl, rfl⟩

/-! ## Primer 3: jedkanje bakra -/

/-- Napetost iz potencialov, merjenih proti isti elektrodi; množina in masa iz definicij c = n/V in M = m/n.
trditev: KEM-TEK-SS/redoks-reakcije-in-elektrokemija#p3-obrazec
besedilo: »$n = c \cdot V$; $m = n \cdot M$« -/
theorem p3_obrazec {c n V m M : ℝ} (hV : 0 < V) (hn : 0 < n) (hc : c = n / V) (hM : M = m / n) : n = c * V ∧ m = n * M := by
  rw [hc, hM]; constructor <;> field_simp

example := p3_obrazec (c := 2) (n := 2) (V := 1) (m := 6) (M := 3) one_pos (by norm_num) (by norm_num) (by norm_num)

/-- trditev: KEM-TEK-SS/redoks-reakcije-in-elektrokemija#p3-baker
besedilo: »Baker bi se oksidiral (anoda), $\mathrm{Fe^{3+}}$ bi se reduciral v $\mathrm{Fe^{2+}}$ (katoda): $\Delta E^\circ = 0{,}77 - 0{,}34 = 0{,}43$, torej $0{,}43\,\mathrm{V} > 0$. Reakcija poteče.« -/
theorem p3_baker : clen .Fe3 .Cu = 0.77 - 0.34 ∧ (0.77 - 0.34 : ℝ) = 0.43 ∧ 0 < clen .Fe3 .Cu := ⟨rfl, by norm_num, by norm_num [clen, E]⟩

/-- trditev: KEM-TEK-SS/redoks-reakcije-in-elektrokemija#p3-srebro
besedilo: »Za srebro: $\Delta E^\circ = 0{,}77 - 0{,}80 = -0{,}03$, torej $-0{,}03\,\mathrm{V} < 0$. Pri standardnih pogojih srebro ostane« -/
theorem p3_srebro : clen .Fe3 .Ag = 0.77 - 0.80 ∧ (0.77 - 0.80 : ℝ) = -0.03 ∧ clen .Fe3 .Ag < 0 := ⟨rfl, by norm_num, by norm_num [clen, E]⟩

/-- pomozno -/
theorem cu_fe_p : Urejena [(1, Cu), (2, Fe3)] [(1, Cu2), (2, Fe2)] ∧ ∀ a b c d : ℤ, Urejena [(a, Cu), (b, Fe3)] [(c, Cu2), (d, Fe2)] ↔
    ∃ k : ℤ, a = 1 * k ∧ b = 2 * k ∧ c = 1 * k ∧ d = 2 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c d => ⟨fun h => ?_, ?_⟩⟩
  · have hCu := h .Cu
    have hFe := h .Fe
    have hq := h .q
    simp [skupaj, Cu, Fe3, Cu2, Fe2] at hCu hFe hq
    exact ⟨a, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl, rfl⟩ e
    cases e <;> simp [skupaj, Cu, Fe3, Cu2, Fe2] <;> ring

/-- Urejena enačba (druge ureditve so večkratniki) in polreakciji z 2 elektronoma oziroma 1.
trditev: KEM-TEK-SS/redoks-reakcije-in-elektrokemija#p3-enacba
besedilo: »Enačba: $\mathrm{Cu + 2\,Fe^{3+} \rightarrow Cu^{2+} + 2\,Fe^{2+}}$. En atom bakra odda 2 elektrona, vsak $\mathrm{Fe^{3+}}$ sprejme enega.« -/
theorem p3_enacba : (Urejena [(1, Cu), (2, Fe3)] [(1, Cu2), (2, Fe2)] ∧ ∀ a b c d : ℤ, Urejena [(a, Cu), (b, Fe3)] [(c, Cu2), (d, Fe2)] ↔ ∃ k : ℤ, a = 1 * k ∧ b = 2 * k ∧ c = 1 * k ∧ d = 2 * k) ∧
    Urejena [(1, Cu)] [(1, Cu2), (2, em)] ∧ Urejena [(1, Fe3), (1, em)] [(1, Fe2)] := ⟨cu_fe_p, by intro e; cases e <;> rfl, by intro e; cases e <;> rfl⟩

/-- Množina Fe³⁺ v 250 mL raztopine s koncentracijo 1,00 mol/L.
trditev: KEM-TEK-SS/redoks-reakcije-in-elektrokemija#p3-oksidant
besedilo: »Množina oksidanta: $n(\mathrm{Fe^{3+}}) = 1{,}00 \cdot 0{,}250 = 0{,}250$, torej $0{,}250\,\mathrm{mol}$.« -/
theorem p3_oksidant {n : ℝ} (e : 1.00 = n / (250 / 1000)) : n = 1.00 * 0.250 ∧ n = 0.250 := by
  rw [eq_div_iff (by norm_num)] at e; constructor <;> linarith

example := p3_oksidant (n := 0.250) (by norm_num)

/-- Reakcija po enačbi Cu + 2 Fe³⁺ (obseg ξ: Cu ξ, Fe³⁺ 2ξ), ki porabi največ 0,250 mol Fe³⁺, raztopi največ 0,125 mol Cu; ob vsem porabljenem Fe³⁺ natanko toliko, masa 7,94 g.
trditev: KEM-TEK-SS/redoks-reakcije-in-elektrokemija#p3-resitev
besedilo: »Na 2 mola $\mathrm{Fe^{3+}}$ se raztopi 1 mol bakra: $n(\mathrm{Cu}) = \frac{0{,}250}{2} = 0{,}125$, torej $0{,}125\,\mathrm{mol}$. Masa: $m = 0{,}125 \cdot 63{,}55 \approx 7{,}94$, torej $7{,}94\,\mathrm{g}$ bakra.« -/
theorem p3_resitev {nCu nFe ξ : ℝ} (h1 : nCu = 1 * ξ) (h2 : nFe = 2 * ξ) (h : nFe ≤ 0.250) : nCu ≤ 0.125 ∧ (nFe = 0.250 → nCu = 0.250 / 2 ∧ nCu = 0.125 ∧ |nCu * 63.55 - 7.94| < 0.005) := by
  refine ⟨by linarith, fun k => ?_⟩
  have q : nCu = 0.125 := by linarith
  refine ⟨by rw [q]; norm_num, q, ?_⟩
  rw [q, abs_lt]; constructor <;> norm_num

example := (p3_resitev (nCu := 0.125) (nFe := 0.250) (ξ := 0.125) (by norm_num) (by norm_num) le_rfl).2 rfl

/-! ## Pogoste napake in povzetek -/

/-- Napačni račun da 1,86, prava napetost je 1,06; pri m-kratni polreakciji (m > 0) je energija na enoto naboja enaka.
trditev: KEM-TEK-SS/redoks-reakcije-in-elektrokemija#napaka-mnozenje
besedilo: »Pri členu Ni|Ag nekdo izračuna $2 \cdot 0{,}80 + 0{,}26 = 1{,}86\,\mathrm{V}$. Napačno: $E^\circ$ je energija na enoto naboja in se z množenjem polreakcije ne spremeni. Pravilno je $1{,}06\,\mathrm{V}$.« -/
theorem napaka_mnozenje {m e₀ : ℝ} (hm : 0 < m) (he : 0 < e₀) (U : ℝ) : (2 * 0.80 + 0.26 : ℝ) = 1.86 ∧ m * e₀ * U / (m * e₀) = U ∧ clen .Ag .Ni = 1.06 ∧ (1.86 : ℝ) ≠ clen .Ag .Ni := by
  refine ⟨by norm_num, by field_simp, by norm_num [clen, E], by norm_num [clen, E]⟩

example := napaka_mnozenje (m := 2) (e₀ := 1) (by norm_num) one_pos 0.80

/-- Za reakcijo, ki poteka (pozitivna napetost), je obrnjena razlika negativna; katoda ima večji potencial.
trditev: KEM-TEK-SS/redoks-reakcije-in-elektrokemija#napaka-obrnjeno
besedilo: »$E^\circ_\mathrm{anoda} - E^\circ_\mathrm{katoda}$ da negativno napetost za reakcijo, ki v resnici poteka. Katoda je par z večjim potencialom« -/
theorem napaka_obrnjeno {k a : Par} (h : 0 < clen k a) : E a - E k < 0 ∧ E a < E k := by unfold clen at h; constructor <;> linarith

example := napaka_obrnjeno (k := .Cu) (a := .Zn) (by norm_num [clen, E])

/-- trditev: KEM-TEK-SS/redoks-reakcije-in-elektrokemija#napaka-naboj
besedilo: »$\mathrm{Cu + Ag^+ \rightarrow Cu^{2+} + Ag}$ ima enako atomov na obeh straneh, naboj pa ne« -/
theorem napaka_naboj : (∀ e, e ≠ .q → skupaj [(1, Cu), (1, Ag1)] e = skupaj [(1, Cu2), (1, Ag)] e) ∧ skupaj [(1, Cu), (1, Ag1)] .q ≠ skupaj [(1, Cu2), (1, Ag)] .q :=
  ⟨neurejena.1, by decide⟩

example := napaka_naboj.1 El.Cu (by intro h; cases h)

/-- Obrnjena reakcija ima nasprotno napetost, zato sama ne poteka.
trditev: KEM-TEK-SS/redoks-reakcije-in-elektrokemija#obrnjena
besedilo: »Skok iz desne proti levi bi šel v breg: taka reakcija sama ne poteka.« -/
theorem obrnjena {k a : Par} (h : 0 < clen k a) : clen a k = -clen k a ∧ ¬ 0 < clen a k := by
  have e : clen a k = -clen k a := by unfold clen; ring
  exact ⟨e, by rw [e]; linarith⟩

example := obrnjena (k := .Cu) (a := .Zn) (by norm_num [clen, E])

/-! ## Preveri se -/

/-- Y je anoda, X katoda, člen poganja elektrone od Y k X (pozitivna napetost).
trditev: KEM-TEK-SS/redoks-reakcije-in-elektrokemija#q-potencial
besedilo: »Y ima manjši standardni potencial kot X.« -/
theorem q_potencial {EX EY U : ℝ} (hU : U = EX - EY) (h : 0 < U) : EY < EX := by linarith

example := q_potencial (EX := 1) (EY := 0) (U := 1) (by norm_num) one_pos

/-- trditev: KEM-TEK-SS/redoks-reakcije-in-elektrokemija#q-napaka
besedilo: »$2 \cdot 0{,}80 + 0{,}26 = 1{,}86$ je tipična napaka. Izmerjena napetost tega člena je $1{,}06\,\mathrm{V}$.« -/
theorem q_napaka : (2 * 0.80 + 0.26 : ℝ) = 1.86 ∧ clen .Ag .Ni = 1.06 ∧ (1.86 : ℝ) ≠ 1.06 := ⟨by norm_num, by norm_num [clen, E], by norm_num⟩

/-- Dvakratna množina (n → 2n) prenese dvakratni naboj z·F·n, napetost (delo na naboj) pa je enaka.
trditev: KEM-TEK-SS/redoks-reakcije-in-elektrokemija#q-intenzivna
besedilo: »Množenje z 2 spremeni množino snovi in naboja, ne pa napetosti.« -/
theorem q_intenzivna {n z F U : ℝ} (hn : 0 < n) (hz : 0 < z) (hF : 0 < F) : z * F * (2 * n) = 2 * (z * F * n) ∧ z * F * (2 * n) ≠ z * F * n ∧ z * F * (2 * n) * U / (z * F * (2 * n)) = U := by
  have p : 0 < z * F * n := by positivity
  refine ⟨by ring, by intro h; linarith, by field_simp⟩

example := q_intenzivna (n := 1) (z := 1) (F := 1) (U := 1) one_pos one_pos one_pos

/-- Iz napetosti 0,78 V, ki presega 0,34 V, sledi negativen potencial anode; iz samega »manjši od 0,34« to ne bi sledilo (npr. 0,10).
trditev: KEM-TEK-SS/redoks-reakcije-in-elektrokemija#q-predznak
besedilo: »mora biti $E^\circ$ kovine M negativen.« -/
theorem q_predznak {x : ℝ} (e : 0.78 = E .Cu - x) : x < 0 ∧ x ≠ 0.44 ∧ ∃ y : ℝ, y < E .Cu ∧ 0 < y := by
  simp only [E] at *
  exact ⟨by linarith, by intro h; rw [h] at e; norm_num at e, 0.10, by norm_num, by norm_num⟩

example := q_predznak (x := -0.44) (by norm_num [E])

/-- Če bi bila M katoda, bi dobili 1,12; kot anoda ima E(anoda) = E(katoda) − ΔE.
trditev: KEM-TEK-SS/redoks-reakcije-in-elektrokemija#q-katoda
besedilo: »Tako dobiš, če M obravnavaš kot katodo. M je anoda: $E^\circ_\mathrm{anoda} = E^\circ_\mathrm{katoda} - \Delta E^\circ$.« -/
theorem q_katoda {x y U Ek Ea : ℝ} (e : 0.78 = x - E .Cu) (h : U = Ek - Ea) (e' : 0.78 = E .Cu - y) : x = 1.12 ∧ Ea = Ek - U ∧ x ≠ y := by
  simp only [E] at *
  refine ⟨by linarith, by linarith, by intro q; linarith⟩

example := q_katoda (x := 1.12) (y := -0.44) (U := 1) (Ek := 1) (Ea := 0) (by norm_num [E]) (by norm_num) (by norm_num [E])

/-- trditev: KEM-TEK-SS/redoks-reakcije-in-elektrokemija#q-zelezo
besedilo: »$0{,}78 = 0{,}34 - E^\circ(\mathrm{M})$, torej $E^\circ(\mathrm{M}) = -0{,}44\,\mathrm{V}$. To je železo.« -/
theorem q_zelezo {x : ℝ} (e : 0.78 = E .Cu - x) : 0.78 = 0.34 - x ∧ x = -0.44 ∧ x = E .Fe := by
  simp only [E] at *
  exact ⟨e, by linarith, by linarith⟩

example := q_zelezo (x := -0.44) (by norm_num [E])

/-- Brez razmerja 1 : 2 bi dobili 31 mL (na celo število), kar je polovica prave prostornine.
trditev: KEM-TEK-SS/redoks-reakcije-in-elektrokemija#q-polovica
besedilo: »Pozabil si, da en atom bakra potrebuje dva iona $\mathrm{Fe^{3+}}$: $\mathrm{Cu + 2\,Fe^{3+} \rightarrow Cu^{2+} + 2\,Fe^{2+}}$.« -/
theorem q_polovica : |(2.0 / 63.55 / 1.0 * 1000 : ℝ) - 31| < 0.5 ∧ (2.0 / 63.55 / 1.0 * 1000 : ℝ) = 2 * (2.0 / 63.55) / 1.0 * 1000 / 2 ∧ Urejena [(1, Cu), (2, Fe3)] [(1, Cu2), (2, Fe2)] := by
  refine ⟨?_, by norm_num, cu_fe_p.1⟩
  rw [abs_lt]; constructor <;> norm_num

/-- Iz mase 2,0 g bakra in razmerja 1 : 2 (obseg ξ) množini in prostornina raztopine s koncentracijo 1,0 mol/L.
trditev: KEM-TEK-SS/redoks-reakcije-in-elektrokemija#q-prostornina
besedilo: »$n(\mathrm{Cu}) = \frac{2{,}0}{63{,}55} \approx 0{,}031\,\mathrm{mol}$, $n(\mathrm{Fe^{3+}}) \approx 0{,}063\,\mathrm{mol}$, $V = \frac{0{,}063}{1{,}0} = 0{,}063\,\mathrm{L}$, torej približno $63\,\mathrm{mL}$.« -/
theorem q_prostornina {nCu nFe ξ V : ℝ} (hm : 63.55 = 2.0 / nCu) (h1 : nCu = 1 * ξ) (h2 : nFe = 2 * ξ) (hV : nFe = 1.0 * V) : nCu = 2.0 / 63.55 ∧ |nCu - 0.031| < 0.0005 ∧ |nFe - 0.063| < 0.0005 ∧
    |V - 0.063| < 0.0005 ∧ |V * 1000 - 63| < 0.5 := by
  have hn : nCu ≠ 0 := by rintro rfl; norm_num at hm
  have q : nCu = 2.0 / 63.55 := by rw [hm]; field_simp
  have f : nFe = 2 * (2.0 / 63.55) := by rw [← q]; linarith
  have v : V = 2 * (2.0 / 63.55) := by linarith
  refine ⟨q, ?_, ?_, ?_, ?_⟩
  · rw [q, abs_lt]; constructor <;> norm_num
  · rw [f, abs_lt]; constructor <;> norm_num
  · rw [v, abs_lt]; constructor <;> norm_num
  · rw [v, abs_lt]; constructor <;> norm_num

example := q_prostornina (nCu := 2.0 / 63.55) (nFe := 2 * (2.0 / 63.55)) (ξ := 2.0 / 63.55) (V := 2 * (2.0 / 63.55)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Od obeh razporedov ima pozitivno napetost le tisti s cinkom kot anodo in železom kot katodo.
trditev: KEM-TEK-SS/redoks-reakcije-in-elektrokemija#q-cink
besedilo: »Cink ($-0{,}76\,\mathrm{V}$) je anoda, železo ($-0{,}44\,\mathrm{V}$) katoda« -/
theorem q_cink : E .Zn = -0.76 ∧ E .Fe = -0.44 ∧ 0 < clen .Fe .Zn ∧ ¬ 0 < clen .Zn .Fe := by norm_num [clen, E]

end Evklid.Lekcije.KEM_TEK_SS.RedoksReakcijeInElektrokemija
