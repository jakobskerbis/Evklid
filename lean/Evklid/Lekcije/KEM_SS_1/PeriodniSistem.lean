/-
vir: content/lessons/KEM-SS-1/periodni-sistem.md
sha256: 6134385e237da3a3cd7b3881cbe6779ca3df6ad55504582f4268523fc436acda
Model: element ima vrstno število Z; `mesto Z` je (perioda, skupina) za Z ≤ 54 po dolžinah period 2, 8, 8, 18, 18, `lupine Z` so zasedene
lupine nevtralnega atoma ali iona z danim številom elektronov (do 20, polnjenje 2, 8, 8), `valencni g` je pravilo lekcije za glavne
skupine. `EN` so zaokrožene elektronegativnosti iz tabel lekcije, `dEN a b` = |a − b|. `vez d` je groba razvrstitev po ΔEN: 0 nepolarna,
nad 1,7 ionska, vmes polarna (lekcija pravi »blizu 0« in »srednja«; v primerih je ΔEN natanko 0). Trendi so v izrekih brez tabele
predpostavka `Trendi` (po periodi EN raste in polmer pada, po skupini obratno), izreki pa iz nje in iz mesta elementov izpeljejo primerjave.
Coulombov zakon: F = k·Z_ef·e²/r².
Ni v Leanu: da trendi v naravi veljajo in njihova razlaga s privlakom in senčenjem; izmerjeni polmeri atomov in ionov ter ionizacijske
energije; primerjava polmerov ion : atom (izkustvena; dokazano je le število lupin in elektronov); da so vezi v resnici zvezen prehod
in izjema HF (polarna kovalentna kljub ΔEN = 1,8); definicije lastnosti, simulacija, vleka vrvi, zemljevid; ponujeni odgovori kvizov.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.KEM_SS_1.PeriodniSistem

/-- Elementi iz lekcije. -/
inductive El | H | Li | Be | B | C | N | O | F | Na | Mg | Al | Si | P | S | Cl | K | Br | I
  deriving DecidableEq

/-- Vrstno število. -/
def Z : El → ℕ
  | .H => 1 | .Li => 3 | .Be => 4 | .B => 5 | .C => 6 | .N => 7 | .O => 8 | .F => 9 | .Na => 11 | .Mg => 12
  | .Al => 13 | .Si => 14 | .P => 15 | .S => 16 | .Cl => 17 | .K => 19 | .Br => 35 | .I => 53

/-- (perioda, skupina) za vrstno število do 54. -/
def mesto (z : ℕ) : ℕ × ℕ :=
  if z ≤ 1 then (1, 1) else if z = 2 then (1, 18)
  else if z ≤ 10 then (2, if z ≤ 4 then z - 2 else z + 8)
  else if z ≤ 18 then (3, if z ≤ 12 then z - 10 else z)
  else if z ≤ 36 then (4, z - 18) else (5, z - 36)

/-- Zasedene lupine pri danem številu elektronov (do 20). -/
def lupine (e : ℕ) : List ℕ := [min e 2, min (e - 2) 8, min (e - 10) 8, e - 18].filter (0 < ·)

/-- Število valenčnih elektronov glavne skupine: 1 in 2 za prvi skupini, številka skupine − 10 za 13 do 18. -/
def valencni (g : ℕ) : ℕ := if g ≤ 2 then g else g - 10

/-- Perioda elementa. -/
def perioda (e : El) : ℕ := (mesto (Z e)).1
/-- Skupina elementa. -/
def skupina (e : El) : ℕ := (mesto (Z e)).2

/-- Elektronegativnosti iz tabel in nalog lekcije. -/
noncomputable def EN : El → ℝ
  | .H => 2.2 | .Li => 1.0 | .Be => 1.6 | .B => 2.0 | .C => 2.6 | .N => 3.0 | .O => 3.4 | .F => 4.0 | .Na => 0.9 | .Mg => 1.3
  | .Al => 1.6 | .Si => 1.9 | .P => 2.2 | .S => 2.6 | .Cl => 3.2 | .K => 0.8 | .Br => 3.0 | .I => 2.7

/-- Razlika elektronegativnosti. -/
noncomputable def dEN (a b : ℝ) : ℝ := |a - b|

/-- Vrste vezi po ΔEN. -/
inductive Vez | nepolarna | polarna | ionska

open Classical in
/-- Groba razvrstitev vezi po ΔEN. -/
noncomputable def vez (d : ℝ) : Vez := if 1.7 < d then .ionska else if d = 0 then .nepolarna else .polarna

/-- Trendi iz tabele v točki 5: po periodi elektronegativnost raste in polmer pada, po skupini navzdol obratno. -/
structure Trendi (en r : El → ℝ) : Prop where
  en_perioda : ∀ a b, perioda a = perioda b → skupina a < skupina b → en a < en b
  r_perioda : ∀ a b, perioda a = perioda b → skupina a < skupina b → r b < r a
  en_skupina : ∀ a b, skupina a = skupina b → perioda a < perioda b → en b < en a
  r_skupina : ∀ a b, skupina a = skupina b → perioda a < perioda b → r a < r b

/-- Trendom je mogoče zadostiti (preprost zgled skupina − perioda).
pomozno -/
theorem trendi_zgled : Trendi (fun e => (skupina e : ℝ) - perioda e) (fun e => (perioda e : ℝ) - skupina e) := by
  constructor <;> intro a b h1 h2 <;> have h3 : (_ : ℝ) < _ := Nat.cast_lt.mpr h2 <;> simp only [h1] <;> linarith

/-! ## Razlaga: zgradba -/

/-- Razlaga 1: za vse elemente do Z = 20 je številka periode število zasedenih lupin, zadnja lupina pa ima toliko elektronov, kot pove
pravilo za skupino (helij je izjema z 2).
trditev: KEM-SS-1/periodni-sistem#perioda-lupine
besedilo: »Številka periode pove število zasedenih elektronskih lupin.« -/
theorem perioda_lupine : (∀ z ∈ Finset.Icc 1 20, (mesto z).1 = (lupine z).length) ∧
    (∀ z ∈ Finset.Icc 1 20, z ≠ 2 → (lupine z).getLast? = some (valencni (mesto z).2)) ∧ lupine 2 = [2] := by
  decide

example := perioda_lupine.2.1 11 (by decide) (by decide)

/-- Razlaga 4: natrij in klor imata tri lupine, v jedru pa 11 oziroma 17 protonov.
trditev: KEM-SS-1/periodni-sistem#natrij-klor
besedilo: »Oba imata tri lupine, klor pa ima v jedru $17$ protonov namesto $11$« -/
theorem natrij_klor : (lupine (Z .Na)).length = 3 ∧ (lupine (Z .Cl)).length = 3 ∧ Z .Cl = 17 ∧ Z .Na = 11 := by
  decide

/-- Razlaga 5: Na⁺ (11 protonov, 10 elektronov) ima lupini 2, 8, eno manj kot atom 2, 8, 1.
trditev: KEM-SS-1/periodni-sistem#natrijev-ion
besedilo: »Natrij odda edini elektron iz tretje lupine. Ion $\mathrm{Na^+}$ ima le še dve lupini ($2, 8$), jedro z $11$ protoni pa privlači samo še $10$ elektronov.« -/
theorem natrijev_ion : lupine (Z .Na) = [2, 8, 1] ∧ lupine (Z .Na - 1) = [2, 8] ∧ Z .Na = 11 ∧ Z .Na - 1 = 10 := by
  decide

/-! ## Razlaga: razlika elektronegativnosti -/

/-- Formula Primera 2: ΔEN je večja vrednost minus manjša, ni odvisna od vrstnega reda, nikoli ni negativna in je 0 natanko pri enakih
vrednostih.
trditev: KEM-SS-1/periodni-sistem#razlika
besedilo: »$\Delta\mathrm{EN} = |\mathrm{EN}_1 - \mathrm{EN}_2|$« -/
theorem razlika (a b : ℝ) : dEN a b = max a b - min a b ∧ dEN a b = dEN b a ∧ 0 ≤ dEN a b ∧ (dEN a b = 0 ↔ a = b) := by
  refine ⟨(max_sub_min_eq_abs' a b).symm, abs_sub_comm a b, abs_nonneg _, ?_⟩
  rw [dEN, abs_eq_zero, sub_eq_zero]

/-- Razlaga 7: kalij in fluor, ΔEN = |0,8 − 4,0| = 3,2 > 1,7, ionska vez.
trditev: KEM-SS-1/periodni-sistem#kalijev-fluorid
besedilo: »Ionska. $\Delta\mathrm{EN} = |0{,}8 - 4{,}0| = 3{,}2$, kar je daleč nad $1{,}7$« -/
theorem kalijev_fluorid : dEN (EN .K) (EN .F) = 3.2 ∧ (1.7 : ℝ) < 3.2 ∧ vez (dEN (EN .K) (EN .F)) = .ionska := by
  have e : dEN (EN .K) (EN .F) = 3.2 := by norm_num [dEN, EN, abs_of_pos]
  refine ⟨e, by norm_num, ?_⟩
  rw [e, vez, ite_eq_left (by norm_num)]

/-! ## Primeri 1, 2, 3 in 4 -/

/-- Primer 1, 3. korak: Na, Mg, Cl so v 3. periodi v skupinah 1, 2, 17, zato iz trenda (brez tabele) sledi vrstni red.
trditev: KEM-SS-1/periodni-sistem#vrstni-red-trend
besedilo: »Vrstni red po naraščanju: $\mathrm{Na} < \mathrm{Mg} < \mathrm{Cl}$.« -/
theorem vrstni_red_trend (en r : El → ℝ) (t : Trendi en r) :
    (mesto (Z .Na) = (3, 1) ∧ mesto (Z .Mg) = (3, 2) ∧ mesto (Z .Cl) = (3, 17)) ∧ en .Na < en .Mg ∧ en .Mg < en .Cl :=
  ⟨by decide, t.en_perioda _ _ (by decide) (by decide), t.en_perioda _ _ (by decide) (by decide)⟩

example := vrstni_red_trend _ _ trendi_zgled

/-- Primer 1, 4. korak: preverba s tabelo.
trditev: KEM-SS-1/periodni-sistem#vrstni-red-tabela
besedilo: »Preverimo s tabelo: $0{,}9 < 1{,}3 < 3{,}2$.« -/
theorem vrstni_red_tabela : EN .Na = 0.9 ∧ EN .Mg = 1.3 ∧ EN .Cl = 3.2 ∧ (0.9 : ℝ) < 1.3 ∧ (1.3 : ℝ) < 3.2 :=
  ⟨rfl, rfl, rfl, by norm_num, by norm_num⟩

/-- Primer 1, odgovor: vrstni red po tabeli elektronegativnosti.
trditev: KEM-SS-1/periodni-sistem#vrstni-red-odgovor
besedilo: »Odgovor: $\mathrm{Na} < \mathrm{Mg} < \mathrm{Cl}$.« -/
theorem vrstni_red_odgovor : EN .Na < EN .Mg ∧ EN .Mg < EN .Cl := by norm_num [EN]

/-- Primer 2: Cl₂ ima ΔEN = 0, nepolarna vez.
trditev: KEM-SS-1/periodni-sistem#klor-klor
besedilo: »**$\mathrm{Cl_2}$:** oba atoma sta enaka, zato $\Delta\mathrm{EN} = 3{,}2 - 3{,}2 = 0$. Vez je nepolarna kovalentna.« -/
theorem klor_klor : dEN (EN .Cl) (EN .Cl) = 0 ∧ vez (dEN (EN .Cl) (EN .Cl)) = .nepolarna := by
  have e : dEN (EN .Cl) (EN .Cl) = 0 := (razlika _ _).2.2.2.2 rfl
  refine ⟨e, ?_⟩
  rw [e, vez, ite_eq_right (by norm_num), ite_eq_left rfl]

/-- Primer 2: HCl ima ΔEN = 1,0, polarna vez; klor je bolj elektronegativen.
trditev: KEM-SS-1/periodni-sistem#vodikov-klorid
besedilo: »**$\mathrm{HCl}$:** $\Delta\mathrm{EN} = 3{,}2 - 2{,}2 = 1{,}0$. Vrednost je srednja, zato je vez polarna kovalentna. Klor je bolj elektronegativen, torej ima $\delta^-$, vodik pa $\delta^+$.« -/
theorem vodikov_klorid : dEN (EN .Cl) (EN .H) = 1.0 ∧ vez (dEN (EN .Cl) (EN .H)) = .polarna ∧ EN .H < EN .Cl := by
  have e : dEN (EN .Cl) (EN .H) = 1.0 := by norm_num [dEN, EN]
  refine ⟨e, ?_, by norm_num [EN]⟩
  rw [e, vez, ite_eq_right (by norm_num), ite_eq_right (by norm_num)]

/-- Primer 2: NaCl ima ΔEN = 2,3, ionska vez.
trditev: KEM-SS-1/periodni-sistem#natrijev-klorid
besedilo: »**$\mathrm{NaCl}$:** $\Delta\mathrm{EN} = 3{,}2 - 0{,}9 = 2{,}3$. Vrednost je velika, zato je vez ionska« -/
theorem natrijev_klorid : dEN (EN .Cl) (EN .Na) = 2.3 ∧ vez (dEN (EN .Cl) (EN .Na)) = .ionska := by
  have e : dEN (EN .Cl) (EN .Na) = 2.3 := by norm_num [dEN, EN, abs_of_pos]
  refine ⟨e, ?_⟩
  rw [e, vez, ite_eq_left (by norm_num)]

/-- Primer 2, 4. korak: razlike 0 < 1,0 < 2,3 so v istem vrstnem redu kot vrste nepolarna, polarna, ionska.
trditev: KEM-SS-1/periodni-sistem#smiselnost
besedilo: »$0 < 1{,}0 < 2{,}3$ se ujema z vrstnim redom nepolarna, polarna, ionska.« -/
theorem smiselnost : (0 : ℝ) < 1.0 ∧ (1.0 : ℝ) < 2.3 ∧ vez 0 = .nepolarna ∧ vez 1.0 = .polarna ∧ vez 2.3 = .ionska := by
  refine ⟨by norm_num, by norm_num, ?_, ?_, ?_⟩
  · rw [vez, ite_eq_right (by norm_num), ite_eq_left rfl]
  · rw [vez, ite_eq_right (by norm_num), ite_eq_right (by norm_num)]
  · rw [vez, ite_eq_left (by norm_num)]

/-- Primer 3, 1. korak: žveplo je v 3. periodi in 16. skupini, ima 16 − 10 = 6 valenčnih elektronov (lupine 2, 8, 6).
trditev: KEM-SS-1/periodni-sistem#zveplo-valencni
besedilo: »**Valenčni elektroni.** 16. skupina ima $16 - 10 = 6$ valenčnih elektronov. Žveplo jih ima torej $6$. Zasedene so $3$ lupine, ker je v 3. periodi.« -/
theorem zveplo_valencni : mesto (Z .S) = (3, 16) ∧ valencni 16 = 16 - 10 ∧ valencni 16 = 6 ∧ lupine (Z .S) = [2, 8, 6] ∧
    (lupine (Z .S)).length = 3 := by
  decide

/-- Primer 3, 2. korak: žveplo in klor sta v 3. periodi, klor bolj desno; EN(Cl) > EN(S) sledi iz trenda in iz tabele.
trditev: KEM-SS-1/periodni-sistem#zveplo-klor
besedilo: »**Žveplo in klor.** Oba sta v 3. periodi, klor je bolj desno (17. skupina). Elektronegativnost raste po periodi, zato je $\mathrm{EN}(\mathrm{Cl}) > \mathrm{EN}(\mathrm{S})$. Vrednosti: $3{,}2 > 2{,}6$.« -/
theorem zveplo_klor : (perioda .S = 3 ∧ perioda .Cl = 3 ∧ skupina .Cl = 17 ∧ skupina .S < skupina .Cl) ∧
    (∀ en r, Trendi en r → en .Cl > en .S) ∧ EN .Cl = 3.2 ∧ EN .S = 2.6 ∧ (3.2 : ℝ) > 2.6 :=
  ⟨by decide, fun _ _ t => t.en_perioda _ _ (by decide) (by decide), rfl, rfl, by norm_num⟩

example := zveplo_klor.2.1 _ _ trendi_zgled

/-- Primer 3, 3. korak: žveplo in kisik sta v 16. skupini, kisik višje; EN(O) > EN(S) sledi iz trenda in iz tabele.
trditev: KEM-SS-1/periodni-sistem#zveplo-kisik
besedilo: »**Žveplo in kisik.** Oba sta v 16. skupini, kisik je višje (2. perioda). Elektronegativnost se po skupini navzdol manjša, zato je $\mathrm{EN}(\mathrm{O}) > \mathrm{EN}(\mathrm{S})$. Vrednosti: $3{,}4 > 2{,}6$.« -/
theorem zveplo_kisik : (skupina .S = 16 ∧ skupina .O = 16 ∧ perioda .O = 2 ∧ perioda .O < perioda .S) ∧
    (∀ en r, Trendi en r → en .O > en .S) ∧ EN .O = 3.4 ∧ EN .S = 2.6 ∧ (3.4 : ℝ) > 2.6 :=
  ⟨by decide, fun _ _ t => t.en_skupina _ _ (by decide) (by decide), rfl, rfl, by norm_num⟩

example := zveplo_kisik.2.1 _ _ trendi_zgled

/-- Primer 3, 4. korak: žveplo je v isti skupini nižje in ima eno lupino več, zato je po trendu večje od kisika.
trditev: KEM-SS-1/periodni-sistem#zveplo-polmer
besedilo: »**Atomski polmer.** Žveplo je v skupini nižje, ima eno lupino več, zato je njegov atom *večji* od kisikovega.« -/
theorem zveplo_polmer (en r : El → ℝ) (t : Trendi en r) :
    (lupine (Z .S)).length = (lupine (Z .O)).length + 1 ∧ skupina .S = skupina .O ∧ r .O < r .S :=
  ⟨by decide, by decide, t.r_skupina _ _ (by decide) (by decide)⟩

example := zveplo_polmer _ _ trendi_zgled

/-- Primer 3, sklep: S < O in S < Cl po elektronegativnosti, r(S) > r(O).
trditev: KEM-SS-1/periodni-sistem#zveplo-sklep
besedilo: »**Sklep.** Vrstni red elektronegativnosti: $\mathrm{S} < \mathrm{O}$ in $\mathrm{S} < \mathrm{Cl}$. Polmer: $r(\mathrm{S}) > r(\mathrm{O})$.« -/
theorem zveplo_sklep (en r : El → ℝ) (t : Trendi en r) : en .S < en .O ∧ en .S < en .Cl ∧ r .S > r .O :=
  ⟨t.en_skupina _ _ (by decide) (by decide), t.en_perioda _ _ (by decide) (by decide),
    t.r_skupina _ _ (by decide) (by decide)⟩

example := zveplo_sklep _ _ trendi_zgled

/-- Primer 4, 1. korak: ΔEN(O–H) = |3,4 − 2,2| = 1,2.
trditev: KEM-SS-1/periodni-sistem#vez-oh
besedilo: »$\Delta\mathrm{EN}(\mathrm{O{-}H}) = |3{,}4 - 2{,}2| = 1{,}2$.« -/
theorem vez_oh : dEN (EN .O) (EN .H) = |3.4 - 2.2| ∧ dEN (EN .O) (EN .H) = 1.2 :=
  ⟨rfl, by norm_num [dEN, EN, abs_of_pos]⟩

/-- Primer 4, 2. korak: ΔEN(N–H) = |3,0 − 2,2| = 0,8.
trditev: KEM-SS-1/periodni-sistem#vez-nh
besedilo: »$\Delta\mathrm{EN}(\mathrm{N{-}H}) = |3{,}0 - 2{,}2| = 0{,}8$.« -/
theorem vez_nh : dEN (EN .N) (EN .H) = |3.0 - 2.2| ∧ dEN (EN .N) (EN .H) = 0.8 :=
  ⟨rfl, by norm_num [dEN, EN, abs_of_pos]⟩

/-- Primer 4: vez O–H je bolj polarna (1,2 > 0,8), obe sta polarni; kisik in dušik sta bolj elektronegativna od vodika.
trditev: KEM-SS-1/periodni-sistem#primer4
besedilo: »Bolj polarna je vez $\mathrm{O{-}H}$ ($1{,}2 > 0{,}8$). Obe vezi sta polarni kovalentni. Delni negativni naboj $\delta^-$ ima v vodi kisik, v amoniaku dušik, ker sta bolj elektronegativna od vodika.« -/
theorem primer4 : dEN (EN .O) (EN .H) = 1.2 ∧ dEN (EN .N) (EN .H) = 0.8 ∧ (1.2 : ℝ) > 0.8 ∧ vez 1.2 = .polarna ∧
    vez 0.8 = .polarna ∧ EN .H < EN .O ∧ EN .H < EN .N := by
  refine ⟨vez_oh.2, vez_nh.2, by norm_num, ?_, ?_, by norm_num [EN], by norm_num [EN]⟩ <;>
    rw [vez, ite_eq_right (by norm_num), ite_eq_right (by norm_num)]

/-! ## Pogoste napake in tabele -/

/-- Pogosta napaka: med elementi iz tabel lekcije ima največjo elektronegativnost fluor.
trditev: KEM-SS-1/periodni-sistem#fluor
besedilo: »Najbolj elektronegativen je fluor (zgoraj desno« -/
theorem fluor (e : El) : EN e ≤ EN .F ∧ (EN e = EN .F ↔ e = .F) := by
  cases e <;> norm_num [EN]

/-- Pogosta napaka: 1,3 − 3,4 = −2,1 < 0, a ΔEN = 2,1 v obeh vrstnih redih; ΔEN ni nikoli negativna, pri različnih vrednostih je pozitivna.
trditev: KEM-SS-1/periodni-sistem#absolutna
besedilo: »Napačno: »$1{,}3 - 3{,}4 = -2{,}1$ je manj od nič, torej je vez nepolarna.« Razlika ni nikoli negativna: $\Delta\mathrm{EN} = |\mathrm{EN}_1 - \mathrm{EN}_2|$; vrstni red atomov ni pomemben.« -/
theorem absolutna : (1.3 : ℝ) - 3.4 = -2.1 ∧ dEN 1.3 3.4 = 2.1 ∧ vez (dEN 1.3 3.4) ≠ .nepolarna ∧
    ∀ a b : ℝ, dEN a b = |a - b| ∧ dEN a b = dEN b a ∧ 0 ≤ dEN a b ∧ (a ≠ b → 0 < dEN a b) := by
  have e : dEN 1.3 3.4 = 2.1 := by norm_num [dEN, abs_of_pos]
  refine ⟨by norm_num, e, ?_, fun a b => ⟨rfl, (razlika a b).2.1, abs_nonneg _, fun h => abs_pos.mpr (sub_ne_zero.mpr h)⟩⟩
  rw [e, vez, ite_eq_left (by norm_num)]
  exact fun h => by cases h

example := (absolutna.2.2.2 1.3 3.4).2.2.2 (by norm_num)

/-- Iz vsakdanjega življenja: pri enakih atomih (Cl₂) je ΔEN = 0, nepolarna vez; razlika je 0 le pri enakih vrednostih.
trditev: KEM-SS-1/periodni-sistem#vrv-sredina
besedilo: »Če sta oba enako močna ($\mathrm{Cl_2}$, $\Delta\mathrm{EN} = 0$)« -/
theorem vrv_sredina : dEN (EN .Cl) (EN .Cl) = 0 ∧ ∀ a b : ℝ, dEN a b = 0 ↔ a = b :=
  ⟨klor_klor.1, fun a b => (razlika a b).2.2.2⟩

/-- Tabela 2. periode: od litija do fluora elektronegativnost strogo raste, valenčnih elektronov je 1, 2, …, 7.
trditev: KEM-SS-1/periodni-sistem#druga-perioda
besedilo: »elektronegativnost od litija do fluora stalno raste in da se z vsakim korakom doda en valenčni elektron.« -/
theorem druga_perioda : ([El.Li, .Be, .B, .C, .N, .O, .F].map EN).Pairwise (· < ·) ∧
    [El.Li, .Be, .B, .C, .N, .O, .F].map (fun e => valencni (skupina e)) = [1, 2, 3, 4, 5, 6, 7] := by
  refine ⟨?_, by decide⟩
  norm_num [EN]

/-- Tabela halogenov: F, Cl, Br, I so v 17. skupini v periodah 2 do 5, elektronegativnost navzdol strogo pada.
trditev: KEM-SS-1/periodni-sistem#halogeni
besedilo: »Navzdol po skupini elektronegativnost pada.« -/
theorem halogeni : ([El.F, .Cl, .Br, .I].map EN).Pairwise (· > ·) ∧
    [El.F, .Cl, .Br, .I].map (fun e => mesto (Z e)) = [(2, 17), (3, 17), (4, 17), (5, 17)] := by
  refine ⟨?_, by decide⟩
  norm_num [EN]

/-- Bolj natančno: sila F = k·Z_ef·e²/r² je večja pri večjem Z_ef (isti r) in pri manjšem r (isti Z_ef).
trditev: KEM-SS-1/periodni-sistem#coulomb
besedilo: »sila je tem večja, čim večji je efektivni naboj in čim manjša je razdalja« -/
theorem coulomb (k e : ℝ) (hk : 0 < k) (he : 0 < e) :
    (∀ Z₁ Z₂ r : ℝ, 0 < r → Z₁ < Z₂ → k * (Z₁ * e ^ 2 / r ^ 2) < k * (Z₂ * e ^ 2 / r ^ 2)) ∧
      ∀ Z r₁ r₂ : ℝ, 0 < Z → 0 < r₁ → r₁ < r₂ → k * (Z * e ^ 2 / r₂ ^ 2) < k * (Z * e ^ 2 / r₁ ^ 2) := by
  constructor
  · intro Z₁ Z₂ r hr h
    gcongr
  · intro Z r₁ r₂ hZ h1 h
    gcongr

example := (coulomb 1 1 (by norm_num) (by norm_num)).2 1 1 2 (by norm_num) (by norm_num) (by norm_num)

/-- Bolj natančno: v 2. in 3. periodi je notranjih elektronov ves čas 2 oziroma 10; če je Z_ef = Z − S z istim S, zato z Z raste.
trditev: KEM-SS-1/periodni-sistem#efektivni-naboj
besedilo: »$Z$ narašča, število notranjih (senčečih) elektronov pa ostane enako. Zato $Z_\text{ef}$ narašča, razdalja« -/
theorem efektivni_naboj : (∀ z ∈ Finset.Icc 3 10, ((lupine z).dropLast).sum = 2) ∧
    (∀ z ∈ Finset.Icc 11 18, ((lupine z).dropLast).sum = 10) ∧ ∀ S Z₁ Z₂ : ℝ, Z₁ < Z₂ → Z₁ - S < Z₂ - S :=
  ⟨by decide, by decide, fun S _ _ h => sub_lt_sub_right h S⟩

example := efektivni_naboj.2.2 10 11 17 (by norm_num)

/-! ## Preveri se -/

/-- Kviz 2: Na, Mg, Al in Cl so v 3. periodi, klor je v 17. skupini in ima med njimi največjo elektronegativnost.
trditev: KEM-SS-1/periodni-sistem#kviz-najvecja
besedilo: »Vsi štirje so v 3. periodi. Elektronegativnost po periodi raste proti desni, zato je največja pri kloru (17. skupina).« -/
theorem kviz_najvecja : (∀ e ∈ [El.Na, .Mg, .Al, .Cl], perioda e = 3) ∧ skupina .Cl = 17 ∧
    (∀ en r, Trendi en r → ∀ e ∈ [El.Na, .Mg, .Al], en e < en .Cl) ∧ ∀ e ∈ [El.Na, .Mg, .Al], EN e < EN .Cl := by
  refine ⟨by decide, by decide, fun en r t e he => ?_, ?_⟩
  · have h : ∀ e ∈ [El.Na, .Mg, .Al], perioda e = perioda .Cl ∧ skupina e < skupina .Cl := by decide
    exact t.en_perioda _ _ (h e he).1 (h e he).2
  · norm_num [EN]

example := kviz_najvecja.2.2.1 _ _ trendi_zgled .Al (by decide)

/-- Kviz 3: po trendih je kalij večji od broma (ista perioda, bolj levo) ter od natrija in litija (ista skupina, manj lupin).
trditev: KEM-SS-1/periodni-sistem#kviz-polmer
besedilo: »Li in Na sta v isti skupini višje in imata manj lupin.« -/
theorem kviz_polmer (en r : El → ℝ) (t : Trendi en r) :
    (skupina .Li = 1 ∧ skupina .Na = 1 ∧ skupina .K = 1 ∧ (lupine (Z .Li)).length = 2 ∧ (lupine (Z .Na)).length = 3 ∧
      (lupine (Z .K)).length = 4) ∧ r .Li < r .K ∧ r .Na < r .K ∧ r .Br < r .K :=
  ⟨by decide, t.r_skupina _ _ (by decide) (by decide), t.r_skupina _ _ (by decide) (by decide),
    t.r_perioda _ _ (by decide) (by decide)⟩

example := kviz_polmer _ _ trendi_zgled

/-- Kviz 4: enaka atoma imata ΔEN = 0, vez je nepolarna.
trditev: KEM-SS-1/periodni-sistem#kviz-hh
besedilo: »Atoma sta enaka, $\Delta\mathrm{EN} = 0$, zato je vez nepolarna.« -/
theorem kviz_hh : dEN (EN .H) (EN .H) = 0 ∧ vez (dEN (EN .H) (EN .H)) = .nepolarna := by
  have e : dEN (EN .H) (EN .H) = 0 := (razlika _ _).2.2.2.2 rfl
  refine ⟨e, ?_⟩
  rw [e, vez, ite_eq_right (by norm_num), ite_eq_left rfl]

/-- Kviz 4: ΔEN je 0 (H–H), 1,0 (H–Cl) in 1,8 (H–F); največja je pri H–F in je 0,1 nad mejo 1,7.
trditev: KEM-SS-1/periodni-sistem#kviz-hf
besedilo: »$\Delta\mathrm{EN}$ za $\mathrm{H{-}H}$ je $0$, za $\mathrm{H{-}Cl}$ je $3{,}2 - 2{,}2 = 1{,}0$, za $\mathrm{H{-}F}$ pa $4{,}0 - 2{,}2 = 1{,}8$. Največja razlika pomeni najbolj polarno vez. Čeprav je $1{,}8$ malo nad orientacijsko mejo $1{,}7$« -/
theorem kviz_hf : dEN (EN .H) (EN .H) = 0 ∧ dEN (EN .Cl) (EN .H) = 1.0 ∧ dEN (EN .F) (EN .H) = 1.8 ∧ (0 : ℝ) < 1.0 ∧
    (1.0 : ℝ) < 1.8 ∧ (1.8 : ℝ) - 1.7 = 0.1 :=
  ⟨kviz_hh.1, vodikov_klorid.1, by norm_num [dEN, EN, abs_of_pos], by norm_num, by norm_num, by norm_num⟩

/-- Kviz 5: ΔEN = 2,1 je nad 1,7, zato vez po merilu lekcije ni polarna, ampak ionska.
trditev: KEM-SS-1/periodni-sistem#kviz-mgo-meja
besedilo: »$\Delta\mathrm{EN} = 2{,}1$ je nad mejo približno $1{,}7$, zato vez ni več polarna kovalentna, ampak ionska.« -/
theorem kviz_mgo_meja : dEN (EN .Mg) (EN .O) = 2.1 ∧ (1.7 : ℝ) < 2.1 ∧ vez (dEN (EN .Mg) (EN .O)) = .ionska := by
  have e : dEN (EN .Mg) (EN .O) = 2.1 := absolutna.2.1
  refine ⟨e, by norm_num, ?_⟩
  rw [e, vez, ite_eq_left (by norm_num)]

/-- Kviz 5: |1,3 − 3,4| = 2,1 > 0, čeprav je 1,3 − 3,4 < 0; absolutna razlika ni nikoli negativna.
trditev: KEM-SS-1/periodni-sistem#kviz-mgo-predznak
besedilo: »$\Delta\mathrm{EN} = |1{,}3 - 3{,}4| = 2{,}1$, razlika ni nikoli negativna.« -/
theorem kviz_mgo_predznak : |(1.3 : ℝ) - 3.4| = 2.1 ∧ (0 : ℝ) < 2.1 ∧ (1.3 : ℝ) - 3.4 < 0 ∧ ∀ a b : ℝ, 0 ≤ |a - b| :=
  ⟨absolutna.2.1, by norm_num, by norm_num, fun _ _ => abs_nonneg _⟩

/-- Kviz 5: MgO, ΔEN = |1,3 − 3,4| = 2,1 > 1,7, ionska vez.
trditev: KEM-SS-1/periodni-sistem#kviz-mgo
besedilo: »$\Delta\mathrm{EN} = |1{,}3 - 3{,}4| = 2{,}1 > 1{,}7$, zato je vez ionska« -/
theorem kviz_mgo : dEN (EN .Mg) (EN .O) = |1.3 - 3.4| ∧ |(1.3 : ℝ) - 3.4| = 2.1 ∧ (2.1 : ℝ) > 1.7 ∧
    vez (dEN (EN .Mg) (EN .O)) = .ionska :=
  ⟨rfl, absolutna.2.1, by norm_num, kviz_mgo_meja.2.2⟩

/-- Kviz 6: 15. skupina ima 15 − 10 = 5 valenčnih elektronov; element 3. periode in 15. skupine je fosfor (Z = 15), 2, 8, 5.
trditev: KEM-SS-1/periodni-sistem#kviz-fosfor
besedilo: »V 15. skupini imajo atomi $15 - 10 = 5$ valenčnih elektronov. Element je fosfor: $2,\ 8,\ 5$.« -/
theorem kviz_fosfor : valencni 15 = 15 - 10 ∧ valencni 15 = 5 ∧ (∀ z ∈ Finset.Icc 1 54, mesto z = (3, 15) ↔ z = Z .P) ∧
    lupine (Z .P) = [2, 8, 5] := by
  decide

example := kviz_fosfor.2.2.1 15 (by decide)

/-- Kviz 7, napačen odgovor 12: magnezij je v 3. periodi (in 2. skupini).
trditev: KEM-SS-1/periodni-sistem#kviz-kalcij-mg
besedilo: »To je magnezij, ki je v 3. periodi. V 4. periodi so atomi z eno lupino več.« -/
theorem kviz_kalcij_mg : Z .Mg = 12 ∧ mesto 12 = (3, 2) ∧ (lupine 20).length = (lupine 12).length + 1 := by decide

/-- Kviz 7, napačen odgovor 30: Z = 30 je v 12. skupini 4. periode; v 2. skupini je drugi element 4. periode.
trditev: KEM-SS-1/periodni-sistem#kviz-kalcij-zn
besedilo: »To je cink v 12. skupini. Kalcij je v 2. skupini, torej drugi element 4. periode.« -/
theorem kviz_kalcij_zn : mesto 30 = (4, 12) ∧ mesto 20 = (4, 2) ∧ mesto 19 = (4, 1) ∧ mesto 18 = (3, 18) := by decide

/-- Kviz 7: prve tri periode imajo 2 + 8 + 8 = 18 elementov; 4. perioda se začne z 19 in 20, element v 2. skupini je natanko Z = 20.
trditev: KEM-SS-1/periodni-sistem#kviz-kalcij
besedilo: »Prve tri periode imajo $2 + 8 + 8 = 18$ elementov. V 4. periodi sta kalij ($19$) in kalcij ($20$), zato je element kalcij, $Z = 20$.« -/
theorem kviz_kalcij : ((Finset.Icc 1 54).filter fun z => (mesto z).1 = 1).card = 2 ∧
    ((Finset.Icc 1 54).filter fun z => (mesto z).1 = 2).card = 8 ∧
    ((Finset.Icc 1 54).filter fun z => (mesto z).1 = 3).card = 8 ∧
    ((Finset.Icc 1 54).filter fun z => (mesto z).1 ≤ 3).card = 18 ∧ Z .K = 19 ∧ mesto 19 = (4, 1) ∧
    ∀ z ∈ Finset.Icc 1 54, mesto z = (4, 2) ↔ z = 20 := by
  decide

example := kviz_kalcij.2.2.2.2.2.2 20 (by decide)

/-- Kviz 8: Na⁺ ima lupini 2, 8 namesto 2, 8, 1; Cl⁻ ima 18 elektronov ob 17 protonih (lupine 2, 8, 8).
trditev: KEM-SS-1/periodni-sistem#kviz-iona
besedilo: »$\mathrm{Na^+}$ ima eno lupino manj ($2, 8$ namesto $2, 8, 1$)« -/
theorem kviz_iona : lupine (Z .Na - 1) = [2, 8] ∧ lupine (Z .Na) = [2, 8, 1] ∧
    (lupine (Z .Na)).length = (lupine (Z .Na - 1)).length + 1 := by decide

end Evklid.Lekcije.KEM_SS_1.PeriodniSistem
