/-
vir: content/lessons/KEM-SS-2/kisline-in-baze.md
sha256: 0972c6c2ed6d588663fc19334812daddc9593b541ac3958079a9218426c373e6
Model: delec je sestava (število atomov H, N, O, S, C, Cl, P) in naboj. `Delec.plusH` doda en proton (en H več, naboj za 1 višji).
`Par k b` pomeni »k/b je konjugirani par«: k = b + H⁺. `Prenos k b b' k'` je Brønsted-Lowryjeva reakcija k + b → b' + k': kislina k
odda proton (nastane b'), baza b ga sprejme (nastane k'). Vloga v reakciji je torej mesto v `Prenos`. Množine so realna števila
(mol), mmol je tisočina mola. Imena snovi in fazna stanja niso modelirana.
Ni v Leanu: katere reakcije res potečejo in v katero smer (moč kisline, puščica → ali ⇌); nevezni elektronski par; Arrheniusova
definicija in primerjava teorij; zgodbe (Jupiter, Venera, Enkelad, Mars), dim NH₄Cl, simulacija, risba, analogija z žogo; pravilo
»močnejša kislina, šibkejša konjugirana baza«; vprašanja nalog in razdelek s simboli.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.KEM_SS_2.KislineInBaze

/-! ## Model -/

/-- Delec: števila atomov in naboj q. -/
structure Delec where
  /-- vodik -/
  H : ℕ := 0
  /-- dušik -/
  N : ℕ := 0
  /-- kisik -/
  O : ℕ := 0
  /-- žveplo -/
  S : ℕ := 0
  /-- ogljik -/
  C : ℕ := 0
  /-- klor -/
  Cl : ℕ := 0
  /-- fosfor -/
  P : ℕ := 0
  /-- naboj -/
  q : ℤ := 0
  deriving DecidableEq

/-- Delec, ki sprejme proton: en H več, naboj za 1 višji. -/
def Delec.plusH (d : Delec) : Delec := { d with H := d.H + 1, q := d.q + 1 }

/-- Konjugirani par: kislina k in njena konjugirana baza b (k = b + H⁺). -/
def Par (k b : Delec) : Prop := k = b.plusH

/-- Prenos protona k + b → b' + k': k odda proton, b ga sprejme. -/
def Prenos (k b b' k' : Delec) : Prop := Par k b' ∧ Par k' b

instance (k b : Delec) : Decidable (Par k b) := inferInstanceAs (Decidable (k = b.plusH))
instance (k b b' k' : Delec) : Decidable (Prenos k b b' k') := inferInstanceAs (Decidable (Par k b' ∧ Par k' b))

/-- H₂O -/
def voda : Delec := { H := 2, O := 1 }
/-- H₃O⁺ -/
def H3O : Delec := { H := 3, O := 1, q := 1 }
/-- OH⁻ -/
def OH : Delec := { H := 1, O := 1, q := -1 }
/-- HCl -/
def HCl : Delec := { H := 1, Cl := 1 }
/-- Cl⁻ -/
def Cl : Delec := { Cl := 1, q := -1 }
/-- NH₃ -/
def NH3 : Delec := { H := 3, N := 1 }
/-- NH₄⁺ -/
def NH4 : Delec := { H := 4, N := 1, q := 1 }
/-- H₂S -/
def H2S : Delec := { H := 2, S := 1 }
/-- HS⁻ -/
def HS : Delec := { H := 1, S := 1, q := -1 }
/-- S²⁻ -/
def S2 : Delec := { S := 1, q := -2 }
/-- H₂SO₄ -/
def H2SO4 : Delec := { H := 2, S := 1, O := 4 }
/-- HSO₄⁻ -/
def HSO4 : Delec := { H := 1, S := 1, O := 4, q := -1 }
/-- H₂CO₃ -/
def H2CO3 : Delec := { H := 2, C := 1, O := 3 }
/-- HCO₃⁻ -/
def HCO3 : Delec := { H := 1, C := 1, O := 3, q := -1 }
/-- CO₃²⁻ -/
def CO3 : Delec := { C := 1, O := 3, q := -2 }
/-- HClO₄ -/
def HClO4 : Delec := { H := 1, Cl := 1, O := 4 }
/-- ClO₄⁻ -/
def ClO4 : Delec := { Cl := 1, O := 4, q := -1 }
/-- HPO₄²⁻ -/
def HPO4 : Delec := { H := 1, P := 1, O := 4, q := -2 }
/-- PO₄³⁻ -/
def PO4 : Delec := { P := 1, O := 4, q := -3 }

/-- Vsaka baza ima natanko eno konjugirano kislino, vsaka kislina kvečjemu eno konjugirano bazo.
pomozno -/
theorem par_enolicen (k k' b b' : Delec) (h : Par k b) : (Par k' b ↔ k' = k) ∧ (Par k b' ↔ b' = b) := by
  constructor
  · unfold Par at *; rw [h]
  · unfold Par at *
    subst h
    constructor
    · intro h
      cases b; cases b'
      simp only [Delec.plusH, Delec.mk.injEq] at h ⊢
      omega
    · rintro rfl; rfl

/-! ## Razlaga -/

/-- HCl odda proton (kislina), voda ga sprejme (baza): HCl + H₂O → Cl⁻ + H₃O⁺.
trditev: KEM-SS-2/kisline-in-baze#hcl-voda
besedilo: »$$\mathrm{HCl} + \mathrm{H_2O} \to \mathrm{Cl^-} + \mathrm{H_3O^+}$$« -/
theorem hcl_voda : Prenos HCl voda Cl H3O := by decide

/-- V tej reakciji je voda baza in ne kislina: nastali H₃O⁺ je voda s protonom več, Cl⁻ pa ni nastal iz vode.
trditev: KEM-SS-2/kisline-in-baze#hcl-vlogi
besedilo: »$\mathrm{HCl}$ odda proton, zato je kislina. Voda ga sprejme, zato je v tej reakciji **baza**« -/
theorem hcl_vlogi : Par HCl Cl ∧ Par H3O voda ∧ ¬ Prenos voda HCl Cl H3O := by decide

/-- NH₃ + H₂O ⇌ NH₄⁺ + OH⁻: proton preide z vode na amonijak.
trditev: KEM-SS-2/kisline-in-baze#nh3-voda
besedilo: »$$\mathrm{NH_3} + \mathrm{H_2O} \rightleftharpoons \mathrm{NH_4^+} + \mathrm{OH^-}$$« -/
theorem nh3_voda : Prenos voda NH3 OH NH4 := by decide

/-- OH⁻ nastane iz vode, ki odda proton; amonijak nima kisika, sprejme proton in postane NH₄⁺.
trditev: KEM-SS-2/kisline-in-baze#oh-iz-vode
besedilo: »Ioni $\mathrm{OH^-}$ torej ne pridejo iz amonijaka. Nastanejo iz vode, ki je oddala proton. Amonijak je baza, ker proton sprejme.« -/
theorem oh_iz_vode : Par voda OH ∧ OH.O = 1 ∧ NH3.O = 0 ∧ Par NH4 NH3 := by decide

/-- HCl + NH₃ → Cl⁻ + NH₄⁺: prenos protona brez vode; iona imata nasprotna naboja.
trditev: KEM-SS-2/kisline-in-baze#dim
besedilo: »$\mathrm{HCl}$ odda proton, $\mathrm{NH_3}$ ga sprejme. Nastaneta iona $\mathrm{NH_4^+}$ in $\mathrm{Cl^-}$« -/
theorem dim : Prenos HCl NH3 Cl NH4 ∧ NH4.q + Cl.q = 0 := by decide

/-- Ob HCl voda proton sprejme, ob NH₃ ga odda.
trditev: KEM-SS-2/kisline-in-baze#voda-dve-vlogi
besedilo: »Ob klorovodiku voda proton sprejme, ob amonijaku ga odda.« -/
theorem voda_dve_vlogi : Prenos HCl voda Cl H3O ∧ Prenos voda NH3 OH NH4 := by decide

/-- Voda, HCO₃⁻ in HS⁻ imajo vsak svojo konjugirano kislino in konjugirano bazo (H₃O⁺/OH⁻, H₂CO₃/CO₃²⁻, H₂S/S²⁻).
trditev: KEM-SS-2/kisline-in-baze#amfoterne
besedilo: »Taki so voda, hidrogenkarbonatni ion $\mathrm{HCO_3^-}$ in hidrogensulfidni ion $\mathrm{HS^-}$.« -/
theorem amfoterne : (Par H3O voda ∧ Par voda OH) ∧ (Par H2CO3 HCO3 ∧ Par HCO3 CO3) ∧ (Par H2S HS ∧ Par HS S2) := by decide

/-- HCl/Cl⁻: en H manj, naboj za 1 nižji.
trditev: KEM-SS-2/kisline-in-baze#tab-hcl
besedilo: »| $\mathrm{HCl}$ | $\mathrm{Cl^-}$ | en H manj, naboj za 1 nižji |« -/
theorem tab_hcl : Par HCl Cl ∧ Cl.H + 1 = HCl.H ∧ Cl.q = HCl.q - 1 := by decide

/-- H₃O⁺/H₂O: en H manj, naboj za 1 nižji.
trditev: KEM-SS-2/kisline-in-baze#tab-h3o
besedilo: »| $\mathrm{H_3O^+}$ | $\mathrm{H_2O}$ | en H manj, naboj za 1 nižji |« -/
theorem tab_h3o : Par H3O voda ∧ voda.H + 1 = H3O.H ∧ voda.q = H3O.q - 1 := by decide

/-- NH₄⁺/NH₃: en H manj, naboj za 1 nižji.
trditev: KEM-SS-2/kisline-in-baze#tab-nh4
besedilo: »| $\mathrm{NH_4^+}$ | $\mathrm{NH_3}$ | en H manj, naboj za 1 nižji |« -/
theorem tab_nh4 : Par NH4 NH3 ∧ NH3.H + 1 = NH4.H ∧ NH3.q = NH4.q - 1 := by decide

/-- H₂S/HS⁻: en H manj, naboj za 1 nižji.
trditev: KEM-SS-2/kisline-in-baze#tab-h2s
besedilo: »| $\mathrm{H_2S}$ | $\mathrm{HS^-}$ | en H manj, naboj za 1 nižji |« -/
theorem tab_h2s : Par H2S HS ∧ HS.H + 1 = H2S.H ∧ HS.q = H2S.q - 1 := by decide

/-- Splošno: nevtralna kislina HA (konjugirana baza A) in nevtralna baza B dasta A z nabojem −1 in HB⁺ z nabojem +1;
skupno število H in skupni naboj se ohranita.
trditev: KEM-SS-2/kisline-in-baze#splosno
besedilo: »$$\mathrm{HA} + \mathrm{B} \rightleftharpoons \mathrm{A^-} + \mathrm{HB^+}$$« -/
theorem splosno (HA B A HB : Delec) (h : Prenos HA B A HB) (hA : HA.q = 0) (hB : B.q = 0) :
    A.q = -1 ∧ HB.q = 1 ∧ HA.H + B.H = A.H + HB.H ∧ HA.q + B.q = A.q + HB.q := by
  obtain ⟨h1, h2⟩ := h
  unfold Par at h1 h2
  subst h1 h2
  simp only [Delec.plusH] at hA ⊢
  omega

example := splosno HCl NH3 Cl NH4 (by decide) (by decide) (by decide)

/-- Člana para se razlikujeta za natanko en proton: en H, naboj 1, drugi atomi so enaki.
trditev: KEM-SS-2/kisline-in-baze#dva-para
besedilo: »V njej sta vedno **dva** para: $\mathrm{HA}/\mathrm{A^-}$ in $\mathrm{HB^+}/\mathrm{B}$. Člana para se razlikujeta za natanko en proton.« -/
theorem dva_para (k b b' k' : Delec) : Prenos k b b' k' ↔
    (k.H = b'.H + 1 ∧ k.q = b'.q + 1 ∧ (k.N, k.O, k.S, k.C, k.Cl, k.P) = (b'.N, b'.O, b'.S, b'.C, b'.Cl, b'.P)) ∧
    (k'.H = b.H + 1 ∧ k'.q = b.q + 1 ∧ (k'.N, k'.O, k'.S, k'.C, k'.Cl, k'.P) = (b.N, b.O, b.S, b.C, b.Cl, b.P)) := by
  cases k; cases b; cases b'; cases k'
  simp only [Prenos, Par, Delec.plusH, Delec.mk.injEq, Prod.mk.injEq]
  tauto

/-- Tudi obratna reakcija je prenos protona: HB⁺ ga odda ionu A⁻.
trditev: KEM-SS-2/kisline-in-baze#obratna
besedilo: »Tudi ta je prenos protona: $\mathrm{HB^+}$ odda proton ionu $\mathrm{A^-}$.« -/
theorem obratna (k b b' k' : Delec) : Prenos k b b' k' ↔ Prenos k' b' b k := by
  unfold Prenos; exact and_comm

/-- Voda: konjugirana baza je natanko OH⁻, konjugirana kislina natanko H₃O⁺.
trditev: KEM-SS-2/kisline-in-baze#sorodnici
besedilo: »Konjugirana baza je $\mathrm{OH^-}$ (voda izgubi proton), konjugirana kislina pa $\mathrm{H_3O^+}$ (voda sprejme proton)« -/
theorem sorodnici (x : Delec) : (Par voda x ↔ x = OH) ∧ (Par x voda ↔ x = H3O) :=
  ⟨(par_enolicen voda voda OH x (by decide)).2, (par_enolicen H3O x voda voda (by decide)).1⟩

/-! ## Primer 1: H₂SO₄ -/

/-- H₂SO₄ izgubi proton: naboj z 0 na −1, nastane natanko HSO₄⁻.
trditev: KEM-SS-2/kisline-in-baze#p1-kislina
besedilo: »$\mathrm{H_2SO_4}$ izgubi en H in naboj se zniža z $0$ na $-1$: nastane $\mathrm{HSO_4^-}$. Ker proton odda, je kislina.« -/
theorem p1_kislina (x : Delec) : (Par H2SO4 x ↔ x = HSO4) ∧ H2SO4.q = 0 ∧ HSO4.q = -1 ∧ HSO4.H + 1 = H2SO4.H :=
  ⟨(par_enolicen H2SO4 H2SO4 HSO4 x (by decide)).2, by decide, by decide, by decide⟩

/-- Voda sprejme proton: nastane natanko H₃O⁺.
trditev: KEM-SS-2/kisline-in-baze#p1-baza
besedilo: »Voda proton sprejme, zato je baza. Nastane $\mathrm{H_3O^+}$.« -/
theorem p1_baza (x : Delec) : Par x voda ↔ x = H3O := (sorodnici x).2

/-- H₂SO₄ + H₂O → HSO₄⁻ + H₃O⁺ je prenos protona s kislino H₂SO₄ in bazo H₂O.
trditev: KEM-SS-2/kisline-in-baze#p1-enacba
besedilo: »Enačba: $\mathrm{H_2SO_4} + \mathrm{H_2O} \to \mathrm{HSO_4^-} + \mathrm{H_3O^+}$.« -/
theorem p1_enacba : Prenos H2SO4 voda HSO4 H3O := by decide

/-- Oba konjugirana para; v obratnem vrstnem redu (baza prva) to nista para.
trditev: KEM-SS-2/kisline-in-baze#p1-para
besedilo: »Para: $\mathrm{H_2SO_4}/\mathrm{HSO_4^-}$ in $\mathrm{H_3O^+}/\mathrm{H_2O}$. Kislino vedno pišemo prvo.« -/
theorem p1_para : Par H2SO4 HSO4 ∧ Par H3O voda ∧ ¬ Par HSO4 H2SO4 ∧ ¬ Par voda H3O := by decide

/-- Odgovor: če H₂SO₄ odda proton vodi, sta produkta natanko HSO₄⁻ in H₃O⁺.
trditev: KEM-SS-2/kisline-in-baze#p1-odgovor
besedilo: »Odgovor: žveplova kislina je kislina, voda je baza; konjugirana para sta $\mathrm{H_2SO_4}/\mathrm{HSO_4^-}$ in $\mathrm{H_3O^+}/\mathrm{H_2O}$.« -/
theorem p1_odgovor (x y : Delec) : Prenos H2SO4 voda x y ↔ x = HSO4 ∧ y = H3O := by
  unfold Prenos; rw [(p1_kislina x).1, p1_baza]

/-! ## Primer 2: NH₃ in H₂S -/

/-- Člana para se razlikujeta za en H⁺ (dodani proton ima en H in naboj +1).
trditev: KEM-SS-2/kisline-in-baze#p2-pravilo
besedilo: »Člana para se razlikujeta za en $\mathrm{H^+}$.« -/
theorem p2_pravilo (k b : Delec) (h : Par k b) : k.H = b.H + 1 ∧ k.q = b.q + 1 := by
  unfold Par at h; subst h; exact ⟨rfl, rfl⟩

example := p2_pravilo H2S HS (by decide)

/-- NH₃ + H₂S → NH₄⁺ + HS⁻; naboja ionov se izravnata v trdnini NH₄SH.
trditev: KEM-SS-2/kisline-in-baze#p2-enacba
besedilo: »Enačbo zapišemo z ioni: $\mathrm{NH_3} + \mathrm{H_2S} \to \mathrm{NH_4^+} + \mathrm{HS^-}$.« -/
theorem p2_enacba : Prenos H2S NH3 HS NH4 ∧ NH4.q + HS.q = 0 := by decide

/-- NH₃ dobi en H in naboj +1.
trditev: KEM-SS-2/kisline-in-baze#p2-baza
besedilo: »$\mathrm{NH_3}$ dobi en H in naboj $+1$, torej proton sprejme: je baza.« -/
theorem p2_baza : NH4 = NH3.plusH ∧ NH4.H = NH3.H + 1 ∧ NH4.q = 1 := by decide

/-- H₂S izgubi en H in dobi naboj −1.
trditev: KEM-SS-2/kisline-in-baze#p2-kislina
besedilo: »$\mathrm{H_2S}$ izgubi en H in dobi naboj $-1$, torej proton odda: je kislina.« -/
theorem p2_kislina : H2S = HS.plusH ∧ HS.H + 1 = H2S.H ∧ HS.q = -1 := by decide

/-- Para H₂S/HS⁻ in NH₄⁺/NH₃.
trditev: KEM-SS-2/kisline-in-baze#p2-para
besedilo: »Para: $\mathrm{H_2S}/\mathrm{HS^-}$ in $\mathrm{NH_4^+}/\mathrm{NH_3}$.« -/
theorem p2_para : Par H2S HS ∧ Par NH4 NH3 := by decide

/-- Odgovor: od obeh razporeditev vlog da samo kislina H₂S in baza NH₃ iona NH₄⁺ in HS⁻; NH₃ nima kisika (ne skupine OH).
trditev: KEM-SS-2/kisline-in-baze#p2-odgovor
besedilo: »vodikov sulfid je kislina, amonijak baza.« -/
theorem p2_odgovor (k b : Delec) (h : (k = H2S ∧ b = NH3) ∨ (k = NH3 ∧ b = H2S)) :
    ((Prenos k b HS NH4 ∨ Prenos k b NH4 HS) ↔ (k = H2S ∧ b = NH3)) ∧ NH3.O = 0 := by
  rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> decide

example := p2_odgovor H2S NH3 (Or.inl ⟨rfl, rfl⟩)

/-! ## Primer 3: HCO₃⁻ -/

/-- Konjugirana kislina = baza + H⁺.
trditev: KEM-SS-2/kisline-in-baze#p3-pravilo
besedilo: »Konjugirana kislina = baza + $\mathrm{H^+}$.« -/
theorem p3_pravilo (k b : Delec) : Par k b ↔ k = b.plusH := Iff.rfl

/-- HCO₃⁻ + H₂O ⇌ CO₃²⁻ + H₃O⁺ s paroma HCO₃⁻/CO₃²⁻ in H₃O⁺/H₂O.
trditev: KEM-SS-2/kisline-in-baze#p3-kislina
besedilo: »$\mathrm{HCO_3^-}$ kot kislina odda proton vodi: $\mathrm{HCO_3^-} + \mathrm{H_2O} \rightleftharpoons \mathrm{CO_3^{2-}} + \mathrm{H_3O^+}$. Para: $\mathrm{HCO_3^-}/\mathrm{CO_3^{2-}}$ in $\mathrm{H_3O^+}/\mathrm{H_2O}$.« -/
theorem p3_kislina : Prenos HCO3 voda CO3 H3O ∧ Par HCO3 CO3 ∧ Par H3O voda := by decide

/-- HCO₃⁻ + H₂O ⇌ H₂CO₃ + OH⁻ s paroma H₂CO₃/HCO₃⁻ in H₂O/OH⁻.
trditev: KEM-SS-2/kisline-in-baze#p3-baza
besedilo: »$\mathrm{HCO_3^-}$ kot baza sprejme proton od vode: $\mathrm{HCO_3^-} + \mathrm{H_2O} \rightleftharpoons \mathrm{H_2CO_3} + \mathrm{OH^-}$. Para: $\mathrm{H_2CO_3}/\mathrm{HCO_3^-}$ in $\mathrm{H_2O}/\mathrm{OH^-}$.« -/
theorem p3_baza : Prenos voda HCO3 OH H2CO3 ∧ Par H2CO3 HCO3 ∧ Par voda OH := by decide

/-- V prvi enačbi vlogo kisline ne more imeti voda, v drugi je ne more imeti HCO₃⁻.
trditev: KEM-SS-2/kisline-in-baze#p3-vlogi
besedilo: »Vlogo zamenja tudi voda: v prvi enačbi je baza, v drugi kislina.« -/
theorem p3_vlogi : (Prenos HCO3 voda CO3 H3O ∧ ¬ Prenos voda HCO3 CO3 H3O) ∧
    (Prenos voda HCO3 OH H2CO3 ∧ ¬ Prenos HCO3 voda OH H2CO3) := by decide

/-- Karbonatnemu ionu dodamo proton: naboj z −2 na −1, nastane natanko HCO₃⁻.
trditev: KEM-SS-2/kisline-in-baze#p3-karbonat
besedilo: »Ionu $\mathrm{CO_3^{2-}}$ dodamo H, naboj se zviša z $-2$ na $-1$: dobimo $\mathrm{HCO_3^-}$« -/
theorem p3_karbonat (x : Delec) : (Par x CO3 ↔ x = HCO3) ∧ CO3.q = -2 ∧ HCO3.q = -1 ∧ HCO3.H = CO3.H + 1 :=
  ⟨(par_enolicen HCO3 x CO3 CO3 (by decide)).1, by decide, by decide, by decide⟩

/-- Odgovor: HCO₃⁻ odda ali sprejme proton; konjugirana kislina iona CO₃²⁻ je HCO₃⁻.
trditev: KEM-SS-2/kisline-in-baze#p3-odgovor
besedilo: »Odgovor: $\mathrm{HCO_3^-}$ je amfoteren; konjugirana kislina karbonatnega iona je $\mathrm{HCO_3^-}$.« -/
theorem p3_odgovor : (Par HCO3 CO3 ∧ Par H2CO3 HCO3) ∧ ∀ x, Par x CO3 ↔ x = HCO3 :=
  ⟨by decide, fun x => (p3_karbonat x).1⟩

/-! ## Primer 4: HClO₄ -/

/-- Konjugirana kislina: en H več, naboj za 1 višji.
trditev: KEM-SS-2/kisline-in-baze#p4-pravilo
besedilo: »Konjugirana kislina = baza + $\mathrm{H^+}$ (en H več, naboj za 1 višji).« -/
theorem p4_pravilo (b : Delec) : Par b.plusH b ∧ b.plusH.H = b.H + 1 ∧ b.plusH.q = b.q + 1 := ⟨rfl, rfl, rfl⟩

/-- ClO₄⁻ s protonom: naboj z −1 na 0, nastane natanko HClO₄.
trditev: KEM-SS-2/kisline-in-baze#p4-kislina
besedilo: »Ionu $\mathrm{ClO_4^-}$ dodamo en H, naboj se zviša z $-1$ na $0$: kislina je $\mathrm{HClO_4}$« -/
theorem p4_kislina (x : Delec) : (Par x ClO4 ↔ x = HClO4) ∧ ClO4.q = -1 ∧ HClO4.q = 0 :=
  ⟨(par_enolicen HClO4 x ClO4 ClO4 (by decide)).1, by decide, by decide⟩

/-- HClO₄ + H₂O → ClO₄⁻ + H₃O⁺ in oba para.
trditev: KEM-SS-2/kisline-in-baze#p4-enacba
besedilo: »$\mathrm{HClO_4} + \mathrm{H_2O} \to \mathrm{ClO_4^-} + \mathrm{H_3O^+}$. Para sta $\mathrm{HClO_4}/\mathrm{ClO_4^-}$ in $\mathrm{H_3O^+}/\mathrm{H_2O}$« -/
theorem p4_enacba : Prenos HClO4 voda ClO4 H3O ∧ Par HClO4 ClO4 ∧ Par H3O voda := by decide

/-! ## Pogoste napake in povzetek -/

/-- NH₃, HS⁻ in CO₃²⁻ sprejmejo proton (nastanejo NH₄⁺, H₂S, HCO₃⁻), čeprav nimajo skupine OH (NH₃ in HS⁻ nimata O, CO₃²⁻ nima H).
trditev: KEM-SS-2/kisline-in-baze#napaka-oh
besedilo: »Baze so tudi $\mathrm{NH_3}$, $\mathrm{HS^-}$ in $\mathrm{CO_3^{2-}}$.« -/
theorem napaka_oh : (Par NH4 NH3 ∧ Par H2S HS ∧ Par HCO3 CO3) ∧ NH3.O = 0 ∧ HS.O = 0 ∧ CO3.H = 0 := by decide

/-- HCl/H₂O ni konjugirani par (v nobenem vrstnem redu); para HCl/Cl⁻ in H₃O⁺/H₂O imata po en člen na vsaki strani.
trditev: KEM-SS-2/kisline-in-baze#napaka-reaktanta
besedilo: »Reaktanta sta kislina in baza *različnih* parov. Popravek: člana para se razlikujeta za natanko en proton, zato je eden na levi, drugi na desni.« -/
theorem napaka_reaktanta : ¬ Par HCl voda ∧ ¬ Par voda HCl ∧ Par HCl Cl ∧ Par H3O voda := by decide

/-- Iz HPO₄²⁻ po oddaji protona nastane natanko PO₄³⁻ (naboj se zniža za 1), ne delec z nabojem −1.
trditev: KEM-SS-2/kisline-in-baze#napaka-naboj
besedilo: »Ko odvzameš $+1$, se naboj *zniža* za 1: pravilno je $\mathrm{PO_4^{3-}}$.« -/
theorem napaka_naboj (x : Delec) : (Par HPO4 x ↔ x = PO4) ∧ PO4.q = HPO4.q - 1 ∧ ¬ Par HPO4 { PO4 with q := -1 } :=
  ⟨(par_enolicen HPO4 HPO4 PO4 x (by decide)).2, by decide, by decide⟩

/-- Voda je ob HCl baza, ob NH₃ kislina.
trditev: KEM-SS-2/kisline-in-baze#napaka-vloga
besedilo: »Voda je ob klorovodiku baza, ob amonijaku kislina.« -/
theorem napaka_vloga : Prenos HCl voda Cl H3O ∧ Prenos voda NH3 OH NH4 ∧ ¬ Prenos NH3 voda OH NH4 := by decide

/-- Povzetek: v vsaki reakciji sta dva para (kislina z leve in baza z desne ter obratno).
trditev: KEM-SS-2/kisline-in-baze#povzetek-para
besedilo: »Konjugirani par: kislina in baza, ki se razlikujeta za en proton ($\mathrm{HA}/\mathrm{A^-}$). V vsaki reakciji sta dva para.« -/
theorem povzetek_para (k b b' k' : Delec) (h : Prenos k b b' k') : (Par k b' ∧ Par k' b) ∧ k.H = b'.H + 1 ∧ k'.H = b.H + 1 :=
  ⟨h, (p2_pravilo k b' h.1).1, (p2_pravilo k' b h.2).1⟩

example := povzetek_para HCl voda Cl H3O (by decide)

/-- Povzetek: odvzem protona da en H manj in naboj za 1 nižji, dodatek en H več in naboj za 1 višji.
trditev: KEM-SS-2/kisline-in-baze#povzetek-naboj
besedilo: »Kislini odvzamemo $\mathrm{H^+}$: en H manj, naboj za 1 nižji. Bazi dodamo $\mathrm{H^+}$: en H več, naboj za 1 višji.« -/
theorem povzetek_naboj (k b : Delec) (h : Par k b) : (b.H + 1 = k.H ∧ b.q = k.q - 1) ∧ (k.H = b.H + 1 ∧ k.q = b.q + 1) := by
  obtain ⟨h1, h2⟩ := p2_pravilo k b h
  exact ⟨⟨h1.symm, by omega⟩, h1, h2⟩

example := povzetek_naboj HCl Cl (by decide)

/-- Povzetek: voda in HCO₃⁻ sta v eni reakciji kislina, v drugi baza.
trditev: KEM-SS-2/kisline-in-baze#povzetek-amfoterne
besedilo: »Amfoterne snovi (voda, $\mathrm{HCO_3^-}$) so lahko kislina ali baza, odvisno od partnerja.« -/
theorem povzetek_amfoterne : (Prenos voda NH3 OH NH4 ∧ Prenos HCl voda Cl H3O) ∧
    (Prenos HCO3 voda CO3 H3O ∧ Prenos voda HCO3 OH H2CO3) := by decide

/-- Slika: v paru ima kislina vedno en H več kot baza.
trditev: KEM-SS-2/kisline-in-baze#slika
besedilo: »vsak par leži v isti vrstici, kislina pa ima vedno en H več.« -/
theorem slika (k b : Delec) (h : Par k b) : k.H = b.H + 1 := (p2_pravilo k b h).1

example := slika HCl Cl (by decide)

/-- Vsak delec, ki dobi proton, ima naboj za 1 višji.
trditev: KEM-SS-2/kisline-in-baze#zoga
besedilo: »proton pa vsakemu delcu, ki ga dobi, naboj zviša za 1.« -/
theorem zoga (d : Delec) : d.plusH.q = d.q + 1 := by rfl

/-! ## Preveri se -/

/-- Kviz HPO₄²⁻: naboj konjugirane baze je za 1 nižji (−3), ne višji (−1).
trditev: KEM-SS-2/kisline-in-baze#k-visji
besedilo: »Ko odvzameš pozitivni proton, se naboj ne zviša, ampak zniža za 1.« -/
theorem k_visji (x : Delec) (h : Par HPO4 x) : x.q = HPO4.q - 1 ∧ x.q ≠ HPO4.q + 1 := by
  rw [(napaka_naboj x).1] at h; subst h; decide

example := k_visji PO4 (by decide)

/-- Kviz HPO₄²⁻: proton ima naboj +1, zato se naboj delca ob oddaji spremeni.
trditev: KEM-SS-2/kisline-in-baze#k-isti
besedilo: »Proton ima naboj $+1$, zato se naboj delca ob oddaji spremeni.« -/
theorem k_isti (k b : Delec) (h : Par k b) : k.q - b.q = 1 ∧ b.q ≠ k.q := by
  have := (p2_pravilo k b h).2
  constructor <;> omega

example := k_isti HPO4 PO4 (by decide)

/-- Kviz HPO₄²⁻: konjugirana baza je PO₄³⁻ z nabojem −3.
trditev: KEM-SS-2/kisline-in-baze#k-fosfat
besedilo: »Konjugirana baza ima en H manj in naboj za 1 nižji: $\mathrm{HPO_4^{2-}} \to \mathrm{PO_4^{3-}}$.« -/
theorem k_fosfat (x : Delec) : (Par HPO4 x ↔ x = PO4) ∧ PO4.q = -3 ∧ PO4.H + 1 = HPO4.H :=
  ⟨(napaka_naboj x).1, by decide, by decide⟩

/-- Kviz Miha: NH₃ in OH⁻ nista par v nobenem vrstnem redu; NH₃ ima dušik, OH⁻ ga nima.
trditev: KEM-SS-2/kisline-in-baze#k-miha-napaka
besedilo: »$\mathrm{NH_3}$ in $\mathrm{OH^-}$ se ne razlikujeta za en proton; sploh nimata istih atomov.« -/
theorem k_miha_napaka : ¬ Par NH3 OH ∧ ¬ Par OH NH3 ∧ NH3.N ≠ OH.N ∧ NH3.O ≠ OH.O := by decide

/-- Kviz Miha: člana para imata iste druge atome in se razlikujeta za en H⁺; Mihova para to nista, prava para sta NH₄⁺/NH₃ in H₂O/OH⁻.
trditev: KEM-SS-2/kisline-in-baze#k-miha
besedilo: »Par sestavljata delca z istimi atomi, ki se razlikujeta za en $\mathrm{H^+}$.« -/
theorem k_miha : (∀ k b : Delec, Par k b → (k.N, k.O, k.S, k.C, k.Cl, k.P) = (b.N, b.O, b.S, b.C, b.Cl, b.P) ∧ k.H = b.H + 1 ∧
    k.q = b.q + 1) ∧ (¬ Par NH3 OH ∧ ¬ Par voda NH4) ∧ (Par NH4 NH3 ∧ Par voda OH) := by
  refine ⟨?_, by decide, by decide⟩
  intro k b h
  unfold Par at h; subst h; exact ⟨rfl, rfl, rfl⟩

example := k_miha.1 NH4 NH3 (by decide)

/-- Kviz voda: v prvi reakciji nastane iz nje H₃O⁺, v drugi OH⁻.
trditev: KEM-SS-2/kisline-in-baze#k-voda-reagira
besedilo: »enkrat nastane $\mathrm{H_3O^+}$, drugič $\mathrm{OH^-}$.« -/
theorem k_voda_reagira : Par H3O voda ∧ Par voda OH ∧ Prenos HCl voda Cl H3O ∧ Prenos voda NH3 OH NH4 := by decide

/-- Kviz voda: ob HCl proton sprejme, ob amonijaku ga odda.
trditev: KEM-SS-2/kisline-in-baze#k-voda
besedilo: »proton sprejme, ob amonijaku ga odda.« -/
theorem k_voda : (Prenos HCl voda Cl H3O ∧ ¬ Prenos voda HCl Cl H3O) ∧ (Prenos voda NH3 OH NH4 ∧ ¬ Prenos NH3 voda OH NH4) := by
  decide

/-- Kviz zgaga: H₃O⁺ odda proton in postane voda.
trditev: KEM-SS-2/kisline-in-baze#k-zgaga-kislina
besedilo: »Oksonijev ion proton odda (postane voda), zato je kislina.« -/
theorem k_zgaga_kislina : Prenos H3O HCO3 voda H2CO3 ∧ Par H3O voda := by decide

/-- Kviz zgaga: HCO₃⁻ sprejme proton in postane H₂CO₃; ion je amfoteren.
trditev: KEM-SS-2/kisline-in-baze#k-zgaga-baza
besedilo: »$\mathrm{HCO_3^-}$ sprejme proton in postane $\mathrm{H_2CO_3}$, zato je baza« -/
theorem k_zgaga_baza : Prenos H3O HCO3 voda H2CO3 ∧ ¬ Prenos HCO3 H3O voda H2CO3 ∧ (Par H2CO3 HCO3 ∧ Par HCO3 CO3) := by decide

/-- Kviz soda: 0,010 mol je 10 mmol.
trditev: KEM-SS-2/kisline-in-baze#k-soda-mol
besedilo: »To je množina v molih. Pretvori jo v milimole: $1\,\mathrm{mol} = 1000\,\mathrm{mmol}$.« -/
theorem k_soda_mol : (0.84 / 84 : ℝ) = 0.01 ∧ (0.01 * 1000 : ℝ) = 10 ∧ ∀ n : ℝ, n / (1 / 1000) = n * 1000 := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  intro n; ring

/-- n-krat dodani proton.
pomozno -/
theorem dodaj_n (d : Delec) (n : ℕ) : (Delec.plusH^[n] d).H = d.H + n ∧ (Delec.plusH^[n] d).q = d.q + n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Function.iterate_succ_apply']
    simp only [Delec.plusH, ih.1, ih.2]
    push_cast; constructor <;> ring

/-- Kviz soda: iz HCO₃⁻ nastane H₂CO₃ natanko z enim protonom, ne z dvema.
trditev: KEM-SS-2/kisline-in-baze#k-soda-razmerje
besedilo: »Razmerje je $1 : 1$: en ion $\mathrm{HCO_3^-}$ sprejme le en proton, ko nastane $\mathrm{H_2CO_3}$.« -/
theorem k_soda_razmerje (n : ℕ) : Delec.plusH^[n] HCO3 = H2CO3 ↔ n = 1 := by
  constructor
  · intro h
    have h1 := (dodaj_n HCO3 n).1
    rw [h] at h1
    have h2 : H2CO3.H = 2 := by decide
    have h3 : HCO3.H = 1 := by decide
    omega
  · rintro rfl; decide

/-- Kviz soda: n = 0,84/84 = 0,010 mol; vsak ion veže en proton (1 : 1), torej 10 mmol H₃O⁺.
trditev: KEM-SS-2/kisline-in-baze#k-soda
besedilo: »$n(\mathrm{NaHCO_3}) = \dfrac{0{,}84\,\mathrm{g}}{84\,\mathrm{g/mol}} = 0{,}010\,\mathrm{mol}$. Vsak ion $\mathrm{HCO_3^-}$ kot baza sprejme en proton, zato veže $0{,}010\,\mathrm{mol} = 10\,\mathrm{mmol}$ oksonijevih ionov.« -/
theorem k_soda (n p : ℝ) (hn : 0.84 = n * 84) (hp : p = (1 : ℕ) * n) :
    n = 0.84 / 84 ∧ n = 0.010 ∧ p = 0.010 ∧ p * 1000 = 10 ∧ Delec.plusH^[1] HCO3 = H2CO3 := by
  have h : n = 0.010 := by linarith
  have h2 : p = 0.010 := by rw [hp, h]; norm_num
  exact ⟨by linarith, h, h2, by rw [h2]; norm_num, by decide⟩

example := k_soda 0.010 0.010 (by norm_num) (by norm_num)

/-- Iz CO₃²⁻ nastane H₂CO₃ natanko z dvema protonoma, HCO₃⁻ pa natanko z enim.
trditev: KEM-SS-2/kisline-in-baze#k-karbonat-en
besedilo: »Toliko protonov je potrebnih le do $\mathrm{HCO_3^-}$. Do $\mathrm{H_2CO_3}$ sprejme vsak ion dva protona.« -/
theorem k_karbonat_en (n : ℕ) : (Delec.plusH^[n] CO3 = HCO3 ↔ n = 1) ∧ (Delec.plusH^[n] CO3 = H2CO3 ↔ n = 2) := by
  have h1 := (dodaj_n CO3 n).1
  have h2 : H2CO3.H = 2 := by decide
  have h3 : HCO3.H = 1 := by decide
  have h4 : CO3.H = 0 := by decide
  constructor
  · constructor
    · intro h; rw [h] at h1; omega
    · rintro rfl; decide
  · constructor
    · intro h; rw [h] at h1; omega
    · rintro rfl; decide

/-- Kviz karbonat: CO₃²⁻ → HCO₃⁻ → H₂CO₃, vsak ion sprejme 2 protona; 0,10 mol ionov sprejme 0,20 mol.
trditev: KEM-SS-2/kisline-in-baze#k-karbonat
besedilo: »$\mathrm{CO_3^{2-}} \to \mathrm{HCO_3^-} \to \mathrm{H_2CO_3}$: vsak ion sprejme $2$ protona, torej $2 \cdot 0{,}10\,\mathrm{mol} = 0{,}20\,\mathrm{mol}$.« -/
theorem k_karbonat (k : ℕ) (p : ℝ) (hk : Delec.plusH^[k] CO3 = H2CO3) (hp : p = k * 0.10) :
    (Par HCO3 CO3 ∧ Par H2CO3 HCO3) ∧ k = 2 ∧ p = 2 * 0.10 ∧ p = 0.20 := by
  have h : k = 2 := (k_karbonat_en k).2.1 hk
  subst h
  refine ⟨by decide, rfl, by rw [hp]; norm_num, by rw [hp]; norm_num⟩

example := k_karbonat 2 0.20 (by decide) (by norm_num)

end Evklid.Lekcije.KEM_SS_2.KislineInBaze
