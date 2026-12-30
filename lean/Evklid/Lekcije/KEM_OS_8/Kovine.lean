/-
vir: content/lessons/KEM-OS-8/kovine.md
sha256: 71432a6dd0a8fcc5a053c6ce92036d8586128a973061815eebe33a61bdf7217d
Model: formula snovi pove število atomov vsakega elementa, enačba je urejena, ko se števila atomov ujemajo; koeficienti so naravna števila.
Razporeditev elektronov po lupinah velja za prvih 20 elementov; atom kovine s številom zunanjih elektronov do 3 te odda. Ionska spojina je
`Enota`: vsota nabojev 0 v najmanjšem celem razmerju. Gostote (g/cm³) in tališča (°C) so podatki tabel; »težja od vode« pomeni gostoto nad 1.
Ni v Leanu: sijaj, kovnost, prevodnost, reaktivnost in njeno spreminjanje, da reakcije res potečejo, plavanje, barve plamena, uporaba,
varnost, imena, zgodbe, simulacija; »en elektron odda lažje« je izkustvo.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_OS_8.Kovine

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


/-- Število elektronov v ionu elementa z vrstnim številom `z` (pravilo lekcije). -/
def ionE (z : ℕ) : ℕ := if zunanji z ≤ 3 then z - zunanji z else z + (8 - zunanji z)

/-- Naboj iona elementa z vrstnim številom `z`. -/
def nabojIona (z : ℕ) : ℤ := z - ionE z

/-- Formulska enota iz `x` kationov z nabojem `k` in `y` anionov z nabojem `a`: vsota nabojev je 0, razmerje je okrajšano. -/
def Enota (k a : ℤ) (x y : ℕ) : Prop := 0 < x ∧ 0 < y ∧ x * k + y * a = 0 ∧ x.Coprime y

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

/-- Kemijski elementi, ki nastopajo v lekciji. -/
inductive El
  | H | O | Na | Mg | K | Ca

/-- Formula snovi: koliko atomov vsakega elementa je v enem delcu (molekuli ali formulski enoti). -/
abbrev Snov := El → ℕ

/-- Število atomov elementa `e` na eni strani enačbe s koeficienti. -/
def atomi (s : List (ℕ × Snov)) (e : El) : ℕ := (s.map fun p => p.1 * p.2 e).sum

/-- Enačba je urejena: vsak element ima na obeh straneh enako število atomov. -/
def Urejena (L D : List (ℕ × Snov)) : Prop := ∀ e, atomi L e = atomi D e

/-- Množina (mol) atomov elementa `e` v danih množinah snovi. -/
def molAtomov (s : List (ℝ × Snov)) (e : El) : ℝ := (s.map fun p => p.1 * (p.2 e : ℝ)).sum

/-- Porabljene množine `L` in nastale množine `D` ohranijo atome vsakega elementa. -/
def Ohranitev (L D : List (ℝ × Snov)) : Prop := ∀ e, molAtomov L e = molAtomov D e

/-- Natrij. -/
def Na : Snov | .Na => 1 | _ => 0
/-- Kalij. -/
def K : Snov | .K => 1 | _ => 0
/-- Magnezij. -/
def Mg : Snov | .Mg => 1 | _ => 0
/-- Kalcij. -/
def Ca : Snov | .Ca => 1 | _ => 0
/-- Vodik. -/
def H2 : Snov | .H => 2 | _ => 0
/-- Kisik. -/
def O2 : Snov | .O => 2 | _ => 0
/-- Voda. -/
def H2O : Snov | .H => 2 | .O => 1 | _ => 0
/-- Natrijev hidroksid. -/
def NaOH : Snov | .Na => 1 | .O => 1 | .H => 1 | _ => 0
/-- Kalijev hidroksid. -/
def KOH : Snov | .K => 1 | .O => 1 | .H => 1 | _ => 0
/-- Kalcijev hidroksid. -/
def CaOH2 : Snov | .Ca => 1 | .O => 2 | .H => 2 | _ => 0
/-- Magnezijev oksid. -/
def MgO : Snov | .Mg => 1 | .O => 1 | _ => 0

/-- Li, Na, K: gostote iz tabele so pod 1.
trditev: KEM-OS-8/kovine#gostote
besedilo: »Vsi trije imajo gostoto pod $1\,\mathrm{g/cm^3}$« -/
theorem gostote : (0.53 : ℝ) < 1 ∧ (0.97 : ℝ) < 1 ∧ (0.86 : ℝ) < 1 := by norm_num

/-- Natrij: tališče 97,8 °C je pod vreliščem vode 100 °C.
trditev: KEM-OS-8/kovine#talisce-natrij
besedilo: »natrij bi se stalil že v vreli vodi« -/
theorem talisce_natrij : (97.8 : ℝ) < 100 := by norm_num

/-- Gostote Li, Na, K niso urejene: natrij ima večjo od litija, kalij manjšo od natrija.
trditev: KEM-OS-8/kovine#gostota-vzorec
besedilo: »Gostota ne sledi vzorcu: kalij je lažji od natrija« -/
theorem gostota_vzorec : (0.53 : ℝ) < 0.97 ∧ (0.86 : ℝ) < 0.97 := by norm_num

/-- Atom Li, Na, K ima en zunanji elektron in po oddaji naboj 1+.
trditev: KEM-OS-8/kovine#alkalijske-naboj
besedilo: »Atom odda svoj edini zunanji elektron, zato je naboj iona $1+$« -/
theorem alkalijske_naboj : (zunanji 3 = 1 ∧ nabojIona 3 = 1) ∧ (zunanji 11 = 1 ∧ nabojIona 11 = 1) ∧
    zunanji 19 = 1 ∧ nabojIona 19 = 1 := by decide

/-- Natrij z vodo: enačba je urejena, vse rešitve so večkratniki 2, 2, 2, 1.
trditev: KEM-OS-8/kovine#natrij-voda
besedilo: »$$2\,\mathrm{Na} + 2\,\mathrm{H_2O} \rightarrow 2\,\mathrm{NaOH} + \mathrm{H_2}$$« -/
theorem natrij_voda : Urejena [(2, Na), (2, H2O)] [(2, NaOH), (1, H2)] ∧
    ∀ a b c d : ℕ, Urejena [(a, Na), (b, H2O)] [(c, NaOH), (d, H2)] ↔
      ∃ k : ℕ, a = 2 * k ∧ b = 2 * k ∧ c = 2 * k ∧ d = 1 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c d => ⟨fun h => ?_, ?_⟩⟩
  · have hH := h .H
    have hO := h .O
    have hNa := h .Na
    simp [atomi, Na, H2O, NaOH, H2] at hH hO hNa
    exact ⟨d / 1, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl, rfl⟩ e
    cases e <;> simp [atomi, Na, H2O, NaOH, H2] <;> ring

/-- Mg in Ca: gostoti sta nad 1, tališči 650 °C in 842 °C pri več sto stopinjah.
trditev: KEM-OS-8/kovine#druga-skupina
besedilo: »Obe sta težji od vode, talita se pri več sto stopinjah« -/
theorem druga_skupina : ((1 : ℝ) < 1.74 ∧ (1 : ℝ) < 1.55) ∧ 6 * 100 < 650 ∧ 8 * 100 < 842 := by norm_num

/-- Gorenje magnezija: urejena enačba, vse rešitve so večkratniki 2, 1, 2.
trditev: KEM-OS-8/kovine#magnezij-gori
besedilo: »Magnezij gori s slepeče belo svetlobo: $2\,\mathrm{Mg} + \mathrm{O_2} \rightarrow 2\,\mathrm{MgO}$.« -/
theorem magnezij_gori : Urejena [(2, Mg), (1, O2)] [(2, MgO)] ∧
    ∀ a b c : ℕ, Urejena [(a, Mg), (b, O2)] [(c, MgO)] ↔
      ∃ k : ℕ, a = 2 * k ∧ b = 1 * k ∧ c = 2 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c => ⟨fun h => ?_, ?_⟩⟩
  · have hO := h .O
    have hMg := h .Mg
    simp [atomi, Mg, O2, MgO] at hO hMg
    exact ⟨c / 2, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl⟩ e
    cases e <;> simp [atomi, Mg, O2, MgO] <;> ring

/-- Kalij ima en zunanji elektron, kalcij dva.
trditev: KEM-OS-8/kovine#kalij-kalcij
besedilo: »Kalij mora oddati le en zunanji elektron, kalcij pa dva« -/
theorem kalij_kalcij : zunanji 19 = 1 ∧ ionE 19 + 1 = 19 ∧ zunanji 20 = 2 ∧ ionE 20 + 2 = 20 := by decide

/-- Urejena enačba: enako atomov vsakega elementa; člen `k` molekul z indeksom `f e` prispeva k · i atomov.
trditev: KEM-OS-8/kovine#urejena
besedilo: »Urejena enačba ima na obeh straneh enako število atomov vsakega elementa. V členu jih preštejemo kot koeficient krat indeks: $N = k \cdot i$.« -/
theorem urejena (L D : List (ℕ × Snov)) (k : ℕ) (f : Snov) :
    (Urejena L D ↔ ∀ e, atomi L e = atomi D e) ∧ ∀ e, atomi [(k, f)] e = k * f e := by
  refine ⟨Iff.rfl, fun e => by simp [atomi]⟩

/-- Primer 1, korak 3: vodik levo 2, desno 1 + 2 = 3; levo je vedno sodo; z 2 KOH je desno 2 + 2 = 4, kar da 2 H₂O.
trditev: KEM-OS-8/kovine#primer1-vodik
besedilo: »Vodik: levo $2$ atoma, desno $1 + 2 = 3$. Levo je vodika vedno sodo število, saj ima vsaka molekula vode dva atoma. Zato liho število desno popravimo z $2\,\mathrm{KOH}$: desno je $2 + 2 = 4$ atomov $\mathrm{H}$, zato levo $2\,\mathrm{H_2O}$ ($2 \cdot 2 = 4$).« -/
theorem primer1_vodik : atomi [(1, K), (1, H2O)] .H = 2 ∧ atomi [(1, KOH), (1, H2)] .H = 1 + 2 ∧ 1 + 2 = 3 ∧
    (∀ a b : ℕ, Even (atomi [(a, K), (b, H2O)] .H)) ∧ atomi [(2, KOH), (1, H2)] .H = 2 + 2 ∧ 2 + 2 = 4 ∧
    ∀ a b : ℕ, atomi [(a, K), (b, H2O)] .H = 4 ↔ b = 2 := by
  refine ⟨rfl, rfl, rfl, fun a b => ?_, rfl, rfl, fun a b => ?_⟩
  · simp [atomi, K, H2O]
  · simp only [atomi, K, H2O, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]; omega

/-- Primer 1, korak 4: kalij 2 in 2, kisik 2 in 2.
trditev: KEM-OS-8/kovine#primer1-kalij
besedilo: »Kalij: desno $2$ atoma, zato levo $2\,\mathrm{K}$. Kisik: levo $2$, desno $2$.« -/
theorem primer1_kalij : (atomi [(2, K), (2, H2O)] .K = 2 ∧ atomi [(2, KOH), (1, H2)] .K = 2) ∧
    atomi [(2, K), (2, H2O)] .O = 2 ∧ atomi [(2, KOH), (1, H2)] .O = 2 := ⟨⟨rfl, rfl⟩, rfl, rfl⟩

/-- Primer 1: urejena enačba; vse rešitve so večkratniki 2, 2, 2, 1.
trditev: KEM-OS-8/kovine#primer1-enacba
besedilo: »Enačba: $2\,\mathrm{K} + 2\,\mathrm{H_2O} \rightarrow 2\,\mathrm{KOH} + \mathrm{H_2}$.« -/
theorem primer1_enacba : Urejena [(2, K), (2, H2O)] [(2, KOH), (1, H2)] ∧
    ∀ a b c d : ℕ, Urejena [(a, K), (b, H2O)] [(c, KOH), (d, H2)] ↔
      ∃ k : ℕ, a = 2 * k ∧ b = 2 * k ∧ c = 2 * k ∧ d = 1 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c d => ⟨fun h => ?_, ?_⟩⟩
  · have hH := h .H
    have hO := h .O
    have hK := h .K
    simp [atomi, K, H2O, KOH, H2] at hH hO hK
    exact ⟨d / 1, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl, rfl⟩ e
    cases e <;> simp [atomi, K, H2O, KOH, H2] <;> ring

/-- Kovine 2. skupine (Be, Mg, Ca) dajo ion 2+; z anionom naboja `-q` je vsota nabojev 0 natanko pri 2x = qy, formulska enota je ena sama.
trditev: KEM-OS-8/kovine#druga-ion
besedilo: »Kovina 2. skupine tvori ion $2+$. V formuli ionske spojine je vsota nabojev $0$.« -/
theorem druga_ion (q x y : ℕ) (hq : 0 < q) :
    (∀ z ∈ [4, 12, 20], skupina z = 2 ∧ nabojIona z = 2) ∧ ((x : ℤ) * 2 + y * (-q) = 0 ↔ x * 2 = y * q) ∧
      (Enota 2 (-q) x y ↔ x = q / Nat.gcd 2 q ∧ y = 2 / Nat.gcd 2 q) :=
  ⟨by decide, by constructor <;> intro h <;> [skip; zify at h] <;> [zify; skip] <;> linarith, by simpa using krizno 2 q (by norm_num) hq x y⟩

example := druga_ion 1 1 2 one_pos

/-- Primer 2: kalcij odda dva zunanja elektrona, ion je 2+.
trditev: KEM-OS-8/kovine#primer2-ion
besedilo: »Kalcij odda dva zunanja elektrona, nastane $\mathrm{Ca^{2+}}$.« -/
theorem primer2_ion : zunanji 20 = 2 ∧ ionE 20 + 2 = 20 ∧ nabojIona 20 = 2 := by decide

/-- Primer 2: na en Ca²⁺ gresta dva OH⁻; indeks 2 velja za celo skupino: v enoti sta 2 atoma O in 2 atoma H.
trditev: KEM-OS-8/kovine#primer2-formula
besedilo: »En ion $\mathrm{OH^-}$ izniči le en pozitivni naboj, zato potrebujemo dva: $\mathrm{Ca(OH)_2}$. Oklepaj pove, da indeks $2$ velja za celo skupino $\mathrm{OH}$.« -/
theorem primer2_formula (x y : ℕ) : (Enota 2 (-1) x y ↔ x = 1 ∧ y = 2) ∧ CaOH2 .O = 2 * 1 ∧ CaOH2 .H = 2 * 1 :=
  ⟨by simpa using krizno 2 1 (by norm_num) (by norm_num) x y, rfl, rfl⟩

/-- Primer 2: vodik desno 2 + 2 = 4.
trditev: KEM-OS-8/kovine#primer2-vodik
besedilo: »Vodik desno: $2$ v $\mathrm{Ca(OH)_2}$ in $2$ v $\mathrm{H_2}$, skupaj $2 + 2 = 4$.« -/
theorem primer2_vodik : CaOH2 .H = 2 ∧ H2 .H = 2 ∧ atomi [(1, CaOH2), (1, H2)] .H = 2 + 2 ∧ 2 + 2 = 4 := ⟨rfl, rfl, rfl, rfl⟩

/-- Primer 2: štetje kisika in kalcija.
trditev: KEM-OS-8/kovine#primer2-stetje
besedilo: »Levo potrebujemo $4$ atome vodika, zato $2\,\mathrm{H_2O}$. Kisik: levo $2$, desno $2$; kalcij: $1$ in $1$« -/
theorem primer2_stetje : (∀ b : ℕ, atomi [(1, Ca), (b, H2O)] .H = 4 ↔ b = 2) ∧
    (atomi [(1, Ca), (2, H2O)] .O = 2 ∧ atomi [(1, CaOH2), (1, H2)] .O = 2) ∧
    atomi [(1, Ca), (2, H2O)] .Ca = 1 ∧ atomi [(1, CaOH2), (1, H2)] .Ca = 1 := by
  refine ⟨fun b => ?_, ⟨rfl, rfl⟩, rfl, rfl⟩
  simp only [atomi, Ca, H2O, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]; omega

/-- Primer 2: urejena enačba, vse rešitve so večkratniki 1, 2, 1, 1.
trditev: KEM-OS-8/kovine#primer2-enacba
besedilo: »Enačba: $\mathrm{Ca} + 2\,\mathrm{H_2O} \rightarrow \mathrm{Ca(OH)_2} + \mathrm{H_2}$« -/
theorem primer2_enacba : Urejena [(1, Ca), (2, H2O)] [(1, CaOH2), (1, H2)] ∧
    ∀ a b c d : ℕ, Urejena [(a, Ca), (b, H2O)] [(c, CaOH2), (d, H2)] ↔
      ∃ k : ℕ, a = 1 * k ∧ b = 2 * k ∧ c = 1 * k ∧ d = 1 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c d => ⟨fun h => ?_, ?_⟩⟩
  · have hH := h .H
    have hO := h .O
    have hCa := h .Ca
    simp [atomi, Ca, H2O, CaOH2, H2] at hH hO hCa
    exact ⟨d / 1, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl, rfl⟩ e
    cases e <;> simp [atomi, Ca, H2O, CaOH2, H2] <;> ring

/-- Naboj iona je enak številu zunanjih elektronov: Li, Na, K 1+, Be, Mg, Ca 2+.
trditev: KEM-OS-8/kovine#napaka-naboj
besedilo: »naboj pa je enak številu zunanjih elektronov: 1. skupina $1+$, 2. skupina $2+$« -/
theorem napaka_naboj : (∀ z ∈ [3, 11, 19], skupina z = 1 ∧ nabojIona z = zunanji z ∧ nabojIona z = 1) ∧
    ∀ z ∈ [4, 12, 20], skupina z = 2 ∧ nabojIona z = zunanji z ∧ nabojIona z = 2 := by decide

example := napaka_naboj.1 11 (by decide)
example := napaka_naboj.2 12 (by decide)

/-- Neurejena enačba 2 K + H₂O → 2 KOH + H₂: vodika je levo 2, desno 4.
trditev: KEM-OS-8/kovine#napaka-neurejena
besedilo: »Marsikdo uredi le kalij: $2\,\mathrm{K} + \mathrm{H_2O} \rightarrow 2\,\mathrm{KOH} + \mathrm{H_2}$. Vodika je levo $2$, desno $4$« -/
theorem napaka_neurejena : atomi [(2, K), (1, H2O)] .H = 2 ∧ atomi [(2, KOH), (1, H2)] .H = 4 ∧
    ¬ Urejena [(2, K), (1, H2O)] [(2, KOH), (1, H2)] := by
  refine ⟨rfl, rfl, fun h => ?_⟩
  have h1 : (2 : ℕ) = 4 := h .H
  omega

/-- Vrstica tabele: zunanji elektroni 1 (Li, Na, K) in 2 (Be, Mg, Ca).
trditev: KEM-OS-8/kovine#tabela-zunanji
besedilo: »| Zunanji elektroni | 1 | 2 |« -/
theorem tabela_zunanji : (zunanji 3 = 1 ∧ zunanji 11 = 1 ∧ zunanji 19 = 1) ∧ zunanji 4 = 2 ∧ zunanji 12 = 2 ∧ zunanji 20 = 2 := by decide

/-- Vrstica tabele: naboj iona 1+ in 2+.
trditev: KEM-OS-8/kovine#tabela-naboj
besedilo: »| Naboj iona | $1+$ | $2+$ |« -/
theorem tabela_naboj : (nabojIona 3 = 1 ∧ nabojIona 11 = 1 ∧ nabojIona 19 = 1) ∧
    nabojIona 4 = 2 ∧ nabojIona 12 = 2 ∧ nabojIona 20 = 2 := by decide

/-- Kalij: število zunanjih elektronov je številka skupine 1.
trditev: KEM-OS-8/kovine#kalij-zunanji
besedilo: »Zunanjih elektronov je toliko, kot je številka skupine: $1$.« -/
theorem kalij_zunanji : skupina 19 = 1 ∧ zunanji 19 = skupina 19 := by decide

/-- Kalij: naboj iona 1+.
trditev: KEM-OS-8/kovine#kalij-naboj
besedilo: »Atom odda te elektrone, naboj iona je $1+$: $\mathrm{K^+}$.« -/
theorem kalij_naboj : ionE 19 + 1 = 19 ∧ nabojIona 19 = 1 := by decide

/-- Magnezij: 2+, z ionom Cl⁻ edina formulska enota MgCl₂.
trditev: KEM-OS-8/kovine#mgcl2
besedilo: »Pri magneziju (2. skupina) nastane $\mathrm{Mg^{2+}}$. Kloridni ion $\mathrm{Cl^-}$ ima naboj $1-$, zato ion $\mathrm{Mg^{2+}}$ potrebuje dva: $\mathrm{MgCl_2}$.« -/
theorem mgcl2 (x y : ℕ) : skupina 12 = 2 ∧ nabojIona 12 = 2 ∧ nabojIona 17 = -1 ∧
    (Enota (nabojIona 12) (nabojIona 17) x y ↔ x = 1 ∧ y = 2) := by
  have h2 : nabojIona 12 = 2 := by decide
  have h3 : nabojIona 17 = -1 := by decide
  rw [h2, h3]
  exact ⟨by decide, rfl, rfl, by simpa using krizno 2 1 (by norm_num) (by norm_num) x y⟩

/-- Trije atomi kalcija oddajo 6 elektronov, trije atomi kalija 3.
trditev: KEM-OS-8/kovine#trije-atomi
besedilo: »Trije atomi kalcija oddajo $3 \cdot 2 = 6$ elektronov, trije atomi kalija pa $3 \cdot 1 = 3$« -/
theorem trije_atomi : 3 * zunanji 20 = 3 * 2 ∧ 3 * 2 = 6 ∧ 3 * zunanji 19 = 3 * 1 ∧ 3 * 1 = 3 := by decide

/-- Ioni 2. skupine imajo 2+, alkalijske kovine (Li, Na, K) z enim zunanjim elektronom 1+.
trditev: KEM-OS-8/kovine#kviz-naboj
besedilo: »Naboj $2+$ imajo ioni 2. skupine. Alkalijske kovine imajo en zunanji elektron, zato $1+$.« -/
theorem kviz_naboj : (nabojIona 4 = 2 ∧ nabojIona 12 = 2 ∧ nabojIona 20 = 2) ∧
    (zunanji 3 = 1 ∧ zunanji 11 = 1 ∧ zunanji 19 = 1) ∧ nabojIona 3 = 1 ∧ nabojIona 11 = 1 ∧ nabojIona 19 = 1 := by decide

/-- Šest atomov natrija: enačba je urejena natanko pri 6 molekulah vode, 6 NaOH in 3 molekulah H₂.
trditev: KEM-OS-8/kovine#kviz-sest
besedilo: »Dva atoma natrija dasta eno molekulo $\mathrm{H_2}$. Šest atomov je trikrat po dva, zato nastanejo $3$ molekule.« -/
theorem kviz_sest (b c d : ℕ) :
    (Urejena [(6, Na), (b, H2O)] [(c, NaOH), (d, H2)] ↔ b = 6 ∧ c = 6 ∧ d = 3) ∧ 6 = 3 * 2 := by
  refine ⟨?_, rfl⟩
  rw [natrij_voda.2]
  constructor
  · rintro ⟨k, h1, h2, h3, h4⟩; omega
  · rintro ⟨h1, h2, h3⟩; exact ⟨3, by omega⟩

/-- Napačen odgovor 6: po enačbi je na 2 atoma natrija ena molekula vodika, vsak atom ne da svoje.
trditev: KEM-OS-8/kovine#kviz-vsak-svojo
besedilo: »Po enačbi dva atoma dasta eno.« -/
theorem kviz_vsak_svojo (b c d : ℕ) : Urejena [(2, Na), (b, H2O)] [(c, NaOH), (d, H2)] ↔ b = 2 ∧ c = 2 ∧ d = 1 := by
  rw [natrij_voda.2]
  constructor
  · rintro ⟨k, h1, h2, h3, h4⟩; omega
  · rintro ⟨h1, h2, h3⟩; exact ⟨1, by omega⟩

/-- Ion 1+ potrebuje en OH⁻, ion 2+ dva.
trditev: KEM-OS-8/kovine#kviz-koh
besedilo: »Kalij ima ion $1+$, zato zadošča en $\mathrm{OH^-}$. Dva potrebuje ion $2+$, na primer kalcijev.« -/
theorem kviz_koh (x y : ℕ) : nabojIona 19 = 1 ∧ (Enota 1 (-1) x y ↔ x = 1 ∧ y = 1) ∧
    nabojIona 20 = 2 ∧ (Enota 2 (-1) x y ↔ x = 1 ∧ y = 2) :=
  ⟨by decide, by simpa using krizno 1 1 (by norm_num) (by norm_num) x y, by decide,
    by simpa using krizno 2 1 (by norm_num) (by norm_num) x y⟩

/-- Pred vodo manjka 2: pri 2 K, 2 KOH in 1 H₂ je enačba urejena natanko z 2 molekulama vode.
trditev: KEM-OS-8/kovine#kviz-manjka
besedilo: »Pred vodo manjka $2$: $2\,\mathrm{K} + 2\,\mathrm{H_2O} \rightarrow 2\,\mathrm{KOH} + \mathrm{H_2}$« -/
theorem kviz_manjka (b : ℕ) : Urejena [(2, K), (b, H2O)] [(2, KOH), (1, H2)] ↔ b = 2 := by
  rw [primer1_enacba.2]
  constructor
  · rintro ⟨k, h1, h2, h3, h4⟩; omega
  · rintro h; exact ⟨1, by omega⟩

/-- Magnezij je v 3. periodi in 2. skupini; dva zunanja elektrona, zato 2+ in ne 3+.
trditev: KEM-OS-8/kovine#kviz-perioda
besedilo: »Naboj iona določa skupina, ne perioda. Magnezij ima dva zunanja elektrona, zato $\mathrm{Mg^{2+}}$.« -/
theorem kviz_perioda : perioda 12 = 3 ∧ skupina 12 = 2 ∧ zunanji 12 = 2 ∧ nabojIona 12 = 2 := by decide

/-- Natrij se tali pri nižji temperaturi kot magnezij.
trditev: KEM-OS-8/kovine#kviz-talisci
besedilo: »Natrij se tali pri $97{,}8\,^\circ\mathrm{C}$, magnezij pri $650\,^\circ\mathrm{C}$« -/
theorem kviz_talisci : (97.8 : ℝ) < 650 := by norm_num

end Evklid.Lekcije.KEM_OS_8.Kovine
