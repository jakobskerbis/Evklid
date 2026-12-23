/-
vir: content/lessons/KEM-TEK-OS/kemijske-vezi-in-formule-spojin.md
sha256: d95f9d11da124bdf594df8b842f6fe194c3cd4d71bfec3099c35a2a3fb60ed6c
Model: ion ima naboj (celo število), število atomov ter števili atomov O in H. Formulska enota iz `x` kationov in `y` anionov
(`Enota`) ima vsoto nabojev 0 in najmanjše celo razmerje (x in y pozitivna in tuja). Naboj enoatomnega iona iz `z` zunanjih
elektronov: do 3 jih atom odda (naboj z), od 5 naprej sprejme manjkajoče do osem (naboj z - 8). Vezavnost nekovine je
`v = 8 - z`, vodika 1; vez je skupni elektronski par, dvojna vez šteje kot dva, trojna kot trije.
Ni v Leanu: pravilo okteta, vrsta vezi (ionska, kovalentna), kristalna zgradba, elektronegativnost (izkustvo), naboji večatomnih
ionov in kovin z več naboji (podatki), poimenovanje spojin, risbe, simulacije.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_TEK_OS.KemijskeVeziInFormuleSpojin

/-- Ion: naboj, število vseh atomov, atomov kisika in atomov vodika. -/
structure Ion where
  /-- naboj -/
  naboj : ℤ
  /-- število atomov -/
  atomi : ℕ := 1
  /-- število atomov kisika -/
  o : ℕ := 0
  /-- število atomov vodika -/
  h : ℕ := 0

/-- Formulska enota iz `x` kationov `k` in `y` anionov `a`: skupni naboj 0, razmerje okrajšano. -/
def Enota (k a : Ion) (x y : ℕ) : Prop := 0 < x ∧ 0 < y ∧ x * k.naboj + y * a.naboj = 0 ∧ x.Coprime y

/-- Naboj enoatomnega iona iz števila zunanjih elektronov. -/
def nabojIona (z : ℕ) : ℤ := if z ≤ 3 then z else z - 8

/-- Vezavnost nekovine z `z` zunanjimi elektroni: koliko jih manjka do osem. -/
def vezavnost (z : ℕ) : ℕ := 8 - z

/-- Enoatomni ion elementa z `z` zunanjimi elektroni. -/
def ion (z : ℕ) : Ion := { naboj := nabojIona z }
/-- Oksidni ion O²⁻. -/
def oksid : Ion := { naboj := nabojIona 6, o := 1 }
/-- Hidroksidni ion OH⁻. -/
def hidroksid : Ion := { naboj := -1, atomi := 2, o := 1, h := 1 }
/-- Nitratni ion NO₃⁻. -/
def nitrat : Ion := { naboj := -1, atomi := 4, o := 3 }
/-- Sulfatni ion SO₄²⁻. -/
def sulfat : Ion := { naboj := -2, atomi := 5, o := 4 }
/-- Fosfatni ion PO₄³⁻. -/
def fosfat : Ion := { naboj := -3, atomi := 5, o := 4 }
/-- Amonijev ion NH₄⁺. -/
def amonij : Ion := { naboj := 1, atomi := 5, h := 4 }

/-- Število atomov v formulski enoti iz `x` kationov in `y` anionov. -/
def steviloAtomov (k a : Ion) (x y : ℕ) : ℕ := x * k.atomi + y * a.atomi

/-- Križno pravilo: naboja `p` in `-q` dasta natanko indeksa `x = q` in `y = p`, okrajšana z največjim skupnim deliteljem.
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#krizno-pravilo
besedilo: »Formulo zato dobiš iz pravila: vsota nabojev v formulski enoti je 0. Hiter način je **križno pravilo**: velikost naboja enega iona postane indeks drugega, nato indeksa okrajšaš.« -/
theorem krizno_pravilo (k a : Ion) (p q : ℕ) (hp : 0 < p) (hq : 0 < q) (hk : k.naboj = p) (ha : a.naboj = -q) (x y : ℕ) :
    Enota k a x y ↔ x = q / Nat.gcd p q ∧ y = p / Nat.gcd p q := by
  have hg : 0 < Nat.gcd p q := Nat.gcd_pos_of_pos_left _ hp
  obtain ⟨p', hp'⟩ := Nat.gcd_dvd_left p q
  obtain ⟨q', hq'⟩ := Nat.gcd_dvd_right p q
  have e1 : p / Nat.gcd p q = p' := Nat.div_eq_of_eq_mul_right hg hp'
  have e2 : q / Nat.gcd p q = q' := Nat.div_eq_of_eq_mul_right hg hq'
  have hc : Nat.Coprime p' q' := by
    have := Nat.coprime_div_gcd_div_gcd hg
    rwa [e1, e2] at this
  have h0 : ((x : ℤ) * k.naboj + y * a.naboj = 0) ↔ x * p' = y * q' := by
    rw [hk, ha]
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

example := krizno_pravilo (ion 3) (ion 6) 3 2 (by norm_num) (by norm_num) (by decide) (by decide) 2 3

/-- Kloru (2, 8, 7) do okteta manjka en elektron.
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#klor-oktet
besedilo: »*Preizkus:* koliko elektronov manjka kloru (2, 8, 7) do okteta? *(Eden.)*« -/
theorem klor_oktet (n : ℕ) : 7 + n = 8 ↔ n = 1 := by omega

/-- Dušik (5 zunanjih elektronov) sprejme 8 - 5 = 3 elektrone: naboj je -3 in ne -5.
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#dusikov-naboj
besedilo: »Dušik iz 15. skupine dobi naboj $-(8 - 5) = -3$, ne $-5$: sprejme toliko elektronov, kolikor jih manjka do osem.« -/
theorem dusikov_naboj : nabojIona 5 = -(8 - 5) ∧ nabojIona 5 = -3 ∧ nabojIona 5 ≠ -5 ∧
    ∀ z : ℕ, 5 ≤ z → z ≤ 8 → nabojIona z = -((8 - z : ℕ) : ℤ) := by
  refine ⟨by decide, by decide, by decide, fun z h h' => ?_⟩
  interval_cases z <;> decide

example := dusikov_naboj.2.2.2 6 (by norm_num) (by norm_num)

/-- Kalcij (2 zunanja elektrona) naredi ion 2+, brom (7) ion 1−.
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#kalcij-brom
besedilo: »*Preizkus:* kakšen ion naredi kalcij in kakšen brom? *(Ca²⁺ in Br⁻.)*« -/
theorem kalcij_brom : nabojIona 2 = 2 ∧ nabojIona 7 = -1 := by decide

/-- Galij (3 zunanji) odda 3 elektrone, dušiku (5) manjkajo 3; naboja se izravnata natanko pri razmerju 1 : 1.
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#galijev-nitrid
besedilo: »Zdaj uganka iz uvoda. Galij odda 3 elektrone in je Ga³⁺. Dušiku do osmih manjkajo 3, zato je N³⁻. Naboja se izravnata že v razmerju 1 : 1:« -/
theorem galijev_nitrid (x y : ℕ) : nabojIona 3 = 3 ∧ nabojIona 5 = -3 ∧ (Enota (ion 3) (ion 5) x y ↔ x = 1 ∧ y = 1) := by
  refine ⟨by decide, by decide, ?_⟩
  simpa using krizno_pravilo (ion 3) (ion 5) 3 3 (by norm_num) (by norm_num) (by decide) (by decide) x y

/-- Vsota nabojev v enoti GaN je 0.
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#gan-naboj
besedilo: »$$1 \cdot (+3) + 1 \cdot (-3) = 0$$« -/
theorem gan_naboj : (1 : ℤ) * (ion 3).naboj + 1 * (ion 5).naboj = 1 * (3) + 1 * (-3) ∧ (1 : ℤ) * 3 + 1 * (-3) = 0 := by
  decide

/-- Premisli: Mg₂O₂ ima res naboj 0, a razmerje ni najmanjše: 2 : 2 je isto kot 1 : 1, formulska enota je MgO.
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#magnezijev-oksid
besedilo: »Formula ionske spojine pove najmanjše celoštevilsko razmerje ionov. Razmerje 2 : 2 je enako 1 : 1, zato pišemo MgO.« -/
theorem magnezijev_oksid (x y : ℕ) : (2 : ℤ) * (ion 2).naboj + 2 * oksid.naboj = 0 ∧ ¬ Enota (ion 2) oksid 2 2 ∧
    (2 / 2 : ℚ) = 1 / 1 ∧ (Enota (ion 2) oksid x y ↔ x = 1 ∧ y = 1) := by
  have h : ∀ x y, Enota (ion 2) oksid x y ↔ x = 1 ∧ y = 1 := fun x y => by
    simpa using krizno_pravilo (ion 2) oksid 2 2 (by norm_num) (by norm_num) (by decide) (by decide) x y
  exact ⟨by decide, by rw [h]; decide, by norm_num, h x y⟩

/-- Kalijev sulfid: K⁺ in S²⁻ dasta K₂S.
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#kalijev-sulfid
besedilo: »*Preizkus:* formula kalijevega sulfida? *(K⁺ in S²⁻, torej $\mathrm{K_2S}$.)*« -/
theorem kalijev_sulfid (x y : ℕ) : nabojIona 1 = 1 ∧ nabojIona 6 = -2 ∧ (Enota (ion 1) (ion 6) x y ↔ x = 2 ∧ y = 1) := by
  refine ⟨by decide, by decide, ?_⟩
  simpa using krizno_pravilo (ion 1) (ion 6) 1 2 (by norm_num) (by norm_num) (by decide) (by decide) x y

/-- Kalcijev hidroksid je Ca(OH)₂, aluminijev sulfat Al₂(SO₄)₃ (edini okrajšani razmerji z nabojem 0).
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#vecatomni-ioni
besedilo: »kalcijev hidroksid je $\mathrm{Ca(OH)_2}$, aluminijev sulfat $\mathrm{Al_2(SO_4)_3}$. Indeks za oklepajem množi vse v oklepaju.« -/
theorem vecatomni_ioni (x y : ℕ) : (Enota (ion 2) hidroksid x y ↔ x = 1 ∧ y = 2) ∧
    (Enota (ion 3) sulfat x y ↔ x = 2 ∧ y = 3) ∧ 2 * hidroksid.o = 2 ∧ 2 * hidroksid.h = 2 := by
  refine ⟨?_, ?_, by decide, by decide⟩
  · simpa using krizno_pravilo (ion 2) hidroksid 2 1 (by norm_num) (by norm_num) (by decide) (by decide) x y
  · simpa using krizno_pravilo (ion 3) sulfat 3 2 (by norm_num) (by norm_num) (by decide) (by decide) x y

/-- V Ca(NO₃)₂ je 3 · 2 = 6 atomov kisika.
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#nitrat-kisik
besedilo: »*Preizkus:* koliko atomov kisika je v $\mathrm{Ca(NO_3)_2}$? *($3 \cdot 2 = 6$.)*« -/
theorem nitrat_kisik (x y : ℕ) (h : Enota (ion 2) nitrat x y) : y * nitrat.o = 3 * 2 ∧ 3 * 2 = 6 := by
  have h1 : x = 1 ∧ y = 2 := by
    have := (krizno_pravilo (ion 2) nitrat 2 1 (by norm_num) (by norm_num) (by decide) (by decide) x y).1 h
    simpa using this
  rw [h1.2]; decide

example := nitrat_kisik 1 2 (by unfold Enota; decide)

/-- V FeCl₃ je naboj železa +3, zato železov(III) klorid.
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#zelezov-klorid
besedilo: »$\mathrm{FeCl_3}$ je železov(III) klorid« -/
theorem zelezov_klorid (q : ℤ) : 1 * q + 3 * (ion 7).naboj = 0 ↔ q = 3 := by
  rw [show (ion 7).naboj = -1 by decide]; omega

/-- V CuO oksidni ion O²⁻ zahteva Cu²⁺.
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#bakrov-oksid
besedilo: »*Preizkus:* kako se imenuje CuO? *(O²⁻ zahteva Cu²⁺: bakrov(II) oksid.)*« -/
theorem bakrov_oksid (q : ℤ) : oksid.naboj = -2 ∧ (1 * q + 1 * oksid.naboj = 0 ↔ q = 2) := by
  rw [show oksid.naboj = -2 by decide]; omega

/-- Vezavnost: toliko vezi, da skupaj z lastnimi zunanjimi elektroni pride do osem (za z ≤ 8).
besedilo-kratko: ves obrazec v svoji vrstici
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#vezavnost
besedilo: »$$v = 8 - z$$« -/
theorem vezavnost_obrazec (z v : ℕ) (hz : z ≤ 8) : z + v = 8 ↔ v = vezavnost z := by
  unfold vezavnost; omega

example := vezavnost_obrazec 6 2 (by norm_num)

/-- Kisik ima vezavnost 2, dušik 3, ogljik 4, vodiku do dveh manjka en elektron. Kisik v vodi: dve vezi in 6 - 2 = 4 elektroni v dveh
neveznih parih, skupaj 2 · 2 + 2 · 2 = 8 elektronov.
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#vezavnosti
besedilo: »Kisik ($z = 6$) ima vezavnost 2, dušik 3, ogljik 4. Vodik ima vezavnost 1, ker mu do dveh manjka en elektron. V molekuli vode ima kisik dve vezi in dva **nevezna** elektronska para, ki nista v nobeni vezi. Skupaj ima tako okoli sebe 8 elektronov:« -/
theorem vezavnosti : vezavnost 6 = 2 ∧ vezavnost 5 = 3 ∧ vezavnost 4 = 4 ∧ 2 - 1 = 1 ∧ (6 - vezavnost 6) / 2 = 2 ∧
    2 * vezavnost 6 + 2 * ((6 - vezavnost 6) / 2) = 8 := by decide

/-- Silicij (4 zunanji elektroni) z vodikom (vezavnost 1): `n` vodikov zasiti silicij natanko pri n = 4, torej SiH₄.
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#silan
besedilo: »$\mathrm{SiH_4}$ s štirimi veznimi pari. Silicij ima 4 zunanje elektrone kot ogljik, zato mu do okteta manjkajo 4 in naredi 4 vezi, natanko kot ogljik v metanu $\mathrm{CH_4}$.« -/
theorem silan (n : ℕ) : vezavnost 4 = 4 ∧ (n * 1 = vezavnost 4 ↔ n = 4) := by
  unfold vezavnost; omega

/-- Red vezi `b`: v CO₂ zasiti dve enaki vezi ogljik (4) in vsaka kisik (2) natanko pri b = 2; v N₂ je b = 3.
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#dvojna-trojna
besedilo: »V $\mathrm{CO_2}$ je ogljik z vsakim kisikom povezan z dvema skupnima paroma, v molekuli $\mathrm{N_2}$ sta atoma povezana s tremi.« -/
theorem dvojna_trojna (b : ℕ) : (2 * b = vezavnost 4 ∧ b = vezavnost 6 ↔ b = 2) ∧ (b = vezavnost 5 ↔ b = 3) := by
  unfold vezavnost; omega

/-- Dušik z vodikom: vezavnost 3, zato NH₃.
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#amonijak
besedilo: »*Preizkus:* formula spojine dušika z vodikom? *($\mathrm{NH_3}$, ker je vezavnost dušika 3.)*« -/
theorem amonijak (n : ℕ) : vezavnost 5 = 3 ∧ (n * 1 = vezavnost 5 ↔ n = 3) := by
  unfold vezavnost; omega

/-- Pogoj za formulsko enoto: vsota nabojev je `x · q₊ + y · q₋ = 0`; izpolnijo ga natanko večkratniki okrajšane formule.
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#vsota-nabojev
besedilo: »Vsota nabojev v formulski enoti je 0: $x \cdot q_+ + y \cdot q_- = 0$« -/
theorem vsota_nabojev (k a : Ion) (x y u v : ℕ) (h : Enota k a x y) (hk : 0 < k.naboj) :
    x * k.naboj + y * a.naboj = 0 ∧ (u * k.naboj + v * a.naboj = 0 ↔ ∃ m : ℕ, u = m * x ∧ v = m * y) := by
  obtain ⟨hx, hy, h0, hc⟩ := h
  refine ⟨h0, ?_, ?_⟩
  · intro h1
    have h2 : ((u : ℤ) * y - v * x) * k.naboj = 0 := by linear_combination (y : ℤ) * h1 - (v : ℤ) * h0
    have h3 : (u : ℤ) * y = v * x := by
      rcases mul_eq_zero.1 h2 with h | h
      · linarith
      · omega
    have h4 : u * y = v * x := by exact_mod_cast h3
    obtain ⟨m, hm⟩ : x ∣ u := hc.dvd_of_dvd_mul_right (Dvd.intro_left v h4.symm)
    refine ⟨m, by rw [hm, Nat.mul_comm], ?_⟩
    apply Nat.eq_of_mul_eq_mul_right hx
    rw [← h4, hm]; ring
  · rintro ⟨m, rfl, rfl⟩
    push_cast
    linear_combination (m : ℤ) * h0

example := vsota_nabojev (ion 3) (ion 6) 2 3 4 6 (by unfold Enota; decide) (by decide)

/-- Primer 1, korak 3: križno pravilo da indeks 2 pri aluminiju in 3 pri kisiku; 2 in 3 se ne okrajšata.
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#primer1-krizno
besedilo: »Križno pravilo: naboj kisika (2) postane indeks aluminija, naboj aluminija (3) indeks kisika. Okrajšati se ne da.« -/
theorem primer1_krizno (x y : ℕ) : (Enota (ion 3) oksid x y ↔ x = 2 ∧ y = 3) ∧ Nat.gcd 2 3 = 1 := by
  refine ⟨?_, by decide⟩
  simpa using krizno_pravilo (ion 3) oksid 3 2 (by norm_num) (by norm_num) (by decide) (by decide) x y

/-- Primer 1, korak 4: preverba naboja.
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#primer1-naboj
besedilo: »Preverimo naboj: $2 \cdot (+3) + 3 \cdot (-2) = 0$.« -/
theorem primer1_naboj : (2 : ℤ) * (ion 3).naboj + 3 * oksid.naboj = 2 * 3 + 3 * (-2) ∧ (2 : ℤ) * 3 + 3 * (-2) = 0 := by
  decide

/-- Primer 1, odgovor: Al₂O₃ je edina formulska enota iz Al³⁺ in O²⁻.
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#primer1-odgovor
besedilo: »Odgovor: aluminijev oksid ima formulo $\mathrm{Al_2O_3}$.« -/
theorem primer1_odgovor : ∃! p : ℕ × ℕ, Enota (ion 3) oksid p.1 p.2 :=
  ⟨(2, 3), (primer1_krizno 2 3).1.2 ⟨rfl, rfl⟩, fun p h => Prod.ext_iff.2 ((primer1_krizno p.1 p.2).1.1 h)⟩

/-- Primer 2, obrazec: `v = 8 - z` je število elektronov, ki manjkajo do osem.
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#primer2-obrazec
besedilo: »Vezavnost nekovine: $v = 8 - z$« -/
theorem primer2_obrazec (z : ℕ) (hz : z ≤ 8) : vezavnost z = 8 - z ∧ z + vezavnost z = 8 := by
  unfold vezavnost; omega

example := primer2_obrazec 5 (by norm_num)

/-- Primer 2, korak 2: vezavnost dušika je 3, fluora 1.
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#primer2-vezavnosti
besedilo: »Vezavnost dušika: $v = 8 - 5 = 3$. Vezavnost fluora: $v = 8 - 7 = 1$.« -/
theorem primer2_vezavnosti : vezavnost 5 = 8 - 5 ∧ vezavnost 5 = 3 ∧ vezavnost 7 = 8 - 7 ∧ vezavnost 7 = 1 := by decide

/-- Primer 2, korak 3: `n` fluorov (vsak ena vez) zasiti dušik natanko pri n = 3; skupni pari so trije.
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#primer2-pari
besedilo: »Dušik naredi tri vezi, vsako z enim fluorom, ki naredi samo eno. To se ujema s formulo: trije skupni elektronski pari.« -/
theorem primer2_pari (n : ℕ) : n * vezavnost 7 = vezavnost 5 ↔ n = 3 := by
  unfold vezavnost; omega

/-- Primer 3, obrazec: iz `x · q₊ + y · q₋ = 0` izrazimo naboj kationa, `q₊ = -y · q₋ / x` (x ≠ 0).
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#primer3-obrazec
besedilo: »$x \cdot q_+ + y \cdot q_- = 0$« -/
theorem primer3_obrazec (x y qp qm : ℚ) (hx : x ≠ 0) : x * qp + y * qm = 0 ↔ qp = -(y * qm) / x := by
  rw [eq_div_iff hx]
  constructor <;> intro h <;> linarith

example := primer3_obrazec 2 3 3 (-2) (by norm_num)

/-- Primer 3, korak 2: trije sulfati imajo skupaj naboj -6.
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#primer3-sulfati
besedilo: »Negativni naboj vseh sulfatov: $3 \cdot (-2) = -6$.« -/
theorem primer3_sulfati : (3 : ℤ) * sulfat.naboj = 3 * (-2) ∧ (3 : ℤ) * (-2) = -6 := by decide

/-- Primer 3, korak 3: dva železova iona s tremi sulfati dasta naboj 0 natanko pri 2 q = 6, torej q = +3.
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#primer3-zelezo
besedilo: »Dva železova iona morata skupaj prinesti $+6$, zato $2 \cdot q_+ = 6$ in $q_+ = +3$: železo je Fe³⁺.« -/
theorem primer3_zelezo (q : ℤ) : (2 * q + 3 * sulfat.naboj = 0 ↔ 2 * q = 6) ∧ (2 * q = 6 ↔ q = 3) := by
  rw [show sulfat.naboj = -2 by decide]; omega

/-- Primer 3, korak 5: v oklepaju je 1 + 4 = 5 atomov, v enoti Fe₂(SO₄)₃ pa 2 + 3 · 5 = 17.
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#primer3-atomi
besedilo: »Atomi: 2 železa, v oklepaju 1 žveplo in 4 kisiki, oklepaj trikrat: $2 + 3 \cdot 5 = 17$.« -/
theorem primer3_atomi : sulfat.atomi = 1 + 4 ∧ steviloAtomov { naboj := 3 } sulfat 2 3 = 2 + 3 * 5 ∧ 2 + 3 * 5 = 17 := by
  decide

/-- Primer 3, odgovor: v enoti iz dveh železovih in treh sulfatnih ionov je naboj železa 3+, atomov je 17.
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#primer3-odgovor
besedilo: »Odgovor: železo ima naboj $3+$, spojina je železov(III) sulfat, formulska enota ima 17 atomov.« -/
theorem primer3_odgovor (fe : Ion) (h1 : fe.atomi = 1) (h : Enota fe sulfat 2 3) :
    fe.naboj = 3 ∧ steviloAtomov fe sulfat 2 3 = 17 := by
  have h2 := h.2.2.1
  rw [show sulfat.naboj = -2 by decide] at h2
  push_cast at h2
  refine ⟨by omega, by rw [steviloAtomov, h1]; decide⟩

example := primer3_odgovor { naboj := 3 } rfl (by unfold Enota; decide)

/-- Primer 4, obrazec: pri znanih nabojih +2 in -3 pogoj `x · q₊ + y · q₋ = 0` pomeni 2x = 3y.
besedilo-kratko: ves obrazec v svoji vrstici
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#primer4-obrazec
besedilo: »$x \cdot q_+ + y \cdot q_- = 0$« -/
theorem primer4_obrazec (x y : ℕ) : x * (ion 2).naboj + y * fosfat.naboj = 0 ↔ 2 * x = 3 * y := by
  rw [show (ion 2).naboj = 2 by decide, show fosfat.naboj = -3 by decide]; omega

/-- Primer 4, korak 2: križno pravilo da indeks 3 pri kalciju in 2 pri fosfatu.
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#primer4-krizno
besedilo: »Križno pravilo: naboj fosfata (3) postane indeks kalcija, naboj kalcija (2) indeks fosfata.« -/
theorem primer4_krizno (x y : ℕ) : Enota (ion 2) fosfat x y ↔ x = 3 ∧ y = 2 := by
  simpa using krizno_pravilo (ion 2) fosfat 2 3 (by norm_num) (by norm_num) (by decide) (by decide) x y

/-- Primer 4, odgovor: Ca₃(PO₄)₂, naboj 3 · 2 + 2 · (-3) = 0, atomov 3 + 2 · 5 = 13.
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#primer4-odgovor
besedilo: »$\mathrm{Ca_3(PO_4)_2}$. Naboj: $3 \cdot (+2) + 2 \cdot (-3) = 0$. Atomi: $3 + 2 \cdot 5 = 13$.« -/
theorem primer4_odgovor (x y : ℕ) (h : Enota (ion 2) fosfat x y) : x = 3 ∧ y = 2 ∧
    x * (ion 2).naboj + y * fosfat.naboj = 3 * 2 + 2 * (-3) ∧ (3 * 2 + 2 * (-3) : ℤ) = 0 ∧
    steviloAtomov (ion 2) fosfat x y = 3 + 2 * 5 ∧ 3 + 2 * 5 = 13 := by
  obtain ⟨rfl, rfl⟩ := (primer4_krizno x y).1 h
  decide

example := primer4_odgovor 3 2 ((primer4_krizno 3 2).2 ⟨rfl, rfl⟩)

/-- Napaka »neokrajšana formula«: Mg₂O₂ in Ca₂O₂ nista formulski enoti; pri nabojih 2+ in 2− je edina enota 1 : 1.
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#napaka-neokrajsana
besedilo: »$\mathrm{Mg_2O_2}$ ali $\mathrm{Ca_2O_2}$. Ionska formula pove najmanjše razmerje ionov: MgO, CaO.« -/
theorem napaka_neokrajsana : ¬ Enota (ion 2) oksid 2 2 ∧ ∀ x y, Enota (ion 2) oksid x y ↔ x = 1 ∧ y = 1 :=
  ⟨(magnezijev_oksid 1 1).2.1, fun x y => (magnezijev_oksid x y).2.2.2⟩

/-- Napaka »pozabljen oklepaj«: v CaOH₂ bi bila en kisik in dva vodika; dva hidroksida imata dva kisika in dva vodika.
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#napaka-oklepaj
besedilo: »**Pozabljen oklepaj.** $\mathrm{CaOH_2}$ pomeni en kisik in dva vodika. Kalcijev hidroksid ima dva cela hidroksidna iona: $\mathrm{Ca(OH)_2}$. Indeks za oklepajem množi vse v njem.« -/
theorem napaka_oklepaj (x y : ℕ) (h : Enota (ion 2) hidroksid x y) :
    y = 2 ∧ y * hidroksid.o = 2 ∧ y * hidroksid.h = 2 ∧ y * hidroksid.o ≠ 1 := by
  obtain ⟨-, rfl⟩ := (vecatomni_ioni x y).1.1 h
  decide

example := napaka_oklepaj 1 2 (by unfold Enota; decide)

/-- Napaka »naboj iz števila elektronov«: dušik s 5 zunanjimi elektroni sprejme 3, naboj je -3 in ne -5.
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#napaka-naboj
besedilo: »»Dušik ima 5 zunanjih elektronov, zato je N⁵⁻.« Nekovina sprejme le toliko elektronov, kolikor jih manjka do osem: N³⁻.« -/
theorem napaka_naboj : 5 + 3 = 8 ∧ nabojIona 5 = -3 ∧ nabojIona 5 ≠ -5 := by decide

/-- Napaka »zamenjana indeksa«: Na⁺ in S²⁻ dasta Na₂S; NaS₂ ima vsoto nabojev -3.
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#napaka-indeksa
besedilo: »**Zamenjana indeksa.** Za natrijev sulfid napišeš $\mathrm{NaS_2}$. Indeks pri natriju mora biti naboj žvepla: Na⁺ dvakrat, S²⁻ enkrat, torej $\mathrm{Na_2S}$. Preveri z vsoto nabojev.« -/
theorem napaka_indeksa (x y : ℕ) : (Enota (ion 1) (ion 6) x y ↔ x = 2 ∧ y = 1) ∧
    (1 : ℤ) * (ion 1).naboj + 2 * (ion 6).naboj = -3 ∧ ¬ Enota (ion 1) (ion 6) 1 2 := by
  refine ⟨(kalijev_sulfid x y).2.2, by decide, ?_⟩
  rw [(kalijev_sulfid 1 2).2.2]; decide

/-- Povzetek: naboji ionov iz skupin 1, 2, 13 (1+, 2+, 3+) in 15, 16, 17 (3−, 2−, 1−).
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#povzetek-naboji
besedilo: »Kovine oddajo elektrone in so kationi (1. skupina 1+, 2. skupina 2+, 13. skupina 3+). Nekovine jih sprejmejo do osem in so anioni (15. 3−, 16. 2−, 17. 1−).« -/
theorem povzetek_naboji : nabojIona 1 = 1 ∧ nabojIona 2 = 2 ∧ nabojIona 3 = 3 ∧ nabojIona 5 = -3 ∧ nabojIona 6 = -2 ∧
    nabojIona 7 = -1 := by decide

/-- Povzetek: vezavnost `v = 8 - z` je po velikosti enaka naboju, ki bi ga nekovina dobila kot ion.
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#povzetek-vezavnost
besedilo: »Vezavnost $v = 8 - z$.« -/
theorem povzetek_vezavnost (z : ℕ) (h : 5 ≤ z) (h8 : z ≤ 8) : vezavnost z = 8 - z ∧ (vezavnost z : ℤ) = -nabojIona z := by
  interval_cases z <;> decide

example := povzetek_vezavnost 6 (by norm_num) (by norm_num)

/-- Sestavljanka: Mg²⁺ in Cl⁻ dasta MgCl₂; pri 3 in 2 je najmanjši skupni večkratnik 6 = 2 · 3 = 3 · 2, zato Al₂O₃.
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#sestavljanka
besedilo: »Mg²⁺ ima dve zarezi, vsak Cl⁻ en zobec: $\mathrm{MgCl_2}$. Pri Al³⁺ in O²⁻ je najmanjše skupno število 6: dva aluminijeva koščka (6 zarez) in trije kisikovi (6 zobcev), torej $\mathrm{Al_2O_3}$.« -/
theorem sestavljanka (x y : ℕ) : (Enota (ion 2) (ion 7) x y ↔ x = 1 ∧ y = 2) ∧ Nat.lcm 3 2 = 6 ∧ 2 * 3 = 6 ∧ 3 * 2 = 6 ∧
    (Enota (ion 3) oksid x y ↔ x = 2 ∧ y = 3) := by
  refine ⟨?_, by decide, by decide, by decide, (primer1_krizno x y).1⟩
  simpa using krizno_pravilo (ion 2) (ion 7) 2 1 (by norm_num) (by norm_num) (by decide) (by decide) x y

/-- Kisik ima dve »roki«, vodik eno: `n` vodikov zasiti en kisik natanko pri n = 2 (H₂O).
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#voda
besedilo: »Kisik ima dve roki, vodik eno: zato $\mathrm{H_2O}$« -/
theorem voda (n : ℕ) : vezavnost 6 = 2 ∧ (n * 1 = vezavnost 6 ↔ n = 2) := by
  unfold vezavnost; omega

/-- Kviz 1: dve dvojni vezi sta skupaj 4 vezi, toliko kot vezavnost ogljika 8 - 4 = 4 (in ne 2 soseda).
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#kviz1-stetje
besedilo: »Šteješ vezi, ne sosednjih atomov. Vsaka dvojna vez sta dve vezi, skupaj ima ogljik 4 vezi, kot pove $v = 8 - 4 = 4$.« -/
theorem kviz1_stetje : 2 * 2 = 4 ∧ vezavnost 4 = 8 - 4 ∧ vezavnost 4 = 4 ∧ vezavnost 4 ≠ 2 := by decide

/-- Kviz 1: ogljik ima 2 + 2 = 4 vezi, vsak kisik 2; oba sta zasičena.
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#kviz1
besedilo: »Dvojna črtica je dvojna vez, torej dva skupna elektronska para. Ogljik ima tako 4 vezi, vsak kisik 2.« -/
theorem kviz1 : 2 + 2 = vezavnost 4 ∧ vezavnost 4 = 4 ∧ 2 = vezavnost 6 := by decide

/-- Kviz 2, napačni odgovor 10: brez indeksa 3 je 5 + 5 = 10 atomov, prav je 3 · 5 = 15 v amonijevih ionih.
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#kviz2-indeks
besedilo: »Indeks 3 za oklepajem si izpustil. Pomnoži vse v oklepaju: $3 \cdot 5 = 15$ atomov amonijevih ionov.« -/
theorem kviz2_indeks : steviloAtomov amonij fosfat 1 1 = 10 ∧ 3 * amonij.atomi = 3 * 5 ∧ 3 * 5 = 15 := by decide

/-- Kviz 2, napačni odgovor 18: indeks 3 samo na vodiku da 1 + 3 · 4 + 5 = 18 (dušik bi štel enkrat namesto trikrat).
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#kviz2-vodik
besedilo: »Indeks 3 si uporabil samo na vodiku. Oklepaj pomeni, da se trikrat ponovi tudi dušik.« -/
theorem kviz2_vodik : (amonij.atomi - amonij.h) + 3 * amonij.h + fosfat.atomi = 18 ∧ amonij.atomi - amonij.h = 1 ∧
    steviloAtomov amonij fosfat 3 1 = 18 + 2 := by decide

/-- Kviz 2: (NH₄)₃PO₄ ima 3 · 5 + 5 = 20 atomov (3 : 1 je edino okrajšano razmerje z nabojem 0).
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#kviz2
besedilo: »Trije amonijevi ioni imajo $3 \cdot 5 = 15$ atomov, fosfat 5: skupaj $15 + 5 = 20$.« -/
theorem kviz2 (x y : ℕ) (h : Enota amonij fosfat x y) : x = 3 ∧ y = 1 ∧ x * amonij.atomi = 15 ∧ y * fosfat.atomi = 5 ∧
    steviloAtomov amonij fosfat x y = 15 + 5 ∧ 15 + 5 = 20 := by
  have h1 : x = 3 ∧ y = 1 := by
    have := (krizno_pravilo amonij fosfat 1 3 (by norm_num) (by norm_num) (by decide) (by decide) x y).1 h
    simpa using this
  obtain ⟨rfl, rfl⟩ := h1
  decide

example := kviz2 3 1 (by unfold Enota; decide)

/-- Kviz 3: kalcij z 2 zunanjima elektronoma ima naboj 2+.
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#kviz3-kalcij
besedilo: »Kalcij ima 2 zunanja elektrona in ju odda oba, zato je Ca²⁺. Ta korak je pravilen.« -/
theorem kviz3_kalcij : nabojIona 2 = 2 ∧ nabojIona 2 ≠ 1 := by decide

/-- Kviz 3: Ca²⁺ in OH⁻ dasta Ca(OH)₂, torej dva cela hidroksidna iona (2 O in 2 H, ne 1 O).
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#kviz3
besedilo: »$\mathrm{CaOH_2}$ bi pomenilo en kisik in dva vodika. Cel hidroksidni ion mora biti dvakrat, zato oklepaj: $\mathrm{Ca(OH)_2}$.« -/
theorem kviz3 (x y : ℕ) : (Enota (ion 2) hidroksid x y ↔ x = 1 ∧ y = 2) ∧ 2 * hidroksid.o = 2 ∧ 2 * hidroksid.o ≠ 1 ∧
    2 * hidroksid.h = 2 := ⟨(vecatomni_ioni x y).1, by decide, by decide, by decide⟩

/-- Kviz 5: LiO bi imel vsoto nabojev 1 - 2 = -1.
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#kviz5-lio
besedilo: »Naboja Li⁺ in O²⁻ se pri razmerju 1 : 1 ne izravnata: $+1 - 2 = -1$.« -/
theorem kviz5_lio : (1 : ℤ) * (ion 1).naboj + 1 * oksid.naboj = 1 - 2 ∧ (1 - 2 : ℤ) = -1 ∧ ¬ Enota (ion 1) oksid 1 1 := by
  refine ⟨by decide, by decide, fun h => absurd h.2.2.1 (by decide)⟩

/-- Kviz 5: en oksidni ion potrebuje dva litijeva; obratno razmerje (LiO₂) nima naboja 0.
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#kviz5-zamenjana
besedilo: »Indeksa sta zamenjana. Kisik potrebuje dva litijeva iona, ne obratno.« -/
theorem kviz5_zamenjana (n : ℕ) : (n * (ion 1).naboj + 1 * oksid.naboj = 0 ↔ n = 2) ∧
    (1 : ℤ) * (ion 1).naboj + 2 * oksid.naboj ≠ 0 := by
  rw [show (ion 1).naboj = 1 by decide, show oksid.naboj = -2 by decide]; omega

/-- Kviz 5: 2 · (+1) + 1 · (-2) = 0, edina formulska enota je Li₂O.
trditev: KEM-TEK-OS/kemijske-vezi-in-formule-spojin#kviz5
besedilo: »Li⁺ (1. skupina) in O²⁻ (16. skupina): $2 \cdot (+1) + 1 \cdot (-2) = 0$, torej $\mathrm{Li_2O}$.« -/
theorem kviz5 (x y : ℕ) : (2 : ℤ) * (ion 1).naboj + 1 * oksid.naboj = 2 * 1 + 1 * (-2) ∧ (2 * 1 + 1 * (-2) : ℤ) = 0 ∧
    (Enota (ion 1) oksid x y ↔ x = 2 ∧ y = 1) := by
  refine ⟨by decide, by decide, ?_⟩
  simpa using krizno_pravilo (ion 1) oksid 1 2 (by norm_num) (by norm_num) (by decide) (by decide) x y

end Evklid.Lekcije.KEM_TEK_OS.KemijskeVeziInFormuleSpojin
