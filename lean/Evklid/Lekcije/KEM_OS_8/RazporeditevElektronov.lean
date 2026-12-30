/-
vir: content/lessons/KEM-OS-8/razporeditev-elektronov.md
sha256: 338f5c6aa094cd22d4893f83c3114fbff8b1166cb19448e8f882a024bca53800
Model: nevtralni atom z vrstnim številom `Z` ima `Z` elektronov. `Polnjenje e k l m n` je pravilo lekcije za prvih 20 elementov: vsota po
lupinah K, L, M, N je `e`, K sprejme največ 2, L in M največ 8, N največ 2, naslednja lupina se začne šele, ko je prejšnja polna. `lupine e`
je seznam zasedenih lupin, ki ga to pravilo natanko določa (dokazano), `zunanji e` je število elektronov v zadnji. Skupina in perioda
prvih 20 elementov sta vpisani kot podatek (lega v periodnem sistemu), pravili o njiju sta preverjeni za vseh 20 elementov.
Ni v Leanu: pravilo polnjenja (izkustvo, tu definicija), privlak jedra, reaktivnost in podobnost elementov, imena elementov, zgodovina,
risba, simulacija, analogiji z zemljevidom in hotelom (razen štetja postelj).
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_OS_8.RazporeditevElektronov

/-- Razporeditev `e` elektronov po lupinah K, L, M, N: v prvo gresta največ 2, v drugo in tretjo največ 8, ostali v četrto
(velja za prvih 20 elementov). -/
def lupine (e : ℕ) : List ℕ := [min e 2, min (e - 2) 8, min (e - 10) 8, e - 18].filter (0 < ·)

/-- Število zunanjih elektronov: elektroni v zadnji zasedeni lupini. -/
def zunanji (e : ℕ) : ℕ := (lupine e).getLastD 0

/-- Skupina prvih 20 elementov (podatek: lega v periodnem sistemu). -/
def skupina (z : ℕ) : ℕ :=
  [0, 1, 18, 1, 2, 13, 14, 15, 16, 17, 18, 1, 2, 13, 14, 15, 16, 17, 18, 1, 2].getD z 0

/-- Perioda prvih 20 elementov (podatek: vrstica v periodnem sistemu). -/
def perioda (z : ℕ) : ℕ := if z ≤ 2 then 1 else if z ≤ 10 then 2 else if z ≤ 18 then 3 else 4

/-- Pravilo polnjenja lupin K, L, M, N za `e` elektronov (prvih 20 elementov). -/
def Polnjenje (e k l m n : ℕ) : Prop :=
  k + l + m + n = e ∧ (k ≤ 2 ∧ l ≤ 8 ∧ m ≤ 8 ∧ n ≤ 2) ∧ (0 < l → k = 2) ∧ (0 < m → l = 8) ∧ (0 < n → m = 8)

/-- Pravilo polnjenja da za vsakega od prvih 20 elementov natanko eno razporeditev; `lupine` so njene zasedene lupine.
trditev: KEM-OS-8/razporeditev-elektronov#polnjenje
besedilo: »Blizu jedra je elektron najmočneje privlačen, zato elektroni najprej zasedejo notranjo lupino. Naslednjo lupino začnejo šele, ko je prejšnja polna.« -/
theorem polnjenje (e k l m n : ℕ) (h : e ≤ 20) :
    (Polnjenje e k l m n ↔ k = min e 2 ∧ l = min (e - 2) 8 ∧ m = min (e - 10) 8 ∧ n = e - 18) ∧
      (Polnjenje e k l m n → lupine e = [k, l, m, n].filter (0 < ·)) := by
  have h1 : Polnjenje e k l m n ↔ k = min e 2 ∧ l = min (e - 2) 8 ∧ m = min (e - 10) 8 ∧ n = e - 18 := by
    unfold Polnjenje; omega
  refine ⟨h1, fun h2 => ?_⟩
  obtain ⟨rfl, rfl, rfl, rfl⟩ := h1.1 h2
  rfl

example := (polnjenje 11 2 8 1 0 (by norm_num)).2 (by unfold Polnjenje; decide)

/-- Natrij ima v zadnji lupini en elektron, ne treh ali štirih.
trditev: KEM-OS-8/razporeditev-elektronov#natrij-en
besedilo: »Natrij je v 1. skupini, zato ima v zadnji, zunanji lupini en sam elektron, ne tri ali štiri.« -/
theorem natrij_en : skupina 11 = 1 ∧ zunanji 11 = 1 ∧ zunanji 11 ≠ 3 ∧ zunanji 11 ≠ 4 := by decide

/-- Natrij: za lupino M ostane 11 - 2 - 8 = 1 elektron.
besedilo-kratko: cela enačba v svoji vrstici
trditev: KEM-OS-8/razporeditev-elektronov#natrij-ostanek
besedilo: »$$11 - 2 - 8 = 1$$« -/
theorem natrij_ostanek (m : ℕ) : Polnjenje 11 2 8 m 0 ↔ m = 11 - 2 - 8 := by unfold Polnjenje; omega

/-- Zapis razporeditve natrija: 2, 8, 1.
trditev: KEM-OS-8/razporeditev-elektronov#natrij-zapis
besedilo: »Zapis **razporeditve elektronov** je Na: $2, 8, 1$.« -/
theorem natrij_zapis : lupine 11 = [2, 8, 1] ∧ (lupine 11).sum = 11 := by decide

/-- Kalij: po 2, 8, 8 gre 19. elektron v lupino N; 4. perioda (4 lupine), 1. skupina (1 zunanji elektron).
trditev: KEM-OS-8/razporeditev-elektronov#kalij
besedilo: »Pri prvih 20 elementih ima zunanja lupina največ $8$ elektronov. Po $2, 8, 8$ je lupina M zapolnjena do osmih, zato gre 19. elektron v lupino N: K: $2, 8, 8, 1$. To se ujema s periodnim sistemom: kalij je v 4. periodi (4 lupine) in v 1. skupini (1 zunanji elektron).« -/
theorem kalij (n : ℕ) : lupine 18 = [2, 8, 8] ∧ (Polnjenje 19 2 8 8 n ↔ n = 1) ∧ lupine 19 = [2, 8, 8, 1] ∧
    perioda 19 = 4 ∧ (lupine 19).length = 4 ∧ skupina 19 = 1 ∧ zunanji 19 = 1 := by
  refine ⟨by decide, by unfold Polnjenje; omega, by decide, by decide, by decide, by decide, by decide⟩

/-- Perioda je število zasedenih lupin (preverjeno za prvih 20 elementov).
trditev: KEM-OS-8/razporeditev-elektronov#perioda
besedilo: »**perioda** pove, koliko lupin je zasedenih;« -/
theorem perioda_lupine : ∀ z ∈ Finset.Icc 1 20, perioda z = (lupine z).length := by decide

example := perioda_lupine 11 (by decide)

/-- Skupina pove število zunanjih elektronov: v 1. in 2. skupini številka, v 13. do 18. številka minus 10; helij ima 2.
trditev: KEM-OS-8/razporeditev-elektronov#skupina
besedilo: »**skupina** pove, koliko je zunanjih elektronov (v 1. in 2. skupini številka skupine, v skupinah 13 do 18 številka skupine minus $10$; izjema je helij z $2$).« -/
theorem skupina_zunanji : (∀ z ∈ Finset.Icc 1 20, skupina z ≤ 2 → zunanji z = skupina z) ∧
    (∀ z ∈ Finset.Icc 1 20, 13 ≤ skupina z → z ≠ 2 → zunanji z = skupina z - 10) ∧ skupina 2 = 18 ∧ zunanji 2 = 2 := by
  decide

example := skupina_zunanji.1 11 (by decide) (by decide)
example := skupina_zunanji.2.1 17 (by decide) (by decide) (by decide)

/-- Vrstica Na.
besedilo-kratko: vrstica tabele
trditev: KEM-OS-8/razporeditev-elektronov#tabela-na
besedilo: »| Na | 11 | 2, 8, 1 | 1 |« -/
theorem tabela_na : lupine 11 = [2, 8, 1] ∧ zunanji 11 = 1 := by decide

/-- Vrstica Mg.
besedilo-kratko: vrstica tabele
trditev: KEM-OS-8/razporeditev-elektronov#tabela-mg
besedilo: »| Mg | 12 | 2, 8, 2 | 2 |« -/
theorem tabela_mg : lupine 12 = [2, 8, 2] ∧ zunanji 12 = 2 := by decide

/-- Vrstica Al.
besedilo-kratko: vrstica tabele
trditev: KEM-OS-8/razporeditev-elektronov#tabela-al
besedilo: »| Al | 13 | 2, 8, 3 | 3 |« -/
theorem tabela_al : lupine 13 = [2, 8, 3] ∧ zunanji 13 = 3 := by decide

/-- Vrstica Si.
besedilo-kratko: vrstica tabele
trditev: KEM-OS-8/razporeditev-elektronov#tabela-si
besedilo: »| Si | 14 | 2, 8, 4 | 4 |« -/
theorem tabela_si : lupine 14 = [2, 8, 4] ∧ zunanji 14 = 4 := by decide

/-- Vrstica P.
besedilo-kratko: vrstica tabele
trditev: KEM-OS-8/razporeditev-elektronov#tabela-p
besedilo: »| P | 15 | 2, 8, 5 | 5 |« -/
theorem tabela_p : lupine 15 = [2, 8, 5] ∧ zunanji 15 = 5 := by decide

/-- Vrstica S.
besedilo-kratko: vrstica tabele
trditev: KEM-OS-8/razporeditev-elektronov#tabela-s
besedilo: »| S | 16 | 2, 8, 6 | 6 |« -/
theorem tabela_s : lupine 16 = [2, 8, 6] ∧ zunanji 16 = 6 := by decide

/-- Vrstica Cl.
besedilo-kratko: vrstica tabele
trditev: KEM-OS-8/razporeditev-elektronov#tabela-cl
besedilo: »| Cl | 17 | 2, 8, 7 | 7 |« -/
theorem tabela_cl : lupine 17 = [2, 8, 7] ∧ zunanji 17 = 7 := by decide

/-- Vrstica Ar.
besedilo-kratko: vrstica tabele
trditev: KEM-OS-8/razporeditev-elektronov#tabela-ar
besedilo: »| Ar | 18 | 2, 8, 8 | 8 |« -/
theorem tabela_ar : lupine 18 = [2, 8, 8] ∧ zunanji 18 = 8 := by decide

/-- V 3. periodi je notranji del 2, 8 povsod enak, spreminja se le tretja lupina.
trditev: KEM-OS-8/razporeditev-elektronov#notranji-del
besedilo: »Notranji del $2, 8$ je v vsej periodi enak. Spreminja se samo zunanja lupina.« -/
theorem notranji_del : (∀ z ∈ Finset.Icc 11 18, lupine z = [2, 8, z - 10]) ∧
    ∀ z ∈ Finset.Icc 1 20, perioda z = 3 ↔ z ∈ Finset.Icc 11 18 := by decide

example := notranji_del.1 17 (by decide)

/-- Žlahtni plini (18. skupina): He 2, Ne 2, 8, Ar 2, 8, 8; zadnja lupina je pri vseh polna.
trditev: KEM-OS-8/razporeditev-elektronov#zlahtni
besedilo: »Žlahtni plini imajo polno zunanjo lupino: helij $2$, neon $2, 8$, argon $2, 8, 8$. Helij je izjema, saj ima le $2$ elektrona, a je njegova edina lupina polna.« -/
theorem zlahtni : lupine 2 = [2] ∧ lupine 10 = [2, 8] ∧ lupine 18 = [2, 8, 8] ∧
    ∀ z ∈ Finset.Icc 1 18, skupina z = 18 ↔ zunanji z = [2, 8, 8].getD (perioda z - 1) 0 := by decide

example := zlahtni.2.2.2 10 (by decide)

/-- Litij, natrij in kalij imajo po en zunanji elektron, število lupin pa različno.
trditev: KEM-OS-8/razporeditev-elektronov#en-zunanji
besedilo: »Ker imajo vsi trije po en zunanji elektron.« -/
theorem en_zunanji : zunanji 3 = 1 ∧ zunanji 11 = 1 ∧ zunanji 19 = 1 ∧ (lupine 3).length = 2 ∧
    (lupine 11).length = 3 ∧ (lupine 19).length = 4 := by decide

/-- Lupini K in L pri polnjenju: K do 2, preostali (največ 8) v L.
trditev: KEM-OS-8/razporeditev-elektronov#primer1-pravilo
besedilo: »Število elektronov $= Z$. Lupine polnimo od notranje navzven: K največ $2$, L največ $8$.« -/
theorem primer1_pravilo (z k l : ℕ) (hz : z ≤ 10) : Polnjenje z k l 0 0 ↔ k = min z 2 ∧ l = z - 2 := by
  unfold Polnjenje; omega

example := primer1_pravilo 3 2 1 (by norm_num)

/-- Litij: za L ostane 3 - 2 = 1 elektron.
trditev: KEM-OS-8/razporeditev-elektronov#litij-ostanek
besedilo: »Za lupino L ostane $3 - 2 = 1$ elektron.« -/
theorem litij_ostanek (l : ℕ) : Polnjenje 3 2 l 0 0 ↔ l = 3 - 2 := by unfold Polnjenje; omega

/-- Litij: 2. perioda (2 lupini), 1. skupina (1 zunanji elektron).
trditev: KEM-OS-8/razporeditev-elektronov#litij-preverjanje
besedilo: »Preverimo na zemljevidu: litij je v 2. periodi (2 lupini) in 1. skupini (1 zunanji elektron). Ujema se.« -/
theorem litij_preverjanje : perioda 3 = 2 ∧ (lupine 3).length = 2 ∧ skupina 3 = 1 ∧ zunanji 3 = 1 := by decide

/-- Litij: 2, 1; en zunanji elektron.
trditev: KEM-OS-8/razporeditev-elektronov#litij
besedilo: »Odgovor: Li: $2, 1$; litij ima en zunanji elektron.« -/
theorem litij : lupine 3 = [2, 1] ∧ zunanji 3 = 1 := by decide

/-- Kapacitete K, L, M in pravilo »minus 10« za skupine 13 do 18 (helij je izjema).
trditev: KEM-OS-8/razporeditev-elektronov#primer2-pravilo
besedilo: »K največ $2$, L največ $8$, M največ $8$; zunanji elektroni v skupinah 13 do 18 $=$ številka skupine $- 10$« -/
theorem primer2_pravilo : (∀ z ∈ Finset.Icc 1 18, z ≠ 2 → 13 ≤ skupina z → zunanji z = skupina z - 10) ∧
    ∀ e k l m n, Polnjenje e k l m n → k ≤ 2 ∧ l ≤ 8 ∧ m ≤ 8 := by
  refine ⟨by decide, fun e k l m n h => ?_⟩
  unfold Polnjenje at h; omega

example := primer2_pravilo.1 17 (by decide) (by decide) (by decide)
example := primer2_pravilo.2 17 2 8 7 0 (by unfold Polnjenje; decide)

/-- Klor: za M ostane 17 - 2 - 8 = 7 elektronov.
trditev: KEM-OS-8/razporeditev-elektronov#klor-ostanek
besedilo: »Za lupino M ostane $17 - 2 - 8 = 7$ elektronov.« -/
theorem klor_ostanek (m : ℕ) : Polnjenje 17 2 8 m 0 ↔ m = 17 - 2 - 8 ∧ m = 7 := by unfold Polnjenje; omega

/-- Klor: 17. skupina, 17 - 10 = 7 zunanjih elektronov.
trditev: KEM-OS-8/razporeditev-elektronov#klor-skupina
besedilo: »Preverimo s skupino: $17 - 10 = 7$. Ujema se.« -/
theorem klor_skupina : skupina 17 = 17 ∧ zunanji 17 = skupina 17 - 10 ∧ 17 - 10 = 7 := by decide

/-- Klor: 2, 8, 7; do polne lupine (8) manjka en elektron.
trditev: KEM-OS-8/razporeditev-elektronov#klor
besedilo: »Odgovor: Cl: $2, 8, 7$; klor ima $7$ zunanjih elektronov. Do polne lupine mu manjka en sam.« -/
theorem klor (n : ℕ) : lupine 17 = [2, 8, 7] ∧ zunanji 17 = 7 ∧ (zunanji 17 + n = 8 ↔ n = 1) := by
  have h : zunanji 17 = 7 := by decide
  refine ⟨by decide, h, by omega⟩

/-- Če so notranje lupine polne, je Z vsota po lupinah.
trditev: KEM-OS-8/razporeditev-elektronov#primer3-pravilo
besedilo: »Notranje lupine so polne. Število elektronov je vsota po lupinah in je enako $Z$.« -/
theorem primer3_pravilo (z k l m n : ℕ) (h : Polnjenje z k l m n) (hm : 0 < m) : k = 2 ∧ l = 8 ∧ z = k + l + m + n := by
  unfold Polnjenje at h; omega

example := primer3_pravilo 16 2 8 6 0 (by unfold Polnjenje; decide) (by norm_num)

/-- Tri zasedene lupine: K in L sta polni.
trditev: KEM-OS-8/razporeditev-elektronov#tri-lupine
besedilo: »Tri lupine pomenijo, da sta K in L polni: $2$ in $8$ elektronov.« -/
theorem tri_lupine (z k l m : ℕ) (h : Polnjenje z k l m 0) (hm : 0 < m) : k = 2 ∧ l = 8 := by
  unfold Polnjenje at h; omega

example := tri_lupine 16 2 8 6 (by unfold Polnjenje; decide) (by norm_num)

/-- Šest zunanjih elektronov v M: razporeditev 2, 8, 6.
trditev: KEM-OS-8/razporeditev-elektronov#zveplo-razporeditev
besedilo: »V lupini M je $6$ zunanjih elektronov, zato je razporeditev $2, 8, 6$.« -/
theorem zveplo_razporeditev (z k l : ℕ) (h : Polnjenje z k l 6 0) : (k, l, 6) = (2, 8, 6) ∧ lupine z = [2, 8, 6] := by
  have h1 : k = 2 ∧ l = 8 ∧ z = 16 := by unfold Polnjenje at h; omega
  obtain ⟨rfl, rfl, rfl⟩ := h1
  decide

example := zveplo_razporeditev 16 2 8 (by unfold Polnjenje; decide)

/-- Vsota 2 + 8 + 6 = 16 je Z.
trditev: KEM-OS-8/razporeditev-elektronov#zveplo-vsota
besedilo: »Seštejemo: $2 + 8 + 6 = 16$ elektronov. Nevtralni atom ima toliko protonov, zato je $Z = 16$.« -/
theorem zveplo_vsota (z : ℕ) (h : Polnjenje z 2 8 6 0) : 2 + 8 + 6 = 16 ∧ z = 16 := by
  refine ⟨rfl, ?_⟩; unfold Polnjenje at h; omega

example := zveplo_vsota 16 (by unfold Polnjenje; decide)

/-- Z = 16: 3. perioda, skupina 6 + 10 = 16.
trditev: KEM-OS-8/razporeditev-elektronov#zveplo-skupina
besedilo: »3. perioda, skupina $6 + 10 = 16$.« -/
theorem zveplo_skupina : perioda 16 = 3 ∧ skupina 16 = zunanji 16 + 10 ∧ 6 + 10 = 16 ∧ zunanji 16 = 6 := by decide

/-- Med prvimi 20 elementi imata 3 lupine in 6 zunanjih elektronov natanko Z = 16, z razporeditvijo 2, 8, 6.
trditev: KEM-OS-8/razporeditev-elektronov#zveplo
besedilo: »Odgovor: to je žveplo; njegova razporeditev je $2, 8, 6$.« -/
theorem zveplo : (∀ z ∈ Finset.Icc 1 20, (lupine z).length = 3 ∧ zunanji z = 6 ↔ z = 16) ∧ lupine 16 = [2, 8, 6] := by decide

example := zveplo.1 16 (by decide)

/-- Kalcij: K, L in M so polne z 2, 8 in 8 elektroni.
trditev: KEM-OS-8/razporeditev-elektronov#kalcij-notranje
besedilo: »Zapolnimo K ($2$), L ($8$) in M ($8$), ker pri prvih 20 elementih lupina M ne sprejme več kot $8$.« -/
theorem kalcij_notranje (k l m n : ℕ) (h : Polnjenje 20 k l m n) : k = 2 ∧ l = 8 ∧ m = 8 := by
  unfold Polnjenje at h; omega

example := kalcij_notranje 2 8 8 2 (by unfold Polnjenje; decide)

/-- Kalcij: 20 - 2 - 8 - 8 = 2 elektrona v N; 2, 8, 8, 2; 4. perioda, 2. skupina.
trditev: KEM-OS-8/razporeditev-elektronov#kalcij
besedilo: »Za lupino N ostane $20 - 2 - 8 - 8 = 2$ elektrona. Ca: $2, 8, 8, 2$; kalcij ima $2$ zunanja elektrona. Ujema se: 4. perioda, 2. skupina.« -/
theorem kalcij (n : ℕ) : (Polnjenje 20 2 8 8 n ↔ n = 20 - 2 - 8 - 8 ∧ n = 2) ∧ lupine 20 = [2, 8, 8, 2] ∧ zunanji 20 = 2 ∧
    perioda 20 = 4 ∧ skupina 20 = 2 := by
  refine ⟨by unfold Polnjenje; omega, by decide, by decide, by decide, by decide⟩

/-- Napaka »vsaka lupina sprejme 8«: 8, 3 ima res 11 elektronov, a krši pravilo; prva lupina ima pri Z ≥ 2 natanko 2.
trditev: KEM-OS-8/razporeditev-elektronov#napaka-osem
besedilo: »Prva lupina je majhna in sprejme le $2$ elektrona. Vedno začni z $2$, šele nato $8$.« -/
theorem napaka_osem : 8 + 3 = 11 ∧ ¬ Polnjenje 11 8 3 0 0 ∧ ∀ z ∈ Finset.Icc 2 20, (lupine z).head? = some 2 := by
  refine ⟨rfl, by unfold Polnjenje; omega, by decide⟩

example := napaka_osem.2.2 11 (by decide)

/-- Napaka »enakomerna delitev«: 4, 4, 3 ni razporeditev natrija.
trditev: KEM-OS-8/razporeditev-elektronov#napaka-enakomerna
besedilo: »Natrij kot $4, 4, 3$ je napačen« -/
theorem napaka_enakomerna : 4 + 4 + 3 = 11 ∧ ¬ Polnjenje 11 4 4 3 0 := by
  refine ⟨rfl, by unfold Polnjenje; omega⟩

/-- Fosfor: 5 zunanjih elektronov, ne 15 (vsi) in ne 3 (lupine).
trditev: KEM-OS-8/razporeditev-elektronov#napaka-fosfor
besedilo: »Fosfor nima ne $15$ ne $3$ zunanjih elektronov, ampak $5$. Perioda pove število lupin, zunanji elektroni so samo tisti v zadnji lupini.« -/
theorem napaka_fosfor : zunanji 15 = 5 ∧ (lupine 15).sum = 15 ∧ (lupine 15).length = 3 ∧ zunanji 15 ≠ 15 ∧ zunanji 15 ≠ 3 := by
  decide

/-- Napaka »pozabljeni minus 10«: noben element 13. do 18. skupine nima toliko zunanjih elektronov, kot je številka skupine.
trditev: KEM-OS-8/razporeditev-elektronov#napaka-minus
besedilo: »Klor v 17. skupini nima $17$ zunanjih elektronov, saj lupina sprejme največ $8$. V skupinah 13 do 18 od številke skupine odštej $10$.« -/
theorem napaka_minus : zunanji 17 ≠ 17 ∧ zunanji 17 = 17 - 10 ∧ (∀ z ∈ Finset.Icc 1 20, zunanji z ≤ 8) ∧
    ∀ z ∈ Finset.Icc 3 18, 13 ≤ skupina z → zunanji z = skupina z - 10 := by decide

example := napaka_minus.2.2.1 17 (by decide)
example := napaka_minus.2.2.2 17 (by decide) (by decide)

/-- Napaka »kalij 2, 8, 9«: zunanja lupina ima največ 8 elektronov; pravilno je 2, 8, 8, 1.
trditev: KEM-OS-8/razporeditev-elektronov#napaka-kalij
besedilo: »**Kalij kot $2, 8, 9$.** Pri prvih 20 elementih zunanja lupina nima več kot $8$ elektronov. Kalij je v 4. periodi, zato ima 4 lupine: $2, 8, 8, 1$.« -/
theorem napaka_kalij : 2 + 8 + 9 = 19 ∧ ¬ Polnjenje 19 2 8 9 0 ∧ (∀ z ∈ Finset.Icc 1 20, zunanji z ≤ 8) ∧
    perioda 19 = 4 ∧ lupine 19 = [2, 8, 8, 1] := by
  refine ⟨rfl, by unfold Polnjenje; omega, by decide, by decide, by decide⟩

example := napaka_kalij.2.2.1 19 (by decide)

/-- Povzetek: K največ 2, L in M največ 8; N se začne šele, ko je M polna.
trditev: KEM-OS-8/razporeditev-elektronov#povzetek-kapacitete
besedilo: »Lupina K sprejme največ $2$ elektrona, L največ $8$; pri prvih 20 elementih M največ $8$, nato se začne N.« -/
theorem povzetek_kapacitete (e k l m n : ℕ) (h : Polnjenje e k l m n) : k ≤ 2 ∧ l ≤ 8 ∧ m ≤ 8 ∧ (0 < n → m = 8) := by
  unfold Polnjenje at h; omega

example := (povzetek_kapacitete 20 2 8 8 2 (by unfold Polnjenje; decide)).2.2.2 (by norm_num)

/-- Povzetek: vrstni red polnjenja in zapis natrija.
trditev: KEM-OS-8/razporeditev-elektronov#povzetek-red
besedilo: »Lupine se polnijo od notranje navzven; zapis razporeditve: Na: $2, 8, 1$.« -/
theorem povzetek_red (e k l m n : ℕ) (h : Polnjenje e k l m n) :
    (0 < l → k = 2) ∧ (0 < m → l = 8) ∧ (0 < n → m = 8) ∧ lupine 11 = [2, 8, 1] :=
  ⟨h.2.2.1, h.2.2.2.1, h.2.2.2.2, by decide⟩

example := (povzetek_red 11 2 8 1 0 (by unfold Polnjenje; decide)).1 (by norm_num)
example := (povzetek_red 11 2 8 1 0 (by unfold Polnjenje; decide)).2.1 (by norm_num)
example := (povzetek_red 20 2 8 8 2 (by unfold Polnjenje; decide)).2.2.1 (by norm_num)

/-- Povzetek: perioda in skupina iz razporeditve (helij je izjema, kot pove razlaga).
trditev: KEM-OS-8/razporeditev-elektronov#povzetek-skupina
besedilo: »Perioda = število zasedenih lupin; skupina = število zunanjih elektronov (pri skupinah 13 do 18 številka minus $10$, razen pri heliju).« -/
theorem povzetek_skupina : (∀ z ∈ Finset.Icc 1 20, perioda z = (lupine z).length) ∧
    ∀ z ∈ Finset.Icc 1 20, z ≠ 2 → zunanji z = if 13 ≤ skupina z then skupina z - 10 else skupina z := by decide

example := povzetek_skupina.1 11 (by decide)
example := povzetek_skupina.2 17 (by decide) (by decide)

/-- Zgodba: 11 gostov, 2 postelji v K in 8 v L: enajsti gost je prvi v nadstropju M.
trditev: KEM-OS-8/razporeditev-elektronov#hotel
besedilo: »Prva dva zasedeta sobi v K. Naslednjih osem napolni L. Za enajstega gosta ni več prostora spodaj, zato se sam povzpne v nadstropje M.« -/
theorem hotel : 11 - (2 + 8) = 1 ∧ lupine 10 = [2, 8] ∧ lupine 11 = [2, 8, 1] := by decide

/-- Aluminij: po K ostane 11 elektronov.
trditev: KEM-OS-8/razporeditev-elektronov#aluminij-k
besedilo: »Lupina K vzame $2$: ostane $13 - 2 = 11$.« -/
theorem aluminij_k (l m n : ℕ) (h : Polnjenje 13 2 l m n) : l + m + n = 13 - 2 ∧ l + m + n = 11 := by
  unfold Polnjenje at h; omega

example := aluminij_k 8 3 0 (by unfold Polnjenje; decide)

/-- Aluminij: po L ostanejo 3 elektroni.
trditev: KEM-OS-8/razporeditev-elektronov#aluminij-l
besedilo: »Lupina L vzame $8$: ostane $11 - 8 = 3$.« -/
theorem aluminij_l (m n : ℕ) (h : Polnjenje 13 2 8 m n) : m + n = 11 - 8 ∧ m + n = 3 := by
  unfold Polnjenje at h; omega

example := aluminij_l 3 0 (by unfold Polnjenje; decide)

/-- Aluminij: ostanek 3 je manjši od 8, zato gre ves v M: 2, 8, 3.
trditev: KEM-OS-8/razporeditev-elektronov#aluminij-m
besedilo: »Ostanek je manjši od $8$, zato vsi gredo v M: Al: $2, 8, 3$.« -/
theorem aluminij_m (m n : ℕ) : 3 < 8 ∧ (Polnjenje 13 2 8 m n ↔ m = 3 ∧ n = 0) ∧ lupine 13 = [2, 8, 3] := by
  refine ⟨by norm_num, by unfold Polnjenje; omega, by decide⟩

/-- Aluminij: 3. perioda, 13. skupina, 13 - 10 = 3 zunanji elektroni.
trditev: KEM-OS-8/razporeditev-elektronov#aluminij-preverjanje
besedilo: »Preverjanje: aluminij je v 3. periodi (3 lupine) in 13. skupini, $13 - 10 = 3$ zunanji elektroni.« -/
theorem aluminij_preverjanje : perioda 13 = 3 ∧ (lupine 13).length = 3 ∧ skupina 13 = 13 ∧ 13 - 10 = 3 ∧ zunanji 13 = 3 := by
  decide

/-- Pri kaliju in kalciju po polni M še nekaj ostane: to gre v N; pri manjših Z v N ni elektronov.
trditev: KEM-OS-8/razporeditev-elektronov#ostanek-n
besedilo: »Če bi po lupini M še kaj ostalo (pri kaliju in kalciju), ostanek gre v lupino N.« -/
theorem ostanek_n (e k l m n : ℕ) (h : Polnjenje e k l m n) : 0 < n ↔ e = 19 ∨ e = 20 := by
  unfold Polnjenje at h; omega

example := ostanek_n 20 2 8 8 2 (by unfold Polnjenje; decide)

/-- Kviz 1: kalij ima 4 lupine in en zunanji elektron, kot litij in natrij.
trditev: KEM-OS-8/razporeditev-elektronov#kviz1-kalij
besedilo: »Kalij ima res 4 lupine, a o skupini odločajo zunanji elektroni, in kalij ima enega, kot litij in natrij.« -/
theorem kviz1_kalij : (lupine 19).length = 4 ∧ zunanji 19 = 1 ∧ zunanji 3 = zunanji 19 ∧ zunanji 11 = zunanji 19 := by decide

/-- Kviz 1: litij ima 2 lupini (perioda) in en zunanji elektron, kot natrij in kalij.
trditev: KEM-OS-8/razporeditev-elektronov#kviz1-litij
besedilo: »Litij ima le 2 lupini, vendar je število lupin perioda. Zunanji elektron ima en sam, kot natrij in kalij.« -/
theorem kviz1_litij : (lupine 3).length = 2 ∧ perioda 3 = 2 ∧ zunanji 3 = 1 ∧ zunanji 11 = 1 ∧ zunanji 19 = 1 := by decide

/-- Kviz 1: Li, Na, K imajo po en zunanji elektron (1. skupina), Mg dva (2. skupina).
trditev: KEM-OS-8/razporeditev-elektronov#kviz1
besedilo: »Litij, natrij in kalij imajo po en zunanji elektron (1. skupina). Magnezij ima dva, zato je v 2. skupini.« -/
theorem kviz1 : (∀ z ∈ [3, 11, 19], zunanji z = 1 ∧ skupina z = 1) ∧ zunanji 12 = 2 ∧ skupina 12 = 2 := by decide

example := kviz1.1 11 (by decide)

/-- Kviz 2: 3 je število lupin fosforja, razporeditev je 2, 8, 5.
trditev: KEM-OS-8/razporeditev-elektronov#kviz2-lupine
besedilo: »$3$ je število lupin (perioda). Razporeditev je $2, 8, 5$.« -/
theorem kviz2_lupine : (lupine 15).length = 3 ∧ perioda 15 = 3 ∧ lupine 15 = [2, 8, 5] := by decide

/-- Kviz 2: razporeditev 8, 7 ima 15 elektronov, a krši kapaciteto prve lupine.
trditev: KEM-OS-8/razporeditev-elektronov#kviz2-osem
besedilo: »To dobiš, če v prvo lupino daš $8$ elektronov ($8, 7$). Lupina K sprejme samo $2$.« -/
theorem kviz2_osem : 8 + 7 = 15 ∧ ¬ Polnjenje 15 8 7 0 0 ∧ ∀ e k l m n, Polnjenje e k l m n → k ≤ 2 := by
  refine ⟨rfl, by unfold Polnjenje; omega, fun e k l m n h => h.2.1.1⟩

example := kviz2_osem.2.2 15 2 8 5 0 (by unfold Polnjenje; decide)

/-- Kviz 2: 15 - 2 - 8 = 5; 15. skupina: 15 - 10 = 5.
trditev: KEM-OS-8/razporeditev-elektronov#kviz2
besedilo: »$15 - 2 - 8 = 5$, razporeditev je $2, 8, 5$. Ujema se s 15. skupino: $15 - 10 = 5$.« -/
theorem kviz2 (m : ℕ) : (Polnjenje 15 2 8 m 0 ↔ m = 15 - 2 - 8) ∧ 15 - 2 - 8 = 5 ∧ lupine 15 = [2, 8, 5] ∧ skupina 15 = 15 ∧
    15 - 10 = 5 ∧ zunanji 15 = 5 := by
  refine ⟨by unfold Polnjenje; omega, by decide, by decide, by decide, by decide, by decide⟩

/-- Kviz 3: L z devetimi elektroni ni mogoča; ko je polna, se začne nova lupina.
trditev: KEM-OS-8/razporeditev-elektronov#kviz3-l
besedilo: »Lupina L sprejme največ $8$ elektronov. Ko je polna, se začne nova lupina.« -/
theorem kviz3_l (e k l m n : ℕ) (h : Polnjenje e k l m n) : l ≤ 8 ∧ (10 < e → 0 < m) := by
  unfold Polnjenje at h; omega

example := (kviz3_l 11 2 8 1 0 (by unfold Polnjenje; decide)).2 (by norm_num)

/-- Kviz 3: K je polna z 2 elektronoma, tretjega ne sprejme.
trditev: KEM-OS-8/razporeditev-elektronov#kviz3-k
besedilo: »Lupina K je polna že z $2$ elektronoma, novih ne sprejme.« -/
theorem kviz3_k (e l m n : ℕ) : ¬ Polnjenje e 3 l m n := by unfold Polnjenje; omega

/-- Kviz 3: neon 2, 8, natrij 2, 8, 1: enajsti elektron je sam v lupini M.
trditev: KEM-OS-8/razporeditev-elektronov#kviz3
besedilo: »Natrij: $2, 8, 1$. Ker sta K in L polni, enajsti elektron odpre novo lupino M.« -/
theorem kviz3 (k l m n : ℕ) (h : Polnjenje 11 k l m n) : k = 2 ∧ l = 8 ∧ m = 1 ∧ n = 0 ∧ lupine 11 = [2, 8, 1] ∧
    lupine 10 = [2, 8] := by
  refine ⟨?_, ?_, ?_, ?_, by decide, by decide⟩ <;> unfold Polnjenje at h <;> omega

example := kviz3 2 8 1 0 (by unfold Polnjenje; decide)

/-- Kviz 4: 19 - 2 - 8 - 8 = 1 elektron gre v N; 9 v M ni mogoče.
trditev: KEM-OS-8/razporeditev-elektronov#kviz4
besedilo: »Pri prvih 20 elementih lupina M sprejme največ $8$ elektronov, zato $19 - 2 - 8 - 8 = 1$ elektron gre v N: K: $2, 8, 8, 1$.« -/
theorem kviz4 (n : ℕ) : (∀ e k l m n, Polnjenje e k l m n → m ≤ 8) ∧ (Polnjenje 19 2 8 8 n ↔ n = 19 - 2 - 8 - 8) ∧
    19 - 2 - 8 - 8 = 1 ∧ ¬ Polnjenje 19 2 8 9 0 ∧ lupine 19 = [2, 8, 8, 1] := by
  refine ⟨fun e k l m n h => h.2.1.2.2.1, by unfold Polnjenje; omega, by decide, by unfold Polnjenje; omega, by decide⟩

example := (kviz4 1).1 19 2 8 8 1 (by unfold Polnjenje; decide)

/-- Kviz 5: neon ima 10 elektronov, 2, 8, zunanjih je 8.
trditev: KEM-OS-8/razporeditev-elektronov#kviz5-deset
besedilo: »$10$ je število vseh elektronov. Razporeditev je $2, 8$, zunanjih je $8$.« -/
theorem kviz5_deset : (lupine 10).sum = 10 ∧ lupine 10 = [2, 8] ∧ zunanji 10 = 8 := by decide

/-- Kviz 5: neon ima razporeditev 2, 8 in lupina L je polna (8 je največ).
trditev: KEM-OS-8/razporeditev-elektronov#kviz5
besedilo: »Neon ima razporeditev $2, 8$: lupina L je polna« -/
theorem kviz5 : lupine 10 = [2, 8] ∧ zunanji 10 = 8 ∧ ∀ e k l m n, Polnjenje e k l m n → l ≤ 8 :=
  ⟨by decide, by decide, fun e k l m n h => h.2.1.2.1⟩

example := kviz5.2.2 10 2 8 0 0 (by unfold Polnjenje; decide)

end Evklid.Lekcije.KEM_OS_8.RazporeditevElektronov
