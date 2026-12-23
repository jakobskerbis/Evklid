/-
vir: content/lessons/MAT-TEK-OS/dirichletovo-nacelo.md
sha256: a8781b5a130d8a2d57e22a885d7310002a82024ba6b09038cdfdb1f409b04e45
Model: razporeditev m predmetov v n predalov je funkcija f : Fin m → Fin n, število predmetov v predalu y je moč
množice {x | f x = y}; `Zag m n r` pomeni: pri vsaki razporeditvi je v nekem predalu vsaj r predmetov. Plodovi iz vreče
so trojice (kostanji, želodi, orehi) z mejami 10, 8, 5. Točke na travniku in v trikotniku so pari realnih koordinat,
razdalja je √(Δx² + Δy²); trikotnik ima oglišča (0, 0), (2, 0), (1, √3), štirje mali trikotniki (`mali`) imajo oglišča v
ogliščih velikega in v razpoloviščih stranic. Enote (m, cm) so izpuščene.
Ni v Leanu: zgodbe in poskus s kamenčki kot besedilo; primerjava z invarianto in nasveti o izbiri predalov (opis
metode); »zakaj je najslabši primer enakomeren« (opis, dokazano na primerih in s splošno mejo); da daljice med razpolovišči
trikotnik res razdelijo na štiri skladne trikotnike s stranico 1 (dokazano je, da sta dve točki v istem od njih in oddaljeni
največ 1); verjetnost pri 12 sošolcih; vprašanja in ponujeni odgovori kviza; tabela simbolov.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_TEK_OS.DirichletovoNacelo

/-- Pri vsaki razporeditvi m predmetov v n predalov je v nekem predalu vsaj r predmetov. -/
def Zag (m n r : ℕ) : Prop := ∀ f : Fin m → Fin n, ∃ y, r ≤ (Finset.univ.filter fun x => f x = y).card

/-- Če je predmetov več kot k · n, je v nekem predalu vsaj k + 1 predmetov.
pomozno -/
theorem zag_ce {m n k : ℕ} (h : k * n < m) : Zag m n (k + 1) := fun f =>
  Fintype.exists_lt_card_fiber_of_mul_lt_card f (by simpa [mul_comm] using h)

/-- Če je predmetov največ k · n, obstaja razporeditev z največ k predmeti v vsakem predalu.
pomozno -/
theorem razporedi {m n k : ℕ} (h : m ≤ k * n) :
    ∃ f : Fin m → Fin n, ∀ y, (Finset.univ.filter fun x => f x = y).card ≤ k := by
  rcases Nat.eq_zero_or_pos k with rfl | hk
  · have : m = 0 := by omega
    subst this
    exact ⟨Fin.elim0, fun y => by simp⟩
  · refine ⟨fun x => ⟨x / k, Nat.div_lt_of_lt_mul (lt_of_lt_of_le x.2 h)⟩, fun y => ?_⟩
    calc (Finset.univ.filter fun x : Fin m => (⟨x / k, _⟩ : Fin n) = y).card
        = ((Finset.univ.filter fun x : Fin m => (⟨x / k, Nat.div_lt_of_lt_mul (lt_of_lt_of_le x.2 h)⟩ : Fin n) = y).image
            (fun x : Fin m => (x : ℕ))).card := (Finset.card_image_of_injective _ Fin.val_injective).symm
      _ ≤ (Finset.Ico (y * k) (y * k + k)).card := by
          refine Finset.card_le_card fun z hz => ?_
          simp only [Finset.mem_image, Finset.mem_filter, Finset.mem_univ, true_and] at hz
          obtain ⟨x, hx, rfl⟩ := hz
          have hx' : (x : ℕ) / k = y := congrArg Fin.val hx
          have h1 := Nat.div_add_mod (x : ℕ) k
          have h2 := Nat.mod_lt (x : ℕ) hk
          rw [hx', mul_comm] at h1
          rw [Finset.mem_Ico]
          omega
      _ = k := by simp

/-- Natančna meja: k + 1 predmetov v nekem predalu je zagotovljenih natanko tedaj, ko je predmetov več kot k · n.
pomozno -/
theorem zag_iff {m n k : ℕ} : Zag m n (k + 1) ↔ k * n < m := by
  refine ⟨fun h => ?_, zag_ce⟩
  by_contra hc
  obtain ⟨f, hf⟩ := razporedi (Nat.le_of_not_lt hc)
  obtain ⟨y, hy⟩ := h f
  have := hf y
  omega

/-- Največje zagotovljeno število: k + 1 pri k · n < m ≤ (k + 1) · n.
pomozno -/
theorem zag_najvec {m n k : ℕ} (h1 : k * n < m) (h2 : m ≤ (k + 1) * n) : IsGreatest {r | Zag m n r} (k + 1) := by
  refine ⟨zag_ce h1, fun r hr => ?_⟩
  by_contra hc
  obtain ⟨s, rfl⟩ : ∃ s, r = s + 1 := ⟨r - 1, by omega⟩
  have h3 : s * n < m := zag_iff.1 hr
  have h4 : (k + 1) * n ≤ s * n := Nat.mul_le_mul_right n (by omega)
  omega

/-! ## Uvod in načelo -/

/-- Uvod: 5 kamenčkov v 4 lončkih da dva skupaj, 9 kamenčkov v 4 lončkih da tri skupaj.
trditev: MAT-TEK-OS/dirichletovo-nacelo#kamencki
besedilo: »v nekem lončku pristaneta vsaj dva kamenčka. Poskus ponovi z $9$ kamenčki in $4$ lončki: zdaj v nekem lončku vedno pristanejo vsaj trije.« -/
theorem kamencki : Zag 5 4 2 ∧ Zag 9 4 3 := ⟨zag_ce (by norm_num), zag_ce (by norm_num)⟩

/-- Dirichletovo načelo.
trditev: MAT-TEK-OS/dirichletovo-nacelo#nacelo
besedilo: »Imamo $n$ predalov in vanje razdelimo $n + 1$ predmetov. Potem sta v vsaj enem predalu vsaj $2$ predmeta.« -/
theorem nacelo (n : ℕ) : Zag (n + 1) n 2 := zag_ce (by omega)

/-- Dokaz s protislovjem: če je v vsakem predalu največ en predmet, je predmetov največ n; pri n + 1 predmetih to ni
mogoče.
trditev: MAT-TEK-OS/dirichletovo-nacelo#zakaj
besedilo: »Recimo, da je v vsakem predalu največ en predmet. Potem je vseh predmetov največ $n$. Imamo pa jih $n + 1$. Protislovje, zato predpostavka ne drži.« -/
theorem zakaj {m n : ℕ} (f : Fin m → Fin n) (h : ∀ y, (Finset.univ.filter fun x => f x = y).card ≤ 1) :
    m ≤ n ∧ m ≠ n + 1 := by
  have : m ≤ n := by
    by_contra hc
    obtain ⟨y, hy⟩ := zag_ce (k := 1) (by omega) f
    have := h y
    omega
  omega

example := zakaj (m := 2) (n := 3) (fun x => ⟨x, by omega⟩) (by decide)

/-- Premisli: n predmetov v n predalih ne zagotovi para; vsak gre lahko v svoj predal.
trditev: MAT-TEK-OS/dirichletovo-nacelo#enako-mnogo
besedilo: »Vsak predmet lahko gre v svoj predal, in nobeden ni podvojen. Načelo zahteva vsaj en predmet *več*, kot je predalov.« -/
theorem enako_mnogo (n : ℕ) : (∃ f : Fin n → Fin n, Function.Injective f ∧ Function.Surjective f) ∧ ¬ Zag n n 2 ∧
    ∀ m : ℕ, Zag m n 2 ↔ n + 1 ≤ m :=
  ⟨⟨id, Function.injective_id, Function.surjective_id⟩, by rw [zag_iff]; omega, fun m => by rw [zag_iff]; omega⟩

/-- Splošna oblika: več kot k · n predmetov da vsaj k + 1 v nekem predalu.
trditev: MAT-TEK-OS/dirichletovo-nacelo#splosno
besedilo: »če je predmetov več kot $k \cdot n$, je v nekem predalu vsaj $k + 1$ predmetov.« -/
theorem splosno (m n k : ℕ) (h : k * n < m) : Zag m n (k + 1) := zag_ce h

example := splosno 9 4 2 (by norm_num)

/-- Zaokroževanje navzgor: za n > 0 je zagotovljenih r predmetov natanko tedaj, ko je r ≤ ⌈m/n⌉; 9 : 4 = 2,25, navzgor 3.
trditev: MAT-TEK-OS/dirichletovo-nacelo#navzgor
besedilo: »število predmetov deliš s številom predalov in rezultat **zaokrožiš navzgor**. Pri $9$ kamenčkih in $4$ lončkih je $9 : 4 = 2{,}25$, navzgor zaokroženo $3$.« -/
theorem navzgor (m n : ℕ) (hn : 0 < n) : (∀ r : ℕ, Zag m n r ↔ r ≤ ⌈(m : ℚ) / n⌉₊) ∧ (9 : ℚ) / 4 = 2.25 ∧
    ⌈(9 : ℚ) / 4⌉₊ = 3 := by
  refine ⟨fun r => ?_, by norm_num, by rw [Nat.ceil_eq_iff (by norm_num)]; norm_num⟩
  have hn' : (0 : ℚ) < n := by exact_mod_cast hn
  rcases r with _ | k
  · exact ⟨fun _ => Nat.zero_le _, fun _ f => ⟨⟨0, hn⟩, Nat.zero_le _⟩⟩
  · rw [zag_iff, Nat.succ_le_iff, Nat.lt_ceil, lt_div_iff₀ hn']
    exact_mod_cast Iff.rfl

example := navzgor 9 4 (by norm_num)

/-- Povprečje 9 : 4 = 2,25 ni celo; pri vsaki razporeditvi neki lonček preseže povprečje in ima vsaj 3.
trditev: MAT-TEK-OS/dirichletovo-nacelo#povprecje
besedilo: »Ker so kamenčki celi, mora vsaj en lonček preseči povprečje, torej imeti vsaj $3$.« -/
theorem povprecje : (∀ c : ℕ, (2.25 : ℚ) < c ↔ 3 ≤ c) ∧
    ∀ f : Fin 9 → Fin 4, ∃ y, (2.25 : ℚ) < (Finset.univ.filter fun x => f x = y).card := by
  have key : ∀ c : ℕ, (2.25 : ℚ) < c ↔ 3 ≤ c := by
    intro c
    constructor
    · intro h
      by_contra hc
      have : (c : ℚ) ≤ 2 := by exact_mod_cast (by omega : c ≤ 2)
      linarith
    · intro h
      have : (3 : ℚ) ≤ c := by exact_mod_cast h
      linarith
  exact ⟨key, fun f => (kamencki.2 f).imp fun y hy => (key _).2 hy⟩

/-- Simulacija: pri 4 predalih je pri 9 in 12 predmetih največje zagotovljeno število 3, pri 13 pa 4.
trditev: MAT-TEK-OS/dirichletovo-nacelo#simulacija
besedilo: »zagotovljeno število v enem predalu skoči s $3$ na $4$.« -/
theorem simulacija : IsGreatest {r | Zag 9 4 r} 3 ∧ IsGreatest {r | Zag 12 4 r} 3 ∧ IsGreatest {r | Zag 13 4 r} 4 :=
  ⟨zag_najvec (by norm_num) (by norm_num), zag_najvec (by norm_num) (by norm_num),
    zag_najvec (by norm_num) (by norm_num)⟩

/-! ## Primer 1 -/

/-- Štiri vrste vremena. -/
inductive Vreme
  | soncno | oblacno | dezevno | snezno
  deriving DecidableEq

instance : Fintype Vreme := ⟨{.soncno, .oblacno, .dezevno, .snezno}, fun v => by cases v <;> decide⟩

/-- Primer 1, korak 1: vrste vremena so 4 predali; pri vsakem zapisu 30 dni je neka vrsta zapisana vsaj 8-krat.
trditev: MAT-TEK-OS/dirichletovo-nacelo#p1-predali
besedilo: »Predali so vrste vremena, $n = 4$; predmeti so dnevi.« -/
theorem p1_predali : Fintype.card Vreme = 4 ∧
    ∀ dan : Fin 30 → Vreme, ∃ v, 8 ≤ (Finset.univ.filter fun d => dan d = v).card :=
  ⟨rfl, fun dan => Fintype.exists_lt_card_fiber_of_mul_lt_card dan (by decide)⟩

/-- Primer 1, korak 2.
trditev: MAT-TEK-OS/dirichletovo-nacelo#p1-osem
besedilo: »Poiščemo največji $k$, pri katerem je $k \cdot n$ še manj kot $30$: $4 \cdot 7 = 28$, kar je manj kot $30$. Zato je v nekem predalu vsaj $8$ dni.« -/
theorem p1_osem : IsGreatest {k : ℕ | k * 4 < 30} 7 ∧ 4 * 7 = 28 ∧ 28 < 30 ∧ Zag 30 4 8 :=
  ⟨⟨by norm_num, fun k hk => by have hk' : k * 4 < 30 := hk; omega⟩, by norm_num, by norm_num, zag_ce (by norm_num)⟩

/-- Primer 1, korak 3.
trditev: MAT-TEK-OS/dirichletovo-nacelo#p1-ne-vec
besedilo: »Razporeditev $8 + 8 + 7 + 7 = 30$ pokaže, da več kot $8$ ni zagotovljeno.« -/
theorem p1_ne_vec : 8 + 8 + 7 + 7 = 30 ∧
    (∃ f : Fin 30 → Fin 4, (List.finRange 4).map (fun y => (Finset.univ.filter fun x => f x = y).card) = [8, 8, 7, 7]) ∧
    ¬ Zag 30 4 9 :=
  ⟨by norm_num, ⟨fun x => ⟨x % 4, Nat.mod_lt _ (by norm_num)⟩, by decide⟩, by rw [zag_iff]; norm_num⟩

/-- Primer 1, odgovor.
trditev: MAT-TEK-OS/dirichletovo-nacelo#p1-odgovor
besedilo: »Odgovor: gotovo je bilo vsaj $8$ dni z enakim vremenom.« -/
theorem p1_odgovor : IsGreatest {r | Zag 30 4 r} 8 := zag_najvec (by norm_num) (by norm_num)

/-! ## Primer 2 -/

/-- Primer 2, korak 1: po 2 od vsake vrste je 6 plodov brez treh enakih.
trditev: MAT-TEK-OS/dirichletovo-nacelo#p2-smolar
besedilo: »Smolar vzame po $2$ od vsake vrste in še nima treh enakih: $3 \cdot 2 = 6$.« -/
theorem p2_smolar : 3 * 2 = 6 ∧ 2 + 2 + 2 = 6 ∧ ¬ (3 ≤ 2) ∧ ∀ k z o : ℕ, (k ≤ 2 ∧ z ≤ 2 ∧ o ≤ 2) → k + z + o ≤ 6 :=
  ⟨by norm_num, by norm_num, by norm_num, fun k z o h => by omega⟩

example := p2_smolar.2.2.2 2 2 2 (by norm_num)

/-- Primer 2, korak 2: 7 plodov vedno vsebuje tri enake.
trditev: MAT-TEK-OS/dirichletovo-nacelo#p2-sedem
besedilo: »Naslednji plod pade v predal, kjer sta že dva: $6 + 1 = 7$.« -/
theorem p2_sedem : 6 + 1 = 7 ∧ (∀ k z o : ℕ, k + z + o = 7 → 3 ≤ k ∨ 3 ≤ z ∨ 3 ≤ o) ∧
    ((3, 2, 2) = (2 + 1, 2, 2) ∧ (2, 3, 2) = (2, 2 + 1, 2) ∧ (2, 2, 3) = (2, 2, 2 + 1)) :=
  ⟨by norm_num, fun k z o h => by omega, by norm_num⟩

example := p2_sedem.2.1 3 2 2 (by norm_num)

/-- Primer 2, korak 3: največ plodov brez treh želodov je 17 (vsi kostanji, vsi orehi in 2 želoda).
trditev: MAT-TEK-OS/dirichletovo-nacelo#p2-brez-zeloda
besedilo: »Smolar najprej pobere vse, kar ni želod, in še $2$ želoda: $10 + 5 + 2 = 17$.« -/
theorem p2_brez_zeloda : 10 + 5 + 2 = 17 ∧
    IsGreatest {n : ℕ | ∃ k z o : ℕ, k ≤ 10 ∧ z ≤ 8 ∧ o ≤ 5 ∧ k + z + o = n ∧ ¬ 3 ≤ z} 17 := by
  refine ⟨by norm_num, ⟨10, 2, 5, by norm_num⟩, ?_⟩
  rintro n ⟨k, z, o, h⟩
  omega

/-- Primer 2, korak 4: med 18 plodovi so gotovo vsaj 3 želodi.
trditev: MAT-TEK-OS/dirichletovo-nacelo#p2-osemnajst
besedilo: »Naslednji plod je gotovo želod: $17 + 1 = 18$.« -/
theorem p2_osemnajst : 17 + 1 = 18 ∧ 10 + 8 + 5 - 17 = 8 - 2 ∧
    ∀ k z o : ℕ, (k ≤ 10 ∧ z ≤ 8 ∧ o ≤ 5 ∧ k + z + o = 18) → 3 ≤ z :=
  ⟨by norm_num, by norm_num, fun k z o h => by omega⟩

example := p2_osemnajst.2.2 10 3 5 (by norm_num)

/-- Primer 2, odgovor: najmanjši števili plodov, ki zagotovita cilj, sta 7 in 18.
trditev: MAT-TEK-OS/dirichletovo-nacelo#p2-odgovor
besedilo: »Odgovor: za $3$ enake plodove potrebuješ $7$ plodov, za $3$ želode pa kar $18$.« -/
theorem p2_odgovor :
    IsLeast {n : ℕ | n ≤ 23 ∧ ∀ k z o : ℕ, (k ≤ 10 ∧ z ≤ 8 ∧ o ≤ 5 ∧ k + z + o = n) → 3 ≤ k ∨ 3 ≤ z ∨ 3 ≤ o} 7 ∧
    IsLeast {n : ℕ | n ≤ 23 ∧ ∀ k z o : ℕ, (k ≤ 10 ∧ z ≤ 8 ∧ o ≤ 5 ∧ k + z + o = n) → 3 ≤ z} 18 := by
  refine ⟨⟨⟨by norm_num, fun k z o h => by omega⟩, ?_⟩, ⟨⟨by norm_num, fun k z o h => by omega⟩, ?_⟩⟩
  · rintro n ⟨_, h⟩
    by_contra hc
    have := h (min n 2) (min (n - 2) 2) (n - 4) (by omega)
    omega
  · rintro n ⟨_, h⟩
    by_contra hc
    have := h (min n 10) (n - 15) (min (n - 10) 5) (by omega)
    omega

/-! ## Primer 3 -/

/-- Primer 3, predali: pari {a, 21 − a}, vsota vsakega je 21.
trditev: MAT-TEK-OS/dirichletovo-nacelo#p3-pari
besedilo: »Predali so pari $\{1, 20\}, \{2, 19\}, \dots, \{10, 11\}$; vsak par ima vsoto $21$.« -/
theorem p3_pari : (Finset.Icc 1 20).image (fun a => ({a, 21 - a} : Finset ℕ)) =
      {{1, 20}, {2, 19}, {3, 18}, {4, 17}, {5, 16}, {6, 15}, {7, 14}, {8, 13}, {9, 12}, {10, 11}} ∧
    ∀ a ∈ Finset.Icc 1 20, a ≠ 21 - a ∧ a + (21 - a) = 21 := by
  refine ⟨by decide, fun a ha => ?_⟩
  rw [Finset.mem_Icc] at ha
  omega

example := p3_pari.2 5 (by decide)

/-- Primer 3, korak 1: vsako število od 1 do 20 ima natanko enega partnerja 21 − a, prav tako med 1 in 20.
trditev: MAT-TEK-OS/dirichletovo-nacelo#p3-partner
besedilo: »Vsako število $a$ ima natanko enega »partnerja« $21 - a$.« -/
theorem p3_partner (a : ℕ) (ha : a ∈ Finset.Icc 1 20) : 21 - a ∈ Finset.Icc 1 20 ∧ ∀ b : ℕ, a + b = 21 ↔ b = 21 - a := by
  rw [Finset.mem_Icc] at ha ⊢
  exact ⟨by omega, fun b => by omega⟩

example := p3_partner 5 (by decide)

/-- Primer 3, korak 2.
trditev: MAT-TEK-OS/dirichletovo-nacelo#p3-deset-parov
besedilo: »Parov je $20 : 2 = 10$. To je $10$ predalov.« -/
theorem p3_deset_parov : ((Finset.Icc 1 20).image (fun a => ({a, 21 - a} : Finset ℕ))).card = 10 ∧ 20 / 2 = 10 := by
  decide

/-- Primer 3, korak 3: med 11 izbranimi števili sta dve z vsoto 21.
trditev: MAT-TEK-OS/dirichletovo-nacelo#p3-enajst
besedilo: »Če izberemo $11$ števil, sta po načelu dve v istem paru, njuna vsota je $21$.« -/
theorem p3_enajst (S : Finset ℕ) (hS : S ⊆ Finset.Icc 1 20) (hc : S.card = 11) :
    ∃ a ∈ S, ∃ b ∈ S, a ≠ b ∧ a + b = 21 := by
  have hm : ∀ a ∈ S, min a (21 - a) ∈ Finset.Icc 1 10 := by
    intro a ha
    have := Finset.mem_Icc.1 (hS ha)
    rw [Finset.mem_Icc]
    omega
  obtain ⟨a, ha, b, hb, hab, h⟩ :=
    Finset.exists_ne_map_eq_of_card_lt_of_maps_to (s := S) (t := Finset.Icc 1 10) (by rw [hc]; decide) hm
  have h1 := Finset.mem_Icc.1 (hS ha)
  have h2 := Finset.mem_Icc.1 (hS hb)
  exact ⟨a, ha, b, hb, hab, by omega⟩

example := p3_enajst (Finset.Icc 1 11) (by decide) (by decide)

/-- Primer 3, korak 4: med 1, …, 10 je največja vsota dveh različnih 19, zato para ni.
trditev: MAT-TEK-OS/dirichletovo-nacelo#p3-deset
besedilo: »Ne: izberemo $1, 2, \dots, 10$. Največja vsota dveh je $9 + 10 = 19$, kar je manj kot $21$.« -/
theorem p3_deset : (Finset.Icc 1 10).card = 10 ∧ 9 + 10 = 19 ∧ 19 < 21 ∧
    IsGreatest {s : ℕ | ∃ a ∈ Finset.Icc 1 10, ∃ b ∈ Finset.Icc 1 10, a ≠ b ∧ a + b = s} 19 := by
  refine ⟨by decide, by norm_num, by norm_num, ⟨9, by decide, 10, by decide, by norm_num⟩, ?_⟩
  rintro s ⟨a, ha, b, hb, hab, rfl⟩
  rw [Finset.mem_Icc] at ha hb
  omega

/-- Primer 3, odgovor: najmanjše število izbranih, ki zagotovi par, je 11.
trditev: MAT-TEK-OS/dirichletovo-nacelo#p3-odgovor
besedilo: »Odgovor: izbrati moramo vsaj $11$ števil; z $10$ števili par še ni zagotovljen.« -/
theorem p3_odgovor : IsLeast {m : ℕ | m ≤ 20 ∧ ∀ S : Finset ℕ, (S ⊆ Finset.Icc 1 20 ∧ S.card = m) →
    ∃ a ∈ S, ∃ b ∈ S, a ≠ b ∧ a + b = 21} 11 := by
  refine ⟨⟨by norm_num, fun S h => p3_enajst S h.1 h.2⟩, ?_⟩
  rintro m ⟨hm, h⟩
  by_contra hc
  obtain ⟨a, ha, b, hb, _, hab⟩ := h (Finset.Icc 1 m) ⟨Finset.Icc_subset_Icc_right hm, by simp⟩
  rw [Finset.mem_Icc] at ha hb
  omega

/-! ## Primer 4 -/

/-- Primer 4: vsota celih števil iste parnosti je soda (in samo takrat).
trditev: MAT-TEK-OS/dirichletovo-nacelo#p4-parnost
besedilo: »Predali: soda števila in liha števila. Vsota dveh števil iste parnosti je soda.« -/
theorem p4_parnost (a b : ℤ) : (Even a ∨ Odd a) ∧ (Even (a + b) ↔ (Even a ↔ Even b)) :=
  ⟨Int.even_or_odd a, Int.even_add⟩

/-- Primer 4, dokaz: med tremi celimi števili sta dve (na različnih mestih) s sodo vsoto.
trditev: MAT-TEK-OS/dirichletovo-nacelo#p4-dokaz
besedilo: »Po načelu sta dve meritvi v istem predalu, torej iste parnosti. Sodo $+$ sodo je sodo, liho $+$ liho je tudi sodo. Zato je njuna vsota soda.« -/
theorem p4_dokaz : (∀ t : Fin 3 → ℤ, ∃ i j, i ≠ j ∧ (Even (t i) ↔ Even (t j)) ∧ Even (t i + t j)) ∧
    (∀ a b : ℤ, Even a ∧ Even b → Even (a + b)) ∧ ∀ a b : ℤ, Odd a ∧ Odd b → Even (a + b) := by
  refine ⟨fun t => ?_, fun a b h => h.1.add h.2, fun a b h => h.1.add_odd h.2⟩
  obtain ⟨i, j, hij, h⟩ := Fintype.exists_ne_map_eq_of_card_lt (fun i => decide (Even (t i))) (by decide)
  have h' : Even (t i) ↔ Even (t j) := by simpa using h
  exact ⟨i, j, hij, h', Int.even_add.2 h'⟩

example := p4_dokaz.2.1 2 4 (by decide)

example := p4_dokaz.2.2 3 5 (by decide)

/-! ## Pogoste napake -/

/-- 13 ptic na 12 drevesih: vsaj eno drevo z dvema, druga so lahko prazna.
trditev: MAT-TEK-OS/dirichletovo-nacelo#ptice-13
besedilo: »Načelo pove le, da je *vsaj eno* drevo z dvema; druga so lahko prazna.« -/
theorem ptice_13 : Zag 13 12 2 ∧
    ∃ f : Fin 13 → Fin 12, ∀ y, y ≠ 0 → (Finset.univ.filter fun x => f x = y).card = 0 :=
  ⟨zag_ce (by norm_num), fun _ => 0, fun y hy => by simp [hy.symm]⟩

/-- n predmetov v n predalih: par ni zagotovljen.
trditev: MAT-TEK-OS/dirichletovo-nacelo#n-v-n
besedilo: »Pri $n$ predmetih v $n$ predalih ni nič zagotovljeno.« -/
theorem n_v_n (n : ℕ) : ¬ Zag n n 2 := (enako_mnogo n).2.1

/-- Zaokroževanje navzdol je napačno: 30 : 4 = 7,5, po 7 na vrsto je le 28 dni, prav je 8.
trditev: MAT-TEK-OS/dirichletovo-nacelo#navzdol
besedilo: »Pri $30$ dneh in $4$ vrstah vremena je $30 : 4 = 7{,}5$. Odgovor ni $7$, ker bi bilo potem skupaj največ $28$ dni. Zaokrožiš navzgor: $8$.« -/
theorem navzdol : (30 : ℚ) / 4 = 7.5 ∧ 4 * 7 = 28 ∧ 28 < 30 ∧ ⌈(30 : ℚ) / 4⌉₊ = 8 ∧ IsGreatest {r | Zag 30 4 r} 8 :=
  ⟨by norm_num, by norm_num, by norm_num, by rw [Nat.ceil_eq_iff (by norm_num)]; norm_num, p1_odgovor⟩

/-- Pri želodih 3 ali 7 plodov ne zadošča: med njimi (tudi med 15) je lahko 0 želodov.
trditev: MAT-TEK-OS/dirichletovo-nacelo#samo-zelodi
besedilo: »Kdor za »gotovo $3$ želode« odgovori $3$ ali $7$, pozabi, da lahko smolar najprej pobere vse kostanje in orehe.« -/
theorem samo_zelodi : (∃ k o : ℕ, k ≤ 10 ∧ o ≤ 5 ∧ k + 0 + o = 3) ∧ (∃ k o : ℕ, k ≤ 10 ∧ o ≤ 5 ∧ k + 0 + o = 7) ∧
    10 + 0 + 5 = 15 := ⟨⟨3, 0, by norm_num⟩, ⟨7, 0, by norm_num⟩, by norm_num⟩

/-- Če je predalov vsaj toliko kot predmetov, niti par ni zagotovljen.
trditev: MAT-TEK-OS/dirichletovo-nacelo#prevec-predalov
besedilo: »Če je predalov toliko kot predmetov ali več, načelo ne pove ničesar.« -/
theorem prevec_predalov (m n : ℕ) (h : m ≤ n) : ¬ Zag m n 2 := by rw [zag_iff]; omega

example := prevec_predalov 5 5 (by norm_num)

/-! ## Povzetek -/

/-- Povzetek: osnovno načelo.
trditev: MAT-TEK-OS/dirichletovo-nacelo#povzetek-nacelo
besedilo: »Dirichletovo (predalčno) načelo: $n + 1$ predmetov v $n$ predalih, v nekem predalu sta vsaj $2$.« -/
theorem povzetek_nacelo (n : ℕ) : Zag (n + 1) n 2 := nacelo n

/-- Povzetek: splošno načelo in zaokroževanje navzgor.
trditev: MAT-TEK-OS/dirichletovo-nacelo#povzetek-splosno
besedilo: »Splošno: več kot $k \cdot n$ predmetov v $n$ predalih, v nekem predalu jih je vsaj $k + 1$ (število predmetov : število predalov, zaokroženo navzgor).« -/
theorem povzetek_splosno (m n : ℕ) (hn : 0 < n) : (∀ k : ℕ, Zag m n (k + 1) ↔ k * n < m) ∧
    ∀ r : ℕ, Zag m n r ↔ r ≤ ⌈(m : ℚ) / n⌉₊ := ⟨fun _ => zag_iff, (navzgor m n hn).1⟩

example := povzetek_splosno 9 4 (by norm_num)

/-- Povzetek: dokaz splošnega načela.
trditev: MAT-TEK-OS/dirichletovo-nacelo#povzetek-dokaz
besedilo: »Dokaz s protislovjem: če bi jih bilo v vsakem predalu največ $k$, bi jih bilo skupaj največ $k \cdot n$.« -/
theorem povzetek_dokaz {m n : ℕ} (k : ℕ) (f : Fin m → Fin n)
    (h : ∀ y, (Finset.univ.filter fun x => f x = y).card ≤ k) : m ≤ k * n := by
  by_contra hc
  obtain ⟨y, hy⟩ := zag_ce (Nat.lt_of_not_le hc) f
  have := h y
  omega

example := povzetek_dokaz (m := 2) (n := 3) 1 (fun x => ⟨x, by omega⟩) (by decide)

/-! ## Drugače -/

/-- Sedem ptic na treh vejah: pri 6 pticah po dve na veji, sedma da tri; 3 + 2 + 2 = 7, več kot 3 ni zagotovljeno.
trditev: MAT-TEK-OS/dirichletovo-nacelo#sedem-ptic
besedilo: »Slika kaže tudi, da več kot tri ptice niso zagotovljene, ker razporeditev $3 + 2 + 2 = 7$ obstaja.« -/
theorem sedem_ptic : ¬ Zag 6 3 3 ∧ Zag 7 3 3 ∧ 3 + 2 + 2 = 7 ∧ ¬ Zag 7 3 4 ∧
    ∃ f : Fin 7 → Fin 3, (List.finRange 3).map (fun y => (Finset.univ.filter fun x => f x = y).card) = [3, 2, 2] :=
  ⟨by rw [zag_iff]; norm_num, zag_ce (by norm_num), by norm_num, by rw [zag_iff]; norm_num,
    fun x => ⟨x % 3, Nat.mod_lt _ (by norm_num)⟩, by decide⟩

/-- Pet krtin na kvadratu 2 × 2: dve sta v istem kvadratku [a, a + 1] × [b, b + 1] (a, b ∈ {0, 1}) in zato oddaljeni največ
√2, toliko kot diagonala kvadratka 1 × 1; √2 ≈ 1,41 (napaka pod 0,005).
trditev: MAT-TEK-OS/dirichletovo-nacelo#krtine
besedilo: »Pet krtin v štirih predalih: dve sta v istem kvadratku, zato sta oddaljeni največ za diagonalo kvadratka, to je približno $1{,}41\,\text{m}$.« -/
theorem krtine (p : Fin 5 → ℝ × ℝ) (hp : ∀ i, 0 ≤ (p i).1 ∧ (p i).1 ≤ 2 ∧ 0 ≤ (p i).2 ∧ (p i).2 ≤ 2) :
    (∃ i j, i ≠ j ∧ (∃ a ∈ ({0, 1} : Set ℝ), ∃ b ∈ ({0, 1} : Set ℝ), ∀ l ∈ ({i, j} : Set (Fin 5)),
        a ≤ (p l).1 ∧ (p l).1 ≤ a + 1 ∧ b ≤ (p l).2 ∧ (p l).2 ≤ b + 1) ∧
      √(((p i).1 - (p j).1) ^ 2 + ((p i).2 - (p j).2) ^ 2) ≤ √2) ∧
      √((1 - 0 : ℝ) ^ 2 + (1 - 0) ^ 2) = √2 ∧ |√2 - 1.41| < 0.005 := by
  refine ⟨?_, by norm_num, ?_⟩
  · classical
    obtain ⟨i, j, hij, h⟩ := Fintype.exists_ne_map_eq_of_card_lt
      (fun i => (decide ((p i).1 ≤ 1), decide ((p i).2 ≤ 1))) (by decide)
    simp only [Prod.mk.injEq, decide_eq_decide] at h
    have key : ∀ x y : ℝ, 0 ≤ x → x ≤ 2 → 0 ≤ y → y ≤ 2 → (x ≤ 1 ↔ y ≤ 1) →
        ∃ a ∈ ({0, 1} : Set ℝ), a ≤ x ∧ x ≤ a + 1 ∧ a ≤ y ∧ y ≤ a + 1 := by
      intro x y hx hx' hy hy' hxy
      by_cases h1 : x ≤ 1
      · exact ⟨0, by simp, hx, by linarith, hy, by linarith [hxy.1 h1]⟩
      · have h2 : ¬ y ≤ 1 := fun h2 => h1 (hxy.2 h2)
        push Not at h1 h2
        exact ⟨1, by simp, h1.le, by linarith, h2.le, by linarith⟩
    obtain ⟨a, ha, a1, a2, a3, a4⟩ := key _ _ (hp i).1 (hp i).2.1 (hp j).1 (hp j).2.1 h.1
    obtain ⟨b, hb, b1, b2, b3, b4⟩ := key _ _ (hp i).2.2.1 (hp i).2.2.2 (hp j).2.2.1 (hp j).2.2.2 h.2
    refine ⟨i, j, hij, ⟨a, ha, b, hb, ?_⟩, Real.sqrt_le_sqrt ?_⟩
    · rintro l (rfl | rfl)
      · exact ⟨a1, a2, b1, b2⟩
      · exact ⟨a3, a4, b3, b4⟩
    · have e1 : ((p i).1 - (p j).1) ^ 2 ≤ 1 := by nlinarith
      have e2 : ((p i).2 - (p j).2) ^ 2 ≤ 1 := by nlinarith
      linarith
  · have h1 : (1.41 : ℝ) < √2 := Real.lt_sqrt_of_sq_lt (by norm_num)
    have h2 : √2 < (1.415 : ℝ) := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
    rw [abs_lt]; constructor <;> linarith

example := krtine (![(0, 0), (2, 0), (0, 2), (2, 2), (1, 1)]) (by intro i; fin_cases i <;> norm_num)

/-- Meseci rojstva: 13 sošolcev da par, 12 ne.
trditev: MAT-TEK-OS/dirichletovo-nacelo#meseci
besedilo: »Med $13$ sošolci sta gotovo dva, rojena v istem mesecu. Med $12$ ne nujno, saj je lahko vsak rojen v drugem mesecu.« -/
theorem meseci : Zag 13 12 2 ∧ ¬ Zag 12 12 2 ∧ ∃ f : Fin 12 → Fin 12, Function.Injective f :=
  ⟨nacelo 12, n_v_n 12, id, Function.injective_id⟩

/-- Nogavice: tri nogavice dveh barv dajo par.
trditev: MAT-TEK-OS/dirichletovo-nacelo#nogavice
besedilo: »Tri vzete nogavice gotovo dajo par enake barve, ker sta barvi samo dve.« -/
theorem nogavice : Zag 3 2 2 := nacelo 2

/-- Garderoba: 25 učencev, 24 obešalnikov.
trditev: MAT-TEK-OS/dirichletovo-nacelo#garderoba
besedilo: »Če je $25$ učencev in $24$ obešalnikov, nekdo deli obešalnik.« -/
theorem garderoba : Zag 25 24 2 := nacelo 24

/-! ## Preveri se -/

/-- Kviz 1: pri 7 pticah drevesa z največ dvema niso mogoča (2 + 2 + 2 = 6).
trditev: MAT-TEK-OS/dirichletovo-nacelo#kviz-sest-ptic
besedilo: »Tu je samo $6$ ptic. S $7$ pticami vsa drevesa z največ dvema niso mogoča, to je ravno načelo.« -/
theorem kviz_sest_ptic : 2 + 2 + 2 = 6 ∧
    ¬ ∃ f : Fin 7 → Fin 3, ∀ y, (Finset.univ.filter fun x => f x = y).card ≤ 2 := by
  refine ⟨by norm_num, fun ⟨f, hf⟩ => ?_⟩
  have := povzetek_dokaz 2 f hf
  omega

/-- Kviz 1: največje zagotovljeno število ptic je 3.
trditev: MAT-TEK-OS/dirichletovo-nacelo#kviz-tri-ptice
besedilo: »Razporeditev $3 + 2 + 2 = 7$ ima največ $3$ ptice na drevesu, zato več kot $3$ ni zagotovljeno. Načelo pa zagotavlja vsaj $3$, ker bi pri največ $2$ na drevo bilo skupaj največ $6$ ptic.« -/
theorem kviz_tri_ptice : 3 + 2 + 2 = 7 ∧ ¬ Zag 7 3 4 ∧ Zag 7 3 3 ∧ IsGreatest {r | Zag 7 3 r} 3 ∧
    ∀ m : ℕ, (∃ f : Fin m → Fin 3, ∀ y, (Finset.univ.filter fun x => f x = y).card ≤ 2) → m ≤ 6 :=
  ⟨by norm_num, sedem_ptic.2.2.2.1, sedem_ptic.2.1, zag_najvec (by norm_num) (by norm_num),
    fun _ ⟨f, hf⟩ => povzetek_dokaz 2 f hf⟩

example := kviz_tri_ptice.2.2.2.2 6 ⟨fun x => ⟨x % 3, Nat.mod_lt _ (by norm_num)⟩, by decide⟩

/-- Kviz 2: 200 001 predalov, milijon dreves: vsaj 5 dreves z enakim številom listov, več ni zagotovljeno.
trditev: MAT-TEK-OS/dirichletovo-nacelo#kviz-drevesa
besedilo: »manj kot milijon, je v nekem predalu vsaj $5$ dreves.« -/
theorem kviz_drevesa : (Finset.Icc 0 200000).card = 200001 ∧ 200001 * 4 = 800004 ∧ 800004 < 1000000 ∧
    Zag 1000000 200001 5 ∧ IsGreatest {r | Zag 1000000 200001 r} 5 :=
  ⟨by rw [Nat.card_Icc], by norm_num, by norm_num, zag_ce (by norm_num), zag_najvec (by norm_num) (by norm_num)⟩

/-- Kviz 3: 12 sošolcev ne zagotovi para, 13 ga.
trditev: MAT-TEK-OS/dirichletovo-nacelo#kviz-sosolci
besedilo: »Predmetov je toliko kot predalov, zato gre lahko vsak v svoj predal. Šele $13$. sošolec zagotovi par.« -/
theorem kviz_sosolci : (∃ f : Fin 12 → Fin 12, Function.Injective f) ∧ IsLeast {m | Zag m 12 2} 13 := by
  refine ⟨⟨id, Function.injective_id⟩, nacelo 12, fun m hm => ?_⟩
  have : 1 * 12 < m := zag_iff.1 hm
  omega

/-- Kviz 4: pri 12 dneh cilj še ni zagotovljen.
trditev: MAT-TEK-OS/dirichletovo-nacelo#kviz-dvanajst-dni
besedilo: »To je najslabši primer ($4$ dnevi vsake vrste), ki cilja še ne doseže. Prišteti moraš $1$.« -/
theorem kviz_dvanajst_dni : (∃ f : Fin 12 → Fin 3, ∀ y, (Finset.univ.filter fun x => f x = y).card = 4) ∧
    ¬ Zag 12 3 5 ∧ Zag (12 + 1) 3 5 :=
  ⟨⟨fun x => ⟨x % 3, Nat.mod_lt _ (by norm_num)⟩, by decide⟩, by rw [zag_iff]; norm_num, zag_ce (by norm_num)⟩

/-- Kviz 4: najmanjše število dni je 13.
trditev: MAT-TEK-OS/dirichletovo-nacelo#kviz-trinajst-dni
besedilo: »Najslabši primer: po $4$ dni vsake vrste, to je $3 \cdot 4 = 12$ dni brez petih enakih. Trinajsti dan zagotovi pet enakih.« -/
theorem kviz_trinajst_dni : 3 * 4 = 12 ∧ ¬ Zag 12 3 5 ∧ IsLeast {m | Zag m 3 5} 13 := by
  refine ⟨by norm_num, kviz_dvanajst_dni.2.1, zag_ce (by norm_num), fun m hm => ?_⟩
  have : 4 * 3 < m := zag_iff.1 hm
  omega

/-- Trikotnik z oglišči A, B, C (z robom): točke u · A + v · B + w · C z u, v, w ≥ 0 in u + v + w = 1. -/
def trikotnik (A B C : ℝ × ℝ) : Set (ℝ × ℝ) :=
  {P | ∃ u v w : ℝ, 0 ≤ u ∧ 0 ≤ v ∧ 0 ≤ w ∧ u + v + w = 1 ∧
    P = (u * A.1 + v * B.1 + w * C.1, u * A.2 + v * B.2 + w * C.2)}

/-- Štirje mali trikotniki, ki jih v trikotniku (0, 0), (2, 0), (1, √3) dobimo z razpolovišči stranic (1, 0), (3/2, √3/2),
(1/2, √3/2). -/
noncomputable def mali : Fin 4 → Set (ℝ × ℝ) :=
  ![trikotnik (0, 0) (1, 0) (1 / 2, √3 / 2), trikotnik (1, 0) (2, 0) (3 / 2, √3 / 2),
    trikotnik (1 / 2, √3 / 2) (3 / 2, √3 / 2) (1, √3), trikotnik (1, 0) (3 / 2, √3 / 2) (1 / 2, √3 / 2)]

/-- Kviz 5: med petimi točkami v enakostraničnem trikotniku s stranico 2 sta dve v istem malem trikotniku in zato oddaljeni
največ 1.
trditev: MAT-TEK-OS/dirichletovo-nacelo#kviz-trikotnik
besedilo: »Pet točk v $4$ predalih: dve sta v istem malem trikotniku, zato sta oddaljeni največ $1\,\text{cm}$.« -/
theorem kviz_trikotnik (p : Fin 5 → ℝ × ℝ)
    (hp : ∀ i, 0 ≤ (p i).2 ∧ (p i).2 ≤ √3 * (p i).1 ∧ (p i).2 ≤ √3 * (2 - (p i).1)) :
    ∃ i j, i ≠ j ∧ (∃ k, p i ∈ mali k ∧ p j ∈ mali k) ∧
      √(((p i).1 - (p j).1) ^ 2 + ((p i).2 - (p j).2) ^ 2) ≤ 1 := by
  have h3 : 0 < √3 := by positivity
  have h33 : √3 * √3 = 3 := Real.mul_self_sqrt (by norm_num)
  -- težiščne koordinate: c = y/√3, b = (x − c)/2, a = 1 − b − c
  let c : Fin 5 → ℝ := fun i => (p i).2 / √3
  let b : Fin 5 → ℝ := fun i => ((p i).1 - c i) / 2
  let a : Fin 5 → ℝ := fun i => 1 - b i - c i
  have hy (i) : (p i).2 = √3 * c i := by simp only [c]; field_simp
  have hx (i) : (p i).1 = 2 * b i + c i := by simp only [b]; ring
  have hc (i) : 0 ≤ c i := div_nonneg (hp i).1 h3.le
  have hb (i) : 0 ≤ b i := by
    have h := (hp i).2.1
    rw [hy i] at h
    have := le_of_mul_le_mul_left h h3
    simp only [b]; linarith
  have ha (i) : 0 ≤ a i := by
    have h := (hp i).2.2
    rw [hy i] at h
    have := le_of_mul_le_mul_left h h3
    rw [hx i] at this
    simp only [a]; linarith
  have hs (i) : a i + b i + c i = 1 := by simp only [a]; ring
  clear_value a b c
  -- mali trikotnik točke: pri a ≥ 1/2, b ≥ 1/2 ali c ≥ 1/2 tisti ob oglišču, sicer srednji
  have hm (i) : p i ∈ mali
      (if 1 / 2 ≤ a i then 0 else if 1 / 2 ≤ b i then 1 else if 1 / 2 ≤ c i then 2 else 3) := by
    have h1 := ha i; have h2 := hb i; have h4 := hc i; have h5 := hs i
    have hpi : p i = (2 * b i + c i, √3 * c i) := Prod.ext (hx i) (hy i)
    have h6 : a i = 1 - b i - c i := by linarith
    split_ifs with e1 e2 e3
    · refine ⟨2 * a i - 1, 2 * b i, 2 * c i, by linarith, by linarith, by linarith, by linarith, ?_⟩
      rw [hpi]; ext <;> dsimp only <;> ring
    · refine ⟨2 * a i, 2 * b i - 1, 2 * c i, by linarith, by linarith, by linarith, by linarith, ?_⟩
      rw [hpi, h6]; ext <;> dsimp only <;> ring
    · refine ⟨2 * a i, 2 * b i, 2 * c i - 1, by linarith, by linarith, by linarith, by linarith, ?_⟩
      rw [hpi, h6]; ext <;> dsimp only <;> ring
    · push Not at e1 e2 e3
      refine ⟨1 - 2 * c i, 1 - 2 * a i, 1 - 2 * b i, by linarith, by linarith, by linarith, by linarith, ?_⟩
      rw [hpi, h6]; ext <;> dsimp only <;> ring
  classical
  obtain ⟨i, j, hij, h⟩ := Fintype.exists_ne_map_eq_of_card_lt
    (fun i => if 1 / 2 ≤ a i then (0 : Fin 4) else if 1 / 2 ≤ b i then 1 else if 1 / 2 ≤ c i then 2 else 3) (by decide)
  refine ⟨i, j, hij, ⟨_, hm i, h ▸ hm j⟩, ?_⟩
  have hd : |a i - a j| ≤ 1 / 2 ∧ |b i - b j| ≤ 1 / 2 ∧ |c i - c j| ≤ 1 / 2 := by
    have := ha i; have := ha j; have := hb i; have := hb j; have := hc i; have := hc j
    have := hs i; have := hs j
    simp only [abs_le]
    split_ifs at h <;> first | (exact absurd h (by decide)) | (refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> linarith)
  refine Real.sqrt_le_iff.2 ⟨by norm_num, ?_⟩
  rw [hx i, hx j, hy i, hy j]
  have e : (2 * b i + c i - (2 * b j + c j)) ^ 2 + (√3 * c i - √3 * c j) ^ 2 =
      4 * ((b i - b j) ^ 2 + (b i - b j) * (c i - c j) + (c i - c j) ^ 2) := by
    linear_combination (c i - c j) ^ 2 * h33
  rw [e]
  have hu : a i - a j = -((b i - b j) + (c i - c j)) := by linarith [hs i, hs j]
  rw [hu, abs_neg] at hd
  obtain ⟨h1, h2, h4⟩ := hd
  generalize b i - b j = v at *
  generalize c i - c j = w at *
  rw [abs_le] at h1 h2 h4
  rcases le_total 0 v with hv | hv <;> rcases le_total 0 w with hw | hw <;>
    rcases le_total 0 (v + w) with hz | hz <;> nlinarith

example := kviz_trikotnik (![(0, 0), (2, 0), (1, √3), (1, 0), (1 / 2, √3 / 2)]) (by
  have h : 0 < √3 := by positivity
  intro i; fin_cases i <;> refine ⟨?_, ?_, ?_⟩ <;> norm_num <;> nlinarith)

end Evklid.Lekcije.MAT_TEK_OS.DirichletovoNacelo
