/-
vir: content/lessons/MAT-TEK-SS/stetje-z-bijekcijami.md
sha256: d53433de8305572e3e705a800ceef5b55525b45e80c22d28f028a36d9e692fb8
Model: pot po mreži je niz korakov `Fin N → Bool` (`true` = S, `false` = V), `poti m n` so nizi dolžine m + n z natanko
n koraki S (zato je korakov V natanko m); pot gre skozi (a; b), kadar je med prvimi a + b koraki natanko b korakov S.
Razporeditev n enakih predmetov v k predalov je funkcija `Fin k → ℕ` z vsoto n (`razp n k`). Čebele in vrste, dnevi in otroci
so končni tipi z relacijo oziroma seznamom dežurnih; omrežje koč in stez je enostaven graf. Dnevi v mesecu so `Fin 30`.
`Svsota A j` je S_j: vsota moči presekov po j množic izmed A₁, …, A_k (števila so cela, ker nastopa odštevanje).
Ni v Leanu: zgodbe, risbe in simulacije; Tinetov napačni sklep o mirnih suhih dneh (uvod; dokazana sta pravilna 8 in to, v čem
je račun napačen); napotki (»preden izenačiš, preveri …«); vprašanja in ponujeni odgovori kvizov.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_TEK_SS.StetjeZBijekcijami

open Finset

/-! ## Modeli -/

/-- Nizi dolžine N z natanko n enicami (`true`). -/
def nizi (N n : ℕ) : Finset (Fin N → Bool) := univ.filter fun f => #(univ.filter fun i => f i = true) = n

/-- Poti od (0; 0) do (m; n): nizi m + n korakov z natanko n koraki S. -/
def poti (m n : ℕ) : Finset (Fin (m + n) → Bool) := nizi (m + n) n

/-- Poti dolžine N z n koraki S, ki gredo skozi vozlišče (a; b). -/
def skozi (N n a b : ℕ) : Finset (Fin N → Bool) :=
  (nizi N n).filter fun f => #(univ.filter fun i : Fin N => i.val < a + b ∧ f i = true) = b

/-- Razporeditve n enakih predmetov v k predalov (predal je lahko prazen). -/
def razp (n k : ℕ) : Finset (Fin k → ℕ) :=
  (Fintype.piFinset fun _ => range (n + 1)).filter fun f => ∑ i, f i = n

/-- Pomožno: nizov dolžine N z n enicami je toliko kot n-elementnih podmnožic mest.
pomozno -/
theorem st_nizov (N n : ℕ) : #(nizi N n) = N.choose n := by
  have h : #(nizi N n) = #(powersetCard n (univ : Finset (Fin N))) := by
    refine card_nbij' (fun f => univ.filter fun i => f i = true) (fun s i => decide (i ∈ s)) ?_ ?_ ?_ ?_
    · intro f hf
      simpa [nizi, mem_powersetCard] using hf
    · intro s hs
      simpa [nizi, mem_powersetCard] using hs
    · intro f _
      ext i; simp
    · intro s _
      ext i; simp
  rw [h, card_powersetCard, card_univ, Fintype.card_fin]

/-- Pomožno: razporeditev je natanko funkcija z vsoto n.
pomozno -/
theorem mem_razp {n k : ℕ} (f : Fin k → ℕ) : f ∈ razp n k ↔ ∑ i, f i = n := by
  simp only [razp, mem_filter, Fintype.mem_piFinset, mem_range, and_iff_right_iff_imp]
  intro h i
  have := single_le_sum (f := f) (fun j _ => Nat.zero_le _) (Finset.mem_univ i)
  omega

/-- Pomožno: zvezdice in pregrade, število razporeditev n predmetov v k ≥ 1 predalov.
pomozno -/
theorem st_razp (n k : ℕ) (hk : 1 ≤ k) : #(razp n k) = (n + k - 1).choose (k - 1) := by
  have e : {f // f ∈ razp n k} ≃ {P : Fin k → ℕ // ∑ i, P i = n} :=
    Equiv.subtypeEquivRight fun f => mem_razp f
  have h1 : #(razp n k) = Fintype.card (Sym (Fin k) n) := by
    rw [← Fintype.card_coe]
    exact Fintype.card_congr (e.trans (Sym.equivNatSumOfFintype (Fin k) n).symm)
  rw [h1, Sym.card_sym_eq_choose, Fintype.card_fin, add_comm k n]
  exact Nat.choose_symm_of_eq_add (by omega)

/-- Pomožno: razporeditev z vsaj m predmeti v predalu i je toliko kot razporeditev preostalih n predmetov.
pomozno -/
theorem st_vsaj (n m k : ℕ) (i : Fin k) : #((razp (n + m) k).filter fun f => m ≤ f i) = #(razp n k) := by
  refine card_nbij' (fun f => f - Pi.single i m) (fun f => f + Pi.single i m) ?_ ?_ ?_ ?_
  · intro f hf
    simp only [coe_filter, Set.mem_ofPred_eq, mem_razp] at hf
    simp only [mem_coe, mem_razp]
    have hle : Pi.single i m ≤ f := by
      intro j
      by_cases h : j = i
      · subst h; simpa using hf.2
      · simp [h]
    have h2 : ∑ j, (f - Pi.single i m : Fin k → ℕ) j + ∑ j, (Pi.single i m : Fin k → ℕ) j = n + m := by
      rw [← sum_add_distrib, ← hf.1]
      exact sum_congr rfl fun j _ => Nat.sub_add_cancel (hle j)
    rw [sum_pi_single'] at h2
    simpa using h2
  · intro f hf
    simp only [mem_coe, mem_razp] at hf
    simp only [coe_filter, Set.mem_ofPred_eq, mem_razp, Pi.add_apply, sum_add_distrib, hf, sum_pi_single']
    simp
  · intro f hf
    simp only [coe_filter, Set.mem_ofPred_eq, mem_razp] at hf
    ext j
    by_cases h : j = i
    · subst h; simp [hf.2]
    · simp [h]
  · intro f _
    ext j; simp

/-! ## Uvod in razlaga 1: bijekcija -/

/-- Razlaga 1: pravilo f, ki vsakemu elementu A priredi element B in vsak element B dobi natanko enega iz A, da |A| = |B|.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#bijekcija
besedilo: »Če med končnima množicama obstaja bijekcija, je $|A| = |B|$.« -/
theorem bijekcija {α β : Type*} (A : Finset α) (B : Finset β) (f : α → β) (h1 : ∀ a ∈ A, f a ∈ B)
    (h2 : ∀ b ∈ B, ∃! a, a ∈ A ∧ f a = b) : #A = #B := by
  refine card_bij (fun a _ => f a) h1 (fun a ha a' ha' h => ?_) (fun b hb => ?_)
  · exact (h2 _ (h1 a ha)).unique ⟨ha, rfl⟩ ⟨ha', h.symm⟩
  · obtain ⟨a, ha, -⟩ := h2 b hb
    exact ⟨a, ha.1, ha.2⟩

example := bijekcija ({0, 1} : Finset (Fin 3)) ({1, 2} : Finset (Fin 3)) (· + 1) (by decide)
  (by unfold ExistsUnique; decide)

/-- Razlaga 1: podmnožici {2, 3} ustreza niz 0110.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#niz-podmnozice
besedilo: »Podmnožici $\{2, 3\}$ v $\{1, 2, 3, 4\}$ ustreza niz $0110$.« -/
theorem niz_podmnozice :
    ([1, 2, 3, 4].map fun i => if i ∈ ({2, 3} : Finset ℕ) then 1 else 0) = [0, 1, 1, 0] := by decide

/-- Razlaga 1: podmnožice množice {1, …, n} so v bijekciji z nizi ničel in enic; oboji jih je 2ⁿ.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#podmnozice
besedilo: »Vsak niz da natanko eno podmnožico, zato je podmnožic toliko kot nizov, torej $2^n$.« -/
theorem podmnozice (n : ℕ) :
    Function.Bijective (fun (f : Fin n → Bool) => univ.filter fun i => f i = true) ∧
      #(Icc 1 n).powerset = Fintype.card (Fin n → Bool) ∧ #(Icc 1 n).powerset = 2 ^ n := by
  refine ⟨⟨fun f g h => ?_, fun s => ⟨fun i => decide (i ∈ s), by ext i; simp⟩⟩, by simp, by simp⟩
  ext i
  have := congrArg (i ∈ ·) h
  simpa using this

/-- Razlaga 1, hiter preizkus: {1, 2, 3, 4, 5} ima 32 podmnožic, med njimi sta prazna in cela množica.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#podmnozice-pet
besedilo: »koliko podmnožic ima množica $\{1, 2, 3, 4, 5\}$? Odgovor: $2^5 = 32$, z vključeno prazno množico in celo množico.« -/
theorem podmnozice_pet : #({1, 2, 3, 4, 5} : Finset ℕ).powerset = 2 ^ 5 ∧ 2 ^ 5 = 32 ∧
    ∅ ∈ ({1, 2, 3, 4, 5} : Finset ℕ).powerset ∧ {1, 2, 3, 4, 5} ∈ ({1, 2, 3, 4, 5} : Finset ℕ).powerset := by
  decide

/-! ## Razlaga 2: poti po mreži -/

/-- Razlaga 2: poti s petimi V in tremi S; niz je določen z izbiro 3 od 8 mest za S.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#poti-osem
besedilo: »Niz pa je določen, ko izberemo, katera $3$ od $8$ mest dobijo črko S. Poti je torej $\binom{8}{3} = 56$.« -/
theorem poti_osem : #(poti 5 3) = Nat.choose 8 3 ∧ Nat.choose 8 3 = 56 := ⟨st_nizov 8 3, by decide⟩

/-- Razlaga 2 in Povzetek: poti od (0; 0) do (m; n) je (m+n nad n); korakov V je pri tem m.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#poti
besedilo: »N = \binom{m+n}{n}« -/
theorem st_poti (m n : ℕ) : #(poti m n) = (m + n).choose n ∧
    ∀ f ∈ poti m n, #(univ.filter fun i => f i = false) = m := by
  refine ⟨st_nizov _ _, fun f hf => ?_⟩
  simp only [poti, nizi, mem_filter, Finset.mem_univ, true_and] at hf
  have h := card_filter_add_card_filter_not (s := (univ : Finset (Fin (m + n)))) (fun i => f i = true)
  simp only [Bool.not_eq_true, card_univ, Fintype.card_fin, hf] at h
  omega

example := (st_poti 5 3).2 ![false, false, true, false, false, true, true, false] (by decide)

/-- Povzetek: število poti od (0; 0) do (m; n).
trditev: MAT-TEK-SS/stetje-z-bijekcijami#poti-povzetek
besedilo: »Poti po mreži od $(0; 0)$ do $(m; n)$ s koraki vzhod in sever: $\binom{m+n}{n}$.« -/
theorem poti_povzetek (m n : ℕ) : #(poti m n) = (m + n).choose n := (st_poti m n).1

/-- Pomožno: zamenjani niz ima N − n enic.
pomozno -/
theorem zamenjan (N n : ℕ) (f : Fin N → Bool) (hf : f ∈ nizi N n) : (fun i => !(f i)) ∈ nizi N (N - n) := by
  simp only [nizi, mem_filter, Finset.mem_univ, true_and] at hf ⊢
  have h := card_filter_add_card_filter_not (s := (univ : Finset (Fin N))) (fun i => f i = true)
  simp only [Bool.not_eq_true, card_univ, Fintype.card_fin, hf] at h
  simp only [Bool.not_eq_true']
  omega

/-- Razlaga 2, premisli: zamenjava V in S je bijekcija med potmi do (5; 3) in potmi do (3; 5).
trditev: MAT-TEK-SS/stetje-z-bijekcijami#zamenjava
besedilo: »To je bijekcija med obema vrstama poti (zrcaljenje mreže čez simetralo prvega kvadranta). Zato je $\binom{8}{3} = \binom{8}{5}$.« -/
theorem zamenjava : poti 5 3 = nizi 8 3 ∧ poti 3 5 = nizi 8 5 ∧
    Set.BijOn (fun (f : Fin 8 → Bool) i => !(f i)) (nizi 8 3) (nizi 8 5) ∧ Nat.choose 8 3 = Nat.choose 8 5 := by
  have h1 : ∀ f ∈ nizi 8 3, (fun i => !(f i)) ∈ nizi 8 5 := fun f hf => zamenjan 8 3 f hf
  have h2 : ∀ f ∈ nizi 8 5, (fun i => !(f i)) ∈ nizi 8 3 := fun f hf => zamenjan 8 5 f hf
  refine ⟨rfl, rfl, ⟨fun f hf => h1 f hf, fun f _ g _ h => ?_, fun g hg => ⟨_, h2 g hg, ?_⟩⟩, by decide⟩
  · ext i
    have := congrFun h i
    simpa using this
  · ext i; simp

/-! ## Razlaga 3: zvezdice in pregrade -/

/-- Razporeditev, ki jo da niz pik (`false`) in pregrad (`true`): v predalu d so pike, pred katerimi je natanko d pregrad. -/
def izNiza {N k : ℕ} (f : Fin N → Bool) (d : Fin k) : ℕ :=
  #(univ.filter fun i => f i = false ∧ #(univ.filter fun j => j < i ∧ f j = true) = d.val)

/-- Razlaga 3, zgled: niz dveh pik, dveh pregrad in treh pik pomeni 2, 0 in 3 lešnike.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#niz-lesnikov
besedilo: »Niz $\bullet\bullet|\,|\bullet\bullet\bullet$ pomeni $2$, $0$ in $3$ lešnike.« -/
theorem niz_lesnikov : izNiza ![false, false, true, true, false, false, false] = ![2, 0, 3] := by decide +kernel

/-- Razlaga 3: 5 lešnikov v 3 duplje: branje niza (`izNiza`) je bijekcija med nizi s 5 pikami in 2 pregradama ter
razporeditvami, zato vsaka razporeditev da natanko en niz; nizov je (7 nad 2) = 21.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#lesniki
besedilo: »Vsaka razporeditev da natanko en niz s $5$ pikami in $2$ pregradama. Izbrati moramo le mesti pregrad med $7$ znaki: $\binom{7}{2} = 21$.« -/
theorem lesniki : Set.BijOn (izNiza (N := 7) (k := 3)) (nizi 7 2) (razp 5 3) ∧
    (∀ r ∈ razp 5 3, ∃! f, f ∈ nizi 7 2 ∧ izNiza f = r) ∧
    #(razp 5 3) = #(nizi 7 2) ∧ #(nizi 7 2) = Nat.choose 7 2 ∧ Nat.choose 7 2 = 21 := by
  have h1 : ∀ f ∈ nizi 7 2, izNiza (k := 3) f ∈ razp 5 3 := by decide +kernel
  have h2 : ∀ r ∈ razp 5 3, ∃ f ∈ nizi 7 2, izNiza f = r ∧ ∀ g ∈ nizi 7 2, izNiza g = r → g = f := by decide +kernel
  refine ⟨⟨fun f hf => h1 f hf, fun f hf g hg h => ?_, fun r hr => ?_⟩, fun r hr => ?_,
    by rw [st_razp 5 3 (by decide), st_nizov], st_nizov 7 2, by decide⟩
  · obtain ⟨e, -, -, hu⟩ := h2 _ (h1 g hg)
    exact (hu f hf h).trans (hu g hg rfl).symm
  · obtain ⟨f, hf, he, -⟩ := h2 r hr
    exact ⟨f, hf, he⟩
  · obtain ⟨f, hf, he, hu⟩ := h2 r hr
    exact ⟨f, ⟨hf, he⟩, fun g hg => hu g hg.1 hg.2⟩

example := lesniki.2.1 (![2, 0, 3]) (by decide +kernel)

/-- Razlaga 3: n enakih predmetov v k ≥ 1 predalov na (n+k−1 nad k−1) načinov.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#zvezdice
besedilo: »$$R = \binom{n+k-1}{k-1}$$« -/
theorem zvezdice (n k : ℕ) (hk : 1 ≤ k) : #(razp n k) = (n + k - 1).choose (k - 1) := st_razp n k hk

example := zvezdice 5 3 (by norm_num)

/-- Razlaga 3, hiter preizkus: 4 lešniki v 2 duplji: 4+0, 3+1, 2+2, 1+3, 0+4.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#stirje-lesniki
besedilo: »na koliko načinov skrije $4$ lešnike v $2$ duplji? Odgovor: $\binom{5}{1} = 5$, to so $4+0$, $3+1$, $2+2$, $1+3$ in $0+4$.« -/
theorem stirje_lesniki : #(razp 4 2) = Nat.choose 5 1 ∧ Nat.choose 5 1 = 5 ∧
    razp 4 2 = {![4, 0], ![3, 1], ![2, 2], ![1, 3], ![0, 4]} := by decide +kernel

/-! ## Razlaga 4: dvojno štetje -/

/-- Razlaga 4: vsaka čebela obišče 3 vrste, vsako od 8 vrst obišče 6 čebel; obiskov je 3 · č = 8 · 6 = 48, čebel je 16.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#cebele
besedilo: »vsaka čebela prispeva $3$, skupaj je to $3$-krat toliko, kot je čebel. Seštejemo po stolpcih: $8 \cdot 6 = 48$. Vsota je ista, torej je čebel $48 : 3 = 16$.« -/
theorem cebele {C : Type*} [Fintype C] (r : C → Fin 8 → Bool) (h1 : ∀ c, #(univ.filter fun v => r c v = true) = 3)
    (h2 : ∀ v, #(univ.filter fun c => r c v = true) = 6) :
    Fintype.card C * 3 = 8 * 6 ∧ 8 * 6 = 48 ∧ Fintype.card C = 48 / 3 ∧ 48 / 3 = 16 := by
  have h := card_mul_eq_card_mul (s := (univ : Finset C)) (t := (univ : Finset (Fin 8)))
    (fun c v => r c v = true) (fun c _ => h1 c) (fun v _ => h2 v)
  simp only [card_univ, Fintype.card_fin] at h
  omega

example := cebele (C := Fin 16) (fun c v => decide ((v.val + c.val) % 8 < 3)) (by decide +kernel) (by decide +kernel)

/-- Razlaga 4: vsota stopenj v omrežju je dvakratnik števila stez.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#stopnje
besedilo: »v omrežju koč in stez je vsota števil stez iz posameznih koč enaka dvakratnemu številu stez, ker ima vsaka steza dva konca.« -/
theorem stopnje {K : Type*} [Fintype K] [DecidableEq K] (G : SimpleGraph K) [DecidableRel G.Adj] :
    ∑ k, G.degree k = 2 * #G.edgeFinset ∧ ∀ e ∈ G.edgeSet, #e.toFinset = 2 :=
  ⟨G.sum_degrees_eq_twice_card_edges, fun e he => Sym2.card_toFinset_of_not_isDiag e (G.not_isDiag_of_mem_edgeSet he)⟩

example := (stopnje (⊤ : SimpleGraph (Fin 3))).2 s(0, 1) (by simp)

/-- Razlaga 4, hiter preizkus: iz vsake od 7 koč ne morejo voditi natanko 3 steze.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#sedem-koc
besedilo: »Odgovor: ne. Vsota $7 \cdot 3 = 21$ je liha, mora pa biti dvakratnik števila stez.« -/
theorem sedem_koc : (¬ ∃ (G : SimpleGraph (Fin 7)) (_ : DecidableRel G.Adj), ∀ k, G.degree k = 3) ∧
    7 * 3 = 21 ∧ Odd 21 := by
  refine ⟨?_, by norm_num, by decide⟩
  rintro ⟨G, _, h⟩
  have := G.sum_degrees_eq_twice_card_edges
  simp only [h, sum_const, card_univ, Fintype.card_fin, smul_eq_mul] at this
  omega

/-- Pogoste napake: vsota stopenj nikoli ni liha.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#nikoli-liha
besedilo: »Pri dvojnem štetju v omrežju stez vsota stopenj ni število stez, ampak dvakratnik. Zato nikoli ne more biti liha.« -/
theorem nikoli_liha {K : Type*} [Fintype K] (G : SimpleGraph K) [DecidableRel G.Adj] :
    ∑ k, G.degree k = 2 * #G.edgeFinset ∧ ¬ Odd (∑ k, G.degree k) := by
  rw [G.sum_degrees_eq_twice_card_edges]
  exact ⟨rfl, by simp⟩

/-! ## Razlaga 5: vključitve in izključitve -/

/-- Razlaga 5: |D ∪ V| = |D| + |V| − |D ∩ V|.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#unija-dveh
besedilo: »$$|D \cup V| = |D| + |V| - |D \cap V|$$« -/
theorem unija_dveh {α : Type*} [DecidableEq α] (D V : Finset α) : (#(D ∪ V) : ℤ) = #D + #V - #(D ∩ V) := by
  have := card_union_add_card_inter D V
  omega

/-- Razlaga 5: 12 deževnih, 15 vetrovnih, 5 obojih od 30 dni: 22 dni z dežjem ali vetrom, 8 mirnih suhih.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#mirni-dnevi
besedilo: »Unija $D \cup V$ so dnevi z dežjem ali vetrom: $12 + 15 - 5 = 22$. Mirnih suhih dni je bilo $30 - 22 = 8$, ne $3$.« -/
theorem mirni_dnevi (D V : Finset (Fin 30)) (hD : #D = 12) (hV : #V = 15) (hDV : #(D ∩ V) = 5) :
    #(D ∪ V) = 12 + 15 - 5 ∧ 12 + 15 - 5 = 22 ∧ #(D ∪ V)ᶜ = 30 - 22 ∧ 30 - 22 = 8 ∧ #(D ∪ V)ᶜ ≠ 3 := by
  have h1 := card_union_add_card_inter D V
  have h2 := card_compl_add_card (D ∪ V)
  rw [Fintype.card_fin] at h2
  omega

example := mirni_dnevi (univ.filter (·.val < 12)) (univ.filter fun i => 7 ≤ i.val ∧ i.val < 22)
  (by decide) (by decide) (by decide)

/-- Pogoste napake: Tine je dneve v preseku odštel dvakrat; popravek 30 − (12 + 15 − 5) = 8.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#presek-dvakrat
besedilo: »Tako je računal Tine: $30 - 12 - 15$. Dnevi z dežjem in vetrom so bili odšteti dvakrat. Popravek: $30 - (12 + 15 - 5) = 8$.« -/
theorem presek_dvakrat (D V : Finset (Fin 30)) (hD : #D = 12) (hV : #V = 15) (hDV : #(D ∩ V) = 5) :
    (30 - 12 - 15 : ℤ) = 30 - (#(D \ V) + #(V \ D) + 2 * #(D ∩ V)) ∧ #(D ∪ V)ᶜ = 30 - (12 + 15 - 5) ∧
      30 - (12 + 15 - 5) = 8 := by
  have h1 := card_union_add_card_inter D V
  have h2 := card_compl_add_card (D ∪ V)
  have h3 := card_sdiff_add_card_inter D V
  have h4 := card_sdiff_add_card_inter V D
  rw [inter_comm V D] at h4
  rw [Fintype.card_fin] at h2
  omega

example := presek_dvakrat (univ.filter (·.val < 12)) (univ.filter fun i => 7 ≤ i.val ∧ i.val < 22)
  (by decide) (by decide) (by decide)

/-- S_j: vsota moči vseh presekov po j množic izmed A₁, …, A_k. -/
def Svsota {α : Type*} [Fintype α] [DecidableEq α] {k : ℕ} (A : Fin k → Finset α) (j : ℕ) : ℤ :=
  ∑ t ∈ powersetCard j (univ : Finset (Fin k)), (#(univ.filter fun x => ∀ i ∈ t, x ∈ A i) : ℤ)

/-- Pomožno: S_j šteje element iz r množic (r nad j)-krat.
pomozno -/
theorem Svsota_po_elementih {α : Type*} [Fintype α] [DecidableEq α] {k : ℕ} (A : Fin k → Finset α) (j : ℕ) :
    Svsota A j = ∑ x, ((#(univ.filter fun i => x ∈ A i)).choose j : ℤ) := by
  unfold Svsota
  have h : ∀ t : Finset (Fin k), (#(univ.filter fun x => ∀ i ∈ t, x ∈ A i) : ℤ) =
      ∑ x, if (∀ i ∈ t, x ∈ A i) then 1 else 0 := by
    intro t; rw [card_filter]; push_cast; rfl
  simp_rw [h]
  rw [sum_comm]
  refine sum_congr rfl fun x _ => ?_
  rw [← card_powersetCard, ← sum_filter, sum_const, nsmul_eq_mul, mul_one]
  congr 2
  ext t
  simp only [mem_filter, mem_powersetCard, subset_univ, true_and]
  constructor
  · rintro ⟨h1, h2⟩
    exact ⟨fun i hi => by simpa using h2 i hi, h1⟩
  · rintro ⟨h1, h2⟩
    exact ⟨h2, fun i hi => by simpa using h1 hi⟩

/-- Pomožno: izmenična vsota (r nad 1) − (r nad 2) + … do k ≥ r je 1 pri r ≥ 1 in 0 pri r = 0.
pomozno -/
theorem izmenicna {r k : ℕ} (h : r ≤ k) :
    ∑ j ∈ Icc 1 k, (-1 : ℤ) ^ (j + 1) * (r.choose j : ℤ) = if r = 0 then 0 else 1 := by
  have h1 : ∑ j ∈ range (k + 1), (-1 : ℤ) ^ j * (r.choose j : ℤ) = if r = 0 then 1 else 0 := by
    rw [← Int.alternating_sum_range_choose]
    symm
    refine sum_subset (range_subset_range.2 (by omega)) fun j _ hj => ?_
    rw [Nat.choose_eq_zero_of_lt (by simpa using hj)]
    simp
  rw [range_eq_Ico, sum_eq_sum_Ico_succ_bot (by omega)] at h1
  have h2 : ∑ j ∈ Icc 1 k, (-1 : ℤ) ^ (j + 1) * (r.choose j : ℤ) =
      -∑ j ∈ Ico (0 + 1) (k + 1), (-1 : ℤ) ^ j * (r.choose j : ℤ) := by
    rw [← sum_neg_distrib]
    refine sum_congr (by ext; simp) fun j _ => by ring
  rw [h2]
  split_ifs at h1 ⊢ <;> simp at h1 ⊢ <;> linarith

/-- Bolj natančno: splošno načelo vključitev in izključitev za A₁, …, A_k.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#splosno-nacelo
besedilo: »$$|A_1 \cup \dots \cup A_k| = S_1 - S_2 + S_3 - \dots$$« -/
theorem splosno_nacelo {α : Type*} [Fintype α] [DecidableEq α] {k : ℕ} (A : Fin k → Finset α) :
    (#(univ.biUnion A) : ℤ) = ∑ j ∈ Icc 1 k, (-1) ^ (j + 1) * Svsota A j := by
  simp_rw [Svsota_po_elementih, mul_sum]
  rw [sum_comm]
  have h : ∀ x : α, ∑ j ∈ Icc 1 k, (-1 : ℤ) ^ (j + 1) * ((#(univ.filter fun i => x ∈ A i)).choose j : ℤ) =
      if x ∈ univ.biUnion A then 1 else 0 := by
    intro x
    rw [izmenicna (by simpa using card_le_univ (univ.filter fun i => x ∈ A i))]
    by_cases hx : ∃ i, x ∈ A i
    · obtain ⟨i, hi⟩ := hx
      have : #(univ.filter fun i => x ∈ A i) ≠ 0 := card_ne_zero_of_mem (a := i) (by simpa using hi)
      rw [ite_eq_right this, ite_eq_left (mem_biUnion.2 ⟨i, Finset.mem_univ _, hi⟩)]
    · have : #(univ.filter fun i => x ∈ A i) = 0 := by
        rw [card_eq_zero, filter_eq_empty_iff]
        exact fun i _ hi => hx ⟨i, hi⟩
      rw [ite_eq_left this, ite_eq_right (by simpa using hx)]
  simp_rw [h]
  rw [← sum_filter, sum_const, nsmul_eq_mul, mul_one]
  congr 2
  ext x; simp

/-- Pomožno: S₁, S₂, S₃ pri treh množicah.
pomozno -/
theorem S_tri {α : Type*} [Fintype α] [DecidableEq α] (A B C : Finset α) :
    Svsota ![A, B, C] 1 = #A + #B + #C ∧ Svsota ![A, B, C] 2 = #(A ∩ B) + #(A ∩ C) + #(B ∩ C) ∧
      Svsota ![A, B, C] 3 = #(A ∩ B ∩ C) := by
  have h1 : powersetCard 1 (univ : Finset (Fin 3)) = {{0}, {1}, {2}} := by decide
  have h2 : powersetCard 2 (univ : Finset (Fin 3)) = {{0, 1}, {0, 2}, {1, 2}} := by decide
  have h3 : powersetCard 3 (univ : Finset (Fin 3)) = {{0, 1, 2}} := by decide
  refine ⟨?_, ?_, ?_⟩
  · rw [Svsota, h1, sum_insert (by decide), sum_insert (by decide), sum_singleton]
    simp [add_assoc]
  · rw [Svsota, h2, sum_insert (by decide), sum_insert (by decide), sum_singleton]
    simp [add_assoc, filter_and]
  · rw [Svsota, h3, sum_singleton]
    simp [filter_and, inter_assoc]

/-- Pomožno: unija treh množic.
pomozno -/
theorem unija_treh_st {α : Type*} [DecidableEq α] (A B C : Finset α) :
    (#(A ∪ B ∪ C) : ℤ) = (#A + #B + #C) - (#(A ∩ B) + #(A ∩ C) + #(B ∩ C)) + #(A ∩ B ∩ C) := by
  have h1 := card_union_add_card_inter (A ∪ B) C
  have h2 := card_union_add_card_inter A B
  have h3 := card_union_add_card_inter (A ∩ C) (B ∩ C)
  rw [← union_inter_distrib_right, show A ∩ C ∩ (B ∩ C) = A ∩ B ∩ C by ext; simp] at h3
  omega

/-- Razlaga 5: |A ∪ B ∪ C| = S₁ − S₂ + S₃.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#unija-treh
besedilo: »$$|A \cup B \cup C| = S_1 - S_2 + S_3$$« -/
theorem unija_treh {α : Type*} [Fintype α] [DecidableEq α] (A B C : Finset α) :
    (#(A ∪ B ∪ C) : ℤ) = Svsota ![A, B, C] 1 - Svsota ![A, B, C] 2 + Svsota ![A, B, C] 3 := by
  obtain ⟨h1, h2, h3⟩ := S_tri A B C
  rw [h1, h2, h3, unija_treh_st]

/-- Razlaga 5: pomen S₁, S₂ in S₃ pri treh množicah (iz splošne definicije vsote presekov po j množic).
trditev: MAT-TEK-SS/stetje-z-bijekcijami#pomen-s
besedilo: »Pri tem je $S_1 = |A| + |B| + |C|$, $S_2$ vsota moči treh presekov parov, $S_3 = |A \cap B \cap C|$.« -/
theorem pomen_S {α : Type*} [Fintype α] [DecidableEq α] (A B C : Finset α) :
    Svsota ![A, B, C] 1 = #A + #B + #C ∧ Svsota ![A, B, C] 2 = #(A ∩ B) + #(A ∩ C) + #(B ∩ C) ∧
      Svsota ![A, B, C] 3 = #(A ∩ B ∩ C) := S_tri A B C

/-- Razlaga 5, premisli: dan x v vseh treh množicah šteje S₁ 3-krat, S₂ 3-krat, S₃ enkrat; skupaj 1, brez S₃ pa 0.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#v-vseh-treh
besedilo: »$S_1$ ga šteje $3$-krat, $S_2$ prav tako $3$-krat (v vseh treh parih), $S_3$ enkrat. Skupaj $3 - 3 + 1 = 1$. Brez $+S_3$ ga sploh ne bi šteli.« -/
theorem v_vseh_treh {α : Type*} [DecidableEq α] (A B C : Finset α) (x : α) (hA : x ∈ A) (hB : x ∈ B) (hC : x ∈ C) :
    (#({x} ∩ A) + #({x} ∩ B) + #({x} ∩ C) = 3) ∧
      (#({x} ∩ (A ∩ B)) + #({x} ∩ (A ∩ C)) + #({x} ∩ (B ∩ C)) = 3) ∧ #({x} ∩ (A ∩ B ∩ C)) = 1 ∧
      (3 - 3 + 1 : ℤ) = 1 ∧ (3 - 3 : ℤ) = 0 := by
  simp [hA, hB, hC]

example := v_vseh_treh ({1, 2} : Finset ℕ) {1, 3} {1, 4} 1 (by decide) (by decide) (by decide)

/-! ## Primer 1 -/

/-- Pomožno: poti skozi cvet je 30.
pomozno -/
theorem skozi_trideset : #(skozi 8 3 2 1) = 30 := by decide +kernel

/-- Primer 1, formula: poti od A(0; 0) do B(5; 3) skozi C(2; 1) je (3 nad 1) · (5 nad 2).
trditev: MAT-TEK-SS/stetje-z-bijekcijami#skozi-cvet-formula
besedilo: »$N = \binom{3}{1} \cdot \binom{5}{2}$ (pot $A \to C$ in pot $C \to B$ izbiramo neodvisno)« -/
theorem skozi_cvet_formula : #(skozi 8 3 2 1) = Nat.choose 3 1 * Nat.choose 5 2 ∧
    #(skozi 8 3 2 1) = #(poti 2 1) * #(poti 3 2) := by
  rw [skozi_trideset, (st_poti 2 1).1, (st_poti 3 2).1]; decide

/-- Primer 1, korak 1.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#od-a-do-c
besedilo: »Od $A$ do $C$: $2$ koraka V in $1$ korak S, izberemo mesto za S: $\binom{3}{1} = 3$.« -/
theorem od_A_do_C : #(poti 2 1) = Nat.choose 3 1 ∧ Nat.choose 3 1 = 3 := ⟨st_nizov 3 1, by decide⟩

/-- Primer 1, korak 2.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#od-c-do-b
besedilo: »Od $C$ do $B$: $3$ koraki V in $2$ koraka S: $\binom{5}{2} = 10$.« -/
theorem od_C_do_B : #(poti 3 2) = Nat.choose 5 2 ∧ Nat.choose 5 2 = 10 := ⟨st_nizov 5 2, by decide⟩

/-- Primer 1, korak 3: razrez poti po tretjem koraku je bijekcija med potmi skozi C in pari delnih poti, zato vsak par delnih
poti da natanko eno pot skozi C.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#skozi-cvet
besedilo: »Vsako pot prvega dela lahko združimo z vsako potjo drugega dela: $N = 3 \cdot 10 = 30$.« -/
theorem skozi_cvet :
    Set.BijOn (fun f : Fin 8 → Bool => ((fun i : Fin 3 => f (Fin.castAdd 5 i)), fun i : Fin 5 => f (Fin.natAdd 3 i)))
        (skozi 8 3 2 1) (poti 2 1 ×ˢ poti 3 2 : Finset _) ∧
      #(poti 2 1 ×ˢ poti 3 2) = 3 * 10 ∧ 3 * 10 = 30 ∧ #(skozi 8 3 2 1) = 30 := by
  refine ⟨?_, ?_, by norm_num, skozi_trideset⟩
  swap
  · rw [card_product, od_A_do_C.1, od_C_do_B.1]; decide
  · refine ⟨?_, fun f _ g _ h => ?_, ?_⟩
    · have : ∀ f ∈ skozi 8 3 2 1,
          ((fun i : Fin 3 => f (Fin.castAdd 5 i)), fun i : Fin 5 => f (Fin.natAdd 3 i)) ∈ poti 2 1 ×ˢ poti 3 2 := by
        decide +kernel
      exact fun f hf => this f hf
    · simp only [Prod.mk.injEq] at h
      funext i
      exact Fin.addCases (m := 3) (n := 5) (motive := fun i => f i = g i) (fun j => congrFun h.1 j) (fun j => congrFun h.2 j) i
    · have : ∀ p ∈ poti 2 1 ×ˢ poti 3 2, ∃ f ∈ skozi 8 3 2 1,
          ((fun i : Fin 3 => f (Fin.castAdd 5 i)), fun i : Fin 5 => f (Fin.natAdd 3 i)) = p := by
        decide +kernel
      exact fun p hp => this p hp

/-- Primer 1, odgovor.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#skozi-cvet-odgovor
besedilo: »Odgovor: skozi cvet vodi $30$ od skupno $56$ poti.« -/
theorem skozi_cvet_odgovor : #(skozi 8 3 2 1) = 30 ∧ #(poti 5 3) = 56 ∧ skozi 8 3 2 1 ⊆ poti 5 3 :=
  ⟨skozi_trideset, by rw [(st_poti 5 3).1]; decide, filter_subset _ _⟩

/-! ## Primer 2 -/

/-- Dežurstva: vsak dan dežurajo trije, vsak par otrok je skupaj na dežurstvu natanko en dan. -/
def Tabor {D : Type*} (dez : D → Finset (Fin 15)) : Prop :=
  (∀ d, #(dez d) = 3) ∧ ∀ a b, a ≠ b → ∃! d, a ∈ dez d ∧ b ∈ dez d

/-- Pomožno: dvojno štetje parov otrok po dnevih in po parih.
pomozno -/
theorem tabor_pari {D : Type*} [Fintype D] (dez : D → Finset (Fin 15)) (h : Tabor dez) :
    Fintype.card D * Nat.choose 3 2 = Nat.choose 15 2 := by
  classical
  have hh := card_mul_eq_card_mul (s := (univ : Finset D)) (t := powersetCard 2 (univ : Finset (Fin 15)))
    (fun d p => p ⊆ dez d) (m := Nat.choose 3 2) (n := 1) (fun d _ => ?_) (fun p hp => ?_)
  · rw [card_univ, card_powersetCard, card_univ, Fintype.card_fin, mul_one] at hh
    exact hh
  · rw [← h.1 d, ← card_powersetCard]
    congr 1
    ext p
    simp only [mem_bipartiteAbove, mem_powersetCard, subset_univ, true_and]
    tauto
  · obtain ⟨a, b, hab, rfl⟩ := card_eq_two.1 (mem_powersetCard.1 hp).2
    obtain ⟨d, hd, hu⟩ := h.2 a b hab
    rw [card_eq_one]
    refine ⟨d, ?_⟩
    ext e
    simp only [mem_bipartiteBelow, Finset.mem_univ, true_and, mem_singleton, insert_subset_iff, singleton_subset_iff]
    exact ⟨fun he => hu e he, fun he => he ▸ hd⟩

/-- Pomožno: dvojno štetje dežurstev enega otroka z ostalimi 14.
pomozno -/
theorem tabor_otrok {D : Type*} [Fintype D] (dez : D → Finset (Fin 15)) (h : Tabor dez) (a : Fin 15) :
    2 * #(univ.filter fun d => a ∈ dez d) = 14 := by
  classical
  have hh := card_mul_eq_card_mul (s := univ.filter fun d => a ∈ dez d) (t := univ.erase a)
    (fun d b => b ∈ dez d) (m := 2) (n := 1) (fun d hd => ?_) (fun b hb => ?_)
  · rw [card_erase_of_mem (Finset.mem_univ a), card_univ, Fintype.card_fin] at hh
    omega
  · have : bipartiteAbove (fun d b => b ∈ dez d) (univ.erase a) d = (dez d).erase a := by
      ext b; simp [mem_bipartiteAbove]
    rw [this, card_erase_of_mem (by simpa using hd), h.1 d]
  · obtain ⟨d, hd, hu⟩ := h.2 a b (by simpa [eq_comm] using hb)
    rw [card_eq_one]
    refine ⟨d, ?_⟩
    ext e
    simp only [mem_bipartiteBelow, mem_filter, Finset.mem_univ, true_and, mem_singleton]
    exact ⟨fun he => hu e he, fun he => he ▸ hd⟩

/-- Razpored s 35 dnevi, ki izpolni pogoje (otroci 0, …, 14). -/
def razpored : Fin 35 → Finset (Fin 15) :=
  ![{0, 1, 2}, {0, 3, 4}, {0, 5, 6}, {0, 7, 8}, {0, 9, 10}, {0, 11, 12}, {0, 13, 14}, {1, 3, 5}, {1, 4, 6}, {1, 7, 9},
    {1, 8, 10}, {1, 11, 13}, {1, 12, 14}, {2, 3, 6}, {2, 4, 5}, {2, 7, 10}, {2, 8, 9}, {2, 11, 14}, {2, 12, 13},
    {3, 7, 11}, {3, 8, 12}, {3, 9, 13}, {3, 10, 14}, {4, 7, 12}, {4, 8, 11}, {4, 9, 14}, {4, 10, 13}, {5, 7, 13},
    {5, 8, 14}, {5, 9, 11}, {5, 10, 12}, {6, 7, 14}, {6, 8, 13}, {6, 9, 12}, {6, 10, 11}]

/-- Pomožno: tak tabor res obstaja.
pomozno -/
theorem razpored_ok : Tabor razpored := by
  unfold Tabor ExistsUnique
  decide +kernel

/-- Primer 2, formula: d · (3 nad 2) = (15 nad 2) in 2r = 14.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#tabor-formula
besedilo: »Dvojno štetje parov: $d \cdot \binom{3}{2} = \binom{15}{2}$, za enega otroka $2r = 14$« -/
theorem tabor_formula {D : Type*} [Fintype D] (dez : D → Finset (Fin 15)) (h : Tabor dez) :
    Fintype.card D * Nat.choose 3 2 = Nat.choose 15 2 ∧ ∀ a, 2 * #(univ.filter fun d => a ∈ dez d) = 14 :=
  ⟨tabor_pari dez h, tabor_otrok dez h⟩

example := tabor_formula razpored razpored_ok

/-- Primer 2, korak 1: vsak dan da (3 nad 2) = 3 pare, v d dneh 3d.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#pari-po-dnevih
besedilo: »Štejemo pare otrok, ki so skupaj dežurali. Po dnevih: vsak dan da $\binom{3}{2} = 3$ pare, skupaj $3d$.« -/
theorem pari_po_dnevih {D : Type*} [Fintype D] (dez : D → Finset (Fin 15)) (h : Tabor dez) :
    (∀ d, #(powersetCard 2 (dez d)) = Nat.choose 3 2) ∧ Nat.choose 3 2 = 3 ∧
      ∑ d, #(powersetCard 2 (dez d)) = 3 * Fintype.card D := by
  have h1 : ∀ d, #(powersetCard 2 (dez d)) = Nat.choose 3 2 := fun d => by rw [card_powersetCard, h.1 d]
  refine ⟨h1, by decide, ?_⟩
  simp_rw [h1]
  simp [Nat.choose, mul_comm]

example := pari_po_dnevih razpored razpored_ok

/-- Primer 2, korak 2: vsak par je dežuren natanko enkrat, parov je 105.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#pari-po-parih
besedilo: »Po parih: vsak par je dežuren natanko enkrat, parov je $\binom{15}{2} = 105$.« -/
theorem pari_po_parih {D : Type*} (dez : D → Finset (Fin 15)) (h : Tabor dez) :
    (∀ p ∈ powersetCard 2 (univ : Finset (Fin 15)), ∃! d, p ⊆ dez d) ∧
      #(powersetCard 2 (univ : Finset (Fin 15))) = Nat.choose 15 2 ∧ Nat.choose 15 2 = 105 := by
  refine ⟨fun p hp => ?_, by simp, by decide⟩
  obtain ⟨a, b, hab, rfl⟩ := card_eq_two.1 (mem_powersetCard.1 hp).2
  simpa [insert_subset_iff] using h.2 a b hab

example := pari_po_parih razpored razpored_ok

/-- Primer 2, korak 3.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#izenacimo
besedilo: »Izenačimo: $3d = 105$, zato $d = 35$.« -/
theorem izenacimo {D : Type*} [Fintype D] (dez : D → Finset (Fin 15)) (h : Tabor dez) :
    3 * Fintype.card D = 105 ∧ Fintype.card D = 35 := by
  have h1 := tabor_pari dez h
  rw [show Nat.choose 3 2 = 3 by decide, show Nat.choose 15 2 = 105 by decide] at h1
  omega

example := izenacimo razpored razpored_ok

/-- Primer 2, korak 4: otrok a je z vsakim od 14 ostalih dežuren enkrat, na vsakem dežurstvu z dvema; 2r = 14, r = 7.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#en-otrok
besedilo: »Z vsakim od ostalih $14$ je dežuren enkrat, na vsakem dežurstvu pa je z $2$ otrokoma. Zato $2r = 14$ in $r = 7$.« -/
theorem en_otrok {D : Type*} [Fintype D] (dez : D → Finset (Fin 15)) (h : Tabor dez) (a : Fin 15) :
    #(univ.erase a) = 14 ∧ (∀ b ∈ univ.erase a, ∃! d, a ∈ dez d ∧ b ∈ dez d) ∧
      (∀ d, a ∈ dez d → #((dez d).erase a) = 2) ∧ 2 * #(univ.filter fun d => a ∈ dez d) = 14 ∧
      #(univ.filter fun d => a ∈ dez d) = 7 := by
  have h1 := tabor_otrok dez h a
  refine ⟨by simp, fun b hb => h.2 a b (by simpa [eq_comm] using hb), fun d hd => ?_, h1, by omega⟩
  rw [card_erase_of_mem hd, h.1 d]

example := en_otrok razpored razpored_ok 0

/-- Primer 2, korak 5: dežurna mesta po dnevih in po otrocih.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#dezurna-mesta
besedilo: »Preizkus z drugim dvojnim štetjem: dežurnih mest je $35 \cdot 3 = 105$, pa tudi $15 \cdot 7 = 105$.« -/
theorem dezurna_mesta {D : Type*} [Fintype D] (dez : D → Finset (Fin 15)) (h : Tabor dez) :
    ∑ d, #(dez d) = 35 * 3 ∧ 35 * 3 = 105 ∧ ∑ a, #(univ.filter fun d => a ∈ dez d) = 15 * 7 ∧ 15 * 7 = 105 := by
  have h1 : ∀ a, #(univ.filter fun d => a ∈ dez d) = 7 := fun a => by have := tabor_otrok dez h a; omega
  refine ⟨?_, by norm_num, ?_, by norm_num⟩
  · simp_rw [h.1]; simp [(izenacimo dez h).2]
  · simp_rw [h1]; simp

example := dezurna_mesta razpored razpored_ok

/-- Primer 2, odgovor.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#tabor-odgovor
besedilo: »Odgovor: tabor je trajal $35$ dni, vsak otrok je dežural $7$-krat.« -/
theorem tabor_odgovor {D : Type*} [Fintype D] (dez : D → Finset (Fin 15)) (h : Tabor dez) :
    Fintype.card D = 35 ∧ ∀ a, #(univ.filter fun d => a ∈ dez d) = 7 :=
  ⟨(izenacimo dez h).2, fun a => by have := tabor_otrok dez h a; omega⟩

example := tabor_odgovor razpored razpored_ok

/-! ## Primer 3 -/

/-- Primer 3, formula: n enakih predmetov v k ≥ 1 predalov brez omejitve.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#zvezdice-primer
besedilo: »Zvezdice in pregrade: $R = \binom{n+k-1}{k-1}$ za $n$ enakih predmetov v $k$ predalov brez omejitve« -/
theorem zvezdice_primer (n k : ℕ) (hk : 1 ≤ k) :
    (∀ f : Fin k → ℕ, f ∈ razp n k ↔ ∑ i, f i = n) ∧ #(razp n k) = (n + k - 1).choose (k - 1) :=
  ⟨fun f => mem_razp f, st_razp n k hk⟩

example := zvezdice_primer 6 4 (by norm_num)

/-- Pomožno: odvzem po ene hišice z vsakega drevesa je bijekcija na razporeditve preostalih brez omejitve.
pomozno -/
theorem vsaj_ena_bij (n k : ℕ) : Set.BijOn (fun f : Fin k → ℕ => fun i => f i - 1)
    ((razp (n + k) k).filter fun f => ∀ i, 1 ≤ f i) (razp n k) := by
  have hs : ∀ g : Fin k → ℕ, ∑ i, (g i + 1) = ∑ i, g i + k := fun g => by simp [sum_add_distrib]
  refine ⟨fun f hf => ?_, fun f hf g hg h => ?_, fun g hg => ⟨fun i => g i + 1, ?_, by simp⟩⟩
  · simp only [coe_filter, Set.mem_ofPred_eq, mem_razp] at hf
    simp only [mem_coe, mem_razp]
    have h1 := hs fun i => f i - 1
    have h2 : ∑ i, (f i - 1 + 1) = ∑ i, f i := sum_congr rfl fun i _ => Nat.sub_add_cancel (hf.2 i)
    omega
  · simp only [coe_filter, Set.mem_ofPred_eq] at hf hg
    ext i
    have h1 := congrFun h i
    have h2 := hf.2 i
    have h3 := hg.2 i
    simp only at h1
    omega
  · simp only [mem_coe, mem_razp] at hg
    simp only [coe_filter, Set.mem_ofPred_eq, mem_razp]
    exact ⟨by rw [hs, hg], fun i => by omega⟩

/-- Primer 3, korak 1: na vsako od 4 dreves po eno hišico, ostane 6.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#po-ena-hisica
besedilo: »na vsako drevo obesimo po eno hišico. Ostane $10 - 4 = 6$ hišic.« -/
theorem po_ena_hisica (f : Fin 4 → ℕ) (hf : ∑ i, f i = 10) (h : ∀ i, 1 ≤ f i) :
    ∑ i, (f i - 1) = 10 - 4 ∧ 10 - 4 = 6 := by
  rw [Fin.sum_univ_four] at hf ⊢
  have := h 0; have := h 1; have := h 2; have := h 3
  omega

example := po_ena_hisica (f := ![1, 2, 3, 4]) (hf := by decide) (h := by decide)

/-- Primer 3, korak 2: razporeditve 10 hišic z vsaj eno na vsakem drevesu so v bijekciji z razporeditvami 6 hišic.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#vsaj-ena
besedilo: »Razporeditve z vsaj eno hišico na drevesu so v bijekciji z razporeditvami preostalih $6$ hišic brez omejitve: vsakemu drevesu le dodamo ali odvzamemo tisto prvo hišico.« -/
theorem vsaj_ena : Set.BijOn (fun f : Fin 4 → ℕ => fun i => f i - 1)
    ((razp 10 4).filter fun f => ∀ i, 1 ≤ f i) (razp 6 4) := vsaj_ena_bij 6 4

/-- Primer 3, korak 3.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#sest-hisic
besedilo: »Za $6$ hišic in $4$ drevesa: $n = 6$, $k = 4$, $R = \binom{9}{3} = 84$.« -/
theorem sest_hisic : #(razp 6 4) = Nat.choose 9 3 ∧ Nat.choose 9 3 = 84 := ⟨st_razp 6 4 (by decide), by decide⟩

/-- Primer 3, odgovor: razporeditev 10 hišic na 4 drevesa z vsaj eno na vsakem je 84.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#hisice-odgovor
besedilo: »Odgovor: razporeditev je $84$.« -/
theorem hisice_odgovor : #((razp 10 4).filter fun f => ∀ i, 1 ≤ f i) = 84 := by
  have h := vsaj_ena.finsetCard_eq
  rw [h, sest_hisic.1, sest_hisic.2]

/-- Povzetek: vnaprejšnja razdelitev pri pogoju »vsaj 1«: (n + k) predmetov z vsaj enim v vsakem predalu je toliko
kot razporeditev n predmetov brez omejitve.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#zvezdice-povzetek
besedilo: »Zvezdice in pregrade: $n$ enakih predmetov v $k$ predalov na $\binom{n+k-1}{k-1}$ načinov;« -/
theorem zvezdice_povzetek (n k : ℕ) (hk : 1 ≤ k) : #(razp n k) = (n + k - 1).choose (k - 1) ∧
    #((razp (n + k) k).filter fun f => ∀ i, 1 ≤ f i) = #(razp n k) :=
  ⟨st_razp n k hk, (vsaj_ena_bij n k).finsetCard_eq⟩

example := zvezdice_povzetek 6 4 (by norm_num)

/-! ## Primer 4 -/

/-- Razporeditve 10 hišic na 3 drevesa, pri katerih ima drevo i vsaj 5 hišic. -/
def prevec (i : Fin 3) : Finset (Fin 3 → ℕ) := (razp 10 3).filter fun f => 5 ≤ f i

/-- Primer 4, formula: elementov množice U brez vseh treh slabih lastnosti A, B, C ⊆ U je U − S₁ + S₂ − S₃.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#izkljucitve-formula
besedilo: »Vključitve in izključitve: $R = U - S_1 + S_2 - S_3$, kjer je $U$ število vseh razporeditev, $S_1$, $S_2$ in $S_3$ pa vsote moči množic s preveč hišicami« -/
theorem izkljucitve_formula {α : Type*} [DecidableEq α] (U A B C : Finset α) (hA : A ⊆ U) (hB : B ⊆ U) (hC : C ⊆ U) :
    (#(U \ (A ∪ B ∪ C)) : ℤ) =
      #U - (#A + #B + #C) + (#(A ∩ B) + #(A ∩ C) + #(B ∩ C)) - #(A ∩ B ∩ C) := by
  have h1 := card_sdiff_add_card_eq_card (union_subset (union_subset hA hB) hC)
  have h2 := unija_treh_st A B C
  omega

example := izkljucitve_formula (razp 10 3) (prevec 0) (prevec 1) (prevec 2) (filter_subset _ _) (filter_subset _ _)
  (filter_subset _ _)

/-- Primer 4, korak 1.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#brez-omejitve
besedilo: »Brez omejitve: $U = \binom{12}{2} = 66$.« -/
theorem brez_omejitve : #(razp 10 3) = Nat.choose 12 2 ∧ Nat.choose 12 2 = 66 := ⟨st_razp 10 3 (by decide), by decide⟩

/-- Primer 4, korak 2: |A_i| je število razporeditev preostalih 5 hišic; S₁ = 63.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#s-ena
besedilo: »Nanj vnaprej obesimo $5$, ostalih $5$ razporedimo prosto: $|A_i| = \binom{7}{2} = 21$. Torej $S_1 = 3 \cdot 21 = 63$.« -/
theorem s_ena : (∀ i, #(prevec i) = #(razp 5 3)) ∧ (∀ i, #(prevec i) = Nat.choose 7 2) ∧ Nat.choose 7 2 = 21 ∧
    ∑ i, #(prevec i) = 3 * 21 ∧ 3 * 21 = 63 := by
  have h1 : ∀ i, #(prevec i) = #(razp 5 3) := fun i => st_vsaj 5 5 3 i
  have h2 : ∀ i, #(prevec i) = Nat.choose 7 2 := fun i => by rw [h1, st_razp 5 3 (by decide)]
  refine ⟨h1, h2, by decide, ?_, by norm_num⟩
  simp_rw [h2]; decide

/-- Pomožno: trojica iz treh komponent.
pomozno -/
theorem trojica (f : Fin 3 → ℕ) (a b c : ℕ) : f = ![a, b, c] ↔ f 0 = a ∧ f 1 = b ∧ f 2 = c := by
  constructor
  · rintro rfl; simp
  · rintro ⟨h0, h1, h2⟩
    ext i; fin_cases i <;> simp [h0, h1, h2]

/-- Pomožno: preseki parov in vseh treh množic s preveč hišicami.
pomozno -/
theorem preseki : prevec 0 ∩ prevec 1 = {![5, 5, 0]} ∧ prevec 0 ∩ prevec 2 = {![5, 0, 5]} ∧
    prevec 1 ∩ prevec 2 = {![0, 5, 5]} ∧ prevec 0 ∩ prevec 1 ∩ prevec 2 = ∅ := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ext f <;>
    simp only [prevec, mem_inter, mem_filter, mem_razp, Fin.sum_univ_three, mem_singleton, trojica, notMem_empty, iff_false] <;> omega

/-- Primer 4, korak 3: preseki parov imajo po 1 razporeditev, S₂ = 3, presek vseh treh je prazen, S₃ = 0.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#s-dva-tri
besedilo: »Dve drevesi z vsaj $5$ hišicami porabita vseh $10$: $|A_i \cap A_j| = \binom{2}{2} = 1$, zato $S_2 = 3$. Vsa tri drevesa hkrati ne gredo ($15 > 10$), $S_3 = 0$.« -/
theorem s_dva_tri : #(prevec 0 ∩ prevec 1) = Nat.choose 2 2 ∧ #(prevec 0 ∩ prevec 2) = Nat.choose 2 2 ∧
    #(prevec 1 ∩ prevec 2) = Nat.choose 2 2 ∧ Nat.choose 2 2 = 1 ∧
    #(prevec 0 ∩ prevec 1) + #(prevec 0 ∩ prevec 2) + #(prevec 1 ∩ prevec 2) = 3 ∧ 15 > 10 ∧
    #(prevec 0 ∩ prevec 1 ∩ prevec 2) = 0 := by
  obtain ⟨h1, h2, h3, h4⟩ := preseki
  rw [h4, h1, h2, h3]
  decide

/-- Primer 4, rezultat: iskane razporeditve so vse brez tistih s preveč hišicami na katerem drevesu, zato je
R = U − S₁ + S₂ − S₃ = 66 − 63 + 3 − 0 = 6; to so vrstni redi trojic 4, 4, 2 in 4, 3, 3.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#nosilnost
besedilo: »$R = 6$. Naštevanje: možni sta le trojici $4, 4, 2$ in $4, 3, 3$, vsaka v $3$ vrstnih redih, skupaj $6$.« -/
theorem nosilnost :
    (razp 10 3).filter (fun f => ∀ i, f i ≤ 4) = razp 10 3 \ (prevec 0 ∪ prevec 1 ∪ prevec 2) ∧
    (#((razp 10 3).filter fun f => ∀ i, f i ≤ 4) : ℤ) = #(razp 10 3) - (#(prevec 0) + #(prevec 1) + #(prevec 2)) +
      (#(prevec 0 ∩ prevec 1) + #(prevec 0 ∩ prevec 2) + #(prevec 1 ∩ prevec 2)) - #(prevec 0 ∩ prevec 1 ∩ prevec 2) ∧
    (#((razp 10 3).filter fun f => ∀ i, f i ≤ 4) : ℤ) = 66 - 63 + 3 - 0 ∧ (66 - 63 + 3 - 0 : ℤ) = 6 ∧
    #((razp 10 3).filter fun f => ∀ i, f i ≤ 4) = 6 ∧
    (razp 10 3).filter (fun f => ∀ i, f i ≤ 4) =
      {![4, 4, 2], ![4, 2, 4], ![2, 4, 4]} ∪ {![4, 3, 3], ![3, 4, 3], ![3, 3, 4]} := by
  have h : (razp 10 3).filter (fun f => ∀ i, f i ≤ 4) =
      {![4, 4, 2], ![4, 2, 4], ![2, 4, 4]} ∪ {![4, 3, 3], ![3, 4, 3], ![3, 3, 4]} := by
    ext f
    simp only [mem_filter, mem_razp, Fin.sum_univ_three, Fin.forall_fin_succ,
      mem_union, mem_insert, mem_singleton, trojica]
    simp
    omega
  have h1 : (razp 10 3).filter (fun f => ∀ i, f i ≤ 4) = razp 10 3 \ (prevec 0 ∪ prevec 1 ∪ prevec 2) := by
    ext f
    simp only [prevec, mem_filter, mem_sdiff, mem_union, Fin.forall_fin_succ, not_or, not_and, not_le]
    constructor
    · rintro ⟨h, h0, h1, h2, -⟩
      exact ⟨h, ⟨fun _ => Nat.lt_succ_of_le h0, fun _ => Nat.lt_succ_of_le h1⟩, fun _ => Nat.lt_succ_of_le h2⟩
    · rintro ⟨h, ⟨h0, h1⟩, h2⟩
      exact ⟨h, Nat.le_of_lt_succ (h0 h), Nat.le_of_lt_succ (h1 h), Nat.le_of_lt_succ (h2 h), fun i => i.elim0⟩
  have h2 := izkljucitve_formula (razp 10 3) (prevec 0) (prevec 1) (prevec 2) (filter_subset _ _) (filter_subset _ _)
    (filter_subset _ _)
  rw [← h1] at h2
  have h3 : (#((razp 10 3).filter fun f => ∀ i, f i ≤ 4) : ℤ) = 66 - 63 + 3 - 0 := by
    have u := brez_omejitve
    have a := s_ena.2.1
    have a0 := a 0
    have a1 := a 1
    have a2 := a 2
    have c := s_ena.2.2.1
    obtain ⟨-, -, -, -, d, -, e⟩ := s_dva_tri
    omega
  exact ⟨h1, h2, h3, by norm_num, by omega, h⟩

/-! ## Pogoste napake in povzetek -/

/-- Pogoste napake: element iz vseh treh množic je v S₁ − S₂ štet 0-krat (da ga S₁ − S₂ + S₃ šteje enkrat, dokaže `tabela`).
trditev: MAT-TEK-SS/stetje-z-bijekcijami#pozabljen-presek
besedilo: »Kdor pri treh množicah naredi le $S_1 - S_2$, elementa iz vseh treh množic ne šteje nikoli.« -/
theorem pozabljen_presek {α : Type*} [DecidableEq α] (A B C : Finset α) (x : α) (hA : x ∈ A) (hB : x ∈ B) (hC : x ∈ C) :
    ((#({x} ∩ A) + #({x} ∩ B) + #({x} ∩ C) : ℤ) -
      (#({x} ∩ (A ∩ B)) + #({x} ∩ (A ∩ C)) + #({x} ∩ (B ∩ C)))) = 0 := by
  simp [hA, hB, hC]

example := pozabljen_presek ({1, 2} : Finset ℕ) {1, 3} {1, 4} 1 (by decide) (by decide) (by decide)

/-- Pogoste napake: urejenih parov otrok je 15 · 14 = 210, vsak neurejeni par dvakrat; 3d = 210 bi dalo d = 70.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#urejeni-pari
besedilo: »Pare otrok v Primeru 2 bi lahko šteli kot $15 \cdot 14 = 210$. To so urejeni pari (Ana–Bor in Bor–Ana), torej vsak neurejeni par dvakrat, in dobiš $70$ dni.« -/
theorem urejeni_pari : #(univ.filter fun p : Fin 15 × Fin 15 => p.1 ≠ p.2) = 15 * 14 ∧ 15 * 14 = 210 ∧
    (∀ a b : Fin 15, a ≠ b →
      #(univ.filter fun p : Fin 15 × Fin 15 => p.1 ≠ p.2 ∧ ({p.1, p.2} : Finset (Fin 15)) = {a, b}) = 2) ∧
    ∀ d : ℕ, 3 * d = 210 ↔ d = 70 := by
  refine ⟨by decide +kernel, by norm_num, fun a b hab => ?_, fun d => by omega⟩
  have h : (univ.filter fun p : Fin 15 × Fin 15 => p.1 ≠ p.2 ∧ ({p.1, p.2} : Finset (Fin 15)) = {a, b}) =
      {(a, b), (b, a)} := by
    ext ⟨x, y⟩
    simp only [mem_filter, Finset.mem_univ, true_and, mem_insert, mem_singleton, Prod.mk.injEq]
    constructor
    · rintro ⟨hxy, e⟩
      have hx : x ∈ ({a, b} : Finset (Fin 15)) := e ▸ mem_insert_self x _
      have hy : y ∈ ({a, b} : Finset (Fin 15)) := e ▸ mem_insert_of_mem (mem_singleton_self y)
      simp only [mem_insert, mem_singleton] at hx hy
      rcases hx with rfl | rfl <;> rcases hy with rfl | rfl <;> simp_all
    · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
      · exact ⟨hab, rfl⟩
      · exact ⟨hab.symm, pair_comm _ _⟩
  rw [h, card_pair (by simp [hab])]

example := urejeni_pari.2.2.1 0 1 (by decide)

/-- Pogoste napake: 10 različnih hišic, vsaka izbere eno od 4 dreves: 4¹⁰ razporeditev.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#razlicne-hisice
besedilo: »Pri $10$ različno pobarvanih hišicah vsaka sama izbere drevo, zato je razporeditev $4^{10}$.« -/
theorem razlicne_hisice : Fintype.card (Fin 10 → Fin 4) = 4 ^ 10 := by simp

/-- Povzetek: bijekcija med končnima množicama pomeni |A| = |B|, in obratno.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#bijekcija-povzetek
besedilo: »Bijekcija med končnima množicama pomeni $|A| = |B|$« -/
theorem bijekcija_povzetek {α β : Type*} (A : Finset α) (B : Finset β) : Nonempty (A ≃ B) ↔ #A = #B := by
  rw [← Fintype.card_coe A, ← Fintype.card_coe B, Fintype.card_eq]

/-- Povzetek: vključitve in izključitve za dve in tri množice.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#unija-povzetek
besedilo: »Vključitve in izključitve: $|A \cup B| = |A| + |B| - |A \cap B|$; pri treh množicah $S_1 - S_2 + S_3$.« -/
theorem unija_povzetek {α : Type*} [Fintype α] [DecidableEq α] (A B C : Finset α) :
    (#(A ∪ B) : ℤ) = #A + #B - #(A ∩ B) ∧
      (#(A ∪ B ∪ C) : ℤ) = Svsota ![A, B, C] 1 - Svsota ![A, B, C] 2 + Svsota ![A, B, C] 3 :=
  ⟨unija_dveh A B, unija_treh A B C⟩

/-! ## Na sliki in bolj natančno -/

/-- Na sliki, tabela: element iz r = 1, 2, 3 krogov štejejo S₁, S₂, S₃ (r nad 1)-, (r nad 2)-, (r nad 3)-krat: 1, 0, 0; 2, 1, 0;
3, 3, 1; zato je vsak element x unije A ∪ B ∪ C v S₁ − S₂ + S₃ štet natanko enkrat.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#tabela
besedilo: »V vsaki vrstici je $S_1 - S_2 + S_3 = 1$: vsak dan v uniji je štet natanko enkrat.« -/
theorem tabela {α : Type*} [DecidableEq α] (A B C : Finset α) (x : α) (h : x ∈ A ∪ B ∪ C) :
    ((Nat.choose 1 1, Nat.choose 1 2, Nat.choose 1 3) = (1, 0, 0) ∧
      (Nat.choose 2 1, Nat.choose 2 2, Nat.choose 2 3) = (2, 1, 0) ∧
      (Nat.choose 3 1, Nat.choose 3 2, Nat.choose 3 3) = (3, 3, 1)) ∧
    ((1 - 0 + 0 : ℤ) = 1 ∧ (2 - 1 + 0 : ℤ) = 1 ∧ (3 - 3 + 1 : ℤ) = 1) ∧
    (∃ r ∈ Icc 1 3, #({x} ∩ A) + #({x} ∩ B) + #({x} ∩ C) = r.choose 1 ∧
      #({x} ∩ (A ∩ B)) + #({x} ∩ (A ∩ C)) + #({x} ∩ (B ∩ C)) = r.choose 2 ∧ #({x} ∩ (A ∩ B ∩ C)) = r.choose 3) ∧
    ((#({x} ∩ A) + #({x} ∩ B) + #({x} ∩ C) : ℤ) - (#({x} ∩ (A ∩ B)) + #({x} ∩ (A ∩ C)) + #({x} ∩ (B ∩ C))) +
      #({x} ∩ (A ∩ B ∩ C))) = 1 := by
  refine ⟨by decide, by norm_num, ⟨#({x} ∩ A) + #({x} ∩ B) + #({x} ∩ C), ?_⟩, ?_⟩ <;>
    by_cases hA : x ∈ A <;> by_cases hB : x ∈ B <;> by_cases hC : x ∈ C <;> simp_all [Nat.choose]

example := tabela ({1, 2} : Finset ℕ) {1, 3} {3, 4} 1 (by decide)

/-- Bolj natančno: injektivna preslikava iz A v B da |A| ≤ |B|.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#injekcija
besedilo: »injektivna preslikava iz $A$ v $B$ dokaže $|A| \le |B|$.« -/
theorem injekcija {A B : Type*} [Fintype A] [Fintype B] (f : A → B) (hf : Function.Injective f) :
    Fintype.card A ≤ Fintype.card B := Fintype.card_le_of_injective f hf

example := injekcija (Fin.castSucc : Fin 2 → Fin 3) (Fin.castSucc_injective 2)

/-- Bolj natančno: element v natanko r ≥ 1 množicah je štet (r nad 1) − (r nad 2) + … ± (r nad r) = 1 − (1 − 1)^r = 1-krat.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#stet-enkrat
besedilo: »$$\binom{r}{1} - \binom{r}{2} + \dots \pm \binom{r}{r} = 1 - (1 - 1)^r = 1$$« -/
theorem stet_enkrat (r : ℕ) (hr : 1 ≤ r) :
    ∑ j ∈ Icc 1 r, (-1 : ℤ) ^ (j + 1) * (r.choose j : ℤ) = 1 - (1 - 1) ^ r ∧ (1 - (1 - 1) ^ r : ℤ) = 1 := by
  rw [izmenicna le_rfl, ite_eq_right (by omega)]
  simp [show r ≠ 0 by omega]

example := stet_enkrat 3 (by norm_num)

/-- Bolj natančno: S_j je vsota moči vseh presekov po j množic; element iz r množic prispeva k S_j natanko (r nad j).
trditev: MAT-TEK-SS/stetje-z-bijekcijami#s-j
besedilo: »Tu je $S_j$ vsota moči vseh presekov po $j$ množic.« -/
theorem s_j {α : Type*} [Fintype α] [DecidableEq α] {k : ℕ} (A : Fin k → Finset α) (j : ℕ) :
    Svsota A j = ∑ t ∈ powersetCard j (univ : Finset (Fin k)), (#(univ.filter fun x => ∀ i ∈ t, x ∈ A i) : ℤ) ∧
      Svsota A j = ∑ x, ((#(univ.filter fun i => x ∈ A i)).choose j : ℤ) :=
  ⟨by rw [Svsota], Svsota_po_elementih A j⟩

/-- Bolj natančno: binomski izrek za (1 − 1)^r.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#binomski
besedilo: »Uporabili smo binomski izrek za $(1 - 1)^r$.« -/
theorem binomski (r : ℕ) : (1 - 1 : ℤ) ^ r = ∑ j ∈ range (r + 1), (-1) ^ j * (r.choose j : ℤ) := by
  rw [Int.alternating_sum_range_choose]
  split_ifs with h
  · simp [h]
  · simp [h]

/-- Števila od 1 do n, deljiva z d. -/
def deljiva (n d : ℕ) : Finset ℕ := (Icc 1 n).filter (d ∣ ·)

/-- Pomožno: od 1 do n je n/d (celi del) števil, deljivih z d.
pomozno -/
theorem st_deljivih (n d : ℕ) : #(deljiva n d) = n / d := by
  rw [← Nat.Ioc_filter_dvd_card_eq_div]; rfl

/-- Pomožno: deljiva z a in z b so natanko deljiva z najmanjšim skupnim večkratnikom.
pomozno -/
theorem deljiva_presek (n a b : ℕ) : deljiva n a ∩ deljiva n b = deljiva n (a.lcm b) := by
  ext x
  simp only [deljiva, mem_inter, mem_filter, Nat.lcm_dvd_iff]
  tauto

/-- Bolj natančno, zgled: S₁, S₂, S₃ za števila od 1 do 1000, deljiva z 2, 3 ali 5; unija 734, ostane 266.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#tisoc
besedilo: »$S_1 = 500 + 333 + 200 = 1033$, $S_2 = 166 + 100 + 66 = 332$, $S_3 = 33$. Unija ima $1033 - 332 + 33 = 734$ števil, ostane jih $1000 - 734 = 266$.« -/
theorem tisoc : (#(deljiva 1000 2) = 500 ∧ #(deljiva 1000 3) = 333 ∧ #(deljiva 1000 5) = 200 ∧ 500 + 333 + 200 = 1033) ∧
    (#(deljiva 1000 2 ∩ deljiva 1000 3) = 166 ∧ #(deljiva 1000 2 ∩ deljiva 1000 5) = 100 ∧
      #(deljiva 1000 3 ∩ deljiva 1000 5) = 66 ∧ 166 + 100 + 66 = 332) ∧
    #(deljiva 1000 2 ∩ deljiva 1000 3 ∩ deljiva 1000 5) = 33 ∧
    #(deljiva 1000 2 ∪ deljiva 1000 3 ∪ deljiva 1000 5) = 1033 - 332 + 33 ∧ 1033 - 332 + 33 = 734 ∧
    #((Icc 1 1000).filter fun x => ¬ 2 ∣ x ∧ ¬ 3 ∣ x ∧ ¬ 5 ∣ x) = 1000 - 734 ∧ 1000 - 734 = 266 := by
  have h2 : #(deljiva 1000 2) = 500 := st_deljivih _ _
  have h3 : #(deljiva 1000 3) = 333 := st_deljivih _ _
  have h5 : #(deljiva 1000 5) = 200 := st_deljivih _ _
  have h23 : #(deljiva 1000 2 ∩ deljiva 1000 3) = 166 := by rw [deljiva_presek, st_deljivih]; decide
  have h25 : #(deljiva 1000 2 ∩ deljiva 1000 5) = 100 := by rw [deljiva_presek, st_deljivih]; decide
  have h35 : #(deljiva 1000 3 ∩ deljiva 1000 5) = 66 := by rw [deljiva_presek, st_deljivih]; decide
  have h235 : #(deljiva 1000 2 ∩ deljiva 1000 3 ∩ deljiva 1000 5) = 33 := by
    rw [deljiva_presek, deljiva_presek, st_deljivih]; decide
  have hu := unija_treh_st (deljiva 1000 2) (deljiva 1000 3) (deljiva 1000 5)
  have ho : #((Icc 1 1000).filter fun x => ¬ 2 ∣ x ∧ ¬ 3 ∣ x ∧ ¬ 5 ∣ x) = 266 := by decide +kernel
  refine ⟨⟨h2, h3, h5, by norm_num⟩, ⟨h23, h25, h35, by norm_num⟩, h235, by omega, by norm_num, by omega, by norm_num⟩

/-! ## Preveri se -/

/-- Preveri se 1: podmnožic je 2ⁿ, ne n² (pri n = 3 je 8 ≠ 9).
trditev: MAT-TEK-SS/stetje-z-bijekcijami#kviz-podmnozice
besedilo: »Podmnožice ustrezajo nizom ničel in enic dolžine $n$, teh je $2^n$, ne $n^2$.« -/
theorem kviz_podmnozice : (∀ n : ℕ, Fintype.card (Finset (Fin n)) = Fintype.card (Fin n → Bool) ∧
    Fintype.card (Fin n → Bool) = 2 ^ n) ∧ 2 ^ 3 ≠ 3 ^ 2 := by
  refine ⟨fun n => by simp, by norm_num⟩

/-- Preveri se 1: |A ∪ B| = |A| + |B| velja natanko pri praznem preseku.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#kviz-presek
besedilo: »To velja le, ko je presek prazen. Sicer elemente preseka šteješ dvakrat.« -/
theorem kviz_presek {α : Type*} [DecidableEq α] (A B : Finset α) : (#(A ∪ B) = #A + #B ↔ A ∩ B = ∅) ∧
    #A + #B = #(A \ B) + #(B \ A) + 2 * #(A ∩ B) := by
  have h1 := card_union_add_card_inter A B
  have h3 := card_sdiff_add_card_inter A B
  have h4 := card_sdiff_add_card_inter B A
  rw [inter_comm B A] at h4
  rw [← card_eq_zero]
  omega

/-- Preveri se 1, razlaga: vsota stopenj šteje vsako stezo dvakrat.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#kviz-steze
besedilo: »Vsaka steza ima dva konca, zato jo vsota po kočah šteje dvakrat.« -/
theorem kviz_steze {K : Type*} [Fintype K] [DecidableEq K] (G : SimpleGraph K) [DecidableRel G.Adj] :
    (∀ e ∈ G.edgeFinset, #(univ.filter fun k => k ∈ e) = 2) ∧ ∑ k, G.degree k = 2 * #G.edgeFinset := by
  refine ⟨fun e he => ?_, G.sum_degrees_eq_twice_card_edges⟩
  rw [← (stopnje G).2 e (by simpa using he)]
  congr 1
  ext k; simp

example := (kviz_steze (⊤ : SimpleGraph (Fin 3))).1 s(0, 1) (by decide)

/-- Preveri se 2: pot ↦ množica mest korakov S je bijekcija med potmi in 2-elementnimi podmnožicami; P = Q = (8 nad 2) = 28.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#kviz-p-q
besedilo: »Pot določa, katera $2$ od $8$ korakov gresta proti severu: to je bijekcija s podmnožicami. $P = Q = \binom{8}{2} = 28$.« -/
theorem kviz_P_Q : Set.BijOn (fun f : Fin 8 → Bool => univ.filter fun i => f i = true) (poti 6 2)
      (powersetCard 2 (univ : Finset (Fin 8))) ∧
    #(poti 6 2) = #(powersetCard 2 (univ : Finset (Fin 8))) ∧
    #(powersetCard 2 (univ : Finset (Fin 8))) = Nat.choose 8 2 ∧ Nat.choose 8 2 = 28 := by
  refine ⟨?_, ?_, by simp, by decide⟩
  · refine ⟨fun f hf => ?_, fun f _ g _ h => ?_, fun s hs => ⟨fun i => decide (i ∈ s), ?_, by ext i; simp⟩⟩
    · simpa [poti, nizi, mem_powersetCard] using hf
    · ext i
      have := congrArg (i ∈ ·) h
      simpa using this
    · simpa [poti, nizi, mem_powersetCard] using hs
  · rw [(st_poti 6 2).1]; simp

/-- Preveri se 3: tudi 60 je deljivo s 3; od 1 do 60 jih je 20.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#kviz-deljiva-s-tri
besedilo: »Tudi $60$ je deljivo s $3$, zato jih je res $60 : 3 = 20$.« -/
theorem kviz_deljiva_s_tri : 3 ∣ 60 ∧ #(deljiva 60 3) = 60 / 3 ∧ 60 / 3 = 20 := by decide +kernel

/-- Preveri se 3, razlaga: deljiva z 2 in s 3 so natanko deljiva s 6, od 1 do 60 jih je 10; unija ima 30 + 20 − 10 = 40.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#kviz-deljiva-s-sest
besedilo: »Števila, deljiva z $2$ in s $3$, so deljiva s $6$; takih je $10$ in vsa so v obeh skupinah.« -/
theorem kviz_deljiva_s_sest : (∀ x : ℕ, 2 ∣ x ∧ 3 ∣ x ↔ 6 ∣ x) ∧ deljiva 60 2 ∩ deljiva 60 3 = deljiva 60 6 ∧
    #(deljiva 60 6) = 10 ∧ #(deljiva 60 2 ∪ deljiva 60 3) = 30 + 20 - 10 ∧ 30 + 20 - 10 = 40 := by
  refine ⟨fun x => by omega, by decide +kernel, by decide +kernel, by decide +kernel, by norm_num⟩

/-- Preveri se 4: poti od (0; 0) do (4; 3) mimo jezera v (2; 1).
trditev: MAT-TEK-SS/stetje-z-bijekcijami#kviz-jezero
besedilo: »Vseh poti je $\binom{7}{3} = 35$. Skozi $J$: $\binom{3}{1} \cdot \binom{4}{2} = 3 \cdot 6 = 18$. Ostane $35 - 18 = 17$.« -/
theorem kviz_jezero : #(poti 4 3) = Nat.choose 7 3 ∧ Nat.choose 7 3 = 35 ∧
    #(skozi 7 3 2 1) = Nat.choose 3 1 * Nat.choose 4 2 ∧ Nat.choose 3 1 * Nat.choose 4 2 = 3 * 6 ∧ 3 * 6 = 18 ∧
    #(nizi 7 3 \ skozi 7 3 2 1) = 35 - 18 ∧ 35 - 18 = 17 := by
  refine ⟨st_nizov 7 3, by decide, by decide +kernel, by decide, by norm_num, by decide +kernel, by norm_num⟩

/-- Preveri se 5: unija treh pojavov je 23 dni, brez pojavov 7 dni.
trditev: MAT-TEK-SS/stetje-z-bijekcijami#kviz-vreme
besedilo: »Unija: $13 + 11 + 8 - 5 - 3 - 2 + 1 = 23$. Brez pojavov: $30 - 23 = 7$ dni.« -/
theorem kviz_vreme (D V M : Finset (Fin 30)) (hD : #D = 13) (hV : #V = 11) (hM : #M = 8) (hDV : #(D ∩ V) = 5)
    (hDM : #(D ∩ M) = 3) (hVM : #(V ∩ M) = 2) (hDVM : #(D ∩ V ∩ M) = 1) :
    #(D ∪ V ∪ M) = 13 + 11 + 8 - 5 - 3 - 2 + 1 ∧ 13 + 11 + 8 - 5 - 3 - 2 + 1 = 23 ∧
      #(D ∪ V ∪ M)ᶜ = 30 - 23 ∧ 30 - 23 = 7 := by
  have h1 := unija_treh_st D V M
  have h2 := card_compl_add_card (D ∪ V ∪ M)
  rw [Fintype.card_fin] at h2
  omega

example := kviz_vreme (univ.filter (·.val < 13)) (univ.filter fun i => 8 ≤ i.val ∧ i.val < 19)
  ({12, 0, 1, 13, 20, 21, 22, 23} : Finset (Fin 30)) (by decide) (by decide) (by decide) (by decide) (by decide)
  (by decide) (by decide)

end Evklid.Lekcije.MAT_TEK_SS.StetjeZBijekcijami
