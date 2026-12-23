/-
vir: content/lessons/KEM-SS-2/galvanski-cleni-in-elektroliza.md
sha256: c77bfe6e8d57f9159d6ab330c13331696619429d0fba058fcd4944f577b0eb4f
Model: potenciali in napetosti so realna števila (V), tok v A, čas v s, naboj v C, masa v g, množina v mol, prostornina v L;
enote so izpuščene, pretvorbe (min → s, L → mL) so faktorji. `Par` so redoks pari iz tabele lekcije, `E` njihovi
standardni potenciali (podatki tabele), `clen k a` je napetost člena s katodo k in anodo a. Delec je par (atomi, naboj);
polreakcija ali reakcija je urejena, ko sta na obeh straneh enaka število atomov vsakega elementa in skupni naboj (e⁻ ima
naboj −1). Zaokrožene vrednosti (≈) so dokazane z mejami, ki ustrezajo zapisanim mestom.
Ni v Leanu: izmerjeni potenciali in napetosti baterij (podatki); da reakcije potečejo in kaj se v resnici izloča (tudi
prednostno izločanje klora iz slanice, napetost 1,4 V v praksi); zgradba baterij, vloga solnega mostu, pola elektrod;
simulacija, risbe, zgodbe (žleb, bojler, ograja); Nernstova enačba; vprašanja nalog in razdelek s simboli.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.KEM_SS_2.GalvanskiCleniInElektroliza

/-! ## Model -/

/-- Redoks pari iz tabele standardnih potencialov. -/
inductive Par | Mg | Zn | Fe | Ni | H | Cu | Ag | O | Cl
  deriving DecidableEq

/-- Standardni elektrodni potenciali iz tabele (V). -/
noncomputable def E : Par → ℝ
  | .Mg => -2.37
  | .Zn => -0.76
  | .Fe => -0.44
  | .Ni => -0.25
  | .H => 0
  | .Cu => 0.34
  | .Ag => 0.80
  | .O => 1.23
  | .Cl => 1.36

/-- Napetost člena s katodo k in anodo a. -/
noncomputable def clen (k a : Par) : ℝ := E k - E a

/-- Elementi iz lekcije. -/
inductive El | H | O | S | Cl | Na | I | Mg | Fe | Ni | Cu | Zn | Ag | Pb
  deriving DecidableEq

/-- Delec: atomi in naboj. -/
abbrev Delec := List (El × ℕ) × ℤ

/-- Število atomov elementa e na eni strani enačbe. -/
def atomi (stran : List (ℕ × Delec)) (e : El) : ℕ :=
  (stran.map fun p => p.1 * ((p.2.1.filter fun q => q.1 = e).map Prod.snd).sum).sum

/-- Skupni naboj ene strani enačbe. -/
def naboj (stran : List (ℕ × Delec)) : ℤ := (stran.map fun p => (p.1 : ℤ) * p.2.2).sum

/-- Enačba je urejena: ohranijo se atomi vsakega elementa in naboj. -/
def Urejena (levo desno : List (ℕ × Delec)) : Prop :=
  (∀ e, atomi levo e = atomi desno e) ∧ naboj levo = naboj desno

/-- Elektron. -/
def el : Delec := ([], -1)
/-- Voda. -/
def voda : Delec := ([(.H, 2), (.O, 1)], 0)
/-- Atom ali ion enega elementa z n atomi in nabojem q. -/
def ion (x : El) (n : ℕ) (q : ℤ) : Delec := ([(x, n)], q)
/-- Svinčev(II) sulfat. -/
def PbSO4 : Delec := ([(.Pb, 1), (.S, 1), (.O, 4)], 0)
/-- Sulfatni ion. -/
def SO4 : Delec := ([(.S, 1), (.O, 4)], -2)
/-- Svinčev(IV) oksid. -/
def PbO2 : Delec := ([(.Pb, 1), (.O, 2)], 0)

/-! ## Polreakcije in reakcije: ohranitev atomov in naboja -/

/-- Zn + Cu²⁺ → Zn²⁺ + Cu.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#zn-cu
besedilo: »$$\mathrm{Zn + Cu^{2+} \rightarrow Zn^{2+} + Cu}$$« -/
theorem zn_cu : Urejena [(1, ion .Zn 1 0), (1, ion .Cu 1 2)] [(1, ion .Zn 1 2), (1, ion .Cu 1 0)] :=
  ⟨by intro e; cases e <;> decide, by decide⟩

/-- Zn → Zn²⁺ + 2 e⁻ in Cu²⁺ + 2 e⁻ → Cu sta urejeni; oddani in sprejeti elektroni so enako številni (2).
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#polreakciji
besedilo: »oksidacija: $\mathrm{Zn \rightarrow Zn^{2+} + 2\,e^-}$. Cink odda elektrone, ti se na njem nabirajo, zato je anoda negativni pol. Na **katodi** poteka redukcija: $\mathrm{Cu^{2+} + 2\,e^- \rightarrow Cu}$« -/
theorem polreakciji : Urejena [(1, ion .Zn 1 0)] [(1, ion .Zn 1 2), (2, el)] ∧
    Urejena [(1, ion .Cu 1 2), (2, el)] [(1, ion .Cu 1 0)] :=
  ⟨⟨by intro e; cases e <;> decide, by decide⟩, ⟨by intro e; cases e <;> decide, by decide⟩⟩

/-- Mg²⁺ + 2 e⁻ → Mg.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#pol-mg
besedilo: »$\mathrm{Mg^{2+} + 2\,e^- \rightarrow Mg}$« -/
theorem pol_mg : Urejena [(1, ion .Mg 1 2), (2, el)] [(1, ion .Mg 1 0)] :=
  ⟨by intro e; cases e <;> decide, by decide⟩

/-- Zn²⁺ + 2 e⁻ → Zn.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#pol-zn
besedilo: »$\mathrm{Zn^{2+} + 2\,e^- \rightarrow Zn}$« -/
theorem pol_zn : Urejena [(1, ion .Zn 1 2), (2, el)] [(1, ion .Zn 1 0)] :=
  ⟨by intro e; cases e <;> decide, by decide⟩

/-- Fe²⁺ + 2 e⁻ → Fe.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#pol-fe
besedilo: »$\mathrm{Fe^{2+} + 2\,e^- \rightarrow Fe}$« -/
theorem pol_fe : Urejena [(1, ion .Fe 1 2), (2, el)] [(1, ion .Fe 1 0)] :=
  ⟨by intro e; cases e <;> decide, by decide⟩

/-- Ni²⁺ + 2 e⁻ → Ni.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#pol-ni
besedilo: »$\mathrm{Ni^{2+} + 2\,e^- \rightarrow Ni}$« -/
theorem pol_ni : Urejena [(1, ion .Ni 1 2), (2, el)] [(1, ion .Ni 1 0)] :=
  ⟨by intro e; cases e <;> decide, by decide⟩

/-- 2 H⁺ + 2 e⁻ → H₂.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#pol-h
besedilo: »$\mathrm{2\,H^+ + 2\,e^- \rightarrow H_2}$« -/
theorem pol_h : Urejena [(2, ion .H 1 1), (2, el)] [(1, ion .H 2 0)] :=
  ⟨by intro e; cases e <;> decide, by decide⟩

/-- Ag⁺ + e⁻ → Ag.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#pol-ag
besedilo: »$\mathrm{Ag^+ + e^- \rightarrow Ag}$« -/
theorem pol_ag : Urejena [(1, ion .Ag 1 1), (1, el)] [(1, ion .Ag 1 0)] :=
  ⟨by intro e; cases e <;> decide, by decide⟩

/-- Cl₂ + 2 e⁻ → 2 Cl⁻.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#pol-cl
besedilo: »$\mathrm{Cl_2 + 2\,e^- \rightarrow 2\,Cl^-}$« -/
theorem pol_cl : Urejena [(1, ion .Cl 2 0), (2, el)] [(2, ion .Cl 1 (-1))] :=
  ⟨by intro e; cases e <;> decide, by decide⟩

/-- Anoda svinčevega akumulatorja: Pb + SO₄²⁻ → PbSO₄ + 2 e⁻.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#pb-anoda
besedilo: »$$\mathrm{Pb + SO_4^{2-} \rightarrow PbSO_4 + 2\,e^-}$$« -/
theorem pb_anoda : Urejena [(1, ion .Pb 1 0), (1, SO4)] [(1, PbSO4), (2, el)] :=
  ⟨by intro e; cases e <;> decide, by decide⟩

/-- Katoda svinčevega akumulatorja: PbO₂ + 4 H⁺ + SO₄²⁻ + 2 e⁻ → PbSO₄ + 2 H₂O.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#pb-katoda
besedilo: »$$\mathrm{\rightarrow PbSO_4 + 2\,H_2O}$$« -/
theorem pb_katoda : Urejena [(1, PbO2), (4, ion .H 1 1), (1, SO4), (2, el)] [(1, PbSO4), (2, voda)] :=
  ⟨by intro e; cases e <;> decide, by decide⟩

/-- Skupaj: Pb + PbO₂ + 2 H₂SO₄ → 2 PbSO₄ + 2 H₂O; enačba je vsota polreakcij (z 2 H₂SO₄ = 4 H⁺ + 2 SO₄²⁻).
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#pb-skupaj
besedilo: »$$\mathrm{\rightarrow 2\,PbSO_4 + 2\,H_2O}$$« -/
theorem pb_skupaj : Urejena [(1, ion .Pb 1 0), (1, PbO2), (2, ([(.H, 2), (.S, 1), (.O, 4)], 0))] [(2, PbSO4), (2, voda)] ∧
    Urejena [(2, ([(.H, 2), (.S, 1), (.O, 4)], 0))] [(4, ion .H 1 1), (2, SO4)] :=
  ⟨⟨by intro e; cases e <;> decide, by decide⟩, ⟨by intro e; cases e <;> decide, by decide⟩⟩

/-- Anoda gorivne celice: H₂ → 2 H⁺ + 2 e⁻.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#h2-anoda
besedilo: »$$\mathrm{H_2 \rightarrow 2\,H^+ + 2\,e^-}$$« -/
theorem h2_anoda : Urejena [(1, ion .H 2 0)] [(2, ion .H 1 1), (2, el)] :=
  ⟨by intro e; cases e <;> decide, by decide⟩

/-- Katoda gorivne celice: O₂ + 4 H⁺ + 4 e⁻ → 2 H₂O.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#o2-katoda
besedilo: »$$\mathrm{O_2 + 4\,H^+ + 4\,e^- \rightarrow 2\,H_2O}$$« -/
theorem o2_katoda : Urejena [(1, ion .O 2 0), (4, ion .H 1 1), (4, el)] [(2, voda)] :=
  ⟨by intro e; cases e <;> decide, by decide⟩

/-- Gorivna celica: 2 H₂ + O₂ → 2 H₂O je urejena, napetost 1,23 − 0,00 = 1,23.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#gorivna
besedilo: »Skupna reakcija je $\mathrm{2\,H_2 + O_2 \rightarrow 2\,H_2O}$, napetost iz tabele $1{,}23 - 0{,}00 = 1{,}23$, torej $1{,}23\,\mathrm{V}$« -/
theorem gorivna : Urejena [(2, ion .H 2 0), (1, ion .O 2 0)] [(2, voda)] ∧ clen .O .H = 1.23 - 0.00 ∧ clen .O .H = 1.23 :=
  ⟨⟨by intro e; cases e <;> decide, by decide⟩, by norm_num [clen, E], by norm_num [clen, E]⟩

/-- Na⁺ + e⁻ → Na.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#na-katoda
besedilo: »$$\mathrm{Na^+ + e^- \rightarrow Na}$$« -/
theorem na_katoda : Urejena [(1, ion .Na 1 1), (1, el)] [(1, ion .Na 1 0)] :=
  ⟨by intro e; cases e <;> decide, by decide⟩

/-- 2 Cl⁻ → Cl₂ + 2 e⁻.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#cl-anoda
besedilo: »$$\mathrm{2\,Cl^- \rightarrow Cl_2 + 2\,e^-}$$« -/
theorem cl_anoda : Urejena [(2, ion .Cl 1 (-1))] [(1, ion .Cl 2 0), (2, el)] :=
  ⟨by intro e; cases e <;> decide, by decide⟩

/-- 2 NaCl → 2 Na + Cl₂.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#nacl
besedilo: »$\mathrm{2\,NaCl(l) \rightarrow 2\,Na(l) + Cl_2(g)}$« -/
theorem nacl : Urejena [(2, ([(.Na, 1), (.Cl, 1)], 0))] [(2, ion .Na 1 0), (1, ion .Cl 2 0)] :=
  ⟨by intro e; cases e <;> decide, by decide⟩

/-- 2 H₂O + 2 e⁻ → H₂ + 2 OH⁻.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#voda-katoda
besedilo: »$$\mathrm{2\,H_2O + 2\,e^- \rightarrow H_2 + 2\,OH^-}$$« -/
theorem voda_katoda : Urejena [(2, voda), (2, el)] [(1, ion .H 2 0), (2, ([(.O, 1), (.H, 1)], -1))] :=
  ⟨by intro e; cases e <;> decide, by decide⟩

/-- 2 H₂O → O₂ + 4 H⁺ + 4 e⁻.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#voda-anoda
besedilo: »$$\mathrm{2\,H_2O \rightarrow O_2 + 4\,H^+ + 4\,e^-}$$« -/
theorem voda_anoda : Urejena [(2, voda)] [(1, ion .O 2 0), (4, ion .H 1 1), (4, el)] :=
  ⟨by intro e; cases e <;> decide, by decide⟩

/-- 2 I⁻ → I₂ + 2 e⁻.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#jod-anoda
besedilo: »$$\mathrm{2\,I^- \rightarrow I_2 + 2\,e^-}$$« -/
theorem jod_anoda : Urejena [(2, ion .I 1 (-1))] [(1, ion .I 2 0), (2, el)] :=
  ⟨by intro e; cases e <;> decide, by decide⟩

/-- Kviz o akumulatorju: Pb + PbO₂ + 2 H₂SO₄ → 2 PbSO₄ + 2 H₂O je urejena.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#kviz-pb
besedilo: »Praznjenje: $\mathrm{Pb + PbO_2 + 2\,H_2SO_4 \rightarrow 2\,PbSO_4 + 2\,H_2O}$« -/
theorem kviz_pb : Urejena [(1, ion .Pb 1 0), (1, PbO2), (2, ([(.H, 2), (.S, 1), (.O, 4)], 0))] [(2, PbSO4), (2, voda)] :=
  pb_skupaj.1

/-! ## Napetost člena -/

/-- U x y je napetost med polčlenoma x in y; napetosti zaporedno vezanih členov se seštejejo. Če E x merimo proti vodikovi
elektrodi h, je napetost člena razlika E(katoda) − E(anoda).
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#napetost
besedilo: »$$E^\circ_\text{člen} = E^\circ_\text{katoda} - E^\circ_\text{anoda}$$« -/
theorem napetost {P : Type} (U : P → P → ℝ) (h k a : P) (E : P → ℝ) (hE : ∀ x, E x = U x h)
    (hU : ∀ x y z, U x z = U x y + U y z) : U k a = E k - E a := by
  rw [hE, hE, hU k a h]; ring

example := napetost (fun x y : ℝ => x - y) 0 0.34 (-0.76) id (fun x => by simp) (fun x y z => by ring)

/-- Šest celic po 2 V zaporedno da 12 V.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#akumulator
besedilo: »Ena celica da $2\,\mathrm{V}$, šest zaporedno vezanih $12\,\mathrm{V}$« -/
theorem akumulator : ((List.replicate 6 (2 : ℝ)).sum) = 12 := by norm_num

/-- Bolj pozitiven E: v členu s pozitivno napetostjo je katoda par z višjim, anoda z nižjim potencialom.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#visji-katoda
besedilo: »V členu je zato katoda par z višjim $E^\circ$, anoda par z nižjim. Napetost je razlika:« -/
theorem visji_katoda (k a : Par) : 0 < clen k a ↔ E a < E k := by
  unfold clen; exact sub_pos

/-- Zn in Cu: 0,34 − (−0,76) = 1,10; pri različnih potencialih je napetost ene od obeh razporeditev pozitivna.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#zn-cu-napetost
besedilo: »Za cink in baker: $0{,}34 - (-0{,}76) = 1{,}10$, torej $1{,}10\,\mathrm{V}$. Napetost pravilno sestavljenega člena je vedno pozitivna.« -/
theorem zn_cu_napetost : clen .Cu .Zn = 0.34 - (-0.76) ∧ clen .Cu .Zn = 1.10 ∧
    ∀ x y : Par, E x ≠ E y → 0 < clen x y ∨ 0 < clen y x := by
  refine ⟨by norm_num [clen, E], by norm_num [clen, E], ?_⟩
  intro x y h
  rcases lt_or_gt_of_ne h with h | h
  · exact .inr ((visji_katoda y x).2 h)
  · exact .inl ((visji_katoda x y).2 h)

example := zn_cu_napetost.2.2 Par.Cu Par.Zn (by norm_num [E])

/-- CuCl₂: obratni člen ima katodo Cl₂/Cl⁻ in anodo Cu²⁺/Cu, napetost 1,02; Cu kot katoda s Cl₂ kot anodo bi dal negativno.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#cucl2
besedilo: »najmanjša napetost $1{,}36 - 0{,}34 = 1{,}02$, torej $1{,}02\,\mathrm{V}$« -/
theorem cucl2 : clen .Cl .Cu = 1.36 - 0.34 ∧ clen .Cl .Cu = 1.02 ∧ clen .Cu .Cl < 0 ∧
    IsLeast {U : ℝ | 0 ≤ U - clen .Cl .Cu} 1.02 := by
  have e : clen .Cl .Cu = 1.02 := by norm_num [clen, E]
  refine ⟨by norm_num [clen, E], e, by norm_num [clen, E], ?_, ?_⟩
  · rw [Set.mem_ofPred_eq, e]; norm_num
  · intro U hU
    rw [Set.mem_ofPred_eq, e] at hU; linarith

/-- Na⁺ in K⁺ imata nižji potencial kot voda (−0,83).
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#kation-voda
besedilo: »Ioni zelo reaktivnih kovin, na primer $\mathrm{K^+}$ ($-2{,}93\,\mathrm{V}$) in $\mathrm{Na^+}$ ($-2{,}71\,\mathrm{V}$), sprejemajo elektrone veliko teže kot voda ($-0{,}83\,\mathrm{V}$)« -/
theorem kation_voda : (-2.93 : ℝ) < -0.83 ∧ (-2.71 : ℝ) < -0.83 := by norm_num

/-- Cu²⁺ in Ag⁺ imata višji potencial kot voda (−0,83).
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#cu-ag-voda
besedilo: »Ioni $\mathrm{Cu^{2+}}$ in $\mathrm{Ag^+}$ imajo višji potencial kot voda« -/
theorem cu_ag_voda : -0.83 < E .Cu ∧ -0.83 < E .Ag := by norm_num [E]

/-- Jodid (0,54) ima nižji potencial kot voda (1,23), zato laže odda elektrone.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#jodid-voda
besedilo: »Jodidni ioni ($E^\circ(\mathrm{I_2/I^-}) = +0{,}54\,\mathrm{V}$) oddajo elektrone laže kot voda ($+1{,}23\,\mathrm{V}$)« -/
theorem jodid_voda : (0.54 : ℝ) < E .O := by norm_num [E]

/-- Klorid ima višji potencial (1,36) kot voda (1,23).
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#klorid-voda
besedilo: »kljub višjemu potencialu ($E^\circ(\mathrm{Cl_2/Cl^-}) = +1{,}36\,\mathrm{V}$)« -/
theorem klorid_voda : E .Cl = 1.36 ∧ E .O < E .Cl := by norm_num [E]

/-! ## Primeri 1–3 in 5 -/

/-- Primer 1, 1. korak: cink ima nižji potencial.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#p1-anoda
besedilo: »Nižji potencial ima cink ($-0{,}76\,\mathrm{V}$), zato rad odda elektrone: cink je anoda, baker katoda.« -/
theorem p1_anoda : E .Zn = -0.76 ∧ E .Zn < E .Cu ∧ 0 < clen .Cu .Zn := by norm_num [E, clen]

/-- Primer 1, 2. korak.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#p1-napetost
besedilo: »$E^\circ_\text{člen} = 0{,}34 - (-0{,}76) = 1{,}10$, torej $1{,}10\,\mathrm{V}$.« -/
theorem p1_napetost : clen .Cu .Zn = 0.34 - (-0.76) ∧ clen .Cu .Zn = 1.10 := by norm_num [E, clen]

/-- Primer 1, odgovor: pozitivno napetost da samo Zn kot anoda in je 1,10.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#p1-odgovor
besedilo: »voltmeter pokaže $1{,}10\,\mathrm{V}$.« -/
theorem p1_odgovor (k a : Par) (h : (k = .Zn ∧ a = .Cu) ∨ (k = .Cu ∧ a = .Zn)) (hp : 0 < clen k a) :
    a = .Zn ∧ clen k a = 1.10 := by
  rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · norm_num [clen, E] at hp
  · exact ⟨rfl, by norm_num [clen, E]⟩

example := p1_odgovor Par.Cu Par.Zn (Or.inr ⟨rfl, rfl⟩) (by norm_num [clen, E])

/-- Najmanjša napetost vira: vir U poganja obratno reakcijo, ko U − E(člena) ≥ 0, torej U ≥ E(Cl₂/Cl⁻) − E(Cu²⁺/Cu).
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#u-min
besedilo: »$U_\text{min} = E^\circ(\mathrm{Cl_2/Cl^-}) - E^\circ(\mathrm{Cu^{2+}/Cu})$« -/
theorem u_min : IsLeast {U : ℝ | 0 ≤ U - clen .Cl .Cu} (E .Cl - E .Cu) := by
  constructor
  · simp [clen]
  · intro U hU
    have : 0 ≤ U - clen .Cl .Cu := hU
    unfold clen at this; linarith

/-- Primer 2, 3. korak: 1,36 − 0,34 = 1,02.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#p2-napetost
besedilo: »Sama od sebe bi tekla obratna reakcija, klor bi oksidiral baker z napetostjo $1{,}36 - 0{,}34 = 1{,}02$, torej $1{,}02\,\mathrm{V}$. Vir mora to napetost premagati.« -/
theorem p2_napetost : (1.36 - 0.34 : ℝ) = 1.02 ∧ IsLeast {U : ℝ | 0 ≤ U - clen .Cl .Cu} 1.02 := by
  have h := u_min
  rw [show E .Cl - E .Cu = 1.02 by norm_num [E]] at h
  exact ⟨by norm_num, h⟩

/-- Železo ima nižji potencial kot baker.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#fe-cu
besedilo: »ima železo nižji $E^\circ$ kot baker« -/
theorem fe_cu : E .Fe < E .Cu := by norm_num [E]

/-- Preoblikovanje obrazca za napetost člena na potencial anode.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#anoda-obrazec
besedilo: »$E^\circ_\text{anoda} = E^\circ_\text{katoda} - E^\circ_\text{člen}$« -/
theorem anoda_obrazec (Ec Ek Ea : ℝ) : Ec = Ek - Ea ↔ Ea = Ek - Ec := by
  constructor <;> intro h <;> linarith

/-- Primer 3, 2. korak.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#p3-potencial
besedilo: »$E^\circ_\text{anoda} = 0{,}34 - 0{,}59 = -0{,}25$, torej $-0{,}25\,\mathrm{V}$.« -/
theorem p3_potencial (Ea : ℝ) (h : 0.59 = E .Cu - Ea) : Ea = 0.34 - 0.59 ∧ Ea = -0.25 := by
  have := (anoda_obrazec _ _ _).1 h
  rw [this]; norm_num [E]

example := p3_potencial (-0.25) (by norm_num [E])

/-- Primer 3, 3. korak: v tabeli ima potencial −0,25 natanko nikelj.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#p3-nikelj
besedilo: »V tabeli ima ta potencial nikelj.« -/
theorem p3_nikelj (p : Par) : E p = -0.25 ↔ p = .Ni := by
  cases p <;> norm_num [E]

/-- Primer 3, 4. korak: nikelj je katoda, napetost s cinkom 0,51.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#p3-ni-zn
besedilo: »V členu s cinkom ima nikelj višji potencial, zato je zdaj on katoda: $-0{,}25 - (-0{,}76) = 0{,}51$, torej $0{,}51\,\mathrm{V}$.« -/
theorem p3_ni_zn : E .Zn < E .Ni ∧ clen .Ni .Zn = -0.25 - (-0.76) ∧ clen .Ni .Zn = 0.51 := by norm_num [E, clen]

/-- Primer 3, odgovor: edina kovina (par) iz tabele, ki z bakrom kot katodo da 0,59 V, je nikelj; je anoda ob bakru in katoda ob cinku.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#p3-odgovor
besedilo: »Odgovor: kovina je nikelj; v členu s cinkom je katoda, napetost je $0{,}51\,\mathrm{V}$. Ista kovina je lahko anoda ali katoda, odvisno od para.« -/
theorem p3_odgovor : (∀ p : Par, clen .Cu p = 0.59 ↔ p = .Ni) ∧ clen .Ni .Zn = 0.51 ∧ E .Ni < E .Cu ∧ E .Zn < E .Ni := by
  refine ⟨?_, by norm_num [clen, E], by norm_num [E], by norm_num [E]⟩
  intro p; cases p <;> norm_num [clen, E]

/-- Primer 5: cink je anoda, napetost 0,32.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#p5
besedilo: »Cink je anoda, železo katoda: $E^\circ_\text{člen} = -0{,}44 - (-0{,}76) = 0{,}32\,\mathrm{V}$.« -/
theorem p5 : E .Zn < E .Fe ∧ clen .Fe .Zn = -0.44 - (-0.76) ∧ clen .Fe .Zn = 0.32 := by norm_num [E, clen]

/-- Primer 5, 1. korak: nižji potencial ima cink.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#p5-primerjava
besedilo: »Primerjaj potenciala: nižjega ima cink.« -/
theorem p5_primerjava : E .Zn < E .Fe := by norm_num [E]

/-! ## Faradayev zakon -/

/-- Naboj Q = I·t, elektronov je Q/F, izločene snovi z-krat manj, masa m = n·M: m = M·I·t/(z·F).
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#faraday
besedilo: »$$m = \frac{M \cdot I \cdot t}{z \cdot F}$$« -/
theorem faraday (m M I t z F Q ne n : ℝ) (hz : 0 < z) (hF : 0 < F) (hQ : Q = I * t) (he : ne = Q / F) (hn : ne = z * n)
    (hm : m = n * M) : m = M * I * t / (z * F) := by
  have h : n = Q / F / z := by rw [← he, hn]; field_simp
  rw [hm, h, hQ]; field_simp

example := faraday (9 / 965 / 2 * 63.55) 63.55 0.5 1800 2 96500 900 (9 / 965) (9 / 965 / 2) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Množina elektronov Q/F, snovi z-krat manj, masa n·M.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#faraday-koraki
besedilo: »Množina elektronov je $\dfrac{Q}{F}$, množina izločene snovi $z$-krat manjša, masa pa $m = n \cdot M$« -/
theorem faraday_koraki (Q F z M ne n m : ℝ) (hz : 0 < z) (hF : 0 < F) (hQ : Q = ne * F) (hn : ne = z * n) (hm : m / n = M)
    (hn0 : 0 < n) : ne = Q / F ∧ n = Q / F / z ∧ m = n * M := by
  refine ⟨by rw [hQ]; field_simp, by rw [hQ, hn]; field_simp, by rw [← hm]; field_simp⟩

example := faraday_koraki 193000 96500 2 63.55 2 1 63.55 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Masa je sorazmerna naboju: s-krat večji naboj da s-krat večjo maso (z istim M, z, F).
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#faraday-sorazmerje
besedilo: »masa snovi, ki se izloči na elektrodi, je sorazmerna naboju, ki steče skozi celico« -/
theorem faraday_sorazmerje (M z F : ℝ) (m : ℝ → ℝ) (hm : ∀ I t, m (I * t) = M * I * t / (z * F)) (Q s : ℝ) :
    m Q = M / (z * F) * Q ∧ m (s * Q) = s * m Q := by
  have h : ∀ x, m x = M / (z * F) * x := by
    intro x; have := hm x 1; rw [mul_one] at this; rw [this]; ring
  exact ⟨h Q, by rw [h, h]; ring⟩

example := faraday_sorazmerje 63.55 2 96500 (fun Q => 63.55 * Q / (2 * 96500)) (fun I t => by ring) 900 2

/-- Obrazec, rešen na čas.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#cas-obrazec
besedilo: »$m = \dfrac{M \cdot I \cdot t}{z \cdot F}$, torej $t = \dfrac{m \cdot z \cdot F}{M \cdot I}$« -/
theorem cas_obrazec (m M I t z F : ℝ) (hM : 0 < M) (hI : 0 < I) (hz : 0 < z) (hF : 0 < F) :
    m = M * I * t / (z * F) ↔ t = m * z * F / (M * I) := by
  rw [eq_div_iff (by positivity), eq_div_iff (by positivity)]
  constructor <;> intro h <;> linarith

example := cas_obrazec 1 63.55 0.5 6074 2 96500 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 4, 1. korak: 30 min = 1800 s, Q = 900 C.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#p4-naboj
besedilo: »Naboj: $Q = 0{,}50 \cdot 1800 = 900$, torej $900\,\mathrm{C}$.« -/
theorem p4_naboj (Q I t : ℝ) (hQ : Q = I * t) (hI : I = 0.50) (ht : t = 30 * 60) : Q = 0.50 * 1800 ∧ Q = 900 := by
  subst hI ht; rw [hQ]; norm_num

example := p4_naboj 900 0.5 1800 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 4, 2. korak: 900/96500 je na šest decimalk 0,009326.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#p4-elektroni
besedilo: »Množina elektronov: $n(e^-) = \dfrac{900}{96\,500} \approx 0{,}009326$, torej $0{,}009326\,\mathrm{mol}$.« -/
theorem p4_elektroni : |(900 / 96500 : ℝ) - 0.009326| < 0.0000005 := by norm_num [abs_lt]

/-- Primer 4, 3. korak: ohranitev naboja da n(e⁻) = 2·n(Cu), torej je bakra pol manj.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#p4-baker
besedilo: »Vsak ion $\mathrm{Cu^{2+}}$ sprejme dva elektrona, zato je bakra pol manj:« -/
theorem p4_baker (ne nCu : ℝ) (h : 2 * nCu - ne = 0) : nCu = ne / 2 := by linarith

example := p4_baker 2 1 (by norm_num)

/-- Primer 4, 3. korak: n(Cu) je polovica od 0,009326 mol elektronov.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#p4-baker-polovica
besedilo: »$$n(\mathrm{Cu}) = \frac{0{,}009326}{2}$$« -/
theorem p4_baker_polovica (ne nCu : ℝ) (h : 2 * nCu - ne = 0) (he : ne = 0.009326) : nCu = 0.009326 / 2 := by
  linarith

example := p4_baker_polovica 0.009326 0.004663 (by norm_num) rfl

/-- Primer 4, 3. korak: 0,009326/2 = 0,004663; nezaokrožen račun da na šest decimalk isto.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#p4-baker-stevilo
besedilo: »$$n(\mathrm{Cu}) = 0{,}004663\,\mathrm{mol}$$« -/
theorem p4_baker_stevilo : (0.009326 / 2 : ℝ) = 0.004663 ∧ |(0.50 * 1800 / 96500 / 2 : ℝ) - 0.004663| < 0.0000005 := by
  constructor <;> norm_num [abs_lt]

/-- Primer 4, 4. korak: masa je množina krat molska masa.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#p4-masa
besedilo: »$$m = 0{,}004663 \cdot 63{,}55$$« -/
theorem p4_masa (m n : ℝ) (hn : 0 < n) (hM : 63.55 = m / n) (h : n = 0.004663) : m = 0.004663 * 63.55 := by
  rw [eq_div_iff hn.ne'] at hM; rw [← hM, h]; ring

example := p4_masa (0.004663 * 63.55) 0.004663 (by norm_num) (by norm_num) rfl

/-- Primer 4, 4. korak: masa bakra v pol ure je na tri decimalke 0,296 g, tudi z nezaokroženo množino.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#p4-masa-stevilo
besedilo: »m \approx 0{,}296\,\mathrm{g}$$« -/
theorem p4_masa_stevilo : |(0.004663 * 63.55 : ℝ) - 0.296| < 0.0005 ∧
    |(63.55 * 0.50 * 1800 / (2 * 96500) : ℝ) - 0.296| < 0.0005 := by
  constructor <;> norm_num [abs_lt]

/-- Primer 4, 5. korak: čas za 1,00 g bakra je na sekundo 6074 s.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#p4-cas
besedilo: »$$t = \frac{1{,}00 \cdot 2 \cdot 96\,500}{63{,}55 \cdot 0{,}50} \approx 6074\,\mathrm{s}$$« -/
theorem p4_cas (t : ℝ) (h : 1.00 = 63.55 * 0.50 * t / (2 * 96500)) :
    t = 1.00 * 2 * 96500 / (63.55 * 0.50) ∧ |t - 6074| < 0.5 := by
  have := (cas_obrazec 1.00 63.55 0.50 t 2 96500 (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1 h
  refine ⟨this, ?_⟩
  rw [this]; norm_num [abs_lt]

example := p4_cas (1.00 * 2 * 96500 / (63.55 * 0.50)) (by norm_num)

/-- Primer 4, odgovor: v 30 min 0,296 g, za 1,00 g 6074 s ≈ 101 min.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#p4-odgovor
besedilo: »Odgovor: v pol ure se na ključu izloči $0{,}296\,\mathrm{g}$ bakra. Za $1{,}00\,\mathrm{g}$ bi moral tok teči $6074\,\mathrm{s}$, približno $101\,\mathrm{min}$.« -/
theorem p4_odgovor (m t : ℝ) (hm : m = 63.55 * 0.50 * (30 * 60) / (2 * 96500))
    (h : 1.00 = 63.55 * 0.50 * t / (2 * 96500)) :
    |m - 0.296| < 0.0005 ∧ |t - 6074| < 0.5 ∧ |t / 60 - 101| < 0.5 := by
  have ht := p4_cas t h
  refine ⟨by rw [hm]; norm_num [abs_lt], ht.2, ?_⟩
  have := abs_lt.1 ht.2
  rw [abs_lt]; constructor <;> linarith

example := p4_odgovor (63.55 * 0.50 * (30 * 60) / (2 * 96500)) (1.00 * 2 * 96500 / (63.55 * 0.50)) rfl (by norm_num)

/-! ## Pogoste napake, povzetek, risba -/

/-- −0,76 − 0,34 je negativno, −0,76 + 0,34 = −0,42; nobeno ni napetost člena.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#napaka-vrstni-red
besedilo: »Za cink in baker $-0{,}76 - 0{,}34$ da negativno število, $-0{,}76 + 0{,}34$ pa $-0{,}42$. Obe sta napačni.« -/
theorem napaka_vrstni_red : (-0.76 - 0.34 : ℝ) < 0 ∧ (-0.76 + 0.34 : ℝ) = -0.42 ∧ clen .Cu .Zn ≠ -0.76 - 0.34 ∧
    clen .Cu .Zn ≠ -0.42 := by norm_num [clen, E]

/-- Zn in Ag: 0,80 − (−0,76) = 1,56; z množenjem potenciala z 2 bi dobil 2,36.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#napaka-koeficient
besedilo: »Pri členu cinka in srebra polreakcijo srebra pomnožimo z $2$, potenciala pa ne: $0{,}80 - (-0{,}76) = 1{,}56\,\mathrm{V}$, ne $2{,}36\,\mathrm{V}$.« -/
theorem napaka_koeficient : clen .Ag .Zn = 0.80 - (-0.76) ∧ clen .Ag .Zn = 1.56 ∧ (2 * 0.80 - (-0.76) : ℝ) = 2.36 ∧
    Urejena [(1, ion .Zn 1 0), (2, ion .Ag 1 1)] [(1, ion .Zn 1 2), (2, ion .Ag 1 0)] :=
  ⟨by norm_num [clen, E], by norm_num [clen, E], by norm_num, ⟨by intro e; cases e <;> decide, by decide⟩⟩

/-- Povzetek: napetost je razlika potencialov, Zn in Cu dasta 1,10.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#povzetek-napetost
besedilo: »Napetost člena: $E^\circ_\text{člen} = E^\circ_\text{katoda} - E^\circ_\text{anoda}$; Zn in Cu dasta $1{,}10\,\mathrm{V}$.« -/
theorem povzetek_napetost (U : Par → Par → ℝ) (hE : ∀ x, E x = U x .H) (hU : ∀ x y z, U x z = U x y + U y z) :
    (∀ k a, U k a = E k - E a) ∧ U .Cu .Zn = 1.10 := by
  have h : ∀ k a, U k a = E k - E a := fun k a => napetost U .H k a E hE hU
  exact ⟨h, by rw [h]; norm_num [E]⟩

example := povzetek_napetost clen (fun x => by simp [clen, E]) (fun x y z => by unfold clen; ring)

/-- Povzetek: najmanjša napetost za CuCl₂ je napetost obratnega člena, 1,02 V.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#povzetek-elektroliza
besedilo: »najmanjša napetost je enaka napetosti obratnega člena ($\mathrm{CuCl_2}$: $1{,}02\,\mathrm{V}$).« -/
theorem povzetek_elektroliza : IsLeast {U : ℝ | 0 ≤ U - clen .Cl .Cu} (clen .Cl .Cu) ∧ clen .Cl .Cu = 1.02 :=
  ⟨u_min, by norm_num [clen, E]⟩

/-- Povzetek: Faradayev zakon s F = 96 500.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#povzetek-faraday
besedilo: »**Faradayev zakon**: $m = \dfrac{M \cdot I \cdot t}{z \cdot F}$, $F = 96\,500\,\mathrm{C/mol}$.« -/
theorem povzetek_faraday (m M I t z ne n : ℝ) (hz : 0 < z) (he : ne * 96500 = I * t) (hn : ne = z * n) (hm : m = n * M) :
    m = M * I * t / (z * 96500) :=
  faraday m M I t z 96500 (I * t) ne n hz (by norm_num) rfl (by rw [← he]; field_simp) hn hm

example := povzetek_faraday 1 1 96500 1 1 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Na premici (Mg, Zn, H, Cu, Ag) sta najbolj narazen Mg in Ag; njun člen da največjo napetost.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#premica-najvec
besedilo: »Magnezij in srebro sta najdlje narazen, zato bi njun člen dal največjo napetost na sliki.« -/
theorem premica_najvec : ∀ k ∈ [Par.Mg, .Zn, .H, .Cu, .Ag], ∀ a ∈ [Par.Mg, .Zn, .H, .Cu, .Ag],
    clen k a ≤ clen .Ag .Mg ∧ (clen k a = clen .Ag .Mg → k = .Ag ∧ a = .Mg) := by
  intro k _ a _
  cases k <;> cases a <;> simp_all [clen, E] <;> norm_num

example := premica_najvec Par.Ag (by simp) Par.Mg (by simp)

/-- Bojler: magnezij ima nižji potencial kot železo.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#bojler
besedilo: »Magnezij ima veliko nižji potencial kot železo« -/
theorem bojler : E .Mg < E .Fe ∧ clen .Fe .Mg = 1.93 := by norm_num [clen, E]

/-! ## Preveri se -/

/-- Kviz Mg–Cu: seštevek −2,37 + 0,34 ≈ −2,0 (po velikosti 2,0) ni napetost člena.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#k-mg-sestevek
besedilo: »Tako dobiš, če potenciala sešteješ: $-2{,}37 + 0{,}34$. Napetost je razlika.« -/
theorem k_mg_sestevek : |(|(-2.37 + 0.34 : ℝ)| - 2.0)| < 0.05 ∧ |(-2.37 + 0.34 : ℝ)| ≠ clen .Cu .Mg := by
  rw [show |(-2.37 + 0.34 : ℝ)| = 2.03 by norm_num [abs_of_neg]]
  norm_num [clen, E, abs_lt]

/-- Kviz Mg–Cu: 1,10 V velja za Zn in Cu, ne za Mg in Cu.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#k-mg-zn
besedilo: »$1{,}10\,\mathrm{V}$ velja za cink in baker. Napetost je odvisna od obeh kovin, ne le od bakra.« -/
theorem k_mg_zn : clen .Cu .Zn = 1.10 ∧ clen .Cu .Mg ≠ 1.10 := by norm_num [clen, E]

/-- Kviz Mg–Cu: 2,71 V, Mg je anoda.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#k-mg
besedilo: »$E^\circ_\text{člen} = 0{,}34 - (-2{,}37) = 2{,}71\,\mathrm{V}$; magnezij je anoda.« -/
theorem k_mg : clen .Cu .Mg = 0.34 - (-2.37) ∧ clen .Cu .Mg = 2.71 ∧ E .Mg < E .Cu := by norm_num [clen, E]

/-- Kviz Ag–M: baker da 0,46; iz 1,24 sledi negativen potencial anode.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#k-ag-cu
besedilo: »Baker s srebrom da le $0{,}80 - 0{,}34 = 0{,}46\,\mathrm{V}$. Za $1{,}24\,\mathrm{V}$ mora imeti anoda negativen potencial: $E^\circ_\text{anoda} = E^\circ_\text{katoda} - E^\circ_\text{člen}$.« -/
theorem k_ag_cu (Ea : ℝ) (h : 1.24 = E .Ag - Ea) : clen .Ag .Cu = 0.80 - 0.34 ∧ clen .Ag .Cu = 0.46 ∧ Ea = E .Ag - 1.24 ∧ Ea < 0 := by
  refine ⟨by norm_num [clen, E], by norm_num [clen, E], by linarith, ?_⟩
  norm_num [E] at h; linarith

example := k_ag_cu (-0.44) (by norm_num [E])

/-- Kviz Ag–M: cink da 1,56 > 1,24.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#k-ag-zn
besedilo: »Cink s srebrom da $0{,}80 - (-0{,}76) = 1{,}56\,\mathrm{V}$, kar je preveč.« -/
theorem k_ag_zn : clen .Ag .Zn = 0.80 - (-0.76) ∧ clen .Ag .Zn = 1.56 ∧ (1.24 : ℝ) < 1.56 := by norm_num [clen, E]

/-- Kviz Ag–M: nikelj da 1,05 < 1,24.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#k-ag-ni
besedilo: »Nikelj s srebrom da $0{,}80 - (-0{,}25) = 1{,}05\,\mathrm{V}$, kar je premalo.« -/
theorem k_ag_ni : clen .Ag .Ni = 0.80 - (-0.25) ∧ clen .Ag .Ni = 1.05 ∧ (1.05 : ℝ) < 1.24 := by norm_num [clen, E]

/-- Kviz Ag–M: potencial −0,44 ima natanko železo.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#k-ag-fe
besedilo: »$E^\circ_\text{anoda} = 0{,}80 - 1{,}24 = -0{,}44\,\mathrm{V}$, kar je potencial železa.« -/
theorem k_ag_fe : (0.80 - 1.24 : ℝ) = -0.44 ∧ (∀ p : Par, E p = -0.44 ↔ p = .Fe) ∧ ∀ p : Par, clen .Ag p = 1.24 ↔ p = .Fe := by
  refine ⟨by norm_num, ?_, ?_⟩ <;> intro p <;> cases p <;> norm_num [clen, E]

/-- Kviz bojler: −2,37 < −0,44.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#k-bojler
besedilo: »Magnezij ima nižji potencial ($-2{,}37\,\mathrm{V}$ proti $-0{,}44\,\mathrm{V}$)« -/
theorem k_bojler : E .Mg = -2.37 ∧ E .Fe = -0.44 ∧ E .Mg < E .Fe := by norm_num [E]

/-- Kviz Ni–Ag: seštevek da 0,55, razlika 1,05.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#k-ni-sestevek
besedilo: »Potenciala si seštel. Napetost je razlika $E^\circ_\text{katoda} - E^\circ_\text{anoda} = 0{,}80 - (-0{,}25)$.« -/
theorem k_ni_sestevek : (0.80 + (-0.25) : ℝ) = 0.55 ∧ clen .Ag .Ni = 0.80 - (-0.25) ∧ clen .Ag .Ni ≠ 0.55 := by norm_num [clen, E]

/-- Kviz Ni–Ag: s podvojenim potencialom srebra dobiš 1,85, ne 1,05.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#k-ni-koeficient
besedilo: »Potencial srebra si pomnožil s koeficientom $2$ iz enačbe.« -/
theorem k_ni_koeficient : (2 * 0.80 - (-0.25) : ℝ) = 1.85 ∧ clen .Ag .Ni ≠ 1.85 := by norm_num [clen, E]

/-- Kviz Ni–Ag: 1,05 V.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#k-ni
besedilo: »Srebro ima višji potencial in je katoda, nikelj je anoda: $E^\circ_\text{člen} = 0{,}80\,\mathrm{V} - (-0{,}25\,\mathrm{V}) = 1{,}05\,\mathrm{V}$.« -/
theorem k_ni : E .Ni < E .Ag ∧ clen .Ag .Ni = 0.80 - (-0.25) ∧ clen .Ag .Ni = 1.05 := by norm_num [clen, E]

/-- Kviz katoda: preoblikovanje na potencial katode; odštevanje bi dalo 1,56 + 0,76 = 2,32.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#k-katoda-minus
besedilo: »Anodni potencial si odštel. Iz $E^\circ_\text{člen} = E^\circ_\text{katoda} - E^\circ_\text{anoda}$ sledi $E^\circ_\text{katoda} = E^\circ_\text{člen} + E^\circ_\text{anoda} = 1{,}56 + (-0{,}76)$.« -/
theorem k_katoda_minus (Ec Ek Ea : ℝ) (h : Ec = Ek - Ea) : Ek = Ec + Ea ∧ (1.56 - (-0.76) : ℝ) = 2.32 ∧
    (1.56 + (-0.76) : ℝ) ≠ 2.32 := by
  refine ⟨by linarith, by norm_num, by norm_num⟩

example := k_katoda_minus 1.56 0.80 (-0.76) (by norm_num)

/-- Kviz katoda: 0,80 V, v tabeli natanko srebro.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#k-katoda
besedilo: »$E^\circ_\text{katoda} = E^\circ_\text{člen} + E^\circ_\text{anoda} = 1{,}56\,\mathrm{V} - 0{,}76\,\mathrm{V} = 0{,}80\,\mathrm{V}$. To je srebro.« -/
theorem k_katoda (Ek : ℝ) (h : 1.56 = Ek - E .Zn) : Ek = 1.56 + E .Zn ∧ Ek = 1.56 - 0.76 ∧ Ek = 0.80 ∧
    ∀ p : Par, E p = Ek ↔ p = .Ag := by
  have e : Ek = 0.80 := by norm_num [E] at h; linarith
  subst e
  refine ⟨by norm_num [E], by norm_num, rfl, ?_⟩
  intro p; cases p <;> norm_num [E]

example := k_katoda 0.80 (by norm_num [E])

/-- Kviz KI: voda (−0,83) ima višji potencial kot K⁺ (−2,93).
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#k-ki-voda
besedilo: »V raztopini voda ($-0{,}83\,\mathrm{V}$) sprejema elektrone veliko laže kot $\mathrm{K^+}$ ($-2{,}93\,\mathrm{V}$).« -/
theorem k_ki_voda : (-2.93 : ℝ) < -0.83 := by norm_num

/-- Kviz KI: jodid 0,54 < 1,23.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#k-ki-jodid
besedilo: »Jodidni ioni ($+0{,}54\,\mathrm{V}$) oddajo elektrone laže kot voda ($+1{,}23\,\mathrm{V}$)« -/
theorem k_ki_jodid : (0.54 : ℝ) < 1.23 := by norm_num

/-- Prostornina plina (mL) pri naboju 0,50·965 in z elektronih na molekulo, V_m = 24,5 L/mol. -/
noncomputable def VmL (z : ℝ) : ℝ := 0.50 * 965 / 96500 / z * 24.5 * 1000

/-- Kviz Hofmann: brez deljenja z 2 dobiš 122,5 mL, dvakrat preveč.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#k-hof-z
besedilo: »Pozabil si deliti z $z = 2$: za eno molekulo $\mathrm{H_2}$ sta potrebna dva elektrona.« -/
theorem k_hof_z : VmL 1 = 122.5 ∧ VmL 2 ≠ 122.5 ∧ Urejena [(2, ion .H 1 1), (2, el)] [(1, ion .H 2 0)] :=
  ⟨by norm_num [VmL], by norm_num [VmL], pol_h⟩

/-- Kviz Hofmann: kisik (z = 4) ≈ 30,6 mL, vodika je dvakrat več.
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#k-hof-kisik
besedilo: »To je prostornina kisika na anodi, kjer je $z = 4$. Vodika je dvakrat več.« -/
theorem k_hof_kisik : |VmL 4 - 30.6| < 0.05 ∧ VmL 2 = 2 * VmL 4 := by
  constructor <;> norm_num [VmL, abs_lt]

/-- Kviz Hofmann: 482,5 C, 0,00500 mol elektronov, 0,00250 mol vodika, 61,25 mL (na eno decimalko 61,3; meja vključno).
trditev: KEM-SS-2/galvanski-cleni-in-elektroliza#k-hof
besedilo: »$Q = 0{,}50 \cdot 965 = 482{,}5\,\mathrm{C}$, $n(e^-) = \dfrac{482{,}5}{96\,500} = 0{,}00500\,\mathrm{mol}$. Za molekulo $\mathrm{H_2}$ sta potrebna dva elektrona, zato $n(\mathrm{H_2}) = 0{,}00250\,\mathrm{mol}$ in $V = 0{,}00250 \cdot 24{,}5 \approx 0{,}0613\,\mathrm{L} = 61{,}3\,\mathrm{mL}$.« -/
theorem k_hof (Q ne nH : ℝ) (hQ : Q = 0.50 * 965) (he : ne = Q / 96500) (hn : ne = 2 * nH) :
    Q = 482.5 ∧ ne = 482.5 / 96500 ∧ ne = 0.00500 ∧ nH = 0.00250 ∧ nH * 24.5 = 0.06125 ∧ |nH * 24.5 - 0.0613| ≤ 0.00005 ∧
    |nH * 24.5 * 1000 - 61.3| ≤ 0.05 := by
  have h1 : Q = 482.5 := by rw [hQ]; norm_num
  have h2 : ne = 0.005 := by rw [he, h1]; norm_num
  have h3 : nH = 0.0025 := by linarith
  subst h1 h2 h3
  refine ⟨rfl, by norm_num, by norm_num, by norm_num, by norm_num, ?_, ?_⟩ <;> rw [abs_le] <;> norm_num

example := k_hof 482.5 0.005 0.0025 (by norm_num) (by norm_num) (by norm_num)

end Evklid.Lekcije.KEM_SS_2.GalvanskiCleniInElektroliza
