/-
vir: content/lessons/KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi.md
sha256: b033c0c25778c5e19a33a18d441c66a927cd3f49344148f23eb083abc55bd776
Model: delec je preslikava elementov v število atomov (z nabojem `q`; R je veriga maščobne kisline, A ostanek alkohola, na katerega so vezane kisline); enačba je urejena, če ohranja atome in naboj;
pike pri radikalih (nesparjeni elektroni) niso štete. Molekula lipida je graf težkih atomov (C in O) z vezmi, vodiki zapolnijo proste vezi (C štiri, O dve). Estrska vez je enojna vez med ogljikom
skupine C=O in kisikom, ki je na drugi strani vezan na ogljik, ki ni karbonilni; lipid je umiljiv, če jo ima. Zgradbe molekul (tudi lege dvojnih vezi v kislinah in zgradbe skvalena, holesterola ter
vitaminov) so splošno znan podatek, ki ga lekcija ne zapiše; za vsako je preverjena molekulska formula. Vitamine A, D, E in K zastopajo retinol, holekalciferol, α-tokoferol in filokinon, steroide holesterol, maščobe
štirje trigliceridi. Ogrodje steroida so štirje obroči z ogljiki, oštevilčenimi 1–17. Mase so v g, množine v mol, prostornine v L, energija v J, molske mase (podatki lekcije) v g/mol; enote so izpuščene. Znak ≈ in
zaokroženi zapisi pomenijo odstopanje, manjše od polovice zadnjega zapisanega mesta.
Ni v Leanu: da reakcije potečejo (tudi da NaOH cepi prav estrske vezi in da se oborijo vsi ioni Ca²⁺ in Mg²⁺), topnost, zgradba maščob in tališča, delež nasičenih maščob v prehrani, esencialnost, žarkost in njena hitrost, micele,
površinska napetost, pranje in emulzija, pH milnice, primerjava topnosti kalcijevih soli mila in detergenta, sinteza mila v čaši, kopičenje vitaminov, biorazgradljivost, molske mase iz relativnih atomskih mas (lekcija jih
podaja), sklep kviza, da je med ponujenimi lipid z eno estrsko vezjo brez glicerola vosek, risbe, simulacije, zgodbe in vprašanja.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_SS_3.LipidiInPovrsinskoAktivneSnovi

/-! ## Snovi in enačbe -/

/-- Kemijski elementi lekcije (R: veriga maščobne kisline, A: ostanek alkohola) in naboj `q`. -/
inductive El | H | C | O | R | A | Ca | Mg | Na | q
  deriving DecidableEq

/-- Delec kot preslikava: število atomov vsakega elementa in naboj (`q`). -/
abbrev Snov := El → ℤ

/-- Skupno število atomov elementa oziroma skupni naboj na eni strani enačbe s koeficienti. -/
def skupaj (s : List (ℤ × Snov)) (e : El) : ℤ := (s.map fun p => p.1 * p.2 e).sum

/-- Enačba je urejena: ohranjeni so atomi vsakega elementa in naboj. -/
def Urejena (L D : List (ℤ × Snov)) : Prop := ∀ e, skupaj L e = skupaj D e

/-- Množina (mol) atomov elementa v danih množinah snovi. -/
noncomputable def mol (s : List (ℝ × Snov)) (e : El) : ℝ := (s.map fun p => p.1 * (p.2 e : ℝ)).sum

/-- Porabljene množine `L` in nastale množine `D` ohranijo atome vsakega elementa in naboj. -/
def Ohranitev (L D : List (ℝ × Snov)) : Prop := ∀ e, mol L e = mol D e

/-- C17H35COOH, stearinska kislina -/
def C17H35COOH : Snov | .C => 18 | .H => 36 | .O => 2 | _ => 0

/-- H -/
def sH : Snov | .H => 1 | _ => 0

/-- Na -/
def sNa : Snov | .Na => 1 | _ => 0

/-- Na^+ -/
def sNap : Snov | .Na => 1 | .q => 1 | _ => 0

/-- R -/
def sR : Snov | .R => 1 | _ => 0

/-- O2 -/
def O2 : Snov | .O => 2 | _ => 0

/-- ROO -/
def ROO : Snov | .R => 1 | .O => 2 | _ => 0

/-- RH -/
def RH : Snov | .R => 1 | .H => 1 | _ => 0

/-- ROOH -/
def ROOH : Snov | .R => 1 | .O => 2 | .H => 1 | _ => 0

/-- C17H35COO^- -/
def C17H35COOm : Snov | .C => 18 | .H => 35 | .O => 2 | .q => -1 | _ => 0

/-- H^+ -/
def sHp : Snov | .H => 1 | .q => 1 | _ => 0

/-- Ca^2+ -/
def Ca_2p : Snov | .Ca => 1 | .q => 2 | _ => 0

/-- Mg^2+ -/
def Mg_2p : Snov | .Mg => 1 | .q => 2 | _ => 0

/-- (C17H35COO)2Ca -/
def x_C17H35COO_2Ca : Snov | .C => 36 | .H => 70 | .O => 4 | .Ca => 1 | _ => 0

/-- (C17H35COO)2Mg -/
def x_C17H35COO_2Mg : Snov | .C => 36 | .H => 70 | .O => 4 | .Mg => 1 | _ => 0

/-- RCOO^- -/
def RCOOm : Snov | .R => 1 | .C => 1 | .O => 2 | .q => -1 | _ => 0

/-- H2O -/
def H2O : Snov | .H => 2 | .O => 1 | _ => 0

/-- RCOOH -/
def RCOOH : Snov | .R => 1 | .C => 1 | .O => 2 | .H => 1 | _ => 0

/-- (RCOO)3C3H5, maščoba -/
def x_RCOO_3C3H5 : Snov | .R => 3 | .C => 6 | .O => 6 | .H => 5 | _ => 0

/-- RCOONa, milo -/
def RCOONa : Snov | .R => 1 | .C => 1 | .O => 2 | .Na => 1 | _ => 0

/-- NaOH -/
def NaOH : Snov | .Na => 1 | .O => 1 | .H => 1 | _ => 0

/-- C3H5(OH)3, glicerol -/
def C3H5_OH_3 : Snov | .C => 3 | .H => 8 | .O => 3 | _ => 0

/-- C17H35COONa, natrijev stearat -/
def C17H35COONa : Snov | .C => 18 | .H => 35 | .O => 2 | .Na => 1 | _ => 0

/-- C17H33COONa, natrijev oleat -/
def C17H33COONa : Snov | .C => 18 | .H => 33 | .O => 2 | .Na => 1 | _ => 0

/-- C15H31COOH, palmitinska kislina -/
def C15H31COOH : Snov | .C => 16 | .H => 32 | .O => 2 | _ => 0

/-- C15H31COONa, natrijev palmitat -/
def C15H31COONa : Snov | .C => 16 | .H => 31 | .O => 2 | .Na => 1 | _ => 0

/-- C30H61OH, alkohol čebeljega voska -/
def C30H61OH : Snov | .C => 30 | .H => 62 | .O => 1 | _ => 0

/-- Ester s `k` estrskimi vezmi, (RCOO)ₖA. -/
def ester (k : ℤ) : Snov | .R => k | .C => k | .O => 2 * k | .A => 1 | _ => 0

/-- Alkohol s `k` skupinami OH, A(OH)ₖ. -/
def alkohol (k : ℤ) : Snov | .A => 1 | .O => k | .H => k | _ => 0

/-! ## Zgradba lipidov -/

/-- Molekula iz ogljikov in kisikov (`atomi`, oštevilčeni od 0); `vezi` so trojice (atom, atom, red vezi). Vodiki zapolnijo proste vezi. -/
structure Molekula where
  /-- težki atomi (C, O) -/
  atomi : List El
  /-- vezi med njimi z redom -/
  vezi : List (ℕ × ℕ × ℕ)

/-- Sosedje atoma `i` z redom vezi. -/
def Molekula.sosedje (m : Molekula) (i : ℕ) : List (ℕ × ℕ) :=
  m.vezi.filterMap fun v => if v.1 = i then some (v.2.1, v.2.2) else if v.2.1 = i then some (v.1, v.2.2) else none

/-- Element atoma `i`. -/
def Molekula.el (m : Molekula) (i : ℕ) : El := m.atomi.getD i .H

/-- Število vezi, ki jih tvori atom (C štiri, O dve). -/
def valenca : El → ℕ | .C => 4 | .O => 2 | _ => 0

/-- Vsota redov vezi atoma `i` s težkimi atomi. -/
def Molekula.stopnja (m : Molekula) (i : ℕ) : ℕ := ((m.sosedje i).map Prod.snd).sum

/-- Molekulska formula: C in O preštejemo, vodikov je toliko, kolikor je prostih vezi. -/
def Molekula.formula (m : Molekula) : Snov
  | .C => m.atomi.count .C
  | .O => m.atomi.count .O
  | .H => ((List.range m.atomi.length).map fun i => ((valenca (m.el i) : ℤ) - m.stopnja i)).sum
  | _ => 0

/-- Vez združi dela, ki ju povezuje (oznake atomov istega dela so enake). -/
def zdruzi (l : List ℕ) (v : ℕ × ℕ × ℕ) : List ℕ := l.map fun x => if x = l.getD v.1 0 then l.getD v.2.1 0 else x

/-- Število ločenih delov, na katere razpade `n` atomov, povezanih z danimi vezmi. -/
def kosi (n : ℕ) (vs : List (ℕ × ℕ × ℕ)) : ℕ := (vs.foldl zdruzi (List.range n)).dedup.length

/-- Zapis je prava molekula: samo C in O, vezi med različnimi obstoječimi atomi, noben atom nima preveč vezi, vse je v enem kosu. -/
def Molekula.Veljavna (m : Molekula) : Prop :=
  (∀ e ∈ m.atomi, e = .C ∨ e = .O) ∧ (∀ v ∈ m.vezi, v.1 < m.atomi.length ∧ v.2.1 < m.atomi.length ∧ v.1 ≠ v.2.1 ∧ 0 < v.2.2) ∧
    (∀ i ∈ List.range m.atomi.length, m.stopnja i ≤ valenca (m.el i)) ∧ kosi m.atomi.length m.vezi = 1

instance (m : Molekula) : Decidable m.Veljavna := by unfold Molekula.Veljavna; infer_instance

/-- Atom `c` je ogljik z dvojno vezjo na kisik (C=O). -/
def Molekula.karbonil (m : Molekula) (c : ℕ) : Bool := m.el c = .C && (m.sosedje c).any fun s => s.2 = 2 && m.el s.1 = .O

/-- Vez `c`–`o` reda `r` je estrska: enojna med ogljikom skupine C=O in kisikom, ki je vezan še na drug, nekarbonilni ogljik. -/
def Molekula.estrska (m : Molekula) (c o r : ℕ) : Bool :=
  r = 1 && m.el o = .O && m.karbonil c && (m.sosedje o).any fun s => s.1 ≠ c && m.el s.1 = .C && !m.karbonil s.1

/-- Vez iz seznama je estrska (v katerikoli smeri zapisa). -/
def Molekula.jeEstrska (m : Molekula) (v : ℕ × ℕ × ℕ) : Bool := m.estrska v.1 v.2.1 v.2.2 || m.estrska v.2.1 v.1 v.2.2

/-- Število estrskih vezi. -/
def Molekula.estrske (m : Molekula) : ℕ := m.vezi.countP m.jeEstrska

/-- Umiljiv je lipid z estrsko vezjo. -/
def Molekula.Umiljiv (m : Molekula) : Prop := 0 < m.estrske

instance (m : Molekula) : Decidable m.Umiljiv := by unfold Molekula.Umiljiv; infer_instance

/-- Število delov po prerezu vseh estrskih vezi. -/
def Molekula.deli (m : Molekula) : ℕ := kosi m.atomi.length (m.vezi.filter fun v => !m.jeEstrska v)

/-- Poraba NaOH (mol) za cepitev estrskih vezi v `n` mol lipida: ena enota na vez (utemeljitev v izreku `pravilo_vezi`); nevtralizacija prostih kislin ni všteta. -/
noncomputable def poraba (m : Molekula) (n : ℝ) : ℝ := m.estrske * n

/-- Veriga `n` ogljikov od številke `z` naprej; `dv` so lege dvojnih vezi (p pomeni med p-tim in naslednjim ogljikom). -/
def veriga (z n : ℕ) (dv : List ℕ) : List (ℕ × ℕ × ℕ) := (List.range (n - 1)).map fun i => (z + i, z + i + 1, if i + 1 ∈ dv then 2 else 1)

/-- Atomi kislinskega dela: O, O in `n` ogljikov. -/
def acilA (n : ℕ) : List El := [.O, .O] ++ List.replicate n .C

/-- Vezi kislinskega dela: kisik `z` z enojno, kisik `z + 1` z dvojno vezjo na prvem ogljiku verige. -/
def acilV (z n : ℕ) (dv : List ℕ) : List (ℕ × ℕ × ℕ) := (z, z + 2, 1) :: (z + 1, z + 2, 2) :: veriga (z + 2) n dv

/-- Prosta maščobna kislina z `n` ogljiki in dvojnimi vezmi `dv` (štetimi od skupine COOH). -/
def kislina (n : ℕ) (dv : List ℕ) : Molekula := ⟨acilA n, acilV 0 n dv⟩

/-- Triglicerid treh enakih kislin: glicerol (ogljiki 0, 1, 2) in trije kislinski deli. -/
def triglicerid (n : ℕ) (dv : List ℕ) : Molekula :=
  ⟨List.replicate 3 .C ++ acilA n ++ acilA n ++ acilA n,
    [(0, 1, 1), (1, 2, 1), (0, 3, 1), (1, 3 + (n + 2), 1), (2, 3 + 2 * (n + 2), 1)] ++ acilV 3 n dv ++ acilV (3 + (n + 2)) n dv ++ acilV (3 + 2 * (n + 2)) n dv⟩

/-- Vosek: nasičena kislina z `n` ogljiki in alkohol z ravno verigo `a` ogljikov. -/
def vosek (n a : ℕ) : Molekula := ⟨acilA n ++ List.replicate a .C, acilV 0 n [] ++ (0, n + 2, 1) :: veriga (n + 2) a []⟩

/-- Trilavrin -/
def trilavrin : Molekula := triglicerid 12 []
/-- Tripalmitin -/
def tripalmitin : Molekula := triglicerid 16 []
/-- Tristearin -/
def tristearin : Molekula := triglicerid 18 []
/-- Triolein (dvojna vez med 9. in 10. ogljikom) -/
def triolein : Molekula := triglicerid 18 [9]

/-- Skvalen: veriga 24 ogljikov s šestimi dvojnimi vezmi in šestimi skupinami CH₃. -/
def skvalen : Molekula := ⟨List.replicate 30 .C, veriga 0 24 [2, 6, 10, 14, 18, 22] ++ [(1, 24, 1), (5, 25, 1), (9, 26, 1), (14, 27, 1), (18, 28, 1), (22, 29, 1)]⟩

/-- Vezi holesterola in vitamina D, ki so obema skupne (ogljik številke k je atom k, atom 0 je kisik na ogljiku 3). -/
def sterolSkupne : List (ℕ × ℕ × ℕ) :=
  [(0, 3, 1), (1, 2, 1), (2, 3, 1), (3, 4, 1), (4, 5, 1), (5, 10, 1), (10, 1, 1), (6, 7, 1), (8, 9, 1), (9, 11, 1), (11, 12, 1), (12, 13, 1), (13, 14, 1), (14, 8, 1), (13, 17, 1), (17, 16, 1), (16, 15, 1),
    (15, 14, 1), (13, 18, 1), (17, 20, 1), (20, 21, 1), (20, 22, 1), (22, 23, 1), (23, 24, 1), (24, 25, 1), (25, 26, 1), (25, 27, 1)]

/-- Holesterol: štirje zliti obroči, skupina OH na ogljiku 3, stranska veriga. -/
def holesterol : Molekula := ⟨.O :: List.replicate 27 .C, sterolSkupne ++ [(9, 10, 1), (5, 6, 2), (7, 8, 1), (10, 19, 1)]⟩

/-- Holekalciferol (vitamin D₃): kot holesterol, le da je obroč B odprt (ni vezi 9–10), dvojne vezi so 5–6, 7–8 in 10–19. -/
def vitaminD : Molekula := ⟨.O :: List.replicate 27 .C, sterolSkupne ++ [(5, 6, 2), (7, 8, 2), (10, 19, 2)]⟩

/-- Retinol (vitamin A); ogljik številke k je atom k, atom 0 je kisik. -/
def vitaminA : Molekula := ⟨.O :: List.replicate 20 .C, [(1, 2, 1), (2, 3, 1), (3, 4, 1), (4, 5, 1), (5, 6, 2), (6, 1, 1), (1, 16, 1), (1, 17, 1), (5, 18, 1), (6, 7, 1), (7, 8, 2), (8, 9, 1), (9, 10, 2),
  (10, 11, 1), (11, 12, 2), (12, 13, 1), (13, 14, 2), (14, 15, 1), (15, 0, 1), (9, 19, 1), (13, 20, 1)]⟩

/-- α-tokoferol (vitamin E): atom 0 je kisik obroča, atom 1 kisik skupine OH, 2–10 obroča, 11–14 skupine CH₃, 15–30 stranska veriga. -/
def vitaminE : Molekula := ⟨[.O, .O] ++ List.replicate 29 .C, [(0, 2, 1), (2, 3, 1), (3, 4, 1), (4, 5, 1), (5, 6, 2), (6, 7, 1), (7, 8, 2), (8, 9, 1), (9, 10, 2), (10, 5, 1), (10, 0, 1), (7, 1, 1), (2, 11, 1), (6, 12, 1),
  (8, 13, 1), (9, 14, 1), (2, 15, 1)] ++ veriga 15 13 [] ++ [(18, 28, 1), (22, 29, 1), (26, 30, 1)]⟩

/-- Filokinon (vitamin K₁): atoma 0 in 1 sta kisika skupin C=O, 2–11 obroča, 12 skupina CH₃, 13–32 stranska veriga. -/
def vitaminK : Molekula := ⟨[.O, .O] ++ List.replicate 31 .C, [(2, 3, 1), (3, 4, 2), (4, 5, 1), (5, 6, 1), (6, 7, 2), (7, 8, 1), (8, 9, 2), (9, 10, 1), (10, 11, 2), (11, 6, 1), (11, 2, 1), (2, 0, 2), (5, 1, 2), (3, 12, 1),
  (4, 13, 1)] ++ veriga 13 16 [2] ++ [(15, 29, 1), (19, 30, 1), (23, 31, 1), (27, 32, 1)]⟩

/-- Formula C H O kot delec. -/
def cho (c h o : ℤ) : Snov | .C => c | .H => h | .O => o | _ => 0

/-- Vse uporabljene zgradbe so prave molekule z znanimi molekulskimi formulami (štirje trigliceridi, dva voska, skvalen, holesterol).
pomozno -/
theorem zgradbe : (tripalmitin.Veljavna ∧ tripalmitin.formula = cho 51 98 6) ∧ (triolein.Veljavna ∧ triolein.formula = cho 57 104 6) ∧ (tristearin.Veljavna ∧ tristearin.formula = cho 57 110 6) ∧
    (trilavrin.Veljavna ∧ trilavrin.formula = cho 39 74 6) ∧ ((vosek 16 30).Veljavna ∧ (vosek 16 30).formula = cho 46 92 2) ∧ ((vosek 16 16).Veljavna ∧ (vosek 16 16).formula = cho 32 64 2) ∧
    (skvalen.Veljavna ∧ skvalen.formula = cho 30 50 0) ∧ (holesterol.Veljavna ∧ holesterol.formula = cho 27 46 1) := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> first | decide +kernel | (funext e; cases e <;> decide +kernel)

/-- Predstavniki vitaminov so prave molekule z znanimi molekulskimi formulami.
pomozno -/
theorem zgradbe_vitaminov : (vitaminA.Veljavna ∧ vitaminA.formula = cho 20 30 1) ∧ (vitaminD.Veljavna ∧ vitaminD.formula = cho 27 44 1) ∧ (vitaminE.Veljavna ∧ vitaminE.formula = cho 29 50 2) ∧
    (vitaminK.Veljavna ∧ vitaminK.formula = cho 31 46 2) := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> first | decide +kernel | (funext e; cases e <;> decide +kernel)

/-- Štetje loči ester od proste kisline, ketona in alkohola: kislina nima estrske vezi, vosek jo ima.
pomozno -/
theorem stetje_estrov : (kislina 16 []).estrske = 0 ∧ vitaminK.estrske = 0 ∧ (vosek 2 2).estrske = 1 := by decide +kernel

/-- Obroč A steroidnega ogrodja, ogljiki po vrsti. -/
def krogA : List ℕ := [1, 2, 3, 4, 5, 10]
/-- Obroč B steroidnega ogrodja, ogljiki po vrsti. -/
def krogB : List ℕ := [5, 6, 7, 8, 9, 10]
/-- Obroč C steroidnega ogrodja, ogljiki po vrsti. -/
def krogC : List ℕ := [8, 9, 11, 12, 13, 14]
/-- Obroč D steroidnega ogrodja, ogljiki po vrsti. -/
def krogD : List ℕ := [13, 14, 15, 16, 17]

/-- Množica ogljikov obroča A. -/
def obrocA : Finset ℕ := krogA.toFinset
/-- Množica ogljikov obroča B. -/
def obrocB : Finset ℕ := krogB.toFinset
/-- Množica ogljikov obroča C. -/
def obrocC : Finset ℕ := krogC.toFinset
/-- Množica ogljikov obroča D. -/
def obrocD : Finset ℕ := krogD.toFinset

/-- Seznam je obroč ogljikov v molekuli: sami različni ogljiki, vsak vezan na naslednjega, zadnji na prvega. -/
def Obroc (m : Molekula) (l : List ℕ) : Prop := l.Nodup ∧ (∀ i ∈ l, m.el i = .C) ∧ ∀ p ∈ l.zip (l.rotate 1), p.2 ∈ (m.sosedje p.1).map Prod.fst

instance (m : Molekula) (l : List ℕ) : Decidable (Obroc m l) := by unfold Obroc; infer_instance

/-! ## Razlaga -/

/-- Ester čebeljega voska (kislina s 16, alkohol s 30 ogljiki) ima formulo C₁₅H₃₁ + COO + C₃₀H₆₁ in eno samo estrsko vez; po njenem prerezu ostaneta dve verigi.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#vosek-estrska-vez
besedilo: »Dve dolgi nepolarni verigi in ena sama estrska vez« -/
theorem vosek_estrska_vez : (vosek 16 30).formula = cho (15 + 1 + 30) (31 + 61) 2 ∧ (vosek 16 30).estrske = 1 ∧ (vosek 16 30).deli = 2 := by
  refine ⟨?_, by decide +kernel, by decide +kernel⟩
  funext e; cases e <;> decide +kernel

/-- Pri nastanku trigliceridov se odcepijo tri molekule vode (toliko je estrskih vezi), pri vosku ena; drugo število vode enačbe ne uredi.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#estrenje-voda
besedilo: »Štej molekule vode, ki se odcepijo: za vsako estrsko vez ena.« -/
theorem estrenje_voda : (∀ w : ℤ, Urejena [(1, C3H5_OH_3), (3, C15H31COOH)] [(1, tripalmitin.formula), (w, H2O)] ↔ w = tripalmitin.estrske) ∧
    ∀ w : ℤ, Urejena [(1, C30H61OH), (1, C15H31COOH)] [(1, (vosek 16 30).formula), (w, H2O)] ↔ w = (vosek 16 30).estrske := by
  have e1 : tripalmitin.estrske = 3 := by decide +kernel
  have e2 : (vosek 16 30).estrske = 1 := by decide +kernel
  rw [zgradbe.1.2, zgradbe.2.2.2.2.1.2, e1, e2]
  constructor <;> intro w <;> constructor
  · intro h; have := h .O; simp [skupaj, C3H5_OH_3, C15H31COOH, cho, H2O] at this; push_cast; omega
  · rintro rfl e; cases e <;> rfl
  · intro h; have := h .O; simp [skupaj, C30H61OH, C15H31COOH, cho, H2O] at this; push_cast; omega
  · rintro rfl e; cases e <;> rfl

/-- Umiljenje maščobe je urejeno, koeficienti 1, 3, 3, 1 so najmanjši (vsaka rešitev je njihov večkratnik).
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#umiljenje
besedilo: »$$\begin{aligned}&\mathrm{(RCOO)_3C_3H_5 + 3\,NaOH}\\&\quad\to \mathrm{3\,RCOONa + C_3H_5(OH)_3}\end{aligned}$$« -/
theorem umiljenje : Urejena [(1, x_RCOO_3C3H5), (3, NaOH)] [(3, RCOONa), (1, C3H5_OH_3)] ∧
    ∀ a b c d : ℤ, Urejena [(a, x_RCOO_3C3H5), (b, NaOH)] [(c, RCOONa), (d, C3H5_OH_3)] ↔ ∃ k : ℤ, a = k ∧ b = 3 * k ∧ c = 3 * k ∧ d = k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c d => ⟨fun h => ?_, ?_⟩⟩
  · have hR := h .R
    have hC := h .C
    have hN := h .Na
    simp [skupaj, x_RCOO_3C3H5, NaOH, RCOONa, C3H5_OH_3] at hR hC hN
    exact ⟨a, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl, rfl⟩ e
    cases e <;> simp [skupaj, x_RCOO_3C3H5, NaOH, RCOONa, C3H5_OH_3] <;> ring

/-- Trigliceridi (nasičeni in nenasičeni) imajo tri estrske vezi, za vsako molekulo maščobe pa se enačba uredi samo s tremi NaOH.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#tri-vezi
besedilo: »Ena molekula maščobe ima tri estrske vezi, zato porabi tri enote $\mathrm{NaOH}$« -/
theorem tri_vezi : (∀ m ∈ [trilavrin, tripalmitin, tristearin, triolein], m.estrske = 3) ∧
    ∀ b c d : ℤ, Urejena [(1, x_RCOO_3C3H5), (b, NaOH)] [(c, RCOONa), (d, C3H5_OH_3)] → b = 3 := by
  refine ⟨by decide +kernel, fun b c d h => ?_⟩
  obtain ⟨k, h1, h2, -, -⟩ := (umiljenje.2 1 b c d).1 h
  omega

example := tri_vezi.1 tripalmitin (by simp)
example := tri_vezi.2 3 3 1 umiljenje.1

/-- Iz ohranitve atomov pri umiljenju sledi, da je množina NaOH trikratnik množine maščobe.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#mnozina-naoh
besedilo: »$$n_{\mathrm{NaOH}} = 3 \cdot n_{\mathrm{m}}$$« -/
theorem mnozina_naoh (nm nNaOH nmilo ng : ℝ) (o : Ohranitev [(nm, x_RCOO_3C3H5), (nNaOH, NaOH)] [(nmilo, RCOONa), (ng, C3H5_OH_3)]) : nNaOH = 3 * nm := by
  have h1 := o .R
  have h2 := o .Na
  simp [mol, x_RCOO_3C3H5, NaOH, RCOONa, C3H5_OH_3] at h1 h2
  linarith

example := mnozina_naoh 1 3 3 1 (by intro e; cases e <;> norm_num [mol, x_RCOO_3C3H5, NaOH, RCOONa, C3H5_OH_3])

/-- Pri umiljenju maščobe je drugi produkt glicerol, pri vosku C₁₅H₃₁COOC₃₀H₆₁ pa alkohol C₃₀H₆₁OH.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#sproscen-alkohol
besedilo: »Umiljenje sprosti tisti alkohol, ki je bil v estru. Pri maščobi je to glicerol, pri vosku pa alkohol z dolgo verigo.« -/
theorem sproscen_alkohol : Urejena [(1, tripalmitin.formula), (3, NaOH)] [(3, C15H31COONa), (1, C3H5_OH_3)] ∧ Urejena [(1, (vosek 16 30).formula), (1, NaOH)] [(1, C15H31COONa), (1, C30H61OH)] := by
  rw [zgradbe.1.2, zgradbe.2.2.2.2.1.2]
  constructor <;> (intro e; cases e <;> rfl)

/-- Štirje obroči v holesterolu: trije s po šestimi in eden s petimi ogljiki, sosednja si delita po dva, skupaj 17 ogljikov.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#skelet
besedilo: »trije so šestčlenski, eden petčlenski. Sosednja obroča imata skupna dva ogljika, zato je v ogrodju $17$ ogljikov« -/
theorem skelet : (Obroc holesterol krogA ∧ Obroc holesterol krogB ∧ Obroc holesterol krogC ∧ Obroc holesterol krogD) ∧
    obrocA.card = 6 ∧ obrocB.card = 6 ∧ obrocC.card = 6 ∧ obrocD.card = 5 ∧ (obrocA ∩ obrocB).card = 2 ∧ (obrocB ∩ obrocC).card = 2 ∧ (obrocC ∩ obrocD).card = 2 ∧
    (obrocA ∪ obrocB ∪ obrocC ∪ obrocD).card = 17 := by decide +kernel

/-- Kilojoule v joulih. -/
noncomputable def kJ : ℝ := 1000
/-- Vatna ura v joulih: 1 W (J/s) eno uro (3600 s). -/
noncomputable def Wh : ℝ := 1 * 3600

/-- 10 g po 37 kJ/g je 370 kJ, 15 Wh je 54 kJ; razmerje je malo pod 7 (med 6,8 in 6,9).
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#energija
besedilo: »Žlica olja ($10\,\mathrm{g}$) da $10\,\mathrm{g} \cdot 37\,\mathrm{kJ/g} = 370\,\mathrm{kJ}$. Baterija telefona z energijo $15\,\mathrm{Wh}$ shrani $54\,\mathrm{kJ}$, skoraj sedemkrat manj« -/
theorem energija (olje baterija : ℝ) (h1 : olje = 10 * (37 * kJ)) (h2 : baterija = 15 * Wh) :
    olje = 370 * kJ ∧ baterija = 54 * kJ ∧ 6.8 * baterija < olje ∧ olje < 6.9 * baterija := by
  subst h1 h2
  refine ⟨?_, ?_, ?_, ?_⟩ <;> norm_num [kJ, Wh]

example := energija _ _ rfl rfl

/-- Dvojne vezi maščobne kisline z `n` ogljiki, štete od konca verige s skupino CH₃. -/
def odKonca (n : ℕ) (dv : List ℕ) : List ℕ := dv.map fun p => n - p

/-- Linolna kislina C₁₇H₃₁COOH: 18 ogljikov, dvojni vezi 9 in 12 (šteto od COOH). -/
def linolna : List ℕ := [9, 12]
/-- α-linolenska kislina C₁₇H₂₉COOH: 18 ogljikov, dvojne vezi 9, 12 in 15 (šteto od COOH). -/
def linolenska : List ℕ := [9, 12, 15]

/-- Linolna kislina (C₁₈H₃₂O₂) ima dve dvojni vezi, prva od konca CH₃ je pri šestem ogljiku.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#linolna
besedilo: »linolna (omega-6) | 2« -/
theorem linolna_omega : (kislina 18 linolna).Veljavna ∧ (kislina 18 linolna).formula = cho 18 32 2 ∧ linolna.length = 2 ∧ (odKonca 18 linolna).min? = some 6 := by
  refine ⟨by decide +kernel, ?_, by decide, by decide⟩
  funext e; cases e <;> decide +kernel

/-- α-linolenska kislina (C₁₈H₃₀O₂) ima tri dvojne vezi, prva od konca CH₃ je pri tretjem ogljiku.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#linolenska
besedilo: »α-linolenska (omega-3) | 3« -/
theorem linolenska_omega : (kislina 18 linolenska).Veljavna ∧ (kislina 18 linolenska).formula = cho 18 30 2 ∧ linolenska.length = 3 ∧ (odKonca 18 linolenska).min? = some 3 := by
  refine ⟨by decide +kernel, ?_, by decide, by decide⟩
  funext e; cases e <;> decide +kernel

/-- Radikal veže kisik (ohranitev atomov).
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#radikal-kisik
besedilo: »\mathrm{R\cdot + O_2 \to ROO\cdot}« -/
theorem radikal_kisik : Urejena [(1, sR), (1, O2)] [(1, ROO)] := by
  (intro e; cases e <;> rfl)

/-- Peroksilni radikal odtrga vodik (ohranitev atomov).
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#radikal-veriga
besedilo: »\mathrm{ROO\cdot + RH \to ROOH + R\cdot}« -/
theorem radikal_veriga : Urejena [(1, ROO), (1, RH)] [(1, ROOH), (1, sR)] := by
  (intro e; cases e <;> rfl)

/-- Radikal R· se obnovi: po `n` krogih je en sam radikal porabil n molekul O₂ in n verig RH ter dal n peroksidov.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#radikal-krog
besedilo: »Radikal $\mathrm{R\cdot}$ veže kisik, novi radikal $\mathrm{ROO\cdot}$ odtrga vodik naslednji verigi ($\mathrm{RH}$) in reakcija se nadaljuje sama« -/
theorem radikal_krog (n : ℤ) : Urejena [(1, sR), (n, O2), (n, RH)] [(n, ROOH), (1, sR)] := by
  intro e; cases e <;> simp [skupaj, sR, O2, RH, ROOH] <;> ring

/-- Natrijev stearat je stearinska kislina z Na namesto enega H; razpade na ion C₁₇H₃₅COO⁻ in Na⁺.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#milo-iz-kisline
besedilo: »Zamenjaj $\mathrm{H}$ v skupini $\mathrm{{-}COOH}$ z $\mathrm{Na}$ in iz netopne stearinske kisline dobiš milo, natrijev stearat. V vodi nastane ion $\mathrm{C_{17}H_{35}COO^-}$« -/
theorem milo_iz_kisline : (∀ e, C17H35COONa e = C17H35COOH e - sH e + sNa e) ∧ Urejena [(1, C17H35COONa)] [(1, C17H35COOm), (1, sNap)] := by
  constructor <;> (intro e; cases e <;> rfl)

/-- Anion mila in H⁺ dasta maščobno kislino, ki nima naboja.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#kis
besedilo: »Ion $\mathrm{RCOO^-}$ sprejme $\mathrm{H^+}$ in nastane maščobna kislina $\mathrm{RCOOH}$. Ta nima naboja« -/
theorem kis : Urejena [(1, RCOOm), (1, sHp)] [(1, RCOOH)] ∧ RCOOH .q = 0 := by
  refine ⟨?_, rfl⟩
  intro e; cases e <;> rfl

/-- Obarjanje kalcijevega mila; koeficienti so najmanjši.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#kalcijeva-oborina
besedilo: »$$\begin{aligned}&\mathrm{2\,C_{17}H_{35}COO^- + Ca^{2+}}\\&\quad\to \mathrm{(C_{17}H_{35}COO)_2Ca\downarrow}\end{aligned}$$« -/
theorem kalcijeva_oborina : Urejena [(2, C17H35COOm), (1, Ca_2p)] [(1, x_C17H35COO_2Ca)] ∧
    ∀ a b c : ℤ, Urejena [(b, C17H35COOm), (a, Ca_2p)] [(c, x_C17H35COO_2Ca)] ↔ ∃ k : ℤ, a = 1 * k ∧ b = 2 * k ∧ c = 1 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c => ⟨fun h => ?_, ?_⟩⟩
  · have hCa := h .Ca
    have hq := h .q
    simp [skupaj, Ca_2p, C17H35COOm, x_C17H35COO_2Ca] at hCa hq
    exact ⟨a, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl⟩ e
    cases e <;> simp [skupaj, Ca_2p, C17H35COOm, x_C17H35COO_2Ca] <;> ring

/-! ## Rešeni primeri -/

/-- Iz ohranitve atomov: `n` mol estra (RCOO)ₖA s k estrskimi vezmi porabi k·n mol NaOH ter da n mol alkohola A(OH)ₖ in k·n mol mila.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#pravilo-vezi
besedilo: »Vsaka estrska vez porabi eno enoto $\mathrm{NaOH}$.« -/
theorem pravilo_vezi (k : ℤ) (n nNaOH nmilo na : ℝ) (o : Ohranitev [(n, ester k), (nNaOH, NaOH)] [(nmilo, RCOONa), (na, alkohol k)]) : nNaOH = k * n ∧ nmilo = k * n ∧ na = n := by
  have h1 := o .R
  have h2 := o .Na
  have h3 := o .A
  simp [mol, ester, alkohol, NaOH, RCOONa] at h1 h2 h3
  exact ⟨by linarith, by linarith, by linarith⟩

example := pravilo_vezi 3 1 3 3 1 (by intro e; cases e <;> norm_num [mol, ester, alkohol, NaOH, RCOONa])

/-- 1 mol tripalmitina (C₅₁H₉₈O₆) porabi 3 mol NaOH.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#primer1-tripalmitin
besedilo: »Tripalmitin ima tri estrske vezi, ker je glicerol vezan na tri kisline: porabi $3\,\mathrm{mol}$.« -/
theorem primer1_tripalmitin : tripalmitin.formula = cho 51 98 6 ∧ tripalmitin.estrske = 3 ∧ poraba tripalmitin 1 = 3 := by
  have e : tripalmitin.estrske = 3 := by decide +kernel
  exact ⟨zgradbe.1.2, e, by rw [poraba, e]; norm_num⟩

/-- 1 mol voska C₁₅H₃₁COOC₁₆H₃₃ porabi 1 mol NaOH.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#primer1-vosek
besedilo: »Vosek ima eno skupino $\mathrm{{-}COO{-}}$: porabi $1\,\mathrm{mol}$.« -/
theorem primer1_vosek : (vosek 16 16).formula = cho (15 + 1 + 16) (31 + 33) 2 ∧ (vosek 16 16).estrske = 1 ∧ poraba (vosek 16 16) 1 = 1 := by
  have e : (vosek 16 16).estrske = 1 := by decide +kernel
  exact ⟨zgradbe.2.2.2.2.2.1.2, e, by rw [poraba, e]; norm_num⟩

/-- Snov brez kisika (v lekciji skvalen, C₃₀H₅₀) nima estrske vezi, zato ni umiljiva.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#primer1-skvalen
besedilo: »Skvalen nima kisika, torej tudi estrske vezi ne: ni umiljiv, porabi $0\,\mathrm{mol}$.« -/
theorem primer1_skvalen : skvalen.formula = cho 30 50 0 ∧ skvalen.formula .O = 0 ∧ skvalen.estrske = 0 ∧ ¬ skvalen.Umiljiv ∧ poraba skvalen 1 = 0 := by
  have e : skvalen.estrske = 0 := by decide +kernel
  exact ⟨zgradbe.2.2.2.2.2.2.1.2, by decide +kernel, e, by rw [Molekula.Umiljiv, e]; decide, by rw [poraba, e]; norm_num⟩

/-- Edini kisik holesterola (C₂₇H₄₆O) ima samo eno vez z ogljikom, torej je v skupini OH; estrske vezi ni.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#primer1-holesterol
besedilo: »Holesterol ima le skupino $\mathrm{{-}OH}$, ki ni ester: ni umiljiv, porabi $0\,\mathrm{mol}$.« -/
theorem primer1_holesterol : holesterol.formula .O = 1 ∧ holesterol.el 0 = .O ∧ holesterol.sosedje 0 = [(3, 1)] ∧ holesterol.estrske = 0 ∧ ¬ holesterol.Umiljiv ∧ poraba holesterol 1 = 0 := by
  have e : holesterol.estrske = 0 := by decide +kernel
  exact ⟨by decide +kernel, by decide +kernel, by decide +kernel, e, by rw [Molekula.Umiljiv, e]; decide, by rw [poraba, e]; norm_num⟩

/-- Med štirimi snovmi iz sledi prsta (po vrsti tripalmitin, vosek, skvalen, holesterol) sta umiljivi natanko prvi dve, s porabo 3 mol in 1 mol.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#primer1-odgovor
besedilo: »umiljiva sta tripalmitin ($3\,\mathrm{mol}$) in vosek ($1\,\mathrm{mol}$).« -/
theorem primer1_odgovor : [tripalmitin, vosek 16 16, skvalen, holesterol].map (fun m => decide m.Umiljiv) = [true, true, false, false] ∧ poraba tripalmitin 1 = 3 ∧ poraba (vosek 16 16) 1 = 1 :=
  ⟨by decide +kernel, primer1_tripalmitin.2.2, primer1_vosek.2.2⟩

/-- Iz M = m/n (za vse tri snovi) in ohranitve atomov pri umiljenju trioleina (C₅₇H₁₀₄O₆) sledijo vsi obrazci.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#primer2-formula
besedilo: »$n_1 = \dfrac{m_1}{M_1}$, $n_2 = n_3 = 3 \cdot n_1$, $m = n \cdot M$« -/
theorem primer2_formula (n1 n2 n3 ng m1 m2 m3 M1 M2 M3 : ℝ) (hn : 0 < n1) (hm : 0 < m1) (h1 : M1 = m1 / n1) (h2 : M2 = m2 / n2) (h3 : M3 = m3 / n3)
    (o : Ohranitev [(n1, triolein.formula), (n2, NaOH)] [(n3, C17H33COONa), (ng, C3H5_OH_3)]) : n1 = m1 / M1 ∧ n2 = n3 ∧ n3 = 3 * n1 ∧ m1 = n1 * M1 ∧ m2 = n2 * M2 ∧ m3 = n3 * M3 := by
  rw [zgradbe.2.1.2] at o
  have a1 := o .C
  have a2 := o .H
  have a3 := o .Na
  simp [mol, cho, NaOH, C17H33COONa, C3H5_OH_3] at a1 a2 a3
  have e2 : n2 = n3 := by linarith
  have e3 : n3 = 3 * n1 := by linarith
  have p3 : n3 ≠ 0 := by rw [e3]; positivity
  have p2 : n2 ≠ 0 := by rw [e2]; exact p3
  have p1 : n1 ≠ 0 := hn.ne'
  have q1 : m1 ≠ 0 := hm.ne'
  exact ⟨by rw [h1]; field_simp, e2, e3, by rw [h1]; field_simp, by rw [h2]; field_simp, by rw [h3]; field_simp⟩

example := primer2_formula 1 3 3 1 1 1 1 1 (1 / 3) (1 / 3) one_pos one_pos (by norm_num) (by norm_num) (by norm_num)
  (by rw [zgradbe.2.1.2]; intro e; cases e <;> norm_num [mol, cho, NaOH, C17H33COONa, C3H5_OH_3])

/-- Množina trioleina.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#primer2-mnozina
besedilo: »Množina olja: $n_1 = \dfrac{88{,}5\,\mathrm{g}}{885{,}4\,\mathrm{g/mol}} \approx 0{,}100\,\mathrm{mol}$.« -/
theorem primer2_mnozina (n1 : ℝ) (h : n1 * 885.4 = 88.5) : n1 = 88.5 / 885.4 ∧ |n1 - 0.100| < 0.0005 := by
  have k : n1 = 88.5 / 885.4 := by rw [eq_div_iff (by norm_num)]; exact h
  exact ⟨k, by rw [k]; norm_num [abs_lt]⟩

example := primer2_mnozina (88.5 / 885.4) (by norm_num)

/-- Iz 0,100 mol trioleina po ohranitvi atomov: 0,300 mol NaOH in prav toliko mila.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#primer2-naoh
besedilo: »Tri estrske vezi, zato $n_2 = 3 \cdot 0{,}100\,\mathrm{mol} = 0{,}300\,\mathrm{mol}$. Enaka je množina mila $n_3$.« -/
theorem primer2_naoh (n1 n2 n3 ng : ℝ) (h : n1 = 0.100) (o : Ohranitev [(n1, triolein.formula), (n2, NaOH)] [(n3, C17H33COONa), (ng, C3H5_OH_3)]) :
    triolein.estrske = 3 ∧ n2 = 3 * 0.100 ∧ n2 = 0.300 ∧ n3 = n2 := by
  rw [zgradbe.2.1.2] at o
  have a1 := o .C
  have a2 := o .H
  have a3 := o .Na
  simp [mol, cho, NaOH, C17H33COONa, C3H5_OH_3] at a1 a2 a3
  subst h
  exact ⟨by decide +kernel, by linarith, by linarith, by linarith⟩

example := primer2_naoh 0.100 0.300 0.300 0.100 rfl (by rw [zgradbe.2.1.2]; intro e; cases e <;> norm_num [mol, cho, NaOH, C17H33COONa, C3H5_OH_3])

/-- Masa NaOH.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#primer2-masa-naoh
besedilo: »Masa $\mathrm{NaOH}$: $m_2 = 0{,}300\,\mathrm{mol} \cdot 40{,}0\,\mathrm{g/mol} = 12{,}0\,\mathrm{g}$.« -/
theorem primer2_masa_naoh (m2 : ℝ) (h : 40.0 = m2 / 0.300) : m2 = 0.300 * 40.0 ∧ m2 = 12.0 := by
  have k : m2 = 0.300 * 40.0 := by rw [h]; ring
  exact ⟨k, by rw [k]; norm_num⟩

example := primer2_masa_naoh 12.0 (by norm_num)

/-- Masa natrijevega oleata.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#primer2-milo
besedilo: »Masa mila: $m_3 = 0{,}300\,\mathrm{mol} \cdot 304{,}4\,\mathrm{g/mol} \approx 91{,}3\,\mathrm{g}$.« -/
theorem primer2_milo (m3 : ℝ) (h : 304.4 = m3 / 0.300) : m3 = 0.300 * 304.4 ∧ |m3 - 91.3| < 0.05 := by
  have k : m3 = 0.300 * 304.4 := by rw [h]; ring
  exact ⟨k, by rw [k]; norm_num [abs_lt]⟩

example := primer2_milo 91.32 (by norm_num)

/-- Masi NaOH in mila neposredno iz podatkov naloge (brez vmesnega zaokroževanja).
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#primer2-odgovor
besedilo: »potrebujemo $12{,}0\,\mathrm{g}$ $\mathrm{NaOH}$, nastane približno $91{,}3\,\mathrm{g}$ mila« -/
theorem primer2_odgovor (n1 : ℝ) (h : n1 * 885.4 = 88.5) : |3 * n1 * 40.0 - 12.0| < 0.05 ∧ |3 * n1 * 304.4 - 91.3| < 0.05 := by
  rw [(primer2_mnozina n1 h).1]
  constructor <;> norm_num [abs_lt]

example := primer2_odgovor (88.5 / 885.4) (by norm_num)

/-- Ioni Ca²⁺ in Mg²⁺ (a in b mol, skupaj nᵢ) po ohranitvi naboja oborijo dvakrat toliko mol mila; ostalo sledi iz c = nᵢ/V, M = mₒ/nₒ in m₀ = mₒ + mₚ.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#primer3-formula
besedilo: »$n_i = c \cdot V$, $n_o = 2 \cdot n_i$, $m_o = n_o \cdot M$, $m_p = m_0 - m_o$« -/
theorem primer3_formula (a b d f ni no c V M m0 mo mp : ℝ) (hni : ni = a + b) (hV : 0 < V) (hc : c = ni / V) (hn : 0 < no) (hM : M = mo / no) (h0 : m0 = mo + mp)
    (o : Ohranitev [(a, Ca_2p), (b, Mg_2p), (no, C17H35COOm)] [(d, x_C17H35COO_2Ca), (f, x_C17H35COO_2Mg)]) : ni = c * V ∧ no = 2 * ni ∧ mo = no * M ∧ mp = m0 - mo := by
  have h1 := o .q
  simp [mol, Ca_2p, Mg_2p, C17H35COOm, x_C17H35COO_2Ca, x_C17H35COO_2Mg] at h1
  have p := hn.ne'
  have q := hV.ne'
  exact ⟨by rw [hc]; field_simp, by linarith, by rw [hM]; field_simp, by linarith⟩

example := primer3_formula 1 1 1 1 2 4 2 1 1 5 4 1 (by norm_num) one_pos (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by intro e; cases e <;> norm_num [mol, Ca_2p, Mg_2p, C17H35COOm, x_C17H35COO_2Ca, x_C17H35COO_2Mg])

/-- Milimol v molih. -/
noncomputable def mmol : ℝ := 1 / 1000

/-- Množina ionov v 5,0 L trde vode.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#primer3-ioni
besedilo: »Množina ionov: $n_i = 2{,}0\,\mathrm{mmol/L} \cdot 5{,}0\,\mathrm{L} = 10\,\mathrm{mmol}$, to je $0{,}010\,\mathrm{mol}$.« -/
theorem primer3_ioni (ni : ℝ) (h : 2.0 * mmol = ni / 5.0) : ni = 2.0 * mmol * 5.0 ∧ ni = 10 * mmol ∧ ni = 0.010 := by
  have k : ni = 2.0 * mmol * 5.0 := by rw [h]; field_simp
  refine ⟨k, ?_, ?_⟩ <;> (rw [k]; norm_num [mmol])

example := primer3_ioni 0.010 (by norm_num [mmol])

/-- Oborina iz enega iona 2+ in k ionov mila je nevtralna natanko pri k = 2 (enako za Ca²⁺ in Mg²⁺); če se obori vseh 0,010 mol ionov Ca²⁺ in Mg²⁺ skupaj, gre z njimi po ohranitvi naboja 0,020 mol mila.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#primer3-oborjeno
besedilo: »Ion z nabojem $2+$ veže dva iona mila, zato se obori $n_o = 2 \cdot 0{,}010\,\mathrm{mol} = 0{,}020\,\mathrm{mol}$ mila.« -/
theorem primer3_oborjeno : (∀ k : ℤ, Ca_2p .q + k * C17H35COOm .q = 0 ↔ k = 2) ∧ (∀ k : ℤ, Mg_2p .q + k * C17H35COOm .q = 0 ↔ k = 2) ∧
    ∀ a b d f no : ℝ, a + b = 0.010 → Ohranitev [(a, Ca_2p), (b, Mg_2p), (no, C17H35COOm)] [(d, x_C17H35COO_2Ca), (f, x_C17H35COO_2Mg)] →
      no = 2 * 0.010 ∧ no = 0.020 := by
  refine ⟨fun k => ?_, fun k => ?_, fun a b d f no h o => ?_⟩
  · simp only [Ca_2p, C17H35COOm]; omega
  · simp only [Mg_2p, C17H35COOm]; omega
  · have hq := o .q
    norm_num [mol, Ca_2p, Mg_2p, C17H35COOm, x_C17H35COO_2Ca, x_C17H35COO_2Mg] at hq h ⊢
    linarith

example := primer3_oborjeno.2.2 0.006 0.004 0.006 0.004 0.020 (by norm_num)
  (by intro e; cases e <;> norm_num [mol, Ca_2p, Mg_2p, C17H35COOm, x_C17H35COO_2Ca, x_C17H35COO_2Mg])

/-- Masa oborjenega mila (natančno).
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#primer3-masa
besedilo: »Masa oborjenega mila: $m_o = 0{,}020\,\mathrm{mol} \cdot 306{,}5\,\mathrm{g/mol} = 6{,}13\,\mathrm{g}$.« -/
theorem primer3_masa (mo : ℝ) (h : 306.5 = mo / 0.020) : mo = 0.020 * 306.5 ∧ mo = 6.13 := by
  have k : mo = 0.020 * 306.5 := by rw [h]; ring
  exact ⟨k, by rw [k]; norm_num⟩

example := primer3_masa 6.13 (by norm_num)

/-- Masa preostalega mila.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#primer3-ostanek
besedilo: »Ostane razlika: $m_p = 10{,}0\,\mathrm{g} - 6{,}13\,\mathrm{g} = 3{,}87\,\mathrm{g} \approx 3{,}9\,\mathrm{g}$.« -/
theorem primer3_ostanek (mp : ℝ) (h : 10.0 = 6.13 + mp) : mp = 10.0 - 6.13 ∧ mp = 3.87 ∧ |mp - 3.9| < 0.05 := by
  have k : mp = 10.0 - 6.13 := by linarith
  refine ⟨k, ?_, ?_⟩ <;> (rw [k]; norm_num [abs_lt])

example := primer3_ostanek 3.87 (by norm_num)

/-- Iz podatkov naloge: ostane približno 3,9 g, oborjenega mila je več kot polovica od 10,0 g.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#primer3-odgovor
besedilo: »za čiščenje ostane le približno $3{,}9\,\mathrm{g}$ mila, več kot polovica je postala obloga« -/
theorem primer3_odgovor (ni no mo mp : ℝ) (h1 : ni = 2.0 * mmol * 5.0) (h2 : no = 2 * ni) (h3 : mo = no * 306.5) (h4 : 10.0 = mo + mp) : |mp - 3.9| < 0.05 ∧ 10.0 / 2 < mo := by
  have k : mp = 10.0 - mo := by linarith
  subst h1 h2 h3
  rw [k]
  constructor <;> norm_num [mmol, abs_lt]

example := primer3_odgovor (2.0 * mmol * 5.0) (2 * (2.0 * mmol * 5.0)) (2 * (2.0 * mmol * 5.0) * 306.5) 3.87 rfl rfl rfl (by norm_num [mmol])

/-- Obrazci v obratni smeri: iz M = m/n in n₂ = 3 n₁ (izrek `mnozina_naoh`).
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#primer4-formula
besedilo: »$n_2 = \dfrac{m_2}{M_2}$, $n_1 = \dfrac{n_2}{3}$, $M_1 = \dfrac{m_1}{n_1}$« -/
theorem primer4_formula (n1 n2 ng nmilo m1 m2 M1 M2 : ℝ) (hn : 0 < n2) (hM : 0 < M2) (h2 : m2 = n2 * M2) (h1 : m1 = n1 * M1)
    (o : Ohranitev [(n1, x_RCOO_3C3H5), (n2, NaOH)] [(nmilo, RCOONa), (ng, C3H5_OH_3)]) : n2 = m2 / M2 ∧ n1 = n2 / 3 ∧ M1 = m1 / n1 := by
  have k := mnozina_naoh _ _ _ _ o
  have p : n1 ≠ 0 := by intro h; rw [h] at k; linarith
  have q := hM.ne'
  exact ⟨by rw [h2]; field_simp, by linarith, by rw [h1]; field_simp⟩

example := primer4_formula 1 3 1 3 1 3 1 1 (by norm_num) one_pos (by norm_num) (by norm_num) (by intro e; cases e <;> norm_num [mol, x_RCOO_3C3H5, NaOH, RCOONa, C3H5_OH_3])

/-- Množina NaOH (natančno).
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#primer4-naoh
besedilo: »Množina $\mathrm{NaOH}$: $n_2 = \dfrac{1{,}20\,\mathrm{g}}{40{,}0\,\mathrm{g/mol}} = 0{,}0300\,\mathrm{mol}$.« -/
theorem primer4_naoh (n2 : ℝ) (h : n2 * 40.0 = 1.20) : n2 = 1.20 / 40.0 ∧ n2 = 0.0300 := by
  have k : n2 = 1.20 / 40.0 := by rw [eq_div_iff (by norm_num)]; exact h
  exact ⟨k, by rw [k]; norm_num⟩

example := primer4_naoh 0.0300 (by norm_num)

/-- Možne maščobe v vzorcu. -/
inductive Mascoba | trilavrin | tripalmitin | tristearin
  deriving DecidableEq

/-- Molske mase iz podatkov naloge (g/mol). -/
noncomputable def Mascoba.M : Mascoba → ℝ | .trilavrin => 639 | .tripalmitin => 807 | .tristearin => 891

/-- Množina maščobe je 0,0100 mol, molska masa 891 g/mol; med ponujenimi maščobami podatkom ustreza natanko tristearin.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#primer4-odgovor
besedilo: »$n_1 = \dfrac{0{,}0300\,\mathrm{mol}}{3} = 0{,}0100\,\mathrm{mol}$, zato $M_1 = \dfrac{8{,}91\,\mathrm{g}}{0{,}0100\,\mathrm{mol}} = 891\,\mathrm{g/mol}$. Vzorec je tristearin.« -/
theorem primer4_odgovor (n1 M1 : ℝ) (h1 : 0.0300 = 3 * n1) (h2 : 8.91 = n1 * M1) :
    n1 = 0.0300 / 3 ∧ n1 = 0.0100 ∧ M1 = 8.91 / 0.0100 ∧ M1 = 891 ∧ ∀ s : Mascoba, s.M = M1 ↔ s = .tristearin := by
  have k : n1 = 0.0300 / 3 := by linarith
  have k' : n1 = 0.0100 := by rw [k]; norm_num
  have e : M1 = 8.91 / 0.0100 := by rw [k'] at h2; rw [h2]; field_simp
  have e' : M1 = 891 := by rw [e]; norm_num
  refine ⟨k, k', e, e', fun s => ?_⟩
  rw [e']
  cases s <;> norm_num [Mascoba.M]

example := primer4_odgovor 0.0100 891 (by norm_num) (by norm_num)

/-! ## Pogoste napake -/

/-- Ena estrska vez da porabo 1, tri dajo porabo 3; »ena molekula, en NaOH« za maščobo ne drži.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#napaka-ena-vez
besedilo: »En $\mathrm{NaOH}$ porabi ena estrska *vez*, maščoba pa ima tri« -/
theorem napaka_ena_vez (n : ℝ) (hn : 0 < n) : poraba (vosek 16 16) n = n ∧ poraba tripalmitin n = 3 * n ∧ poraba tripalmitin n ≠ n := by
  have e : tripalmitin.estrske = 3 := by decide +kernel
  have f : (vosek 16 16).estrske = 1 := by decide +kernel
  simp only [poraba, e, f]
  push_cast
  exact ⟨by ring, by ring, by intro h; linarith⟩

example := napaka_ena_vez 1 one_pos

/-- Holesterol in holekalciferol (C₂₇H₄₄O) nimata estrske vezi, zato nista umiljiva in NaOH ne porabita.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#napaka-vsak-lipid
besedilo: »Holesterol in vitamin D je nimata« -/
theorem napaka_vsak_lipid : vitaminD.formula = cho 27 44 1 ∧ holesterol.estrske = 0 ∧ vitaminD.estrske = 0 ∧ ¬ holesterol.Umiljiv ∧ ¬ vitaminD.Umiljiv :=
  ⟨zgradbe_vitaminov.2.1.2, by decide +kernel⟩

/-! ## Povzetek -/

/-- Holesterol, retinol, holekalciferol, α-tokoferol in filokinon nimajo estrske vezi, zato niso umiljivi.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#povzetek-neumiljivi
besedilo: »steroidi, vitamini A, D, E, K (nezaestreni) | 0 | ne« -/
theorem povzetek_neumiljivi : ∀ m ∈ [holesterol, vitaminA, vitaminD, vitaminE, vitaminK], m.estrske = 0 ∧ ¬ m.Umiljiv := by decide +kernel

example := povzetek_neumiljivi vitaminD (by simp)

/-! ## Na sliki -/

/-- Po prerezu vseh estrskih vezi: maščoba razpade na štiri dele (z NaOH tri mila in glicerol), vosek na dva, steroid ostane cel (en sam kos).
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#deli-molekule
besedilo: »Maščoba razpade na štiri dele (glicerol in trije repi z glavo, torej tri mila), vosek na dva, steroid ostane cel« -/
theorem deli_molekule : tripalmitin.deli = 4 ∧ Urejena [(1, tripalmitin.formula), (3, NaOH)] [(3, C15H31COONa), (1, C3H5_OH_3)] ∧ (vosek 16 30).deli = 2 ∧ holesterol.deli = 1 :=
  ⟨by decide +kernel, sproscen_alkohol.1, by decide +kernel⟩

/-! ## Preveri se -/

/-- Z eno enoto NaOH na molekulo dobiš 13,3 g; prava masa je trikrat tolikšna, 40 g.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#kviz-ena-enota
besedilo: »Računal si z eno enoto $\mathrm{NaOH}$ na molekulo maščobe. Estrske vezi so tri.« -/
theorem kviz_ena_enota (n : ℝ) (h : n * 900 = 300) : |n * 40 - 13.3| < 0.05 ∧ n * 40 ≠ 40 ∧ 3 * n * 40 = 40 ∧ tripalmitin.estrske = 3 := by
  have k : n = 1 / 3 := by linarith
  subst k
  refine ⟨?_, ?_, ?_, by decide +kernel⟩ <;> norm_num [abs_lt]

example := kviz_ena_enota (1 / 3) (by norm_num)

/-- 120 g je masa NaOH za 1 mol maščobe; 300 g maščobe je tretjina mola.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#kviz-cel-mol
besedilo: »To je masa $\mathrm{NaOH}$ za $1\,\mathrm{mol}$ maščobe, ti pa je imaš le tretjino mola.« -/
theorem kviz_cel_mol (n : ℝ) (h : n * 900 = 300) : 3 * 1 * 40 = (120 : ℝ) ∧ n = 1 / 3 * 1 ∧ 3 * n * 40 ≠ 120 := by
  have k : n = 1 / 3 := by linarith
  subst k
  refine ⟨?_, ?_, ?_⟩ <;> norm_num

example := kviz_cel_mol (1 / 3) (by norm_num)

/-- 300 g maščobe z molsko maso 900 g/mol: 1/3 mol, zato po ohranitvi atomov 1 mol oziroma 40 g NaOH.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#kviz-naoh
besedilo: »$300\,\mathrm{g}$ je približno $\dfrac{1}{3}\,\mathrm{mol}$ maščobe. Trikratna množina $\mathrm{NaOH}$ je $1\,\mathrm{mol}$, to je $40\,\mathrm{g}$.« -/
theorem kviz_naoh (n nNaOH nmilo ng m : ℝ) (h : n * 900 = 300) (o : Ohranitev [(n, x_RCOO_3C3H5), (nNaOH, NaOH)] [(nmilo, RCOONa), (ng, C3H5_OH_3)]) (hm : m = nNaOH * 40) :
    n = 1 / 3 ∧ nNaOH = 3 * n ∧ nNaOH = 1 ∧ m = 40 := by
  have k := mnozina_naoh _ _ _ _ o
  have e : n = 1 / 3 := by linarith
  have e' : nNaOH = 1 := by rw [k, e]; norm_num
  exact ⟨e, k, e', by rw [hm, e']; norm_num⟩

example := kviz_naoh (1 / 3) 1 1 (1 / 3) 40 (by norm_num) (by intro e; cases e <;> norm_num [mol, x_RCOO_3C3H5, NaOH, RCOONa, C3H5_OH_3]) (by norm_num)

/-- 0,02 mol maščobe bi porabilo 0,06 mol NaOH in dalo 0,02 mol glicerola.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#kviz-mascoba
besedilo: »$0{,}02\,\mathrm{mol}$ maščobe bi porabilo $0{,}06\,\mathrm{mol}$ $\mathrm{NaOH}$, nastal bi tudi glicerol.« -/
theorem kviz_mascoba (nNaOH nmilo ng : ℝ) (o : Ohranitev [(0.02, x_RCOO_3C3H5), (nNaOH, NaOH)] [(nmilo, RCOONa), (ng, C3H5_OH_3)]) : nNaOH = 0.06 ∧ ng = 0.02 ∧ 0 < ng := by
  have k := mnozina_naoh _ _ _ _ o
  have h1 := o .R
  have h2 := o .C
  simp [mol, x_RCOO_3C3H5, NaOH, RCOONa, C3H5_OH_3] at h1 h2
  have g : ng = 0.02 := by linarith
  exact ⟨by rw [k]; norm_num, g, by rw [g]; norm_num⟩

example := kviz_mascoba 0.06 0.06 0.02 (by intro e; cases e <;> norm_num [mol, x_RCOO_3C3H5, NaOH, RCOONa, C3H5_OH_3])

/-- Holesterol nima estrske vezi: ni umiljiv, za nobeno množino ne porabi NaOH.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#kviz-holesterol
besedilo: »Holesterol nima estrske vezi, zato ni umiljiv in $\mathrm{NaOH}$ ne porabi.« -/
theorem kviz_holesterol : holesterol.estrske = 0 ∧ ¬ holesterol.Umiljiv ∧ ∀ n : ℝ, poraba holesterol n = 0 := by
  have e : holesterol.estrske = 0 := by decide +kernel
  exact ⟨e, by rw [Molekula.Umiljiv, e]; decide, fun n => by rw [poraba, e]; norm_num⟩

/-- Če 0,02 mol estra s k estrskimi vezmi porabi 0,02 mol NaOH (ohranitev atomov), je k = 1.
trditev: KEM-SS-3/lipidi-in-povrsinsko-aktivne-snovi#kviz-ena-vez
besedilo: »Razmerje $1 : 1$ pomeni eno estrsko vez« -/
theorem kviz_ena_vez (k : ℤ) (nmilo na : ℝ) (o : Ohranitev [(0.02, ester k), (0.02, NaOH)] [(nmilo, RCOONa), (na, alkohol k)]) : k = 1 := by
  have h := (pravilo_vezi k _ _ _ _ o).1
  have h' : (k : ℝ) = 1 := by linarith
  exact_mod_cast h'

example := kviz_ena_vez 1 0.02 0.02 (by intro e; cases e <;> norm_num [mol, ester, alkohol, NaOH, RCOONa])

end Evklid.Lekcije.KEM_SS_3.LipidiInPovrsinskoAktivneSnovi
