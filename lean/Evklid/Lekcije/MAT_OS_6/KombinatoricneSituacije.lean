/-
vir: content/lessons/MAT-OS-6/kombinatoricne-situacije.md
sha256: 556b766892134d1150ab952264c2650a24f2c4632ede9387321bc0ba3104c0d5
Model: možnosti so elementi dejanskih končnih množic ali tipov, število možnosti je njihova moč: neodvisna koraka sta
kartezični produkt, odvisni koraki (drevo) vsota tipov `Σ x, B x`; dvomestna števila so naravna števila od 10 do 99 s
pogojem na desetice n / 10 in enice n % 10; rokovanja so neurejeni pari (množice z dvema elementoma); vrstni redi so
trojice med seboj različnih vaj. Izbira stvari brez imen (kruh, namaz) je `Fin n`.
Ni v Leanu: zgodba o Mendlu in Punnettu; risbe dreves (dokazano je število konic); navodila za risanje in postopek;
simulacija; »ključavnice z več kolesci so varnejše«; vprašanja in ponujeni odgovori kviza.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_6.KombinatoricneSituacije

open Finset

/-- Dneva, ko ima zobozdravnica proste termine. -/
inductive Dan | torek | cetrtek deriving DecidableEq

instance : Fintype Dan := ⟨{.torek, .cetrtek}, fun x => by cases x <;> decide⟩

/-- Majice: rdeča, modra, zelena. -/
inductive Majica | R | M | Z deriving DecidableEq

instance : Fintype Majica := ⟨{.R, .M, .Z}, fun x => by cases x <;> decide⟩

/-- Hlače: kavbojke, kratke. -/
inductive Hlace | K | H deriving DecidableEq

instance : Fintype Hlace := ⟨{.K, .H}, fun x => by cases x <;> decide⟩

/-- Zdravniki: Ana, Bor, Cene, Dana, Eva. -/
inductive Zdravnik | A | B | C | D | E deriving DecidableEq

instance : Fintype Zdravnik := ⟨{.A, .B, .C, .D, .E}, fun x => by cases x <;> decide⟩

/-- Vaje: raztezanje, počep, most. -/
inductive Vaja | R | P | M deriving DecidableEq

instance : Fintype Vaja := ⟨{.R, .P, .M}, fun x => by cases x <;> decide⟩

/-- Ure terminov. -/
def ure : Finset ℕ := {8, 10, 12}

/-- Dvomestna števila s števkami iz S (desetice niso 0, ker je n ≥ 10). -/
def dvomestna (S : Finset ℕ) : Finset ℕ := (Icc 10 99).filter fun n => n / 10 ∈ S ∧ n % 10 ∈ S

/-- Dvomestna števila s števkami iz S, števka se ne ponovi. -/
def brezPonavljanja (S : Finset ℕ) : Finset ℕ := (dvomestna S).filter fun n => n / 10 ≠ n % 10

/-! ## Razlaga -/

/-- Drevo za termine: dva dneva, trije časi, 6 terminov.
trditev: MAT-OS-6/kombinatoricne-situacije#sest-terminov
besedilo: »Tu jih je $6$, torej $6$ terminov.« -/
theorem sest_terminov : #((univ : Finset Dan) ×ˢ ure) = 6 := by decide +kernel

/-- Premisli: s sredo so trije dnevi po tri ure, 3 + 3 + 3 = 9 = 3·3.
trditev: MAT-OS-6/kombinatoricne-situacije#devet-terminov
besedilo: »Iz začetne točke zraste tretja veja, iz nje pa spet tri. Konic je $3 + 3 + 3 = 9$, to je $3 \cdot 3 = 9$ terminov.« -/
theorem devet_terminov :
    #((univ : Finset (Option Dan)) ×ˢ ure) = 9 ∧ ∑ _d : Option Dan, #ure = 3 + 3 + 3 ∧ 3 + 3 + 3 = 9 ∧ 3 * 3 = 9 := by
  decide +kernel

/-- Preglednica: 2 vrstici, 3 stolpci, 6 polj, enako kot konic drevesa.
trditev: MAT-OS-6/kombinatoricne-situacije#preglednica
besedilo: »Vsako polje je ena možnost. Vrstici sta $2$, stolpci so $3$, polj je $2 \cdot 3 = 6$, enako kot konic na drevesu.« -/
theorem preglednica :
    Fintype.card Dan = 2 ∧ #ure = 3 ∧ 2 * 3 = 6 ∧ #((univ : Finset Dan) ×ˢ ure) = 2 * 3 ∧
      Fintype.card (Σ _d : Dan, ure) = #((univ : Finset Dan) ×ˢ ure) := by decide +kernel

/-- Premisli: dvomestna števila iz 1, 2, 3: s ponavljanjem 9, brez 6; razlika so 11, 22, 33.
trditev: MAT-OS-6/kombinatoricne-situacije#stevke-1-2-3
besedilo: »S ponavljanjem iz vsake od $3$ vej zrastejo $3$ vejice: $3 \cdot 3 = 9$. Brez ponavljanja le $2$, ker porabljene števke ne smeš vzeti znova: $3 \cdot 2 = 6$. Odpadejo $11$, $22$ in $33$.« -/
theorem stevke_1_2_3 :
    #(dvomestna {1, 2, 3}) = 3 * 3 ∧ 3 * 3 = 9 ∧ #(brezPonavljanja {1, 2, 3}) = 3 * 2 ∧ 3 * 2 = 6 ∧
      dvomestna {1, 2, 3} \ brezPonavljanja {1, 2, 3} = {11, 22, 33} := by decide +kernel

/-- Vrstni red: 12 in 21 sta različni števili, neurejena para {A, B} in {B, A} sta enaka (za poljubni osebi).
trditev: MAT-OS-6/kombinatoricne-situacije#vrstni-red
besedilo: »Pri dvomestnem številu je $12$ drugo število kot $21$, zato štejemo obe. Pri rokovanju pa je »Ana se rokuje z Borom« isto kot »Bor se rokuje z Ano«, zato tak par štejemo samo enkrat.« -/
theorem vrstni_red :
    12 ≠ 21 ∧ ({12, 21} : Finset ℕ) ⊆ dvomestna {1, 2} ∧ #({12, 21} : Finset ℕ) = 2 ∧
      ∀ x y : Zdravnik, ({x, y} : Finset Zdravnik) = {y, x} := by decide +kernel

/-- Pravilo produkta za tri korake: iz vsake veje 1. koraka zraste b vej, iz vsake veje 2. koraka c vej (katere, sme biti
odvisno od prejšnje izbire, koliko pa ne); vseh možnosti je N = a·b·c.
trditev: MAT-OS-6/kombinatoricne-situacije#pravilo-produkta-tri
besedilo: »$$N = a \cdot b \cdot c$$« -/
theorem pravilo_produkta_tri {α : Type} [Fintype α] {B : α → Type} [∀ x, Fintype (B x)] {C : ∀ x, B x → Type}
    [∀ x y, Fintype (C x y)] (b c : ℕ) (hb : ∀ x, Fintype.card (B x) = b) (hc : ∀ x y, Fintype.card (C x y) = c) :
    Fintype.card (Σ x, Σ y : B x, C x y) = Fintype.card α * b * c := by
  simp only [Fintype.card_sigma, hc, sum_const, card_univ, hb, smul_eq_mul]
  ring

example := pravilo_produkta_tri (α := Fin 2) (B := fun _ => Fin 3) (C := fun _ _ => Fin 2) 3 2 (by simp) (by simp)

/-- Pravilo produkta za dva koraka; velja tudi brez ponavljanja: iz vsake od n izbir jih ostane n − 1, zato n(n − 1).
trditev: MAT-OS-6/kombinatoricne-situacije#pravilo-produkta-dva
besedilo: »Pri dveh korakih je $N = a \cdot b$. Temu pravimo **pravilo produkta**. Velja tudi, ko se izbira ne sme ponoviti: spremeni se, *katere* izbire ostanejo, *koliko* jih ostane, pa je pri vsaki veji enako.« -/
theorem pravilo_produkta_dva {α : Type} [Fintype α] [DecidableEq α] {B : α → Type} [∀ x, Fintype (B x)] (b : ℕ)
    (hb : ∀ x, Fintype.card (B x) = b) :
    Fintype.card (Σ x, B x) = Fintype.card α * b ∧ (∀ x : α, Fintype.card {y // y ≠ x} = Fintype.card α - 1) ∧
      Fintype.card (Σ x : α, {y // y ≠ x}) = Fintype.card α * (Fintype.card α - 1) := by
  have h : ∀ x : α, Fintype.card {y // y ≠ x} = Fintype.card α - 1 := fun x => by
    rw [Fintype.card_subtype_compl, Fintype.card_subtype_eq]
  refine ⟨?_, h, ?_⟩
  · simp only [Fintype.card_sigma, hb, sum_const, card_univ, smul_eq_mul]
  · simp only [Fintype.card_sigma, h, sum_const, card_univ, smul_eq_mul]

example := pravilo_produkta_dva (α := Fin 3) (B := fun _ => Fin 2) 2 (by simp)

/-- Število izbir je odvisno od prve števke: druga števka večja od prve; po 1 dve, po 2 ena, po 3 nobena, skupaj 3.
trditev: MAT-OS-6/kombinatoricne-situacije#odvisne-izbire
besedilo: »Primer: dvomestna števila iz $1$, $2$, $3$, kjer je druga števka večja od prve. Po $1$ sta še $2$ izbiri, po $2$ ena, po $3$ nobena, skupaj $2 + 1 + 0 = 3$ ($12$, $13$, $23$).« -/
theorem odvisne_izbire :
    (dvomestna {1, 2, 3}).filter (fun n => n / 10 < n % 10) = {12, 13, 23} ∧
      #(({1, 2, 3} : Finset ℕ).filter (1 < ·)) = 2 ∧ #(({1, 2, 3} : Finset ℕ).filter (2 < ·)) = 1 ∧
      #(({1, 2, 3} : Finset ℕ).filter (3 < ·)) = 0 ∧ 2 + 1 + 0 = 3 ∧ #({12, 13, 23} : Finset ℕ) = 3 := by
  decide +kernel

/-- Splošno (drevo deluje vedno): konic je toliko, kolikor je vsota števila vej po vseh izbirah prvega koraka.
trditev: MAT-OS-6/kombinatoricne-situacije#drevo-vedno
besedilo: »sicer seštejemo konice po vejah.« -/
theorem drevo_vedno {α : Type} [Fintype α] {B : α → Type} [∀ x, Fintype (B x)] :
    Fintype.card (Σ x, B x) = ∑ x, Fintype.card (B x) := Fintype.card_sigma

/-! ## Primer 1 -/

/-- Primer 1, drevo: 3 veje, iz vsake 2 veji, 3·2 možnosti.
trditev: MAT-OS-6/kombinatoricne-situacije#primer-1-drevo
besedilo: »iz začetka 3 veje (majice), iz vsake 2 veji (hlače). Število možnosti $= 3 \cdot 2$.« -/
theorem primer1_drevo :
    Fintype.card Majica = 3 ∧ Fintype.card Hlace = 2 ∧ Fintype.card (Σ _m : Majica, Hlace) = 3 * 2 := by decide +kernel

/-- Primer 1, korak 3: seznam vseh možnosti.
trditev: MAT-OS-6/kombinatoricne-situacije#primer-1-seznam
besedilo: »Poti naštejemo po vrsti: RK, RH, MK, MH, ZK, ZH.« -/
theorem primer1_seznam :
    (univ : Finset (Majica × Hlace)) = {(.R, .K), (.R, .H), (.M, .K), (.M, .H), (.Z, .K), (.Z, .H)} := by
  decide +kernel

/-- Primer 1, korak 5.
trditev: MAT-OS-6/kombinatoricne-situacije#primer-1-mnozenje
besedilo: »Preverimo z množenjem: $3 \cdot 2 = 6$.« -/
theorem primer1_mnozenje : Fintype.card Majica * Fintype.card Hlace = 3 * 2 ∧ 3 * 2 = 6 := by decide +kernel

/-- Primer 1, odgovor.
trditev: MAT-OS-6/kombinatoricne-situacije#primer-1-odgovor
besedilo: »Odgovor: Nika se lahko obleče na $6$ različnih načinov.« -/
theorem primer1_odgovor : Fintype.card (Majica × Hlace) = 6 := by decide +kernel

/-! ## Primer 2 -/

/-- Primer 2, formula: dvomestno število se ne začne z 0; za enice ostanejo števke razen porabljene; število možnosti je
produkt izbir (3 za desetice, 3 za enice).
trditev: MAT-OS-6/kombinatoricne-situacije#primer-2-formula
besedilo: »Dvomestno število se ne začne z $0$. Za enice ostanejo vse števke razen porabljene. Število možnosti $=$ (izbire za desetice) $\cdot$ (izbire za enice).« -/
theorem primer2_formula :
    (∀ n ∈ Icc 10 99, n / 10 ≠ 0) ∧
      (∀ d ∈ ({1, 2, 3} : Finset ℕ), (brezPonavljanja {0, 1, 2, 3}).filter (fun n => n / 10 = d) =
        (({0, 1, 2, 3} : Finset ℕ).erase d).image (10 * d + ·)) ∧
      #(brezPonavljanja {0, 1, 2, 3}) = #((brezPonavljanja {0, 1, 2, 3}).image (· / 10)) * #(({0, 1, 2, 3} : Finset ℕ).erase 1) := by
  decide +kernel

example := And.intro (primer2_formula.1 30 (by decide)) (primer2_formula.2.1 2 (by decide))

/-- Primer 2, korak 1: desetice so 1, 2, 3 (3 izbire), 03 ni dvomestno.
trditev: MAT-OS-6/kombinatoricne-situacije#primer-2-desetice
besedilo: »$0$ odpade, ker $03$ ni dvomestno število. Ostanejo $1$, $2$, $3$, torej $3$ izbire.« -/
theorem primer2_desetice :
    3 ∉ Icc 10 99 ∧ (brezPonavljanja {0, 1, 2, 3}).image (· / 10) = {1, 2, 3} ∧ #({1, 2, 3} : Finset ℕ) = 3 := by
  decide +kernel

/-- Primer 2, korak 2: za vsako desetico ostanejo 3 izbire za enice, med njimi 0.
trditev: MAT-OS-6/kombinatoricne-situacije#primer-2-enice
besedilo: »vse štiri števke razen tiste na mestu desetic, torej $3$ izbire (tu je $0$ dovoljena).« -/
theorem primer2_enice :
    ∀ d ∈ ({1, 2, 3} : Finset ℕ), #(({0, 1, 2, 3} : Finset ℕ).erase d) = 3 ∧ 0 ∈ ({0, 1, 2, 3} : Finset ℕ).erase d := by
  decide +kernel

example := primer2_enice 1 (by decide)

/-- Primer 2, korak 3, desetica 1.
trditev: MAT-OS-6/kombinatoricne-situacije#primer-2-desetica-1
besedilo: »desetica $1$: $10$, $12$, $13$« -/
theorem primer2_desetica_1 : (brezPonavljanja {0, 1, 2, 3}).filter (· / 10 = 1) = {10, 12, 13} := by decide +kernel

/-- Primer 2, korak 3, desetica 2.
trditev: MAT-OS-6/kombinatoricne-situacije#primer-2-desetica-2
besedilo: »desetica $2$: $20$, $21$, $23$« -/
theorem primer2_desetica_2 : (brezPonavljanja {0, 1, 2, 3}).filter (· / 10 = 2) = {20, 21, 23} := by decide +kernel

/-- Primer 2, korak 3, desetica 3.
trditev: MAT-OS-6/kombinatoricne-situacije#primer-2-desetica-3
besedilo: »desetica $3$: $30$, $31$, $32$« -/
theorem primer2_desetica_3 : (brezPonavljanja {0, 1, 2, 3}).filter (· / 10 = 3) = {30, 31, 32} := by decide +kernel

/-- Primer 2, korak 4: 3 + 3 + 3 = 9 (po deseticah).
trditev: MAT-OS-6/kombinatoricne-situacije#primer-2-vsota
besedilo: »Preštejemo: $3 + 3 + 3 = 9$.« -/
theorem primer2_vsota :
    ∑ d ∈ {1, 2, 3}, #((brezPonavljanja {0, 1, 2, 3}).filter (· / 10 = d)) = 3 + 3 + 3 ∧ 3 + 3 + 3 = 9 := by
  decide +kernel

/-- Primer 2, korak 5: 3·3 = 9.
trditev: MAT-OS-6/kombinatoricne-situacije#primer-2-mnozenje
besedilo: »Preverimo z množenjem: $3 \cdot 3 = 9$.« -/
theorem primer2_mnozenje : #(brezPonavljanja {0, 1, 2, 3}) = 3 * 3 ∧ 3 * 3 = 9 := by decide +kernel

/-- Primer 2, odgovor.
trditev: MAT-OS-6/kombinatoricne-situacije#primer-2-odgovor
besedilo: »Odgovor: laboratorij lahko sestavi $9$ različnih oznak.« -/
theorem primer2_odgovor :
    brezPonavljanja {0, 1, 2, 3} = {10, 12, 13, 20, 21, 23, 30, 31, 32} ∧ #(brezPonavljanja {0, 1, 2, 3}) = 9 := by
  decide +kernel

/-! ## Primer 3 -/

/-- Rokovanja: dvoelementne množice zdravnikov. -/
def rokovanja : Finset (Finset Zdravnik) := powersetCard 2 univ

/-- Primer 3, Ana.
trditev: MAT-OS-6/kombinatoricne-situacije#primer-3-ana
besedilo: »| Ana | AB, AC, AD, AE | $4$ |« -/
theorem primer3_ana :
    rokovanja.filter (.A ∈ ·) = {{.A, .B}, {.A, .C}, {.A, .D}, {.A, .E}} ∧ #(rokovanja.filter (.A ∈ ·)) = 4 := by
  decide +kernel

/-- Primer 3, Bor (nova rokovanja, brez Ane).
trditev: MAT-OS-6/kombinatoricne-situacije#primer-3-bor
besedilo: »| Bor | BC, BD, BE | $3$ |« -/
theorem primer3_bor :
    rokovanja.filter (fun r => .B ∈ r ∧ .A ∉ r) = {{.B, .C}, {.B, .D}, {.B, .E}} ∧
      #(rokovanja.filter fun r => .B ∈ r ∧ .A ∉ r) = 3 := by decide +kernel

/-- Primer 3, Cene (nova rokovanja, brez Ane in Bora).
trditev: MAT-OS-6/kombinatoricne-situacije#primer-3-cene
besedilo: »| Cene | CD, CE | $2$ |« -/
theorem primer3_cene :
    rokovanja.filter (fun r => .C ∈ r ∧ .A ∉ r ∧ .B ∉ r) = {{.C, .D}, {.C, .E}} ∧
      #(rokovanja.filter fun r => .C ∈ r ∧ .A ∉ r ∧ .B ∉ r) = 2 := by decide +kernel

/-- Primer 3, korak 3: po vrsticah so nova rokovanja 4, 3, 2, 1 in 0; Dana ima novo le DE, Eva nobenega.
trditev: MAT-OS-6/kombinatoricne-situacije#primer-3-po-vrsticah
besedilo: »Ana se rokuje s 4 kolegi, Bor še s 3 (z Ano je že štet), Cene še z 2, Dana še z 1, Eva z nikomer novim.« -/
theorem primer3_po_vrsticah :
    #(rokovanja.filter (.A ∈ ·)) = 4 ∧ #(rokovanja.filter fun r => .B ∈ r ∧ .A ∉ r) = 3 ∧
      ({.A, .B} ∈ rokovanja.filter (.A ∈ ·)) ∧ #(rokovanja.filter fun r => .C ∈ r ∧ .A ∉ r ∧ .B ∉ r) = 2 ∧
      rokovanja.filter (fun r => .D ∈ r ∧ .A ∉ r ∧ .B ∉ r ∧ .C ∉ r) = {{.D, .E}} ∧
      #(rokovanja.filter fun r => .D ∈ r ∧ .A ∉ r ∧ .B ∉ r ∧ .C ∉ r) = 1 ∧
      rokovanja.filter (fun r => .E ∈ r ∧ .A ∉ r ∧ .B ∉ r ∧ .C ∉ r ∧ .D ∉ r) = ∅ := by decide +kernel

/-- Primer 3, korak 4: 4 + 3 + 2 + 1 = 10 (Dana ima novo le DE, Eva nobenega), to so vsa rokovanja.
trditev: MAT-OS-6/kombinatoricne-situacije#primer-3-vsota
besedilo: »Seštejemo: $4 + 3 + 2 + 1 = 10$.« -/
theorem primer3_vsota :
    #(rokovanja.filter (.A ∈ ·)) + #(rokovanja.filter fun r => .B ∈ r ∧ .A ∉ r) +
        #(rokovanja.filter fun r => .C ∈ r ∧ .A ∉ r ∧ .B ∉ r) +
        #(rokovanja.filter fun r => .D ∈ r ∧ .A ∉ r ∧ .B ∉ r ∧ .C ∉ r) = 4 + 3 + 2 + 1 ∧
      rokovanja.filter (fun r => .D ∈ r ∧ .A ∉ r ∧ .B ∉ r ∧ .C ∉ r) = {{.D, .E}} ∧
      rokovanja.filter (fun r => .E ∈ r ∧ .A ∉ r ∧ .B ∉ r ∧ .C ∉ r ∧ .D ∉ r) = ∅ ∧
      4 + 3 + 2 + 1 = 10 ∧ #rokovanja = 10 := by decide +kernel

/-- Primer 3, korak 5: urejenih parov različnih oseb je 5·4 = 20, vsako rokovanje je med njimi dvakrat, 20 : 2 = 10;
splošno je med n osebami n(n − 1) : 2 rokovanj.
trditev: MAT-OS-6/kombinatoricne-situacije#primer-3-preizkus
besedilo: »vsak od 5 zdravnikov stisne roko 4 drugim, $5 \cdot 4 = 20$. Tako je vsako rokovanje šteto dvakrat, zato $20 : 2 = 10$.« -/
theorem primer3_preizkus :
    (∀ x : Zdravnik, #(univ.erase x) = 4) ∧ #((univ : Finset (Zdravnik × Zdravnik)).filter fun p => p.1 ≠ p.2) = 5 * 4 ∧
      5 * 4 = 20 ∧
      (∀ x y : Zdravnik, x ≠ y → #(univ.filter fun p : Zdravnik × Zdravnik => ({p.1, p.2} : Finset Zdravnik) = {x, y}) = 2) ∧
      20 / 2 = 10 ∧ #rokovanja = 10 ∧ ∀ n : ℕ, #(powersetCard 2 (range n)) = n * (n - 1) / 2 := by
  refine ⟨by decide +kernel, by decide +kernel, by norm_num, by decide +kernel, by norm_num, by decide +kernel, fun n => ?_⟩
  rw [card_powersetCard, card_range, Nat.choose_two_right]

example := primer3_preizkus.2.2.2.1 Zdravnik.A Zdravnik.B (by decide)

/-- Primer 3, odgovor.
trditev: MAT-OS-6/kombinatoricne-situacije#primer-3-odgovor
besedilo: »Odgovor: bilo je $10$ rokovanj.« -/
theorem primer3_odgovor : #rokovanja = 10 := by decide +kernel

/-! ## Primer 4 -/

/-- Primer 4, formula: brez ponavljanja iz n stvari v treh korakih je n(n − 1)(n − 2) izborov (v vsakem koraku ena manj).
trditev: MAT-OS-6/kombinatoricne-situacije#primer-4-formula
besedilo: »Brez ponavljanja je v vsakem koraku ena izbira manj. Število možnosti $N = a \cdot b \cdot c$.« -/
theorem primer4_formula (n : ℕ) : Fintype.card (Fin 3 ↪ Fin n) = n * (n - 1) * (n - 2) := by
  rw [Fintype.card_embedding_eq, Fintype.card_fin, Fintype.card_fin]
  simp only [Nat.descFactorial, Nat.sub_zero]
  ring

/-- Primer 4, korak 2: po prvi vaji ostaneta 2.
trditev: MAT-OS-6/kombinatoricne-situacije#primer-4-druga
besedilo: »Druga vaja: ena je že narejena, zato iz vsake veje zrasteta le $2$ vejici.« -/
theorem primer4_druga : Fintype.card Vaja = 3 ∧ ∀ v : Vaja, #(univ.erase v) = 2 := by decide +kernel

/-- Primer 4, odgovor: za tretjo ostane 1, 3·2·1 = 6 vrstnih redov, seznam vseh.
trditev: MAT-OS-6/kombinatoricne-situacije#primer-4-odgovor
besedilo: »Ostane $1$ vaja, zato $N = 3 \cdot 2 \cdot 1 = 6$ vrstnih redov: RPM, RMP, PRM, PMR, MRP, MPR.« -/
theorem primer4_odgovor :
    (∀ v w : Vaja, v ≠ w → #((univ.erase v).erase w) = 1) ∧ 3 * 2 * 1 = 6 ∧
      ((univ : Finset (Vaja × Vaja × Vaja)).filter fun v => v.1 ≠ v.2.1 ∧ v.1 ≠ v.2.2 ∧ v.2.1 ≠ v.2.2) =
        {(.R, .P, .M), (.R, .M, .P), (.P, .R, .M), (.P, .M, .R), (.M, .R, .P), (.M, .P, .R)} ∧
      #((univ : Finset (Vaja × Vaja × Vaja)).filter fun v => v.1 ≠ v.2.1 ∧ v.1 ≠ v.2.2 ∧ v.2.1 ≠ v.2.2) = 6 := by
  decide +kernel

example := primer4_odgovor.1 Vaja.R Vaja.P (by decide)

/-! ## Pogoste napake -/

/-- Napaka 2: 3 + 2 = 5 je število oblačil (majica ali hlače), oblek (majica in hlače) je 6.
trditev: MAT-OS-6/kombinatoricne-situacije#napaka-sestevanje
besedilo: »nekateri izračunajo $3 + 2 = 5$. To je število oblačil, ne oblek. Vsaka majica gre z vsakimi hlačami, zato je oblek $3 \cdot 2 = 6$.« -/
theorem napaka_sestevanje :
    3 + 2 = 5 ∧ Fintype.card (Majica ⊕ Hlace) = 5 ∧ Fintype.card (Majica × Hlace) = 3 * 2 ∧ 3 * 2 = 6 ∧ 5 ≠ 6 := by
  decide +kernel

/-- Napaka 3: brez ponavljanja jih je 6, ne 9.
trditev: MAT-OS-6/kombinatoricne-situacije#napaka-ponavljanje
besedilo: »Dvomestnih števil iz števk $1$, $2$, $3$ brez ponavljanja ni $3 \cdot 3 = 9$, ampak $3 \cdot 2 = 6$.« -/
theorem napaka_ponavljanje :
    3 * 3 = 9 ∧ #(brezPonavljanja {1, 2, 3}) ≠ 9 ∧ #(brezPonavljanja {1, 2, 3}) = 3 * 2 ∧ 3 * 2 = 6 := by
  decide +kernel

/-- Napaka 4: 05 je število 5, ki ni dvomestno.
trditev: MAT-OS-6/kombinatoricne-situacije#napaka-nicla
besedilo: »$05$ ni dvomestno število, ampak število $5$.« -/
theorem napaka_nicla : 10 * 0 + 5 = 5 ∧ 5 ∉ Icc 10 99 ∧ (Nat.digits 10 5).length = 1 := by
  refine ⟨by norm_num, by decide, by norm_num⟩

/-- Napaka 5: urejenih parov je dvakrat več kot rokovanj.
trditev: MAT-OS-6/kombinatoricne-situacije#napaka-dvojno-stetje
besedilo: »sta AB in BA isti par; če šteješ oba, dobiš dvakrat preveč.« -/
theorem napaka_dvojno_stetje :
    ({.A, .B} : Finset Zdravnik) = {.B, .A} ∧
      #((univ : Finset (Zdravnik × Zdravnik)).filter fun p => p.1 ≠ p.2) = 2 * #rokovanja := by decide +kernel

/-! ## Povzetek -/

/-- Povzetek: pravilo produkta za tri neodvisne korake.
trditev: MAT-OS-6/kombinatoricne-situacije#povzetek-produkt
besedilo: »Pravilo produkta: če število izbir v koraku ni odvisno od prejšnje izbire, je možnosti $N = a \cdot b \cdot c$« -/
theorem povzetek_produkt {α : Type} [Fintype α] {B : α → Type} [∀ x, Fintype (B x)] {C : ∀ x, B x → Type}
    [∀ x y, Fintype (C x y)] (b c : ℕ) (hb : ∀ x, Fintype.card (B x) = b) (hc : ∀ x y, Fintype.card (C x y) = c) :
    Fintype.card (Σ x, Σ y : B x, C x y) = Fintype.card α * b * c := pravilo_produkta_tri b c hb hc

example := povzetek_produkt (α := Fin 3) (B := fun _ => Fin 2) (C := fun _ _ => Fin 1) 2 1 (by simp) (by simp)

/-- Povzetek: brez ponavljanja ena izbira manj, 3·2·1 = 6.
trditev: MAT-OS-6/kombinatoricne-situacije#povzetek-brez-ponavljanja
besedilo: »Če se izbira ne sme ponoviti, je v naslednjem koraku izbir za ena manj (npr. $3 \cdot 2 \cdot 1 = 6$).« -/
theorem povzetek_brez_ponavljanja :
    (∀ (n : ℕ) (x : Fin n), Fintype.card {y // y ≠ x} = n - 1) ∧ 3 * 2 * 1 = 6 ∧ Fintype.card (Fin 3 ↪ Fin 3) = 6 := by
  refine ⟨fun n x => ?_, by norm_num, by rw [primer4_formula]⟩
  rw [Fintype.card_subtype_compl, Fintype.card_subtype_eq, Fintype.card_fin]

/-! ## Drugače -/

/-- Park: 3 poti po 2 stezici, 6 klopi; po še enem razcepu 12.
trditev: MAT-OS-6/kombinatoricne-situacije#park
besedilo: »zato je klopi toliko kot različnih poti: $3 \cdot 2 = 6$. Če bi se vsaka stezica še enkrat razcepila na dve, bi bilo klopi $6 \cdot 2 = 12$.« -/
theorem park :
    Fintype.card (Fin 3 × Fin 2) = 3 * 2 ∧ 3 * 2 = 6 ∧ Fintype.card ((Fin 3 × Fin 2) × Fin 2) = 6 * 2 ∧ 6 * 2 = 12 := by
  simp

/-- Pravokotnik iz kvadratkov: 2 vrstici, 3 stolpci, 6 kvadratkov.
trditev: MAT-OS-6/kombinatoricne-situacije#pravokotnik
besedilo: »Pravokotnik z $2$ vrsticama in $3$ stolpci ima $2 \cdot 3 = 6$ kvadratkov« -/
theorem pravokotnik : Fintype.card (Fin 2 × Fin 3) = 2 * 3 ∧ 2 * 3 = 6 := by simp

/-- Malica: 2·3 = 6 sendvičev, z 2 napitkoma 6·2 = 12 malic.
trditev: MAT-OS-6/kombinatoricne-situacije#malica
besedilo: »Vsak kruh gre s katerim koli namazom: $2 \cdot 3 = 6$ sendvičev. K vsakemu vzameš čaj ali mleko, zato je malic $6 \cdot 2 = 12$.« -/
theorem malica :
    Fintype.card (Fin 2 × Fin 3) = 2 * 3 ∧ 2 * 3 = 6 ∧ Fintype.card ((Fin 2 × Fin 3) × Fin 2) = 6 * 2 ∧ 6 * 2 = 12 := by
  simp

/-- Ključavnica: s tremi kolesci 10·10·10 = 1000 kod (toliko kot števil od 0 do 999), z dvema 100.
trditev: MAT-OS-6/kombinatoricne-situacije#kljucavnica
besedilo: »Na vsakem kolescu je $10$ izbir in števke se lahko ponavljajo, zato je kod $10 \cdot 10 \cdot 10 = 1000$, od $000$ do $999$. Z dvema kolescema bi bilo kod le $100$« -/
theorem kljucavnica :
    Fintype.card (Fin 10 × Fin 10 × Fin 10) = 10 * 10 * 10 ∧ 10 * 10 * 10 = 1000 ∧
      (univ : Finset (Fin 10 × Fin 10 × Fin 10)).image (fun k => 100 * (k.1 : ℕ) + 10 * k.2.1 + k.2.2) = Icc 0 999 ∧
      Fintype.card (Fin 10 × Fin 10) = 100 := by
  refine ⟨by simp, by norm_num, ?_, by simp⟩
  ext n
  simp only [mem_image, Finset.mem_univ, true_and, mem_Icc, Prod.exists]
  constructor
  · rintro ⟨a, b, c, rfl⟩; omega
  · intro h
    refine ⟨⟨n / 100, by omega⟩, ⟨n / 10 % 10, by omega⟩, ⟨n % 10, by omega⟩, ?_⟩
    simp only
    omega

/-! ## Preveri se -/

/-- Kviz 2 (povratna informacija): šifra 12 ni šifra 21.
trditev: MAT-OS-6/kombinatoricne-situacije#kviz-2-sifra
besedilo: »Šifra $12$ ni ista kot $21$, zato je vrstni red pomemben.« -/
theorem kviz2_sifra : ((1, 2) : Fin 10 × Fin 10) ≠ (2, 1) := by decide

/-- Kviz 3 (povratna informacija): četrti okus bi dal 2·4 = 8.
trditev: MAT-OS-6/kombinatoricne-situacije#kviz-3-okus
besedilo: »Tako bi bilo, če bi dodali četrti okus: $2 \cdot 4 = 8$.« -/
theorem kviz3_okus : Fintype.card (Fin 2 × Fin 4) = 2 * 4 ∧ 2 * 4 = 8 := by simp

/-- Kviz 3 (povratna informacija): 4 oblike bi možnosti podvojile na 12.
trditev: MAT-OS-6/kombinatoricne-situacije#kviz-3-podvojitev
besedilo: »Podvojilo bi se, če bi se oblike podvojile z $2$ na $4$.« -/
theorem kviz3_podvojitev :
    Fintype.card (Fin 4 × Fin 3) = 2 * Fintype.card (Fin 2 × Fin 3) ∧ Fintype.card (Fin 4 × Fin 3) = 12 := by simp

/-- Kviz 3: 3 oblike, 3 okusi, 9 možnosti.
trditev: MAT-OS-6/kombinatoricne-situacije#kviz-3
besedilo: »Oblike so zdaj $3$, okusi ostanejo $3$: $3 \cdot 3 = 9$.« -/
theorem kviz3 : Fintype.card (Fin 3 × Fin 3) = 3 * 3 ∧ 3 * 3 = 9 := by simp

/-- Kviz 4: iz 0, 4, 7 brez ponavljanja 2·2 = 4 števila: 40, 47, 70, 74.
trditev: MAT-OS-6/kombinatoricne-situacije#kviz-4
besedilo: »Ničla ne sme na mesto desetic, zato sta za desetice le $2$ izbiri: $2 \cdot 2 = 4$ števila ($40$, $47$, $70$, $74$).« -/
theorem kviz4 :
    brezPonavljanja {0, 4, 7} = {40, 47, 70, 74} ∧ #(brezPonavljanja {0, 4, 7}) = 2 * 2 ∧ 2 * 2 = 4 ∧
      #((brezPonavljanja {0, 4, 7}).image (· / 10)) = 2 := by decide +kernel

/-- Kviz 5 (povratna informacija): urejenih parov je 6·5 = 30, dvakrat toliko kot rokovanj.
trditev: MAT-OS-6/kombinatoricne-situacije#kviz-5-trideset
besedilo: »Vsako rokovanje si štel dvakrat: $6 \cdot 5 = 30$ moraš še deliti z $2$.« -/
theorem kviz5_trideset :
    #((univ : Finset (Fin 6 × Fin 6)).filter fun p => p.1 ≠ p.2) = 6 * 5 ∧ 6 * 5 = 30 ∧
      30 / 2 = #(powersetCard 2 (univ : Finset (Fin 6))) := by decide +kernel

/-- Kviz 5: rokovanj, pri katerih je sestra i prva (najmanjša v paru), je 5 − i, torej 5, 4, 3, 2, 1, 0; skupaj je rokovanj
med 6 sestrami 5 + 4 + 3 + 2 + 1 = 6·5 : 2 = 15.
trditev: MAT-OS-6/kombinatoricne-situacije#kviz-5
besedilo: »$5 + 4 + 3 + 2 + 1 = 15$ ali $6 \cdot 5 : 2 = 15$.« -/
theorem kviz5 :
    (∀ i : Fin 6, #((powersetCard 2 (univ : Finset (Fin 6))).filter fun r => i ∈ r ∧ ∀ j ∈ r, i ≤ j) = 5 - i) ∧
      ∑ i : Fin 6, (5 - (i : ℕ)) = 5 + 4 + 3 + 2 + 1 ∧ #(powersetCard 2 (univ : Finset (Fin 6))) = 5 + 4 + 3 + 2 + 1 ∧
      5 + 4 + 3 + 2 + 1 = 15 ∧ 6 * 5 / 2 = 15 := by decide +kernel

end Evklid.Lekcije.MAT_OS_6.KombinatoricneSituacije
