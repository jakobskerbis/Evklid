/-
vir: content/lessons/MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije.md
sha256: 2f80bb809cf13b1fb1f4e621b6dc21305f1e6b9a736c4ed428a7fdff73a31b72
Model: `graf f D` je množica točk (x, f(x)), x ∈ D; polna pika = točka na grafu, prazen krožec (`Krozec`) = točka, ki ni na
grafu stopnice, je pa v zaprtju grafa (stopnica seže do nje). Razdalja na premici je `dist`. Enote (g, €, h, min, m, °C)
so izpuščene. Odrezane decimalke so `odrez`.
Ni v Leanu: risbe in simulacija; opisi risanja (daljice in poltrak grafa Naloge 3 b, prepogib in ogledalo, navpično ravnilo,
»rešiš z vodoravno premico«); gola definicija stopničaste funkcije; cena moke (premo sorazmerje, brez podatkov); Ustno
vprašanje 2; od Preveri se 1 in 2 je v Leanu le računska vsebina (`kviz1_skok`, `kviz2`, `kviz2_10`), ne opis pik; Postopek (navodila);
vprašanja, ponujeni odgovori, točkovanje, tabela simbolov.
Tarife »za vsako začeto uro / 10 minut« so zapisane s funkcijo navzgor zaokroženo ⌈·⌉ (`Int.ceil`), cenik
paketov v Preveri se 2 pa po intervalih s slike. Celi del je Mathlibov `Int.floor` (⌊·⌋).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_2.GrafiZAbsolutnoVrednostjoInStopnicasteFunkcije

open Real Set

/-! ## Celi del in štručke -/

/-- Graf funkcije f na množici D: vse točke (x, f(x)) z x ∈ D. -/
def graf (f : ℝ → ℝ) (D : Set ℝ) : Set (ℝ × ℝ) := {p | p.1 ∈ D ∧ p.2 = f p.1}

/-- Prazen krožec stopnice (grafa f nad D) v točki p: p ni na grafu nad D, stopnica pa seže do p (p je v zaprtju). -/
def Krozec (f : ℝ → ℝ) (D : Set ℝ) (p : ℝ × ℝ) : Prop := p ∉ graf f D ∧ p ∈ closure (graf f D)

/-- Pomožna trditev: stopnica višine c nad [a, b) ima v (b, c) prazen krožec.
pomozno -/
theorem krozec_desno {f : ℝ → ℝ} {a b c : ℝ} (h : a < b) (hf : ∀ x ∈ Ico a b, f x = c) : Krozec f (Ico a b) (b, c) := by
  have e : graf f (Ico a b) = Ico a b ×ˢ {c} := by
    ext ⟨x, y⟩; simp only [graf, mem_prod, mem_singleton_iff]
    exact and_congr_right fun hx => by simp only [hf x hx]
  refine ⟨fun k => lt_irrefl b k.1.2, ?_⟩
  rw [e, closure_prod_eq, closure_Ico h.ne, closure_singleton]; exact ⟨⟨h.le, le_rfl⟩, rfl⟩

/-- Pomožna trditev: stopnica višine c nad (a, b] ima v (a, c) prazen krožec.
pomozno -/
theorem krozec_levo {f : ℝ → ℝ} {a b c : ℝ} (h : a < b) (hf : ∀ x ∈ Ioc a b, f x = c) : Krozec f (Ioc a b) (a, c) := by
  have e : graf f (Ioc a b) = Ioc a b ×ˢ {c} := by
    ext ⟨x, y⟩; simp only [graf, mem_prod, mem_singleton_iff]
    exact and_congr_right fun hx => by simp only [hf x hx]
  refine ⟨fun k => lt_irrefl a k.1.1, ?_⟩
  rw [e, closure_prod_eq, closure_Ioc h.ne, closure_singleton]; exact ⟨⟨le_rfl, h.le⟩, rfl⟩

/-- Število štručk po 300 g iz m gramov testa (kot realno število, za graf). -/
noncomputable def N300 (m : ℝ) : ℝ := (⌊m / 300⌋ : ℝ)

/-- Razlaga 1 in 3: število štručk po 300 g je n = ⌊m/300⌋ in velja ⌊m/300⌋ = k natanko za 300k ≤ m < 300(k + 1)
(vsak k ∈ ℤ).
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#strucke
besedilo: »Za štručke torej velja $$n = \left\lfloor \frac{m}{300} \right\rfloor$$« -/
theorem strucke (m : ℝ) (k : ℤ) : ⌊m / 300⌋ = k ↔ 300 * (k : ℝ) ≤ m ∧ m < 300 * ((k : ℝ) + 1) := by
  rw [Int.floor_eq_iff, le_div_iff₀ (by norm_num), div_lt_iff₀ (by norm_num)]
  constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith

/-- Razlaga 1, tabela: 0 ≤ m < 300 da 0 štručk, 300 ≤ m < 600 eno, 600 ≤ m < 900 dve, 900 ≤ m < 1200 tri.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#tabela
besedilo: »| $0 \le m < 300$ | $0$ | | $300 \le m < 600$ | $1$ | | $600 \le m < 900$ | $2$ | | $900 \le m < 1200$ | $3$ |« -/
theorem tabela (m : ℝ) :
    (0 ≤ m ∧ m < 300 → ⌊m / 300⌋ = 0) ∧ (300 ≤ m ∧ m < 600 → ⌊m / 300⌋ = 1) ∧
    (600 ≤ m ∧ m < 900 → ⌊m / 300⌋ = 2) ∧ (900 ≤ m ∧ m < 1200 → ⌊m / 300⌋ = 3) := by
  refine ⟨fun h => ?_, fun h => ?_, fun h => ?_, fun h => ?_⟩ <;> rw [strucke] <;> push_cast <;>
    constructor <;> linarith [h.1, h.2]

/-- Tabela, 1. vrstica: 0 štručk natanko za 0 ≤ m < 300.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#tabela-0
besedilo: »| $0 \le m < 300$ | $0$ |« -/
theorem tabela_0 (m : ℝ) : ⌊m / 300⌋ = 0 ↔ 0 ≤ m ∧ m < 300 := by rw [strucke]; norm_num
/-- Tabela, 2. vrstica: 1 štručka natanko za 300 ≤ m < 600.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#tabela-1
besedilo: »| $300 \le m < 600$ | $1$ |« -/
theorem tabela_1 (m : ℝ) : ⌊m / 300⌋ = 1 ↔ 300 ≤ m ∧ m < 600 := by rw [strucke]; norm_num
/-- Tabela, 3. vrstica: 2 štručki natanko za 600 ≤ m < 900.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#tabela-2
besedilo: »| $600 \le m < 900$ | $2$ |« -/
theorem tabela_2 (m : ℝ) : ⌊m / 300⌋ = 2 ↔ 600 ≤ m ∧ m < 900 := by rw [strucke]; norm_num
/-- Tabela, 4. vrstica: 3 štručke natanko za 900 ≤ m < 1200.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#tabela-3
besedilo: »| $900 \le m < 1200$ | $3$ |« -/
theorem tabela_3 (m : ℝ) : ⌊m / 300⌋ = 3 ↔ 900 ≤ m ∧ m < 1200 := by rw [strucke]; norm_num

/-- Razlaga 2: N(300) = 1, (300, 1) je na grafu (m ≥ 0), (300, 0) ni; stopnica n = 0 nad [0, 300) ima tam prazen krožec.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#krozec-300
besedilo: »Iz natanko $300\,\mathrm{g}$ testa dobiš eno štručko. Točka $(300, 1)$ je na grafu, zato jo narišemo s **polno piko**. Spodnja stopnica ($n = 0$) seže do $300$, a točka $(300, 0)$ ni na grafu. Tak konec označimo s **praznim krožcem**: stopnica gre do tja, točke same pa ne vsebuje.« -/
theorem krozec_300 : N300 300 = 1 ∧ ((300:ℝ), (1:ℝ)) ∈ graf N300 (Ici 0) ∧ ((300:ℝ), (0:ℝ)) ∉ graf N300 (Ici 0) ∧
    Krozec N300 (Ico 0 300) (300, 0) := by
  have a : N300 300 = 1 := by rw [N300, (tabela_1 300).2 (by norm_num)]; norm_num
  refine ⟨a, ⟨by simp [mem_Ici], a.symm⟩, fun h => ?_, krozec_desno (by norm_num) fun x hx => ?_⟩
  · have := h.2; simp only [a] at this; norm_num at this
  · rw [N300, (tabela_0 x).2 hx]; norm_num

/-- Premisli 1: na grafu nobene funkcije nista hkrati (600, 1) in (600, 2); iz 600 g sta 2 štručki: (600, 2) je na grafu
(polna pika), stopnica n = 1 nad [300, 600) ima v (600, 1) prazen krožec.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#premisli1
besedilo: »Potem bi masa $600\,\mathrm{g}$ imela dve vrednosti, $1$ in $2$. Funkcija pa vsakemu $m$ priredi natanko eno vrednost. Iz $600\,\mathrm{g}$ dobiš točno $2$ štručki, zato je polna pika na zgornji stopnici, na spodnji pa prazen krožec.« -/
theorem premisli1 : (∀ f D, ¬ (((600:ℝ), (1:ℝ)) ∈ graf f D ∧ ((600:ℝ), (2:ℝ)) ∈ graf f D)) ∧
    ((600:ℝ), (2:ℝ)) ∈ graf N300 (Ici 0) ∧ ((600:ℝ), (1:ℝ)) ∉ graf N300 (Ici 0) ∧
    Krozec N300 (Ico 300 600) (600, 1) := by
  have a : N300 600 = 2 := by rw [N300, (tabela_2 600).2 (by norm_num)]; norm_num
  refine ⟨fun f D ⟨h, k⟩ => ?_, ⟨by simp [mem_Ici], a.symm⟩, fun h => ?_, krozec_desno (by norm_num) fun x hx => ?_⟩
  · have := h.2.trans k.2.symm; norm_num at this
  · have := h.2; simp only [a] at this; norm_num at this
  · rw [N300, (tabela_1 x).2 hx]; norm_num

/-- Celi del: ⌊x⌋ = k natanko tedaj, ko je k največje celo število, ki ni večje od x.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#celi-najvecje
besedilo: »**Celi del** $\lfloor x \rfloor$ je največje celo število, ki ni večje od $x$« -/
theorem celi_najvecje (x : ℝ) (k : ℤ) : ⌊x⌋ = k ↔ IsGreatest {z : ℤ | (z : ℝ) ≤ x} k := by
  have g : IsGreatest {z : ℤ | (z : ℝ) ≤ x} ⌊x⌋ := ⟨Int.floor_le x, fun z hz => Int.le_floor.2 hz⟩
  exact ⟨fun h => h ▸ g, fun h => g.unique h⟩

/-- Razlaga 3: n = ⌊m/300⌋ je največje število celih štručk, za katere je dovolj testa (300n ≤ m).
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#strucke-predpis
besedilo: »$$n = \left\lfloor \frac{m}{300} \right\rfloor$$« -/
theorem strucke_predpis (m : ℝ) (n : ℤ) : IsGreatest {k : ℤ | 300 * (k : ℝ) ≤ m} n ↔ n = ⌊m / 300⌋ := by
  rw [eq_comm, celi_najvecje]
  simp only [le_div_iff₀ (show (0:ℝ) < 300 by norm_num), mul_comm]

/-- Uganka 1, Razlaga 2 in 3 ter blok RACUN: iz 899 g sta 2 štručki, iz 900 g 3; iz natanko 300 g ena (točka
(300, 1)), iz 600 g dve; ⌊899/300⌋ = ⌊2,99…⌋ = 2.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#strucke-vrednosti
besedilo: »in iz $899\,\mathrm{g}$ dobiš $\lfloor 2{,}99\ldots \rfloor = 2$ štručki, iz $900\,\mathrm{g}$ pa $3$.« -/
theorem strucke_vrednosti :
    ⌊(899:ℝ) / 300⌋ = 2 ∧ ⌊(900:ℝ) / 300⌋ = 3 ∧ ⌊(300:ℝ) / 300⌋ = 1 ∧ ⌊(600:ℝ) / 300⌋ = 2 ∧
    (2.99 : ℝ) < 899 / 300 ∧ (899 : ℝ) / 300 < 3 := by
  refine ⟨?_, ?_, ?_, ?_, by norm_num, by norm_num⟩ <;> rw [strucke] <;> norm_num

/-- Razlaga 3: stopnica ⌊x⌋ = n je natanko nad [n, n + 1) (široka 1), naslednja je za 1 višje.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#stopnice-1
besedilo: »Graf $y = \lfloor x \rfloor$ ima stopnice široke in visoke $1$.« -/
theorem stopnice_1 (n : ℤ) : {x : ℝ | ⌊x⌋ = n} = Ico (n : ℝ) (n + 1) ∧ ((n : ℝ) + 1) - n = 1 ∧
    ⌊((n : ℝ) + 1)⌋ - ⌊(n : ℝ)⌋ = 1 := by
  refine ⟨?_, by ring, by simp⟩
  ext x; exact Int.floor_eq_iff

/-- Razlaga 3 (definicija celega dela): ⌊x⌋ je največje celo število, ki ni večje od x: celo z je ≤ ⌊x⌋ natanko
tedaj, ko je z ≤ x; zato ⌊x⌋ ≤ x < ⌊x⌋ + 1 (Ponovitev); stopnice ležijo pod premico y = x za manj kot 1 in se je
dotaknejo natanko v celih številih.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#celi-del
besedilo: »Premica raste enakomerno, celi del skače. Polne pike ležijo na premici, vse ostalo pod njo, a za manj kot $1$: $\lfloor x \rfloor \le x < \lfloor x \rfloor + 1$.« -/
theorem celi_del (x : ℝ) :
    (∀ z : ℤ, z ≤ ⌊x⌋ ↔ (z : ℝ) ≤ x) ∧ ((⌊x⌋ : ℝ) ≤ x ∧ x < ⌊x⌋ + 1) ∧ x - ⌊x⌋ < 1 ∧
    ((⌊x⌋ : ℝ) = x ↔ ∃ n : ℤ, x = n) := by
  refine ⟨fun z => Int.le_floor, ⟨Int.floor_le x, Int.lt_floor_add_one x⟩, by linarith [Int.lt_floor_add_one x],
    ⟨fun h => ⟨⌊x⌋, h.symm⟩, ?_⟩⟩
  rintro ⟨n, rfl⟩; simp

/-- Razlaga 3, Pogoste napake, Povzetek, Ponovitev in Ustno vprašanje 1: ⌊2,7⌋ = 2, ⌊5⌋ = 5, ⌊−2,7⌋ = −3,
⌊−2,3⌋ = −3 (−2 ni rešitev, ker je −2 > −2,3 oz. −2 > −2,7).
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#primeri-celi-del
besedilo: »Primeri: $\lfloor 2{,}7 \rfloor = 2$, $\lfloor 5 \rfloor = 5$, $\lfloor -2{,}7 \rfloor = -3$.« -/
theorem primeri_celi_del :
    ⌊(2.7:ℝ)⌋ = 2 ∧ ⌊(5:ℝ)⌋ = 5 ∧ ⌊(-2.7:ℝ)⌋ = -3 ∧ ⌊(-2.3:ℝ)⌋ = -3 ∧ (-2.7:ℝ) < -2 ∧ (-2.3:ℝ) < -2 := by
  refine ⟨?_, ?_, ?_, ?_, by norm_num, by norm_num⟩ <;> rw [Int.floor_eq_iff] <;> norm_num

/-! ## Parkirnina (Razlaga 4, Primer 1) -/

/-- Decimalke, »odrezane« na zapisu števila: za x ≥ 0 je to ⌊x⌋, za x < 0 pa −⌊−x⌋. -/
noncomputable def odrez (x : ℝ) : ℤ := if 0 ≤ x then ⌊x⌋ else -⌊-x⌋

/-- Pogoste napake: za x ≥ 0 je odrez(x) = ⌊x⌋; za −2,3 pa je odrez −2 > −2,3, največje celo število, ki ni večje od −2,3,
je −3 = ⌊−2,3⌋.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#odrezane
besedilo: »Za pozitivna števila to deluje, za negativna ne: $-2$ je večje od $-2{,}3$. Celi del je največje celo število, ki ni večje od $x$, zato $\lfloor -2{,}3 \rfloor = -3$.« -/
theorem odrezane : (∀ x : ℝ, 0 ≤ x → odrez x = ⌊x⌋) ∧ odrez (-2.3) = -2 ∧ (-2:ℝ) > -2.3 ∧
    IsGreatest {z : ℤ | (z : ℝ) ≤ -2.3} (-3) ∧ ⌊(-2.3:ℝ)⌋ = -3 ∧ odrez (-2.3) ≠ ⌊(-2.3:ℝ)⌋ := by
  have a : ⌊(-2.3:ℝ)⌋ = -3 := primeri_celi_del.2.2.2.1
  have b : odrez (-2.3) = -2 := by
    have c : ⌊-(-2.3:ℝ)⌋ = 2 := by rw [Int.floor_eq_iff]; norm_num
    rw [odrez, ite_eq_right (by norm_num), c]
  exact ⟨fun x hx => ite_eq_left hx, b, by norm_num, (celi_najvecje _ _).1 a, a, by rw [a, b]; norm_num⟩
/-- Predpostavke trditve `odrezane` se dajo izpolniti. -/
example := odrezane.1 2.7 (by norm_num)

/-- Povzetek: ⌊−2,7⌋ = −3, ker je −3 največje celo število, ki ni večje od −2,7.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#povzetek-27
besedilo: »$$\lfloor -2{,}7 \rfloor = -3$$« -/
theorem povzetek_27 : ⌊(-2.7:ℝ)⌋ = -3 ∧ IsGreatest {z : ℤ | (z : ℝ) ≤ -2.7} (-3) :=
  ⟨primeri_celi_del.2.2.1, (celi_najvecje _ _).1 primeri_celi_del.2.2.1⟩

/-- Ponovitev: k = ⌊x⌋ je edino celo število s k ≤ x < k + 1; npr. ⌊−2,7⌋ = −3.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#ponovitev-celi
besedilo: »$\lfloor x \rfloor \le x < \lfloor x \rfloor + 1$, npr. $\lfloor -2{,}7 \rfloor = -3$« -/
theorem ponovitev_celi : (∀ x : ℝ, (⌊x⌋ : ℝ) ≤ x ∧ x < ⌊x⌋ + 1) ∧ (∀ (x : ℝ) (k : ℤ), ⌊x⌋ = k ↔ (k : ℝ) ≤ x ∧ x < k + 1) ∧
    ⌊(-2.7:ℝ)⌋ = -3 :=
  ⟨fun x => ⟨Int.floor_le x, Int.lt_floor_add_one x⟩, fun _ _ => Int.floor_eq_iff, primeri_celi_del.2.2.1⟩

/-- Pazi na: za negativno necelo x je ⌊x⌋ za 1 manjši od števila z odrezanimi decimalkami; npr. ⌊−2,3⌋ = −3.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#pazi-celi
besedilo: »Celi del ni odrezan decimalni del: $\lfloor -2{,}3 \rfloor = -3$.« -/
theorem pazi_celi : (∀ x : ℝ, x < 0 → x ∉ range (Int.cast : ℤ → ℝ) → ⌊x⌋ = odrez x - 1) ∧ ⌊(-2.3:ℝ)⌋ = -3 := by
  refine ⟨fun x hx hn => ?_, primeri_celi_del.2.2.2.1⟩
  have c := (Int.ceil_eq_floor_add_one_iff_notMem x).2 hn
  rw [odrez, ite_eq_right (not_le.2 hx), Int.floor_neg]; omega
/-- Pomožna trditev: −1/2 ni celo število.
pomozno -/
theorem ni_celo : (-1 / 2 : ℝ) ∉ range (Int.cast : ℤ → ℝ) := by
  rintro ⟨n, hn⟩
  have h : ((2 * n : ℤ) : ℝ) = ((-1 : ℤ) : ℝ) := by push_cast; linarith
  have := Int.cast_injective h; omega
/-- Predpostavke trditve `pazi_celi` se dajo izpolniti (x = −1/2). -/
example := pazi_celi.1 (-1 / 2) (by norm_num) ni_celo

/-- Ustno vprašanje 1: −2 > −2,3; največje celo število, ki ni večje od −2,3, je −3 (edino s to lastnostjo).
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#ustno1
besedilo: »Število $-2$ je večje od $-2{,}3$, zato ne pride v poštev. Največje celo število, ki ni večje od $-2{,}3$, je $-3$.« -/
theorem ustno1 : (-2:ℝ) > -2.3 ∧ ∀ k : ℤ, IsGreatest {z : ℤ | (z : ℝ) ≤ -2.3} k ↔ k = -3 := by
  refine ⟨by norm_num, fun k => ?_⟩
  rw [← celi_najvecje, primeri_celi_del.2.2.2.1, eq_comm]

/-- Primer 1: cena parkiranja za t ur (prva ura 1 €, vsaka nadaljnja začeta ura 1,50 €): C(t) = 1 + 1,5·(⌈t⌉ − 1).
-/
noncomputable def C (t : ℝ) : ℝ := 1 + 1.5 * ((⌈t⌉ : ℝ) - 1)

/-- Pomožna trditev: za k − 1 < t ≤ k je ⌈t⌉ = k (polna pika na desnem krajišču stopnice).
pomozno -/
theorem ceil_na (t : ℝ) (k : ℤ) (h1 : (k : ℝ) - 1 < t) (h2 : t ≤ k) : ⌈t⌉ = k :=
  Int.ceil_eq_iff.mpr ⟨h1, h2⟩

/-- Predpostavke `ceil_na` se dajo izpolniti (t = k = 1). -/
example : ((1:ℤ) : ℝ) - 1 < 1 ∧ (1:ℝ) ≤ ((1:ℤ) : ℝ) := by norm_num

/-- Pomožna trditev: C(t) = 1 + 1,5(k − 1) natanko za k − 1 < t ≤ k.
pomozno -/
theorem C_na (t : ℝ) (k : ℤ) : C t = 1 + 1.5 * ((k : ℝ) - 1) ↔ (k : ℝ) - 1 < t ∧ t ≤ k := by
  rw [← Int.ceil_eq_iff, C]
  exact ⟨fun h => Int.cast_injective (α := ℝ) (by linarith), fun h => by rw [h]⟩

/-- Razlaga 4: »za vsako začeto uro« se pri natanko 1 uri plača ena ura, pri 1 uri in 1 sekundi dve; k ur se plača natanko za
k − 1 < t ≤ k, zato je polna pika v (k, k), na levem koncu stopnice pa prazen krožec.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#tarife
besedilo: »Pri natanko $1$ uri plačaš eno uro, pri $1$ uri in $1$ sekundi že dve. Polna pika je zato na desnem krajišču stopnice.« -/
theorem tarife : ⌈(1:ℝ)⌉ = 1 ∧ ⌈(1:ℝ) + 1 / 3600⌉ = 2 ∧ (∀ (t : ℝ) (k : ℤ), ⌈t⌉ = k ↔ (k : ℝ) - 1 < t ∧ t ≤ k) ∧
    ∀ k : ℤ, ((k : ℝ), (k : ℝ)) ∈ graf (fun t => (⌈t⌉ : ℝ)) (Ioc ((k : ℝ) - 1) k) ∧
      Krozec (fun t => (⌈t⌉ : ℝ)) (Ioc ((k : ℝ) - 1) k) ((k : ℝ) - 1, k) := by
  refine ⟨by simp, Int.ceil_eq_iff.2 (by norm_num), fun t k => Int.ceil_eq_iff, fun k => ⟨⟨⟨by linarith, le_rfl⟩, by simp⟩,
    krozec_levo (by linarith) fun x hx => ?_⟩⟩
  simp only [Int.ceil_eq_iff.2 hx]

/-- Pogoste napake: na skoku je pri celem delu polna pika na stopnici, ki se tam začne ((n, n); stopnica levo ima krožec),
pri »vsaki začeti uri« (⌈·⌉) pa na stopnici, ki se tam konča ((n, n); stopnica desno ima krožec); nobena funkcija nima dveh.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#ena-pika
besedilo: »Tako bi mejni $x$ dobil dve vrednosti, to pa ni funkcija. Polna je natanko ena pika. Katera, pove besedilo: »vsaka začeta ura« desno, celi del levo.« -/
theorem ena_pika (n : ℤ) : (∀ f D (x y₁ y₂ : ℝ), y₁ ≠ y₂ → ¬ ((x, y₁) ∈ graf f D ∧ (x, y₂) ∈ graf f D)) ∧
    (((n : ℝ), (n : ℝ)) ∈ graf (fun x => (⌊x⌋ : ℝ)) (Ico (n : ℝ) (n + 1)) ∧
      Krozec (fun x => (⌊x⌋ : ℝ)) (Ico ((n : ℝ) - 1) n) (n, (n : ℝ) - 1)) ∧
    (((n : ℝ), (n : ℝ)) ∈ graf (fun x => (⌈x⌉ : ℝ)) (Ioc ((n : ℝ) - 1) n) ∧
      Krozec (fun x => (⌈x⌉ : ℝ)) (Ioc (n : ℝ) (n + 1)) (n, (n : ℝ) + 1)) := by
  refine ⟨fun f D x y₁ y₂ h k => h (k.1.2.trans k.2.2.symm), ⟨⟨⟨le_rfl, by linarith⟩, by simp⟩,
    krozec_desno (by linarith) fun x hx => ?_⟩, (tarife.2.2.2 n).1, krozec_levo (by linarith) fun x hx => ?_⟩
  · have : ⌊x⌋ = n - 1 := Int.floor_eq_iff.2 (by push_cast; exact ⟨hx.1, by linarith [hx.2]⟩)
    simp only [this]; push_cast; ring
  · have : ⌈x⌉ = n + 1 := Int.ceil_eq_iff.2 (by push_cast; exact ⟨by linarith [hx.1], hx.2⟩)
    simp only [this]; push_cast; ring
/-- Predpostavke trditve `ena_pika` se dajo izpolniti. -/
example := (ena_pika 1).1 (fun x => x) univ 1 1 2 (by norm_num)

/-- Primer 1, korak 1: C(t) = 1 natanko za 0 < t ≤ 1; pri t = 1 je začeta ena sama ura.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#parkirnina-1
besedilo: »Za $0 < t \le 1$ plačaš $1\,\text{€}$. Pri natanko $1$ uri druga ura še ni začeta.« -/
theorem parkirnina_1 : (∀ t, C t = 1 ↔ 0 < t ∧ t ≤ 1) ∧ ⌈(1:ℝ)⌉ = 1 ∧ C 1 = 1 := by
  have k : ∀ t, C t = 1 ↔ 0 < t ∧ t ≤ 1 := fun t => by simpa using C_na t 1
  exact ⟨k, by simp, (k 1).2 (by norm_num)⟩

/-- Primer 1, korak 2: C(t) = 1 + 1,5 = 2,5 natanko za 1 < t ≤ 2.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#parkirnina-2
besedilo: »Za $1 < t \le 2$: $1 + 1{,}5 = 2{,}5$, torej $2{,}50\,\text{€}$.« -/
theorem parkirnina_2 : (∀ t, C t = 1 + 1.5 ↔ 1 < t ∧ t ≤ 2) ∧ (1:ℝ) + 1.5 = 2.5 := by
  refine ⟨fun t => ?_, by norm_num⟩
  have := C_na t 2; norm_num at this ⊢; exact this

/-- Primer 1, koraki 1–3: C = 1 € na (0, 1], 1 + 1,5 = 2,50 € na (1, 2], 1 + 2·1,5 = 4 € na (2, 3] in
1 + 3·1,5 = 5,50 € na (3, 4] (pri natanko 1 uri druga ura še ni začeta: C(1) = 1).
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#parkirnina
besedilo: »Za $2 < t \le 3$: $1 + 2 \cdot 1{,}5 = 4$, torej $4\,\text{€}$. Za $3 < t \le 4$: $1 + 3 \cdot 1{,}5 = 5{,}5$, torej $5{,}50\,\text{€}$.« -/
theorem parkirnina (t : ℝ) :
    (0 < t ∧ t ≤ 1 → C t = 1) ∧ (1 < t ∧ t ≤ 2 → C t = 1 + 1.5 ∧ (1:ℝ) + 1.5 = 2.5) ∧
    (2 < t ∧ t ≤ 3 → C t = 1 + 2 * 1.5 ∧ (1:ℝ) + 2 * 1.5 = 4) ∧
    (3 < t ∧ t ≤ 4 → C t = 1 + 3 * 1.5 ∧ (1:ℝ) + 3 * 1.5 = 5.5) := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> rintro ⟨h1, h2⟩
  · rw [C, ceil_na t 1 (by push_cast; linarith) (by push_cast; linarith)]; norm_num
  · rw [C, ceil_na t 2 (by push_cast; linarith) (by push_cast; linarith)]; norm_num
  · rw [C, ceil_na t 3 (by push_cast; linarith) (by push_cast; linarith)]; norm_num
  · rw [C, ceil_na t 4 (by push_cast; linarith) (by push_cast; linarith)]; norm_num

/-- Primer 1, korak 5: 2,5 ∈ (2, 3], zato je C(2,5) = 4.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#parkirnina-5
besedilo: »Čas $2{,}5$ ure leži na intervalu $(2, 3]$, zato je $C(2{,}5) = 4\,\text{€}$.« -/
theorem parkirnina_5 : (2.5:ℝ) ∈ Ioc (2:ℝ) 3 ∧ C 2.5 = 4 := by
  have h : (2.5:ℝ) ∈ Ioc (2:ℝ) 3 := by simp only [mem_Ioc]; norm_num
  exact ⟨h, ((parkirnina 2.5).2.2.1 h).1.trans (by norm_num)⟩

/-- Primer 1, korak 6: višino 4 ima C natanko nad (2, 3]; (3, 4) je na grafu (polna pika), C(3) = 4.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#parkirnina-6
besedilo: »Višino $4\,\text{€}$ ima stopnica nad $(2, 3]$. Njen desni konec, $t = 3$, je polna pika, zato $3$ ure še stanejo $4\,\text{€}$.« -/
theorem parkirnina_6 : {t | C t = 4} = Ioc 2 3 ∧ ((3:ℝ), (4:ℝ)) ∈ graf C (Ioc 2 3) ∧ C 3 = 4 := by
  have k : ∀ t, C t = 4 ↔ 2 < t ∧ t ≤ 3 := fun t => by
    have := C_na t 3; norm_num at this ⊢; exact this
  exact ⟨by ext t; exact k t, ⟨⟨by norm_num, le_rfl⟩, ((k 3).2 (by norm_num)).symm⟩, (k 3).2 (by norm_num)⟩

/-- Primer 1, koraka 5 in 6: C(2,5) = 4 €; za 4 € lahko parkiraš največ 3 ure: C(3) = 4 in za parkirni čas
t > 0 je C(t) ≤ 4 natanko tedaj, ko je t ≤ 3.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#parkirnina-odgovor
besedilo: »Odgovor: za $2{,}5$ ure plačaš $4\,\text{€}$, za $4\,\text{€}$ pa lahko parkiraš največ $3$ ure.« -/
theorem parkirnina_odgovor : C 2.5 = 4 ∧ C 3 = 4 ∧ ∀ t, 0 < t → (C t ≤ 4 ↔ t ≤ 3) := by
  refine ⟨?_, ?_, fun t _ => ?_⟩
  · rw [C, ceil_na 2.5 3 (by norm_num) (by norm_num)]; norm_num
  · rw [C, ceil_na 3 3 (by norm_num) (by norm_num)]; norm_num
  · have e : C t ≤ 4 ↔ ((⌈t⌉ : ℤ) : ℝ) ≤ ((3 : ℤ) : ℝ) := by
      rw [C]; push_cast; constructor <;> intro h <;> linarith
    rw [e, Int.cast_le, Int.ceil_le]; norm_num

/-! ## Vsota absolutnih vrednosti (Razlaga 5, Primer 3) -/

/-- Razlaga 5 (definicija): |a| = a za a ≥ 0 in |a| = −a za a < 0.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#definicija
besedilo: »$$|a| = a, \quad \text{če je } a \ge 0$$ $$|a| = -a, \quad \text{če je } a < 0$$« -/
theorem definicija (a : ℝ) : (0 ≤ a → |a| = a) ∧ (a < 0 → |a| = -a) :=
  ⟨abs_of_nonneg, abs_of_neg⟩

/-- Definicija, prva vrstica: |a| = a natanko za a ≥ 0.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#abs-poz
besedilo: »$$|a| = a, \quad \text{če je } a \ge 0$$« -/
theorem abs_poz (a : ℝ) : |a| = a ↔ a ≥ 0 := abs_eq_self

/-- Definicija, druga vrstica: za a < 0 je |a| = −a (pozitivno število).
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#abs-neg
besedilo: »$$|a| = -a, \quad \text{če je } a < 0$$« -/
theorem abs_nega (a : ℝ) (ha : a < 0) : |a| = -a ∧ 0 < -a := ⟨abs_of_neg ha, by linarith⟩
/-- Predpostavke trditve `abs_nega` se dajo izpolniti. -/
example := abs_nega (-3) (by norm_num)

/-- Ponovitev: |x| je x za x ≥ 0 in −x sicer (x < 0).
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#ponovitev-abs
besedilo: »$|x| = x$ za $x \ge 0$, $|x| = -x$ za $x < 0$« -/
theorem ponovitev_abs (x : ℝ) : |x| = if x ≥ 0 then x else -x := by
  split_ifs with h
  · exact abs_of_nonneg h
  · exact abs_of_neg (not_le.1 h)

/-- Funkcija iz Razlage 5: vsota razdalj do 1 in do −2. -/
noncomputable def kor (x : ℝ) : ℝ := |x - 1| + |x + 2|

/-- Razlaga 5: |x − 1| + |x + 2| ni oblike a|x − p| + q (posebej ni premik |x − p| + q grafa |x|).
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#ni-premik
besedilo: »Funkcija $f(x) = |x - 1| + |x + 2|$ pa je vsota dveh absolutnih vrednosti in ni premik grafa $y = |x|$.« -/
theorem ni_premik : ¬ ∃ a p q : ℝ, ∀ x, kor x = a * |x - p| + q := by
  rintro ⟨a, p, q, h⟩
  have h1 := h (-2); have h2 := h 1; have h3 := h (-1 / 2); have h4 := h 2
  norm_num [kor] at h1 h2 h3 h4
  have ha : a ≠ 0 := by rintro rfl; linarith
  have e1 : (-2 - p) ^ 2 = (1 - p) ^ 2 :=
    sq_eq_sq_iff_abs_eq_abs _ _ |>.2 (mul_left_cancel₀ ha (by linarith))
  have e2 : (-(1 / 2) - p) ^ 2 = (1 - p) ^ 2 :=
    sq_eq_sq_iff_abs_eq_abs _ _ |>.2 (mul_left_cancel₀ ha (by linarith))
  linarith [e1, e2, sq_nonneg p]

/-- Pomožna trditev: točki a < b razdelita os na tri tuje dele (−∞, a), [a, b), [b, ∞).
pomozno -/
theorem tri_deli {a b : ℝ} (h : a < b) : Iio a ∪ Ico a b ∪ Ici b = univ ∧ Disjoint (Iio a) (Ico a b) ∧
    Disjoint (Ico a b) (Ici b) := by
  refine ⟨by rw [Iio_union_Ico_eq_Iio h.le, Iio_union_Ici], Set.disjoint_left.2 fun x hx hy => absurd hy.1 (not_le.2 hx),
    Set.disjoint_left.2 fun x hx hy => absurd hx.2 (not_lt.2 hy)⟩

/-- Razlaga 5: x − 1 = 0 pri x = 1, desno od tam je |x − 1| = x − 1, levo 1 − x; |x + 2| spremeni obliko pri −2; točki
razdelita os na (−∞, −2), [−2, 1), [1, ∞).
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#tri-intervali
besedilo: »Izraz $|x - 1|$ spremeni obliko pri $x = 1$, kjer je $x - 1 = 0$. Izraz $|x + 2|$ jo spremeni pri $x = -2$. Ti dve točki razdelita realno os na tri intervale.« -/
theorem tri_intervali : (∀ x : ℝ, (x - 1 = 0 ↔ x = 1) ∧ (|x - 1| = x - 1 ↔ 1 ≤ x) ∧ (|x - 1| = 1 - x ↔ x ≤ 1)) ∧
    (∀ x : ℝ, (x + 2 = 0 ↔ x = -2) ∧ (|x + 2| = x + 2 ↔ -2 ≤ x) ∧ (|x + 2| = -x - 2 ↔ x ≤ -2)) ∧
    Iio (-2:ℝ) ∪ Ico (-2) 1 ∪ Ici 1 = univ ∧ Disjoint (Iio (-2:ℝ)) (Ico (-2) 1) ∧ Disjoint (Ico (-2:ℝ) 1) (Ici 1) := by
  refine ⟨fun x => ⟨sub_eq_zero, by rw [abs_eq_self, sub_nonneg], ?_⟩, fun x => ⟨?_, ?_, ?_⟩, tri_deli (by norm_num)⟩
  · rw [show 1 - x = -(x - 1) by ring, abs_eq_neg_self, sub_nonpos]
  · constructor <;> intro h <;> linarith
  · rw [abs_eq_self]; constructor <;> intro h <;> linarith
  · rw [show -x - 2 = -(x + 2) by ring, abs_eq_neg_self]; constructor <;> intro h <;> linarith

/-- Razlaga 5 (in blok RACUN): f(x) = |x − 1| + |x + 2| po primerih: za x < −2 je |x − 1| = 1 − x,
|x + 2| = −x − 2 in f(x) = −2x − 1; za −2 ≤ x < 1 je |x − 1| = 1 − x, |x + 2| = x + 2 in f(x) = 3; za x ≥ 1
je |x − 1| = x − 1, |x + 2| = x + 2 in f(x) = 2x + 1.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#korito-po-primerih
besedilo: »$x < -2$: $\lvert x - 1 \rvert = 1 - x$ in $\lvert x + 2 \rvert = -x - 2$, zato je $f(x) = -2x - 1$; - $-2 \le x < 1$: $\lvert x - 1 \rvert = 1 - x$ in $\lvert x + 2 \rvert = x + 2$, zato je $f(x) = 3$; - $x \ge 1$: $\lvert x - 1 \rvert = x - 1$ in $\lvert x + 2 \rvert = x + 2$, zato je $f(x) = 2x + 1$.« -/
theorem korito_po_primerih (x : ℝ) :
    (x < -2 → |x - 1| = 1 - x ∧ |x + 2| = -x - 2 ∧ (1 - x) + (-x - 2) = -2 * x - 1) ∧
    (-2 ≤ x ∧ x < 1 → |x - 1| = 1 - x ∧ |x + 2| = x + 2 ∧ (1 - x) + (x + 2) = 3) ∧
    (1 ≤ x → |x - 1| = x - 1 ∧ |x + 2| = x + 2 ∧ (x - 1) + (x + 2) = 2 * x + 1) := by
  refine ⟨fun h => ⟨?_, ?_, by ring⟩, fun h => ⟨?_, ?_, by ring⟩, fun h => ⟨?_, ?_, by ring⟩⟩
  · rw [abs_of_neg (by linarith)]; ring
  · rw [abs_of_neg (by linarith)]; ring
  · rw [abs_of_neg (by linarith [h.2])]; ring
  · rw [abs_of_nonneg (by linarith [h.1])]
  · rw [abs_of_nonneg (by linarith)]
  · rw [abs_of_nonneg (by linarith)]

/-- Razlaga 5, levi interval: za x < −2 je f(x) = (1 − x) + (−x − 2) = −2x − 1.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#korito-levo
besedilo: »$x < -2$: $\lvert x - 1 \rvert = 1 - x$ in $\lvert x + 2 \rvert = -x - 2$, zato je $f(x) = -2x - 1$« -/
theorem korito_levo (x : ℝ) (h : x < -2) : |x - 1| = 1 - x ∧ |x + 2| = -x - 2 ∧ kor x = -2 * x - 1 := by
  obtain ⟨a, b, c⟩ := (korito_po_primerih x).1 h; exact ⟨a, b, by rw [kor, a, b, c]⟩
/-- Predpostavke trditve `korito_levo` se dajo izpolniti. -/
example := korito_levo (-3) (by norm_num)

/-- Razlaga 5, srednji interval: za −2 ≤ x < 1 je f(x) = (1 − x) + (x + 2) = 3.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#korito-sredina
besedilo: »$-2 \le x < 1$: $\lvert x - 1 \rvert = 1 - x$ in $\lvert x + 2 \rvert = x + 2$, zato je $f(x) = 3$« -/
theorem korito_sredina (x : ℝ) (h : -2 ≤ x) (h' : x < 1) : |x - 1| = 1 - x ∧ |x + 2| = x + 2 ∧ kor x = 3 := by
  obtain ⟨a, b, c⟩ := (korito_po_primerih x).2.1 ⟨h, h'⟩; exact ⟨a, b, by rw [kor, a, b, c]⟩
/-- Predpostavke trditve `korito_sredina` se dajo izpolniti. -/
example := korito_sredina 0 (by norm_num) (by norm_num)

/-- Razlaga 5, desni interval: za x ≥ 1 je f(x) = (x − 1) + (x + 2) = 2x + 1.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#korito-desno
besedilo: »$x \ge 1$: $\lvert x - 1 \rvert = x - 1$ in $\lvert x + 2 \rvert = x + 2$, zato je $f(x) = 2x + 1$« -/
theorem korito_desno (x : ℝ) (h : x ≥ 1) : |x - 1| = x - 1 ∧ |x + 2| = x + 2 ∧ kor x = 2 * x + 1 := by
  obtain ⟨a, b, c⟩ := (korito_po_primerih x).2.2 h; exact ⟨a, b, by rw [kor, a, b, c]⟩
/-- Predpostavke trditve `korito_desno` se dajo izpolniti. -/
example := korito_desno 2 (by norm_num)

/-- Razlaga 5 (Uganka 2) in Drugače: Na sliki: vsota razdalj |x − 1| + |x + 2| je vedno vsaj 3 m, enaka 3 natanko
za −2 ≤ x ≤ 1 (najboljših mest je neskončno mnogo); deska pri 2 je oddaljena 4 + 1 = 3 + 2·1 = 5. Razlaga 7:
enačba |x − 1| + |x + 2| = 2 nima rešitve.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#korito-dno
besedilo: »Vsota je najmanjša, $3\,\mathrm{m}$, kjerkoli med hladilnikom in štedilnikom: najboljših mest je neskončno mnogo.« -/
theorem korito_dno :
    (∀ x : ℝ, 3 ≤ |x - 1| + |x + 2|) ∧ (∀ x : ℝ, |x - 1| + |x + 2| = 3 ↔ -2 ≤ x ∧ x ≤ 1) ∧
    {x : ℝ | |x - 1| + |x + 2| = 3}.Infinite ∧ |(2:ℝ) - 1| + |(2:ℝ) + 2| = 5 ∧ (3:ℝ) + 2 * 1 = 5 ∧
    (∀ x : ℝ, |x - 1| + |x + 2| ≠ 2) := by
  have hmin : ∀ x : ℝ, 3 ≤ |x - 1| + |x + 2| := fun x => by
    rcases lt_or_ge x (-2) with h | h
    · rw [abs_of_neg (by linarith : x - 1 < 0), abs_of_neg (by linarith : x + 2 < 0)]; linarith
    rcases lt_or_ge x 1 with h' | h'
    · rw [abs_of_neg (by linarith : x - 1 < 0), abs_of_nonneg (by linarith : 0 ≤ x + 2)]; linarith
    · rw [abs_of_nonneg (by linarith : 0 ≤ x - 1), abs_of_nonneg (by linarith : 0 ≤ x + 2)]; linarith
  have heq : ∀ x : ℝ, |x - 1| + |x + 2| = 3 ↔ -2 ≤ x ∧ x ≤ 1 := fun x => by
    rcases lt_or_ge x (-2) with h | h
    · rw [abs_of_neg (by linarith : x - 1 < 0), abs_of_neg (by linarith : x + 2 < 0)]
      constructor
      · intro h'; exfalso; linarith
      · intro h'; linarith [h'.1]
    rcases lt_or_ge x 1 with h' | h'
    · rw [abs_of_neg (by linarith : x - 1 < 0), abs_of_nonneg (by linarith : 0 ≤ x + 2)]
      constructor
      · intro _; exact ⟨h, h'.le⟩
      · intro _; ring
    · rw [abs_of_nonneg (by linarith : 0 ≤ x - 1), abs_of_nonneg (by linarith : 0 ≤ x + 2)]
      constructor
      · intro h''; exact ⟨h, by linarith⟩
      · intro h''; linarith [h''.2]
  refine ⟨hmin, heq, ?_, by norm_num, by norm_num, fun x h => by linarith [hmin x]⟩
  have : {x : ℝ | |x - 1| + |x + 2| = 3} = Icc (-2) 1 := by
    ext x; simp only [mem_ofPred_eq, mem_Icc]; exact heq x
  rw [this]; exact Icc_infinite (by norm_num)

/-- Povzetek: najmanjša vrednost funkcije |x − 1| + |x + 2| je 3, dosežena natanko na [−2, 1].
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#korito-povzetek
besedilo: »$y = |x - 1| + |x + 2|$ je korito z dnom $3$ na $[-2, 1]$.« -/
theorem korito_povzetek : IsLeast (range kor) 3 ∧ {x | kor x = 3} = Icc (-2) 1 :=
  ⟨⟨⟨0, by norm_num [kor]⟩, by rintro _ ⟨x, rfl⟩; exact korito_dno.1 x⟩, by ext x; exact korito_dno.2.1 x⟩

/-- Na sliki: razdalja od H (−2) do Š (1) je 3; za desko x med njima je vsota razdalj enaka dolžini HŠ; pri x = 2 sta razdalji
3 + 1 in 1, skupaj 3 + 2 · 1 = 5.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#razdalje
besedilo: »Če je deska med H in Š, razdalji do njiju skupaj pokrijeta natanko daljico HŠ, torej $3\,\mathrm{m}$. Če je zunaj, na primer pri $2$, pot do H prečka vso daljico in še $1\,\mathrm{m}$, pot do Š pa je spet $1\,\mathrm{m}$: skupaj $3 + 2 \cdot 1 = 5$. Zato je dno grafa-korita ravno, na višini $3$, kolikor meri daljica HŠ.« -/
theorem razdalje : dist (-2:ℝ) 1 = 3 ∧ (∀ x ∈ Icc (-2:ℝ) 1, dist x (-2) + dist x 1 = dist (-2:ℝ) 1) ∧
    dist (2:ℝ) (-2) = 3 + 1 ∧ dist (2:ℝ) 1 = 1 ∧ dist (2:ℝ) (-2) + dist (2:ℝ) 1 = 3 + 2 * 1 ∧ (3:ℝ) + 2 * 1 = 5 := by
  have a : dist (-2:ℝ) 1 = 3 := by rw [Real.dist_eq]; norm_num
  have b : dist (2:ℝ) (-2) = 3 + 1 := by rw [Real.dist_eq]; norm_num
  have c : dist (2:ℝ) 1 = 1 := by rw [Real.dist_eq]; norm_num
  refine ⟨a, fun x hx => ?_, b, c, by rw [b, c]; norm_num, by norm_num⟩
  rw [a, Real.dist_eq, Real.dist_eq, sub_neg_eq_add, add_comm]; exact (korito_dno.2.1 x).2 hx
/-- Predpostavke trditve `razdalje` se dajo izpolniti (deska pri 0). -/
example := razdalje.2.1 0 (by simp only [mem_Icc]; norm_num)

/-- Simulacija: −|x − 2| − 1 ima največjo vrednost −1 natanko pri x = 2 (teme (2, −1), graf obrnjen navzdol); graf je slika grafa
|x| pri (x, y) ↦ (x + 2, −y − 1).
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#simulacija
besedilo: »teme »V« premakne v $(2, -1)$ in kako se graf obrne navzdol, kot napove zapis $y = -|x - 2| - 1$.« -/
theorem simulacija : (∀ x : ℝ, -|x - 2| - 1 ≤ -1 ∧ (-|x - 2| - 1 = -1 ↔ x = 2)) ∧
    graf (fun x => -|x - 2| - 1) univ = (fun p : ℝ × ℝ => (p.1 + 2, -p.2 - 1)) '' graf (fun x => |x|) univ := by
  refine ⟨fun x => ⟨by linarith [abs_nonneg (x - 2)], ⟨fun h => ?_, fun h => by rw [h]; norm_num⟩⟩, ?_⟩
  · have : |x - 2| = 0 := by linarith
    exact sub_eq_zero.1 (abs_eq_zero.1 this)
  · ext ⟨a, b⟩; constructor
    · rintro ⟨_, h⟩; exact ⟨(a - 2, |a - 2|), ⟨mem_univ _, rfl⟩, by simp only at h; rw [h]; simp⟩
    · rintro ⟨⟨u, v⟩, ⟨_, h⟩, e⟩
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
      exact ⟨mem_univ _, by simp only at h ⊢; rw [h]; simp⟩

/-- Pogoste napake: |x − 1| + |x + 2| ni |2x + 1| (pri x = 0 je leva stran 3, desna 1); za x < 1 je
|x − 1| = −(x − 1) = −x + 1, ne −x − 1; vsota absolutnih vrednosti ni nikoli negativna.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#napake-abs
besedilo: »(višja raven) **Združevanje absolutnih vrednosti.** »$|x - 1| + |x + 2| = |2x + 1|$.« Pri $x = 0$ je leva stran $3$, desna $1$. Vsoto absolutnih vrednosti razstaviš po primerih, ne zložiš v eno absolutno vrednost.« -/
theorem napake_abs :
    |(0:ℝ) - 1| + |(0:ℝ) + 2| = 3 ∧ |2 * (0:ℝ) + 1| = 1 ∧ (∀ x : ℝ, x < 1 → |x - 1| = -x + 1 ∧ |x - 1| ≠ -x - 1) ∧
    ∀ a b : ℝ, 0 ≤ |a| + |b| := by
  refine ⟨by norm_num, by norm_num, fun x hx => ⟨by rw [abs_of_neg (by linarith)]; ring, ?_⟩,
    fun a b => by positivity⟩
  rw [abs_of_neg (by linarith)]; intro h; linarith

/-- Pogoste napake: za x < 1 je |x − 1| = −(x − 1) = −x + 1 (učenčev −x − 1 je napačen, pri x = 0 da celo −1 < 0); vsota
absolutnih vrednosti ni nikoli negativna.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#oklepaj
besedilo: »Pravilno je $-(x - 1) = -x + 1$: minus spremeni predznak **obema** členoma. Hiter preizkus: vsota absolutnih vrednosti nikoli ni negativna.« -/
theorem oklepaj : (∀ x : ℝ, x < 1 → |x - 1| = -(x - 1) ∧ -(x - 1) = -x + 1 ∧ |x - 1| ≠ -x - 1) ∧
    -(0:ℝ) - 1 < 0 ∧ ∀ a b : ℝ, ¬ |a| + |b| < 0 :=
  ⟨fun x h => ⟨abs_of_neg (by linarith), by ring, (napake_abs.2.2.1 x h).2⟩, by norm_num,
    fun a b => not_lt.2 (napake_abs.2.2.2 a b)⟩
/-- Predpostavke trditve `oklepaj` se dajo izpolniti. -/
example := oklepaj.1 0 (by norm_num)

/-- Pazi na: |x − 1| = −x + 1 velja natanko za x ≤ 1, torej za vsak x < 1.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#pazi-minus
besedilo: »za $x < 1$ je $|x - 1| = -x + 1$« -/
theorem pazi_minus : (∀ x : ℝ, |x - 1| = -x + 1 ↔ x ≤ 1) ∧ ∀ x < (1:ℝ), |x - 1| = -x + 1 := by
  have k : ∀ x : ℝ, |x - 1| = -x + 1 ↔ x ≤ 1 := fun x => by rw [neg_add_eq_sub]; exact (tri_intervali.1 x).2.2
  exact ⟨k, fun x h => (k x).2 h.le⟩
/-- Predpostavke trditve `pazi_minus` se dajo izpolniti. -/
example := pazi_minus.2 0 (by norm_num)

/-- Primer 3, formula: razdalja med x in a je |x − a|; vsota razdalj do 1 in −2 je ≤ 5 natanko tedaj, ko je
|x − 1| + |x + 2| ≤ 5.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#razdalja
besedilo: »Razdalja med točkama $x$ in $a$ na premici je $|x - a|$. Rešujemo neenačbo $|x - 1| + |x + 2| \le 5$.« -/
theorem razdalja : (∀ x a : ℝ, dist x a = |x - a|) ∧
    ∀ x : ℝ, dist x 1 + dist x (-2) ≤ 5 ↔ |x - 1| + |x + 2| ≤ 5 :=
  ⟨Real.dist_eq, fun x => by rw [Real.dist_eq, Real.dist_eq, sub_neg_eq_add]⟩

/-- Primer 3, korak 1: razdalja do štedilnika je |x − 1|, do hladilnika |x − (−2)| = |x + 2|; vsota je f iz razlage.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#primer3-1
besedilo: »Razdalja do štedilnika je $|x - 1|$, do hladilnika $|x - (-2)| = |x + 2|$. To je funkcija $f$ iz razlage (točka 5).« -/
theorem primer3_1 (x : ℝ) : dist x 1 = |x - 1| ∧ dist x (-2) = |x - (-2)| ∧ |x - (-2)| = |x + 2| ∧
    dist x 1 + dist x (-2) = kor x := by
  have e : |x - (-2)| = |x + 2| := by rw [sub_neg_eq_add]
  exact ⟨Real.dist_eq _ _, Real.dist_eq _ _, e, by rw [kor, ← e, Real.dist_eq, Real.dist_eq]⟩

/-- Primer 3, korak 2: za −2 ≤ x < 1 je f(x) = 3 ≤ 5.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#primer3-2
besedilo: »Na dnu korita, za $-2 \le x < 1$, je $f(x) = 3 \le 5$. Vse te lege ustrezajo.« -/
theorem primer3_2 (x : ℝ) (h : -2 ≤ x) (h' : x < 1) : kor x = 3 ∧ (3:ℝ) ≤ 5 ∧ kor x ≤ 5 := by
  have a := (korito_sredina x h h').2.2; exact ⟨a, by norm_num, by rw [a]; norm_num⟩
/-- Predpostavke trditve `primer3_2` se dajo izpolniti. -/
example := primer3_2 0 (by norm_num) (by norm_num)

/-- Primer 3, korak 3: na levem delu (x < −2) je f(x) = −2x − 1 in f(x) = 5 ⇔ −2x − 1 = 5 ⇔ x = −3; −3 < −2.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#primer3-3
besedilo: »Levo velja $f(x) = -2x - 1$. Meja: $-2x - 1 = 5$, torej $x = -3$.« -/
theorem primer3_3 : (∀ x : ℝ, x < -2 → kor x = -2 * x - 1 ∧ (kor x = 5 ↔ x = -3)) ∧
    (∀ x : ℝ, -2 * x - 1 = 5 ↔ x = -3) ∧ (-3:ℝ) < -2 :=
  ⟨fun x h => ⟨(korito_levo x h).2.2, by rw [(korito_levo x h).2.2]; exact ⟨fun k => by linarith, fun k => by linarith⟩⟩,
    fun x => ⟨fun k => by linarith, fun k => by linarith⟩, by norm_num⟩
/-- Predpostavke trditve `primer3_3` se dajo izpolniti. -/
example := primer3_3.1 (-3) (by norm_num)

/-- Primer 3, korak 4: na desnem delu (x ≥ 1) je f(x) = 2x + 1 in f(x) = 5 ⇔ 2x + 1 = 5 ⇔ x = 2; 2 ≥ 1.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#primer3-4
besedilo: »Desno velja $f(x) = 2x + 1$. Meja: $2x + 1 = 5$, torej $x = 2$.« -/
theorem primer3_4 : (∀ x : ℝ, x ≥ 1 → kor x = 2 * x + 1 ∧ (kor x = 5 ↔ x = 2)) ∧
    (∀ x : ℝ, 2 * x + 1 = 5 ↔ x = 2) ∧ (2:ℝ) ≥ 1 :=
  ⟨fun x h => ⟨(korito_desno x h).2.2, by rw [(korito_desno x h).2.2]; exact ⟨fun k => by linarith, fun k => by linarith⟩⟩,
    fun x => ⟨fun k => by linarith, fun k => by linarith⟩, by norm_num⟩
/-- Predpostavke trditve `primer3_4` se dajo izpolniti. -/
example := primer3_4.1 2 (by norm_num)

/-- Primer 3, korak 5: f(−3) = |−3 − 1| + |−3 + 2| = 4 + 1 = 5, f(2) = 1 + 4 = 5.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#primer3-5
besedilo: »Preizkus: $f(-3) = |-3 - 1| + |-3 + 2| = 4 + 1 = 5$ in $f(2) = 1 + 4 = 5$.« -/
theorem primer3_5 : kor (-3) = |(-3:ℝ) - 1| + |(-3:ℝ) + 2| ∧ |(-3:ℝ) - 1| + |(-3:ℝ) + 2| = 4 + 1 ∧ (4:ℝ) + 1 = 5 ∧
    kor 2 = 1 + 4 ∧ (1:ℝ) + 4 = 5 := ⟨rfl, by norm_num, by norm_num, by norm_num [kor], by norm_num⟩

/-- Primer 3 (in blok RACUN): |x − 1| + |x + 2| ≤ 5 ⟺ x ∈ [−3, 2]; meji −2x − 1 = 5 ⟺ x = −3 in 2x + 1 = 5 ⟺
x = 2; preizkus f(−3) = 4 + 1 = 5, f(2) = 1 + 4 = 5.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#primer3
besedilo: »Odgovor: $x \in [-3, 2]$.« -/
theorem primer3 :
    (∀ x : ℝ, |x - 1| + |x + 2| ≤ 5 ↔ -3 ≤ x ∧ x ≤ 2) ∧ (∀ x : ℝ, -2 * x - 1 = 5 ↔ x = -3) ∧
    (∀ x : ℝ, 2 * x + 1 = 5 ↔ x = 2) ∧ |(-3:ℝ) - 1| + |(-3:ℝ) + 2| = 4 + 1 ∧ (4:ℝ) + 1 = 5 ∧
    |(2:ℝ) - 1| + |(2:ℝ) + 2| = 1 + 4 ∧ (1:ℝ) + 4 = 5 := by
  refine ⟨fun x => ?_, fun x => ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩,
    fun x => ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num, by norm_num, by norm_num,
    by norm_num⟩
  rcases lt_or_ge x (-2) with h | h
  · rw [abs_of_neg (by linarith : x - 1 < 0), abs_of_neg (by linarith : x + 2 < 0)]
    constructor
    · intro h'; exact ⟨by linarith, by linarith⟩
    · intro h'; linarith [h'.1]
  rcases lt_or_ge x 1 with h' | h'
  · rw [abs_of_neg (by linarith : x - 1 < 0), abs_of_nonneg (by linarith : 0 ≤ x + 2)]
    constructor
    · intro _; exact ⟨by linarith, by linarith⟩
    · intro _; linarith
  · rw [abs_of_nonneg (by linarith : 0 ≤ x - 1), abs_of_nonneg (by linarith : 0 ≤ x + 2)]
    constructor
    · intro h''; exact ⟨by linarith, by linarith⟩
    · intro h''; linarith [h''.2]

/-! ## |f(x)| in f(|x|) (Razlaga 6) -/

/-- Primer 3, korak 6: f(x) ≤ 5 natanko na [−3, 2].
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#primer3-6
besedilo: »Na grafu leži korito pod premico $y = 5$ ali na njej od $-3$ do $2$« -/
theorem primer3_6 : {x | kor x ≤ 5} = Icc (-3) 2 := by ext x; exact primer3.1 x

/-- Razlaga 6, Povzetek in Ustno vprašanje 3: |f(x)| = f(x), kjer je f(x) ≥ 0, in −f(x), kjer je f(x) < 0 (graf
ni pod osjo x); f(|x|) = f(x) za x ≥ 0, f(|x|) = f(−x) za x < 0, zato je f(|x|) soda funkcija.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#abs-f-in-f-abs
besedilo: »Del grafa nad osjo $x$ ostane, del pod osjo $x$ pa prezrcalimo čez os $x$ navzgor, zato graf ne leži pod osjo $x$. Pri $y = f(|x|)$ vzamemo absolutno vrednost spremenljivke, zato za $x \ge 0$ velja $f(|x|) = f(x)$ in desna polovica grafa ostane. Levo polovico dobimo kot zrcalno sliko desne čez os $y$, zato je $f(|x|)$ soda funkcija.« -/
theorem abs_f_in_f_abs (f : ℝ → ℝ) (x : ℝ) :
    (0 ≤ f x → |f x| = f x) ∧ (f x < 0 → |f x| = -f x) ∧ 0 ≤ |f x| ∧ (0 ≤ x → f |x| = f x) ∧
    (x < 0 → f |x| = f (-x)) ∧ f |(-x)| = f |x| := by
  refine ⟨abs_of_nonneg, abs_of_neg, abs_nonneg _, fun h => by rw [abs_of_nonneg h], fun h => by
    rw [abs_of_neg h], by rw [abs_neg]⟩

/-- Razlaga 6: graf |f(x)| sestavljajo točke grafa f, ki niso pod osjo x, in zrcalne slike (x, −y) točk pod njo.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#graf-abs-f
besedilo: »$y = |f(x)|$: absolutno vrednost vzamemo na koncu, od **vrednosti**. Kar je nad osjo $x$, ostane. Kar je pod njo, prezrcalimo čez os $x$ navzgor.« -/
theorem graf_abs_f (f : ℝ → ℝ) : graf (fun x => |f x|) univ = (graf f univ ∩ {p | 0 ≤ p.2}) ∪
    (fun p : ℝ × ℝ => (p.1, -p.2)) '' (graf f univ ∩ {p | p.2 < 0}) := by
  ext ⟨a, b⟩; constructor
  · rintro ⟨_, h⟩
    simp only at h
    rcases le_or_gt 0 (f a) with k | k
    · left; rw [abs_of_nonneg k] at h; exact ⟨⟨mem_univ _, h⟩, by simp only [h]; exact k⟩
    · right; rw [abs_of_neg k] at h
      exact ⟨(a, f a), ⟨⟨mem_univ _, rfl⟩, k⟩, by rw [h]⟩
  · rintro (⟨⟨_, h⟩, k⟩ | ⟨⟨u, v⟩, ⟨⟨_, h⟩, k⟩, e⟩)
    · simp only at h; exact ⟨mem_univ _, by simp only; rw [abs_of_nonneg (by rw [← h]; exact k), h]⟩
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
      simp only at h; exact ⟨mem_univ _, by simp only; rw [abs_of_neg (by rw [← h]; exact k), h]⟩

/-- Razlaga 6: f(|x|) = f(x) za x ≥ 0 in f(−x) za x < 0; graf f(|x|) sestavljata desna polovica grafa f in njena zrcalna slika
čez os y.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#graf-f-abs
besedilo: »$y = f(|x|)$: absolutno vrednost vzamemo od **spremenljivke**. Za $x \ge 0$ je $f(|x|) = f(x)$, desna polovica ostane. Za $x < 0$ je $f(|x|) = f(-x)$, zato je leva polovica zrcalna slika desne čez os $y$.« -/
theorem graf_f_abs (f : ℝ → ℝ) : (∀ x ≥ (0:ℝ), f |x| = f x) ∧ (∀ x < (0:ℝ), f |x| = f (-x)) ∧
    graf (fun x => f |x|) univ = (graf f univ ∩ {p | 0 ≤ p.1}) ∪
      (fun p : ℝ × ℝ => (-p.1, p.2)) '' (graf f univ ∩ {p | 0 ≤ p.1}) := by
  refine ⟨fun x h => by rw [abs_of_nonneg h], fun x h => by rw [abs_of_neg h], ?_⟩
  ext ⟨a, b⟩; constructor
  · rintro ⟨_, h⟩
    simp only at h
    rcases le_or_gt 0 a with k | k
    · left; rw [abs_of_nonneg k] at h; exact ⟨⟨mem_univ _, h⟩, k⟩
    · right; rw [abs_of_neg k] at h
      exact ⟨(-a, b), ⟨⟨mem_univ _, h⟩, by simp only [mem_ofPred_eq]; linarith⟩, by simp⟩
  · rintro (⟨⟨_, h⟩, k⟩ | ⟨⟨u, v⟩, ⟨⟨_, h⟩, k⟩, e⟩)
    · exact ⟨mem_univ _, by simp only at h k ⊢; rw [abs_of_nonneg k]; exact h⟩
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
      exact ⟨mem_univ _, by simp only at h k ⊢; rw [abs_neg, abs_of_nonneg k]; exact h⟩
/-- Predpostavke trditve `graf_f_abs` se dajo izpolniti (f(x) = x − 2). -/
example := And.intro ((graf_f_abs (fun x => x - 2)).1 3 (by norm_num)) ((graf_f_abs (fun x => x - 2)).2.1 (-3) (by norm_num))

/-- Povzetek, |f(x)| po točkah: (x, y) je na grafu |f| natanko tedaj, ko je y ≥ 0 in je (x, y) ali njeno zrcalo (x, −y) na
grafu f.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#povzetek-abs-f
besedilo: »$y = |f(x)|$: del pod osjo $x$ prezrcališ navzgor.« -/
theorem povzetek_abs_f (f : ℝ → ℝ) (x y : ℝ) : (x, y) ∈ graf (fun x => |f x|) univ ↔
    0 ≤ y ∧ ((x, y) ∈ graf f univ ∨ (x, -y) ∈ graf f univ) := by
  simp only [graf, mem_ofPred_eq, mem_univ, true_and]
  constructor
  · intro h
    replace h := h.symm
    refine ⟨h ▸ abs_nonneg _, ?_⟩
    rcases abs_choice (f x) with k | k
    · left; rw [← h, k]
    · right; rw [← h, k, neg_neg]
  · rintro ⟨h, k | k⟩
    · rw [← k, abs_of_nonneg h]
    · rw [← k, abs_neg, abs_of_nonneg h]

/-- Povzetek, f(|x|) po točkah: za x ≥ 0 sta (x, y) in (−x, y) na grafu f(|x|) natanko tedaj, ko je (x, y) na grafu f.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#povzetek-f-abs
besedilo: »$y = f(|x|)$: desno polovico prezrcališ na levo.« -/
theorem povzetek_f_abs (f : ℝ → ℝ) (x y : ℝ) (hx : 0 ≤ x) : ((x, y) ∈ graf (fun x => f |x|) univ ↔ (x, y) ∈ graf f univ) ∧
    ((-x, y) ∈ graf (fun x => f |x|) univ ↔ (x, y) ∈ graf f univ) := by
  simp only [graf, mem_ofPred_eq, mem_univ, true_and, abs_neg, abs_of_nonneg hx, and_self]
/-- Predpostavke trditve `povzetek_f_abs` se dajo izpolniti. -/
example := povzetek_f_abs (fun x => x - 2) 3 1 (by norm_num)

/-- Ponovitev: |f(x)| je f(x), kjer je f(x) ≥ 0, pod osjo x pa zrcalna vrednost −f(x).
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#ponovitev-abs-f
besedilo: »višja raven: $y = |f(x)|$ del pod osjo $x$ prezrcali navzgor« -/
theorem ponovitev_abs_f (f : ℝ → ℝ) (x : ℝ) : |f x| = if f x ≥ 0 then f x else -f x := ponovitev_abs (f x)

/-- Ponovitev: f(|x|) je edina soda funkcija, ki se z f ujema za x ≥ 0 (desna polovica, prezrcaljena na levo).
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#ponovitev-f-abs
besedilo: »višja raven: $y = f(|x|)$ desno polovico prezrcali na levo« -/
theorem ponovitev_f_abs (f g : ℝ → ℝ) : ((∀ x, g (-x) = g x) ∧ EqOn g f (Ici 0)) ↔ g = fun x => f |x| := by
  constructor
  · rintro ⟨s, e⟩; funext x
    rw [← e (abs_nonneg x)]
    rcases abs_choice x with k | k <;> rw [k]
    exact (s x).symm
  · rintro rfl; exact ⟨fun x => by simp only [abs_neg], fun x hx => by simp only [abs_of_nonneg (mem_Ici.1 hx)]⟩

/-- Razlaga 6 (sliki) in Pogoste napake: za f(x) = x − 2 ima |x − 2| teme (2, 0) (najmanjša vrednost 0 natanko
pri x = 2), |x| − 2 pa teme (0, −2) (najmanjša vrednost −2 natanko pri x = 0, graf je lahko pod osjo x).
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#dve-temeni
besedilo: »Za $f(x) = x - 2$ dobimo $|x - 2|$ s temenom v $(2, 0)$ in $|x| - 2$ s temenom v $(0, -2)$« -/
theorem dve_temeni :
    (∀ x : ℝ, 0 ≤ |x - 2| ∧ (|x - 2| = 0 ↔ x = 2)) ∧ (∀ x : ℝ, -2 ≤ |x| - 2 ∧ (|x| - 2 = -2 ↔ x = 0)) ∧
    |(1:ℝ)| - 2 < 0 := by
  refine ⟨fun x => ⟨abs_nonneg _, by rw [abs_eq_zero, sub_eq_zero]⟩,
    fun x => ⟨by linarith [abs_nonneg x], ⟨fun h => abs_eq_zero.mp (by linarith), by rintro rfl; norm_num⟩⟩,
    by norm_num⟩

/-- Pogoste napake: f(|x|) ima pri x in −x isto vrednost (zrcalo čez os y) in je lahko pod osjo x: |x| − 2 < 0 natanko za
−2 < x < 2, |x − 2| pa nikoli.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#zamenjava
besedilo: »Pri $f(|x|)$ pa se desna polovica prezrcali čez os $y$; graf je lahko tudi pod osjo $x$.« -/
theorem zamenjava : (∀ (f : ℝ → ℝ) (x : ℝ), f |(-x)| = f |x|) ∧ (∀ x : ℝ, |x| - 2 < 0 ↔ -2 < x ∧ x < 2) ∧
    (∀ x : ℝ, ¬ |x - 2| < 0) ∧ |(0:ℝ)| - 2 = -2 :=
  ⟨fun f x => by rw [abs_neg], fun x => by rw [sub_neg, abs_lt], fun x => not_lt.2 (abs_nonneg _), by norm_num⟩

/-- Razlaga 6, Premisli 2: za f(x) = x² − 4 je f(|x|) = f(x) (soda funkcija, graf se ne spremeni).
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#premisli2
besedilo: »Nič se ne spremeni. Funkcija $x^2 - 4$ je soda, ker je $(-x)^2 = x^2$.« -/
theorem premisli2 (x : ℝ) : |x| ^ 2 - 4 = x ^ 2 - 4 := by rw [sq_abs]

/-- Razlaga 7: rešitve f(x) = c so abscise presečišč grafa s premico y = c, rešitve f(x) ≤ c pa x, kjer graf leži
pod premico ali na njej.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#enacba-z-grafa
besedilo: »Abscise presečišč z grafom so rešitve, število presečišč je število rešitev. Neenačbo $f(x) \le c$ rešijo tisti $x$, pri katerih graf leži pod premico ali na njej.« -/
theorem enacba_z_grafa (f : ℝ → ℝ) (c : ℝ) :
    {x | f x = c} = Prod.fst '' ({P : ℝ × ℝ | P.2 = f P.1} ∩ {P | P.2 = c}) ∧
    {x | f x ≤ c} = {x | ∃ y, y = f x ∧ y ≤ c} := by
  constructor
  · ext x
    constructor
    · intro h; exact ⟨(x, c), ⟨(h : f x = c).symm, rfl⟩, rfl⟩
    · rintro ⟨⟨u, v⟩, ⟨h1, h2⟩, rfl⟩
      change v = f u at h1
      change v = c at h2
      change f u = c
      rw [← h1, h2]
  · ext x; simp

/-! ## Primer 2 in Primer 4: |x² − 4| -/

/-- Primer 2, koraki 1–3: x² − 4 = 0 ⟺ x = −2 ali x = 2; x² − 4 ≥ 0 natanko za x ≤ −2 ali x ≥ 2 (to je |x| ≥ 2),
tam |x² − 4| = x² − 4; za −2 < x < 2 je x² − 4 < 0 in |x² − 4| = −(x² − 4) = 4 − x².
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#primer2-po-primerih
besedilo: »Odgovor: $f(x) = x^2 - 4$ za $|x| \ge 2$ (to je $x \le -2$ ali $x \ge 2$), $f(x) = 4 - x^2$ za $|x| < 2$.« -/
theorem primer2_po_primerih (x : ℝ) :
    (x ^ 2 - 4 = 0 ↔ x = -2 ∨ x = 2) ∧ (0 ≤ x ^ 2 - 4 ↔ x ≤ -2 ∨ 2 ≤ x) ∧ (x ≤ -2 ∨ 2 ≤ x ↔ 2 ≤ |x|) ∧
    (x ≤ -2 ∨ 2 ≤ x → |x ^ 2 - 4| = x ^ 2 - 4) ∧
    (-2 < x ∧ x < 2 → x ^ 2 - 4 < 0 ∧ |x ^ 2 - 4| = -(x ^ 2 - 4) ∧ -(x ^ 2 - 4) = 4 - x ^ 2) := by
  have hge : 0 ≤ x ^ 2 - 4 ↔ x ≤ -2 ∨ 2 ≤ x := by
    constructor
    · intro h
      rcases le_or_gt x (-2) with h1 | h1
      · exact Or.inl h1
      rcases le_or_gt 2 x with h2 | h2
      · exact Or.inr h2
      nlinarith
    · rintro (h | h)
      · nlinarith [mul_nonneg (by linarith : (0:ℝ) ≤ -2 - x) (by linarith : (0:ℝ) ≤ 2 - x)]
      · nlinarith [mul_nonneg (by linarith : (0:ℝ) ≤ x - 2) (by linarith : (0:ℝ) ≤ x + 2)]
  refine ⟨?_, hge, le_abs'.symm, fun h => abs_of_nonneg (hge.mpr h), fun h => ?_⟩
  · constructor
    · intro h
      have : (x + 2) * (x - 2) = 0 := by ring_nf; linarith
      rcases mul_eq_zero.mp this with h1 | h1
      · left; linarith
      · right; linarith
    · rintro (rfl | rfl) <;> norm_num
  · have hp := mul_pos (by linarith [h.1] : (0:ℝ) < x + 2) (by linarith [h.2] : (0:ℝ) < 2 - x)
    exact ⟨by nlinarith, abs_of_neg (by nlinarith), by ring⟩

/-- Funkcija iz Primera 2: |x² − 4|. -/
noncomputable def pr (x : ℝ) : ℝ := |x ^ 2 - 4|

/-- Primer 2, formula: za a = x² − 4 je |a| = a natanko za a ≥ 0, za a < 0 pa |a| = −a.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#primer2-formula
besedilo: »$|a| = a$, če je $a \ge 0$, in $|a| = -a$, če je $a < 0$. Tu je $a = x^2 - 4$.« -/
theorem primer2_formula (x a : ℝ) (ha : a = x ^ 2 - 4) : (|a| = a ↔ a ≥ 0) ∧ (a < 0 → |a| = -a) ∧
    pr x = if a ≥ 0 then a else -a := by
  refine ⟨abs_eq_self, abs_of_neg, ?_⟩
  rw [pr, ← ha]; exact ponovitev_abs a
/-- Predpostavke trditve `primer2_formula` se dajo izpolniti (x = 1, a = −3). -/
example := (primer2_formula 1 (-3) (by norm_num)).2.1 (by norm_num)

/-- Primer 2, korak 1: graf x² − 4 je graf x², premaknjen za 4 navzdol; os x seka, kjer je x² = 4, tj. x = ±2; x² − 4 < 0
natanko za −2 < x < 2.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#primer2-1
besedilo: »Graf $y = x^2 - 4$ je parabola $y = x^2$, premaknjena za $4$ navzdol. Os $x$ seka, kjer je $x^2 = 4$: pri $x = -2$ in $x = 2$. Vmes je pod osjo.« -/
theorem primer2_1 : graf (fun x => x ^ 2 - 4) univ = (fun p : ℝ × ℝ => (p.1, p.2 - 4)) '' graf (fun x => x ^ 2) univ ∧
    (∀ x : ℝ, (x ^ 2 - 4 = 0 ↔ x ^ 2 = 4) ∧ (x ^ 2 = 4 ↔ x = -2 ∨ x = 2)) ∧
    ∀ x : ℝ, x ^ 2 - 4 < 0 ↔ -2 < x ∧ x < 2 := by
  refine ⟨?_, fun x => ⟨sub_eq_zero, by rw [← sub_eq_zero]; exact (primer2_po_primerih x).1⟩, fun x => ?_⟩
  · ext ⟨a, b⟩; constructor
    · rintro ⟨_, h⟩; exact ⟨(a, a ^ 2), ⟨mem_univ _, rfl⟩, by simp only at h; rw [h]⟩
    · rintro ⟨⟨u, v⟩, ⟨_, h⟩, e⟩
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
      exact ⟨mem_univ _, by simp only at h ⊢; rw [h]⟩
  · rw [← not_le, (primer2_po_primerih x).2.1, not_or, not_le, not_le]

/-- Primer 2, korak 2: za x ≤ −2 ali x ≥ 2 je x² − 4 ≥ 0 in f(x) = x² − 4.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#primer2-2
besedilo: »Za $x \le -2$ ali $x \ge 2$ je $x^2 - 4 \ge 0$, zato $f(x) = x^2 - 4$.« -/
theorem primer2_2 (x : ℝ) (h : x ≤ -2 ∨ x ≥ 2) : x ^ 2 - 4 ≥ 0 ∧ pr x = x ^ 2 - 4 :=
  ⟨(primer2_po_primerih x).2.1.2 h, (primer2_po_primerih x).2.2.2.1 h⟩
/-- Predpostavke trditve `primer2_2` se dajo izpolniti. -/
example := primer2_2 3 (Or.inr (by norm_num))

/-- Primer 2, korak 3: za −2 < x < 2 je x² − 4 < 0 in f(x) = −(x² − 4) = 4 − x²; točka (x, f(x)) je zrcalo točke (x, x² − 4)
čez os x.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#primer2-3
besedilo: »Za $-2 < x < 2$ je $x^2 - 4 < 0$, zato $f(x) = -(x^2 - 4) = 4 - x^2$. Ta del parabole se prezrcali čez os $x$.« -/
theorem primer2_3 (x : ℝ) (h : -2 < x ∧ x < 2) : x ^ 2 - 4 < 0 ∧ pr x = -(x ^ 2 - 4) ∧ -(x ^ 2 - 4) = 4 - x ^ 2 ∧
    (x, pr x) = (fun p : ℝ × ℝ => (p.1, -p.2)) (x, x ^ 2 - 4) := by
  obtain ⟨a, b, c⟩ := (primer2_po_primerih x).2.2.2.2 h
  exact ⟨a, b, c, Prod.ext rfl b⟩
/-- Predpostavke trditve `primer2_3` se dajo izpolniti. -/
example := primer2_3 1 (by norm_num)

/-- Primer 2, korak 5 (in blok RACUN): f(0) = 4 − 0 = 4, f(1) = 4 − 1 = 3, f(3) = 9 − 4 = 5; ničli −2 in 2; vrh
prepognjenega dela je (0, 4) (na (−2, 2) je f ≤ 4).
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#primer2-vrednosti
besedilo: »Ničli: $-2$ in $2$; $f(0) = 4$, $f(1) = 3$, $f(3) = 5$.« -/
theorem primer2_vrednosti :
    |(0:ℝ) ^ 2 - 4| = 4 - 0 ∧ (4:ℝ) - 0 = 4 ∧ |(1:ℝ) ^ 2 - 4| = 4 - 1 ∧ (4:ℝ) - 1 = 3 ∧
    |(3:ℝ) ^ 2 - 4| = 9 - 4 ∧ (9:ℝ) - 4 = 5 ∧ |(-2:ℝ) ^ 2 - 4| = 0 ∧ |(2:ℝ) ^ 2 - 4| = 0 ∧
    ∀ x : ℝ, -2 < x → x < 2 → |x ^ 2 - 4| ≤ 4 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num,
    fun x h1 h2 => ?_⟩
  have hp := mul_pos (by linarith : (0:ℝ) < x + 2) (by linarith : (0:ℝ) < 2 - x)
  rw [abs_of_neg (by nlinarith)]; nlinarith [sq_nonneg x]

/-- Primer 2, korak 5: f(0) = 4 − 0 = 4, f(1) = 4 − 1 = 3 (0, 1 ∈ (−2, 2)), f(3) = 9 − 4 = 5 (3 ≥ 2).
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#primer2-5
besedilo: »Vrednosti: $f(0) = 4 - 0 = 4$, $f(1) = 4 - 1 = 3$ (srednji del), $f(3) = 9 - 4 = 5$ (zunanji del).« -/
theorem primer2_5 : (pr 0 = 4 - 0 ∧ (4:ℝ) - 0 = 4) ∧ (pr 1 = 4 - 1 ∧ (4:ℝ) - 1 = 3) ∧ (pr 3 = 9 - 4 ∧ (9:ℝ) - 4 = 5) ∧
    (0:ℝ) ∈ Ioo (-2:ℝ) 2 ∧ (1:ℝ) ∈ Ioo (-2:ℝ) 2 ∧ (3:ℝ) ∈ Ici (2:ℝ) := by
  obtain ⟨a, b, c, d, e, f, _⟩ := primer2_vrednosti
  exact ⟨⟨a, b⟩, ⟨c, d⟩, ⟨e, f⟩, by simp only [mem_Ioo]; norm_num, by simp only [mem_Ioo]; norm_num,
    by simp only [mem_Ici]; norm_num⟩

/-- Primer 4 (in blok RACUN): |x² − 4| = 3 ⟺ x² − 4 = 3 ali x² − 4 = −3 ⟺ x ∈ {−√7, −1, 1, √7}; √7 ≈ 2,65.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#primer4
besedilo: »Vse štiri rešitve: $-\sqrt{7}$, $-1$, $1$, $\sqrt{7}$.« -/
theorem primer4 (x : ℝ) :
    (|x ^ 2 - 4| = 3 ↔ x ^ 2 - 4 = 3 ∨ 4 - x ^ 2 = 3) ∧ (x ^ 2 - 4 = 3 ↔ x = -√7 ∨ x = √7) ∧
    (4 - x ^ 2 = 3 ↔ x = -1 ∨ x = 1) ∧
    (|x ^ 2 - 4| = 3 ↔ x = -√7 ∨ x = -1 ∨ x = 1 ∨ x = √7) ∧ |√7 - 2.65| < 0.005 := by
  have h7 : √7 ^ 2 = (7:ℝ) := Real.sq_sqrt (by norm_num)
  have e1 : x ^ 2 - 4 = 3 ↔ x = -√7 ∨ x = √7 := by
    rw [show x ^ 2 - 4 = 3 ↔ x ^ 2 = √7 ^ 2 by rw [h7]; constructor <;> intro h <;> linarith,
      sq_eq_sq_iff_eq_or_eq_neg]; tauto
  have e2 : 4 - x ^ 2 = 3 ↔ x = -1 ∨ x = 1 := by
    rw [show 4 - x ^ 2 = 3 ↔ x ^ 2 = 1 ^ 2 by constructor <;> intro h <;> linarith,
      sq_eq_sq_iff_eq_or_eq_neg]; tauto
  have e0 : |x ^ 2 - 4| = 3 ↔ x ^ 2 - 4 = 3 ∨ 4 - x ^ 2 = 3 := by
    rw [abs_eq (by norm_num)]
    constructor
    · rintro (h | h)
      · exact Or.inl h
      · exact Or.inr (by linarith)
    · rintro (h | h)
      · exact Or.inl h
      · exact Or.inr (by linarith)
  refine ⟨e0, e1, e2, by rw [e0, e1, e2]; tauto, ?_⟩
  have s1 : (2.645 : ℝ) < √7 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have s2 : √7 < (2.655 : ℝ) := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  rw [abs_lt]; constructor <;> linarith

/-! ## Za maturo -/

/-- Primer 4, formula: |a| = 3 natanko za a = 3 ali a = −3.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#primer4-formula
besedilo: »$|a| = 3$ natanko tedaj, ko je $a = 3$ ali $a = -3$.« -/
theorem primer4_formula (a : ℝ) : |a| = 3 ↔ a = 3 ∨ a = -3 := abs_eq (by norm_num)

/-- Primer 4, korak 2 (zunanja kraka, |x| ≥ 2): f(x) = 3 ⇔ x² − 4 = 3 ⇔ x = ±√7.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#primer4-2
besedilo: »Zunanja kraka: reši $x^2 - 4 = 3$.« -/
theorem primer4_2 (x : ℝ) (h : 2 ≤ |x|) : (pr x = 3 ↔ x ^ 2 - 4 = 3) ∧ (x ^ 2 - 4 = 3 ↔ x = -√7 ∨ x = √7) :=
  ⟨by rw [(primer2_2 x ((primer2_po_primerih x).2.2.1.2 h)).2], (primer4 x).2.1⟩
/-- Predpostavke trditve `primer4_2` se dajo izpolniti. -/
example := primer4_2 3 (by norm_num)

/-- Primer 4, korak 3 (prepognjeni del, |x| < 2): f(x) = 3 ⇔ 4 − x² = 3 ⇔ x = ±1.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#primer4-3
besedilo: »Prepognjeni del: reši $4 - x^2 = 3$.« -/
theorem primer4_3 (x : ℝ) (h : |x| < 2) : (pr x = 3 ↔ 4 - x ^ 2 = 3) ∧ (4 - x ^ 2 = 3 ↔ x = -1 ∨ x = 1) := by
  obtain ⟨_, a, b, _⟩ := primer2_3 x (abs_lt.1 h)
  exact ⟨by rw [a, b], (primer4 x).2.2.1⟩
/-- Predpostavke trditve `primer4_3` se dajo izpolniti. -/
example := primer4_3 0 (by norm_num)

/-- Primer 4, korak 1: 3 < 4 = f(0); f(x) = 3 ima 4 rešitve: dve z |x| ≥ 2 (zunanja kraka) in dve z |x| < 2 (prepognjeni del).
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#primer4-1
besedilo: »Premica $y = 3$ je nižja od vrha $(0, 4)$, zato seka graf v štirih točkah: dve sta na zunanjih krakih, dve na prepognjenem delu. Enačba ima $4$ rešitve.« -/
theorem primer4_1 : (3:ℝ) < 4 ∧ pr 0 = 4 ∧ {x | pr x = 3}.ncard = 4 ∧ {x | pr x = 3 ∧ 2 ≤ |x|}.ncard = 2 ∧
    {x | pr x = 3 ∧ |x| < 2}.ncard = 2 := by
  have s : 2 < √7 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have A : {x | pr x = 3 ∧ 2 ≤ |x|} = {-√7, √7} := by
    ext x; constructor
    · rintro ⟨h, k⟩; exact (primer4_2 x k).2.1 ((primer4_2 x k).1.1 h)
    · intro h
      have k : 2 ≤ |x| := by
        rcases h with rfl | h
        · rw [abs_neg, abs_of_pos (by linarith)]; exact s.le
        · rw [mem_singleton_iff.1 h, abs_of_pos (by linarith)]; exact s.le
      exact ⟨(primer4_2 x k).1.2 ((primer4_2 x k).2.2 h), k⟩
  have B : {x | pr x = 3 ∧ |x| < 2} = {-1, 1} := by
    ext x; constructor
    · rintro ⟨h, k⟩; exact (primer4_3 x k).2.1 ((primer4_3 x k).1.1 h)
    · intro h
      have k : |x| < 2 := by
        rcases h with rfl | h
        · norm_num
        · rw [mem_singleton_iff.1 h]; norm_num
      exact ⟨(primer4_3 x k).1.2 ((primer4_3 x k).2.2 h), k⟩
  have a : ({-√7, √7} : Set ℝ).ncard = 2 := ncard_pair (by linarith)
  have b : ({-1, 1} : Set ℝ).ncard = 2 := ncard_pair (by norm_num)
  have u : {x | pr x = 3} = {x | pr x = 3 ∧ 2 ≤ |x|} ∪ {x | pr x = 3 ∧ |x| < 2} := by
    ext x; constructor
    · intro h; exact (le_or_gt 2 |x|).imp (fun k => ⟨h, k⟩) fun k => ⟨h, k⟩
    · rintro (h | h) <;> exact h.1
  have d : Disjoint {x | pr x = 3 ∧ 2 ≤ |x|} {x | pr x = 3 ∧ |x| < 2} :=
    Set.disjoint_left.2 fun x h k => absurd h.2 (not_le.2 k.2)
  refine ⟨by norm_num, by norm_num [pr], ?_, by rw [A, a], by rw [B, b]⟩
  rw [u, ncard_union_eq d (by rw [A]; exact toFinite _) (by rw [B]; exact toFinite _), A, B, a, b]

/-- Naloga 1 (in blok RACUN): ⌊(x + 1)/2⌋ = −1 ⟺ −1 ≤ (x + 1)/2 < 0 ⟺ −2 ≤ x + 1 < 0 ⟺ −3 ≤ x < −1, torej
x ∈ [−3, −1); posebej (x + 1)/2 ≥ −1 ⟺ x ≥ −3 in (x + 1)/2 < 0 ⟺ x < −1.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#naloga1
besedilo: »Odgovor: $x \in [-3, -1)$.« -/
theorem naloga1 (x : ℝ) :
    (⌊(x + 1) / 2⌋ = -1 ↔ -1 ≤ (x + 1) / 2 ∧ (x + 1) / 2 < 0) ∧
    (-1 ≤ (x + 1) / 2 ∧ (x + 1) / 2 < 0 ↔ -2 ≤ x + 1 ∧ x + 1 < 0) ∧
    (-2 ≤ x + 1 ∧ x + 1 < 0 ↔ -3 ≤ x ∧ x < -1) ∧ (⌊(x + 1) / 2⌋ = -1 ↔ x ∈ Ico (-3) (-1)) ∧
    ((x + 1) / 2 ≥ -1 ↔ -3 ≤ x) ∧ ((x + 1) / 2 < 0 ↔ x < -1) := by
  have e1 : ⌊(x + 1) / 2⌋ = -1 ↔ -1 ≤ (x + 1) / 2 ∧ (x + 1) / 2 < 0 := by
    rw [Int.floor_eq_iff]; push_cast; norm_num
  have e2 : -1 ≤ (x + 1) / 2 ∧ (x + 1) / 2 < 0 ↔ -2 ≤ x + 1 ∧ x + 1 < 0 := by
    constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith
  have e3 : -2 ≤ x + 1 ∧ x + 1 < 0 ↔ -3 ≤ x ∧ x < -1 := by
    constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith
  exact ⟨e1, e2, e3, by rw [e1, e2, e3, mem_Ico], ⟨fun h => by linarith, fun h => by linarith⟩,
    ⟨fun h => by linarith, fun h => by linarith⟩⟩

/-- Naloga 1, korak 1: ⌊y⌋ = −1 natanko za −1 ≤ y < 0; za y = (x + 1)/2 je to −1 ≤ (x + 1)/2 < 0.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#naloga1-1
besedilo: »Celi del števila je $-1$ natanko takrat, ko je število vsaj $-1$ in manjše od $0$: $-1 \le \dfrac{x + 1}{2} < 0$.« -/
theorem naloga1_1 : (∀ y : ℝ, ⌊y⌋ = -1 ↔ -1 ≤ y ∧ y < 0) ∧
    ∀ x : ℝ, ⌊(x + 1) / 2⌋ = -1 ↔ -1 ≤ (x + 1) / 2 ∧ (x + 1) / 2 < 0 :=
  have k : ∀ y : ℝ, ⌊y⌋ = -1 ↔ -1 ≤ y ∧ y < 0 := fun y => by rw [Int.floor_eq_iff]; norm_num
  ⟨k, fun _ => k _⟩

/-- Naloga 1, korak 2: −1 ≤ (x + 1)/2 < 0 ⇔ −2 ≤ x + 1 < 0 ⇔ −3 ≤ x < −1.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#naloga1-2
besedilo: »Pomnožimo z $2$: $-2 \le x + 1 < 0$, nato odštejemo $1$: $-3 \le x < -1$.« -/
theorem naloga1_2 (x : ℝ) : (-1 ≤ (x + 1) / 2 ∧ (x + 1) / 2 < 0 ↔ -2 ≤ x + 1 ∧ x + 1 < 0) ∧
    (-2 ≤ x + 1 ∧ x + 1 < 0 ↔ -3 ≤ x ∧ x < -1) := ⟨(naloga1 x).2.1, (naloga1 x).2.2.1⟩

/-- Naloga 1, korak 3 (in blok RACUN): pri x = −3 je ⌊−1⌋ = −1 (−3 je rešitev), pri x = −1 je ⌊0⌋ = 0 (−1 ni).
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#naloga1-krajisci
besedilo: »Preizkus krajišč: pri $x = -3$ je $\left\lfloor -1 \right\rfloor = -1$, pri $x = -1$ pa $\left\lfloor 0 \right\rfloor = 0$, zato $-3$ spada k rešitvam, $-1$ pa ne.« -/
theorem naloga1_krajisci : ⌊((-3:ℝ) + 1) / 2⌋ = -1 ∧ ⌊((-1:ℝ) + 1) / 2⌋ = 0 := by
  constructor <;> rw [Int.floor_eq_iff] <;> norm_num

/-- Naloga 2: cena vožnje s skirojem za s minut, 1 € + 0,50 € za vsakih začetih 10 minut: K(s) = 1 + 0,5·⌈s/10⌉.
-/
noncomputable def K (s : ℝ) : ℝ := 1 + 0.5 * (⌈s / 10⌉ : ℝ)

/-- Sošolčev predpis iz Naloge 2 c): 1 + 0,5·(⌊s/10⌋ + 1). -/
noncomputable def S (s : ℝ) : ℝ := 1 + 0.5 * ((⌊s / 10⌋ : ℝ) + 1)

/-- Naloga 2 a) (in blok RACUN): K(10) = 1 + 0,5 = 1,50 € in K(25) = 1 + 3·0,5 = 2,50 € (začeti trije intervali).
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#naloga2-a
besedilo: »Odgovor: $K(10) = 1{,}50\,\text{€}$, $K(25) = 2{,}50\,\text{€}$« -/
theorem naloga2_a : K 10 = 1 + 0.5 ∧ (1:ℝ) + 0.5 = 1.5 ∧ K 25 = 1 + 3 * 0.5 ∧ (1:ℝ) + 3 * 0.5 = 2.5 ∧
    ⌈(25:ℝ) / 10⌉ = 3 := by
  have h10 : ⌈(10:ℝ) / 10⌉ = 1 := Int.ceil_eq_iff.mpr (by norm_num)
  have h25 : ⌈(25:ℝ) / 10⌉ = 3 := Int.ceil_eq_iff.mpr (by norm_num)
  refine ⟨by rw [K, h10]; norm_num, by norm_num, by rw [K, h25]; norm_num, by norm_num, h25⟩

/-- Naloga 2 a), 10 minut: začet je en 10-minutni interval, K(10) = 1 + 0,5 = 1,50.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#naloga2-1
besedilo: »a) Pri $10$ minutah je začet en interval po $10$ minut: $K(10) = 1 + 0{,}5 = 1{,}50\,\text{€}$.« -/
theorem naloga2_1 : ((Finset.range 40).filter fun k => 10 * k < 10).card = 1 ∧ ⌈(10:ℝ) / 10⌉ = 1 ∧ K 10 = 1 + 0.5 ∧
    (1:ℝ) + 0.5 = 1.5 :=
  ⟨by decide, Int.ceil_eq_iff.2 (by norm_num), naloga2_a.1, by norm_num⟩

/-- Naloga 2 a), 25 minut: začeti so trije intervali (začnejo se pri 0, 10 in 20 minutah), K(25) = 1 + 3 · 0,5 = 2,50.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#naloga2-2
besedilo: »a) Pri $25$ minutah so začeti trije intervali (od $0$ do $10$, od $10$ do $20$ in od $20$ do $25$ minut): $K(25) = 1 + 3 \cdot 0{,}5 = 2{,}50\,\text{€}$.« -/
theorem naloga2_2 : ((Finset.range 40).filter fun k => 10 * k < 25) = {0, 1, 2} ∧ ⌈(25:ℝ) / 10⌉ = 3 ∧
    K 25 = 1 + 3 * 0.5 ∧ (1:ℝ) + 3 * 0.5 = 2.5 :=
  ⟨by decide, naloga2_a.2.2.2.2, naloga2_a.2.2.1, by norm_num⟩

/-- Naloga 2 b): K(s) = 1,50 € za 0 < s ≤ 10, 2 € za 10 < s ≤ 20, 2,50 € za 20 < s ≤ 30 in 3 € za 30 < s ≤ 40
(desno krajišče pripada stopnici).
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#naloga2-b
besedilo: »b) $K(s) = 1{,}50\,\text{€}$ za $0 < s \le 10$, $K(s) = 2\,\text{€}$ za $10 < s \le 20$, $K(s) = 2{,}50\,\text{€}$ za $20 < s \le 30$ in $K(s) = 3\,\text{€}$ za $30 < s \le 40$.« -/
theorem naloga2_b (s : ℝ) :
    (0 < s ∧ s ≤ 10 → K s = 1.5) ∧ (10 < s ∧ s ≤ 20 → K s = 2) ∧ (20 < s ∧ s ≤ 30 → K s = 2.5) ∧
    (30 < s ∧ s ≤ 40 → K s = 3) := by
  refine ⟨fun h => ?_, fun h => ?_, fun h => ?_, fun h => ?_⟩
  · rw [K, ceil_na (s / 10) 1 (by push_cast; linarith [h.1]) (by push_cast; linarith [h.2])]; norm_num
  · rw [K, ceil_na (s / 10) 2 (by push_cast; linarith [h.1]) (by push_cast; linarith [h.2])]; norm_num
  · rw [K, ceil_na (s / 10) 3 (by push_cast; linarith [h.1]) (by push_cast; linarith [h.2])]; norm_num
  · rw [K, ceil_na (s / 10) 4 (by push_cast; linarith [h.1]) (by push_cast; linarith [h.2])]; norm_num

/-- Naloga 2 b), graf: k-ta stopnica (10(k − 1) < s ≤ 10k, k = 1, …, 4) ima višino 1 + 0,5k, desno krajišče je na grafu (polna
pika), na levem je prazen krožec.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#naloga2-graf
besedilo: »Graf so štiri vodoravne stopnice. Pri »vsakih začetih $10$ minutah« desno krajišče pripada stopnici (polna pika), levo ne (prazen krožec)« -/
theorem naloga2_graf (k : ℤ) (_ : 1 ≤ k ∧ k ≤ 4) : (∀ s ∈ Ioc (10 * ((k : ℝ) - 1)) (10 * k), K s = 1 + 0.5 * k) ∧
    (10 * (k : ℝ), 1 + 0.5 * (k : ℝ)) ∈ graf K (Ioc (10 * ((k : ℝ) - 1)) (10 * k)) ∧
    Krozec K (Ioc (10 * ((k : ℝ) - 1)) (10 * k)) (10 * ((k : ℝ) - 1), 1 + 0.5 * k) := by
  have h : ∀ s ∈ Ioc (10 * ((k : ℝ) - 1)) (10 * k), K s = 1 + 0.5 * k := fun s hs => by
    rw [K, ceil_na (s / 10) k (by linarith [hs.1]) (by linarith [hs.2])]
  have r : 10 * (k : ℝ) ∈ Ioc (10 * ((k : ℝ) - 1)) (10 * k) := ⟨by linarith, le_rfl⟩
  exact ⟨h, ⟨r, (h _ r).symm⟩, krozec_levo (by linarith) h⟩
/-- Predpostavke trditve `naloga2_graf` se dajo izpolniti (k = 3, s = 25). -/
example := (naloga2_graf 3 (by norm_num)).1 25 (by simp only [mem_Ioc]; norm_num)

/-- Naloga 2 c), koraka 5 in 6 (in blok RACUN): sošolčev predpis da pri s = 25 ⌊2,5⌋ = 2 in 1 + 0,5·3 = 2,50 €
(prav), pri s = 10 ⌊1⌋ = 1 in 1 + 0,5·2 = 2 € (narobe, prava cena je 1,50 €).
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#naloga2-c-primera
besedilo: »c) Pri $s = 25$: $\left\lfloor 2{,}5 \right\rfloor = 2$ in $1 + 0{,}5 \cdot 3 = 2{,}50\,\text{€}$, kar je prava cena. 6. c) Pri $s = 10$: $\left\lfloor 1 \right\rfloor = 1$ in $1 + 0{,}5 \cdot 2 = 2\,\text{€}$, prava cena pa je $1{,}50\,\text{€}$.« -/
theorem naloga2_c_primera :
    ⌊(25:ℝ) / 10⌋ = 2 ∧ S 25 = 1 + 0.5 * 3 ∧ (1:ℝ) + 0.5 * 3 = 2.5 ∧ S 25 = K 25 ∧
    ⌊(10:ℝ) / 10⌋ = 1 ∧ S 10 = 1 + 0.5 * 2 ∧ (1:ℝ) + 0.5 * 2 = 2 ∧ K 10 = 1.5 := by
  have f25 : ⌊(25:ℝ) / 10⌋ = 2 := by rw [Int.floor_eq_iff]; norm_num
  have f10 : ⌊(10:ℝ) / 10⌋ = 1 := by rw [Int.floor_eq_iff]; norm_num
  have c25 : ⌈(25:ℝ) / 10⌉ = 3 := Int.ceil_eq_iff.mpr (by norm_num)
  have c10 : ⌈(10:ℝ) / 10⌉ = 1 := Int.ceil_eq_iff.mpr (by norm_num)
  refine ⟨f25, by rw [S, f25]; norm_num, by norm_num, by rw [S, K, f25, c25]; norm_num, f10,
    by rw [S, f10]; norm_num, by norm_num, by rw [K, c10]; norm_num⟩

/-- Naloga 2 c), s = 25: ⌊2,5⌋ = 2, sošolčev predpis da 1 + 0,5 · 3 = 2,50 = K(25).
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#naloga2-5
besedilo: »c) Pri $s = 25$: $\left\lfloor 2{,}5 \right\rfloor = 2$ in $1 + 0{,}5 \cdot 3 = 2{,}50\,\text{€}$, kar je prava cena.« -/
theorem naloga2_5 : (25:ℝ) / 10 = 2.5 ∧ ⌊(2.5:ℝ)⌋ = 2 ∧ S 25 = 1 + 0.5 * 3 ∧ (1:ℝ) + 0.5 * 3 = 2.5 ∧ S 25 = K 25 :=
  ⟨by norm_num, by rw [Int.floor_eq_iff]; norm_num, naloga2_c_primera.2.1, by norm_num, naloga2_c_primera.2.2.2.1⟩

/-- Naloga 2 c), s = 10: ⌊1⌋ = 1, sošolčev predpis da 1 + 0,5 · 2 = 2, prava cena je K(10) = 1,50.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#naloga2-6
besedilo: »c) Pri $s = 10$: $\left\lfloor 1 \right\rfloor = 1$ in $1 + 0{,}5 \cdot 2 = 2\,\text{€}$, prava cena pa je $1{,}50\,\text{€}$.« -/
theorem naloga2_6 : (10:ℝ) / 10 = 1 ∧ ⌊(1:ℝ)⌋ = 1 ∧ S 10 = 1 + 0.5 * 2 ∧ (1:ℝ) + 0.5 * 2 = 2 ∧ K 10 = 1.5 ∧ S 10 ≠ K 10 := by
  obtain ⟨_, _, _, _, _, a, b, c⟩ := naloga2_c_primera
  exact ⟨by norm_num, by simp, a, b, c, by rw [a, c]; norm_num⟩

/-- Naloga 2 c), korak 7: za 0 < s ≤ 40 da sošolčev predpis napačno ceno natanko pri s ∈ {10, 20, 30, 40}
(večkratniki 10), tam je 0,50 € previsoka.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#naloga2-c
besedilo: »Predpis je napačen za $s = 10$, $20$, $30$ in $40$, kjer da $0{,}50\,\text{€}$ previsoko ceno.« -/
theorem naloga2_c (s : ℝ) (h0 : 0 < s) (h1 : s ≤ 40) :
    (S s ≠ K s ↔ s = 10 ∨ s = 20 ∨ s = 30 ∨ s = 40) ∧
    (s = 10 ∨ s = 20 ∨ s = 30 ∨ s = 40 → S s = K s + 0.5) := by
  have key : S s = K s ↔ ⌈s / 10⌉ = ⌊s / 10⌋ + 1 := by
    rw [S, K]
    constructor
    · intro h
      have : ((⌈s / 10⌉ : ℤ) : ℝ) = ((⌊s / 10⌋ + 1 : ℤ) : ℝ) := by push_cast; linarith
      exact_mod_cast this
    · intro h; rw [h]; push_cast; ring
  have mult : (s / 10 ∈ range (Int.cast : ℤ → ℝ)) ↔ s = 10 ∨ s = 20 ∨ s = 30 ∨ s = 40 := by
    constructor
    · rintro ⟨n, hn⟩
      have hs : s = 10 * (n : ℝ) := by rw [hn]; ring
      have a : (0:ℝ) < n := by linarith
      have b : (n:ℝ) ≤ 4 := by linarith
      have a' : 0 < n := by exact_mod_cast a
      have b' : n ≤ 4 := by exact_mod_cast b
      interval_cases n <;> (push_cast at hs; rw [hs]; norm_num)
    · rintro (rfl | rfl | rfl | rfl)
      · exact ⟨1, by norm_num⟩
      · exact ⟨2, by norm_num⟩
      · exact ⟨3, by norm_num⟩
      · exact ⟨4, by norm_num⟩
  constructor
  · rw [Ne, key, Int.ceil_eq_floor_add_one_iff_notMem, not_not, mult]
  · intro h
    obtain ⟨n, hn⟩ := mult.mpr h
    rw [S, K, ← hn, Int.floor_intCast, Int.ceil_intCast]; ring

/-- Predpostavke `naloga2_c` se dajo izpolniti (s = 10). -/
example : (0:ℝ) < 10 ∧ (10:ℝ) ≤ 40 := by norm_num
/-- Predpostavke trditve `naloga2_c` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0:ℝ) < 10 ∧ (10:ℝ) ≤ 40 := by norm_num
  naloga2_c (h0 := w.1) (h1 := w.2)

/-- Naloga 3 a) (in blok RACUN): f(x) = |x + 1| − |x − 3| po primerih: za x < −1 je (−x − 1) − (−x + 3) = −4, za
−1 ≤ x < 3 je (x + 1) − (−x + 3) = 2x − 2, za x ≥ 3 je (x + 1) − (x − 3) = 4.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#naloga3-a
besedilo: »Odgovor: $f(x) = -4$ za $x < -1$, $f(x) = 2x - 2$ za $-1 \le x < 3$, $f(x) = 4$ za $x \ge 3$« -/
theorem naloga3_a (x : ℝ) :
    (x < -1 → |x + 1| = -x - 1 ∧ |x - 3| = -x + 3 ∧ (-x - 1) - (-x + 3) = -4) ∧
    (-1 ≤ x ∧ x < 3 → |x + 1| = x + 1 ∧ |x - 3| = -x + 3 ∧ (x + 1) - (-x + 3) = 2 * x - 2) ∧
    (3 ≤ x → |x + 1| = x + 1 ∧ |x - 3| = x - 3 ∧ (x + 1) - (x - 3) = 4) := by
  refine ⟨fun h => ⟨?_, ?_, by ring⟩, fun h => ⟨?_, ?_, by ring⟩, fun h => ⟨?_, ?_, by ring⟩⟩
  · rw [abs_of_neg (by linarith)]; ring
  · rw [abs_of_neg (by linarith)]; ring
  · rw [abs_of_nonneg (by linarith [h.1])]
  · rw [abs_of_neg (by linarith [h.2])]; ring
  · rw [abs_of_nonneg (by linarith)]
  · rw [abs_of_nonneg (by linarith)]

/-- Pomožna trditev: vrednost f(x) = |x + 1| − |x − 3| na treh intervalih.
pomozno -/
theorem f3 (x : ℝ) :
    (x < -1 → |x + 1| - |x - 3| = -4) ∧ (-1 ≤ x → x < 3 → |x + 1| - |x - 3| = 2 * x - 2) ∧
    (3 ≤ x → |x + 1| - |x - 3| = 4) := by
  obtain ⟨a, b, c⟩ := naloga3_a x
  refine ⟨fun h => ?_, fun h h' => ?_, fun h => ?_⟩
  · obtain ⟨a1, a2, a3⟩ := a h; rw [a1, a2, a3]
  · obtain ⟨b1, b2, b3⟩ := b ⟨h, h'⟩; rw [b1, b2, b3]
  · obtain ⟨c1, c2, c3⟩ := c h; rw [c1, c2, c3]

/-- Funkcija iz Naloge 3: f(x) = |x + 1| − |x − 3|. -/
noncomputable def n3 (x : ℝ) : ℝ := |x + 1| - |x - 3|

/-- Naloga 3 a), korak 1: |x + 1| = 0 ⇔ x = −1, |x − 3| = 0 ⇔ x = 3; točki razdelita os na (−∞, −1), [−1, 3), [3, ∞).
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#naloga3-1
besedilo: »a) Izraza v absolutnih vrednostih sta enaka $0$ pri $x = -1$ in $x = 3$. Ti točki razdelita os na tri intervale.« -/
theorem naloga3_1 : (∀ x : ℝ, (|x + 1| = 0 ↔ x = -1) ∧ (|x - 3| = 0 ↔ x = 3)) ∧ Iio (-1:ℝ) ∪ Ico (-1) 3 ∪ Ici 3 = univ ∧
    Disjoint (Iio (-1:ℝ)) (Ico (-1) 3) ∧ Disjoint (Ico (-1:ℝ) 3) (Ici 3) := by
  exact ⟨fun x => ⟨by rw [abs_eq_zero, add_eq_zero_iff_eq_neg], by rw [abs_eq_zero, sub_eq_zero]⟩, tri_deli (by norm_num)⟩

/-- Naloga 3 a), korak 2: za x < −1 je f(x) = (−x − 1) − (−x + 3) = −4.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#naloga3-2
besedilo: »a) Za $x < -1$ je $|x + 1| = -x - 1$ in $|x - 3| = -x + 3$, zato $f(x) = (-x - 1) - (-x + 3) = -4$.« -/
theorem naloga3_2 (x : ℝ) (h : x < -1) : |x + 1| = -x - 1 ∧ |x - 3| = -x + 3 ∧ n3 x = (-x - 1) - (-x + 3) ∧
    (-x - 1) - (-x + 3) = -4 := by
  obtain ⟨a, b, c⟩ := (naloga3_a x).1 h; exact ⟨a, b, by rw [n3, a, b], c⟩
/-- Predpostavke trditve `naloga3_2` se dajo izpolniti. -/
example := naloga3_2 (-2) (by norm_num)

/-- Naloga 3 a), korak 3: za −1 ≤ x < 3 je f(x) = (x + 1) − (−x + 3) = 2x − 2.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#naloga3-3
besedilo: »a) Za $-1 \le x < 3$ je $|x + 1| = x + 1$ in $|x - 3| = -x + 3$, zato $f(x) = (x + 1) - (-x + 3) = 2x - 2$.« -/
theorem naloga3_3 (x : ℝ) (h : -1 ≤ x) (h' : x < 3) : |x + 1| = x + 1 ∧ |x - 3| = -x + 3 ∧ n3 x = (x + 1) - (-x + 3) ∧
    (x + 1) - (-x + 3) = 2 * x - 2 := by
  obtain ⟨a, b, c⟩ := (naloga3_a x).2.1 ⟨h, h'⟩; exact ⟨a, b, by rw [n3, a, b], c⟩
/-- Predpostavke trditve `naloga3_3` se dajo izpolniti. -/
example := naloga3_3 1 (by norm_num) (by norm_num)

/-- Naloga 3 a), korak 4: za x ≥ 3 je f(x) = (x + 1) − (x − 3) = 4.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#naloga3-4
besedilo: »a) Za $x \ge 3$ je $f(x) = (x + 1) - (x - 3) = 4$.« -/
theorem naloga3_4 (x : ℝ) (h : x ≥ 3) : n3 x = (x + 1) - (x - 3) ∧ (x + 1) - (x - 3) = 4 := by
  obtain ⟨a, b, c⟩ := (naloga3_a x).2.2 h; exact ⟨by rw [n3, a, b], c⟩
/-- Predpostavke trditve `naloga3_4` se dajo izpolniti. -/
example := naloga3_4 5 (by norm_num)

/-- Naloga 3 b), c) (in blok RACUN): ničla f je le x = 1 (2x − 2 = 0), Z_f = [−4, 4]; f(x) > 2 ⟺ x > 2 (na srednjem
intervalu 2x − 2 > 2 ⟺ x > 2, desno je f = 4 > 2, levo f = −4).
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#naloga3-bc
besedilo: »ničla $1$, $Z_f = [-4, 4]$; $f(x) > 2$ za $x \in (2, \infty)$« -/
theorem naloga3_bc :
    (∀ x : ℝ, |x + 1| - |x - 3| = 0 ↔ x = 1) ∧ range (fun x : ℝ => |x + 1| - |x - 3|) = Icc (-4) 4 ∧
    (∀ x : ℝ, 2 * x - 2 > 2 ↔ x > 2) ∧ (∀ x : ℝ, |x + 1| - |x - 3| > 2 ↔ x ∈ Ioi 2) := by
  refine ⟨fun x => ?_, ?_, fun x => ⟨fun h => by linarith, fun h => by linarith⟩, fun x => ?_⟩
  · obtain ⟨a, b, c⟩ := f3 x
    rcases lt_or_ge x (-1) with h | h
    · rw [a h]; constructor <;> intro h' <;> linarith
    rcases lt_or_ge x 3 with h' | h'
    · rw [b h h']; constructor <;> intro h'' <;> linarith
    · rw [c h']; constructor <;> intro h'' <;> linarith
  · ext y
    simp only [mem_range, mem_Icc]
    constructor
    · rintro ⟨x, rfl⟩
      obtain ⟨a, b, c⟩ := f3 x
      rcases lt_or_ge x (-1) with h | h
      · rw [a h]; norm_num
      rcases lt_or_ge x 3 with h' | h'
      · rw [b h h']; constructor <;> linarith
      · rw [c h']; norm_num
    · rintro ⟨h1, h2⟩
      rcases lt_or_ge y 4 with h | h
      · refine ⟨(y + 2) / 2, ?_⟩
        rw [(f3 ((y + 2) / 2)).2.1 (by linarith) (by linarith)]; ring
      · refine ⟨3, ?_⟩
        rw [(f3 3).2.2 le_rfl]; linarith
  · obtain ⟨a, b, c⟩ := f3 x
    rw [mem_Ioi]
    rcases lt_or_ge x (-1) with h | h
    · rw [a h]; constructor <;> intro h' <;> linarith
    rcases lt_or_ge x 3 with h' | h'
    · rw [b h h']; constructor <;> intro h'' <;> linarith
    · rw [c h']; constructor <;> intro h'' <;> linarith

/-- Naloga 3 b), korak 6: na zunanjih intervalih je f stalno −4 oz. 4; 2x − 2 = 0 ⇔ x = 1, edina ničla f je 1; Z_f = [−4, 4].
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#naloga3-6
besedilo: »b) Na zunanjih intervalih je $f$ stalno $-4$ oziroma $4$, ničla je lahko le na srednjem: $2x - 2 = 0$ da $x = 1$. Zaloga vrednosti je $Z_f = [-4, 4]$.« -/
theorem naloga3_6 : (∀ x < (-1:ℝ), n3 x = -4) ∧ (∀ x ≥ (3:ℝ), n3 x = 4) ∧ (∀ x : ℝ, 2 * x - 2 = 0 ↔ x = 1) ∧
    (∀ x, n3 x = 0 ↔ x = 1) ∧ range n3 = Icc (-4) 4 :=
  ⟨fun x h => (f3 x).1 h, fun x h => (f3 x).2.2 h, fun x => ⟨fun h => by linarith, fun h => by linarith⟩, naloga3_bc.1,
    naloga3_bc.2.1⟩
/-- Predpostavke trditve `naloga3_6` se dajo izpolniti. -/
example := And.intro (naloga3_6.1 (-2) (by norm_num)) (naloga3_6.2.1 5 (by norm_num))

/-- Naloga 3 c), korak 7: levo je f(x) = −4 (ne velja), na [−1, 3) je f(x) > 2 ⇔ 2x − 2 > 2 ⇔ 2 < x < 3, desno je f(x) = 4 > 2;
rešitev je (2, ∞).
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#naloga3-7
besedilo: »c) Za $x < -1$ je $f(x) = -4$, neenačba ne velja. Za $-1 \le x < 3$ iz $2x - 2 > 2$ sledi $x > 2$, torej $2 < x < 3$. Za $x \ge 3$ je $f(x) = 4 > 2$, neenačba velja. Rešitev je $x \in (2, \infty)$.« -/
theorem naloga3_7 : (∀ x < (-1:ℝ), n3 x = -4 ∧ ¬ n3 x > 2) ∧
    (∀ x ∈ Ico (-1:ℝ) 3, (n3 x > 2 ↔ 2 * x - 2 > 2) ∧ (2 * x - 2 > 2 ↔ x > 2) ∧ (n3 x > 2 ↔ 2 < x ∧ x < 3)) ∧
    (∀ x ≥ (3:ℝ), n3 x = 4 ∧ n3 x > 2) ∧ {x | n3 x > 2} = Ioi 2 := by
  refine ⟨fun x h => ?_, fun x h => ?_, fun x h => ?_, by ext x; exact naloga3_bc.2.2.2 x⟩
  · have a := naloga3_6.1 x h; exact ⟨a, by rw [a]; norm_num⟩
  · have a : n3 x = 2 * x - 2 := (f3 x).2.1 h.1 h.2
    rw [a]; exact ⟨Iff.rfl, naloga3_bc.2.2.1 x, ⟨fun k => ⟨by linarith, h.2⟩, fun k => by linarith [k.1]⟩⟩
  · have a := naloga3_6.2.1 x h; exact ⟨a, by rw [a]; norm_num⟩
/-- Predpostavke trditve `naloga3_7` se dajo izpolniti. -/
example := (⟨naloga3_7.1 (-2) (by norm_num), naloga3_7.2.1 1 (by simp only [mem_Ico]; norm_num),
  naloga3_7.2.2.1 5 (by norm_num)⟩ : _ ∧ _ ∧ _)

/-- Naloga 3 d): |f(x)| = 4 za x < −1, 2 − 2x za −1 ≤ x < 1, 2x − 2 za 1 ≤ x < 3 in 4 za x ≥ 3; |f(x)| = 2 ⟺
x = 0 ali x = 2; za −1 < x < 3 je |2x − 2| < 4, |f(x)| = 4 ⟺ x ≤ −1 ali x ≥ 3, rešitev je neskončno mnogo.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#naloga3-d
besedilo: »$|f(x)| = 2$ za $x = 0$ in $x = 2$; $|f(x)| = 4$ ima neskončno rešitev ($x \le -1$ ali $x \ge 3$).« -/
theorem naloga3_d :
    (∀ x : ℝ, (x < -1 → |(|x + 1| - |x - 3|)| = 4) ∧ (-1 ≤ x → x < 1 → |(|x + 1| - |x - 3|)| = 2 - 2 * x) ∧
      (1 ≤ x → x < 3 → |(|x + 1| - |x - 3|)| = 2 * x - 2) ∧ (3 ≤ x → |(|x + 1| - |x - 3|)| = 4)) ∧
    (∀ x : ℝ, |(|x + 1| - |x - 3|)| = 2 ↔ x = 0 ∨ x = 2) ∧
    (∀ x : ℝ, -1 < x → x < 3 → |2 * x - 2| < 4) ∧
    (∀ x : ℝ, |(|x + 1| - |x - 3|)| = 4 ↔ x ≤ -1 ∨ 3 ≤ x) ∧
    {x : ℝ | |(|x + 1| - |x - 3|)| = 4}.Infinite := by
  have pp : ∀ x : ℝ, (x < -1 → |(|x + 1| - |x - 3|)| = 4) ∧
      (-1 ≤ x → x < 1 → |(|x + 1| - |x - 3|)| = 2 - 2 * x) ∧
      (1 ≤ x → x < 3 → |(|x + 1| - |x - 3|)| = 2 * x - 2) ∧ (3 ≤ x → |(|x + 1| - |x - 3|)| = 4) := by
    intro x
    obtain ⟨a, b, c⟩ := f3 x
    refine ⟨fun h => by rw [a h]; norm_num, fun h h' => ?_, fun h h' => ?_, fun h => by rw [c h]; norm_num⟩
    · rw [b h (by linarith), abs_of_neg (by linarith)]; ring
    · rw [b (by linarith) h', abs_of_nonneg (by linarith)]
  have e4 : ∀ x : ℝ, |(|x + 1| - |x - 3|)| = 4 ↔ x ≤ -1 ∨ 3 ≤ x := by
    intro x
    obtain ⟨a, b, c, d⟩ := pp x
    rcases lt_or_ge x (-1) with h | h
    · rw [a h]; exact ⟨fun _ => Or.inl h.le, fun _ => rfl⟩
    rcases lt_or_ge x 1 with h' | h'
    · rw [b h h']; constructor
      · intro h''; left; linarith
      · rintro (h'' | h'') <;> linarith
    rcases lt_or_ge x 3 with h'' | h''
    · rw [c h' h'']; constructor
      · intro h3; right; linarith
      · rintro (h3 | h3) <;> linarith
    · rw [d h'']; exact ⟨fun _ => Or.inr h'', fun _ => rfl⟩
  refine ⟨pp, fun x => ?_, fun x h1 h2 => by rw [abs_lt]; constructor <;> linarith, e4, ?_⟩
  · obtain ⟨a, b, c, d⟩ := pp x
    rcases lt_or_ge x (-1) with h | h
    · rw [a h]
      constructor
      · intro h'; norm_num at h'
      · rintro (h' | h') <;> linarith
    rcases lt_or_ge x 1 with h' | h'
    · rw [b h h']; constructor
      · intro h''; left; linarith
      · rintro (h'' | h'') <;> linarith
    rcases lt_or_ge x 3 with h'' | h''
    · rw [c h' h'']; constructor
      · intro h3; right; linarith
      · rintro (h3 | h3) <;> linarith
    · rw [d h'']
      constructor
      · intro h3; norm_num at h3
      · rintro (h3 | h3) <;> linarith
  · exact (Ici_infinite 3).mono fun x hx => by
      simp only [mem_ofPred_eq]; rw [e4]; exact Or.inr hx

/-! ## Drugače in Preveri se -/

/-- Naloga 3 d), korak 8: |f(x)| je 4 za x < −1, 2 − 2x za −1 ≤ x < 1, 2x − 2 za 1 ≤ x < 3 in 4 za x ≥ 3.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#naloga3-8
besedilo: »d) Del grafa pod osjo $x$ prezrcalimo navzgor: $|f(x)| = 4$ za $x < -1$, $|f(x)| = 2 - 2x$ za $-1 \le x < 1$, $|f(x)| = 2x - 2$ za $1 \le x < 3$ in $|f(x)| = 4$ za $x \ge 3$.« -/
theorem naloga3_8 : (∀ x < (-1:ℝ), |n3 x| = 4) ∧ (∀ x ∈ Ico (-1:ℝ) 1, |n3 x| = 2 - 2 * x) ∧
    (∀ x ∈ Ico (1:ℝ) 3, |n3 x| = 2 * x - 2) ∧ (∀ x ≥ (3:ℝ), |n3 x| = 4) ∧
    graf (fun x => |n3 x|) univ = (graf n3 univ ∩ {p | 0 ≤ p.2}) ∪
      (fun p : ℝ × ℝ => (p.1, -p.2)) '' (graf n3 univ ∩ {p | p.2 < 0}) :=
  ⟨fun x h => (naloga3_d.1 x).1 h, fun x h => (naloga3_d.1 x).2.1 h.1 h.2, fun x h => (naloga3_d.1 x).2.2.1 h.1 h.2,
    fun x h => (naloga3_d.1 x).2.2.2 h, graf_abs_f n3⟩
/-- Predpostavke trditve `naloga3_8` se dajo izpolniti. -/
example := (⟨naloga3_8.1 (-2) (by norm_num), naloga3_8.2.1 0 (by simp only [mem_Ico]; norm_num),
  naloga3_8.2.2.1 2 (by simp only [mem_Ico]; norm_num), naloga3_8.2.2.2.1 5 (by norm_num)⟩ : _ ∧ _ ∧ _ ∧ _)

/-- Naloga 3 d), korak 9: 2 − 2x = 2 ⇔ x = 0, 2x − 2 = 2 ⇔ x = 2; zunaj [−1, 3) je |f(x)| = 4 ≠ 2; |f(x)| = 2 ⇔ x ∈ {0, 2}.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#naloga3-9
besedilo: »d) $|f(x)| = 2$: iz $2 - 2x = 2$ sledi $x = 0$, iz $2x - 2 = 2$ sledi $x = 2$; na zunanjih intervalih je vrednost $4$. Rešitvi sta $0$ in $2$.« -/
theorem naloga3_9 : (∀ x : ℝ, 2 - 2 * x = 2 ↔ x = 0) ∧ (∀ x : ℝ, 2 * x - 2 = 2 ↔ x = 2) ∧
    (∀ x, x < -1 ∨ x ≥ 3 → |n3 x| = 4) ∧ {x | |n3 x| = 2} = {0, 2} :=
  ⟨fun x => ⟨fun h => by linarith, fun h => by linarith⟩, fun x => ⟨fun h => by linarith, fun h => by linarith⟩,
    fun x h => h.elim (naloga3_8.1 x) (naloga3_8.2.2.2.1 x), by ext x; exact naloga3_d.2.1 x⟩
/-- Predpostavke trditve `naloga3_9` se dajo izpolniti. -/
example := naloga3_9.2.2.1 5 (Or.inr (by norm_num))

/-- Naloga 3 d), korak 10: za −1 < x < 3 je |2x − 2| < 4, za x ≤ −1 in x ≥ 3 je |f(x)| = 4; rešitev je neskončno mnogo.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#naloga3-10
besedilo: »d) Za $-1 < x < 3$ je $|2x - 2| < 4$, za vse $x \le -1$ in vse $x \ge 3$ pa je $|f(x)| = 4$. Enačba $|f(x)| = 4$ ima neskončno mnogo rešitev.« -/
theorem naloga3_10 : (∀ x ∈ Ioo (-1:ℝ) 3, |2 * x - 2| < 4 ∧ |n3 x| = |2 * x - 2|) ∧
    {x | |n3 x| = 4} = Iic (-1) ∪ Ici 3 ∧ {x | |n3 x| = 4}.Infinite :=
  ⟨fun x h => ⟨naloga3_d.2.2.1 x h.1 h.2, congrArg _ ((f3 x).2.1 h.1.le h.2)⟩, by ext x; exact naloga3_d.2.2.2.1 x,
    naloga3_d.2.2.2.2⟩
/-- Predpostavke trditve `naloga3_10` se dajo izpolniti. -/
example := naloga3_10.1 0 (by simp only [mem_Ioo]; norm_num)

/-- Vsakdanje življenje: n kilogramskih vrečk zadošča za 2,2 kg natanko pri n ≥ 3, za 2 kg pri n ≥ 2; k vrečk je treba natanko
za k − 1 < m ≤ k (polna pika desno); iz 35 piškotov sta ⌊35/12⌋ = 2 polna pladnja po 12.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#vrecke
besedilo: »Moko kupuješ v kilogramskih vrečkah. Za recept z $2{,}2\,\mathrm{kg}$ moke potrebuješ $3$ vrečke, za $2\,\mathrm{kg}$ samo $2$. Stopnice so kot pri parkirnini, polna pika je desno. Celi del pa šteje polne pladnje: če gre na pladenj $12$ piškotov, so iz $35$ piškotov $\lfloor 35/12 \rfloor = 2$ polna pladnja.« -/
theorem vrecke : (∀ n : ℕ, (2.2:ℝ) ≤ n ↔ 3 ≤ n) ∧ (∀ n : ℕ, (2:ℝ) ≤ n ↔ 2 ≤ n) ∧
    (∀ (m : ℝ) (k : ℤ), ⌈m⌉ = k ↔ (k : ℝ) - 1 < m ∧ m ≤ k) ∧ (∀ n : ℕ, n * 12 ≤ 35 ↔ n ≤ 2) ∧ ⌊(35:ℝ) / 12⌋ = 2 := by
  refine ⟨fun n => ⟨fun h => ?_, fun h => ?_⟩, fun n => by exact_mod_cast Iff.rfl, fun m k => Int.ceil_eq_iff,
    fun n => by omega, by rw [Int.floor_eq_iff]; norm_num⟩
  · have : (2:ℝ) < n := by linarith
    exact_mod_cast this
  · have : (3:ℝ) ≤ n := by exact_mod_cast h
    linarith

/-- Preveri se 1: skok pri x = 4: polna pika (4, y) je točka grafa, prazen krožec (4, z) na koncu stopnice S pa ne; zato je
f(4) = y (in ne z) in nad x = 4 je natanko ena točka grafa.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#kviz1-skok
besedilo: »Skok ni luknja: polna pika pri $x = 4$ je točka grafa, zato je $f(4)$ določena.« -/
theorem kviz1_skok (f : ℝ → ℝ) (D S : Set ℝ) (y z : ℝ) (hyz : y ≠ z) (h : ((4:ℝ), y) ∈ graf f D) (_hk : Krozec f S (4, z)) :
    f 4 = y ∧ f 4 ≠ z ∧ ∃! w, ((4:ℝ), w) ∈ graf f D :=
  ⟨h.2.symm, fun e => hyz (h.2.trans e), y, h, fun _ hw => hw.2.trans h.2.symm⟩
/-- Predpostavke trditve `kviz1_skok` se dajo izpolniti (celi del: stopnica [3, 4), y = 4, z = 3). -/
example := kviz1_skok (fun x => (⌊x⌋ : ℝ)) univ (Ico 3 4) 4 3 (by norm_num) ⟨mem_univ _, by norm_num⟩ (krozec_desno (by norm_num)
  (fun x hx => by have : ⌊x⌋ = 3 := Int.floor_eq_iff.2 ⟨by exact_mod_cast hx.1, by have := hx.2; push_cast; linarith⟩
                  simp [this]))

/-- Drugače: Iz vsakdanjega življenja: kilogramske vrečke moke ⌈2,2⌉ = 3 in ⌈2⌉ = 2; polni pladnji ⌊35/12⌋ = 2;
termostat miruje, dokler je |T − 180| ≤ 5, torej natanko za 175 ≤ T ≤ 185.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#vsakdan
besedilo: »Termostat miruje, dokler je $|T - 180| \le 5$, torej od $175$ do $185\,{}^\circ\mathrm{C}$.« -/
theorem vsakdan :
    ⌈(2.2:ℝ)⌉ = 3 ∧ ⌈(2:ℝ)⌉ = 2 ∧ ⌊(35:ℝ) / 12⌋ = 2 ∧ ∀ T : ℝ, |T - 180| ≤ 5 ↔ 175 ≤ T ∧ T ≤ 185 := by
  refine ⟨Int.ceil_eq_iff.mpr (by norm_num), Int.ceil_eq_iff.mpr (by norm_num), by rw [Int.floor_eq_iff]; norm_num,
    fun T => ?_⟩
  rw [abs_le]; constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith

/-- Preveri se 2: cenik paketov s slike (polna pika desno): 3 € za 0 < m ≤ 2, 4 € za 2 < m ≤ 5, 6 € za 5 < m ≤ 10. -/
noncomputable def cena_paketa (m : ℝ) : ℝ := if m ≤ 2 then 3 else if m ≤ 5 then 4 else 6

/-- Preveri se 2: paketa z 2 kg in 5,2 kg staneta 3 + 6 = 9 €; napačna branja dajo 4 + 6 = 10, 3 + 4 = 7, 4 + 4 = 8.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#kviz2
besedilo: »Pri $m = 2$ je polna pika na stopnici $3\,\text{€}$. Masa $5{,}2\,\mathrm{kg}$ leži nad stopnico $6\,\text{€}$. Skupaj $3 + 6 = 9\,\text{€}$.« -/
theorem kviz2 : cena_paketa 2 = 3 ∧ cena_paketa 5.2 = 6 ∧ cena_paketa 2 + cena_paketa 5.2 = 9 ∧
    (4:ℝ) + 6 = 10 ∧ (3:ℝ) + 4 = 7 ∧ (4:ℝ) + 4 = 8 := by
  have a : cena_paketa 2 = 3 := by rw [cena_paketa]; norm_num
  have b : cena_paketa 5.2 = 6 := by rw [cena_paketa]; norm_num
  refine ⟨a, b, by rw [a, b]; norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Preveri se 2, napačna pot 10: pri m = 2 ima stopnica 4 € prazen krožec, (2, 3) je na grafu; 4 + 6 = 10 ni cena.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#kviz2-10
besedilo: »Paket z maso $2\,\mathrm{kg}$ si prebral na višji stopnici. Pri $m = 2$ je tam prazen krožec, polna pika je na stopnici $3\,\text{€}$.« -/
theorem kviz2_10 : Krozec cena_paketa (Ioc 2 5) (2, 4) ∧ ((2:ℝ), (3:ℝ)) ∈ graf cena_paketa (Ioc 0 10) ∧ (4:ℝ) + 6 = 10 ∧
    cena_paketa 2 + cena_paketa 5.2 ≠ 10 := by
  refine ⟨krozec_levo (by norm_num) fun x hx => ?_, ⟨⟨by norm_num, by norm_num⟩, kviz2.1.symm⟩, by norm_num,
    by rw [kviz2.2.2.1]; norm_num⟩
  rw [cena_paketa, ite_eq_right (not_le.2 hx.1), ite_eq_left hx.2]

/-- Preveri se 3: za f(x) = |x − 3| + |x| je za x < 0 f(x) = −2x + 3 (Nejčev −2x − 3 je napačen: pri x = −1 da −1,
prava vrednost je 5); za 0 ≤ x < 3 je f(x) = 3, za x ≥ 3 je f(x) = 2x − 3.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#kviz3
besedilo: »Za $x < 0$ je $|x - 3| = -(x - 3) = -x + 3$, zato $f(x) = -2x + 3$. Nejčev predpis da pri $x = -1$ negativno vrednost $-1$, prava je $5$.« -/
theorem kviz3 :
    (∀ x : ℝ, x < 0 → |x - 3| + |x| = -2 * x + 3) ∧ (∀ x : ℝ, 0 ≤ x → x < 3 → |x - 3| + |x| = 3) ∧
    (∀ x : ℝ, 3 ≤ x → |x - 3| + |x| = 2 * x - 3) ∧ -2 * (-1:ℝ) - 3 = -1 ∧ |(-1:ℝ) - 3| + |(-1:ℝ)| = 5 := by
  refine ⟨fun x h => ?_, fun x h h' => ?_, fun x h => ?_, by norm_num, by norm_num⟩
  · rw [abs_of_neg (by linarith), abs_of_neg h]; ring
  · rw [abs_of_neg (by linarith), abs_of_nonneg h]; ring
  · rw [abs_of_nonneg (by linarith), abs_of_nonneg (by linarith)]; ring

/-- Preveri se 3, 3. korak: za 0 ≤ x < 3 je |x − 3| = −x + 3, |x| = x, vsota 3.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#kviz3-3
besedilo: »Za $0 \le x < 3$ je $|x - 3| = -x + 3$ in $|x| = x$, vsota je res $3$.« -/
theorem kviz3_3 (x : ℝ) (h : 0 ≤ x) (h' : x < 3) : |x - 3| = -x + 3 ∧ |x| = x ∧ |x - 3| + |x| = 3 :=
  ⟨by rw [abs_of_neg (by linarith)]; ring, abs_of_nonneg h, kviz3.2.1 x h h'⟩
/-- Predpostavke trditve `kviz3_3` se dajo izpolniti. -/
example := kviz3_3 1 (by norm_num) (by norm_num)

/-- Preveri se 3, 4. korak: za x ≥ 3 sta x − 3 in x nenegativna, f(x) = (x − 3) + x = 2x − 3.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#kviz3-4
besedilo: »Za $x \ge 3$ sta oba izraza nenegativna, $2x - 3$ je pravilno.« -/
theorem kviz3_4 (x : ℝ) (h : x ≥ 3) : 0 ≤ x - 3 ∧ 0 ≤ x ∧ |x - 3| + |x| = (x - 3) + x ∧ (x - 3) + x = 2 * x - 3 :=
  ⟨by linarith, by linarith, by rw [kviz3.2.2.1 x h]; ring, by ring⟩
/-- Predpostavke trditve `kviz3_4` se dajo izpolniti. -/
example := kviz3_4 5 (by norm_num)

/-- Preveri se 4: za f(x) = 2x − 4 je g(x) = |2x − 4| in h(x) = f(|x|) = 2|x| − 4; g(0) = 4, h(0) = −4; ujemata se
natanko za x ≥ 2; g ima najmanjšo vrednost 0 natanko pri x = 2, h najmanjšo vrednost −4 natanko pri x = 0.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#kviz4
besedilo: »Ujemata se le za $x \ge 2$. Pri $x = 0$ je $g(0) = 4$, $h(0) = -4$.« -/
theorem kviz4 :
    |2 * (0:ℝ) - 4| = 4 ∧ 2 * |(0:ℝ)| - 4 = -4 ∧ (∀ x : ℝ, |2 * x - 4| = 2 * |x| - 4 ↔ 2 ≤ x) ∧
    (∀ x : ℝ, 0 ≤ |2 * x - 4| ∧ (|2 * x - 4| = 0 ↔ x = 2)) ∧
    (∀ x : ℝ, -4 ≤ 2 * |x| - 4 ∧ (2 * |x| - 4 = -4 ↔ x = 0)) := by
  refine ⟨by norm_num, by norm_num, fun x => ?_, fun x => ⟨abs_nonneg _, ?_⟩, fun x => ⟨by linarith [abs_nonneg x],
    ?_⟩⟩
  · rcases lt_or_ge x 0 with h | h
    · rw [abs_of_neg (by linarith), abs_of_neg h]; constructor <;> intro h' <;> linarith
    rcases lt_or_ge x 2 with h' | h'
    · rw [abs_of_neg (by linarith), abs_of_nonneg h]; constructor <;> intro h'' <;> linarith
    · rw [abs_of_nonneg (by linarith), abs_of_nonneg h]; exact ⟨fun _ => h', fun _ => rfl⟩
  · rw [abs_eq_zero]; constructor <;> intro h <;> linarith
  · constructor
    · intro h; have : |x| = 0 := by linarith
      exact abs_eq_zero.mp this
    · rintro rfl; norm_num

/-- Preveri se 4: g(x) = |2x − 4| ni nikoli negativna; h(x) = 2|x| − 4 je za x ≥ 0 enaka 2x − 4 in h(0) = −4 < 0.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#kviz4-le-g
besedilo: »To velja le za $g$. Pri $h$ ostane desna polovica premice, tudi del pod osjo: $h(0) = -4$.« -/
theorem kviz4_le_g : (∀ x : ℝ, 0 ≤ |2 * x - 4|) ∧ (∀ x ≥ (0:ℝ), 2 * |x| - 4 = 2 * x - 4) ∧ 2 * |(0:ℝ)| - 4 = -4 ∧
    ¬ ∀ x : ℝ, 0 ≤ 2 * |x| - 4 :=
  ⟨fun x => abs_nonneg _, fun x h => by rw [abs_of_nonneg h], by norm_num, fun h => by have := h 0; norm_num at this⟩
/-- Predpostavke trditve `kviz4_le_g` se dajo izpolniti. -/
example := kviz4_le_g.2.1 1 (by norm_num)

/-- Preveri se 4: g ima najmanjšo vrednost 0 le pri x = 2 (teme (2, 0)), h(x) = 2|x| − 4 pa −4 le pri x = 0 (teme (0, −4)); za x ≥ 0
je h(x) = 2x − 4, h(−x) = h(x) (zrcalo čez os y).
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#kviz4-temeni
besedilo: »$g(x) = |2x - 4|$ je »V« s temenom $(2, 0)$. $h(x) = 2|x| - 4$ je »V« s temenom $(0, -4)$, saj je za $x \ge 0$ to premica $2x - 4$, leva polovica pa njena zrcalna slika čez os $y$.« -/
theorem kviz4_temeni : (∀ x : ℝ, 0 ≤ |2 * x - 4| ∧ (|2 * x - 4| = 0 ↔ x = 2)) ∧
    (∀ x : ℝ, -4 ≤ 2 * |x| - 4 ∧ (2 * |x| - 4 = -4 ↔ x = 0)) ∧ (∀ x ≥ (0:ℝ), 2 * |x| - 4 = 2 * x - 4) ∧
    ∀ x : ℝ, 2 * |-x| - 4 = 2 * |x| - 4 :=
  ⟨kviz4.2.2.2.1, kviz4.2.2.2.2, kviz4_le_g.2.1, fun x => by rw [abs_neg]⟩
/-- Predpostavke trditve `kviz4_temeni` se dajo izpolniti. -/
example := kviz4_temeni.2.2.1 1 (by norm_num)

/-- Preveri se 5 (in blok RACUN): ⌊−3,7⌋ + ⌊3,7⌋ = −4 + 3 = −1 (odrezane decimalke ali zaokroževanje bi dalo
−3 + 3 = 0 oz. −4 + 4 = 0, zaokroževanje navzgor −3 + 4 = 1).
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#kviz5
besedilo: »$\lfloor -3{,}7 \rfloor = -4$ in $\lfloor 3{,}7 \rfloor = 3$, vsota je $-1$.« -/
theorem kviz5 : ⌊(-3.7:ℝ)⌋ = -4 ∧ ⌊(3.7:ℝ)⌋ = 3 ∧ ⌊(-3.7:ℝ)⌋ + ⌊(3.7:ℝ)⌋ = -1 ∧
    (-3:ℤ) + 3 = 0 ∧ (-4:ℤ) + 4 = 0 ∧ (-3:ℤ) + 4 = 1 := by
  have a : ⌊(-3.7:ℝ)⌋ = -4 := by rw [Int.floor_eq_iff]; norm_num
  have b : ⌊(3.7:ℝ)⌋ = 3 := by rw [Int.floor_eq_iff]; norm_num
  refine ⟨a, b, by rw [a, b]; norm_num, by norm_num, by norm_num, by norm_num⟩

/-! ## Primeri izpolnljivosti (izrek, uporabljen na konkretnih vrednostih) -/
/-- Predpostavke trditve `parkirnina_odgovor` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  parkirnina_odgovor.2.2 1 (by norm_num)

/-- Preveri se 5, napačna pot 0: odrezane decimalke dajo −3 + 3 = 0, najbližji celi števili −4 + 4 = 0; ⌊−3,7⌋ = −4, ker je
−3 > −3,7; prava vsota ni 0.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#kviz5-0
besedilo: »Odrezal si decimalke ($-3 + 3$) ali zaokrožil na najbližje celo število ($-4 + 4$). Celi del vedno zaokroži navzdol: $\lfloor -3{,}7 \rfloor = -4$, ker je $-3$ večje od $-3{,}7$.« -/
theorem kviz5_0 : (odrez (-3.7) = -3 ∧ odrez 3.7 = 3 ∧ (-3:ℤ) + 3 = 0) ∧ (round (-3.7:ℝ) = -4 ∧ round (3.7:ℝ) = 4 ∧
    (-4:ℤ) + 4 = 0) ∧ ⌊(-3.7:ℝ)⌋ = -4 ∧ (-3:ℝ) > -3.7 ∧ ⌊(-3.7:ℝ)⌋ + ⌊(3.7:ℝ)⌋ ≠ 0 := by
  have c : ⌊-(-3.7:ℝ)⌋ = 3 := by rw [Int.floor_eq_iff]; norm_num
  refine ⟨⟨by rw [odrez, ite_eq_right (by norm_num), c], ?_, by norm_num⟩, ⟨?_, ?_, by norm_num⟩, kviz5.1, by norm_num,
    by rw [kviz5.2.2.1]; norm_num⟩
  · rw [odrezane.1 3.7 (by norm_num)]; exact kviz5.2.1
  · rw [round_eq, Int.floor_eq_iff]; norm_num
  · rw [round_eq, Int.floor_eq_iff]; norm_num

/-- Preveri se 5, napačna pot 1: zaokroževanje navzgor da ⌈−3,7⌉ + ⌈3,7⌉ = −3 + 4 = 1; ⌊−3,7⌋ = −4, ⌊3,7⌋ = 3, vsota ni 1.
trditev: MAT-SS-2/grafi-z-absolutno-vrednostjo-in-stopnicaste-funkcije#kviz5-1
besedilo: »Obe števili si zaokrožil navzgor ($-3 + 4$). Celi del zaokroži navzdol: $\lfloor -3{,}7 \rfloor = -4$, $\lfloor 3{,}7 \rfloor = 3$.« -/
theorem kviz5_1 : ⌈(-3.7:ℝ)⌉ = -3 ∧ ⌈(3.7:ℝ)⌉ = 4 ∧ (-3:ℤ) + 4 = 1 ∧ ⌊(-3.7:ℝ)⌋ = -4 ∧ ⌊(3.7:ℝ)⌋ = 3 ∧
    ⌊(-3.7:ℝ)⌋ + ⌊(3.7:ℝ)⌋ ≠ 1 :=
  ⟨Int.ceil_eq_iff.2 (by norm_num), Int.ceil_eq_iff.2 (by norm_num), by norm_num, kviz5.1, kviz5.2.1,
    by rw [kviz5.2.2.1]; norm_num⟩
/-- Predpostavke trditve `tabela` se dajo izpolniti. -/
example := (⟨(tabela 0).1 (by norm_num), (tabela 300).2.1 (by norm_num), (tabela 600).2.2.1 (by norm_num),
  (tabela 900).2.2.2 (by norm_num)⟩ : _ ∧ _ ∧ _ ∧ _)
/-- Predpostavke trditve `parkirnina` se dajo izpolniti. -/
example := (⟨(parkirnina 1).1 (by norm_num), (parkirnina 2).2.1 (by norm_num), (parkirnina 3).2.2.1 (by norm_num),
  (parkirnina 4).2.2.2 (by norm_num)⟩ : _ ∧ _ ∧ _ ∧ _)
/-- Predpostavke trditve `definicija` se dajo izpolniti. -/
example := And.intro ((definicija 3).1 (by norm_num)) ((definicija (-3)).2 (by norm_num))
/-- Predpostavke trditve `korito_po_primerih` se dajo izpolniti. -/
example := (⟨(korito_po_primerih (-3)).1 (by norm_num), (korito_po_primerih 0).2.1 (by norm_num),
  (korito_po_primerih 2).2.2 (by norm_num)⟩ : _ ∧ _ ∧ _)
/-- Predpostavke trditve `abs_f_in_f_abs` se dajo izpolniti (f(x) = x − 2). -/
example := (⟨(abs_f_in_f_abs (fun x => x - 2) 3).1 (by norm_num), (abs_f_in_f_abs (fun x => x - 2) 1).2.1 (by norm_num),
  (abs_f_in_f_abs (fun x => x - 2) 3).2.2.2.1 (by norm_num),
  (abs_f_in_f_abs (fun x => x - 2) (-3)).2.2.2.2.1 (by norm_num)⟩ : _ ∧ _ ∧ _ ∧ _)
/-- Predpostavke trditve `primer2_po_primerih` se dajo izpolniti. -/
example := And.intro ((primer2_po_primerih 3).2.2.2.1 (Or.inr (by norm_num))) ((primer2_po_primerih 1).2.2.2.2 (by norm_num))
/-- Predpostavke trditve `naloga2_b` se dajo izpolniti. -/
example := (⟨(naloga2_b 10).1 (by norm_num), (naloga2_b 20).2.1 (by norm_num), (naloga2_b 25).2.2.1 (by norm_num),
  (naloga2_b 40).2.2.2 (by norm_num)⟩ : _ ∧ _ ∧ _ ∧ _)
/-- Predpostavke trditve `naloga3_a` se dajo izpolniti. -/
example := (⟨(naloga3_a (-2)).1 (by norm_num), (naloga3_a 1).2.1 (by norm_num),
  (naloga3_a 5).2.2 (by norm_num)⟩ : _ ∧ _ ∧ _)
/-- Predpostavke trditve `naloga3_d` se dajo izpolniti. -/
example := (⟨(naloga3_d.1 (-2)).1 (by norm_num), (naloga3_d.1 0).2.1 (by norm_num) (by norm_num),
  (naloga3_d.1 2).2.2.1 (by norm_num) (by norm_num), (naloga3_d.1 5).2.2.2 (by norm_num),
  naloga3_d.2.2.1 0 (by norm_num) (by norm_num)⟩ : _ ∧ _ ∧ _ ∧ _ ∧ _)
/-- Predpostavke trditve `kviz3` se dajo izpolniti. -/
example := (⟨kviz3.1 (-1) (by norm_num), kviz3.2.1 1 (by norm_num) (by norm_num), kviz3.2.2.1 5 (by norm_num)⟩ : _ ∧ _ ∧ _)

end Evklid.Lekcije.MAT_SS_2.GrafiZAbsolutnoVrednostjoInStopnicasteFunkcije
