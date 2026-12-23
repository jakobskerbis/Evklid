/-
vir: content/lessons/KEM-OS-8/ionska-vez.md
sha256: 430710a19e78ff20e308e5d84aa64fc6cb1f027700ab13a61d08424c8f2aea30
Model: atom ali ion je trojica (protoni, nevtroni, elektroni); naboj je protoni minus elektroni. Lupine prvih 20 elementov se polnijo po
pravilu 2, 8, 8 (prejšnja lekcija). Ion elementa z vrstnim številom `Z` (`ionE Z` elektronov): z največ 3 zunanjimi elektroni jih odda,
sicer sprejme manjkajoče do osem (pravilo lekcije; uporabljamo ga za 1–3 in 5–7 zunanjih elektronov, brez H, He, B). `Enota k a x y`: `x`
kationov z nabojem `k` in `y` anionov z nabojem `a` ima vsoto nabojev 0 v okrajšanem razmerju.
Ni v Leanu: zakaj atomi oddajo ali sprejmejo elektrone (izkustvo, energija), privlak ionov, kristal in število sosedov, tališče, krhkost,
prevodnost, imena ionov in elementov, risba, simulacija, analogija s kovčkom in magneti.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_OS_8.IonskaVez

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

/-- Razporeditev `e` elektronov po lupinah K, L, M, N: v prvo gresta največ 2, v drugo in tretjo največ 8, ostali v četrto
(velja za prvih 20 elementov). -/
def lupine (e : ℕ) : List ℕ := [min e 2, min (e - 2) 8, min (e - 10) 8, e - 18].filter (0 < ·)

/-- Število zunanjih elektronov: elektroni v zadnji zasedeni lupini. -/
def zunanji (e : ℕ) : ℕ := (lupine e).getLastD 0

/-- Število elektronov v ionu elementa z vrstnim številom `z` (pravilo lekcije). -/
def ionE (z : ℕ) : ℕ := if zunanji z ≤ 3 then z - zunanji z else z + (8 - zunanji z)

/-- Naboj iona elementa z vrstnim številom `z`. -/
def nabojIona (z : ℕ) : ℤ := z - ionE z

/-- Formulska enota iz `x` kationov z nabojem `k` in `y` anionov z nabojem `a`: vsota nabojev je 0, razmerje je okrajšano. -/
def Enota (k a : ℤ) (x y : ℕ) : Prop := 0 < x ∧ 0 < y ∧ x * k + y * a = 0 ∧ x.Coprime y

/-- Naboj je razlika števila protonov in elektronov.
pomozno -/
theorem naboj_razlika (d : Delec) : d.naboj = d.p - d.e := by simp only [Delec.naboj]; ring

/-- Naboja `p` in `-q` dasta natanko indeksa `q` in `p`, okrajšana z največjim skupnim deliteljem.
pomozno -/
theorem krizno (p q : ℕ) (hp : 0 < p) (hq : 0 < q) (x y : ℕ) :
    Enota p (-q) x y ↔ x = q / Nat.gcd p q ∧ y = p / Nat.gcd p q := by
  have hg : 0 < Nat.gcd p q := Nat.gcd_pos_of_pos_left _ hp
  obtain ⟨p', hp'⟩ := Nat.gcd_dvd_left p q
  obtain ⟨q', hq'⟩ := Nat.gcd_dvd_right p q
  have e1 : p / Nat.gcd p q = p' := Nat.div_eq_of_eq_mul_right hg hp'
  have e2 : q / Nat.gcd p q = q' := Nat.div_eq_of_eq_mul_right hg hq'
  have hc : Nat.Coprime p' q' := by
    have := Nat.coprime_div_gcd_div_gcd hg
    rwa [e1, e2] at this
  have h0 : ((x : ℤ) * p + y * (-q) = 0) ↔ x * p' = y * q' := by
    constructor
    · intro h
      have h1 : x * p = y * q := by zify; linarith
      apply Nat.eq_of_mul_eq_mul_left hg
      calc Nat.gcd p q * (x * p') = x * (Nat.gcd p q * p') := by ring
        _ = y * (Nat.gcd p q * q') := by rw [← hp', ← hq', h1]
        _ = Nat.gcd p q * (y * q') := by ring
    · intro h
      have h1 : x * p = y * q :=
        calc x * p = x * (Nat.gcd p q * p') := by rw [← hp']
          _ = Nat.gcd p q * (x * p') := by ring
          _ = Nat.gcd p q * (y * q') := by rw [h]
          _ = y * (Nat.gcd p q * q') := by ring
          _ = y * q := by rw [← hq']
      zify at h1; linarith
  rw [e1, e2, Enota, h0]
  constructor
  · rintro ⟨-, -, h, hxy⟩
    have a1 : x ∣ q' := hxy.dvd_of_dvd_mul_left (Dvd.intro p' h)
    have a2 : q' ∣ x := hc.symm.dvd_of_dvd_mul_right (Dvd.intro_left y h.symm)
    have b1 : y ∣ p' := hxy.symm.dvd_of_dvd_mul_left (Dvd.intro q' h.symm)
    have b2 : p' ∣ y := hc.dvd_of_dvd_mul_right (Dvd.intro_left x h)
    exact ⟨Nat.dvd_antisymm a1 a2, Nat.dvd_antisymm b1 b2⟩
  · rintro ⟨rfl, rfl⟩
    refine ⟨Nat.pos_of_ne_zero fun h => ?_, Nat.pos_of_ne_zero fun h => ?_, Nat.mul_comm _ _, hc.symm⟩
    · rw [h] at hq'; omega
    · rw [h] at hp'; omega

/-- Uvodna uganka: delec z 11 protoni in 10 elektroni ni nevtralen, naboj je 11 - 10 = +1.
trditev: KEM-OS-8/ionska-vez#uganka
besedilo: »protonov je več kot elektronov, zato delec ni nevtralen. $11$ protonov ima natrij. Rešitev je **natrijev ion**, del kuhinjske soli. Njegov naboj je $11 - 10 = 1$, torej $+1$« -/
theorem uganka (d : Delec) (hp : d.p = 11) (he : d.e = 10) :
    d.e < d.p ∧ d.naboj ≠ 0 ∧ d.naboj = 11 - 10 ∧ d.naboj = 1 := by
  rw [naboj_razlika]; omega

example := uganka ⟨11, 12, 10⟩ rfl rfl

/-- Vrstica Na: 2, 8, 1, odda 1, ostane 2, 8.
trditev: KEM-OS-8/ionska-vez#tabela-na
besedilo: »| Na ($Z = 11$) | 2, 8, 1 | odda 1 e⁻ | 2, 8 |« -/
theorem tabela_na : lupine 11 = [2, 8, 1] ∧ ionE 11 = 11 - 1 ∧ lupine (ionE 11) = [2, 8] := by decide

/-- Vrstica Mg: 2, 8, 2, odda 2, ostane 2, 8.
trditev: KEM-OS-8/ionska-vez#tabela-mg
besedilo: »| Mg ($Z = 12$) | 2, 8, 2 | odda 2 e⁻ | 2, 8 |« -/
theorem tabela_mg : lupine 12 = [2, 8, 2] ∧ ionE 12 = 12 - 2 ∧ lupine (ionE 12) = [2, 8] := by decide

/-- Vrstica Cl: 2, 8, 7, sprejme 1, nastane 2, 8, 8.
trditev: KEM-OS-8/ionska-vez#tabela-cl
besedilo: »| Cl ($Z = 17$) | 2, 8, 7 | sprejme 1 e⁻ | 2, 8, 8 |« -/
theorem tabela_cl : lupine 17 = [2, 8, 7] ∧ ionE 17 = 17 + 1 ∧ lupine (ionE 17) = [2, 8, 8] := by decide

/-- Vrstica O: 2, 6, sprejme 2, nastane 2, 8.
trditev: KEM-OS-8/ionska-vez#tabela-o
besedilo: »| O ($Z = 8$) | 2, 6 | sprejme 2 e⁻ | 2, 8 |« -/
theorem tabela_o : lupine 8 = [2, 6] ∧ ionE 8 = 8 + 2 ∧ lupine (ionE 8) = [2, 8] := by decide

/-- Obe poti do polne lupine: natrij odda 1 ali sprejme 7 elektronov, kisik sprejme 2 ali odda 6; krajša je v obeh primerih izbrana.
trditev: KEM-OS-8/ionska-vez#daljsa-pot
besedilo: »Natrij bi lahko sprejel tudi $7$ elektronov, a premakniti en elektron je veliko lažje kot sedem. Kisik bi lahko oddal $6$, a sprejeti dva je lažje.« -/
theorem daljsa_pot : lupine (11 - 1) = [2, 8] ∧ lupine (11 + 7) = [2, 8, 8] ∧ 1 < 7 ∧ lupine (8 + 2) = [2, 8] ∧
    lupine (8 - 6) = [2] ∧ 2 < 6 := by decide

/-- Natrij in magnezij imata 1 oziroma 2 zunanja elektrona; kalij ima enega in po oddaji razporeditev 2, 8, 8.
trditev: KEM-OS-8/ionska-vez#kalij
besedilo: »Oddajata natrij in magnezij: oba sta kovini in imata malo zunanjih elektronov ($1$ ali $2$). Kalij je prav tako kovina z enim zunanjim elektronom, zato ga odda in dobi razporeditev $2, 8, 8$.« -/
theorem kalij : zunanji 11 = 1 ∧ zunanji 12 = 2 ∧ lupine 19 = [2, 8, 8, 1] ∧ zunanji 19 = 1 ∧ lupine (19 - 1) = [2, 8, 8] := by
  decide

/-- Naboj je Z minus število elektronov.
trditev: KEM-OS-8/ionska-vez#naboj
besedilo: »$$\text{naboj} = Z - \text{število elektronov}$$« -/
theorem naboj (d : Delec) : d.naboj = d.p - d.e := naboj_razlika d

/-- Kation: nevtralen atom, ki odda `k > 0` elektronov, postane pozitiven; tak je pri Na in Mg.
trditev: KEM-OS-8/ionska-vez#kation
besedilo: »**Kation** je pozitiven ion. Nastane, ko atom odda elektrone. Kationi nastajajo iz kovin: $\mathrm{Na^+}$, $\mathrm{Mg^{2+}}$.« -/
theorem kation (a i : Delec) (h : a.naboj = 0) (hp : i.p = a.p) (k : ℕ) (hk : 0 < k) (he : i.e + k = a.e) :
    0 < i.naboj ∧ i.naboj = k ∧ nabojIona 11 = 1 ∧ nabojIona 12 = 2 := by
  rw [naboj_razlika] at *
  refine ⟨by omega, by omega, by decide, by decide⟩

example := kation ⟨12, 12, 12⟩ ⟨12, 12, 10⟩ rfl rfl 2 (by norm_num) rfl

/-- Anion: nevtralen atom, ki sprejme `k > 0` elektronov, postane negativen; tak je pri Cl in O.
trditev: KEM-OS-8/ionska-vez#anion
besedilo: »**Anion** je negativen ion. Nastane, ko atom sprejme elektrone. Anioni nastajajo iz nekovin: $\mathrm{Cl^-}$, $\mathrm{O^{2-}}$.« -/
theorem anion (a i : Delec) (h : a.naboj = 0) (hp : i.p = a.p) (k : ℕ) (hk : 0 < k) (he : i.e = a.e + k) :
    i.naboj < 0 ∧ i.naboj = -k ∧ nabojIona 17 = -1 ∧ nabojIona 8 = -2 := by
  rw [naboj_razlika] at *
  refine ⟨by omega, by omega, by decide, by decide⟩

example := anion ⟨17, 18, 17⟩ ⟨17, 18, 18⟩ rfl rfl 1 (by norm_num) rfl

/-- Pravilo za ione elementov 3 do 20: kovina odda zunanje elektrone, nekovina jih sprejme do osem; ion ima razporeditev najbližjega
žlahtnega plina (He 2, Ne 10, Ar 18). Bor (Z = 5) je po številu zunanjih elektronov vključen v računsko pravilo.
trditev: KEM-OS-8/ionska-vez#pravilo
besedilo: »**Pravilo.** Pri prvih $20$ elementih velja: atom kovine z $1$, $2$ ali $3$ zunanjimi elektroni jih odda; naboj je enak številu oddanih elektronov. Atom nekovine s $5$, $6$ ali $7$ zunanjimi elektroni sprejme toliko elektronov, da jih ima $8$; naboj je minus toliko, kolikor jih je sprejel. Ion ima potem enako razporeditev kot najbližji žlahtni plin.« -/
theorem pravilo : (∀ z ∈ Finset.Icc 3 20, zunanji z ≤ 3 → nabojIona z = zunanji z ∧ ionE z = z - zunanji z) ∧
    (∀ z ∈ Finset.Icc 3 20, 5 ≤ zunanji z → zunanji z ≤ 7 →
      ionE z = z + (8 - zunanji z) ∧ zunanji (ionE z) = 8 ∧ nabojIona z = -((8 - zunanji z : ℕ) : ℤ)) ∧
    (∀ z ∈ Finset.Icc 3 20, (zunanji z ≤ 3 ∨ 5 ≤ zunanji z) → ionE z ∈ [2, 10, 18] ∧
      ∀ g ∈ [2, 10, 18], ((ionE z : ℤ) - z).natAbs ≤ ((g : ℤ) - z).natAbs) := by decide

example := pravilo.1 13 (by decide) (by decide)
example := pravilo.2.1 16 (by decide) (by decide) (by decide)
example := (pravilo.2.2 16 (by decide) (by decide)).2 10 (by decide)

/-- Ionska spojina iz Mg²⁺ in Cl⁻: na en Mg natanko dva Cl, skupni naboj 0.
trditev: KEM-OS-8/ionska-vez#magnezijev-klorid
besedilo: »Vsak klor vzame po en elektron, skupaj torej oba. Nastane spojina z razmerjem $1 : 2$, magnezijev klorid $\mathrm{MgCl_2}$. Skupni naboj je $2 + 2 \cdot (-1) = 0$.« -/
theorem magnezijev_klorid (y : ℕ) : 2 * 1 = 2 ∧ (nabojIona 12 + y * nabojIona 17 = 0 ↔ y = 2) ∧
    (2 + 2 * (-1) : ℤ) = 0 ∧ Enota (nabojIona 12) (nabojIona 17) 1 2 := by
  have h1 : nabojIona 12 = 2 := by decide
  have h2 : nabojIona 17 = -1 := by decide
  rw [h1, h2]
  exact ⟨rfl, by omega, by norm_num, by unfold Enota; decide⟩

/-- NaCl: edino okrajšano razmerje z vsoto nabojev 0 je 1 : 1.
trditev: KEM-OS-8/ionska-vez#nacl
besedilo: »Formula $\mathrm{NaCl}$ pove le razmerje: na en natrijev ion pride en kloridni ion. Spojina je kot celota nevtralna, ker se pozitivni in negativni naboji izenačijo.« -/
theorem nacl (x y : ℕ) : nabojIona 11 = 1 ∧ nabojIona 17 = -1 ∧
    (Enota (nabojIona 11) (nabojIona 17) x y ↔ x = 1 ∧ y = 1) := by
  refine ⟨by decide, by decide, ?_⟩
  have := krizno 1 1 one_pos one_pos x y
  simpa [show nabojIona 11 = 1 by decide, show nabojIona 17 = -1 by decide] using this

/-- Kovina (tu: elementi 3 do 20 z 1 do 3 zunanjimi elektroni) odda zunanje elektrone; naboj je Z minus število elektronov.
trditev: KEM-OS-8/ionska-vez#kovina-odda
besedilo: »Kovina odda zunanje elektrone. $\text{naboj} = Z - \text{število elektronov}$« -/
theorem kovina_odda : ∀ z ∈ Finset.Icc 3 20, zunanji z ≤ 3 → ionE z + zunanji z = z ∧ nabojIona z = z - ionE z := by decide

example := kovina_odda 13 (by decide) (by decide)

/-- Primer 1: natrij 2, 8, 1 ima en zunanji elektron.
trditev: KEM-OS-8/ionska-vez#primer1-atom
besedilo: »Razporeditev atoma: $2, 8, 1$; natrij ima en zunanji elektron.« -/
theorem primer1_atom : lupine 11 = [2, 8, 1] ∧ zunanji 11 = 1 := by decide

/-- Primer 1: ostane 11 - 1 = 10 elektronov, 2, 8, kot pri neonu (Z = 10).
trditev: KEM-OS-8/ionska-vez#primer1-elektroni
besedilo: »Ostane $11 - 1 = 10$ elektronov, razporeditev $2, 8$, kot pri neonu.« -/
theorem primer1_elektroni : ionE 11 = 11 - 1 ∧ ionE 11 = 10 ∧ lupine (ionE 11) = [2, 8] ∧ lupine 10 = [2, 8] := by decide

/-- Primer 1: naboj 11 - 10 = +1.
trditev: KEM-OS-8/ionska-vez#primer1-naboj
besedilo: »Naboj: $11 - 10 = 1$, torej $+1$.« -/
theorem primer1_naboj (i : Delec) (hp : i.p = 11) (he : i.e = 10) : i.naboj = 11 - 10 ∧ i.naboj = 1 := by
  rw [naboj_razlika]; omega

example := primer1_naboj ⟨11, 12, 10⟩ rfl rfl

/-- Primer 1, odgovor: Na⁺ ima 10 elektronov in naboj +1.
trditev: KEM-OS-8/ionska-vez#primer1
besedilo: »Odgovor: natrijev ion $\mathrm{Na^+}$ ima $10$ elektronov in naboj $+1$.« -/
theorem primer1 : ionE 11 = 10 ∧ nabojIona 11 = 1 := by decide

/-- Obrazec za naboj in pogoj za spojino: vsota nabojev je 0 natanko pri enakem številu protonov in elektronov vseh ionov skupaj.
trditev: KEM-OS-8/ionska-vez#primer2-obrazec
besedilo: »$\text{naboj} = Z - \text{število elektronov}$; vsota nabojev v spojini je $0$« -/
theorem primer2_obrazec (k a : Delec) (x y : ℕ) : k.naboj = k.p - k.e ∧ a.naboj = a.p - a.e ∧
    (x * k.naboj + y * a.naboj = 0 ↔ x * k.p + y * a.p = x * k.e + y * a.e) := by
  refine ⟨naboj_razlika k, naboj_razlika a, ?_⟩
  rw [naboj_razlika, naboj_razlika]
  zify
  constructor <;> intro h <;> linarith

/-- Primer 2: magnezij 2, 8, 2 odda 2 elektrona, ostane jih 10.
trditev: KEM-OS-8/ionska-vez#primer2-mg
besedilo: »Magnezij: $2, 8, 2$. Kovina odda $2$ zunanja elektrona, ostane jih $10$.« -/
theorem primer2_mg : lupine 12 = [2, 8, 2] ∧ zunanji 12 = 2 ∧ ionE 12 = 12 - 2 ∧ ionE 12 = 10 := by decide

/-- Primer 2: naboj magnezijevega iona je 12 - 10 = 2.
trditev: KEM-OS-8/ionska-vez#primer2-mg-naboj
besedilo: »Naboj magnezijevega iona: $12 - 10 = 2$, torej $\mathrm{Mg^{2+}}$.« -/
theorem primer2_mg_naboj : nabojIona 12 = 12 - 10 ∧ nabojIona 12 = 2 := by decide

/-- Primer 2: kisik 2, 6 sprejme 2 elektrona do osmih, ima jih 10.
trditev: KEM-OS-8/ionska-vez#primer2-o
besedilo: »Kisik: $2, 6$. Nekovina sprejme $2$ elektrona do osmih, ima jih $10$.« -/
theorem primer2_o : lupine 8 = [2, 6] ∧ 8 - zunanji 8 = 2 ∧ ionE 8 = 10 ∧ zunanji (ionE 8) = 8 := by decide

/-- Primer 2: naboj oksidnega iona je 8 - 10 = -2.
trditev: KEM-OS-8/ionska-vez#primer2-o-naboj
besedilo: »Naboj oksidnega iona: $8 - 10 = -2$, torej $\mathrm{O^{2-}}$.« -/
theorem primer2_o_naboj : nabojIona 8 = 8 - 10 ∧ nabojIona 8 = -2 := by decide

/-- Primer 2: 2 + (-2) = 0, zato je edino okrajšano razmerje 1 : 1.
trditev: KEM-OS-8/ionska-vez#primer2-razmerje
besedilo: »Naboja se izenačita: $2 + (-2) = 0$, zato je razmerje $1 : 1$.« -/
theorem primer2_razmerje (x y : ℕ) : nabojIona 12 + nabojIona 8 = 0 ∧ (2 + (-2) : ℤ) = 0 ∧
    (Enota (nabojIona 12) (nabojIona 8) x y ↔ x = 1 ∧ y = 1) := by
  refine ⟨by decide, by norm_num, ?_⟩
  have := krizno 2 2 two_pos two_pos x y
  simpa [show nabojIona 12 = 2 by decide, show nabojIona 8 = -2 by decide] using this

/-- Primer 2, odgovor: Mg²⁺ in O²⁻ v razmerju 1 : 1.
trditev: KEM-OS-8/ionska-vez#primer2
besedilo: »Odgovor: v spojini sta $\mathrm{Mg^{2+}}$ in $\mathrm{O^{2-}}$ v razmerju $1 : 1$, formula je $\mathrm{MgO}$.« -/
theorem primer2 : nabojIona 12 = 2 ∧ nabojIona 8 = -2 ∧ Enota (nabojIona 12) (nabojIona 8) 1 1 :=
  ⟨by decide, by decide, (primer2_razmerje 1 1).2.2.2 ⟨rfl, rfl⟩⟩

/-- Iz naboja sledi Z = število elektronov + naboj (in obratno).
trditev: KEM-OS-8/ionska-vez#primer3-obrazec
besedilo: »$\text{naboj} = Z - \text{število elektronov}$, zato $Z = \text{število elektronov} + \text{naboj}$; vsota nabojev v spojini je $0$« -/
theorem primer3_obrazec (d : Delec) (q : ℤ) : d.naboj = q ↔ (d.p : ℤ) = d.e + q := by
  rw [naboj_razlika]; omega

/-- Primer 3: ion z nabojem 2+ in 18 elektroni je nastal iz atoma z 20 elektroni, ki je oddal 2.
trditev: KEM-OS-8/ionska-vez#primer3-atom
besedilo: »Ion je pozitiven, zato je atom oddal $2$ elektrona. Atom je imel $18 + 2 = 20$ elektronov.« -/
theorem primer3_atom (a i : Delec) (hq : i.naboj = 2) (he : i.e = 18) (hp : a.p = i.p) (h : a.naboj = 0) :
    a.e = 18 + 2 ∧ a.e = 20 ∧ a.e - i.e = 2 := by
  rw [naboj_razlika] at *; omega

example := primer3_atom ⟨20, 20, 20⟩ ⟨20, 20, 18⟩ rfl rfl rfl rfl

/-- Primer 3: Z = 20; ion elementa z Z = 20 ima naboj 2+.
trditev: KEM-OS-8/ionska-vez#primer3-z
besedilo: »Nevtralni atom ima toliko protonov kot elektronov: $Z = 20$. To je kalcij, ion je $\mathrm{Ca^{2+}}$.« -/
theorem primer3_z (a : Delec) (he : a.e = 20) (h : a.naboj = 0) : a.p = 20 ∧ nabojIona 20 = 2 := by
  rw [naboj_razlika] at h; exact ⟨by omega, by decide⟩

example := primer3_z ⟨20, 20, 20⟩ rfl rfl

/-- Primer 3: kalcij 2, 8, 8, 2 odda 2 zunanja elektrona in ima potem 18 elektronov.
trditev: KEM-OS-8/ionska-vez#primer3-preverjanje
besedilo: »Preverimo: kalcij ima $2, 8, 8, 2$, je kovina in odda $2$ zunanja elektrona. Ujema se.« -/
theorem primer3_preverjanje : lupine 20 = [2, 8, 8, 2] ∧ zunanji 20 = 2 ∧ ionE 20 = 20 - 2 ∧ ionE 20 = 18 := by decide

/-- Primer 3: na en Ca²⁺ sta za vsoto 0 potrebna natanko dva Cl⁻.
trditev: KEM-OS-8/ionska-vez#primer3-klorid
besedilo: »Kloridni ion ima naboj $-1$. Za izenačenje potrebujemo dva: $2 + 2 \cdot (-1) = 0$.« -/
theorem primer3_klorid (y : ℕ) : nabojIona 17 = -1 ∧ ((2 : ℤ) + y * (-1) = 0 ↔ y = 2) ∧ (2 + 2 * (-1) : ℤ) = 0 := by
  refine ⟨by decide, by omega, by norm_num⟩

/-- Primer 3, odgovor: Ca²⁺ in Cl⁻ v razmerju 1 : 2 (edino okrajšano razmerje).
trditev: KEM-OS-8/ionska-vez#primer3
besedilo: »Odgovor: to je kalcij; v kalcijevem kloridu sta $\mathrm{Ca^{2+}}$ in $\mathrm{Cl^-}$ v razmerju $1 : 2$, formula je $\mathrm{CaCl_2}$.« -/
theorem primer3 (x y : ℕ) : nabojIona 20 = 2 ∧ nabojIona 17 = -1 ∧ (Enota (nabojIona 20) (nabojIona 17) x y ↔ x = 1 ∧ y = 2) := by
  refine ⟨by decide, by decide, ?_⟩
  have := krizno 2 1 two_pos one_pos x y
  simpa [show nabojIona 20 = 2 by decide, show nabojIona 17 = -1 by decide] using this

/-- Primer 4: aluminij 2, 8, 3 ima 3 zunanje elektrone.
trditev: KEM-OS-8/ionska-vez#primer4-atom
besedilo: »Razporeditev atoma: $2, 8, 3$; aluminij ima $3$ zunanje elektrone.« -/
theorem primer4_atom : lupine 13 = [2, 8, 3] ∧ zunanji 13 = 3 := by decide

/-- Primer 4: 13 - 3 = 10 elektronov (2, 8), naboj 13 - 10 = 3.
trditev: KEM-OS-8/ionska-vez#primer4
besedilo: »Elektronov ostane $13 - 3 = 10$ (razporeditev $2, 8$). Naboj: $13 - 10 = 3$, ion je $\mathrm{Al^{3+}}$.« -/
theorem primer4 : ionE 13 = 13 - 3 ∧ ionE 13 = 10 ∧ lupine (ionE 13) = [2, 8] ∧ nabojIona 13 = 13 - 10 ∧ nabojIona 13 = 3 := by
  decide

/-- Napaka »obrnjen predznak«: kdor izgubi elektron, ima protonov več kot elektronov in je pozitiven.
trditev: KEM-OS-8/ionska-vez#napaka-predznak
besedilo: »Izgubil je negativen delec, zato je zdaj protonov več kot elektronov in je ion pozitiven. Računaj: protoni minus elektroni.« -/
theorem napaka_predznak (a i : Delec) (h : a.naboj = 0) (hp : i.p = a.p) (he : i.e + 1 = a.e) :
    i.e < i.p ∧ 0 < i.naboj ∧ i.naboj = i.p - i.e := by
  rw [naboj_razlika] at *; omega

example := napaka_predznak ⟨11, 12, 11⟩ ⟨11, 12, 10⟩ rfl rfl rfl

/-- Napaka »Mg sprejme 6«: 6 bi mu res manjkalo do osmih, a oddati mora le 2; elementi z 1–3 zunanjimi elektroni jih po pravilu
oddajo (ion ima manj elektronov), s 5–7 sprejmejo.
trditev: KEM-OS-8/ionska-vez#napaka-kovina
besedilo: »Oddati $2$ je veliko lažje kot sprejeti $6$. Atomi z $1$ do $3$ zunanjimi elektroni oddajajo, atomi s $5$ do $7$ sprejemajo.« -/
theorem napaka_kovina : 8 - zunanji 12 = 6 ∧ zunanji 12 = 2 ∧ 2 < 6 ∧
    (∀ z ∈ Finset.Icc 3 20, zunanji z ≤ 3 → ionE z < z) ∧
    (∀ z ∈ Finset.Icc 3 20, 5 ≤ zunanji z → zunanji z ≤ 7 → z < ionE z) := by decide

example := napaka_kovina.2.2.2.1 12 (by decide) (by decide)
example := napaka_kovina.2.2.2.2 17 (by decide) (by decide) (by decide)

/-- Povzetek: naboj je število protonov minus število elektronov.
trditev: KEM-OS-8/ionska-vez#povzetek-naboj
besedilo: »Naboj iona $=$ število protonov $-$ število elektronov.« -/
theorem povzetek_naboj (d : Delec) : d.naboj = d.p - d.e ∧ (d.naboj = 0 ↔ d.p = d.e) := by
  rw [naboj_razlika]; omega

/-- Povzetek: Na, Mg, Al imajo 1, 2, 3 zunanje elektrone in dajo ione 1+, 2+, 3+.
trditev: KEM-OS-8/ionska-vez#povzetek-kovine
besedilo: »Kovine (1 do 3 zunanji elektroni) oddajo elektrone in postanejo kationi ($\mathrm{Na^+}$, $\mathrm{Mg^{2+}}$, $\mathrm{Al^{3+}}$).« -/
theorem povzetek_kovine : (zunanji 11 = 1 ∧ zunanji 12 = 2 ∧ zunanji 13 = 3) ∧ nabojIona 11 = 1 ∧ nabojIona 12 = 2 ∧
    nabojIona 13 = 3 := by decide

/-- Povzetek: Cl in O sprejmeta elektrone do osmih: 1− in 2−.
trditev: KEM-OS-8/ionska-vez#povzetek-nekovine
besedilo: »Nekovine (5 do 7 zunanjih elektronov) sprejmejo elektrone do osmih in postanejo anioni ($\mathrm{Cl^-}$, $\mathrm{O^{2-}}$).« -/
theorem povzetek_nekovine : (zunanji 17 = 7 ∧ zunanji 8 = 6) ∧ zunanji (ionE 17) = 8 ∧ zunanji (ionE 8) = 8 ∧
    nabojIona 17 = -1 ∧ nabojIona 8 = -2 := by decide

/-- Povzetek: v formulah NaCl, MgO, CaCl₂ je vsota nabojev 0 in razmerje okrajšano.
trditev: KEM-OS-8/ionska-vez#povzetek-formule
besedilo: »formula pove razmerje ionov, vsota nabojev je $0$ ($\mathrm{NaCl}$, $\mathrm{MgO}$, $\mathrm{CaCl_2}$)« -/
theorem povzetek_formule : Enota (nabojIona 11) (nabojIona 17) 1 1 ∧ Enota (nabojIona 12) (nabojIona 8) 1 1 ∧
    Enota (nabojIona 20) (nabojIona 17) 1 2 := by
  unfold Enota; decide

/-- Recept, korak 1: kalij 2, 8, 8, 1, žveplo 2, 8, 6.
trditev: KEM-OS-8/ionska-vez#recept-1
besedilo: »Razporedi elektrone. Kalij: $2, 8, 8, 1$. Žveplo: $2, 8, 6$.« -/
theorem recept_1 : lupine 19 = [2, 8, 8, 1] ∧ lupine 16 = [2, 8, 6] := by decide

/-- Recept, korak 2: kalij odda 1, žveplo sprejme 8 - 6 = 2.
trditev: KEM-OS-8/ionska-vez#recept-2
besedilo: »Odloči, ali atom oddaja ali sprejema. Kalij ima $1$ zunanji elektron in ga odda. Žveplo ima $6$ in sprejme $8 - 6 = 2$.« -/
theorem recept_2 : zunanji 19 = 1 ∧ ionE 19 = 19 - 1 ∧ zunanji 16 = 6 ∧ 8 - 6 = 2 ∧ ionE 16 = 16 + 2 := by decide

/-- Recept, korak 3: oba iona imata 18 elektronov.
trditev: KEM-OS-8/ionska-vez#recept-3
besedilo: »Preštej elektrone v ionu. Kalij: $19 - 1 = 18$. Žveplo: $16 + 2 = 18$.« -/
theorem recept_3 : ionE 19 = 19 - 1 ∧ 19 - 1 = 18 ∧ ionE 16 = 16 + 2 ∧ 16 + 2 = 18 := by decide

/-- Recept, korak 4: naboja 19 - 18 = 1 in 16 - 18 = -2.
trditev: KEM-OS-8/ionska-vez#recept-4
besedilo: »Izračunaj naboj. Kalij: $19 - 18 = 1$, ion $\mathrm{K^+}$. Žveplo: $16 - 18 = -2$, ion $\mathrm{S^{2-}}$« -/
theorem recept_4 : nabojIona 19 = 19 - 18 ∧ nabojIona 19 = 1 ∧ nabojIona 16 = 16 - 18 ∧ nabojIona 16 = -2 := by decide

/-- Recept, korak 5: na en S²⁻ natanko dva K⁺.
trditev: KEM-OS-8/ionska-vez#recept-5
besedilo: »Izenači naboje. En $\mathrm{S^{2-}}$ potrebuje dva $\mathrm{K^+}$: $2 \cdot 1 + (-2) = 0$.« -/
theorem recept_5 (x : ℕ) : (x * nabojIona 19 + nabojIona 16 = 0 ↔ x = 2) ∧ (2 * 1 + (-2) : ℤ) = 0 := by
  rw [show nabojIona 19 = 1 by decide, show nabojIona 16 = -2 by decide]
  exact ⟨by omega, by norm_num⟩

/-- Recept, korak 6: edino okrajšano razmerje je 2 : 1.
trditev: KEM-OS-8/ionska-vez#recept-6
besedilo: »Zapiši razmerje: $2 : 1$, kalijev sulfid $\mathrm{K_2S}$.« -/
theorem recept_6 (x y : ℕ) : Enota (nabojIona 19) (nabojIona 16) x y ↔ x = 2 ∧ y = 1 := by
  have := krizno 1 2 one_pos two_pos x y
  simpa [show nabojIona 19 = 1 by decide, show nabojIona 16 = -2 by decide] using this

/-- Zgodba: po oddaji elektrona ima natrij dve polni lupini in pozitiven naboj, klor polno lupino in presežek negativnega.
trditev: KEM-OS-8/ionska-vez#zgodba
besedilo: »Natrij je ostal z dvema polnima lupinama, a ker je dal stran negativen delec, je postal pozitiven. Klor je dobil polno lupino in z njo presežek negativnega naboja.« -/
theorem zgodba : lupine (11 - 1) = [2, 8] ∧ (Delec.mk 11 12 (11 - 1)).naboj = 1 ∧ lupine (17 + 1) = [2, 8, 8] ∧
    (Delec.mk 17 18 (17 + 1)).naboj = -1 := by decide

/-- Kviz 1: ko nevtralen atom odda elektrone, postane pozitiven.
trditev: KEM-OS-8/ionska-vez#kviz1-oddaja
besedilo: »Ko atom odda negativne elektrone, postane pozitiven.« -/
theorem kviz1_oddaja (a i : Delec) (h : a.naboj = 0) (hp : i.p = a.p) (he : i.e < a.e) : 0 < i.naboj := by
  rw [naboj_razlika] at *; omega

example := kviz1_oddaja ⟨11, 12, 11⟩ ⟨11, 12, 10⟩ rfl rfl (by norm_num)

/-- Kviz 1: ion Na⁺ ima 11 protonov in 10 elektronov, zato je pozitiven.
trditev: KEM-OS-8/ionska-vez#kviz1-natrij
besedilo: »Izguba negativnega delca pomeni, da je protonov več kot elektronov, zato je ion pozitiven.« -/
theorem kviz1_natrij (d : Delec) : d.e < d.p ↔ 0 < d.naboj := by rw [naboj_razlika]; omega

/-- Kviz 1: atom, ki odda elektrone, ima več protonov kot elektronov in je pozitiven.
trditev: KEM-OS-8/ionska-vez#kviz1
besedilo: »Atom, ki odda elektrone, ima več protonov kot elektronov in je zato pozitiven: kation.« -/
theorem kviz1 (a i : Delec) (h : a.naboj = 0) (hp : i.p = a.p) (he : i.e < a.e) : i.e < i.p ∧ 0 < i.naboj := by
  rw [naboj_razlika] at *; omega

example := kviz1 ⟨12, 12, 12⟩ ⟨12, 12, 10⟩ rfl rfl (by norm_num)

/-- Kviz 2: pri naboju 2− je elektronov več kot v atomu, in sicer za 2; z odštevanjem bi dobili napačnih 14.
trditev: KEM-OS-8/ionska-vez#kviz2-pristejes
besedilo: »Naboj $2-$ pomeni, da je atom elektrone sprejel, ne oddal. Elektroni se prištejejo.« -/
theorem kviz2_pristejes (a i : Delec) (h : a.naboj = 0) (hp : i.p = a.p) (hq : i.naboj = -2) : i.e = a.e + 2 := by
  rw [naboj_razlika] at *; omega

example := kviz2_pristejes ⟨16, 16, 16⟩ ⟨16, 16, 18⟩ rfl rfl rfl

/-- Kviz 2: 16 je Z žvepla (elektroni nevtralnega atoma); pri naboju, različnem od 0, elektronov ni toliko kot protonov.
trditev: KEM-OS-8/ionska-vez#kviz2-protoni
besedilo: »$16$ je število protonov in elektronov v nevtralnem atomu. Ion ima naboj, zato elektronov ni toliko kot protonov.« -/
theorem kviz2_protoni (d : Delec) (hp : d.p = 16) : (d.naboj = 0 ↔ d.e = 16) ∧ (d.naboj ≠ 0 ↔ d.e ≠ d.p) := by
  rw [naboj_razlika]; omega

example := kviz2_protoni ⟨16, 16, 18⟩ rfl

/-- Kviz 2: 8 je število zunanjih elektronov v sulfidnem ionu, vseh je 18.
trditev: KEM-OS-8/ionska-vez#kviz2-zunanji
besedilo: »$8$ je število zunanjih elektronov v ionu, vprašanje pa sprašuje po vseh elektronih.« -/
theorem kviz2_zunanji : zunanji (ionE 16) = 8 ∧ ionE 16 = 18 ∧ (lupine (ionE 16)).sum = 18 := by decide

/-- Kviz 2: 16 + 2 = 18 elektronov, naboj 16 - 18 = -2.
trditev: KEM-OS-8/ionska-vez#kviz2
besedilo: »Žveplo ($2, 8, 6$) sprejme $2$ elektrona: $16 + 2 = 18$. Preverimo naboj: $16 - 18 = -2$.« -/
theorem kviz2 : lupine 16 = [2, 8, 6] ∧ ionE 16 = 16 + 2 ∧ ionE 16 = 18 ∧ nabojIona 16 = 16 - 18 ∧ nabojIona 16 = -2 := by decide

/-- Kviz 3: 2, 10 ni razporeditev, ker noben element (do Z = 20) v L nima več kot 8 elektronov; 2, 8, 2 je pravilna.
trditev: KEM-OS-8/ionska-vez#kviz3-l
besedilo: »Lupina L sprejme največ $8$ elektronov, zato je $2, 8, 2$ pravilno.« -/
theorem kviz3_l : (∀ z ∈ Finset.Icc 1 20, (lupine z).getD 1 0 ≤ 8) ∧ lupine 12 = [2, 8, 2] := by decide

example := kviz3_l.1 12 (by decide)

/-- Kviz 3: atom, ki sprejme 6 elektronov, bi imel naboj -6 (ne +6).
trditev: KEM-OS-8/ionska-vez#kviz3-naboj
besedilo: »Če bi atom sprejel $6$ elektronov, bi bil res negativen.« -/
theorem kviz3_naboj (a i : Delec) (h : a.naboj = 0) (hp : i.p = a.p) (he : i.e = a.e + 6) : i.naboj = -6 ∧ i.naboj < 0 := by
  rw [naboj_razlika] at *; omega

example := kviz3_naboj ⟨12, 12, 12⟩ ⟨12, 12, 18⟩ rfl rfl rfl

/-- Kviz 3: magnezij odda 2 elektrona: 12 - 10 = 2.
trditev: KEM-OS-8/ionska-vez#kviz3
besedilo: »Kovine z $1$ do $3$ zunanjimi elektroni jih oddajo. Magnezij odda $2$: $12 - 10 = 2$, ion $\mathrm{Mg^{2+}}$.« -/
theorem kviz3 : (∀ z ∈ Finset.Icc 3 20, zunanji z ≤ 3 → ionE z = z - zunanji z) ∧ zunanji 12 = 2 ∧ ionE 12 = 10 ∧
    nabojIona 12 = 12 - 10 ∧ nabojIona 12 = 2 := by decide

example := kviz3.1 12 (by decide) (by decide)

/-- Kviz 4: dodaten elektron da naboj -1; pozitiven ion ima elektronov manj kot protonov.
trditev: KEM-OS-8/ionska-vez#kviz4-dodaten
besedilo: »Dodaten elektron bi dal negativen naboj. Pozitiven ion ima elektron manj.« -/
theorem kviz4_dodaten (a : Delec) (h : a.naboj = 0) : (Delec.mk a.p a.n (a.e + 1)).naboj = -1 ∧
    ∀ i : Delec, i.p = a.p → 0 < i.naboj → i.e < a.e := by
  rw [naboj_razlika] at *
  refine ⟨by push_cast; omega, fun i hp hi => ?_⟩
  rw [naboj_razlika] at hi; omega

example := (kviz4_dodaten ⟨11, 12, 11⟩ rfl).2 ⟨11, 12, 10⟩ rfl (by decide)

/-- Kviz 4: atom natrija ima 11, ion 10 elektronov: naboj 11 - 10 = 1.
trditev: KEM-OS-8/ionska-vez#kviz4
besedilo: »Oba imata $11$ protonov. Atom ima $11$ elektronov, ion $10$, zato je naboj iona $11 - 10 = 1$.« -/
theorem kviz4 (a i : Delec) (hp : a.p = 11) (hi : i.p = 11) (ha : a.naboj = 0) (he : i.e = 10) :
    a.e = 11 ∧ i.naboj = 11 - 10 ∧ i.naboj = 1 := by
  rw [naboj_razlika] at *; omega

example := kviz4 ⟨11, 12, 11⟩ ⟨11, 12, 10⟩ rfl rfl rfl rfl

end Evklid.Lekcije.KEM_OS_8.IonskaVez
