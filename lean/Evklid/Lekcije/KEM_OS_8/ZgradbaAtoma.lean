/-
vir: content/lessons/KEM-OS-8/zgradba-atoma.md
sha256: 505978238e23328154cb30e626b70732bb080b70a9d7c6e54f69cb0d33d5f02e
Model: atom ali ion je trojica (protoni, nevtroni, elektroni) naravnih števil. Masno število `A` je vsota protonov in nevtronov, `Z` je
število protonov, `N` število nevtronov, naboj je vsota nabojev delcev (+1, 0, -1). Atom je delec brez naboja; izotopa imata enako
protonov in različno nevtronov. Pri računih z maso je masa protona in nevtrona 1, masa elektrona 1/1836 (podatek lekcije).
Ni v Leanu: kje v atomu je kateri delec, velikost atoma, da se pri drgnjenju premikajo elektroni (izkustvo), kateri element ima katero
vrstno število (podatek periodnega sistema), zgodovina odkritij, risba, simulaciji.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_OS_8.ZgradbaAtoma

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

/-- Naboj: vsak proton prispeva +1, vsak elektron -1, nevtron 0. -/
def Delec.naboj (d : Delec) : ℤ := d.p * 1 + d.n * 0 + d.e * (-1)

/-- Izotopa: isti element (enako protonov), različno število nevtronov. -/
def Izotopa (a b : Delec) : Prop := a.p = b.p ∧ a.n ≠ b.n

/-- Tabela atomov lekcije: vodik, ogljik, redkejši ogljik, dušik, kisik, natrij. -/
def tabela : List Delec := [⟨1, 0, 1⟩, ⟨6, 6, 6⟩, ⟨6, 8, 6⟩, ⟨7, 7, 7⟩, ⟨8, 8, 8⟩, ⟨11, 12, 11⟩]

/-- Tabela: v vsaki vrstici je elektronov toliko kot protonov; atom s 17 protoni ima 17 elektronov; ogljikova atoma sta izotopa.
trditev: KEM-OS-8/zgradba-atoma#tabela-vzorec
besedilo: »$17$ elektronov: v vsaki vrstici je elektronov toliko kot protonov. Oba ogljikova atoma imata $6$ protonov; razlikujeta se le po številu nevtronov.« -/
theorem tabela_vzorec : (∀ d ∈ tabela, d.e = d.p) ∧ (∀ d : Delec, d.p = 17 → d.naboj = 0 → d.e = 17) ∧
    (⟨6, 6, 6⟩ : Delec) ∈ tabela ∧ (⟨6, 8, 6⟩ : Delec) ∈ tabela ∧ Izotopa ⟨6, 6, 6⟩ ⟨6, 8, 6⟩ := by
  refine ⟨by simp [tabela], fun d h h0 => ?_, by simp [tabela], by simp [tabela], rfl, by decide⟩
  simp only [Delec.naboj] at h0; omega

example := tabela_vzorec.2.1 ⟨17, 18, 17⟩ rfl rfl

/-- Naboji se izničijo natanko tedaj, ko je protonov toliko kot elektronov.
trditev: KEM-OS-8/zgradba-atoma#nevtralen
besedilo: »$$\text{število protonov} = \text{število elektronov}$$« -/
theorem nevtralen (d : Delec) : d.naboj = 0 ↔ d.p = d.e := by simp only [Delec.naboj]; omega

/-- Telo z več elektroni kot protoni je negativno nabito.
trditev: KEM-OS-8/zgradba-atoma#balon-negativen
besedilo: »Balon ima po drgnjenju več elektronov kot protonov, zato je negativno nabit.« -/
theorem balon_negativen (d : Delec) : d.p < d.e ↔ d.naboj < 0 := by simp only [Delec.naboj]; omega

/-- Iz `A = Z + N` sledi `N = A - Z` (in obratno).
besedilo-kratko: ves obrazec v svoji vrstici
trditev: KEM-OS-8/zgradba-atoma#nevtroni
besedilo: »$$N = A - Z$$« -/
theorem nevtroni (d : Delec) : d.n = d.masno - d.p ∧ d.p ≤ d.masno := by simp only [Delec.masno]; omega

/-- Natrij (11 protonov, 12 nevtronov) ima masno število 23; elektroni nanj ne vplivajo.
trditev: KEM-OS-8/zgradba-atoma#natrij
besedilo: »Natrij iz tabele ima $A = 11 + 12 = 23$. Elektronov v masno število ne štejemo.« -/
theorem natrij (e : ℕ) : (Delec.mk 11 12 e).masno = 11 + 12 ∧ 11 + 12 = 23 := ⟨rfl, rfl⟩

/-- Masno število je vedno večje od vrstnega ali enako; enako je natanko pri atomih brez nevtronov.
trditev: KEM-OS-8/zgradba-atoma#masno-vecje
besedilo: »Ker je $A$ vsota protonov in nevtronov, je vedno večje od $Z$ ali enako $Z$.« -/
theorem masno_vecje (d : Delec) : d.p ≤ d.masno ∧ (d.masno = d.p ↔ d.n = 0) := by simp only [Delec.masno]; omega

/-- Ogljik-12 in ogljik-14: enak Z, različna masna števila; splošno imata izotopa enak Z in različen A.
trditev: KEM-OS-8/zgradba-atoma#izotopi
besedilo: »**8. Izotopi.** Oba ogljikova atoma iz tabele imata $6$ protonov, a $6$ oziroma $8$ nevtronov: zapišemo ju $^{12}_{6}\mathrm{C}$ in $^{14}_{6}\mathrm{C}$. Atomom istega elementa z različnim številom nevtronov pravimo **izotopi**. Imajo enak $Z$ in različen $A$.« -/
theorem izotopi : (Delec.mk 6 6 6).masno = 12 ∧ (Delec.mk 6 8 6).masno = 14 ∧ Izotopa ⟨6, 6, 6⟩ ⟨6, 8, 6⟩ ∧
    ∀ a b : Delec, Izotopa a b ↔ a.p = b.p ∧ a.masno ≠ b.masno := by
  refine ⟨rfl, rfl, ⟨rfl, by decide⟩, fun a b => ?_⟩
  simp only [Izotopa, Delec.masno]; omega

/-- Obrazci: nevtralen atom ima elektronov Z, nevtronov A - Z.
trditev: KEM-OS-8/zgradba-atoma#sestava
besedilo: »protoni $= Z$, elektroni $= Z$ (nevtralen atom), $N = A - Z$« -/
theorem sestava (d : Delec) (h : d.naboj = 0) : d.e = d.p ∧ d.n = d.masno - d.p := by
  simp only [Delec.naboj, Delec.masno] at *; omega

example := sestava ⟨9, 10, 9⟩ rfl

/-- Primer 1: nevtralen atom fluora z 9 protoni ima 9 elektronov.
trditev: KEM-OS-8/zgradba-atoma#primer1-elektroni
besedilo: »Atom je nevtralen, zato ima toliko elektronov kot protonov: $9$ elektronov.« -/
theorem primer1_elektroni (d : Delec) (hZ : d.p = 9) (h : d.naboj = 0) : d.e = d.p ∧ d.e = 9 := by
  simp only [Delec.naboj] at h; omega

example := primer1_elektroni ⟨9, 10, 9⟩ rfl rfl

/-- Primer 1: fluor-19 ima 10 nevtronov.
trditev: KEM-OS-8/zgradba-atoma#primer1-nevtroni
besedilo: »Masno število je zgoraj: $A = 19$. Od vseh nukleonov odštejemo protone: $N = A - Z = 19 - 9 = 10$.« -/
theorem primer1_nevtroni (d : Delec) (hA : d.masno = 19) (hZ : d.p = 9) :
    d.n = d.masno - d.p ∧ d.n = 19 - 9 ∧ d.n = 10 := by
  simp only [Delec.masno] at *; omega

example := primer1_nevtroni ⟨9, 10, 9⟩ rfl rfl

/-- Primer 1, preverjanje: 9 protonov in 10 nevtronov da masno število 19.
trditev: KEM-OS-8/zgradba-atoma#primer1-preverjanje
besedilo: »Preverimo: $9 + 10 = 19$, kar je res masno število.« -/
theorem primer1_preverjanje (e : ℕ) : 9 + 10 = 19 ∧ (Delec.mk 9 10 e).masno = 19 := ⟨rfl, rfl⟩

/-- Primer 1, odgovor: edini nevtralni atom z Z = 9 in A = 19 ima 9 protonov, 10 nevtronov in 9 elektronov.
trditev: KEM-OS-8/zgradba-atoma#primer1-odgovor
besedilo: »Odgovor: atom fluora ima $9$ protonov, $10$ nevtronov in $9$ elektronov.« -/
theorem primer1_odgovor (d : Delec) : d.p = 9 ∧ d.masno = 19 ∧ d.naboj = 0 ↔ d = ⟨9, 10, 9⟩ := by
  obtain ⟨p, n, e⟩ := d
  simp only [Delec.masno, Delec.naboj, Delec.mk.injEq]; omega

/-- Primer 2: 15 protonov in 16 nevtronov da masno število 31.
trditev: KEM-OS-8/zgradba-atoma#primer2-masno
besedilo: »Masno število je vsota protonov in nevtronov: $A = Z + N = 15 + 16 = 31$.« -/
theorem primer2_masno (d : Delec) (hZ : d.p = 15) (hN : d.n = 16) :
    d.masno = d.p + d.n ∧ d.masno = 15 + 16 ∧ d.masno = 31 := by
  refine ⟨rfl, ?_⟩; simp only [Delec.masno]; omega

example := primer2_masno ⟨15, 16, 15⟩ rfl rfl

/-- Primer 2: nevtralen atom s 15 protoni ima 15 elektronov.
trditev: KEM-OS-8/zgradba-atoma#primer2-elektroni
besedilo: »Elektronov je $15$, ker je atom nevtralen.« -/
theorem primer2_elektroni (d : Delec) (hZ : d.p = 15) : d.naboj = 0 ↔ d.e = 15 := by
  simp only [Delec.naboj]; omega

example := primer2_elektroni ⟨15, 16, 15⟩ rfl

/-- Primer 3, obrazca: protonov je toliko kot elektronov, `N = A - Z`.
trditev: KEM-OS-8/zgradba-atoma#primer3-obrazca
besedilo: »protoni $=$ elektroni $= Z$, $N = A - Z$« -/
theorem primer3_obrazca (d : Delec) (h : d.naboj = 0) : d.p = d.e ∧ d.n = d.masno - d.p := by
  simp only [Delec.naboj, Delec.masno] at *; omega

example := primer3_obrazca ⟨17, 18, 17⟩ rfl

/-- Primer 3: atom klora-35 ima 17 protonov, 17 elektronov in 18 nevtronov.
trditev: KEM-OS-8/zgradba-atoma#primer3-prvi
besedilo: »Prvi atom: $Z = 17$, torej $17$ protonov in $17$ elektronov. Nevtronov je $N_1 = 35 - 17 = 18$.« -/
theorem primer3_prvi (d : Delec) (hZ : d.p = 17) (hA : d.masno = 35) (h : d.naboj = 0) :
    d.e = 17 ∧ d.n = 35 - 17 ∧ d.n = 18 := by
  simp only [Delec.naboj, Delec.masno] at *; omega

example := primer3_prvi ⟨17, 18, 17⟩ rfl rfl rfl

/-- Primer 3: nevtralna atoma z enakim Z imata enako elektronov; pri Z = 17 oba 17.
trditev: KEM-OS-8/zgradba-atoma#primer3-drugi
besedilo: »Drugi atom ima enak $Z$, zato ima prav tako $17$ protonov in $17$ elektronov.« -/
theorem primer3_drugi (a b : Delec) (hZ : a.p = 17) (h : b.p = a.p) (hb : b.naboj = 0) : b.p = 17 ∧ b.e = 17 := by
  simp only [Delec.naboj] at *; omega

example := primer3_drugi ⟨17, 18, 17⟩ ⟨17, 20, 17⟩ rfl rfl rfl

/-- Primer 3: klor-37 ima 20 nevtronov, dva več kot klor-35, zato je masno število večje za 2; sta izotopa.
trditev: KEM-OS-8/zgradba-atoma#primer3-odgovor
besedilo: »$N_2 = 37 - 17 = 20$ nevtronov, dva več kot prvi atom; zato je tudi masno število večje za $2$. Oba atoma imata $17$ protonov, element pa določa število protonov. Zato sta oba klor; sta izotopa klora.« -/
theorem primer3_odgovor (a b : Delec) (h1 : a.p = 17) (h2 : a.masno = 35) (h3 : b.p = 17) (h4 : b.masno = 37) :
    b.n = 37 - 17 ∧ b.n = 20 ∧ b.n = a.n + 2 ∧ b.masno = a.masno + 2 ∧ a.p = b.p ∧ Izotopa a b := by
  simp only [Izotopa, Delec.masno] at *; omega

example := primer3_odgovor ⟨17, 18, 17⟩ ⟨17, 20, 17⟩ rfl rfl rfl rfl

/-- Napaka »zgornje število so protoni«: natrij-23 z Z = 11 nima 23 protonov; 23 je vsota protonov in nevtronov.
trditev: KEM-OS-8/zgradba-atoma#napaka-zgornje
besedilo: »Zgoraj je masno število, ki šteje protone in nevtrone skupaj.« -/
theorem napaka_zgornje (d : Delec) (hZ : d.p = 11) (hA : d.masno = 23) : 23 = d.p + d.n ∧ d.p ≠ 23 ∧ d.p < 23 := by
  simp only [Delec.masno] at hA; omega

example := napaka_zgornje ⟨11, 12, 11⟩ rfl rfl

/-- Napaka »nevtronov je A«: pravilno je `N = A - Z`; `A` in `A + Z` sta pri vsakem atomu z vsaj enim protonom preveliki.
trditev: KEM-OS-8/zgradba-atoma#napaka-nevtroni
besedilo: »Popravek: od masnega števila odštej protone, $N = A - Z$; nikoli ne seštevaj $A + Z$.« -/
theorem napaka_nevtroni (d : Delec) (h : 0 < d.p) : d.n = d.masno - d.p ∧ d.n ≠ d.masno ∧ d.n ≠ d.masno + d.p := by
  simp only [Delec.masno]; omega

example := napaka_nevtroni ⟨11, 12, 11⟩ (by norm_num)

/-- Enako število elektronov in protonov ne pomeni enake mase: elektroni prispevajo 1/1836 mase protonov.
trditev: KEM-OS-8/zgradba-atoma#napaka-masa
besedilo: »Število je enako, masa pa ne: elektron ima približno $\frac{1}{1836}$ mase protona.« -/
theorem napaka_masa (d : Delec) (h : d.naboj = 0) (hp : 0 < d.p) (mp me : ℝ) (hm : 0 < mp) (he : me = 1 / 1836 * mp) :
    d.e = d.p ∧ d.e * me = 1 / 1836 * (d.p * mp) ∧ d.e * me < d.p * mp := by
  have h1 : d.e = d.p := (sestava d h).1
  have h2 : (0 : ℝ) < d.p * mp := by positivity
  refine ⟨h1, by rw [h1, he]; ring, ?_⟩
  rw [h1, he]; nlinarith

example := napaka_masa ⟨8, 8, 8⟩ rfl (by norm_num) 1836 1 (by norm_num) (by norm_num)

/-- Povzetek: atom je nevtralen natanko tedaj, ko je protonov toliko kot elektronov.
trditev: KEM-OS-8/zgradba-atoma#povzetek-nevtralen
besedilo: »Atom je navzven nevtralen: število protonov je enako številu elektronov.« -/
theorem povzetek_nevtralen (d : Delec) : d.naboj = 0 ↔ d.p = d.e := nevtralen d

/-- Povzetek: `A = Z + N` in `N = A - Z`.
trditev: KEM-OS-8/zgradba-atoma#povzetek-masno
besedilo: »Masno število $A = Z + N$ je število protonov in nevtronov skupaj; $N = A - Z$« -/
theorem povzetek_masno (d : Delec) (A Z N : ℤ) (hA : A = d.masno) (hZ : Z = d.p) (hN : N = d.n) : A = Z + N ∧ N = A - Z := by
  simp only [Delec.masno] at hA; omega

example := povzetek_masno ⟨9, 10, 9⟩ 19 9 10 rfl rfl rfl

/-- Recept: v nevtralnem atomu je elektronov Z.
trditev: KEM-OS-8/zgradba-atoma#recept-elektroni
besedilo: »Zapiši: elektroni $= Z$ (za nevtralen atom).« -/
theorem recept_elektroni (d : Delec) (h : d.naboj = 0) : d.e = d.p := (sestava d h).1

example := recept_elektroni ⟨13, 14, 13⟩ rfl

/-- Recept: nevtronov je `A - Z` (zapisano za cela števila, brez odrezanega odštevanja).
trditev: KEM-OS-8/zgradba-atoma#recept-nevtroni
besedilo: »Izračunaj nevtrone: $N = A - Z$.« -/
theorem recept_nevtroni (d : Delec) : (d.n : ℤ) = d.masno - d.p := by simp only [Delec.masno]; omega

/-- Aluminij-27: 27 - 13 = 14 nevtronov.
trditev: KEM-OS-8/zgradba-atoma#aluminij-nevtroni
besedilo: »| nevtroni | $14$ | $27 - 13 = 14$ |« -/
theorem aluminij_nevtroni (d : Delec) (hA : d.masno = 27) (hZ : d.p = 13) : d.n = 27 - 13 ∧ d.n = 14 := by
  simp only [Delec.masno] at hA; omega

example := aluminij_nevtroni ⟨13, 14, 13⟩ rfl rfl

/-- Aluminij-27: 13 protonov in 14 nevtronov je 27 nukleonov.
trditev: KEM-OS-8/zgradba-atoma#aluminij-preverjanje
besedilo: »Preverjanje: $13 + 14 = 27$.« -/
theorem aluminij_preverjanje (e : ℕ) : 13 + 14 = 27 ∧ (Delec.mk 13 14 e).masno = 27 := ⟨rfl, rfl⟩

/-- Železo-56: edini nevtralni atom z Z = 26 in A = 56 ima 26 elektronov in 30 nevtronov.
trditev: KEM-OS-8/zgradba-atoma#zelezo
besedilo: »Še drugi primer, $^{56}_{26}\mathrm{Fe}$ (železo): protonov $26$, elektronov $26$, nevtronov $56 - 26 = 30$.« -/
theorem zelezo (d : Delec) : 56 - 26 = 30 ∧ (d.p = 26 ∧ d.masno = 56 ∧ d.naboj = 0 ↔ d = ⟨26, 30, 26⟩) := by
  obtain ⟨p, n, e⟩ := d
  refine ⟨rfl, ?_⟩; simp only [Delec.masno, Delec.naboj, Delec.mk.injEq]; omega

/-- Zgodba: dušik-14 (Z = 7) ima 7 nevtronov in 7 elektronov.
trditev: KEM-OS-8/zgradba-atoma#dusik
besedilo: »V jedru ima $7$ protonov in $14 - 7 = 7$ nevtronov, okoli jedra $7$ elektronov.« -/
theorem dusik (d : Delec) (hZ : d.p = 7) (hA : d.masno = 14) (h : d.naboj = 0) :
    14 - 7 = 7 ∧ d.n = 7 ∧ d.e = 7 := by
  refine ⟨rfl, ?_⟩; simp only [Delec.naboj, Delec.masno] at *; omega

example := dusik ⟨7, 7, 7⟩ rfl rfl rfl

/-- Zgodba: dušik-14 ujame nevtron in odda proton: 6 protonov, 8 nevtronov, masno število ostane 14, nevtralen ima 6 elektronov.
trditev: KEM-OS-8/zgradba-atoma#jedrska-reakcija
besedilo: »Zdaj ima jedro $6$ protonov in $8$ nevtronov. Masno število je ostalo $6 + 8 = 14$, vrstno število pa je padlo na $6$. Atom ni več dušik: postal je ogljik $^{14}_{6}\mathrm{C}$. Ko ima spet toliko elektronov kot protonov, ima $6$ elektronov.« -/
theorem jedrska_reakcija (a b : Delec) (hZ : a.p = 7) (hA : a.masno = 14) (hn : b.n = a.n + 1) (hp : b.p + 1 = a.p) :
    b.p = 6 ∧ b.n = 8 ∧ b.masno = 6 + 8 ∧ b.masno = 14 ∧ b.p ≠ a.p ∧ (b.naboj = 0 → b.e = 6) := by
  simp only [Delec.naboj, Delec.masno] at *; omega

example := (jedrska_reakcija ⟨7, 7, 7⟩ ⟨6, 8, 6⟩ rfl rfl rfl rfl).2.2.2.2.2 rfl

/-- Zgodba: ogljik-14 in ogljik-12 imata enako protonov in (nevtralna) elektronov, prvi ima dva nevtrona več.
trditev: KEM-OS-8/zgradba-atoma#dva-nevtrona-vec
besedilo: »Kemijsko se od njih ne loči, ker ima enako število protonov in elektronov. Je le izotop z dvema nevtronoma več.« -/
theorem dva_nevtrona_vec (a b : Delec) (h1 : a.p = 6) (h2 : a.masno = 14) (h3 : b.p = 6) (h4 : b.masno = 12)
    (ha : a.naboj = 0) (hb : b.naboj = 0) : a.p = b.p ∧ a.e = b.e ∧ a.n = b.n + 2 ∧ Izotopa a b := by
  simp only [Izotopa, Delec.naboj, Delec.masno] at *; omega

example := dva_nevtrona_vec ⟨6, 8, 6⟩ ⟨6, 6, 6⟩ rfl rfl rfl rfl rfl rfl

/-- Helij-4: 2 protona in 2 nevtrona dasta masno število 4, vrstno število je 2.
trditev: KEM-OS-8/zgradba-atoma#helij
besedilo: »Preštej vse krogce v jedru: $2 + 2 = 4$, to je masno število. Krogce s plusom preštej posebej: $2$ je vrstno število.« -/
theorem helij (d : Delec) (hp : d.p = 2) (hn : d.n = 2) : 2 + 2 = 4 ∧ d.masno = 4 ∧ d.p = 2 := by
  refine ⟨rfl, ?_⟩; simp only [Delec.masno]; omega

example := helij ⟨2, 2, 2⟩ rfl rfl

/-- Klor: če je povprečje mas izotopov 35 in 37 enako 35,5, je lažjega 75 % (prevladuje), težjega 25 % (prisoten je).
trditev: KEM-OS-8/zgradba-atoma#klor-povprecje
besedilo: »Pri kloru je približno $35{,}5$: v naravi prevladuje $^{35}\mathrm{Cl}$, prisoten pa je tudi $^{37}\mathrm{Cl}$.« -/
theorem klor_povprecje (x y : ℝ) (h : x + y = 1) : x * 35 + y * 37 = 35.5 ↔ x = 0.75 ∧ y = 0.25 := by
  constructor
  · intro h1; constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; norm_num

example := klor_povprecje 0.75 0.25 (by norm_num)

/-- Natrijev ion: atom z 11 protoni ima 11 elektronov, po izgubi enega 10; naboj je +1, število protonov ostane 11.
trditev: KEM-OS-8/zgradba-atoma#natrijev-ion
besedilo: »**Naboj iona.** Atom natrija ($Z = 11$) ima $11$ elektronov. Če izgubi enega, ima $10$ elektronov in $11$ protonov, torej naboj $+1$. Zapišemo ga kot $\mathrm{Na^+}$. Ostane natrij, ker se število protonov ni spremenilo.« -/
theorem natrijev_ion (a i : Delec) (hZ : a.p = 11) (h : a.naboj = 0) (hp : i.p = a.p) (he : i.e + 1 = a.e) :
    a.e = 11 ∧ i.e = 10 ∧ i.p = 11 ∧ i.naboj = 1 := by
  simp only [Delec.naboj] at *; omega

example := natrijev_ion ⟨11, 12, 11⟩ ⟨11, 12, 10⟩ rfl rfl rfl rfl

/-- Kviz 1: jedro iz protonov in nevtronov ima naboj Z, ovojnica iz elektronov negativnega; nevtroni k naboju ne prispevajo.
trditev: KEM-OS-8/zgradba-atoma#kviz1
besedilo: »protoni ($+1$) in nevtroni (brez naboja), v ovojnici elektroni ($-1$).« -/
theorem kviz1 : (Delec.mk 1 0 0).naboj = 1 ∧ (Delec.mk 0 1 0).naboj = 0 ∧ (Delec.mk 0 0 1).naboj = -1 ∧
    ∀ p n e : ℕ, (Delec.mk p n 0).naboj = p ∧ (Delec.mk 0 0 e).naboj = -e :=
  ⟨by decide, by decide, by decide, fun p n e => ⟨by simp [Delec.naboj], by simp [Delec.naboj]⟩⟩

/-- Kviz 2, napačni odgovor: 8 od 24 delcev je tretjina (po številu, ne po masi).
trditev: KEM-OS-8/zgradba-atoma#kviz2-tretjina
besedilo: »Tako dobiš, če šteješ delce ($8$ od $24$). Elektron pa je približno $1836$-krat lažji od protona.« -/
theorem kviz2_tretjina (d : Delec) (h : d = ⟨8, 8, 8⟩) (mp me : ℝ) (he : mp = 1836 * me) :
    d.p + d.n + d.e = 24 ∧ (d.e / (d.p + d.n + d.e) : ℝ) = 1 / 3 ∧ me = mp / 1836 := by
  subst h; norm_num [he]

example := kviz2_tretjina _ rfl 1836 1 (by norm_num)

/-- Kviz 2: osem elektronov tehta približno 0,004 protona, to je okoli 0,03 % mase atoma (manj kot tisočinka).
trditev: KEM-OS-8/zgradba-atoma#kviz2
besedilo: »Osem elektronov tehta skupaj približno toliko kot $\frac{8}{1836} \approx 0{,}004$ protona, jedro pa toliko kot $16$ nukleonov. Delež je okoli $0{,}03\,\%$, zato elektronov ne štejemo v masno število.« -/
theorem kviz2 : |(8 / 1836 : ℝ) - 0.004| < 0.0005 ∧ |(8 / 1836 : ℝ) / (16 + 8 / 1836) * 100 - 0.03| < 0.005 ∧
    (8 / 1836 : ℝ) / (16 + 8 / 1836) < 1 / 1000 := by
  refine ⟨?_, ?_, by norm_num⟩ <;> rw [abs_lt] <;> constructor <;> norm_num

/-- Kviz 3: ogljik-12 in ogljik-14 imata različni masni števili in enako vrstno.
trditev: KEM-OS-8/zgradba-atoma#kviz3-masno
besedilo: »Masni števili sta različni, $12$ in $14$. Enako je spodnje število.« -/
theorem kviz3_masno (a b : Delec) (h1 : a = ⟨6, 6, 6⟩) (h2 : b = ⟨6, 8, 6⟩) :
    a.masno = 12 ∧ b.masno = 14 ∧ a.masno ≠ b.masno ∧ a.p = b.p := by
  subst h1 h2; decide

example := kviz3_masno _ _ rfl rfl

/-- Kviz 3: ogljik-12 ima 6 nevtronov, ogljik-14 pa 8.
trditev: KEM-OS-8/zgradba-atoma#kviz3-nevtroni
besedilo: »Prvi ima $12 - 6 = 6$ nevtronov, drugi $14 - 6 = 8$. Prav po nevtronih se razlikujeta.« -/
theorem kviz3_nevtroni (a b : Delec) (h1 : a.p = 6) (h2 : a.masno = 12) (h3 : b.p = 6) (h4 : b.masno = 14) :
    a.n = 12 - 6 ∧ a.n = 6 ∧ b.n = 14 - 6 ∧ b.n = 8 ∧ a.n ≠ b.n := by
  simp only [Delec.masno] at *; omega

example := kviz3_nevtroni ⟨6, 6, 6⟩ ⟨6, 8, 6⟩ rfl rfl rfl rfl

/-- Kviz 3: nevtralna atoma s 6 protoni imata oba 6 elektronov, ne glede na maso.
trditev: KEM-OS-8/zgradba-atoma#kviz3-elektroni
besedilo: »Oba imata $6$ elektronov, saj je atom nevtralen.« -/
theorem kviz3_elektroni (a b : Delec) (h1 : a.p = 6) (h2 : b.p = 6) (ha : a.naboj = 0) (hb : b.naboj = 0) :
    a.e = 6 ∧ b.e = 6 := by
  simp only [Delec.naboj] at *; omega

example := kviz3_elektroni ⟨6, 6, 6⟩ ⟨6, 8, 6⟩ rfl rfl rfl rfl

/-- Kviz 3: atoma z Z = 6 in masnima številoma 12 in 14 sta izotopa.
trditev: KEM-OS-8/zgradba-atoma#kviz3
besedilo: »Element določa število protonov (vrstno število $Z = 6$). Atoma sta izotopa ogljika.« -/
theorem kviz3 (a b : Delec) (h1 : a.p = 6) (h2 : a.masno = 12) (h3 : b.p = 6) (h4 : b.masno = 14) : Izotopa a b := by
  simp only [Izotopa, Delec.masno] at *; omega

example := kviz3 ⟨6, 6, 6⟩ ⟨6, 8, 6⟩ rfl rfl rfl rfl

/-- Kviz 4: iz A = 39 in N = 20 sledi Z = 19.
trditev: KEM-OS-8/zgradba-atoma#kviz4
besedilo: »Protonov je $Z = A - N = 39 - 20 = 19$« -/
theorem kviz4 (d : Delec) (hA : d.masno = 39) (hN : d.n = 20) :
    d.p = d.masno - d.n ∧ d.p = 39 - 20 ∧ d.p = 19 ∧ d.p ≠ d.n ∧ d.p ≠ d.masno := by
  simp only [Delec.masno] at *; omega

example := kviz4 ⟨19, 20, 19⟩ rfl rfl

/-- Kviz 5: telo, ki je dobilo `k` elektronov drugega (prej sta bila oba nevtralna), je negativno, drugo pa enako močno pozitivno.
trditev: KEM-OS-8/zgradba-atoma#kviz5
besedilo: »Balon ima več elektronov kot protonov, zato je negativen; lasem elektronov manjka, zato so pozitivni.« -/
theorem kviz5 (balon lasje : Delec) (h1 : balon.naboj = 0) (h2 : lasje.naboj = 0) (k : ℕ) (hk : 0 < k) (hl : k ≤ lasje.e) :
    balon.p < balon.e + k ∧ (Delec.mk balon.p balon.n (balon.e + k)).naboj = -k ∧ lasje.e - k < lasje.p ∧
      (Delec.mk lasje.p lasje.n (lasje.e - k)).naboj = k := by
  simp only [Delec.naboj] at *; push_cast [hl]; omega

example := kviz5 ⟨100, 100, 100⟩ ⟨100, 100, 100⟩ rfl rfl 3 (by norm_num) (by norm_num)

end Evklid.Lekcije.KEM_OS_8.ZgradbaAtoma
