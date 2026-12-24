/-
vir: content/lessons/KEM-OS-8/nevtralizacija-in-soli.md
sha256: 40afc7f44591169a05b33a575e51f41cf5e8903ff89cf52c70d602588fc093b0
Model: formula snovi je preslikava elementov v število atomov (ioni enako, naboj posebej); enačba je urejena, če je na obeh straneh enako
atomov vsakega elementa. Sol je `Enota k a x y`: `x` kationov z nabojem `k` in `y` anionov z nabojem `a`, vsota nabojev 0, razmerje
okrajšano. Pri kapljanju je `h` množina H⁺ in `o` množina OH⁻; vežeta se 1 : 1, ostanek določa, ali je raztopina kisla ali bazična.
Poraba kisline (kapljice, apneno mleko) je premo sorazmerna s količino baze oziroma odpadne vode.
Ni v Leanu: da reakcije potečejo in segrejejo raztopino, pH in barve, na katere ione snovi razpadejo ter naboji anionov (podatki), imena
soli, šibke kisline, poskusi, simulacija, risba, uporaba snovi.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_OS_8.NevtralizacijaInSoli

/-- Kemijski elementi, ki nastopajo v lekciji. -/
inductive El
  | H | N | O | Na | S | Cl | K | Ca | Zn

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

/-- Vodikov ion H⁺. -/
def Hp : Snov | .H => 1 | _ => 0
/-- Hidroksidni ion OH⁻. -/
def OH : Snov | .O => 1 | .H => 1 | _ => 0
/-- Oksonijev ion H₃O⁺. -/
def H3O : Snov | .H => 3 | .O => 1 | _ => 0
/-- Voda H₂O. -/
def H2O : Snov | .H => 2 | .O => 1 | _ => 0
/-- Skupina H₄O₂ (napačen zapis dveh molekul vode). -/
def H4O2 : Snov | .H => 4 | .O => 2 | _ => 0
/-- Klorovodikova kislina HCl. -/
def HCl : Snov | .H => 1 | .Cl => 1 | _ => 0
/-- Žveplova kislina H₂SO₄. -/
def H2SO4 : Snov | .H => 2 | .S => 1 | .O => 4 | _ => 0
/-- Dušikova kislina HNO₃. -/
def HNO3 : Snov | .H => 1 | .N => 1 | .O => 3 | _ => 0
/-- Natrijev hidroksid NaOH. -/
def NaOH : Snov | .Na => 1 | .O => 1 | .H => 1 | _ => 0
/-- Kalijev hidroksid KOH. -/
def KOH : Snov | .K => 1 | .O => 1 | .H => 1 | _ => 0
/-- Kalcijev hidroksid Ca(OH)₂. -/
def CaOH2 : Snov | .Ca => 1 | .O => 2 | .H => 2 | _ => 0
/-- Natrijev klorid NaCl. -/
def NaCl : Snov | .Na => 1 | .Cl => 1 | _ => 0
/-- Kalijev sulfat K₂SO₄. -/
def K2SO4 : Snov | .K => 2 | .S => 1 | .O => 4 | _ => 0
/-- Natrijev sulfat Na₂SO₄. -/
def Na2SO4 : Snov | .Na => 2 | .S => 1 | .O => 4 | _ => 0
/-- Kalijev nitrat KNO₃. -/
def KNO3 : Snov | .K => 1 | .N => 1 | .O => 3 | _ => 0
/-- Kalcijev klorid CaCl₂. -/
def CaCl2 : Snov | .Ca => 1 | .Cl => 2 | _ => 0
/-- Cink Zn. -/
def Zn : Snov | .Zn => 1 | _ => 0
/-- Cinkov klorid ZnCl₂. -/
def ZnCl2 : Snov | .Zn => 1 | .Cl => 2 | _ => 0
/-- Vodik H₂. -/
def H2 : Snov | .H => 2 | _ => 0
/-- Natrij Na. -/
def Na : Snov | .Na => 1 | _ => 0
/-- Klor Cl₂. -/
def Cl2 : Snov | .Cl => 2 | _ => 0

/-- Nevtralizacija H⁺ + OH⁻ → H₂O: ohranijo se atomi in naboj (+1 - 1 = 0).
trditev: KEM-OS-8/nevtralizacija-in-soli#nevtralizacija
besedilo: »$$\mathrm{H^+ + OH^- \longrightarrow H_2O}$$« -/
theorem nevtralizacija : Urejena [(1, Hp), (1, OH)] [(1, H2O)] ∧ (1 + (-1) : ℤ) = 0 := ⟨by intro e; cases e <;> rfl, by norm_num⟩

/-- Sulfatni ion: iz nevtralne H₂SO₄ z oddajo dveh H⁺ ostane naboj 2−.
trditev: KEM-OS-8/nevtralizacija-in-soli#sulfat
besedilo: »sulfatni ion $\mathrm{SO_4^{2-}}$, ki ima naboj $2-$, ker je kislina oddala dva iona $\mathrm{H^+}$« -/
theorem sulfat (q : ℤ) : H2SO4 .H = 2 ∧ (q + H2SO4 .H * 1 = 0 ↔ q = -2) := by
  have h : H2SO4 .H = 2 := rfl
  rw [h]; exact ⟨rfl, by push_cast; omega⟩

/-- Kalcijev sulfat: križno pravilo da 2 : 2, okrajšano 1 : 1; preverjanje 1 · 2 + 1 · (-2) = 0.
trditev: KEM-OS-8/nevtralizacija-in-soli#krizno-pravilo
besedilo: »naboj enega iona postane indeks drugega, nato indeksa skrajšaš na najmanjše celo razmerje ($\mathrm{Ca^{2+}}$ + $\mathrm{SO_4^{2-}}$ → $\mathrm{Ca_2(SO_4)_2}$ → okrajšamo → $\mathrm{CaSO_4}$, en ion na en ion). Na koncu preveri vsoto nabojev: $1 \cdot 2 + 1 \cdot (-2) = 0$.« -/
theorem krizno_pravilo (p q : ℕ) (hp : 0 < p) (hq : 0 < q) (x y : ℕ) :
    (Enota p (-q) x y ↔ x = q / Nat.gcd p q ∧ y = p / Nat.gcd p q) ∧ ¬ Enota 2 (-2) 2 2 ∧ Enota 2 (-2) 1 1 ∧
      (1 * 2 + 1 * (-2) : ℤ) = 0 := by
  refine ⟨krizno p q hp hq x y, ?_⟩; unfold Enota; decide

example := krizno_pravilo 2 2 (by norm_num) (by norm_num) 1 1

/-- `h` ionov H⁺ in `o` ionov OH⁻ se brez ostanka porabi natanko pri h = o; takrat nastane prav toliko molekul vode.
trditev: KEM-OS-8/nevtralizacija-in-soli#vsak-svojega
besedilo: »vsak $\mathrm{H^+}$ iz kisline potrebuje svoj $\mathrm{OH^-}$ iz baze in z njim naredi eno molekulo vode.« -/
theorem vsak_svojega (h o v : ℕ) : Urejena [(h, Hp), (o, OH)] [(v, H2O)] ↔ o = h ∧ v = h := by
  constructor
  · intro u
    have h1 := u .H
    have h2 := u .O
    simp [atomi, Hp, OH, H2O] at h1 h2; omega
  · rintro ⟨rfl, rfl⟩ e; cases e <;> simp [atomi, Hp, OH, H2O] <;> ring

/-- Prebitek: pri enakih množinah H⁺ in OH⁻ ne ostane nič, sicer ostane natanko tisto, česar je več.
trditev: KEM-OS-8/nevtralizacija-in-soli#prebitek
besedilo: »Če katere od njiju dodamo preveč, ostane v prebitku in raztopina je kisla ali bazična.« -/
theorem prebitek (h o r : ℝ) (hr : r = min h o) : (h - r = 0 ∧ o - r = 0 ↔ h = o) ∧ (0 < h - r ↔ o < h) ∧ (0 < o - r ↔ h < o) := by
  subst hr
  rcases le_total h o with h1 | h1
  · rw [min_eq_left h1]
    refine ⟨⟨fun ⟨_, h2⟩ => by linarith, fun h2 => by constructor <;> linarith⟩, ⟨fun h2 => by linarith, fun h2 => by linarith⟩,
      ⟨fun h2 => by linarith, fun h2 => by linarith⟩⟩
  · rw [min_eq_right h1]
    refine ⟨⟨fun ⟨h2, _⟩ => by linarith, fun h2 => by constructor <;> linarith⟩, ⟨fun h2 => by linarith, fun h2 => by linarith⟩,
      ⟨fun h2 => by linarith, fun h2 => by linarith⟩⟩

example := prebitek 2 3 2 (by norm_num)

/-- Primer 1: Na⁺ in Cl⁻ dasta edino okrajšano razmerje 1 : 1, NaCl.
trditev: KEM-OS-8/nevtralizacija-in-soli#primer1-sol
besedilo: »Ostaneta $\mathrm{Na^+}$ in $\mathrm{Cl^-}$, ki imata naboja $+1$ in $-1$, zato je formula soli $\mathrm{NaCl}$« -/
theorem primer1_sol (x y : ℕ) : Enota 1 (-1) x y ↔ x = 1 ∧ y = 1 := by simpa using krizno 1 1 one_pos one_pos x y

/-- Primer 1: urejena enačba, najmanjši celi koeficienti so vsi 1.
trditev: KEM-OS-8/nevtralizacija-in-soli#primer1-enacba
besedilo: »Enačba: $\mathrm{HCl + NaOH \longrightarrow NaCl + H_2O}$.« -/
theorem primer1_enacba : Urejena [(1, HCl), (1, NaOH)] [(1, NaCl), (1, H2O)] ∧
    ∀ a b c d : ℕ, Urejena [(a, HCl), (b, NaOH)] [(c, NaCl), (d, H2O)] ↔
      ∃ k : ℕ, a = 1 * k ∧ b = 1 * k ∧ c = 1 * k ∧ d = 1 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c d => ⟨fun h => ?_, ?_⟩⟩
  · have hH := h .H
    have hO := h .O
    have hNa := h .Na
    have hCl := h .Cl
    simp [atomi, HCl, NaOH, NaCl, H2O] at hH hO hNa hCl
    exact ⟨d / 1, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl, rfl⟩ e
    cases e <;> simp [atomi, HCl, NaOH, NaCl, H2O] <;> ring

/-- Primer 1: vodik 1 + 1 = 2 levo in 2 desno, Na, Cl in O po en na vsaki strani.
trditev: KEM-OS-8/nevtralizacija-in-soli#primer1-stetje
besedilo: »Preverimo vodik: levo $1 + 1 = 2$ atoma, desno $2$ atoma v vodi. Tudi $\mathrm{Na}$, $\mathrm{Cl}$ in $\mathrm{O}$ so po en na vsaki strani.« -/
theorem primer1_stetje : HCl .H + NaOH .H = 1 + 1 ∧ H2O .H = 2 ∧
    (HCl .Na + NaOH .Na = 1 ∧ NaCl .Na + H2O .Na = 1) ∧ (HCl .Cl + NaOH .Cl = 1 ∧ NaCl .Cl + H2O .Cl = 1) ∧
    HCl .O + NaOH .O = 1 ∧ NaCl .O + H2O .O = 1 := ⟨rfl, rfl, ⟨rfl, rfl⟩, ⟨rfl, rfl⟩, rfl, rfl⟩

/-- Primer 1, odgovor: enačba je urejena s samimi koeficienti 1.
trditev: KEM-OS-8/nevtralizacija-in-soli#primer1
besedilo: »Odgovor: nastane natrijev klorid, enačba je urejena že s koeficienti $1$.« -/
theorem primer1 : Urejena [(1, HCl), (1, NaOH)] [(1, NaCl), (1, H2O)] := primer1_enacba.1

/-- Primer 2: K⁺ in SO₄²⁻ dasta K₂SO₄, 2 · 1 + 1 · (-2) = 0.
trditev: KEM-OS-8/nevtralizacija-in-soli#primer2-sol
besedilo: »Kation baze je $\mathrm{K^+}$, anion kisline $\mathrm{SO_4^{2-}}$. Po križnem pravilu: $\mathrm{K_2SO_4}$, kalijev sulfat. Preverba: $2 \cdot 1 + 1 \cdot (-2) = 0$.« -/
theorem primer2_sol (x y : ℕ) : (Enota 1 (-2) x y ↔ x = 2 ∧ y = 1) ∧ (2 * 1 + 1 * (-2) : ℤ) = 0 :=
  ⟨by simpa using krizno 1 2 (by norm_num) (by norm_num) x y, by norm_num⟩

/-- Primer 2: dva H⁺ zahtevata dva KOH, nastaneta dve molekuli vode (edina rešitev pri eni H₂SO₄).
trditev: KEM-OS-8/nevtralizacija-in-soli#primer2-koeficienta
besedilo: »Kislina ima dva vodika, torej odda dva iona $\mathrm{H^+}$. Za vsakega potrebujemo en $\mathrm{OH^-}$, zato pišemo $2\,\mathrm{KOH}$. Nastaneta dve molekuli vode.« -/
theorem primer2_koeficienta (k v : ℕ) : H2SO4 .H = 2 ∧ KOH .O = 1 ∧ (Urejena [(1, H2SO4), (k, KOH)] [(1, K2SO4), (v, H2O)] ↔ k = 2 ∧ v = 2) := by
  refine ⟨rfl, rfl, fun h => ?_, ?_⟩
  · have h1 := h .K
    have h2 := h .H
    simp [atomi, H2SO4, KOH, K2SO4, H2O] at h1 h2; omega
  · rintro ⟨rfl, rfl⟩ e; cases e <;> rfl

/-- Primer 2: urejena enačba z najmanjšimi celimi koeficienti.
trditev: KEM-OS-8/nevtralizacija-in-soli#primer2-enacba
besedilo: »Enačba: $\mathrm{H_2SO_4 + 2\,KOH \longrightarrow K_2SO_4 + 2\,H_2O}$.« -/
theorem primer2_enacba : Urejena [(1, H2SO4), (2, KOH)] [(1, K2SO4), (2, H2O)] ∧
    ∀ a b c d : ℕ, Urejena [(a, H2SO4), (b, KOH)] [(c, K2SO4), (d, H2O)] ↔
      ∃ k : ℕ, a = 1 * k ∧ b = 2 * k ∧ c = 1 * k ∧ d = 2 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c d => ⟨fun h => ?_, ?_⟩⟩
  · have hH := h .H
    have hS := h .S
    have hO := h .O
    have hK := h .K
    simp [atomi, H2SO4, KOH, K2SO4, H2O] at hH hS hO hK
    exact ⟨d / 2, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl, rfl⟩ e
    cases e <;> simp [atomi, H2SO4, KOH, K2SO4, H2O] <;> ring

/-- Primer 2: kisik 4 + 2 · 1 = 6 na obeh straneh, vodik 2 + 2 = 4 in 2 · 2 = 4, kalij 2, žveplo 1.
trditev: KEM-OS-8/nevtralizacija-in-soli#primer2-stetje
besedilo: »Štejemo kisik: levo $4 + 2 \cdot 1 = 6$, desno $4 + 2 \cdot 1 = 6$. Vodik: levo $2 + 2 = 4$, desno $2 \cdot 2 = 4$. Kalij $2$ in žveplo $1$ se tudi ujemata.« -/
theorem primer2_stetje : (atomi [(1, H2SO4), (2, KOH)] .O = 4 + 2 * 1 ∧ atomi [(1, K2SO4), (2, H2O)] .O = 4 + 2 * 1 ∧ 4 + 2 * 1 = 6) ∧
    (atomi [(1, H2SO4), (2, KOH)] .H = 2 + 2 ∧ atomi [(1, K2SO4), (2, H2O)] .H = 2 * 2 ∧ 2 + 2 = 4 ∧ 2 * 2 = 4) ∧
    (atomi [(1, H2SO4), (2, KOH)] .K = 2 ∧ atomi [(1, K2SO4), (2, H2O)] .K = 2) ∧
    atomi [(1, H2SO4), (2, KOH)] .S = 1 ∧ atomi [(1, K2SO4), (2, H2O)] .S = 1 := by
  refine ⟨⟨rfl, rfl, rfl⟩, ⟨rfl, rfl, rfl, rfl⟩, ⟨rfl, rfl⟩, rfl, rfl⟩

/-- Primer 3: apneno mleko je premo sorazmerno z odpadno vodo: iz 8 mL na 20 mL sledi `V_b = V_k · 8/20`.
trditev: KEM-OS-8/nevtralizacija-in-soli#primer3-obrazec
besedilo: »$V_\mathrm{b} = V_\mathrm{k} \cdot \dfrac{8\,\mathrm{mL}}{20\,\mathrm{mL}}$ (premo sorazmerje)« -/
theorem primer3_obrazec (k Vk Vb : ℝ) (h1 : 8 = k * 20) (h2 : Vb = k * Vk) : Vb = Vk * (8 / 20) := by
  have : k = 8 / 20 := by linarith
  rw [h2, this]; ring

example := primer3_obrazec 0.4 500 200 (by norm_num) (by norm_num)

/-- Primer 3: Ca²⁺ in Cl⁻ dasta CaCl₂.
trditev: KEM-OS-8/nevtralizacija-in-soli#primer3-sol
besedilo: »Kation $\mathrm{Ca^{2+}}$, anion $\mathrm{Cl^-}$, sol je $\mathrm{CaCl_2}$, kalcijev klorid.« -/
theorem primer3_sol (x y : ℕ) : Enota 2 (-1) x y ↔ x = 1 ∧ y = 2 := by simpa using krizno 2 1 (by norm_num) (by norm_num) x y

/-- Primer 3: Ca(OH)₂ z dvema OH potrebuje dva HCl; nastaneta dve molekuli vode; koeficienti 2, 1, 1, 2 so najmanjši celi.
trditev: KEM-OS-8/nevtralizacija-in-soli#primer3-enacba
besedilo: »Baza ima dve skupini $\mathrm{OH}$, kislina en vodik. Zato potrebujemo $2\,\mathrm{HCl}$ in nastaneta dve molekuli vode: $\mathrm{2\,HCl + Ca(OH)_2 \longrightarrow CaCl_2 + 2\,H_2O}$.« -/
theorem primer3_enacba : Urejena [(2, HCl), (1, CaOH2)] [(1, CaCl2), (2, H2O)] ∧
    ∀ a b c d : ℕ, Urejena [(a, HCl), (b, CaOH2)] [(c, CaCl2), (d, H2O)] ↔
      ∃ k : ℕ, a = 2 * k ∧ b = 1 * k ∧ c = 1 * k ∧ d = 2 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c d => ⟨fun h => ?_, ?_⟩⟩
  · have hH := h .H
    have hO := h .O
    have hCl := h .Cl
    have hCa := h .Ca
    simp [atomi, HCl, CaOH2, CaCl2, H2O] at hH hO hCl hCa
    exact ⟨d / 2, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl, rfl⟩ e
    cases e <;> simp [atomi, HCl, CaOH2, CaCl2, H2O] <;> ring

/-- Primer 3: razmerje 8 / 20 = 0,4; na 1 L odpadne vode 0,4 L apnenega mleka.
trditev: KEM-OS-8/nevtralizacija-in-soli#primer3-razmerje
besedilo: »Razmerje iz poskusa: $\dfrac{8}{20} = 0{,}4$. Na vsak liter odpadne vode potrebujejo $0{,}4\,\mathrm{L}$ apnenega mleka.« -/
theorem primer3_razmerje (k : ℝ) (h : 8 = k * 20) : (8 / 20 : ℝ) = 0.4 ∧ k * 1 = 0.4 := by
  refine ⟨by norm_num, by linarith⟩

example := primer3_razmerje 0.4 (by norm_num)

/-- Primer 3: 500 · 0,4 = 200 L.
trditev: KEM-OS-8/nevtralizacija-in-soli#primer3-prostornina
besedilo: »$V_\mathrm{b} = 500\,\mathrm{L} \cdot 0{,}4 = 200\,\mathrm{L}$.« -/
theorem primer3_prostornina (k Vb : ℝ) (h1 : 8 = k * 20) (h2 : Vb = k * 500) : Vb = 500 * 0.4 ∧ Vb = 200 := by
  constructor <;> linarith

example := primer3_prostornina 0.4 200 (by norm_num) (by norm_num)

/-- Primer 3, odgovor: 200 L apnenega mleka.
trditev: KEM-OS-8/nevtralizacija-in-soli#primer3
besedilo: »Odgovor: potrebujejo $200\,\mathrm{L}$ apnenega mleka.« -/
theorem primer3 (k Vb : ℝ) (h1 : 8 = k * 20) (h2 : Vb = k * 500) : Vb = 200 := by linarith

example := primer3 0.4 200 (by norm_num) (by norm_num)

/-- Primer 4: HNO₃ + KOH → KNO₃ + H₂O, vsi koeficienti 1 (najmanjši celi); vodik 1 + 1 = 2.
trditev: KEM-OS-8/nevtralizacija-in-soli#primer4
besedilo: »$\mathrm{HNO_3 + KOH \longrightarrow KNO_3 + H_2O}$. Kislina ima en vodik, baza eno skupino $\mathrm{OH}$, zato so vsi koeficienti $1$. Vodik: levo $1 + 1 = 2$, desno $2$.« -/
theorem primer4 : HNO3 .H = 1 ∧ KOH .O = 1 ∧ Urejena [(1, HNO3), (1, KOH)] [(1, KNO3), (1, H2O)] ∧ HNO3 .H + KOH .H = 1 + 1 ∧
    H2O .H = 2 ∧ ∀ a b c d : ℕ, Urejena [(a, HNO3), (b, KOH)] [(c, KNO3), (d, H2O)] → b = a ∧ c = a ∧ d = a := by
  refine ⟨rfl, rfl, by intro e; cases e <;> rfl, rfl, rfl, fun a b c d h => ?_⟩
  have h1 := h .N
  have h2 := h .K
  have h3 := h .H
  simp [atomi, HNO3, KOH, KNO3, H2O] at h1 h2 h3; omega

example := primer4.2.2.2.2.2 1 1 1 1 primer4.2.2.1

/-- Napaka »vedno pH 7«: pri močni kislini in močni bazi (vsi ioni so v raztopini) je raztopina brez prebitka natanko pri enakih količinah; če je OH⁻ več, ostane bazična.
trditev: KEM-OS-8/nevtralizacija-in-soli#napaka-vedno
besedilo: »Le, če sta kislina in baza močni in se njuni količini točno ujemata. Če baze dodaš preveč, je raztopina bazična« -/
theorem napaka_vedno (h o : ℝ) : (h - min h o = 0 ∧ o - min h o = 0 ↔ h = o) ∧ (0 < o - min h o ↔ h < o) :=
  ⟨(prebitek h o _ rfl).1, (prebitek h o _ rfl).2.2⟩

/-- Napaka »razbita skupina«: KSO₄ in K(SO₄)₂ nimata vsote nabojev 0; potrebna sta dva K⁺.
trditev: KEM-OS-8/nevtralizacija-in-soli#napaka-skupina
besedilo: »**Razbita skupina v formuli soli.** Zapis $\mathrm{KSO_4}$ ali $\mathrm{K(SO_4)_2}$ je napačen. Sulfat ima naboj $2-$, zato potrebuješ dva iona $\mathrm{K^+}$: $\mathrm{K_2SO_4}$.« -/
theorem napaka_skupina (x : ℕ) : ¬ Enota 1 (-2) 1 1 ∧ ¬ Enota 1 (-2) 1 2 ∧ ((x * 1 + 1 * (-2) : ℤ) = 0 ↔ x = 2) := by
  refine ⟨by unfold Enota; decide, by unfold Enota; decide, by omega⟩

/-- Napaka »indeks namesto koeficienta«: H₄O₂ ima toliko atomov kot 2 H₂O, a je druga formula.
trditev: KEM-OS-8/nevtralizacija-in-soli#napaka-indeks
besedilo: »**Indeks namesto koeficienta.** Kdor uredi enačbo s $\mathrm{H_4O_2}$ namesto $2\,\mathrm{H_2O}$, je spremenil snov. Število molekul vode spreminjaš samo s koeficientom.« -/
theorem napaka_indeks : (∀ e, atomi [(1, H4O2)] e = atomi [(2, H2O)] e) ∧ H4O2 ≠ H2O :=
  ⟨by intro e; cases e <;> rfl, fun h => absurd (congrFun h .H) (by decide)⟩

/-- Povzetek: H⁺ + OH⁻ → H₂O; z oksonijevim ionom nastaneta dve molekuli vode.
trditev: KEM-OS-8/nevtralizacija-in-soli#povzetek-bistvo
besedilo: »Bistvo: $\mathrm{H^+ + OH^- \longrightarrow H_2O}$ (natančneje $\mathrm{H_3O^+}$ in $\mathrm{OH^-}$ dasta vodo).« -/
theorem povzetek_bistvo : Urejena [(1, Hp), (1, OH)] [(1, H2O)] ∧ Urejena [(1, H3O), (1, OH)] [(2, H2O)] :=
  ⟨by intro e; cases e <;> rfl, by intro e; cases e <;> rfl⟩

/-- Povzetek: CaSO₄ in ne Ca₂(SO₄)₂: razmerje mora biti okrajšano.
trditev: KEM-OS-8/nevtralizacija-in-soli#povzetek-formula
besedilo: »formula soli po križnem pravilu, indeksa nato skrajšaj ($\mathrm{CaSO_4}$, ne $\mathrm{Ca_2(SO_4)_2}$)« -/
theorem povzetek_formula (x y : ℕ) : (Enota 2 (-2) x y ↔ x = 1 ∧ y = 1) ∧ ¬ Enota 2 (-2) 2 2 :=
  ⟨by simpa using krizno 2 2 (by norm_num) (by norm_num) x y, by unfold Enota; decide⟩

/-- Povzetek: vsak H⁺ potrebuje en OH⁻ in da eno molekulo vode.
trditev: KEM-OS-8/nevtralizacija-in-soli#povzetek-ena-na-ena
besedilo: »Vsak $\mathrm{H^+}$ potrebuje en $\mathrm{OH^-}$ in da eno molekulo vode« -/
theorem povzetek_ena_na_ena (h o v : ℕ) : Urejena [(h, Hp), (o, OH)] [(v, H2O)] ↔ o = h ∧ v = h := vsak_svojega h o v

/-- Slika: kar ostane brez para, določa, ali je raztopina bazična (OH⁻) ali kisla (H⁺).
trditev: KEM-OS-8/nevtralizacija-in-soli#slika-prebitek
besedilo: »Če je ionov $\mathrm{OH^-}$ več kot $\mathrm{H^+}$, nekaj $\mathrm{OH^-}$ ostane brez para in raztopina je bazična. Če jih je manj, ostanejo samski $\mathrm{H^+}$ in raztopina je kisla.« -/
theorem slika_prebitek (h o : ℝ) : (h < o ↔ 0 < o - min h o ∧ h - min h o = 0 ∧ h ≠ o) ∧ (o < h ↔ 0 < h - min h o ∧ o - min h o = 0 ∧ h ≠ o) := by
  constructor <;> constructor
  · intro h1; rw [min_eq_left h1.le]; exact ⟨by linarith, by ring, h1.ne⟩
  · rintro ⟨h1, -, -⟩; exact (prebitek h o _ rfl).2.2.1 h1
  · intro h1; rw [min_eq_right h1.le]; exact ⟨by linarith, by ring, h1.ne'⟩
  · rintro ⟨h1, -, -⟩; exact (prebitek h o _ rfl).2.1.1 h1

/-- H₃O⁺ + OH⁻ → 2 H₂O: ohranijo se atomi in naboj; ena molekula vode je bila že v oksonijevem ionu (H⁺ + H₂O).
trditev: KEM-OS-8/nevtralizacija-in-soli#oksonij
besedilo: »**Oksonijev ion.** Natančen zapis nevtralizacije je $\mathrm{H_3O^+ + OH^- \longrightarrow 2\,H_2O}$. Pri tem nastaneta dve molekuli vode, ker je ena že bila »skrita« v oksonijevem ionu.« -/
theorem oksonij : Urejena [(1, H3O), (1, OH)] [(2, H2O)] ∧ (1 + (-1) : ℤ) = 0 ∧ Urejena [(1, H3O)] [(1, Hp), (1, H2O)] :=
  ⟨by intro e; cases e <;> rfl, by norm_num, by intro e; cases e <;> rfl⟩

/-- Zn + 2 HCl → ZnCl₂ + H₂ je urejena z najmanjšimi celimi koeficienti.
trditev: KEM-OS-8/nevtralizacija-in-soli#cink
besedilo: »$\mathrm{Zn + 2\,HCl \longrightarrow ZnCl_2 + H_2}$« -/
theorem cink : Urejena [(1, Zn), (2, HCl)] [(1, ZnCl2), (1, H2)] ∧
    ∀ a b c d : ℕ, Urejena [(a, Zn), (b, HCl)] [(c, ZnCl2), (d, H2)] ↔
      ∃ k : ℕ, a = 1 * k ∧ b = 2 * k ∧ c = 1 * k ∧ d = 1 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c d => ⟨fun h => ?_, ?_⟩⟩
  · have hH := h .H
    have hCl := h .Cl
    have hZn := h .Zn
    simp [atomi, Zn, HCl, ZnCl2, H2] at hH hCl hZn
    exact ⟨d / 1, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl, rfl⟩ e
    cases e <;> simp [atomi, Zn, HCl, ZnCl2, H2] <;> ring

/-- 2 Na + Cl₂ → 2 NaCl je urejena z najmanjšimi celimi koeficienti.
trditev: KEM-OS-8/nevtralizacija-in-soli#natrij-klor
besedilo: »kovina in nekovina: $\mathrm{2\,Na + Cl_2 \longrightarrow 2\,NaCl}$.« -/
theorem natrij_klor : Urejena [(2, Na), (1, Cl2)] [(2, NaCl)] ∧
    ∀ a b c : ℕ, Urejena [(a, Na), (b, Cl2)] [(c, NaCl)] ↔
      ∃ k : ℕ, a = 2 * k ∧ b = 1 * k ∧ c = 2 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c => ⟨fun h => ?_, ?_⟩⟩
  · have hNa := h .Na
    have hCl := h .Cl
    simp [atomi, Na, Cl2, NaCl] at hNa hCl
    exact ⟨c / 2, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl⟩ e
    cases e <;> simp [atomi, Na, Cl2, NaCl] <;> ring

/-- Kviz 1: Na⁺ in SO₄²⁻ dasta Na₂SO₄; NaSO₄ nima vsote nabojev 0.
trditev: KEM-OS-8/nevtralizacija-in-soli#kviz1-sulfat
besedilo: »Sulfat ima naboj $2-$, natrijev ion $1+$. Potrebuješ dva natrijeva iona: $\mathrm{Na_2SO_4}$.« -/
theorem kviz1_sulfat (x y : ℕ) : (Enota 1 (-2) x y ↔ x = 2 ∧ y = 1) ∧ ¬ Enota 1 (-2) 1 1 :=
  ⟨(primer2_sol x y).1, by unfold Enota; decide⟩

/-- Kviz 1: naboja +1 in -1 dasta razmerje 1 : 1 (NaNO₃).
trditev: KEM-OS-8/nevtralizacija-in-soli#kviz1
besedilo: »Naboja $+1$ in $-1$ dasta $\mathrm{NaNO_3}$« -/
theorem kviz1 (x y : ℕ) : Enota 1 (-1) x y ↔ x = 1 ∧ y = 1 := primer1_sol x y

/-- Kviz 2, napačni odgovor 42: 100 · 5 / 12 ≈ 42 namesto 100 · 12 / 5 = 240; več baze potrebuje več kisline.
trditev: KEM-OS-8/nevtralizacija-in-soli#kviz2-obratno
besedilo: »To dobiš, če $100$ pomnožiš s $5 : 12$ namesto z $12 : 5$. Več baze zahteva več kisline, ne manj: razmerje je premo.« -/
theorem kviz2_obratno (k : ℝ) (h : 100 = k * 5) : |100 * (5 / 12) - (42 : ℝ)| < 0.5 ∧ (100 * (12 / 5) : ℝ) = 240 ∧
    k * 12 = 100 * (12 / 5) ∧ k * 5 < k * 12 := by
  refine ⟨by rw [abs_lt]; constructor <;> norm_num, by norm_num, by linarith, by linarith⟩

example := kviz2_obratno 20 (by norm_num)

/-- Kviz 2: 100 : 5 = 20 kapljic na mL, za 12 mL 12 · 20 = 240.
trditev: KEM-OS-8/nevtralizacija-in-soli#kviz2
besedilo: »Za vsak mililiter baze potrebuješ približno $20$ kapljic ($100 : 5$). Za $12\,\mathrm{mL}$ jih je $12 \cdot 20 = 240$.« -/
theorem kviz2 (k : ℝ) (h : 100 = k * 5) : k = 100 / 5 ∧ k = 20 ∧ 12 * k = 12 * 20 ∧ 12 * k = 240 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

example := kviz2 20 (by norm_num)

/-- Kviz 4: H₂SO₄ + 2 NaOH → Na₂SO₄ + 2 H₂O je urejena z najmanjšimi celimi koeficienti.
trditev: KEM-OS-8/nevtralizacija-in-soli#kviz4
besedilo: »$\mathrm{H_2SO_4 + 2\,NaOH \longrightarrow Na_2SO_4 + 2\,H_2O}$« -/
theorem kviz4 : Urejena [(1, H2SO4), (2, NaOH)] [(1, Na2SO4), (2, H2O)] ∧
    ∀ a b c d : ℕ, Urejena [(a, H2SO4), (b, NaOH)] [(c, Na2SO4), (d, H2O)] ↔
      ∃ k : ℕ, a = 1 * k ∧ b = 2 * k ∧ c = 1 * k ∧ d = 2 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c d => ⟨fun h => ?_, ?_⟩⟩
  · have hH := h .H
    have hS := h .S
    have hO := h .O
    have hNa := h .Na
    simp [atomi, H2SO4, NaOH, Na2SO4, H2O] at hH hS hO hNa
    exact ⟨d / 2, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl, rfl⟩ e
    cases e <;> simp [atomi, H2SO4, NaOH, Na2SO4, H2O] <;> ring

end Evklid.Lekcije.KEM_OS_8.NevtralizacijaInSoli
