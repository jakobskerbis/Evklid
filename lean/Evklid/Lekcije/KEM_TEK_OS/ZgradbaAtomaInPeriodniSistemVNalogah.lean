/-
vir: content/lessons/KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah.md
sha256: a94358c1b4d7899d5b141f50ff2cb23d4811bcb7d87060457ecd180e60f9aa03
Model: atom ali ion je trojica (protoni, nevtroni, elektroni) naravnih števil; masno število je vsota protonov in nevtronov,
naboj je razlika protonov in elektronov (celo število), atom je delec brez naboja. Lupine se polnijo po pravilu iz lekcije
(2, 8, 8, naslednji elektroni v četrto; velja za prvih 20 elementov), perioda je število zasedenih lupin. Relativna atomska masa je
povprečje mas atomov v vzorcu; za maso izotopa vzamemo masno število, kjer tako dela lekcija.
Ni v Leanu: pravilo polnjenja lupin (izkustvo, tu definicija), velikost atomov, privlak jedra, reaktivnost in kovinski
značaj, kateri element ima katero vrstno število in izotope (podatki periodnega sistema), številke skupin, risbe, simulacija,
analogije s hotelom in zemljevidom.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_TEK_OS.ZgradbaAtomaInPeriodniSistemVNalogah

/-- Atom ali ion: število protonov `p`, nevtronov `n` in elektronov `e`. -/
structure Delec where
  /-- število protonov (vrstno število) -/
  p : ℕ
  /-- število nevtronov -/
  n : ℕ
  /-- število elektronov -/
  e : ℕ

/-- Masno število: protoni in nevtroni skupaj. -/
def Delec.masno (d : Delec) : ℕ := d.p + d.n

/-- Naboj: vsak proton prispeva +1, vsak elektron -1. -/
def Delec.naboj (d : Delec) : ℤ := d.p - d.e

/-- Razporeditev `e` elektronov po lupinah: v prvo gresta največ 2, v drugo in tretjo največ 8, ostali v četrto. -/
def lupine (e : ℕ) : List ℕ := [min e 2, min (e - 2) 8, min (e - 10) 8, e - 18].filter (0 < ·)

/-- Število zunanjih elektronov: elektroni v zadnji zasedeni lupini. -/
def zunanji (e : ℕ) : ℕ := (lupine e).getLastD 0

/-- Povprečna masa atoma v vzorcu z `k₁` atomi mase `A₁` in `k₂` atomi mase `A₂`. -/
noncomputable def povprecje (k₁ k₂ : ℕ) (A₁ A₂ : ℝ) : ℝ := (k₁ * A₁ + k₂ * A₂) / (k₁ + k₂)

/-- Delec je brez naboja natanko tedaj, ko ima enako elektronov kot protonov.
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#atom-brez-naboja
besedilo: »Atom kot celota nima naboja, zato ima toliko elektronov kot protonov.« -/
theorem atom_brez_naboja (d : Delec) : d.naboj = 0 ↔ d.e = d.p := by
  unfold Delec.naboj; omega

/-- Tretja vrstica (vrstna števila 11 do 18): vsi imajo tri lupine, zunanjih elektronov je v vsakem koraku eden več (1 do 8).
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#tretja-perioda
besedilo: »Vsi imajo tri lupine, ker so v **3. periodi**. Številka periode je število lupin. Zunanji elektroni pa rastejo za enega v vsakem koraku v desno.« -/
theorem tretja_perioda : (∀ z, 11 ≤ z → z ≤ 18 → (lupine z).length = 3 ∧ zunanji z = z - 10) ∧
    (∀ z, 11 ≤ z → z < 18 → zunanji (z + 1) = zunanji z + 1) ∧
    lupine 11 = [2, 8, 1] ∧ lupine 12 = [2, 8, 2] ∧ lupine 13 = [2, 8, 3] ∧ lupine 14 = [2, 8, 4] ∧
    lupine 15 = [2, 8, 5] ∧ lupine 16 = [2, 8, 6] ∧ lupine 17 = [2, 8, 7] ∧ lupine 18 = [2, 8, 8] := by
  refine ⟨fun z h h' => ?_, fun z h h' => ?_, by decide, by decide, by decide, by decide, by decide, by decide, by decide,
    by decide⟩ <;> interval_cases z <;> decide

example := tretja_perioda.1 16 (by norm_num) (by norm_num)

/-- Ion Mg²⁺ (12 protonov) ima razporeditev 2, 8 kot neon (10 elektronov), S²⁻ (16 protonov) pa 2, 8, 8 kot argon (18).
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#iona-in-zlahtna
besedilo: »Mg²⁺ ima razporeditev 2, 8 kot neon, S²⁻ ima 2, 8, 8 kot argon.« -/
theorem iona_in_zlahtna (mg s : Delec) (h1 : mg.p = 12) (h2 : mg.naboj = 2) (h3 : s.p = 16) (h4 : s.naboj = -2) :
    lupine mg.e = [2, 8] ∧ lupine mg.e = lupine 10 ∧ lupine s.e = [2, 8, 8] ∧ lupine s.e = lupine 18 := by
  unfold Delec.naboj at h2 h4
  have a : mg.e = 10 := by omega
  have b : s.e = 18 := by omega
  rw [a, b]; decide

example := iona_in_zlahtna ⟨12, 12, 10⟩ ⟨16, 16, 18⟩ rfl rfl rfl rfl

/-- Klor (17 protonov): z 18 nevtroni je masno število 35, z 20 nevtroni 37.
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#klor-masno
besedilo: »Klor z 18 nevtroni ima masno število 35 (17 protonov in 18 nevtronov), zato mu rečemo klor-35; drugi je klor-37.« -/
theorem klor_masno (a b : Delec) (h1 : a.p = 17) (h2 : a.n = 18) (h3 : b.p = 17) (h4 : b.n = 20) :
    a.masno = 35 ∧ b.masno = 37 := by
  simp [Delec.masno, *]

example := klor_masno ⟨17, 18, 17⟩ ⟨17, 20, 17⟩ rfl rfl rfl rfl

/-- Pri polovici obeh izotopov klora je povprečje 36; bližje 37 je natanko tedaj, ko prevladuje klor-37.
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#klor-polovica
besedilo: »Pri polovici obeh bi bilo povprečje točno na sredini, pri 36. Če je povprečje bližje 37, prevladuje težji izotop, klor-37.« -/
theorem klor_polovica (x₁ x₂ : ℝ) (h : x₁ + x₂ = 1) :
    (x₁ = 1 / 2 → x₁ * 35 + x₂ * 37 = 36) ∧
      (37 - (x₁ * 35 + x₂ * 37) < (x₁ * 35 + x₂ * 37) - 35 ↔ x₁ < x₂) := by
  refine ⟨fun h1 => by linarith, ?_⟩
  constructor <;> intro h1 <;> linarith

example := (klor_polovica (1 / 2) (1 / 2) (by norm_num)).1 rfl

/-- Število nevtronov je razlika masnega in vrstnega števila.
besedilo-kratko: ves obrazec v svoji vrstici
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#nevtroni
besedilo: »$$N = A - Z$$« -/
theorem nevtroni (d : Delec) (A Z N : ℤ) (hA : A = d.masno) (hZ : Z = d.p) (hN : N = d.n) : N = A - Z := by
  subst hA hZ hN; simp [Delec.masno]

example := nevtroni ⟨17, 20, 17⟩ 37 17 20 rfl rfl rfl

/-- Ion z nabojem `q` in vrstnim številom `Z` ima `Z - q` elektronov (kot celo število); pri Al³⁺ (Z = 13) jih je 10, pri S²⁻ (Z = 16) 18.
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#elektroni
besedilo: »Ion z nabojem $q$ (pri Al³⁺ je $q = +3$, pri S²⁻ je $q = -2$) ima elektronov:« -/
theorem elektroni (d : Delec) (Z q : ℤ) (hZ : Z = d.p) (hq : d.naboj = q) : (d.e : ℤ) = Z - q ∧
    (Z = 13 → q = 3 → d.e = 10) ∧ (Z = 16 → q = -2 → d.e = 18) := by
  unfold Delec.naboj at hq; omega

example := (elektroni ⟨13, 14, 10⟩ 13 3 rfl rfl).2.1 rfl rfl

/-- Isti obrazec za elektrone kot samostojna enačba, v obe smeri: naboj je `q` natanko tedaj, ko je `n_e = Z - q`.
besedilo-kratko: ves obrazec v svoji vrstici
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#elektroni-obrazec
besedilo: »$$n_e = Z - q$$« -/
theorem elektroni_obrazec (d : Delec) (q : ℤ) : d.naboj = q ↔ (d.e : ℤ) = d.p - q := by
  unfold Delec.naboj; omega

/-- Povprečna masa atomov elementa z dvema izotopoma je uteženo povprečje z deležema (vsota deležev je 1).
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#relativna-masa
besedilo: »Za element z dvema izotopoma, ki imata deleža $x_1$ in $x_2$ ($x_1 + x_2 = 1$), je relativna atomska masa« -/
theorem relativna_masa (k₁ k₂ : ℕ) (A₁ A₂ x₁ x₂ : ℝ) (hk : 0 < k₁ + k₂) (h₁ : x₁ = k₁ / (k₁ + k₂))
    (h₂ : x₂ = k₂ / (k₁ + k₂)) : x₁ + x₂ = 1 ∧ povprecje k₁ k₂ A₁ A₂ = x₁ * A₁ + x₂ * A₂ := by
  have h : (k₁ + k₂ : ℝ) ≠ 0 := by exact_mod_cast hk.ne'
  rw [h₁, h₂, povprecje]
  constructor <;> field_simp

example := relativna_masa 3 1 35 37 0.75 0.25 (by norm_num) (by norm_num) (by norm_num)

/-- Obrazec za `A_r`: vrednost leži med masama obeh izotopov (deleža sta nenegativna z vsoto 1).
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#relativna-masa-obrazec
besedilo: »$$A_r = x_1 \cdot A_1 + x_2 \cdot A_2$$« -/
theorem relativna_masa_obrazec (k₁ k₂ : ℕ) (A₁ A₂ : ℝ) (hk : 0 < k₁ + k₂) (hA : A₁ ≤ A₂) :
    povprecje k₁ k₂ A₁ A₂ = (k₁ / (k₁ + k₂) : ℝ) * A₁ + (k₂ / (k₁ + k₂) : ℝ) * A₂ ∧
      A₁ ≤ povprecje k₁ k₂ A₁ A₂ ∧ povprecje k₁ k₂ A₁ A₂ ≤ A₂ := by
  have h : (0 : ℝ) < k₁ + k₂ := by exact_mod_cast hk
  have p₁ : (0 : ℝ) ≤ k₁ := by positivity
  have p₂ : (0 : ℝ) ≤ k₂ := by positivity
  refine ⟨(relativna_masa k₁ k₂ A₁ A₂ _ _ hk rfl rfl).2, ?_, ?_⟩
  · rw [povprecje, le_div_iff₀ h]; nlinarith
  · rw [povprecje, div_le_iff₀ h]; nlinarith

example := relativna_masa_obrazec 3 1 35 37 (by norm_num) (by norm_num)

/-- Klor: 0,75 · 35 + 0,25 · 37 = 35,5.
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#klor
besedilo: »Za klor s premice dobimo $A_r = 0{,}75 \cdot 35 + 0{,}25 \cdot 37 = 35{,}5$« -/
theorem klor : (0.75 : ℝ) + 0.25 = 1 ∧ (0.75 : ℝ) * 35 + 0.25 * 37 = 35.5 := by norm_num

/-- Primer 1, obrazca: `N = A - Z` in `n_e = Z - q` za vsak delec.
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#primer1-obrazca
besedilo: »$N = A - Z$ in $n_e = Z - q$« -/
theorem primer1_obrazca (d : Delec) : (d.n : ℤ) = d.masno - d.p ∧ (d.e : ℤ) = d.p - d.naboj :=
  ⟨nevtroni d _ _ _ rfl rfl rfl, (elektroni d _ _ rfl rfl).1⟩

/-- Primer 1, korak 2: aluminij-27 (13 protonov) ima 14 nevtronov.
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#primer1-nevtroni
besedilo: »Nevtroni: $N = 27 - 13 = 14$.« -/
theorem primer1_nevtroni (d : Delec) (hA : d.masno = 27) (hZ : d.p = 13) : d.n = 27 - 13 ∧ d.n = 14 := by
  unfold Delec.masno at hA; omega

example := primer1_nevtroni ⟨13, 14, 10⟩ rfl rfl

/-- Primer 1, korak 3: atom aluminija ima 13 elektronov, ion 3+ pa 13 - 3 = 10.
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#primer1-elektroni
besedilo: »Elektroni: atom ima 13 elektronov, ion 3+ jih je 3 oddal, zato $n_e = 13 - 3 = 10$.« -/
theorem primer1_elektroni (a d : Delec) (ha : a.p = 13) (h0 : a.naboj = 0) (hZ : d.p = 13) (hq : d.naboj = 3) :
    a.e = 13 ∧ a.e - d.e = 3 ∧ d.e = 13 - 3 ∧ d.e = 10 := by
  unfold Delec.naboj at h0 hq; omega

example := primer1_elektroni ⟨13, 14, 13⟩ ⟨13, 14, 10⟩ rfl rfl rfl rfl

/-- Primer 1, odgovor: ion Al³⁺ z masnim številom 27 je natanko delec (13 p, 14 n, 10 e).
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#primer1-odgovor
besedilo: »Odgovor: ion Al³⁺ ima 13 protonov, 14 nevtronov in 10 elektronov.« -/
theorem primer1_odgovor (d : Delec) : d.p = 13 ∧ d.masno = 27 ∧ d.naboj = 3 ↔ d = ⟨13, 14, 10⟩ := by
  obtain ⟨p, n, e⟩ := d
  simp only [Delec.masno, Delec.naboj, Delec.mk.injEq]
  omega

/-- Primer 2, obrazec: iz `n_e = Z - q` sledi `Z = n_e + q` (in obratno).
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#primer2-obrazec
besedilo: »$n_e = Z - q$, zato $Z = n_e + q$« -/
theorem primer2_obrazec (d : Delec) (q : ℤ) (hq : d.naboj = q) : (d.e : ℤ) = d.p - q ∧ (d.p : ℤ) = d.e + q := by
  unfold Delec.naboj at hq; omega

example := primer2_obrazec ⟨16, 16, 18⟩ (-2) rfl

/-- Primer 2, korak 1: atom istega elementa ima manj elektronov kot negativni ion.
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#primer2-negativen
besedilo: »Ion je negativen, torej je atom elektrone sprejel. Atom jih ima manj kot ion.« -/
theorem primer2_negativen (ion atom : Delec) (h : ion.p = atom.p) (h0 : atom.naboj = 0) (hq : ion.naboj < 0) :
    atom.e < ion.e := by
  unfold Delec.naboj at h0 hq; omega

example := primer2_negativen ⟨16, 16, 18⟩ ⟨16, 16, 16⟩ rfl rfl (by decide)

/-- Primer 2, korak 2: ion z nabojem 2− in razporeditvijo 2, 8, 8 (18 elektronov) ima 16 protonov.
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#primer2-protoni
besedilo: »$Z = 18 + (-2) = 16$. Element s 16 protoni je žveplo, S.« -/
theorem primer2_protoni (d : Delec) (hq : d.naboj = -2) (he : d.e = [2, 8, 8].sum) :
    (d.p : ℤ) = 18 + (-2) ∧ d.p = 16 := by
  have h : d.e = 18 := he
  unfold Delec.naboj at hq; omega

example := primer2_protoni ⟨16, 16, 18⟩ rfl rfl

/-- Primer 2, korak 3: 16 elektronov je razporejenih 2, 8, 6: tri lupine (3. perioda), šest zunanjih elektronov.
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#primer2-lupine
besedilo: »Razporeditev elektronov v atomu je 2, 8, 6: tri lupine pomenijo 3. periodo, šest zunanjih elektronov« -/
theorem primer2_lupine : lupine 16 = [2, 8, 6] ∧ (lupine 16).length = 3 ∧ zunanji 16 = 6 := by decide

/-- Primer 2, past: 18 protonov ima argon; njegov atom ima res razporeditev 2, 8, 8, ion 2− z 18 protoni pa bi imel 20
elektronov in drugačno razporeditev.
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#primer2-past
besedilo: »Argon ima res razporeditev 2, 8, 8, a kot atom, ne kot ion 2−.« -/
theorem primer2_past (atom ion : Delec) (h1 : atom.p = 18) (h2 : atom.naboj = 0) (h3 : ion.p = 18) (h4 : ion.naboj = -2) :
    lupine atom.e = [2, 8, 8] ∧ ion.e = 20 ∧ lupine ion.e ≠ [2, 8, 8] := by
  unfold Delec.naboj at h2 h4
  have a : atom.e = 18 := by omega
  have b : ion.e = 20 := by omega
  rw [a, b]; decide

example := primer2_past ⟨18, 22, 18⟩ ⟨18, 22, 20⟩ rfl rfl rfl rfl

/-- Primer 3, obrazec za tri izotope: povprečje mas v vzorcu s `k₁, k₂, k₃` atomi je vsota deležev, krat mase; `N = A - Z`.
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#primer3-obrazec
besedilo: »$A_r = x_1 \cdot A_1 + x_2 \cdot A_2 + x_3 \cdot A_3$ in $N = A - Z$« -/
theorem primer3_obrazec (k₁ k₂ k₃ : ℕ) (A₁ A₂ A₃ x₁ x₂ x₃ : ℝ) (d : Delec) (hk : 0 < k₁ + k₂ + k₃)
    (h₁ : x₁ = k₁ / (k₁ + k₂ + k₃)) (h₂ : x₂ = k₂ / (k₁ + k₂ + k₃)) (h₃ : x₃ = k₃ / (k₁ + k₂ + k₃)) :
    (k₁ * A₁ + k₂ * A₂ + k₃ * A₃) / (k₁ + k₂ + k₃) = x₁ * A₁ + x₂ * A₂ + x₃ * A₃ ∧ (d.n : ℤ) = d.masno - d.p := by
  have h : (k₁ + k₂ + k₃ : ℝ) ≠ 0 := by exact_mod_cast hk.ne'
  rw [h₁, h₂, h₃]
  exact ⟨by field_simp, (primer1_obrazca d).1⟩

example := primer3_obrazec 79 10 11 24 25 26 0.79 0.1 0.11 ⟨12, 14, 12⟩ (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Primer 3, korak 2: deleži 79 %, 10 % in 11 % skupaj dajo celoto.
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#primer3-delezi
besedilo: »Odstotke pretvorimo v deleže in preverimo, da skupaj dajo celoto: $0{,}79 + 0{,}10 + 0{,}11 = 1$.« -/
theorem primer3_delezi : (79 / 100 : ℝ) = 0.79 ∧ (10 / 100 : ℝ) = 0.10 ∧ (11 / 100 : ℝ) = 0.11 ∧
    (0.79 + 0.10 + 0.11 : ℝ) = 1 := by norm_num

/-- Primer 3, korak 3: relativna atomska masa magnezija (v vsakih 100 atomih 79, 10 in 11 atomov izotopov).
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#primer3-masa
besedilo: »$A_r = 0{,}79 \cdot 24 + 0{,}10 \cdot 25 + 0{,}11 \cdot 26 = 24{,}32$.« -/
theorem primer3_masa : (0.79 * 24 + 0.10 * 25 + 0.11 * 26 : ℝ) = 24.32 ∧
    ((79 * 24 + 10 * 25 + 11 * 26) / (79 + 10 + 11) : ℝ) = 24.32 := by norm_num

/-- Primer 3, korak 4: 24,32 je med 24 in 26, bližje 24; navadno povprečje bi bilo 25, kar je preveč.
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#primer3-smiselnost
besedilo: »Preverimo smiselnost: $24{,}32$ je med 24 in 26, blizu 24, ker najlažji izotop močno prevladuje. Navadno povprečje treh masnih števil bi dalo 25, kar je preveč.« -/
theorem primer3_smiselnost : (24 : ℝ) < 24.32 ∧ (24.32 : ℝ) < 26 ∧ (24.32 - 24 : ℝ) < 26 - 24.32 ∧
    ((24 + 25 + 26) / 3 : ℝ) = 25 ∧ (24.32 : ℝ) < 25 := by norm_num

/-- Primer 3, korak 5: magnezij-26 (12 protonov) ima 14 nevtronov.
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#primer3-nevtroni
besedilo: »Nevtroni v magneziju-26: $N = 26 - 12 = 14$.« -/
theorem primer3_nevtroni (d : Delec) (hA : d.masno = 26) (hZ : d.p = 12) : d.n = 26 - 12 ∧ d.n = 14 := by
  unfold Delec.masno at hA; omega

example := primer3_nevtroni ⟨12, 14, 12⟩ rfl rfl

/-- Primer 3, odgovor: `A_r` je približno 24,3 (na eno decimalko), magnezij-26 ima 14 nevtronov.
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#primer3-odgovor
besedilo: »Odgovor: relativna atomska masa magnezija je približno $24{,}3$; magnezij-26 ima 14 nevtronov.« -/
theorem primer3_odgovor (d : Delec) (hA : d.masno = 26) (hZ : d.p = 12) :
    |0.79 * 24 + 0.10 * 25 + 0.11 * 26 - (24.3 : ℝ)| < 0.05 ∧ d.n = 14 := by
  refine ⟨by rw [abs_lt]; constructor <;> norm_num, (primer3_nevtroni d hA hZ).2⟩

example := primer3_odgovor ⟨12, 14, 12⟩ rfl rfl

/-- Primer 4, obrazec: v vzorcu s `k₁` in `k₂` atomi je delež drugega izotopa `1 - x₁` in `A_r = x₁ A₁ + (1 - x₁) A₂`.
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#primer4-obrazec
besedilo: »$A_r = x_1 \cdot A_1 + x_2 \cdot A_2$, kjer je $x_2 = 1 - x_1$« -/
theorem primer4_obrazec (k₁ k₂ : ℕ) (A₁ A₂ x₁ x₂ : ℝ) (hk : 0 < k₁ + k₂) (h₁ : x₁ = k₁ / (k₁ + k₂))
    (h₂ : x₂ = k₂ / (k₁ + k₂)) : x₂ = 1 - x₁ ∧ povprecje k₁ k₂ A₁ A₂ = x₁ * A₁ + (1 - x₁) * A₂ := by
  obtain ⟨h, h'⟩ := relativna_masa k₁ k₂ A₁ A₂ x₁ x₂ hk h₁ h₂
  have h3 : x₂ = 1 - x₁ := by linarith
  exact ⟨h3, by rw [h', h3]⟩

example := primer4_obrazec 69 31 62.93 64.93 0.69 0.31 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 4, korak 2: če je povprečje mas dveh izotopov bakra 63,55, delež `x₁` lažjega ustreza enačbi.
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#primer4-enacba
besedilo: »Enačba: $62{,}93 \cdot x_1 + 64{,}93 \cdot (1 - x_1) = 63{,}55$.« -/
theorem primer4_enacba (k₁ k₂ : ℕ) (x₁ : ℝ) (hk : 0 < k₁ + k₂) (h₁ : x₁ = k₁ / (k₁ + k₂))
    (h : povprecje k₁ k₂ 62.93 64.93 = 63.55) : 62.93 * x₁ + 64.93 * (1 - x₁) = 63.55 := by
  have := (primer4_obrazec k₁ k₂ 62.93 64.93 x₁ _ hk h₁ rfl).2
  linarith

example := primer4_enacba 69 31 0.69 (by norm_num) (by norm_num) (by norm_num [povprecje])

/-- Primer 4, rešitev: enačba ima edino rešitev x₁ = 0,69 = 69 %; bakra-65 je 31 %; 63,55 je bližje lažjemu izotopu.
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#primer4-resitev
besedilo: »$64{,}93 - 2x_1 = 63{,}55$, torej $2x_1 = 1{,}38$ in $x_1 = 0{,}69 = 69\,\%$. Bakra-65 je $31\,\%$. Smiselno: $63{,}55$ je bliže lažjemu izotopu, zato ta prevladuje.« -/
theorem primer4_resitev (x : ℝ) : (62.93 * x + 64.93 * (1 - x) = 63.55 ↔ 64.93 - 2 * x = 63.55) ∧
    (64.93 - 2 * x = 63.55 ↔ 2 * x = 1.38) ∧ (2 * x = 1.38 ↔ x = 0.69) ∧ (0.69 : ℝ) = 69 / 100 ∧
    (1 - 0.69 : ℝ) = 31 / 100 ∧ (63.55 - 62.93 : ℝ) < 64.93 - 63.55 ∧ (31 / 100 : ℝ) < 69 / 100 := by
  refine ⟨?_, ?_, ?_, by norm_num, by norm_num, by norm_num, by norm_num⟩ <;> constructor <;> intro h <;> linarith

/-- Napaka »masno število«: natrij-23 (11 protonov) ima 12 nevtronov in ne 23.
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#napaka-masno
besedilo: »Masno število šteje protone in nevtrone skupaj, zato je nevtronov $23 - 11 = 12$.« -/
theorem napaka_masno (d : Delec) (hA : d.masno = 23) (hZ : d.p = 11) : d.n = 23 - 11 ∧ d.n = 12 ∧ d.n ≠ 23 := by
  unfold Delec.masno at hA; omega

example := napaka_masno ⟨11, 12, 11⟩ rfl rfl

/-- Napaka »ion spremeni element«: Mg²⁺ ima res 10 elektronov, a 12 protonov.
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#napaka-element
besedilo: »»Mg²⁺ ima 10 elektronov kot neon, torej je neon.« Element določajo protoni, ne elektroni. Mg²⁺ ima še vedno 12 protonov in je magnezijev ion.« -/
theorem napaka_element (mg ne : Delec) (h1 : mg.p = 12) (h2 : mg.naboj = 2) (h3 : ne.p = 10) (h4 : ne.naboj = 0) :
    mg.e = 10 ∧ mg.e = ne.e ∧ mg.p = 12 ∧ mg.p ≠ ne.p := by
  unfold Delec.naboj at h2 h4; omega

example := napaka_element ⟨12, 12, 10⟩ ⟨10, 10, 10⟩ rfl rfl rfl rfl

/-- Napaka »zamenjan predznak«: če atom sprejme `k > 0` elektronov, je naboj negativen, če jih odda, pozitiven.
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#napaka-predznak
besedilo: »kdor jih sprejme, postane negativen. Pozitiven ion nastane, ko atom elektrone odda.« -/
theorem napaka_predznak (a : Delec) (h0 : a.naboj = 0) (k : ℕ) (hk : 0 < k) :
    (Delec.mk a.p a.n (a.e + k)).naboj < 0 ∧ (k ≤ a.e → 0 < (Delec.mk a.p a.n (a.e - k)).naboj) := by
  unfold Delec.naboj at *
  dsimp only
  constructor
  · omega
  · intro h; omega

example := (napaka_predznak ⟨11, 12, 11⟩ rfl 1 one_pos).2 (by norm_num)

/-- Napaka »navadno povprečje«: (35 + 37) : 2 = 36 je pravo povprečje natanko tedaj, ko sta izotopa enako pogosta.
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#napaka-povprecje
besedilo: »**Navadno namesto uteženega povprečja.** Pri kloru izračunaš $(35 + 37) : 2 = 36$. To velja samo, če sta izotopa enako pogosta. Vsako masno število pomnoži z njegovim deležem.« -/
theorem napaka_povprecje (k₁ k₂ : ℕ) (hk : 0 < k₁ + k₂) :
    ((35 + 37) / 2 : ℝ) = 36 ∧ (povprecje k₁ k₂ 35 37 = 36 ↔ k₁ = k₂) := by
  have h : (k₁ + k₂ : ℝ) ≠ 0 := by exact_mod_cast hk.ne'
  refine ⟨by norm_num, ?_⟩
  rw [povprecje, div_eq_iff h]
  constructor
  · intro h; exact_mod_cast (by linarith : (k₁ : ℝ) = k₂)
  · rintro rfl; ring

example := napaka_povprecje 3 1 (by norm_num)

/-- Povzetek: masno število je vsota protonov in nevtronov, zato je `N = A - Z` (in `Z = A - N`).
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#povzetek-masno
besedilo: »Masno število $A$ = protoni + nevtroni, zato $N = A - Z$.« -/
theorem povzetek_masno (d : Delec) : d.masno = d.p + d.n ∧ d.n = d.masno - d.p ∧ d.p = d.masno - d.n := by
  unfold Delec.masno; omega

/-- Povzetek: povprečje mas poljubnega števila izotopov (`k i` atomov mase `A i`) je vsota deležev, krat mase.
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#povzetek-povprecje
besedilo: »Relativna atomska masa je uteženo povprečje: $A_r = x_1 \cdot A_1 + x_2 \cdot A_2$ (za vsak dodatni izotop še en člen).« -/
theorem povzetek_povprecje {r : ℕ} (k : Fin r → ℕ) (A : Fin r → ℝ) :
    (∑ i, k i * A i) / (∑ i, (k i : ℝ)) = ∑ i, (k i / ∑ j, (k j : ℝ)) * A i := by
  rw [Finset.sum_div]
  exact Finset.sum_congr rfl fun i _ => by ring

/-- Povzetek: oddani elektroni dajo pozitiven naboj, sprejeti negativnega; `n_e = Z - q`.
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#povzetek-ion
besedilo: »(pozitivni ioni), nekovine jih sprejmejo (negativni ioni); $n_e = Z - q$.« -/
theorem povzetek_ion (d : Delec) : (0 < d.naboj ↔ d.e < d.p) ∧ (d.naboj < 0 ↔ d.p < d.e) ∧ (d.e : ℤ) = d.p - d.naboj := by
  unfold Delec.naboj; omega

/-- Ocene 5, 5, 5, 2: povprečje je 4,25 in ne 3,5.
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#ocene
besedilo: »Uteženo povprečje poznaš iz šole. Če imaš tri petice in eno dvojko, povprečje ni $(5 + 2) : 2 = 3{,}5$, ampak $(3 \cdot 5 + 1 \cdot 2) : 4 = 4{,}25$. Pogostejša ocena šteje več.« -/
theorem ocene : ((5 + 2) / 2 : ℝ) = 3.5 ∧ ((3 * 5 + 1 * 2) / 4 : ℝ) = 4.25 ∧ ((5 + 5 + 5 + 2) / 4 : ℝ) = 4.25 ∧
    (3.5 : ℝ) ≠ 4.25 := by norm_num

/-- Trije od štirih atomov klora so lažji: povprečje je 35,5, isto kot z deležema 0,75 in 0,25.
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#klor-stirje
besedilo: »Z izotopi je enako. V kupu klorovih atomov so trije od štirih lažji (35), eden od štirih težji (37). Povprečje je $\frac{3 \cdot 35 + 1 \cdot 37}{4} = 35{,}5$, isto kot z deleži $0{,}75$ in $0{,}25$.« -/
theorem klor_stirje : povprecje 3 1 35 37 = (3 * 35 + 1 * 37) / 4 ∧ povprecje 3 1 35 37 = 35.5 ∧
    povprecje 3 1 35 37 = 0.75 * 35 + 0.25 * 37 := by
  norm_num [povprecje]

/-- Kviz 1: ogljik-12 ima 6 nevtronov, ogljik-14 pa 8 (oba imata 6 protonov).
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#kviz1-nevtroni
besedilo: »Ravno nevtroni se razlikujejo: ogljik-12 jih ima 6, ogljik-14 pa 8.« -/
theorem kviz1_nevtroni (a b : Delec) (h1 : a.p = 6) (h2 : a.masno = 12) (h3 : b.p = 6) (h4 : b.masno = 14) :
    a.n = 6 ∧ b.n = 8 ∧ a.n ≠ b.n := by
  unfold Delec.masno at h2 h4; omega

example := kviz1_nevtroni ⟨6, 6, 6⟩ ⟨6, 8, 6⟩ rfl rfl rfl rfl

/-- Kviz 1: pri istem številu protonov se masni števili razlikujeta natanko tedaj, ko se razlikuje število nevtronov.
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#kviz1
besedilo: »Izotopi istega elementa imajo enako protonov (ogljik 6), razlikujejo se po številu nevtronov in zato po masnem številu.« -/
theorem kviz1 (a b : Delec) (h : a.p = b.p) : a.masno ≠ b.masno ↔ a.n ≠ b.n := by
  unfold Delec.masno; omega

example := kviz1 ⟨6, 6, 6⟩ ⟨6, 8, 6⟩ rfl

/-- Kviz 2: kalij (19) ima štiri lupine, Na (11), Mg (12) in Cl (17) pa tri; število protonov v periodi raste.
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#kviz2
besedilo: »Kalij ima štiri lupine, ostali trije tri.« -/
theorem kviz2 : (lupine 19).length = 4 ∧ (lupine 11).length = 3 ∧ (lupine 12).length = 3 ∧ (lupine 17).length = 3 := by
  decide

/-- Kviz 3: kdor odda elektrone, ostane z več protoni kot elektroni; pri dveh oddanih je naboj 2+.
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#kviz3-naboj
besedilo: »Elektroni so negativni. Kdor jih odda, ostane z več pozitivnimi protoni, zato je naboj 2+.« -/
theorem kviz3_naboj (a : Delec) (h0 : a.naboj = 0) (h : 2 ≤ a.e) :
    (Delec.mk a.p a.n (a.e - 2)).e < a.p ∧ (Delec.mk a.p a.n (a.e - 2)).naboj = 2 := by
  unfold Delec.naboj at *
  dsimp only
  omega

example := kviz3_naboj ⟨12, 12, 12⟩ rfl (by norm_num)

/-- Kviz 3: masno število ni odvisno od števila elektronov.
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#kviz3-masno
besedilo: »Masno število šteje protone in nevtrone. Elektroni vanj ne štejejo, zato se ne spremeni.« -/
theorem kviz3_masno (p n e e' : ℕ) : (Delec.mk p n e).masno = (Delec.mk p n e').masno := rfl

/-- Kviz 3: atom z 12 protoni odda 2 zunanja elektrona: 12 protonov, 10 elektronov, naboj 2+, razporeditev 2, 8.
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#kviz3
besedilo: »Ko odda 2 zunanja elektrona, ima 12 protonov in 10 elektronov, torej naboj $2+$, in razporeditev 2, 8.« -/
theorem kviz3 (a : Delec) (hp : a.p = 12) (h0 : a.naboj = 0) (i : Delec) (hi : i = ⟨a.p, a.n, a.e - zunanji a.e⟩) :
    lupine a.e = [2, 8, 2] ∧ zunanji a.e = 2 ∧ i.p = 12 ∧ i.e = 10 ∧ i.naboj = 2 ∧ lupine i.e = [2, 8] := by
  obtain ⟨p, n, e⟩ := a
  have h1 : p = 12 := hp
  subst h1
  have h2 : e = 12 := ((atom_brez_naboja _).1 h0)
  subst h2; subst hi
  have l : lupine 12 = [2, 8, 2] := by decide
  have z : zunanji 12 = 2 := by decide
  have m : lupine 10 = [2, 8] := by decide
  dsimp only
  rw [z]
  exact ⟨l, rfl, rfl, rfl, by norm_num [Delec.naboj], m⟩

example := kviz3 ⟨12, 12, 12⟩ rfl rfl ⟨12, 12, 10⟩ (by simp [show zunanji 12 = 2 by decide])

/-- Kviz 4, napačni odgovor 23: to so elektroni v ionu Fe³⁺ (26 - 3), nevtronov je 30.
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#kviz4-elektroni
besedilo: »To je število elektronov v ionu ($26 - 3$). Nevtrone dobiš iz masnega in vrstnega števila.« -/
theorem kviz4_elektroni (d : Delec) (hA : d.masno = 56) (hZ : d.p = 26) (hq : d.naboj = 3) :
    d.e = 26 - 3 ∧ d.e = 23 ∧ d.n ≠ 23 ∧ d.n = d.masno - d.p := by
  unfold Delec.masno at *; unfold Delec.naboj at hq; omega

example := kviz4_elektroni ⟨26, 30, 23⟩ rfl rfl rfl

/-- Kviz 4: železo-56 ima 30 nevtronov, ne glede na naboj iona.
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#kviz4
besedilo: »$N = A - Z = 56 - 26 = 30$. Naboj iona na nevtrone ne vpliva.« -/
theorem kviz4 (d : Delec) (hA : d.masno = 56) (hZ : d.p = 26) :
    d.n = d.masno - d.p ∧ d.n = 56 - 26 ∧ d.n = 30 ∧ ∀ e, (Delec.mk d.p d.n e).n = 30 := by
  unfold Delec.masno at *
  dsimp only
  exact ⟨by omega, by omega, by omega, fun _ => by omega⟩

example := kviz4 ⟨26, 30, 23⟩ rfl rfl

/-- Kviz 5, napačni odgovor 10,5: to je navadno povprečje, pravo je večje.
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#kviz5-navadno
besedilo: »To je navadno povprečje. Pogostejši bor-11 mora šteti več.« -/
theorem kviz5_navadno : ((10 + 11) / 2 : ℝ) = 10.5 ∧ (10.5 : ℝ) < 0.2 * 10 + 0.8 * 11 := by norm_num

/-- Kviz 5, napačni odgovor 10,2: zamenjana deleža.
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#kviz5-zamenjana
besedilo: »Deleža si zamenjal: 80 % pripada boru-11, ne boru-10.« -/
theorem kviz5_zamenjana : (0.8 * 10 + 0.2 * 11 : ℝ) = 10.2 ∧ (0.8 * 10 + 0.2 * 11 : ℝ) ≠ 0.2 * 10 + 0.8 * 11 := by
  norm_num

/-- Kviz 5: relativna atomska masa bora je 10,8 in je bližje 11.
trditev: KEM-TEK-OS/zgradba-atoma-in-periodni-sistem-v-nalogah#kviz5
besedilo: »$A_r = 0{,}2 \cdot 10 + 0{,}8 \cdot 11 = 10{,}8$. Rezultat je bliže 11, ker je bor-11 pogostejši.« -/
theorem kviz5 : povprecje 20 80 10 11 = 0.2 * 10 + 0.8 * 11 ∧ (0.2 * 10 + 0.8 * 11 : ℝ) = 10.8 ∧
    (11 - 10.8 : ℝ) < 10.8 - 10 := by
  norm_num [povprecje]

end Evklid.Lekcije.KEM_TEK_OS.ZgradbaAtomaInPeriodniSistemVNalogah
