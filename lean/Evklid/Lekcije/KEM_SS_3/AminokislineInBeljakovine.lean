/-
vir: content/lessons/KEM-SS-3/aminokisline-in-beljakovine.md
sha256: 84d4c9e4b1cdf527fab4e4a10e0ee03c942e90feabd45e53a218d720d2b2273b
Model: aminokislina je opisana s stransko skupino R (atomi C, H, N, O), vsa molekula je C₂H₄NO₂ + R. Peptid je seznam aminokislin od N- proti C-koncu; njegova formula je vsota ostankov
(aminokislina brez vode) in ene vode. Naboj aminokisline: `Q` je skupni povprečni naboj pri danem pH; predpostavka je, da z naraščajočim pH strogo pada (baza odvzema protone) in da je pri pI
enak 0. Za nevtralno aminokislino je to izpeljano iz obeh ravnotežij: [kation] = z·h/K₁, [anion] = z·K₂/h (z je koncentracija dipolarnega iona). Pozitivni delci potujejo h katodi, negativni k
anodi. Fischerjeva formula: štiri mesta (zgoraj, spodaj, levo, desno); molekuli sta isti, če se prekrijeta z zasukom (sodo permutacijo mest). R_f = razdalja lise / razdalja fronte, obe od
startne črte. »=« 5,97; 0,72; 0,60; 0,256; 0,35 je natančno, 0,26; 2,86; 0,42 so zaokrožene na zadnje mesto (z mejo pol enote).
Ni v Leanu: katere aminokisline so esencialne, kisle, aromatske (podatki), vrednosti pI, barvne reakcije, sestava napitka (sklep iz primerjave lis je dokazan le kot ujemanje R_f), zakaj živa bitja
uporabljajo L-obliko, zvijanje verige, konjugirane beljakovine, optična sučnost, postopek kromatografije, analogije, simulacije, risbe in vprašanja.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_SS_3.AminokislineInBeljakovine

/-! ## Model -/

/-- Aminokisline, ki jih lekcija opiše s stransko skupino. -/
inductive Ak | Gly | Ala | Ser | Phe | Asp | Lys | Val
  deriving DecidableEq, Repr

/-- Število atomov (C, H, N, O). -/
@[ext] structure Fo where
  /-- ogljik -/
  c : ℕ
  /-- vodik -/
  h : ℕ
  /-- dušik -/
  n : ℕ
  /-- kisik -/
  o : ℕ
  deriving DecidableEq

/-- Vsota formul. -/
def Fo.plus (a b : Fo) : Fo := ⟨a.c + b.c, a.h + b.h, a.n + b.n, a.o + b.o⟩

/-- Stranske skupine: H, CH₃, CH₂OH, CH₂C₆H₅, CH₂COOH, (CH₂)₄NH₂, CH(CH₃)₂. -/
def R : Ak → Fo
  | .Gly => ⟨0, 1, 0, 0⟩ | .Ala => ⟨1, 3, 0, 0⟩ | .Ser => ⟨1, 3, 0, 1⟩ | .Phe => ⟨7, 7, 0, 0⟩
  | .Asp => ⟨2, 3, 0, 2⟩ | .Lys => ⟨4, 10, 1, 0⟩ | .Val => ⟨3, 7, 0, 0⟩

/-- Voda. -/
def voda : Fo := ⟨0, 2, 0, 1⟩

/-- k molekul vode. -/
def vode (k : ℕ) : Fo := ⟨0, 2 * k, 0, k⟩

/-- Prosta aminokislina H₂N–CHR–COOH. -/
def prosta (a : Ak) : Fo := (Fo.mk 2 4 1 2).plus (R a)

/-- Ostanek –NH–CHR–CO– v verigi. -/
def ostanek (a : Ak) : Fo := (Fo.mk 2 2 1 1).plus (R a)

/-- Vsota formul v seznamu. -/
def vsota (s : List Fo) : Fo := s.foldr Fo.plus ⟨0, 0, 0, 0⟩

/-- Formula peptida: ostanki, H na N-koncu in OH na C-koncu. -/
def peptid (l : List Ak) : Fo := (vsota (l.map ostanek)).plus voda

/-- Število peptidnih vezi: med vsakima sosednjima aminokislinama ena. -/
def vezi (l : List Ak) : ℕ := (l.zip l.tail).length

/-- pomozno -/
theorem vezi_dolzina (l : List Ak) : vezi l = l.length - 1 := by simp [vezi]

/-- Popolna hidroliza: peptid iz n aminokislin in n − 1 molekul vode dajo proste aminokisline.
pomozno -/
theorem hidroliza (l : List Ak) (hl : l ≠ []) : (peptid l).plus (vode (vezi l)) = vsota (l.map prosta) := by
  have k : ∀ m : List Ak, (vsota (m.map ostanek)).plus (vode m.length) = vsota (m.map prosta) := by
    intro m
    induction m with
    | nil => rfl
    | cons a m ih =>
      have h1 := congrArg Fo.c ih; have h2 := congrArg Fo.h ih; have h3 := congrArg Fo.n ih; have h4 := congrArg Fo.o ih
      simp [vsota, Fo.plus, vode] at h1 h2 h3 h4
      ext <;> simp [vsota, Fo.plus, vode, prosta, ostanek] <;> omega
  have h := k l
  have hp : 0 < l.length := List.length_pos_iff.2 hl
  rw [vezi_dolzina, ← h]
  ext <;> simp [peptid, Fo.plus, vode, voda] <;> omega

/-- Zrcalna slika tetraedričnega središča: zamenjani sta dve skupini. -/
def zrcalna {α : Type} (f : Fin 4 → α) : Fin 4 → α := f ∘ Equiv.swap 0 1

/-- Razporeditvi štirih skupin okoli ogljika sta isti molekuli, če se prekrijeta z zasukom (sodo permutacijo mest). -/
def Prekrivni {α : Type} (f g : Fin 4 → α) : Prop := ∃ s : Equiv.Perm (Fin 4), Equiv.Perm.sign s = 1 ∧ g = f ∘ s

/-- Središče je kiralno, če se s svojo zrcalno sliko ne prekriva. -/
def Kiralen {α : Type} (f : Fin 4 → α) : Prop := ¬ Prekrivni f (zrcalna f)

/-- Središče je kiralno natanko tedaj, ko so vse štiri skupine različne.
pomozno -/
theorem kiralen_iff {α : Type} (f : Fin 4 → α) : Kiralen f ↔ Function.Injective f := by
  constructor
  · intro h i j hij
    by_contra hne
    apply h
    refine ⟨Equiv.swap i j * Equiv.swap 0 1, ?_, ?_⟩
    · rw [Equiv.Perm.sign_mul, Equiv.Perm.sign_swap hne, Equiv.Perm.sign_swap (by decide)]; rfl
    · funext k
      have q : ∀ m, f (Equiv.swap i j m) = f m := by
        intro m
        rcases eq_or_ne m i with rfl | hi
        · rw [Equiv.swap_apply_left, hij]
        · rcases eq_or_ne m j with rfl | hj
          · rw [Equiv.swap_apply_right, hij]
          · rw [Equiv.swap_apply_of_ne_of_ne hi hj]
      simp [zrcalna, q]
  · rintro hf ⟨s, hs, e⟩
    have k : Equiv.swap (0 : Fin 4) 1 = s := by
      ext m
      exact congrArg _ (hf (congrFun e m))
    rw [← k, Equiv.Perm.sign_swap (by decide)] at hs
    exact absurd hs (by decide)

/-! ## Razlaga -/

/-- Stranska skupina levcina –CH₂–CH(CH₃)–CH₃ kot zaporedje skupin (C, H) od ogljika α naprej. -/
def levR : List (ℕ × ℕ) := [(1, 2), (1, 1), (1, 3), (1, 3)]

/-- Stranska skupina izolevcina –CH(CH₃)–CH₂–CH₃ kot zaporedje skupin (C, H) od ogljika α naprej. -/
def ileR : List (ℕ × ℕ) := [(1, 1), (1, 3), (1, 2), (1, 3)]

/-- Levcin in izolevcin: obe verigi sta C₄H₉ iz istih skupin (CH₂, CH in dva CH₃), le drugače povezanih: na ogljik α je pri levcinu vezana CH₂, pri izolevcinu CH.
trditev: KEM-SS-3/aminokisline-in-beljakovine#levcin
besedilo: »izomera z $\mathrm{R} = \mathrm{{-}C_4H_9}$.« -/
theorem levcin : ((levR.map Prod.fst).sum, (levR.map Prod.snd).sum) = (4, 9) ∧ ((ileR.map Prod.fst).sum, (ileR.map Prod.snd).sum) = (4, 9) ∧
    levR.Perm ileR ∧ levR.head? = some (1, 2) ∧ ileR.head? = some (1, 1) := by decide

/-- Skupine na ogljiku α (R je stranska skupina, različna od H). -/
inductive Sk | COOH | NH2 | H | R
  deriving DecidableEq

/-- L-oblika v Fischerjevi formuli: zgoraj COOH, spodaj R, levo NH₂, desno H. -/
def L : Fin 4 → Sk := ![.COOH, .R, .NH2, .H]

/-- D-oblika: NH₂ desno, H levo. -/
def D : Fin 4 → Sk := ![.COOH, .R, .H, .NH2]

/-- Aminokislina z R ≠ H je kiralna, glicin (dva H) ni; D in L sta različni molekuli.
trditev: KEM-SS-3/aminokisline-in-beljakovine#kiralne
besedilo: »Razen glicina, ki ima na ogljiku α dva vodika, so vse aminokisline kiralne« -/
theorem kiralne : Kiralen L ∧ ¬ Kiralen (![.COOH, .H, .NH2, .H] : Fin 4 → Sk) ∧ ¬ Prekrivni L D := by
  refine ⟨by rw [kiralen_iff]; decide, by rw [kiralen_iff]; decide, ?_⟩
  unfold Prekrivni; decide

/-- Zasuk za 180° zamenja zgoraj–spodaj in levo–desno: molekula ostane ista (L), NH₂ pa je desno; ko je COOH spet zgoraj, je NH₂ levo.
trditev: KEM-SS-3/aminokisline-in-beljakovine#zasuk
besedilo: »Zasuk v ravnini papirja molekule ne spremeni: vodoravni vezi še vedno kažeta proti tebi. Zdaj je spodaj $\mathrm{{-}COOH}$, pravilo »levo L, desno D« pa velja le, ko je $\mathrm{{-}COOH}$ zgoraj. Ko formulo zasučeš nazaj, je $\mathrm{{-}NH_2}$ spet levo.« -/
theorem zasuk : Prekrivni L (![L 1, L 0, L 3, L 2]) ∧ (![L 1, L 0, L 3, L 2] : Fin 4 → Sk) 3 = .NH2 ∧ ¬ Prekrivni D (![L 1, L 0, L 3, L 2]) := by
  refine ⟨?_, rfl, ?_⟩ <;> unfold Prekrivni <;> decide

/-- Smer v električnem polju glede na pI, če skupni naboj Q z naraščajočim pH strogo pada in je pri pI nič.
pomozno -/
theorem smer (Q : ℝ → ℝ) (hQ : StrictAnti Q) (pI : ℝ) (h0 : Q pI = 0) (x : ℝ) : (0 < Q x ↔ x < pI) ∧ (Q x = 0 ↔ x = pI) ∧ (Q x < 0 ↔ pI < x) := by
  refine ⟨?_, ?_, ?_⟩
  · rw [← h0]; exact hQ.lt_iff_gt
  · rw [← h0]; exact hQ.injective.eq_iff
  · rw [← h0]; exact hQ.lt_iff_gt

/-- Zgledna krivulja naboja: strogo padajoča premica z ničlo pri p. -/
def premica (p x : ℝ) : ℝ := p - x

/-- pomozno -/
theorem premica_pada (p : ℝ) : StrictAnti (premica p) := fun a b h => by unfold premica; linarith

/-- pomozno -/
theorem premica_nic (p : ℝ) : premica p p = 0 := sub_self p

/-- Pod pI je naboj pozitiven, pri pI nič, nad pI negativen.
trditev: KEM-SS-3/aminokisline-in-beljakovine#izoelektricna
besedilo: »Pri $\mathrm{pH} < \mathrm{pI}$ je pozitivna in potuje h **katodi** (negativni elektrodi). Pri $\mathrm{pH} > \mathrm{pI}$ je negativna« -/
theorem izoelektricna (Q : ℝ → ℝ) (hQ : StrictAnti Q) (pI : ℝ) (h0 : Q pI = 0) (x : ℝ) : (x < pI → 0 < Q x) ∧ (pI < x → Q x < 0) :=
  ⟨(smer Q hQ pI h0 x).1.2, (smer Q hQ pI h0 x).2.2.2⟩

example := (izoelektricna (premica 6) (premica_pada 6) 6 (premica_nic 6) 2).1 (by norm_num)

/-- Asparaginska kislina pri pH 6: +1 in dvakrat −1 dajo −1; če ena skupina COO⁻ sprejme proton, je vsota 0.
trditev: KEM-SS-3/aminokisline-in-beljakovine#asp-naboj
besedilo: »dva negativna naboja in le en pozitiven, skupaj $-1$. Da bo skupni naboj nič, mora ena skupina $\mathrm{{-}COO^-}$ spet sprejeti proton« -/
theorem asp_naboj : (1 : ℤ) + 2 * (-1) = -1 ∧ ∀ k : ℤ, 1 + (2 - k) * (-1) = 0 ↔ k = 1 := by
  refine ⟨by norm_num, fun k => by omega⟩

/-- Gly-Ala in Ala-Gly: ista formula, drugo zaporedje; vsaka hidrolizirana vez porabi eno vodo.
trditev: KEM-SS-3/aminokisline-in-beljakovine#peptid-smer
besedilo: »zato sta Gly-Ala in Ala-Gly različni spojini. **Hidroliza** (kislina ali encimi, na primer pepsin) pretrga peptidne vezi; vsaka porabi eno molekulo vode« -/
theorem peptid_smer : [Ak.Gly, .Ala] ≠ [.Ala, .Gly] ∧ peptid [.Gly, .Ala] = peptid [.Ala, .Gly] ∧
    ∀ l : List Ak, l ≠ [] → (peptid l).plus (vode (vezi l)) = vsota (l.map prosta) := ⟨by decide, by decide, hidroliza⟩

example := peptid_smer.2.2 [.Gly, .Ala] (by decide)

/-- Glicin in alanin: iz COOH in NH₂ nastaneta dipeptid in voda.
trditev: KEM-SS-3/aminokisline-in-beljakovine#peptidna-vez
besedilo: »Skupina $\mathrm{{-}COOH}$ prve aminokisline reagira z $\mathrm{{-}NH_2}$ druge. Odcepi se voda: $\mathrm{{-}OH}$ iz karboksilne skupine in $\mathrm{H}$ iz amino skupine« -/
theorem peptidna_vez (a b : Ak) : (peptid [a, b]).plus voda = (prosta a).plus (prosta b) ∧ voda = (Fo.mk 0 1 0 1).plus ⟨0, 1, 0, 0⟩ := by
  refine ⟨?_, rfl⟩
  cases a <;> cases b <;> rfl

/-- R_f = l_a/l_t je med 0 in 1, ker lisa ne prehiti fronte.
trditev: KEM-SS-3/aminokisline-in-beljakovine#rf-meje
besedilo: »$R_\mathrm{f}$ je med $0$ in $1$.« -/
theorem rf_meje (la lt : ℝ) (h0 : 0 ≤ la) (h1 : la ≤ lt) (ht : 0 < lt) : 0 ≤ la / lt ∧ la / lt ≤ 1 := ⟨by positivity, by rw [div_le_one ht]; exact h1⟩

example := rf_meje 1 2 (by norm_num) (by norm_num) (by norm_num)

/-- R_f = l_a/l_t: enaka definicijska zveza kot l_a = R_f · l_t (neodvisna od enote dolžine k).
trditev: KEM-SS-3/aminokisline-in-beljakovine#rf
besedilo: »$$R_\mathrm{f} = \frac{l_\mathrm{a}}{l_\mathrm{t}}$$« -/
theorem rf (Rf la lt k : ℝ) (ht : lt ≠ 0) (hk : k ≠ 0) : (Rf = la / lt ↔ la = Rf * lt) ∧ (k * la) / (k * lt) = la / lt :=
  ⟨by rw [eq_div_iff ht, eq_comm], by field_simp⟩

example := rf 1 1 1 1 one_ne_zero one_ne_zero

/-! ## Primer 1 -/

/-- Prva lisa.
trditev: KEM-SS-3/aminokisline-in-beljakovine#p1-prva
besedilo: »$$R_\mathrm{f} = \frac{9{,}0\,\mathrm{cm}}{12{,}5\,\mathrm{cm}} = 0{,}72$$« -/
theorem p1_prva (Rf : ℚ) (h : Rf * 12.5 = 9.0) : Rf = 9.0 / 12.5 ∧ (9.0 / 12.5 : ℚ) = 0.72 := ⟨by rw [eq_div_iff (by norm_num)]; exact h, by norm_num⟩

example := p1_prva 0.72 (by norm_num)

/-- Druga lisa.
trditev: KEM-SS-3/aminokisline-in-beljakovine#p1-druga
besedilo: »$$R_\mathrm{f} = \frac{7{,}5\,\mathrm{cm}}{12{,}5\,\mathrm{cm}} = 0{,}60$$« -/
theorem p1_druga (Rf : ℚ) (h : Rf * 12.5 = 7.5) : Rf = 7.5 / 12.5 ∧ (7.5 / 12.5 : ℚ) = 0.60 := ⟨by rw [eq_div_iff (by norm_num)]; exact h, by norm_num⟩

example := p1_druga 0.60 (by norm_num)

/-- Enaka razdalja na istem papirju da enak R_f.
trditev: KEM-SS-3/aminokisline-in-beljakovine#p1-standarda
besedilo: »Standarda Leu in Val sta na enakih razdaljah kot lisi, zato ima Leu $0{,}72$ in Val $0{,}60$« -/
theorem p1_standarda (l lt : ℚ) (e : l = 9.0) (e' : lt = 12.5) (l2 : ℚ) (e2 : l2 = 7.5) : l / lt = 0.72 ∧ l2 / lt = 0.60 := by
  subst e; subst e'; subst e2; norm_num

example := p1_standarda 9 12.5 (by norm_num) rfl 7.5 rfl

/-- Glicin.
trditev: KEM-SS-3/aminokisline-in-beljakovine#p1-glicin
besedilo: »$$R_\mathrm{f} = \frac{3{,}2\,\mathrm{cm}}{12{,}5\,\mathrm{cm}} = 0{,}256 \approx 0{,}26$$« -/
theorem p1_glicin : (3.2 / 12.5 : ℚ) = 0.256 ∧ |(0.256 : ℚ) - 0.26| < 0.005 := by
  refine ⟨by norm_num, by rw [abs_lt]; norm_num⟩

/-- Lisi (9,0 in 7,5) se ujemata s standardoma Leu in Val, nobena pa z glicinom (3,2).
trditev: KEM-SS-3/aminokisline-in-beljakovine#p1-ujemanje
besedilo: »Prva lisa se ujema z levcinom, druga z valinom; glicina v napitku ni.« -/
theorem p1_ujemanje (r : ℚ) (h : r = 9.0 / 12.5 ∨ r = 7.5 / 12.5) : (r = 0.72 ∨ r = 0.60) ∧ r ≠ 3.2 / 12.5 := by
  rcases h with rfl | rfl <;> norm_num

example := p1_ujemanje _ (Or.inl rfl)

/-- R_f obeh lis.
trditev: KEM-SS-3/aminokisline-in-beljakovine#p1-odgovor
besedilo: »lisi imata $R_\mathrm{f} = 0{,}72$ in $0{,}60$« -/
theorem p1_odgovor : (9.0 / 12.5 : ℚ) = 0.72 ∧ (7.5 / 12.5 : ℚ) = 0.60 := by norm_num

/-! ## Primer 2 -/

/-- Rez peptidne vezi doda ogljiku OH in dušiku H (skupaj voda); vezi je ena manj kot aminokislin.
trditev: KEM-SS-3/aminokisline-in-beljakovine#p2-pravilo
besedilo: »Peptid razrežeš med $\mathrm{C{=}O}$ in $\mathrm{N}$ vsake peptidne vezi $\mathrm{{-}CO{-}NH{-}}$; ogljik dobi $\mathrm{{-}OH}$, dušik $\mathrm{H}$. Število vezi je število aminokislin $- 1$.« -/
theorem p2_pravilo (a : Ak) (l : List Ak) : (Fo.mk 0 1 0 1).plus ⟨0, 1, 0, 0⟩ = voda ∧ (ostanek a).plus voda = prosta a ∧ vezi (a :: l) = (a :: l).length - 1 ∧
    (peptid (a :: l)).plus (vode (vezi (a :: l))) = vsota ((a :: l).map prosta) :=
  ⟨rfl, by cases a <;> rfl, vezi_dolzina _, hidroliza _ (by simp)⟩

/-- Dve vezi pomenita tri aminokisline.
trditev: KEM-SS-3/aminokisline-in-beljakovine#p2-vezi
besedilo: »V verigi sta dve skupini $\mathrm{{-}CO{-}NH{-}}$, torej dve peptidni vezi in tri aminokisline.« -/
theorem p2_vezi (l : List Ak) (h : vezi l = 2) : l.length = 3 := by rw [vezi_dolzina] at h; omega

example := p2_vezi [.Ser, .Ala, .Phe] rfl

/-- Stranska skupina določa aminokislino med tistimi iz lekcije: CH₂OH serin, CH₃ alanin, CH₂C₆H₅ fenilalanin.
trditev: KEM-SS-3/aminokisline-in-beljakovine#p2-skupine
besedilo: »Prvi kos ima $\mathrm{R} = \mathrm{{-}CH_2OH}$: serin. Drugi $\mathrm{{-}CH_3}$: alanin. Tretji $\mathrm{{-}CH_2C_6H_5}$: fenilalanin.« -/
theorem p2_skupine (a : Ak) : (R a = ⟨1, 3, 0, 1⟩ ↔ a = .Ser) ∧ (R a = ⟨1, 3, 0, 0⟩ ↔ a = .Ala) ∧ (R a = ⟨1 + 6, 2 + 5, 0, 0⟩ ↔ a = .Phe) := by cases a <;> decide

/-- Za tripeptid sta potrebni natanko dve molekuli vode.
trditev: KEM-SS-3/aminokisline-in-beljakovine#p2-voda
besedilo: »Vsaka hidrolizirana vez porabi eno molekulo vode, torej $3 - 1 = 2$ molekuli.« -/
theorem p2_voda (a b c : Ak) (k : ℕ) : 3 - 1 = 2 ∧ ((peptid [a, b, c]).plus (vode k) = vsota ([a, b, c].map prosta) ↔ k = 3 - 1) := by
  refine ⟨rfl, ⟨fun h => ?_, ?_⟩⟩
  · have h1 := congrArg Fo.o h
    have h2 := congrArg Fo.o (hidroliza [a, b, c] (by simp))
    simp [Fo.plus, vode, vezi] at h1 h2
    omega
  · rintro rfl; exact hidroliza [a, b, c] (by simp)

/-- Ser-Ala-Phe: dve vezi, dve molekuli vode.
trditev: KEM-SS-3/aminokisline-in-beljakovine#p2-odgovor
besedilo: »Ser-Ala-Phe; hidroliza porabi dve molekuli vode« -/
theorem p2_odgovor : vezi [.Ser, .Ala, .Phe] = 2 ∧ (peptid [.Ser, .Ala, .Phe]).plus (vode 2) = vsota [prosta .Ser, prosta .Ala, prosta .Phe] := by decide

/-! ## Primer 3 -/

/-- Pravilo o smeri: kation, dipolarni ion, anion.
trditev: KEM-SS-3/aminokisline-in-beljakovine#p3-pravilo
besedilo: »$\mathrm{pH} < \mathrm{pI}$: kation, potuje h katodi ($-$). $\mathrm{pH} = \mathrm{pI}$: miruje. $\mathrm{pH} > \mathrm{pI}$: anion, potuje k anodi ($+$).« -/
theorem p3_pravilo (Q : ℝ → ℝ) (hQ : StrictAnti Q) (pI : ℝ) (h0 : Q pI = 0) (x : ℝ) : (x < pI ↔ 0 < Q x) ∧ (x = pI ↔ Q x = 0) ∧ (pI < x ↔ Q x < 0) :=
  let s := smer Q hQ pI h0 x
  ⟨s.1.symm, s.2.1.symm, s.2.2.symm⟩

example := p3_pravilo (premica 6) (premica_pada 6) 6 (premica_nic 6) 6

/-- Asp pri pH 6,0 je negativna.
trditev: KEM-SS-3/aminokisline-in-beljakovine#p3-asp
besedilo: »Asparaginska kislina: $\mathrm{pH} = 6{,}0 > 2{,}8$, zato je negativna in potuje k anodi.« -/
theorem p3_asp (Q : ℝ → ℝ) (hQ : StrictAnti Q) (h0 : Q 2.8 = 0) : (2.8 : ℝ) < 6.0 ∧ Q 6.0 < 0 := ⟨by norm_num, (smer Q hQ _ h0 _).2.2.2 (by norm_num)⟩

example := p3_asp (premica 2.8) (premica_pada 2.8) (premica_nic 2.8)

/-- Glicin pri pH = pI ima naboj 0.
trditev: KEM-SS-3/aminokisline-in-beljakovine#p3-gly
besedilo: »Glicin: $\mathrm{pH} = \mathrm{pI} = 6{,}0$, zato je dipolarni ion in ostane na startu.« -/
theorem p3_gly (Q : ℝ → ℝ) (hQ : StrictAnti Q) (pI : ℝ) (h0 : Q pI = 0) (h : pI = 6.0) : Q 6.0 = 0 ∧ ∀ x, Q x = 0 → x = 6.0 :=
  ⟨by rw [← h]; exact h0, fun x k => by rw [← h]; exact (smer Q hQ pI h0 x).2.1.1 k⟩

example := p3_gly (premica 6.0) (premica_pada 6.0) 6.0 (premica_nic 6.0) rfl

/-- Lizin pri pH 6,0 je pozitiven.
trditev: KEM-SS-3/aminokisline-in-beljakovine#p3-lys
besedilo: »Lizin: $\mathrm{pH} = 6{,}0 < 9{,}7$, zato je pozitiven in potuje h katodi.« -/
theorem p3_lys (Q : ℝ → ℝ) (hQ : StrictAnti Q) (h0 : Q 9.7 = 0) : (6.0 : ℝ) < 9.7 ∧ 0 < Q 6.0 := ⟨by norm_num, (smer Q hQ _ h0 _).1.2 (by norm_num)⟩

example := p3_lys (premica 9.7) (premica_pada 9.7) (premica_nic 9.7)

/-- Lizin miruje natanko pri pH 9,7; glicin je tam negativen.
trditev: KEM-SS-3/aminokisline-in-beljakovine#p3-lys-pi
besedilo: »Lizin miruje pri $\mathrm{pH} = \mathrm{pI} = 9{,}7$. Takrat je za glicin $\mathrm{pH} > 6{,}0$: glicin je negativen in potuje k anodi.« -/
theorem p3_lys_pi (Q G : ℝ → ℝ) (hQ : StrictAnti Q) (h0 : Q 9.7 = 0) (hG : StrictAnti G) (g0 : G 6.0 = 0) : (∀ x, Q x = 0 ↔ x = 9.7) ∧ (6.0 : ℝ) < 9.7 ∧ G 9.7 < 0 :=
  ⟨fun x => (smer Q hQ _ h0 x).2.1, by norm_num, (smer G hG _ g0 _).2.2.2 (by norm_num)⟩

example := p3_lys_pi (premica 9.7) (premica 6.0) (premica_pada 9.7) (premica_nic 9.7) (premica_pada 6.0) (premica_nic 6.0)

/-- Vsi odgovori skupaj.
trditev: KEM-SS-3/aminokisline-in-beljakovine#p3-odgovor
besedilo: »pri pH $6{,}0$ gre Asp k anodi, Lys h katodi, Gly ostane; pri pH $9{,}7$ lizin miruje, glicin gre k anodi.« -/
theorem p3_odgovor (A Q G : ℝ → ℝ) (hA : StrictAnti A) (a0 : A 2.8 = 0) (hQ : StrictAnti Q) (h0 : Q 9.7 = 0) (hG : StrictAnti G) (g0 : G 6.0 = 0) :
    (A 6.0 < 0 ∧ 0 < Q 6.0 ∧ G 6.0 = 0) ∧ Q 9.7 = 0 ∧ G 9.7 < 0 := ⟨⟨(p3_asp A hA a0).2, (p3_lys Q hQ h0).2, g0⟩, h0, (p3_lys_pi Q G hQ h0 hG g0).2.2⟩

example := p3_odgovor (premica 2.8) (premica 9.7) (premica 6.0) (premica_pada 2.8) (premica_nic 2.8) (premica_pada 9.7) (premica_nic 9.7) (premica_pada 6.0) (premica_nic 6.0)

/-! ## Pogoste napake -/

/-- Pri pI sta naboja nasprotna, njun seštevek je nič.
trditev: KEM-SS-3/aminokisline-in-beljakovine#napaka-pi
besedilo: »Ima dva nasprotna; nič je le njun seštevek.« -/
theorem napaka_pi : (1 : ℤ) + (-1) = 0 ∧ (1 : ℤ) ≠ 0 := by decide

/-- Merjenje od roba (startna črta je za d > 0 nad njim) da prevelik R_f.
trditev: KEM-SS-3/aminokisline-in-beljakovine#napaka-rob
besedilo: »Obe razdalji merimo od startne črte, sicer je $R_\mathrm{f}$ prevelik.« -/
theorem napaka_rob (la lt d : ℝ) (h0 : 0 ≤ la) (h : la < lt) (hd : 0 < d) : la / lt < (la + d) / (lt + d) := by
  rw [div_lt_div_iff₀ (by linarith) (by linarith)]; nlinarith

example := napaka_rob 1 2 1 (by norm_num) (by norm_num) (by norm_num)

/-! ## Bolj natančno -/

/-- Povprečje pK obeh skupin iz ravnotežij: kationa in aniona je enako natanko tedaj, ko je pH = (pK₁ + pK₂)/2. h = 10^(−pH), K = 10^(−pK).
trditev: KEM-SS-3/aminokisline-in-beljakovine#pi-izpeljava
besedilo: »Pri nevtralni aminokislini je pI povprečje $\mathrm{p}K_\mathrm{a}$ obeh skupin« -/
theorem pi_izpeljava (z kat an pH p1 p2 : ℝ) (hz : 0 < z) (e1 : (10 : ℝ) ^ (-pH) * z = (10 : ℝ) ^ (-p1) * kat) (e2 : (10 : ℝ) ^ (-pH) * an = (10 : ℝ) ^ (-p2) * z) :
    kat = an ↔ pH = (p1 + p2) / 2 := by
  have pos : ∀ x : ℝ, (0 : ℝ) < (10 : ℝ) ^ x := fun x => Real.rpow_pos_of_pos (by norm_num) x
  have a : kat = z * (10 : ℝ) ^ (p1 - pH) := by
    have : (10 : ℝ) ^ (p1 - pH) = (10 : ℝ) ^ (-pH) / (10 : ℝ) ^ (-p1) := by rw [← Real.rpow_sub (by norm_num)]; congr 1; ring
    rw [this, ← mul_div_assoc, eq_div_iff (pos _).ne']; linarith
  have b : an = z * (10 : ℝ) ^ (pH - p2) := by
    have : (10 : ℝ) ^ (pH - p2) = (10 : ℝ) ^ (-p2) / (10 : ℝ) ^ (-pH) := by rw [← Real.rpow_sub (by norm_num)]; congr 1; ring
    rw [this, ← mul_div_assoc, eq_div_iff (pos _).ne']; linarith
  rw [a, b, mul_right_inj' hz.ne', Real.rpow_right_inj (by norm_num) (by norm_num)]
  constructor <;> intro h <;> linarith

example := pi_izpeljava 1 1 1 0 0 0 one_pos (by norm_num) (by norm_num)

/-- Isto pravilo kot formula: pI je pH, pri katerem je skupni naboj (kation − anion) nič.
trditev: KEM-SS-3/aminokisline-in-beljakovine#pi-formula
besedilo: »$$\mathrm{pI} = \frac{\mathrm{p}K_\mathrm{a1} + \mathrm{p}K_\mathrm{a2}}{2}$$« -/
theorem pi_formula (z kat an pI p1 p2 : ℝ) (hz : 0 < z) (e1 : (10 : ℝ) ^ (-pI) * z = (10 : ℝ) ^ (-p1) * kat) (e2 : (10 : ℝ) ^ (-pI) * an = (10 : ℝ) ^ (-p2) * z)
    (h0 : 1 * kat + 0 * z + (-1) * an = 0) : pI = (p1 + p2) / 2 := (pi_izpeljava z kat an pI p1 p2 hz e1 e2).1 (by linarith)

example := pi_formula 1 1 1 0 0 0 one_pos (by norm_num) (by norm_num) (by norm_num)

/-- Glicin: 5,97 natančno.
trditev: KEM-SS-3/aminokisline-in-beljakovine#pi-glicin
besedilo: »$$\mathrm{pI} = \frac{2{,}34 + 9{,}60}{2} = 5{,}97$$« -/
theorem pi_glicin (pI : ℝ) (h : pI = (2.34 + 9.60) / 2) : pI = 5.97 := by rw [h]; norm_num

example := pi_glicin 5.97 (by norm_num)

/-! ## Preveri se -/

/-- Obratno deljenje da ≈ 2,86; R_f ni večji od 1.
trditev: KEM-SS-3/aminokisline-in-beljakovine#k3-obratno
besedilo: »Delil si obratno. $R_\mathrm{f}$ ni nikoli večji od $1$.« -/
theorem k3_obratno : |(12.0 / 4.2 : ℝ) - 2.86| < 0.005 ∧ ∀ la lt : ℝ, 0 ≤ la → la ≤ lt → 0 < lt → la / lt ≤ 1 :=
  ⟨by rw [abs_lt]; norm_num, fun la lt h0 h1 ht => (rf_meje la lt h0 h1 ht).2⟩

example := k3_obratno.2 1 2 (by norm_num) (by norm_num) (by norm_num)

/-- Od roba papirja (1,5 cm pod startno črto) dobiš ≈ 0,42, več kot pravih 0,35.
trditev: KEM-SS-3/aminokisline-in-beljakovine#k3-rob
besedilo: »Meril si od roba papirja, ne od startne črte.« -/
theorem k3_rob : |((4.2 + 1.5) / (12.0 + 1.5) : ℚ) - 0.42| < 0.005 ∧ (4.2 / 12.0 : ℚ) < (4.2 + 1.5) / (12.0 + 1.5) := by
  refine ⟨by rw [abs_lt]; norm_num, by norm_num⟩

/-- 4,2/12,0 = 0,35.
trditev: KEM-SS-3/aminokisline-in-beljakovine#k3-razlaga
besedilo: »$R_\mathrm{f} = \dfrac{4{,}2\,\mathrm{cm}}{12{,}0\,\mathrm{cm}} = 0{,}35$.« -/
theorem k3_razlaga (Rf : ℚ) (h : Rf * 12.0 = 4.2) : Rf = 4.2 / 12.0 ∧ (4.2 / 12.0 : ℚ) = 0.35 := ⟨by rw [eq_div_iff (by norm_num)]; exact h, by norm_num⟩

example := k3_razlaga 0.35 (by norm_num)

/-- Skupine COOH, izopropil, NH₂, H so različne; edini nekiralen med opisanimi je tisti z R = H.
trditev: KEM-SS-3/aminokisline-in-beljakovine#k4-valin
besedilo: »Ogljik α valina ima štiri različne skupine. Nekiralen je le glicin.« -/
theorem k4_valin : Kiralen L ∧ ∀ a : Ak, R a = ⟨0, 1, 0, 0⟩ ↔ a = .Gly := ⟨kiralne.1, fun a => by cases a <;> decide⟩

/-- Naboj nič je natanko pri pI = 3,2, pri 7 ne.
trditev: KEM-SS-3/aminokisline-in-beljakovine#k5-nic
besedilo: »Naboj nič ima pri pH $3{,}2$, ne $7$.« -/
theorem k5_nic (Q : ℝ → ℝ) (hQ : StrictAnti Q) (h0 : Q 3.2 = 0) : (∀ x, Q x = 0 ↔ x = 3.2) ∧ Q 7 ≠ 0 :=
  ⟨fun x => (smer Q hQ _ h0 x).2.1, fun k => by have := (smer Q hQ _ h0 7).2.1.1 k; norm_num at this⟩

example := k5_nic (premica 3.2) (premica_pada 3.2) (premica_nic 3.2)

/-- Pozitivna je pod pI = 3,2.
trditev: KEM-SS-3/aminokisline-in-beljakovine#k5-pozitivna
besedilo: »Pozitivna je pod pH $3{,}2$.« -/
theorem k5_pozitivna (Q : ℝ → ℝ) (hQ : StrictAnti Q) (h0 : Q 3.2 = 0) (x : ℝ) : 0 < Q x ↔ x < 3.2 := (smer Q hQ _ h0 x).1

example := k5_pozitivna (premica 3.2) (premica_pada 3.2) (premica_nic 3.2) 1

/-- pH 7 > 3,2: naboj je negativen.
trditev: KEM-SS-3/aminokisline-in-beljakovine#k5-razlaga
besedilo: »$\mathrm{pH} > \mathrm{pI}$, zato je anion; privlači ga pozitivna elektroda.« -/
theorem k5_razlaga (Q : ℝ → ℝ) (hQ : StrictAnti Q) (h0 : Q 3.2 = 0) : (3.2 : ℝ) < 7 ∧ Q 7 < 0 := ⟨by norm_num, (smer Q hQ _ h0 _).2.2.2 (by norm_num)⟩

example := k5_razlaga (premica 3.2) (premica_pada 3.2) (premica_nic 3.2)

/-- Dipeptid ima eno vez, kar je manj od potrebnih dveh.
trditev: KEM-SS-3/aminokisline-in-beljakovine#k7-razlaga
besedilo: »Dipeptid ima le eno peptidno vez, biuretna reakcija pa jih potrebuje vsaj dve.« -/
theorem k7_razlaga (a b : Ak) : vezi [a, b] = 1 ∧ ¬ 2 ≤ vezi [a, b] := ⟨rfl, by simp [vezi]⟩

/-- CH₃ alanin, H glicin, (CH₂)₄NH₂ lizin.
trditev: KEM-SS-3/aminokisline-in-beljakovine#k8-razlaga
besedilo: »Stranske skupine od leve: $\mathrm{{-}CH_3}$ (Ala), $\mathrm{{-}H}$ (Gly), $\mathrm{{-}(CH_2)_4NH_2}$ (Lys).« -/
theorem k8_razlaga (a : Ak) : (R a = ⟨1, 3, 0, 0⟩ ↔ a = .Ala) ∧ (R a = ⟨0, 1, 0, 0⟩ ↔ a = .Gly) ∧ (R a = ⟨4 * 1, 4 * 2 + 2, 1, 0⟩ ↔ a = .Lys) := by cases a <;> decide

end Evklid.Lekcije.KEM_SS_3.AminokislineInBeljakovine
