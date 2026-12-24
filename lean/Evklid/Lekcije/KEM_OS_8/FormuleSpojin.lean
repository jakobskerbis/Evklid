/-
vir: content/lessons/KEM-OS-8/formule-spojin.md
sha256: feeb6b48bd4b9f0771e8a0d67814e14064bf412d3b196ce26a645dfedc6e0cba
Model: ion opisuje le njegov naboj (celo število). Naboj enoatomnega iona iz `z` zunanjih elektronov: do 3 jih atom odda (naboj z), od 5
naprej sprejme manjkajoče do osem (naboj z - 8). `Enota k a x y`: `x` kationov z nabojem `k` in `y` anionov z nabojem `a` ima vsoto nabojev 0
v najmanjšem celem razmerju. Molekulska spojina: atom s številom vezi `v` ima okoli sebe seznam sosedov z redi vezi (dvojna šteje 2),
vsota redov je `v`; število vezi (H, Cl 1, O 2, N 3, C 4) je podatek lekcije.
Ni v Leanu: imena in končnice, predpone (jezik), naboji ionov kot izkustvo, kristal, uporaba snovi, različni naboji prehodnih kovin kot
dejstvo, zgradba NO₂, simulacija, risbe, glasbena zgodba (razen poliritma 3 : 2).
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_OS_8.FormuleSpojin

/-- Formulska enota iz `x` kationov z nabojem `k` in `y` anionov z nabojem `a`: vsota nabojev je 0, razmerje je okrajšano. -/
def Enota (k a : ℤ) (x y : ℕ) : Prop := 0 < x ∧ 0 < y ∧ x * k + y * a = 0 ∧ x.Coprime y

/-- Naboj enoatomnega iona iz števila zunanjih elektronov. -/
def nabojIona (z : ℕ) : ℤ := if z ≤ 3 then z else z - 8

/-- Atom s številom vezi `v` in sosedi, do katerih vodijo vezi z danimi redi (1 enojna, 2 dvojna, 3 trojna). -/
def Vezi (v : ℕ) (redi : List ℕ) : Prop := redi.sum = v ∧ ∀ r ∈ redi, 0 < r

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

/-- Aluminij (3 zunanji) da ion 3+, kisik (6 zunanjih, do osem manjkata 2) ion 2−.
trditev: KEM-OS-8/formule-spojin#iona
besedilo: »Aluminij je v 13. skupini, ima $3$ zunanje elektrone in jih odda: $\mathrm{Al^{3+}}$. Kisik je v 16. skupini, ima $6$ zunanjih elektronov in sprejme še $2$: $\mathrm{O^{2-}}$.« -/
theorem iona : nabojIona 3 = 3 ∧ 8 - 6 = 2 ∧ nabojIona 6 = -2 := by decide

/-- En Al³⁺ in en O²⁻ imata vsoto nabojev 3 - 2 = 1, zato skupaj nista formulska enota.
trditev: KEM-OS-8/formule-spojin#en-in-en
besedilo: »Pozitivnega naboja mora biti toliko kot negativnega. En aluminijev ion in en oksidni ion (tako imenujemo $\mathrm{O^{2-}}$) ne zadoščata: $3 - 2 = 1$, en pozitivni naboj bi ostal odveč.« -/
theorem en_in_en (k a x y : ℕ) : ((x : ℤ) * k + y * (-a) = 0 ↔ x * k = y * a) ∧ (3 - 2 : ℤ) = 1 ∧ ¬ Enota 3 (-2) 1 1 := by
  refine ⟨?_, by norm_num, by unfold Enota; decide⟩
  zify; constructor <;> intro h <;> linarith

/-- Skupni naboj je večkratnik 3 in 2; najmanjši pozitivni skupni večkratnik je 6: dva Al³⁺ in trije O²⁻.
trditev: KEM-OS-8/formule-spojin#najmanjsi-veckratnik
besedilo: »Iščemo najmanjše število, ki je na obeh seznamih, torej deljivo s $3$ in z $2$. To je $6$. Pozitivnih $6$ dasta dva iona $\mathrm{Al^{3+}}$, negativnih $6$ pa trije ioni $\mathrm{O^{2-}}$« -/
theorem najmanjsi_veckratnik : IsLeast {n : ℕ | 0 < n ∧ 3 ∣ n ∧ 2 ∣ n} 6 ∧ 2 * 3 = 6 ∧ 3 * 2 = 6 := by
  refine ⟨⟨⟨by norm_num, by norm_num, by norm_num⟩, ?_⟩, rfl, rfl⟩
  rintro n ⟨h0, h3, h2⟩; omega

/-- Vrstica tabele: dva iona Al³⁺ dasta +6.
trditev: KEM-OS-8/formule-spojin#tabela-al
besedilo: »| $\mathrm{Al^{3+}}$ | $+3$ | $2$ | $+6$ |« -/
theorem tabela_al : 2 * nabojIona 3 = 6 ∧ nabojIona 3 = 3 := by decide

/-- Vrstica tabele: trije ioni O²⁻ dajo -6.
trditev: KEM-OS-8/formule-spojin#tabela-o
besedilo: »| $\mathrm{O^{2-}}$ | $-2$ | $3$ | $-6$ |« -/
theorem tabela_o : 3 * nabojIona 6 = -6 ∧ nabojIona 6 = -2 := by decide

/-- Aluminijev oksid: 2 · 3 + 3 · (-2) = 0; Al₂O₃ je edina formulska enota iz teh ionov.
trditev: KEM-OS-8/formule-spojin#aluminijev-oksid
besedilo: »$$2 \cdot 3 + 3 \cdot (-2) = 0$$« -/
theorem aluminijev_oksid (x y : ℕ) : (2 * 3 + 3 * (-2) : ℤ) = 0 ∧ (Enota 3 (-2) x y ↔ x = 2 ∧ y = 3) :=
  ⟨by norm_num, by simpa using krizno 3 2 (by norm_num) (by norm_num) x y⟩

/-- Al₃O₂ ni mogoč: 3 · 3 + 2 · (-2) = 5.
trditev: KEM-OS-8/formule-spojin#al3o2
besedilo: »Ker naboji ne bi bili uravnoteženi: trije ioni $\mathrm{Al^{3+}}$ dajo $+9$, dva iona $\mathrm{O^{2-}}$ le $-4$. Vsota je $3 \cdot 3 + 2 \cdot (-2) = 5$, ne $0$.« -/
theorem al3o2 : (3 * 3 : ℤ) = 9 ∧ (2 * (-2) : ℤ) = -4 ∧ (3 * 3 + 2 * (-2) : ℤ) = 5 ∧ ¬ Enota 3 (-2) 3 2 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by unfold Enota; decide⟩

/-- Vsota nabojev je 0 natanko pri enakem pozitivnem in negativnem naboju.
pomozno -/
theorem vsota_nic (p q x y : ℕ) : (x : ℤ) * p + y * (-q) = 0 ↔ x * p = y * q := by
  constructor
  · intro h; zify; linarith
  · intro h; zify at h; linarith

/-- Splošni pogoj: pri nabojih `q₊ = p` in `q₋ = -q` je vsota nabojev 0 natanko pri enakem pozitivnem in negativnem naboju; najmanjše
celo razmerje, ki pogoj izpolni, je natanko eno.
trditev: KEM-OS-8/formule-spojin#pogoj
besedilo: »$$n_+ \cdot q_+ + n_- \cdot q_- = 0$$« -/
theorem pogoj (p q x y : ℕ) (hp : 0 < p) (hq : 0 < q) :
    ((x : ℤ) * p + y * (-q) = 0 ↔ x * p = y * q) ∧ (Enota p (-q) x y ↔ x = q / Nat.gcd p q ∧ y = p / Nat.gcd p q) :=
  ⟨vsota_nic p q x y, krizno p q hp hq x y⟩

example := pogoj 3 2 2 3 (by norm_num) (by norm_num)

/-- Križno pravilo: okrajšana indeksa sta `q / D` in `p / D`; Mg₂O₂ se okrajša v MgO, preverjanje 1 · 2 + 1 · (-2) = 0.
trditev: KEM-OS-8/formule-spojin#krizno-pravilo
besedilo: »Številko naboja kationa zapišeš kot **indeks** (malo številko spodaj desno) k anionu, številko naboja aniona pa kot indeks h kationu. Nato oba indeksa skrajšaš na najmanjše celo razmerje, če se da: $\mathrm{Mg^{2+}}$ + $\mathrm{O^{2-}}$ → $\mathrm{Mg_2O_2}$ (dva iona na dva iona) → okrajšamo → $\mathrm{MgO}$ (en $\mathrm{Mg^{2+}}$ na en $\mathrm{O^{2-}}$). Indeksa $1$ ne pišemo. Križno pravilo je le bližnjica, zato formulo vedno preveri s pogojem zgoraj: $1 \cdot 2 + 1 \cdot (-2) = 0$.« -/
theorem krizno_pravilo (p q : ℕ) (hp : 0 < p) (hq : 0 < q) (x y : ℕ) :
    (Enota p (-q) x y ↔ x = q / Nat.gcd p q ∧ y = p / Nat.gcd p q) ∧ ((2 : ℤ) * 2 + 2 * (-2) = 0 ∧ ¬ Enota 2 (-2) 2 2) ∧
      Enota 2 (-2) 1 1 ∧ (1 * 2 + 1 * (-2) : ℤ) = 0 :=
  ⟨krizno p q hp hq x y, ⟨by norm_num, by unfold Enota; decide⟩, by unfold Enota; decide, by norm_num⟩

example := krizno_pravilo 3 2 (by norm_num) (by norm_num) 2 3

/-- V CaCl₂ je en kalcijev ion in sta dva kloridna (edino okrajšano razmerje Ca²⁺ in Cl⁻).
trditev: KEM-OS-8/formule-spojin#kalcijev-klorid
besedilo: »V $\mathrm{CaCl_2}$ je en kalcijev ion in sta dva kloridna iona.« -/
theorem kalcijev_klorid (x y : ℕ) : Enota 2 (-1) x y ↔ x = 1 ∧ y = 2 := by
  simpa using krizno 2 1 (by norm_num) (by norm_num) x y

/-- Osrednji atom z `v` vezmi in sosedi, ki tvorijo po eno vez, ima natanko `v` sosedov.
pomozno -/
theorem enojni_sosedi (v n : ℕ) : Vezi v (List.replicate n 1) ↔ n = v := by
  unfold Vezi
  simp only [List.sum_replicate, smul_eq_mul, mul_one, List.mem_replicate]
  constructor
  · exact fun h => h.1
  · exact fun h => ⟨h, fun r hr => by omega⟩

/-- Formule iz števila vezi: Cl 1 (HCl), O 2 (H₂O), N 3 (NH₃), C 4 (CH₄ in CCl₄, saj ima tudi Cl eno vez).
trditev: KEM-OS-8/formule-spojin#molekulske
besedilo: »Formulo lahko določiš iz števila vezi: H in Cl tvorita $1$ vez, O $2$, N $3$, C $4$. Tako dobiš $\mathrm{HCl}$, $\mathrm{H_2O}$, $\mathrm{NH_3}$, $\mathrm{CH_4}$ in $\mathrm{CCl_4}$.« -/
theorem molekulske (n : ℕ) : (Vezi 1 (List.replicate n 1) ↔ n = 1) ∧ (Vezi 2 (List.replicate n 1) ↔ n = 2) ∧
    (Vezi 3 (List.replicate n 1) ↔ n = 3) ∧ (Vezi 4 (List.replicate n 1) ↔ n = 4) :=
  ⟨enojni_sosedi 1 n, enojni_sosedi 2 n, enojni_sosedi 3 n, enojni_sosedi 4 n⟩

/-- V O=C=O ima ogljik dva soseda in 2 + 2 = 4 vezi; v trojni vezi C≡O imata oba atoma 3 vezi, kar ni 4 in 2.
trditev: KEM-OS-8/formule-spojin#vezi-in-sosedi
besedilo: »Dvojna vez šteje za $2$. V $\mathrm{CO_2}$ ($\mathrm{O{=}C{=}O}$) ima ogljik le dva soseda, a $2 + 2 = 4$ vezi. Izjema je $\mathrm{CO}$: atoma povezuje trojna vez $\mathrm{C{\equiv}O}$, zato ima ogljik $3$ vezi in kisik $3$, ne $4$ in $2$.« -/
theorem vezi_in_sosedi : Vezi 4 [2, 2] ∧ [2, 2].length = 2 ∧ 2 + 2 = 4 ∧ Vezi 3 [3] ∧ ¬ Vezi 4 [3] ∧ ¬ Vezi 2 [3] := by
  unfold Vezi; decide

/-- Kalcij in klor: razmerje je vedno 1 : 2.
trditev: KEM-OS-8/formule-spojin#vedno-ena-dva
besedilo: »Kalcij in klor tvorita ione s stalnima nabojema ($\mathrm{Ca^{2+}}$, $\mathrm{Cl^-}$), zato je razmerje vedno $1 : 2$« -/
theorem vedno_ena_dva (x y : ℕ) (h : Enota (nabojIona 2) (nabojIona 7) x y) : x = 1 ∧ y = 2 := by
  rw [show nabojIona 2 = 2 by decide, show nabojIona 7 = -1 by decide] at h
  exact (kalcijev_klorid x y).1 h

example := vedno_ena_dva 1 2 (by unfold Enota; decide)

/-- Pogoj in križno pravilo za poljubna naboja.
trditev: KEM-OS-8/formule-spojin#primer1-pravilo
besedilo: »Pogoj: $n_+ \cdot q_+ + n_- \cdot q_- = 0$; križno pravilo, nato indeksa skrajšaj« -/
theorem primer1_pravilo (p q x y : ℕ) (hp : 0 < p) (hq : 0 < q) (h : Enota p (-q) x y) :
    (x * p + y * (-q) : ℤ) = 0 ∧ x = q / Nat.gcd p q ∧ y = p / Nat.gcd p q :=
  ⟨h.2.2.1, (krizno p q hp hq x y).1 h⟩

example := primer1_pravilo 2 2 1 1 (by norm_num) (by norm_num) (by unfold Enota; decide)

/-- Primer 1: magnezij (2 zunanja) da 2+, kisik (6) sprejme 2 in da 2−.
trditev: KEM-OS-8/formule-spojin#primer1-naboja
besedilo: »Naboja: magnezij odda $2$ elektrona, $\mathrm{Mg^{2+}}$; kisik sprejme $2$, $\mathrm{O^{2-}}$.« -/
theorem primer1_naboja : nabojIona 2 = 2 ∧ 8 - 6 = 2 ∧ nabojIona 6 = -2 := by decide

/-- Primer 1: zamenjana naboja dasta 2 : 2, kar je električno nevtralno.
trditev: KEM-OS-8/formule-spojin#primer1-krizno
besedilo: »Po križnem pravilu je naboj kisika ($2$) indeks magnezija in naboj magnezija ($2$) indeks kisika: $\mathrm{Mg_2O_2}$, dva iona na dva iona.« -/
theorem primer1_krizno : (-(nabojIona 6)).toNat = 2 ∧ (nabojIona 2).toNat = 2 ∧ 2 * nabojIona 2 + 2 * nabojIona 6 = 0 := by decide

/-- Primer 1: razmerje 2 : 2 okrajšamo z 2 v 1 : 1; to je edina formulska enota.
trditev: KEM-OS-8/formule-spojin#primer1-krajsanje
besedilo: »Indeksa skrajšamo z $2$, ker formula pove najmanjše razmerje: $\mathrm{MgO}$, en ion $\mathrm{Mg^{2+}}$ na en ion $\mathrm{O^{2-}}$.« -/
theorem primer1_krajsanje (x y : ℕ) : Nat.gcd 2 2 = 2 ∧ 2 / 2 = 1 ∧ ¬ Enota 2 (-2) 2 2 ∧ (Enota 2 (-2) x y ↔ x = 1 ∧ y = 1) :=
  ⟨by decide, by decide, by unfold Enota; decide, by simpa using krizno 2 2 (by norm_num) (by norm_num) x y⟩

/-- Primer 1: 1 · 2 + 1 · (-2) = 0, dva Mg²⁺ na en O²⁻ pa bi dala 2.
trditev: KEM-OS-8/formule-spojin#primer1-preverjanje
besedilo: »Preverimo naboje: $1 \cdot 2 + 1 \cdot (-2) = 0$. (Dva $\mathrm{Mg^{2+}}$ na en $\mathrm{O^{2-}}$ bi dala $2 \cdot 2 + 1 \cdot (-2) = 2$, ne $0$.)« -/
theorem primer1_preverjanje : (1 * 2 + 1 * (-2) : ℤ) = 0 ∧ (2 * 2 + 1 * (-2) : ℤ) = 2 ∧ ¬ Enota 2 (-2) 2 1 := by
  refine ⟨by norm_num, by norm_num, by unfold Enota; decide⟩

/-- Primer 2: aluminij odda 3, klor (7 zunanjih) sprejme 1.
trditev: KEM-OS-8/formule-spojin#primer2-naboja
besedilo: »Naboja: $\mathrm{Al^{3+}}$ (odda $3$), $\mathrm{Cl^-}$ (sprejme $1$, do osmih).« -/
theorem primer2_naboja : nabojIona 3 = 3 ∧ nabojIona 7 = -1 ∧ 7 + 1 = 8 := by decide

/-- Primer 2: na en Al³⁺ natanko trije Cl⁻.
trditev: KEM-OS-8/formule-spojin#primer2-tri
besedilo: »En ion $\mathrm{Al^{3+}}$ prinese $+3$, zato potrebuje tri ione $\mathrm{Cl^-}$: $1 \cdot 3 + 3 \cdot (-1) = 0$.« -/
theorem primer2_tri (y : ℕ) : ((1 : ℤ) * 3 + y * (-1) = 0 ↔ y = 3) ∧ (1 * 3 + 3 * (-1) : ℤ) = 0 := ⟨by omega, by norm_num⟩

/-- Primer 2: v AlCl₃ je 1 + 3 = 4 ionov.
trditev: KEM-OS-8/formule-spojin#primer2-ioni
besedilo: »Formula: $\mathrm{AlCl_3}$. Ionov je $1 + 3 = 4$.« -/
theorem primer2_ioni (x y : ℕ) (h : Enota 3 (-1) x y) : x = 1 ∧ y = 3 ∧ x + y = 1 + 3 ∧ 1 + 3 = 4 := by
  have h1 : x = 1 ∧ y = 3 := by simpa using (krizno 3 1 (by norm_num) (by norm_num) x y).1 (by simpa using h)
  obtain ⟨rfl, rfl⟩ := h1; decide

example := primer2_ioni 1 3 (by unfold Enota; decide)

/-- Primer 2, odgovor: aluminijev klorid AlCl₃ iz štirih ionov.
trditev: KEM-OS-8/formule-spojin#primer2
besedilo: »Odgovor: aluminijev klorid ima formulo $\mathrm{AlCl_3}$; v formulski enoti so štirje ioni.« -/
theorem primer2 (x y : ℕ) (h : Enota (nabojIona 3) (nabojIona 7) x y) : x = 1 ∧ y = 3 ∧ x + y = 4 := by
  rw [show nabojIona 3 = 3 by decide, show nabojIona 7 = -1 by decide] at h
  have := primer2_ioni x y h; omega

example := primer2 1 3 (by unfold Enota; decide)

/-- Primer 3: ogljik z dvema dvojnima vezema ima 2 · 2 = 4 vezi, kisik 2; pri dveh kisikih druge možnosti ni.
trditev: KEM-OS-8/formule-spojin#primer3-co2
besedilo: »Preverba $\mathrm{CO_2}$: ogljik ima dva soseda in z vsakim dvojno vez, skupaj $2 \cdot 2 = 4$ vezi; vsak kisik ima $2$. Ujema se.« -/
theorem primer3_co2 (r₁ r₂ : ℕ) : 2 * 2 = 4 ∧ (Vezi 4 [r₁, r₂] ∧ Vezi 2 [r₁] ∧ Vezi 2 [r₂] ↔ r₁ = 2 ∧ r₂ = 2) := by
  refine ⟨rfl, ?_⟩
  simp only [Vezi, List.sum_cons, List.sum_nil, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
  omega

/-- Primer 3: CO je izjema: nobena vez med C in O ne da ogljiku 4 in kisiku 2 vezi hkrati; pri trojni imata oba 3.
trditev: KEM-OS-8/formule-spojin#primer3-co
besedilo: »$\mathrm{CO}$ je izjema: v trojni vezi $\mathrm{C{\equiv}O}$ ima ogljik $3$ vezi namesto $4$, kisik pa $3$ namesto $2$. Pravilo vezi tu ne velja, formulo vzamemo iz imena.« -/
theorem primer3_co (r : ℕ) : ¬ (Vezi 4 [r] ∧ Vezi 2 [r]) ∧ Vezi 3 [3] := by
  refine ⟨?_, by unfold Vezi; decide⟩
  simp only [Vezi, List.sum_cons, List.sum_nil]; omega

/-- Primer 3, odgovor: CO₂ ima 1 + 2 = 3 atome, CO 1 + 1 = 2; razlika je en atom kisika.
trditev: KEM-OS-8/formule-spojin#primer3
besedilo: »Odgovor: $\mathrm{CO_2}$ in $\mathrm{CO}$; razlikujeta se za en atom kisika, molekula $\mathrm{CO_2}$ ima $1 + 2 = 3$ atome, $\mathrm{CO}$ pa $1 + 1 = 2$.« -/
theorem primer3 (co2 co : Fin 2 → ℕ) (h1 : co2 = ![1, 2]) (h2 : co = ![1, 1]) :
    ∑ i, co2 i = 1 + 2 ∧ 1 + 2 = 3 ∧ ∑ i, co i = 1 + 1 ∧ 1 + 1 = 2 ∧ co2 0 = co 0 ∧ co2 1 = co 1 + 1 := by
  subst h1 h2; simp

example := primer3 (![1, 2]) (![1, 1]) rfl rfl

/-- Primer 4: dušik (5 zunanjih) sprejme 8 - 5 = 3 elektrone.
trditev: KEM-OS-8/formule-spojin#primer4-naboja
besedilo: »Naboja: $\mathrm{Mg^{2+}}$; dušik sprejme $8 - 5 = 3$ elektrone, $\mathrm{N^{3-}}$.« -/
theorem primer4_naboja : nabojIona 2 = 2 ∧ 8 - 5 = 3 ∧ nabojIona 5 = -3 := by decide

/-- Primer 4: najmanjše število, deljivo z 2 in s 3, je 6.
trditev: KEM-OS-8/formule-spojin#primer4-sest
besedilo: »Najmanjše število, deljivo z $2$ in s $3$, je $6$.« -/
theorem primer4_sest : IsLeast {n : ℕ | 0 < n ∧ 2 ∣ n ∧ 3 ∣ n} 6 := by
  refine ⟨⟨by norm_num, by norm_num, by norm_num⟩, ?_⟩
  rintro n ⟨h0, h2, h3⟩; omega

/-- Primer 4: magnezijev nitrid je Mg₃N₂, 3 · 2 + 2 · (-3) = 0.
trditev: KEM-OS-8/formule-spojin#primer4
besedilo: »Trije ioni $\mathrm{Mg^{2+}}$ dajo $+6$, dva iona $\mathrm{N^{3-}}$ dasta $-6$. Formula je $\mathrm{Mg_3N_2}$. Preverba: $3 \cdot 2 + 2 \cdot (-3) = 0$.« -/
theorem primer4 (x y : ℕ) : (3 * 2 : ℤ) = 6 ∧ (2 * (-3) : ℤ) = -6 ∧ (Enota (nabojIona 2) (nabojIona 5) x y ↔ x = 3 ∧ y = 2) ∧
    (3 * 2 + 2 * (-3) : ℤ) = 0 := by
  refine ⟨by norm_num, by norm_num, ?_, by norm_num⟩
  have := krizno 2 3 (by norm_num) (by norm_num) x y
  simpa [show nabojIona 2 = 2 by decide, show nabojIona 5 = -3 by decide] using this

/-- Napaka »indeks enak lastnemu naboju«: pri Al₃O₂ je vsota 5; prava indeksa sta zamenjana.
trditev: KEM-OS-8/formule-spojin#napaka-lastni
besedilo: »Naboji pa niso uravnoteženi: $3 \cdot 3 + 2 \cdot (-2) = 5$. Pravilno: naboj enega iona postane indeks **drugega** iona, nato preveri vsoto.« -/
theorem napaka_lastni (p q : ℕ) (hp : 0 < p) (hq : 0 < q) (h : Nat.Coprime p q) : (3 * 3 + 2 * (-2) : ℤ) = 5 ∧
    Enota p (-q) q p ∧ (Enota p (-q) p q → p = q) := by
  refine ⟨by norm_num, (krizno p q hp hq q p).2 ⟨by rw [h]; simp, by rw [h]; simp⟩, fun h1 => ?_⟩
  have := ((krizno p q hp hq p q).1 h1).1
  rw [h] at this; simpa using this

example := (napaka_lastni 1 1 one_pos one_pos (by decide)).2.2 (by unfold Enota; decide)

/-- Napaka »pozabljeno krajšanje«: razmerje 2 : 2 ima vsoto nabojev 0, a ni najmanjše; edino pravo je 1 : 1 (MgO, CaO).
trditev: KEM-OS-8/formule-spojin#napaka-krajsanje
besedilo: »Formula ionske spojine pa pove najmanjše razmerje ionov. Pravilno: skrajšaj, $\mathrm{MgO}$, $\mathrm{CaO}$.« -/
theorem napaka_krajsanje (x y : ℕ) : (2 * 2 + 2 * (-2) : ℤ) = 0 ∧ ¬ Enota 2 (-2) 2 2 ∧ (Enota 2 (-2) x y ↔ x = 1 ∧ y = 1) :=
  ⟨by norm_num, (primer1_krajsanje x y).2.2.1, (primer1_krajsanje x y).2.2.2⟩

/-- Napaka »indeks za vse elemente«: dva Ca²⁺ in dva Cl⁻ nimata vsote 0; prav je en Ca²⁺ in dva Cl⁻.
trditev: KEM-OS-8/formule-spojin#napaka-vsi
besedilo: »Pravilno: en $\mathrm{Ca^{2+}}$ in dva $\mathrm{Cl^-}$.« -/
theorem napaka_vsi (x y : ℕ) : (Enota 2 (-1) x y ↔ x = 1 ∧ y = 2) ∧ (2 * 2 + 2 * (-1) : ℤ) ≠ 0 :=
  ⟨kalcijev_klorid x y, by norm_num⟩

/-- Napaka »toliko sosedov kot vezi«: ogljik s 4 vezmi in kisiki, ki imajo po 2, ima natanko dva kisika (CO₄ ni mogoč).
trditev: KEM-OS-8/formule-spojin#napaka-sosedi
besedilo: »Kisik tvori $2$ vezi, zato z ogljikom deli dvojno vez, ki šteje za $2$. Pravilno: $\mathrm{O{=}C{=}O}$, dva kisika in $4$ vezi.« -/
theorem napaka_sosedi (n r : ℕ) (hC : Vezi 4 (List.replicate n r)) (hO : Vezi 2 [r]) : r = 2 ∧ n = 2 ∧ n ≠ 4 ∧ n * r = 4 := by
  have h1 : r = 2 := by simpa using hO.1
  have h2 : n * r = 4 := by simpa using hC.1
  subst h1; omega

example := napaka_sosedi 2 2 (by unfold Vezi; decide) (by unfold Vezi; decide)

/-- Povzetek: vsota nabojev 0 pomeni enak pozitivni in negativni naboj in določi formulsko enoto.
trditev: KEM-OS-8/formule-spojin#povzetek-vsota
besedilo: »vsota nabojev v formuli je $0$« -/
theorem povzetek_vsota (p q x y : ℕ) (hp : 0 < p) (hq : 0 < q) :
    ((x : ℤ) * p + y * (-q) = 0 ↔ x * p = y * q) ∧ (Enota p (-q) x y ↔ x = q / Nat.gcd p q ∧ y = p / Nat.gcd p q) :=
  ⟨vsota_nic p q x y, krizno p q hp hq x y⟩

example := povzetek_vsota 2 3 3 2 (by norm_num) (by norm_num)

/-- Povzetek: križno pravilo; MgO iz Mg₂O₂; Al₂O₃, AlCl₃, Mg₃N₂.
trditev: KEM-OS-8/formule-spojin#povzetek-krizno
besedilo: »indeks kationa je naboj aniona, indeks aniona naboj kationa; nato skrajšaj na najmanjše celo razmerje ($\mathrm{Mg_2O_2}$ → $\mathrm{MgO}$, en $\mathrm{Mg^{2+}}$ na en $\mathrm{O^{2-}}$) in preveri vsoto nabojev ($1 \cdot 2 + 1 \cdot (-2) = 0$); indeksa $1$ ne pišeš ($\mathrm{Al_2O_3}$, $\mathrm{AlCl_3}$, $\mathrm{Mg_3N_2}$« -/
theorem povzetek_krizno (p q : ℕ) (hp : 0 < p) (hq : 0 < q) (x y : ℕ) :
    (Enota p (-q) x y ↔ x = q / Nat.gcd p q ∧ y = p / Nat.gcd p q) ∧ ¬ Enota 2 (-2) 2 2 ∧ Enota 2 (-2) 1 1 ∧
      (1 * 2 + 1 * (-2) : ℤ) = 0 ∧ Enota 3 (-2) 2 3 ∧ Enota 3 (-1) 1 3 ∧ Enota 2 (-3) 3 2 := by
  refine ⟨krizno p q hp hq x y, ?_⟩; unfold Enota; decide

example := povzetek_krizno 3 1 (by norm_num) (by norm_num) 1 3

/-- Povzetek: O=C=O: 4 vezi in 2 soseda; C≡O: oba po 3 vezi.
trditev: KEM-OS-8/formule-spojin#povzetek-stevilo-vezi
besedilo: »dvojna vez šteje $2$ ($\mathrm{O{=}C{=}O}$: C $4$ vezi, $2$ soseda). Izjema je $\mathrm{CO}$ ($\mathrm{C{\equiv}O}$: C in O imata vsak po $3$ vezi)« -/
theorem povzetek_stevilo_vezi : Vezi 4 [2, 2] ∧ [2, 2].length = 2 ∧ Vezi 2 [2] ∧ Vezi 3 [3] := by unfold Vezi; decide

/-- Analogija: skupine po 3 in po 2 udarca se prvič srečajo po šestih: dve skupini po tri, tri skupine po dva.
trditev: KEM-OS-8/formule-spojin#poliritem
besedilo: »Po šestih udarcih. V tem času leva roka odigra dve skupini po tri, desna pa tri skupine po dva.« -/
theorem poliritem : IsLeast {n : ℕ | 0 < n ∧ 3 ∣ n ∧ 2 ∣ n} 6 ∧ 6 / 3 = 2 ∧ 6 / 2 = 3 := ⟨najmanjsi_veckratnik.1, rfl, rfl⟩

/-- Analogija: plusi po 3 in minusi po 2 se prvič izenačijo pri 6 (2 in 3 ioni), po 2 in 2 pa že po prvi skupini.
trditev: KEM-OS-8/formule-spojin#plusi-minusi
besedilo: »Plusi in minusi se izenačijo pri šestih: dva aluminijeva iona in trije oksidni ioni. Pri magnezijevem oksidu sta obe skupini po dva, zato se izenačita že po prvi skupini: $\mathrm{MgO}$.« -/
theorem plusi_minusi (x y : ℕ) (hx : 0 < x) (h : x * 3 = y * 2) : 6 ≤ x * 3 ∧ (x * 3 = 6 ↔ x = 2 ∧ y = 3) ∧ 1 * 2 = 1 * 2 := by omega

example := plusi_minusi 2 3 (by norm_num) rfl

/-- Safir: na vsaka dva iona Al³⁺ pridejo trije O²⁻ v vsakem nevtralnem kosu kristala.
trditev: KEM-OS-8/formule-spojin#safir
besedilo: »na vsaka dva aluminijeva iona trije oksidni.« -/
theorem safir (x y : ℕ) : (x * 3 + y * (-2) : ℤ) = 0 ↔ ∃ n, x = 2 * n ∧ y = 3 * n := by
  constructor
  · intro h; exact ⟨x / 2, by omega, by omega⟩
  · rintro ⟨n, rfl, rfl⟩; push_cast; ring

/-- Železo: Fe²⁺ da FeO, Fe³⁺ da Fe₂O₃.
trditev: KEM-OS-8/formule-spojin#zelezo
besedilo: »$\mathrm{FeO}$ je železov(II) oksid, $\mathrm{Fe_2O_3}$ železov(III) oksid« -/
theorem zelezo (x y : ℕ) : (Enota 2 (-2) x y ↔ x = 1 ∧ y = 1) ∧ (Enota 3 (-2) x y ↔ x = 2 ∧ y = 3) :=
  ⟨(primer1_krajsanje x y).2.2.2, (aluminijev_oksid x y).2⟩

/-- Kviz 2: v CaCl₂ so 1 + 2 = 3 ioni, ne dva.
trditev: KEM-OS-8/formule-spojin#kviz2-ioni
besedilo: »Dva elementa še ne pomenita dveh ionov. Seštej indekse: $1 + 2 = 3$.« -/
theorem kviz2_ioni (x y : ℕ) (h : Enota 2 (-1) x y) : x + y = 1 + 2 ∧ 1 + 2 = 3 ∧ x + y ≠ 2 := by
  obtain ⟨rfl, rfl⟩ := (kalcijev_klorid x y).1 h; decide

example := kviz2_ioni 1 2 (by unfold Enota; decide)

/-- Kviz 2: en Ca²⁺ in dva Cl⁻: 1 · 2 + 2 · (-1) = 0.
trditev: KEM-OS-8/formule-spojin#kviz2
besedilo: »Indeks $2$ velja le za klor: en $\mathrm{Ca^{2+}}$ in dva $\mathrm{Cl^-}$, $1 \cdot 2 + 2 \cdot (-1) = 0$.« -/
theorem kviz2 (x y : ℕ) : (Enota 2 (-1) x y ↔ x = 1 ∧ y = 2) ∧ (1 * 2 + 2 * (-1) : ℤ) = 0 := ⟨kalcijev_klorid x y, by norm_num⟩

/-- Kviz 3: en Na⁺ ne uravnoteži O²⁻.
trditev: KEM-OS-8/formule-spojin#kviz3-en
besedilo: »Natrijev ion ima naboj $+1$, en sam ne uravnoteži naboja $-2$.« -/
theorem kviz3_en : nabojIona 1 = 1 ∧ nabojIona 1 + nabojIona 6 = -1 ∧ ¬ Enota 1 (-2) 1 1 := by
  refine ⟨by decide, by decide, by unfold Enota; decide⟩

/-- Kviz 3: NaO₂ je še bolj negativen; naboj izravna še en Na⁺.
trditev: KEM-OS-8/formule-spojin#kviz3-stran
besedilo: »Indeks je šel na napačno stran. Manjkajoči pozitivni naboj da še en natrijev ion, ne dodaten kisik.« -/
theorem kviz3_stran : (1 * 1 + 2 * (-2) : ℤ) = -3 ∧ ¬ Enota 1 (-2) 1 2 ∧ (1 * 1 + 1 * (-2) + 1 : ℤ) = 0 := by
  refine ⟨by norm_num, by unfold Enota; decide, by norm_num⟩

/-- Kviz 3: natrijev oksid je Na₂O: 2 · 1 + 1 · (-2) = 0.
trditev: KEM-OS-8/formule-spojin#kviz3
besedilo: »$\mathrm{Na^+}$ ima naboj $+1$, $\mathrm{O^{2-}}$ ima $-2$, zato potrebujemo dva natrijeva iona: $2 \cdot 1 + 1 \cdot (-2) = 0$.« -/
theorem kviz3 (x y : ℕ) : nabojIona 1 = 1 ∧ nabojIona 6 = -2 ∧ (Enota 1 (-2) x y ↔ x = 2 ∧ y = 1) ∧ (2 * 1 + 1 * (-2) : ℤ) = 0 :=
  ⟨by decide, by decide, by simpa using krizno 1 2 (by norm_num) (by norm_num) x y, by norm_num⟩

/-- Kviz 4: en ion na en ion velja natanko tedaj, ko sta naboja enako velika.
trditev: KEM-OS-8/formule-spojin#kviz4-en
besedilo: »En ion na en ion velja le, če sta naboja enako velika. Tu je $+3$ proti $-1$.« -/
theorem kviz4_en (p q : ℕ) (hq : 0 < q) : (Enota p (-q) 1 1 ↔ p = q) ∧ (3 : ℕ) ≠ 1 := by
  refine ⟨?_, by norm_num⟩
  unfold Enota
  constructor
  · rintro ⟨-, -, h, -⟩; push_cast at h; omega
  · rintro rfl; exact ⟨by omega, by omega, by push_cast; ring, by decide⟩

example := kviz4_en 2 2 (by norm_num)

/-- Kviz 4: dva Cl⁻ dasta -2, ostane +1.
trditev: KEM-OS-8/formule-spojin#kviz4-dva
besedilo: »Dva $\mathrm{Cl^-}$ dasta le $-2$, ostal bi $+1$.« -/
theorem kviz4_dva : (2 * (-1) : ℤ) = -2 ∧ (1 * 3 + 2 * (-1) : ℤ) = 1 := by norm_num

/-- Kviz 4: AlCl₃: 1 · 3 + 3 · (-1) = 0.
trditev: KEM-OS-8/formule-spojin#kviz4
besedilo: »$1 \cdot 3 + 3 \cdot (-1) = 0$, formula je $\mathrm{AlCl_3}$.« -/
theorem kviz4 (x y : ℕ) : (1 * 3 + 3 * (-1) : ℤ) = 0 ∧ (Enota 3 (-1) x y ↔ x = 1 ∧ y = 3) :=
  ⟨by norm_num, by simpa using krizno 3 1 (by norm_num) (by norm_num) x y⟩

/-- Kviz 5: indeks aluminija je 2 (naboj sulfida), indeks sulfida 3 (naboj aluminija).
trditev: KEM-OS-8/formule-spojin#kviz5-indeks
besedilo: »Naboj sulfida določa število aluminijevih ionov.« -/
theorem kviz5_indeks (x y : ℕ) (h : Enota (nabojIona 3) (nabojIona 6) x y) : x = (-(nabojIona 6)).toNat ∧ y = (nabojIona 3).toNat := by
  rw [show nabojIona 3 = 3 by decide, show nabojIona 6 = -2 by decide] at *
  simpa using (aluminijev_oksid x y).2.1 h

example := kviz5_indeks 2 3 (by unfold Enota; decide)

/-- Kviz 5: 6 je skupni naboj, ne število ionov.
trditev: KEM-OS-8/formule-spojin#kviz5-sest
besedilo: »$6$ je skupni naboj, ki ga je treba izenačiti, ne število ionov.« -/
theorem kviz5_sest (x y : ℕ) (h : Enota 3 (-2) x y) : x * 3 = 6 ∧ y * 2 = 6 ∧ y ≠ 6 := by
  obtain ⟨rfl, rfl⟩ := (aluminijev_oksid x y).2.1 h; decide

example := kviz5_sest 2 3 (by unfold Enota; decide)

/-- Kviz 5: aluminijev sulfid Al₂S₃: 2 · 3 + 3 · (-2) = 0.
trditev: KEM-OS-8/formule-spojin#kviz5
besedilo: »Formula je $\mathrm{Al_2S_3}$: $2 \cdot 3 + 3 \cdot (-2) = 0$, sulfidnih ionov je $3$.« -/
theorem kviz5 (x y : ℕ) : nabojIona 6 = -2 ∧ (Enota 3 (-2) x y ↔ x = 2 ∧ y = 3) ∧ (2 * 3 + 3 * (-2) : ℤ) = 0 :=
  ⟨by decide, (aluminijev_oksid x y).2, by norm_num⟩

end Evklid.Lekcije.KEM_OS_8.FormuleSpojin
