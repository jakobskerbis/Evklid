/-
vir: content/lessons/MAT-SS-4/zaporedje-neodvisnih-poskusov.md
sha256: 635ed39d316c396ebe61bad2816b230b061085e3725c36fb1b01c5324903fe03
Model: izid n poskusov je `ω : Fin n → Bool` (true = uspeh); verjetnost poteka je produkt po poskusih (p za uspeh,
1 − p za neuspeh), to je predpostavka o neodvisnosti in stalnem p. `Ver p E` je vsota verjetnosti potekov v dogodku E,
`uspehi ω` je število uspehov. Iz tega je izpeljano: vsak poskus uspe z verjetnostjo p, različna poskusa sta neodvisna,
P(natanko k) = `Pn n k p` = C(n,k)·p^k·q^(n−k). Približki: napaka pod pol enote zadnjega mesta oziroma izpisane
števke pred »…«.
Ni v Leanu: stolpčni risbi (dokazane so prikazane vrednosti), simulacija »Ponavljanje neodvisnih poskusov«
(dokazano je le 16·3/8 = 6), primeri, ki niso zaporedje neodvisnih poskusov (vlečenje brez vračanja, »Preveri se 1«),
analogija z mešalno mizo (dokazano je C(5,4) = 5), navodila postopka in vrstni red v »Razvrsti korake«, Rokov zapis v
»Preveri se 3« (besedilo naloge; napaka je dokazana v razlagi), besedila nalog, vprašanja, točkovanje, stavek »več o tem
pri študiju statistike«.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_4.ZaporedjeNeodvisnihPoskusov

open Finset Filter

/-- Bernoullijeva formula: P_n(k) = C(n,k)·p^k·q^(n−k), q = 1 − p. -/
noncomputable def Pn (n k : ℕ) (p : ℝ) : ℝ := (Nat.choose n k : ℝ) * p ^ k * (1 - p) ^ (n - k)

/-! ## Razlaga 1 in 2 -/

/-- Število uspehov v poteku ω (true = uspeh). -/
def uspehi {n : ℕ} (ω : Fin n → Bool) : ℕ := #(univ.filter fun i => ω i = true)

/-- Verjetnost poteka: produkt po poskusih (neodvisnost), p za uspeh in 1 − p za neuspeh. -/
noncomputable def potek {n : ℕ} (p : ℝ) (ω : Fin n → Bool) : ℝ := ∏ i, if ω i = true then p else 1 - p

/-- Verjetnost dogodka E v n poskusih: vsota verjetnosti potekov, ki so v E. -/
noncomputable def Ver {n : ℕ} (p : ℝ) (E : (Fin n → Bool) → Prop) [DecidablePred E] : ℝ :=
  ∑ ω ∈ univ.filter E, potek p ω

/-- Število uspehov je največ n.
pomozno -/
theorem uspehi_le {n : ℕ} (ω : Fin n → Bool) : uspehi ω ≤ n := by
  simpa [uspehi] using card_filter_le (univ : Finset (Fin n)) (fun i => ω i = true)

/-- Zakaj se tega učimo: v 8 od 10 poskusov je delež uspehov 8/10 = 0,8.
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#maja-p
besedilo: »v $8$ od $10$ poskusov, zato vzame verjetnost $p = 0{,}8$« -/
theorem maja_p : (8 : ℝ) / 10 = 0.8 := by norm_num

/-- Razlaga 2: vsak potek s k uspehi ima verjetnost p^k·q^(n−k), q = 1 − p.
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#potek-verjetnost
besedilo: »vsak potek s $k$ uspehi ima verjetnost $p^k q^{n-k}$, kjer je $q = 1 - p$« -/
theorem potek_verjetnost {n : ℕ} (k : ℕ) (p : ℝ) (ω : Fin n → Bool) (h : uspehi ω = k) :
    potek p ω = p ^ k * (1 - p) ^ (n - k) := by
  unfold potek uspehi at *
  rw [prod_ite, prod_const, prod_const, h, filter_not, card_sdiff_of_subset (filter_subset _ _), h, card_univ,
    Fintype.card_fin]
example := potek_verjetnost 2 0.8 (![true, true, false]) (by decide)

/-- Število potekov z natanko k uspehi je C(n, k).
pomozno -/
theorem stevilo_potekov (n k : ℕ) : #(univ.filter fun ω : Fin n → Bool => uspehi ω = k) = Nat.choose n k := by
  rw [show Nat.choose n k = #((univ : Finset (Fin n)).powersetCard k) by simp]
  refine card_nbij' (fun ω => univ.filter fun i => ω i = true) (fun s i => decide (i ∈ s)) ?_ ?_ ?_ ?_
  · intro ω h; simpa [uspehi, mem_powersetCard] using (mem_filter.mp h).2
  · intro s h; exact mem_filter.mpr ⟨Finset.mem_univ _, by simpa [uspehi] using (mem_powersetCard.mp h).2⟩
  · intro ω _; ext i; simp
  · intro s _; ext i; simp

/-- Razlaga 3 in Povzetek: Bernoullijeva formula, izpeljana iz potekov: verjetnost dogodka »natanko k uspehov v n poskusih«
je C(n,k)·p^k·q^(n−k).
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#bernoulli
besedilo: »$P_n(k) = \binom{n}{k}p^k q^{n-k}$« -/
theorem bernoulli (n k : ℕ) (p q : ℝ) (hq : q = 1 - p) :
    Ver p (fun ω : Fin n → Bool => uspehi ω = k) = (Nat.choose n k : ℝ) * p ^ k * q ^ (n - k) := by
  unfold Ver
  rw [sum_congr rfl fun ω h => potek_verjetnost k p ω (mem_filter.mp h).2, sum_const, stevilo_potekov, nsmul_eq_mul, hq,
    mul_assoc]
example := bernoulli 5 4 0.8 0.2 (by norm_num)

/-- Bernoullijeva formula z oznako Pn.
pomozno -/
theorem Ver_natanko (n k : ℕ) (p : ℝ) : Ver p (fun ω : Fin n → Bool => uspehi ω = k) = Pn n k p :=
  bernoulli n k p _ rfl

/-- Verjetnost, da je število uspehov v množici K, je vsota P_n(k) po k ∈ K.
pomozno -/
theorem Ver_mnozica {n : ℕ} (K : Finset ℕ) (p : ℝ) (E : (Fin n → Bool) → Prop) [DecidablePred E]
    (h : ∀ ω, E ω ↔ uspehi ω ∈ K) : Ver p E = ∑ k ∈ K, Pn n k p := by
  unfold Ver
  rw [← sum_fiberwise_of_maps_to (t := K) (g := uspehi) fun ω hω => (h ω).mp (mem_filter.mp hω).2]
  refine sum_congr rfl fun k hk => ?_
  rw [← Ver_natanko, Ver, filter_filter]
  refine sum_congr (filter_congr fun ω _ => ?_) fun _ _ => rfl
  rw [h]; exact ⟨And.right, fun e => ⟨e ▸ hk, e⟩⟩

/-- Verjetnost dogodka »v vseh poskusih iz S uspeh« je p^|S|.
pomozno -/
theorem Ver_vsi {n : ℕ} (p : ℝ) (S : Finset (Fin n)) : Ver p (fun ω : Fin n → Bool => ∀ i ∈ S, ω i = true) = p ^ #S := by
  have h := prod_univ_sum (fun _ : Fin n => (univ : Finset Bool))
    fun i b => if i ∈ S ∧ b = false then (0 : ℝ) else if b = true then p else 1 - p
  rw [Fintype.piFinset_univ] at h
  have e (i : Fin n) : ∑ b : Bool, (if i ∈ S ∧ b = false then (0 : ℝ) else if b = true then p else 1 - p) =
      if i ∈ S then p else 1 := by by_cases hi : i ∈ S <;> simp [hi]
  simp only [e] at h
  rw [prod_ite_mem, univ_inter, prod_const] at h
  rw [h, Ver, sum_filter]
  refine sum_congr rfl fun ω _ => ?_
  split_ifs with hω
  · refine prod_congr rfl fun i _ => ?_
    by_cases hi : i ∈ S <;> simp [hi]
    simp [hω i hi]
  · push Not at hω
    obtain ⟨i, hi, hi'⟩ := hω
    exact (prod_eq_zero (mem_univ i) (by simp [hi, hi'])).symm

/-- Dogodek E razpade na del, kjer je F, in del, kjer F ni.
pomozno -/
theorem Ver_razpad {n : ℕ} (p : ℝ) (E F : (Fin n → Bool) → Prop) [DecidablePred E] [DecidablePred F] :
    Ver p E = Ver p (fun ω => E ω ∧ F ω) + Ver p (fun ω => E ω ∧ ¬ F ω) := by
  unfold Ver
  rw [← sum_filter_add_sum_filter_not (univ.filter E) F, filter_filter, filter_filter]

/-- Vsota verjetnosti vseh potekov je 1.
pomozno -/
theorem Ver_vse (n : ℕ) (p : ℝ) : Ver p (fun _ : Fin n → Bool => True) = 1 := by
  have := Ver_vsi p (∅ : Finset (Fin n)); simpa using this

/-- Nasprotni dogodek: P(ne E) = 1 − P(E).
pomozno -/
theorem Ver_ne {n : ℕ} (p : ℝ) (E : (Fin n → Bool) → Prop) [DecidablePred E] :
    Ver p (fun ω => ¬ E ω) = 1 - Ver p E := by
  have h := Ver_razpad p (fun _ : Fin n → Bool => True) E
  simp only [true_and] at h
  rw [Ver_vse] at h; linarith

/-- Razlaga 3: verjetnost, da se A zgodi v i-ti ponovitvi, je p, enaka za vsak i.
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#p-vsakic
besedilo: »in $P(A) = p$ je pri vsaki ponovitvi enaka« -/
theorem p_vsakic {n : ℕ} (p : ℝ) (i : Fin n) : Ver p (fun ω : Fin n → Bool => ω i = true) = p := by
  simpa using Ver_vsi p {i}

/-- Povzetek: v vsaki ponovitvi je verjetnost uspeha p, neuspeha pa q = 1 − p.
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#p-in-q
besedilo: »$P(A) = p$ je vsakič enaka, $q = 1 - p$;« -/
theorem p_in_q {n : ℕ} (p : ℝ) (i : Fin n) : Ver p (fun ω : Fin n → Bool => ω i = true) = p ∧
    Ver p (fun ω : Fin n → Bool => ω i = false) = 1 - p := by
  refine ⟨p_vsakic p i, ?_⟩
  have h := Ver_ne p (fun ω : Fin n → Bool => ω i = true)
  simp only [Bool.not_eq_true, p_vsakic] at h; exact h

/-- Ponovitev: verjetnost neuspeha je q = 1 − p (in p + q = 1).
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#q-formula
besedilo: »$q = 1 - p$ (na pamet)« -/
theorem q_formula {n : ℕ} (p q : ℝ) (i : Fin n) (hq : Ver p (fun ω : Fin n → Bool => ω i = false) = q) :
    q = 1 - p ∧ p + q = 1 := by
  have := (p_in_q p i).2; constructor <;> linarith
example := q_formula 0.8 0.2 (0 : Fin 3) (by rw [(p_in_q _ _).2]; norm_num)

/-- Ustno vprašanje 1: v vsaki ponovitvi je P(A) = p; različna poskusa sta neodvisna: verjetnost, da uspeta oba, je produkt
verjetnosti, in izid i-tega poskusa ne spremeni verjetnosti pri j-tem (P(j in i)/P(i) = P(j in ne i)/P(ne i) = p).
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#neodvisna-poskusa
besedilo: »verjetnost $P(A) = p$ je vsakič enaka. Poskusi so neodvisni, kar pomeni, da izid enega poskusa ne spremeni verjetnosti pri drugem.« -/
theorem neodvisna_poskusa {n : ℕ} (p : ℝ) (h0 : 0 < p) (h1 : p < 1) (i j : Fin n) (hij : i ≠ j) :
    Ver p (fun ω : Fin n → Bool => ω i = true) = p ∧ Ver p (fun ω : Fin n → Bool => ω j = true) = p ∧
    Ver p (fun ω : Fin n → Bool => ω j = true ∧ ω i = true) = p * p ∧
    Ver p (fun ω : Fin n → Bool => ω j = true ∧ ω i = true) / Ver p (fun ω : Fin n → Bool => ω i = true) = p ∧
    Ver p (fun ω : Fin n → Bool => ω j = true ∧ ω i = false) / Ver p (fun ω : Fin n → Bool => ω i = false) = p := by
  have a : Ver p (fun ω : Fin n → Bool => ω j = true ∧ ω i = true) = p * p := by
    have := Ver_vsi p {j, i}
    rw [card_pair hij.symm, sq] at this
    simpa using this
  have b := Ver_razpad p (fun ω : Fin n → Bool => ω j = true) (fun ω => ω i = true)
  simp only [Bool.not_eq_true, p_vsakic, a] at b
  refine ⟨p_vsakic p i, p_vsakic p j, a, ?_, ?_⟩
  · rw [a, p_vsakic]; field_simp
  · rw [(p_in_q p i).2, div_eq_iff (by linarith)]; linarith
example := neodvisna_poskusa 0.8 (by norm_num) (by norm_num) (0 : Fin 3) 1 (by decide)

/-- Razlaga 1: P(Z) = 0,8, P(N) = 0,2; poteki z natanko dvema uspehoma so natanko ZZN, ZNZ, NZZ (trije).
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#trije-nacini
besedilo: »$P(Z) = 0{,}8$, $P(N) = 0{,}2$. Natanko dva uspeha se lahko zgodita na tri načine« -/
theorem trije_nacini : (∀ i : Fin 3, Ver 0.8 (fun ω : Fin 3 → Bool => ω i = true) = 0.8 ∧
      Ver 0.8 (fun ω : Fin 3 → Bool => ω i = false) = 0.2) ∧
    (univ.filter fun ω : Fin 3 → Bool => uspehi ω = 2) = {![true, true, false], ![true, false, true], ![false, true, true]} ∧
    #(univ.filter fun ω : Fin 3 → Bool => uspehi ω = 2) = 3 := by
  refine ⟨fun i => ⟨p_vsakic _ i, by rw [(p_in_q _ i).2]; norm_num⟩, by decide, by decide⟩

/-- Tabela: potek ZZN ima verjetnost 0,8·0,8·0,2 = 0,128.
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#potek-zzn
besedilo: »$ZZN$ | $0{,}8 \cdot 0{,}8 \cdot 0{,}2 = 0{,}128$« -/
theorem potek_ZZN : potek 0.8 ![true, true, false] = 0.8 * 0.8 * 0.2 ∧ (0.8 : ℝ) * 0.8 * 0.2 = 0.128 := by
  constructor <;> norm_num [potek, Fin.prod_univ_succ]

/-- Tabela: potek ZNZ ima verjetnost 0,8·0,2·0,8 = 0,128.
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#potek-znz
besedilo: »$ZNZ$ | $0{,}8 \cdot 0{,}2 \cdot 0{,}8 = 0{,}128$« -/
theorem potek_ZNZ : potek 0.8 ![true, false, true] = 0.8 * 0.2 * 0.8 ∧ (0.8 : ℝ) * 0.2 * 0.8 = 0.128 := by
  constructor <;> norm_num [potek, Fin.prod_univ_succ]

/-- Tabela: potek NZZ ima verjetnost 0,2·0,8·0,8 = 0,128.
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#potek-nzz
besedilo: »$NZZ$ | $0{,}2 \cdot 0{,}8 \cdot 0{,}8 = 0{,}128$« -/
theorem potek_NZZ : potek 0.8 ![false, true, true] = 0.2 * 0.8 * 0.8 ∧ (0.2 : ℝ) * 0.8 * 0.8 = 0.128 := by
  constructor <;> norm_num [potek, Fin.prod_univ_succ]

/-- Razlaga 1: poteki ZZN, ZNZ, NZZ imajo verjetnost 0,8·0,8·0,2 = 0,8·0,2·0,8 = 0,2·0,8·0,8 = 0,128,
skupaj 3·0,128 = 0,384 = P₃(2).
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#razlaga1
besedilo: »Poteki se med seboj izključujejo, zato jih seštejemo: $3 \cdot 0{,}128 = 0{,}384$.« -/
theorem razlaga1 :
    (0.8 : ℝ) * 0.8 * 0.2 = 0.128 ∧ (0.8 : ℝ) * 0.2 * 0.8 = 0.128 ∧ (0.2 : ℝ) * 0.8 * 0.8 = 0.128 ∧
    (3 : ℝ) * 0.128 = 0.384 ∧ Pn 3 2 0.8 = 0.384 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, ?_⟩
  unfold Pn; rw [show Nat.choose 3 2 = 3 by decide]; norm_num

/-- Razlaga 2 in Ustno vprašanje 2 (izpeljava): potek je množica s uspešnih poskusov med n; potek ima
verjetnost (∏ p po s)·(∏ q po ostalih) = p^k·q^(n−k), potekov s k uspehi je C(n,k), vsota je C(n,k)·p^k·q^(n−k).
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#vsota-potekov
besedilo: »Poteki so med seboj nezdružljivi, zato njihove verjetnosti seštejemo in dobimo $P_n(k) = \binom{n}{k}p^k q^{n-k}$.« -/
theorem vsota_potekov {R : Type*} [CommSemiring R] (n k : ℕ) (p q : R) :
    ∑ s ∈ (univ : Finset (Fin n)).powersetCard k, (∏ _i ∈ s, p) * ∏ _i ∈ univ \ s, q =
      (Nat.choose n k : R) * p ^ k * q ^ (n - k) := by
  calc ∑ s ∈ (univ : Finset (Fin n)).powersetCard k, (∏ _i ∈ s, p) * ∏ _i ∈ univ \ s, q
      = ∑ _s ∈ (univ : Finset (Fin n)).powersetCard k, p ^ k * q ^ (n - k) := by
        refine sum_congr rfl fun s hs => ?_
        rw [mem_powersetCard] at hs
        rw [prod_const, prod_const, card_univ_sdiff, Fintype.card_fin, hs.2]
    _ = (Nat.choose n k : R) * p ^ k * q ^ (n - k) := by
        rw [sum_const, card_powersetCard, card_univ, Fintype.card_fin, nsmul_eq_mul]; ring

/-- Bolj natančno: (p + q)ⁿ je vsota verjetnosti vseh potekov (vsak potek je produkt n neodvisnih faktorjev).
pomozno -/
theorem vsi_poteki {R : Type*} [CommSemiring R] (n : ℕ) (p q : R) :
    (p + q) ^ n = ∑ s ∈ (univ : Finset (Fin n)).powerset, (∏ _i ∈ s, p) * ∏ _i ∈ univ \ s, q := by
  rw [← prod_add, prod_const, card_univ, Fintype.card_fin]

/-- Razlaga 2: `C(3,2) = 3`.
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#trije-poteki
besedilo: »V primeru je $\binom{3}{2} = 3$.« -/
theorem trije_poteki : Nat.choose 3 2 = 3 := by decide

/-! ## Razlaga 4: vse verjetnosti skupaj -/

/-- Razlaga 4: pri n = 3 so možna števila uspehov 0, 1, 2, 3 (vse štiri možnosti); pri p = 0,8 so verjetnosti dogodkov
»natanko k uspehov« 0,008, 0,096, 0,384 in 0,512.
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#vse-stiri
besedilo: »Za $n = 3$ in $p = 0{,}8$ izračunamo vse štiri možnosti« -/
theorem vse_stiri : (∀ ω : Fin 3 → Bool, uspehi ω = 0 ∨ uspehi ω = 1 ∨ uspehi ω = 2 ∨ uspehi ω = 3) ∧
    Ver 0.8 (fun ω : Fin 3 → Bool => uspehi ω = 0) = 0.008 ∧ Ver 0.8 (fun ω : Fin 3 → Bool => uspehi ω = 1) = 0.096 ∧
    Ver 0.8 (fun ω : Fin 3 → Bool => uspehi ω = 2) = 0.384 ∧ Ver 0.8 (fun ω : Fin 3 → Bool => uspehi ω = 3) = 0.512 := by
  refine ⟨by decide, ?_, ?_, ?_, ?_⟩ <;> rw [Ver_natanko] <;> norm_num [Pn, Nat.choose]

/-- Razlaga 4 (risba): za n = 3, p = 0,8: P₃(0) = 0,008, P₃(1) = 0,096, P₃(2) = 0,384, P₃(3) = 0,512
(0,8 %, 9,6 %, 38,4 %, 51,2 %), vsota 1.
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#razlaga4
besedilo: »Vsota je $0{,}008 + 0{,}096 + 0{,}384 + 0{,}512 = 1$.« -/
theorem razlaga4 :
    Pn 3 0 0.8 = 0.008 ∧ Pn 3 1 0.8 = 0.096 ∧ Pn 3 2 0.8 = 0.384 ∧ Pn 3 3 0.8 = 0.512 ∧
    (0.008 : ℝ) + 0.096 + 0.384 + 0.512 = 1 ∧
    (0.2 : ℝ) ^ 3 + 3 * 0.8 * 0.2 ^ 2 + 3 * 0.8 ^ 2 * 0.2 + 0.8 ^ 3 = 1 := by
  unfold Pn
  rw [show Nat.choose 3 0 = 1 by decide, show Nat.choose 3 1 = 3 by decide, show Nat.choose 3 2 = 3 by decide,
    show Nat.choose 3 3 = 1 by decide]
  norm_num

/-- Razlaga 4: q³, 3pq², 3p²q, p³ so členi razvoja (q+p)³.
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#razvoj-tretja
besedilo: »Členi $q^3$, $3pq^2$, $3p^2q$, $p^3$ so natanko členi razvoja $(q+p)^3$ po binomskem izreku.« -/
theorem razvoj_tretja {R : Type*} [CommRing R] (p q : R) :
    (q + p) ^ 3 = q ^ 3 + 3 * p * q ^ 2 + 3 * p ^ 2 * q + p ^ 3 := by ring

/-- Razlaga 4, Povzetek, Ustno vprašanje 3, Bolj natančno: P_n(0) + … + P_n(n) = (q+p)ⁿ = 1ⁿ = 1.
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#vsota-ena
besedilo: »$$P_n(0) + P_n(1) + \dots + P_n(n) = (q+p)^n = 1^n = 1$$« -/
theorem vsota_ena (n : ℕ) (p : ℝ) : ∑ k ∈ range (n + 1), Pn n k p = 1 := by
  have h := add_pow p (1 - p) n
  rw [add_sub_cancel, one_pow] at h
  rw [h]
  refine sum_congr rfl fun k _ => ?_
  unfold Pn; ring

/-- Ponovitev: P_n(0) + … + P_n(n) = 1; to je verjetnost dogodka »zgodi se kateri koli potek« (vsi izidi).
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#vsota-povzetek
besedilo: »$P_n(0) + P_n(1) + \dots + P_n(n) = 1$« -/
theorem vsota_povzetek (n : ℕ) (p : ℝ) :
    ∑ k ∈ range (n + 1), Ver p (fun ω : Fin n → Bool => uspehi ω = k) = 1 ∧
    ∑ k ∈ range (n + 1), Pn n k p = Ver p (fun _ : Fin n → Bool => True) := by
  simp only [Ver_natanko]
  exact ⟨vsota_ena n p, by rw [vsota_ena, Ver_vse]⟩

/-- Razlaga 4 (simulacija): met kovanca, P₃(2) = C(3,2)·0,5²·0,5 = 3/8; v 16 serijah pričakujemo 16·3/8 = 6.
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#kovanec
besedilo: »pričakuješ približno $6$ takih serij, torej $3$ od $8$, kot napove $P_3(2) = \binom{3}{2} \cdot 0{,}5^2 \cdot 0{,}5 = \frac{3}{8}$« -/
theorem kovanec : Pn 3 2 0.5 = 3 / 8 ∧ (16 : ℝ) * (3 / 8) = 6 := by
  unfold Pn; rw [show Nat.choose 3 2 = 3 by decide]; norm_num

/-! ## Razlaga 5: »vsaj« in »največ« -/

/-- Razlaga 5: P(vsaj en uspeh) = 1 − P_n(0) = 1 − qⁿ.
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#vsaj-en
besedilo: »$$P(\text{vsaj en uspeh}) = 1 - P_n(0) = 1 - q^n$$« -/
theorem vsaj_en (n : ℕ) (p : ℝ) : 1 - Pn n 0 p = 1 - (1 - p) ^ n := by simp [Pn]

/-- Dogodek »vsaj en uspeh« v n poskusih ima verjetnost 1 − q^n.
pomozno -/
theorem Ver_vsaj_en (n : ℕ) (p : ℝ) : Ver p (fun ω : Fin n → Bool => 1 ≤ uspehi ω) = 1 - Pn n 0 p := by
  rw [← Ver_natanko, ← Ver_ne]
  exact sum_congr (filter_congr fun ω _ => by omega) fun _ _ => rfl

/-- Verjetnost dogodka »vsaj dva uspeha« je 1 − P_n(0) − P_n(1).
pomozno -/
theorem Ver_vsaj_dva (n : ℕ) (p : ℝ) : Ver p (fun ω : Fin n → Bool => 2 ≤ uspehi ω) = 1 - Pn n 0 p - Pn n 1 p := by
  have h := Ver_ne p (fun ω : Fin n → Bool => uspehi ω ≤ 1)
  rw [Ver_mnozica {0, 1} p (fun ω : Fin n → Bool => uspehi ω ≤ 1) fun ω => by simp; omega, sum_pair (by decide)] at h
  rw [sub_sub, ← h]
  exact sum_congr (filter_congr fun ω _ => by omega) fun _ _ => rfl

/-- Razlaga 5: nasprotni dogodek dogodka »vsaj 2« je »največ 1«: P(k ≥ 2) = 1 − P_n(0) − P_n(1).
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#vsaj-dva
besedilo: »Podobno je nasprotni dogodek dogodka »vsaj $2$« dogodek »največ $1$«, torej $k = 0$ ali $k = 1$.« -/
theorem vsaj_dva (n : ℕ) (hn : 1 ≤ n) (p : ℝ) :
    ∑ k ∈ Ico 2 (n + 1), Pn n k p = 1 - Pn n 0 p - Pn n 1 p := by
  have h := vsota_ena n p
  rw [range_eq_Ico, ← sum_Ico_consecutive _ (Nat.zero_le 1) (by omega : 1 ≤ n + 1),
    ← sum_Ico_consecutive _ (by norm_num : 1 ≤ 2) (by omega : 2 ≤ n + 1)] at h
  simp only [Nat.Ico_succ_singleton, sum_singleton] at h
  linarith

/-- Predpostavka trditve `vsaj_dva` se da izpolniti. -/
example : 1 ≤ 4 := by norm_num

/-- Predpostavke trditve `vsaj_dva` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : 1 ≤ 4 := by norm_num
  vsaj_dva (hn := w)

/-- Razlaga 5, »Premisli«: pri 0 ≤ q < 1 gre 1 − qⁿ proti 1, ko n raste.
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#vsaj-en-limita
besedilo: »Ker je $0 < q < 1$, postaja $q^n$ vse manjši, $1 - q^n$ pa se približuje $1$.« -/
theorem vsaj_en_limita (q : ℝ) (h0 : 0 ≤ q) (h1 : q < 1) :
    Tendsto (fun n : ℕ => 1 - q ^ n) atTop (nhds 1) := by
  simpa using (tendsto_const_nhds (x := (1 : ℝ))).sub (tendsto_pow_atTop_nhds_zero_of_lt_one h0 h1)

/-- Predpostavke trditve `vsaj_en_limita` se dajo izpolniti. -/
example : (0 : ℝ) ≤ 0.7 ∧ (0.7 : ℝ) < 1 := by norm_num

/-! ## Rešeni primeri -/

/-- Predpostavke trditve `vsaj_en_limita` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0 : ℝ) ≤ 0.7 ∧ (0.7 : ℝ) < 1 := by norm_num
  vsaj_en_limita (h0 := w.1) (h1 := w.2)

/-- Primer 1, korak 2: potek ZZZN ima verjetnost 0,9³·0,1 = 0,0729.
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#primer1-korak2
besedilo: »En potek, na primer $ZZZN$, ima verjetnost $0{,}9^3 \cdot 0{,}1 = 0{,}0729$.« -/
theorem primer1_korak2 : potek 0.9 ![true, true, true, false] = 0.9 ^ 3 * 0.1 ∧ (0.9 : ℝ) ^ 3 * 0.1 = 0.0729 := by
  constructor <;> norm_num [potek, Fin.prod_univ_succ]

/-- Primer 1, korak 3: poteki s tremi uspehi so natanko NZZZ, ZNZZ, ZZNZ, ZZZN (en neuspeh na katerem koli od 4 mest):
C(4,3) = 4.
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#primer1-korak3
besedilo: »Pokvarjeni poskus je lahko kateri koli od štirih: $\binom{4}{3} = 4$.« -/
theorem primer1_korak3 : (univ.filter fun ω : Fin 4 → Bool => uspehi ω = 3) =
      univ.image (fun i : Fin 4 => fun j => decide (j ≠ i)) ∧
    #(univ.filter fun ω : Fin 4 → Bool => uspehi ω = 3) = Nat.choose 4 3 ∧ Nat.choose 4 3 = 4 := by decide +kernel

/-- Primer 1: en potek ZZZN ima 0,9³·0,1 = 0,0729, `C(4,3) = 4`, P₄(3) = 4·0,0729 = 0,2916 ≈ 0,29.
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#primer1
besedilo: »$P_4(3) = 4 \cdot 0{,}0729 = 0{,}2916$.« -/
theorem primer1 :
    (0.9 : ℝ) ^ 3 * 0.1 = 0.0729 ∧ Nat.choose 4 3 = 4 ∧ |(0.2916 : ℝ) - 0.29| < 0.005 ∧
    Pn 4 3 0.9 = 0.2916 := by
  refine ⟨by norm_num, by decide, by norm_num [abs_lt], ?_⟩
  calc Pn 4 3 0.9 = 4 * ((0.9 : ℝ) ^ 3 * 0.1) := by
        unfold Pn; rw [show Nat.choose 4 3 = 4 by decide]; norm_num
    _ = 4 * 0.0729 := by norm_num
    _ = 0.2916 := by norm_num

/-- Primer 2, formuli: P(vsaj 1) = 1 − P₆(0), P(največ 1) = P₆(0) + P₆(1) (za vsak p).
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#primer2-formuli
besedilo: »$P(\text{vsaj } 1) = 1 - P_6(0)$, $P(\text{največ } 1) = P_6(0) + P_6(1)$« -/
theorem primer2_formuli (p : ℝ) : Ver p (fun ω : Fin 6 → Bool => 1 ≤ uspehi ω) = 1 - Pn 6 0 p ∧
    Ver p (fun ω : Fin 6 → Bool => uspehi ω ≤ 1) = Pn 6 0 p + Pn 6 1 p :=
  ⟨Ver_vsaj_en 6 p, by rw [Ver_mnozica {0, 1} p _ fun ω => by simp; omega, sum_pair (by decide)]⟩

/-- Primer 2, korak 1: P₆(0) = (5/6)⁶ ≈ 0,3349.
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#primer2-korak1
besedilo: »Nobenega ne ugane: $P_6(0) = \left(\frac{5}{6}\right)^6 \approx 0{,}3349$.« -/
theorem primer2_korak1 : Ver (1 / 6) (fun ω : Fin 6 → Bool => uspehi ω = 0) = (5 / 6) ^ 6 ∧
    |((5 : ℝ) / 6) ^ 6 - 0.3349| < 0.00005 := by
  refine ⟨by rw [Ver_natanko]; norm_num [Pn], by norm_num [abs_lt]⟩

/-- Primer 2, korak 2: P(vsaj 1) = 1 − (5/6)⁶; račun z zaokroženo vrednostjo 1 − 0,3349 = 0,6651 je na 4 mesta točen.
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#primer2-korak2
besedilo: »»Vsaj en« je nasprotni dogodek: $1 - 0{,}3349 = 0{,}6651$.« -/
theorem primer2_korak2 : Ver (1 / 6) (fun ω : Fin 6 → Bool => 1 ≤ uspehi ω) = 1 - (5 / 6) ^ 6 ∧
    (1 : ℝ) - 0.3349 = 0.6651 ∧ |(1 : ℝ) - (5 / 6) ^ 6 - 0.6651| < 0.00005 := by
  refine ⟨by rw [Ver_vsaj_en]; norm_num [Pn], by norm_num, by norm_num [abs_lt]⟩

/-- Primer 2, korak 3: P₆(1) = 6·(1/6)·(5/6)⁵ ≈ 0,4019.
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#primer2-korak3
besedilo: »Natanko enega: $P_6(1) = 6 \cdot \frac{1}{6} \cdot \left(\frac{5}{6}\right)^5 \approx 0{,}4019$.« -/
theorem primer2_korak3 : Ver (1 / 6) (fun ω : Fin 6 → Bool => uspehi ω = 1) = 6 * (1 / 6) * (5 / 6) ^ 5 ∧
    |(6 : ℝ) * (1 / 6) * (5 / 6) ^ 5 - 0.4019| < 0.00005 := by
  refine ⟨by rw [Ver_natanko]; norm_num [Pn], by norm_num [abs_lt]⟩

/-- Primer 2, korak 4: »največ en« je 0 ali 1 uspeh; 0,3349 + 0,4019 = 0,7368, kar je na 4 mesta točna verjetnost.
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#primer2-korak4
besedilo: »»Največ en« pomeni $0$ ali $1$: $0{,}3349 + 0{,}4019 = 0{,}7368$.« -/
theorem primer2_korak4 : (∀ ω : Fin 6 → Bool, uspehi ω ≤ 1 ↔ uspehi ω = 0 ∨ uspehi ω = 1) ∧
    (0.3349 : ℝ) + 0.4019 = 0.7368 ∧ |Ver (1 / 6) (fun ω : Fin 6 → Bool => uspehi ω ≤ 1) - 0.7368| < 0.00005 := by
  refine ⟨fun ω => by omega, by norm_num, ?_⟩
  rw [(primer2_formuli _).2]; norm_num [Pn, abs_lt]

/-- Primer 2: P₆(0) = (5/6)⁶ ≈ 0,3349, 1 − 0,3349 = 0,6651, P₆(1) = 6·(1/6)·(5/6)⁵ ≈ 0,4019,
0,3349 + 0,4019 = 0,7368; točni vrednosti 1 − P₆(0) ≈ 0,665 in P₆(0) + P₆(1) ≈ 0,737.
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#primer2
besedilo: »Odgovor: vsaj enega ugane z verjetnostjo približno $0{,}665$, največ enega pa z verjetnostjo približno $0{,}737$.« -/
theorem primer2 :
    Pn 6 0 (1 / 6) = (5 / 6) ^ 6 ∧ 0.33485 ≤ ((5 : ℝ) / 6) ^ 6 ∧ ((5 : ℝ) / 6) ^ 6 < 0.33495 ∧
    (1 : ℝ) - 0.3349 = 0.6651 ∧
    Pn 6 1 (1 / 6) = 6 * (1 / 6) * (5 / 6) ^ 5 ∧
    0.40185 ≤ (6 : ℝ) * (1 / 6) * (5 / 6) ^ 5 ∧ (6 : ℝ) * (1 / 6) * (5 / 6) ^ 5 < 0.40195 ∧
    (0.3349 : ℝ) + 0.4019 = 0.7368 ∧
    0.6645 ≤ 1 - Pn 6 0 (1 / 6) ∧ 1 - Pn 6 0 (1 / 6) < 0.6655 ∧
    0.7365 ≤ Pn 6 0 (1 / 6) + Pn 6 1 (1 / 6) ∧ Pn 6 0 (1 / 6) + Pn 6 1 (1 / 6) < 0.7375 := by
  have h0 : Pn 6 0 (1 / 6) = (5 / 6) ^ 6 := by unfold Pn; norm_num
  have h1 : Pn 6 1 (1 / 6) = 6 * (1 / 6) * (5 / 6) ^ 5 := by
    unfold Pn; rw [show Nat.choose 6 1 = 6 by decide]; norm_num
  rw [h0, h1]
  norm_num

/-- Pogoste napake: »vsaj en« ni n·p: 6·(1/6) = 1 bi bila gotovost, pri 10 ugibanjih 10/6 > 1.
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#napaka-np
besedilo: »Pri $6$ ugibanjih s $p = \frac{1}{6}$ bi to dalo $1$, torej gotovost, kar ni res. Pri $10$ ugibanjih bi verjetnost presegla $1$. Pravilno: $1 - q^n$.« -/
theorem napaka_np : (6 : ℝ) * (1 / 6) = 1 ∧ (1 : ℝ) < 10 * (1 / 6) ∧ 1 - Pn 6 0 (1 / 6) < 1 := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  unfold Pn; norm_num

/-- Primer 3, formula: »vsaj en čist posnetek med n z verjetnostjo vsaj 0,95« pomeni 1 − q^n ≥ 0,95, q = 1 − p.
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#primer3-formula
besedilo: »$1 - q^n \ge 0{,}95$« -/
theorem primer3_formula (n : ℕ) (p q : ℝ) (hq : q = 1 - p) :
    0.95 ≤ Ver p (fun ω : Fin n → Bool => 1 ≤ uspehi ω) ↔ 1 - q ^ n ≥ 0.95 := by
  rw [Ver_vsaj_en, vsaj_en, hq]
example := primer3_formula 9 0.3 0.7 (by norm_num)

/-- Primer 3, korak 2: 1 − 0,7ⁿ ≥ 0,95 ⇔ 0,7ⁿ ≤ 0,05.
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#primer3-korak2
besedilo: »Pogoj $1 - 0{,}7^n \ge 0{,}95$ preoblikujemo v $0{,}7^n \le 0{,}05$.« -/
theorem primer3_korak2 (x : ℝ) : 1 - x ≥ 0.95 ↔ x ≤ 0.05 := by
  constructor <;> intro h <;> norm_num at * <;> linarith

/-- Primer 3, korak 3: ln 0,7 < 0, zato se pri deljenju znak obrne: 0,7ˣ ≤ 0,05 ⇔ x ≥ ln 0,05 / ln 0,7 (realni x).
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#primer3-logaritem
besedilo: »Ker je $\ln 0{,}7 < 0$, se znak neenakosti obrne: $n \ge \frac{\ln 0{,}05}{\ln 0{,}7} \approx 8{,}40$.« -/
theorem primer3_logaritem (x : ℝ) :
    Real.log 0.7 < 0 ∧ ((0.7 : ℝ) ^ x ≤ 0.05 ↔ Real.log 0.05 / Real.log 0.7 ≤ x) := by
  have hl : Real.log 0.7 < 0 := Real.log_neg (by norm_num) (by norm_num)
  refine ⟨hl, ?_⟩
  rw [← Real.log_le_log_iff (Real.rpow_pos_of_pos (by norm_num) x) (by norm_num), Real.log_rpow (by norm_num),
    div_le_iff_of_neg hl]

set_option exponentiation.threshold 2000 in
/-- Primer 3, korak 3: ln 0,05 / ln 0,7 ≈ 8,40, dokazano kot 8,395 < ln 0,05 / ln 0,7 < 8,405
(primerjava potenc 0,05²⁰⁰ s 0,7¹⁶⁷⁹ in 0,7¹⁶⁸¹).
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#primer3-priblizek
besedilo: »$n \ge \frac{\ln 0{,}05}{\ln 0{,}7} \approx 8{,}40$« -/
theorem primer3_priblizek :
    8.395 < Real.log 0.05 / Real.log 0.7 ∧ Real.log 0.05 / Real.log 0.7 < 8.405 := by
  have hl : Real.log 0.7 < 0 := Real.log_neg (by norm_num) (by norm_num)
  refine ⟨?_, ?_⟩
  · rw [lt_div_iff_of_neg hl]
    have : (200 : ℝ) * Real.log 0.05 < 1679 * Real.log 0.7 := by
      have e1 := Real.log_pow (0.05 : ℝ) 200
      have e2 := Real.log_pow (0.7 : ℝ) 1679
      push_cast at e1 e2
      rw [← e1, ← e2]
      exact Real.log_lt_log (by positivity) (by norm_num)
    linarith
  · rw [div_lt_iff_of_neg hl]
    have : (1681 : ℝ) * Real.log 0.7 < 200 * Real.log 0.05 := by
      have e1 := Real.log_pow (0.7 : ℝ) 1681
      have e2 := Real.log_pow (0.05 : ℝ) 200
      push_cast at e1 e2
      rw [← e1, ← e2]
      exact Real.log_lt_log (by positivity) (by norm_num)
    linarith

/-- Primer 3, korak 4: 1 − 0,7⁸ ≈ 0,942 < 0,95 in 1 − 0,7⁹ ≈ 0,960 ≥ 0,95.
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#primer3-preizkus
besedilo: »Preizkus: pri $n = 8$ je $1 - 0{,}7^8 \approx 0{,}942$, premalo; pri $n = 9$ je $1 - 0{,}7^9 \approx 0{,}960$.« -/
theorem primer3_preizkus :
    0.9415 ≤ (1 : ℝ) - 0.7 ^ 8 ∧ (1 : ℝ) - 0.7 ^ 8 < 0.9425 ∧ (1 : ℝ) - 0.7 ^ 8 < 0.95 ∧
    0.9595 ≤ (1 : ℝ) - 0.7 ^ 9 ∧ (1 : ℝ) - 0.7 ^ 9 < 0.9605 ∧ (0.95 : ℝ) ≤ 1 - 0.7 ^ 9 := by norm_num

/-- Primer 3, odgovor: za naravni n velja 1 − 0,7ⁿ ≥ 0,95 natanko tedaj, ko n ≥ 9 (najmanj 9 posnetkov).
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#primer3
besedilo: »Odgovor: posneti morajo najmanj $9$-krat.« -/
theorem primer3 (n : ℕ) : 1 - (0.7 : ℝ) ^ n ≥ 0.95 ↔ 9 ≤ n := by
  rw [primer3_korak2]
  constructor
  · intro h
    by_contra h'
    have hle : (0.7 : ℝ) ^ 8 ≤ 0.7 ^ n := pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
    norm_num at hle h
    linarith
  · intro h
    have hle : (0.7 : ℝ) ^ n ≤ 0.7 ^ 9 := pow_le_pow_of_le_one (by norm_num) (by norm_num) h
    norm_num at hle ⊢
    linarith

/-- Primer 4, korak 1: v 5 poskusih »vsaj štirikrat« pomeni 4 ali 5 uspehov, P = P₅(4) + P₅(5).
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#primer4-korak1
besedilo: »»Vsaj štirikrat« pomeni $k = 4$ ali $k = 5$; členov sta le dva, zato ju seštejemo neposredno.« -/
theorem primer4_korak1 (p : ℝ) : (∀ ω : Fin 5 → Bool, 4 ≤ uspehi ω ↔ uspehi ω = 4 ∨ uspehi ω = 5) ∧
    Ver p (fun ω : Fin 5 → Bool => 4 ≤ uspehi ω) = Pn 5 4 p + Pn 5 5 p := by
  have h (ω : Fin 5 → Bool) : 4 ≤ uspehi ω ↔ uspehi ω = 4 ∨ uspehi ω = 5 := by have := uspehi_le ω; omega
  exact ⟨h, by rw [Ver_mnozica {4, 5} p _ fun ω => by simp [h], sum_pair (by decide)]⟩

/-- Primer 4, korak 2: P₅(4) = 5·0,8⁴·0,2 = 0,4096.
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#primer4-korak2
besedilo: »$P_5(4) = 5 \cdot 0{,}8^4 \cdot 0{,}2 = 0{,}4096$.« -/
theorem primer4_korak2 : Ver 0.8 (fun ω : Fin 5 → Bool => uspehi ω = 4) = 5 * 0.8 ^ 4 * 0.2 ∧
    (5 : ℝ) * 0.8 ^ 4 * 0.2 = 0.4096 := by
  refine ⟨by rw [Ver_natanko]; norm_num [Pn, Nat.choose], by norm_num⟩

/-- Pogoste napake: 0,8²·0,2 = 0,128 je verjetnost enega poteka (ZZN), ne dogodka »natanko dva uspeha« (0,384);
potekov s k uspehi je C(n, k).
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#napaka-binomski
besedilo: »Kdor izračuna samo $0{,}8^2 \cdot 0{,}2 = 0{,}128$, je preštel en potek, na primer $ZZN$. Natanko $k$ uspehov se lahko razporedi na $\binom{n}{k}$ načinov; vse moraš šteti.« -/
theorem napaka_binomski : (0.8 : ℝ) ^ 2 * 0.2 = 0.128 ∧ potek 0.8 ![true, true, false] = 0.128 ∧
    Ver 0.8 (fun ω : Fin 3 → Bool => uspehi ω = 2) ≠ 0.128 ∧
    ∀ n k : ℕ, #(univ.filter fun ω : Fin n → Bool => uspehi ω = k) = Nat.choose n k := by
  refine ⟨by norm_num, by rw [potek_ZZN.1, potek_ZZN.2], ?_, stevilo_potekov⟩
  rw [vse_stiri.2.2.2.1]; norm_num

/-- Primer 4: P₅(4) = 5·0,8⁴·0,2 = 0,4096, P₅(5) = 0,8⁵ = 0,32768, vsota 0,73728 ≈ 0,74 < 0,8.
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#primer4
besedilo: »$P_5(5) = 0{,}8^5 = 0{,}32768$, skupaj $0{,}4096 + 0{,}32768 = 0{,}73728$. Sprejmejo jo z verjetnostjo približno $0{,}74$, kar je opazno manj od $0{,}8$.« -/
theorem primer4 :
    Pn 5 4 0.8 = 5 * 0.8 ^ 4 * 0.2 ∧ (5 : ℝ) * 0.8 ^ 4 * 0.2 = 0.4096 ∧
    Pn 5 5 0.8 = 0.8 ^ 5 ∧ (0.8 : ℝ) ^ 5 = 0.32768 ∧ (0.4096 : ℝ) + 0.32768 = 0.73728 ∧
    |(0.73728 : ℝ) - 0.74| < 0.005 ∧ (0.73728 : ℝ) < 0.8 := by
  refine ⟨?_, by norm_num, ?_, by norm_num, by norm_num, by norm_num [abs_lt], by norm_num⟩
  · unfold Pn; rw [show Nat.choose 5 4 = 5 by decide]; norm_num
  · unfold Pn; norm_num

/-- Bolj natančno: dogodki X = 0, …, X = n so paroma nezdružljivi in zajemajo vse izide; X = k vsebuje C(n, k) potekov, vsak
ima verjetnost, ki je produkt k faktorjev p in n − k faktorjev q.
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#dogodki-x
besedilo: »Dogodki $X = 0$, $X = 1$, …, $X = n$ so paroma nezdružljivi in skupaj zajemajo vse izide. Dogodek $X = k$ je vsota $\binom{n}{k}$ nezdružljivih potekov; vsak potek je produkt $n$ neodvisnih dogodkov, $k$ z verjetnostjo $p$ in $n - k$ z verjetnostjo $q$.« -/
theorem dogodki_X (n : ℕ) (p : ℝ) :
    (∀ j k : ℕ, j ≠ k → Disjoint (univ.filter fun ω : Fin n → Bool => uspehi ω = j) (univ.filter fun ω => uspehi ω = k)) ∧
    (range (n + 1)).biUnion (fun k => univ.filter fun ω : Fin n → Bool => uspehi ω = k) = univ ∧
    (∀ k : ℕ, #(univ.filter fun ω : Fin n → Bool => uspehi ω = k) = Nat.choose n k) ∧
    ∀ ω : Fin n → Bool, potek p ω = p ^ uspehi ω * (1 - p) ^ (n - uspehi ω) := by
  refine ⟨fun j k h => ?_, ?_, stevilo_potekov n, fun ω => potek_verjetnost _ p ω rfl⟩
  · exact disjoint_filter.mpr fun ω _ e f => h (e.symm.trans f)
  · ext ω; simp [uspehi_le]
example := (dogodki_X 5 0.8).1 3 4 (by decide)

/-- Bolj natančno: P(X = k) = C(n,k)·p^k·q^(n−k), kjer je X = `uspehi`; dobljeno s seštevanjem po potekih.
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#bernoulli-x
besedilo: »$$P(X = k) = \binom{n}{k}p^k q^{n-k}$$« -/
theorem bernoulli_X (n k : ℕ) (p : ℝ) : ∑ ω ∈ univ.filter (fun ω : Fin n → Bool => uspehi ω = k), potek p ω =
    (Nat.choose n k : ℝ) * p ^ k * (1 - p) ^ (n - k) := Ver_natanko n k p

/-- Bolj natančno: n·p = 5·0,8 = 4 in P₅(4) = 0,4096 je največja od P₅(0), …, P₅(5).
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#najbolj-verjetna
besedilo: »Najbolj verjetna vrednost leži blizu $n \cdot p$: pri Maji je $5 \cdot 0{,}8 = 4$ in res je $P_5(4) = 0{,}4096$ največja od vseh verjetnosti $P_5(k)$.« -/
theorem najbolj_verjetna : (5 : ℝ) * 0.8 = 4 ∧ ∀ k ≤ 5, Pn 5 k 0.8 ≤ Pn 5 4 0.8 := by
  refine ⟨by norm_num, fun k hk => ?_⟩
  have h4 : Pn 5 4 0.8 = 0.4096 := by unfold Pn; rw [show Nat.choose 5 4 = 5 by decide]; norm_num
  rw [h4]
  interval_cases k <;> unfold Pn
  · norm_num
  · rw [show Nat.choose 5 1 = 5 by decide]; norm_num
  · rw [show Nat.choose 5 2 = 10 by decide]; norm_num
  · rw [show Nat.choose 5 3 = 10 by decide]; norm_num
  · rw [show Nat.choose 5 4 = 5 by decide]; norm_num
  · norm_num

/-- Predpostavka trditve `najbolj_verjetna` se da izpolniti (k = 3). -/
example := najbolj_verjetna.2 3 (by norm_num)

/-! ## Za maturo -/

/-- Naloga 1: n = 4, p = 2/3, q = 1/3; b) P₄(2) = 6·4/9·1/9 = 24/81 = 8/27; c) P₄(0) = (1/3)⁴ = 1/81,
1 − 1/81 = 80/81; d) P₄(3) = 4·8/27·1/3 = 32/81, P₄(4) = (2/3)⁴ = 16/81, vsota 48/81 = 16/27.
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#naloga1
besedilo: »Odgovor: a) $n = 4$, $p = \frac{2}{3}$, $q = \frac{1}{3}$, b) $\frac{8}{27}$, c) $\frac{80}{81}$, d) $\frac{16}{27}$.« -/
theorem naloga1 :
    (1 : ℝ) - 2 / 3 = 1 / 3 ∧
    Pn 4 2 (2 / 3) = 6 * (4 / 9) * (1 / 9) ∧ (6 : ℝ) * (4 / 9) * (1 / 9) = 24 / 81 ∧ (24 : ℝ) / 81 = 8 / 27 ∧
    Pn 4 0 (2 / 3) = (1 / 3) ^ 4 ∧ ((1 : ℝ) / 3) ^ 4 = 1 / 81 ∧ (1 : ℝ) - 1 / 81 = 80 / 81 ∧
    Pn 4 3 (2 / 3) = 4 * (8 / 27) * (1 / 3) ∧ (4 : ℝ) * (8 / 27) * (1 / 3) = 32 / 81 ∧
    Pn 4 4 (2 / 3) = (2 / 3) ^ 4 ∧ ((2 : ℝ) / 3) ^ 4 = 16 / 81 ∧
    (32 : ℝ) / 81 + 16 / 81 = 48 / 81 ∧ (48 : ℝ) / 81 = 16 / 27 := by
  refine ⟨by norm_num, ?_, by norm_num, by norm_num, ?_, by norm_num, by norm_num, ?_, by norm_num, ?_,
    by norm_num, by norm_num, by norm_num⟩
  · unfold Pn; rw [show Nat.choose 4 2 = 6 by decide]; norm_num
  · unfold Pn; norm_num
  · unfold Pn; rw [show Nat.choose 4 3 = 4 by decide]; norm_num
  · unfold Pn; norm_num

/-- Naloga 1 a): pri 4 strelih je verjetnost zadetka vsakič 2/3, zgrešitve pa q = 1 − 2/3 = 1/3.
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#naloga1-a
besedilo: »$n = 4$, $p = \frac{2}{3}$, $q = 1 - p = \frac{1}{3}$.« -/
theorem naloga1_a : (∀ i : Fin 4, Ver (2 / 3) (fun ω : Fin 4 → Bool => ω i = true) = 2 / 3 ∧
    Ver (2 / 3) (fun ω : Fin 4 → Bool => ω i = false) = 1 - 2 / 3) ∧ (1 : ℝ) - 2 / 3 = 1 / 3 :=
  ⟨fun i => p_in_q _ i, by norm_num⟩

/-- Naloga 1 b): P₄(2) = C(4,2)·(2/3)²·(1/3)² = 6·4/9·1/9 = 24/81 = 8/27.
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#naloga1-b
besedilo: »b) $P_4(2) = \binom{4}{2}\left(\frac{2}{3}\right)^2\left(\frac{1}{3}\right)^2 = 6 \cdot \frac{4}{9} \cdot \frac{1}{9} = \frac{24}{81} = \frac{8}{27}$.« -/
theorem naloga1_b : Ver (2 / 3) (fun ω : Fin 4 → Bool => uspehi ω = 2) = (Nat.choose 4 2 : ℝ) * (2 / 3) ^ 2 * (1 / 3) ^ 2 ∧
    (Nat.choose 4 2 : ℝ) * (2 / 3) ^ 2 * (1 / 3) ^ 2 = 6 * (4 / 9) * (1 / 9) ∧ (6 : ℝ) * (4 / 9) * (1 / 9) = 24 / 81 ∧
    (24 : ℝ) / 81 = 8 / 27 :=
  ⟨bernoulli 4 2 _ _ (by norm_num), by norm_num [Nat.choose], by norm_num, by norm_num⟩

/-- Naloga 1 c): P₄(0) = (1/3)⁴ = 1/81; »vsaj enkrat« je nasprotni dogodek, P = 1 − 1/81 = 80/81.
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#naloga1-c
besedilo: »c) Nasprotni dogodek je »nobenega zadetka«: $P_4(0) = \left(\frac{1}{3}\right)^4 = \frac{1}{81}$, zato je $P = 1 - \frac{1}{81} = \frac{80}{81}$.« -/
theorem naloga1_c : Ver (2 / 3) (fun ω : Fin 4 → Bool => uspehi ω = 0) = (1 / 3) ^ 4 ∧ ((1 : ℝ) / 3) ^ 4 = 1 / 81 ∧
    Ver (2 / 3) (fun ω : Fin 4 → Bool => 1 ≤ uspehi ω) = 1 - 1 / 81 ∧ (1 : ℝ) - 1 / 81 = 80 / 81 := by
  refine ⟨by rw [Ver_natanko]; norm_num [Pn], by norm_num, by rw [Ver_vsaj_en]; norm_num [Pn], by norm_num⟩

/-- Naloga 1 d): »vsaj trikrat« je k = 3 ali k = 4; P₄(3) = 4·8/27·1/3 = 32/81, P₄(4) = (2/3)⁴ = 16/81.
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#naloga1-d
besedilo: »d) »Vsaj trikrat« pomeni $k = 3$ ali $k = 4$: $P_4(3) = 4 \cdot \frac{8}{27} \cdot \frac{1}{3} = \frac{32}{81}$ in $P_4(4) = \left(\frac{2}{3}\right)^4 = \frac{16}{81}$.« -/
theorem naloga1_d : (∀ ω : Fin 4 → Bool, 3 ≤ uspehi ω ↔ uspehi ω = 3 ∨ uspehi ω = 4) ∧
    Ver (2 / 3) (fun ω : Fin 4 → Bool => uspehi ω = 3) = 4 * (8 / 27) * (1 / 3) ∧ (4 : ℝ) * (8 / 27) * (1 / 3) = 32 / 81 ∧
    Ver (2 / 3) (fun ω : Fin 4 → Bool => uspehi ω = 4) = (2 / 3) ^ 4 ∧ ((2 : ℝ) / 3) ^ 4 = 16 / 81 := by
  refine ⟨fun ω => by have := uspehi_le ω; omega, ?_, by norm_num, ?_, by norm_num⟩ <;> rw [Ver_natanko] <;>
    norm_num [Pn, Nat.choose]

/-- Naloga 1 d): P(vsaj trikrat) = 32/81 + 16/81 = 48/81 = 16/27.
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#naloga1-d-vsota
besedilo: »d) $P = \frac{32}{81} + \frac{16}{81} = \frac{48}{81} = \frac{16}{27}$.« -/
theorem naloga1_d_vsota : Ver (2 / 3) (fun ω : Fin 4 → Bool => 3 ≤ uspehi ω) = 32 / 81 + 16 / 81 ∧
    (32 : ℝ) / 81 + 16 / 81 = 48 / 81 ∧ (48 : ℝ) / 81 = 16 / 27 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  rw [Ver_mnozica {3, 4} _ _ fun ω => by rw [naloga1_d.1]; simp, sum_pair (by decide)]
  norm_num [Pn, Nat.choose]

/-- Naloga 2 a): P₂₀(0) = 0,96²⁰ = 0,442002… ≈ 0,4420.
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#naloga2-a
besedilo: »$P_{20}(0) = 0{,}96^{20} = 0{,}442002\ldots \approx 0{,}4420$« -/
theorem naloga2_a : Pn 20 0 0.04 = 0.96 ^ 20 ∧ 0.442002 ≤ (0.96 : ℝ) ^ 20 ∧ (0.96 : ℝ) ^ 20 < 0.442003 := by
  refine ⟨by unfold Pn; norm_num, by norm_num, by norm_num⟩

/-- Naloga 2 b): P₂₀(2) = `C(20,2)`·0,04²·0,96¹⁸ = 190·0,0016·0,479603… = 0,145799… ≈ 0,1458.
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#naloga2-b
besedilo: »$P_{20}(2) = \binom{20}{2} \cdot 0{,}04^2 \cdot 0{,}96^{18} = 190 \cdot 0{,}0016 \cdot 0{,}479603\ldots = 0{,}145799\ldots \approx 0{,}1458$« -/
theorem naloga2_b :
    Nat.choose 20 2 = 190 ∧ (0.04 : ℝ) ^ 2 = 0.0016 ∧
    0.479603 ≤ (0.96 : ℝ) ^ 18 ∧ (0.96 : ℝ) ^ 18 < 0.479604 ∧
    Pn 20 2 0.04 = 190 * 0.0016 * 0.96 ^ 18 ∧
    0.145799 ≤ (190 : ℝ) * 0.0016 * 0.96 ^ 18 ∧ (190 : ℝ) * 0.0016 * 0.96 ^ 18 < 0.1458 := by
  refine ⟨by decide, by norm_num, by norm_num, by norm_num, ?_, by norm_num, by norm_num⟩
  unfold Pn; rw [show Nat.choose 20 2 = 190 by decide]; norm_num

/-- Naloga 2 c): P₂₀(1) = 20·0,04·0,96¹⁹ = 0,368335…; P = 1 − P₂₀(0) − P₂₀(1) = 0,189662… ≈ 0,1897.
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#naloga2-c
besedilo: »$P = 1 - P_{20}(0) - P_{20}(1) = 1 - 0{,}442002\ldots - 0{,}368335\ldots = 0{,}189662\ldots \approx 0{,}1897$« -/
theorem naloga2_c :
    Pn 20 1 0.04 = 20 * 0.04 * 0.96 ^ 19 ∧
    0.368335 ≤ (20 : ℝ) * 0.04 * 0.96 ^ 19 ∧ (20 : ℝ) * 0.04 * 0.96 ^ 19 < 0.368336 ∧
    0.189662 ≤ 1 - Pn 20 0 0.04 - Pn 20 1 0.04 ∧ 1 - Pn 20 0 0.04 - Pn 20 1 0.04 < 0.189663 := by
  have h1 : Pn 20 1 0.04 = 20 * 0.04 * 0.96 ^ 19 := by
    unfold Pn; rw [show Nat.choose 20 1 = 20 by decide]; norm_num
  have h0 : Pn 20 0 0.04 = 0.96 ^ 20 := by unfold Pn; norm_num
  rw [h0, h1]
  norm_num

/-- Naloga 2 c), korak 3: nasprotni dogodek dogodka »vsaj 2 z napako« je »največ 1«; P₂₀(1) = 20·0,04·0,96¹⁹ = 0,368335….
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#naloga2-c-ena
besedilo: »c) Nasprotni dogodek dogodka »vsaj $2$ izdelka z napako« je »največ $1$ izdelek z napako«. $P_{20}(1) = 20 \cdot 0{,}04 \cdot 0{,}96^{19} = 0{,}368335\ldots$« -/
theorem naloga2_c_ena : (∀ ω : Fin 20 → Bool, ¬ 2 ≤ uspehi ω ↔ uspehi ω ≤ 1) ∧
    Ver 0.04 (fun ω : Fin 20 → Bool => uspehi ω = 1) = 20 * 0.04 * 0.96 ^ 19 ∧
    0.368335 ≤ (20 : ℝ) * 0.04 * 0.96 ^ 19 ∧ (20 : ℝ) * 0.04 * 0.96 ^ 19 < 0.368336 ∧
    Ver 0.04 (fun ω : Fin 20 → Bool => 2 ≤ uspehi ω) = 1 - Pn 20 0 0.04 - Pn 20 1 0.04 :=
  ⟨fun ω => by omega, by rw [Ver_natanko]; exact naloga2_c.1, naloga2_c.2.1, naloga2_c.2.2.1, Ver_vsaj_dva 20 _⟩

/-- Naloga 2 d): škatla ni vrnjena z verjetnostjo 1 − 0,189662… = 0,810337…, pet škatel (0,810337…)⁵ =
0,349406… ≈ 0,3494; z zaokroženo 0,8103 dobimo 0,8103⁵ ≈ 0,3493.
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#naloga2-d
besedilo: »$P = (0{,}810337\ldots)^5 = 0{,}349406\ldots \approx 0{,}3494$. (Z zaokroženo vrednostjo $0{,}8103$ dobimo $0{,}3493$« -/
theorem naloga2_d :
    0.810337 ≤ (0.96 : ℝ) ^ 20 + 20 * 0.04 * 0.96 ^ 19 ∧ (0.96 : ℝ) ^ 20 + 20 * 0.04 * 0.96 ^ 19 < 0.810338 ∧
    0.349406 ≤ ((0.96 : ℝ) ^ 20 + 20 * 0.04 * 0.96 ^ 19) ^ 5 ∧
    ((0.96 : ℝ) ^ 20 + 20 * 0.04 * 0.96 ^ 19) ^ 5 < 0.349407 ∧
    0.34925 ≤ (0.8103 : ℝ) ^ 5 ∧ (0.8103 : ℝ) ^ 5 < 0.34935 := by norm_num

/-! ## Preveri se -/

/-- Preveri se 1: pri metih kovanca je P(grb) = 1/2 v vsakem metu in met i ne vpliva na met j (produkt verjetnosti).
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#kviz1-kovanec
besedilo: »Met kovanca ne vpliva na naslednjega in $p = \frac{1}{2}$ je vsakič enaka« -/
theorem kviz1_kovanec (i j : Fin 10) (hij : i ≠ j) :
    Ver (1 / 2) (fun ω : Fin 10 → Bool => ω i = true) = 1 / 2 ∧ Ver (1 / 2) (fun ω : Fin 10 → Bool => ω j = true) = 1 / 2 ∧
    Ver (1 / 2) (fun ω : Fin 10 → Bool => ω j = true ∧ ω i = true) = 1 / 2 * (1 / 2) := by
  obtain ⟨a, b, c, -⟩ := neodvisna_poskusa (1 / 2) (by norm_num) (by norm_num) i j hij
  exact ⟨a, b, c⟩
example := kviz1_kovanec 0 1 (by decide)

/-- Preveri se 2: q⁵ = 0,03 ⇒ q¹⁰ = (q⁵)² = 0,03² = 0,0009 (ne 0,06, ne 0,015).
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#kviz2
besedilo: »$q^5 = 0{,}03$, zato $q^{10} = (q^5)^2 = 0{,}03^2 = 0{,}0009$.« -/
theorem kviz2 (q : ℝ) (h : q ^ 5 = 0.03) : q ^ 10 = 0.0009 := by
  calc q ^ 10 = (q ^ 5) ^ 2 := by ring
    _ = 0.03 ^ 2 := by rw [h]
    _ = 0.0009 := by norm_num

/-- Predpostavka trditve `kviz2` se da izpolniti (q = 0,03^(1/5)). -/
example : ∃ q : ℝ, q ^ 5 = 0.03 :=
  ⟨(0.03 : ℝ) ^ ((1 : ℝ) / 5), by
    rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]; norm_num⟩

/-- Predpostavke trditve `kviz2` se dajo izpolniti: izrek, uporabljen na primeru. -/
example : True :=
  have w : ∃ q : ℝ, q ^ 5 = 0.03 :=
    ⟨(0.03 : ℝ) ^ ((1 : ℝ) / 5), by
      rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]; norm_num⟩
  (fun _ => trivial) (kviz2 (q := w.choose) (h := w.choose_spec))

/-- Preveri se 2, »0,06«: pri dvakrat več poskusih se q^n kvadrira, q^(2n) = (q^n)², ne podvoji: 2·0,03 = 0,06 ≠ 0,03².
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#kviz2-006
besedilo: »Podvojil si verjetnost. Pri dvakrat več poskusih se potenca $q^n$ kvadrira: $q^{10} = (q^5)^2$.« -/
theorem kviz2_006 (q : ℝ) (n : ℕ) : q ^ (2 * n) = (q ^ n) ^ 2 ∧ q ^ 10 = (q ^ 5) ^ 2 ∧ (2 : ℝ) * 0.03 = 0.06 ∧
    (0.06 : ℝ) ≠ 0.03 ^ 2 := by
  refine ⟨by rw [mul_comm, pow_mul], by ring, by norm_num, by norm_num⟩

/-- Preveri se 3: Rokova napaka je korak (3): 0,7⁴ = 0,2401, 0,3·0,7³ = 0,1029 (en potek), 1 − 0,2401 − 0,1029 =
0,657; pravilno P₄(1) = 4·0,1029 = 0,4116 in 1 − 0,2401 − 0,4116 = 0,3483.
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#kviz3
besedilo: »$P_4(1) = 4 \cdot 0{,}1029 = 0{,}4116$ in pravilni rezultat je $1 - 0{,}2401 - 0{,}4116 = 0{,}3483$.« -/
theorem kviz3 :
    Pn 4 0 0.3 = 0.7 ^ 4 ∧ (0.7 : ℝ) ^ 4 = 0.2401 ∧ (0.3 : ℝ) * 0.7 ^ 3 = 0.1029 ∧
    (1 : ℝ) - 0.2401 - 0.1029 = 0.657 ∧ Pn 4 1 0.3 = 4 * 0.1029 ∧ (4 : ℝ) * 0.1029 = 0.4116 ∧
    (1 : ℝ) - 0.2401 - 0.4116 = 0.3483 ∧ 1 - Pn 4 0 0.3 - Pn 4 1 0.3 = 0.3483 := by
  have h0 : Pn 4 0 0.3 = 0.7 ^ 4 := by unfold Pn; norm_num
  have h1 : Pn 4 1 0.3 = 4 * 0.1029 := by unfold Pn; rw [show Nat.choose 4 1 = 4 by decide]; norm_num
  refine ⟨h0, by norm_num, by norm_num, by norm_num, h1, by norm_num, by norm_num, ?_⟩
  rw [h0, h1]; norm_num

/-- Preveri se 3, korak (1): nasprotje dogodka »vsaj 2« so izidi s k = 0 in k = 1, to je »največ 1«.
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#kviz3-nasprotje
besedilo: »Nasprotje dogodka »vsaj $2$« so izidi $k = 0$ in $k = 1$, torej res »največ $1$«.« -/
theorem kviz3_nasprotje (n : ℕ) (ω : Fin n → Bool) :
    (¬ 2 ≤ uspehi ω ↔ uspehi ω = 0 ∨ uspehi ω = 1) ∧ (¬ 2 ≤ uspehi ω ↔ uspehi ω ≤ 1) := by
  constructor <;> omega

/-- Preveri se 5 (risba): p = 0,5: P₄(k) = 6,25 %, 25 %, 37,5 %, 25 %, 6,25 %; vsaj 3: 0,25 + 0,0625 = 0,3125
(napačno: 0,25, 0,6875 = »vsaj 2«, 0,0625).
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#kviz5
besedilo: »»Vsaj $3$« sta stolpca $k = 3$ in $k = 4$: $0{,}25 + 0{,}0625 = 0{,}3125$.« -/
theorem kviz5 :
    Pn 4 0 0.5 = 0.0625 ∧ Pn 4 1 0.5 = 0.25 ∧ Pn 4 2 0.5 = 0.375 ∧ Pn 4 3 0.5 = 0.25 ∧
    Pn 4 4 0.5 = 0.0625 ∧ (0.25 : ℝ) + 0.0625 = 0.3125 ∧ (0.375 : ℝ) + 0.25 + 0.0625 = 0.6875 := by
  unfold Pn
  rw [show Nat.choose 4 0 = 1 by decide, show Nat.choose 4 1 = 4 by decide, show Nat.choose 4 2 = 6 by decide,
    show Nat.choose 4 3 = 4 by decide, show Nat.choose 4 4 = 1 by decide]
  norm_num

/-- Preveri se 5, »0,25«: to je le P₄(3); »vsaj 3« je k = 3 ali k = 4, zato je prava verjetnost 0,3125 ≠ 0,25.
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#kviz5-025
besedilo: »To je samo $k = 3$. »Vsaj $3$« pomeni še $k = 4$.« -/
theorem kviz5_025 : Ver 0.5 (fun ω : Fin 4 → Bool => uspehi ω = 3) = 0.25 ∧
    (∀ ω : Fin 4 → Bool, 3 ≤ uspehi ω ↔ uspehi ω = 3 ∨ uspehi ω = 4) ∧
    Ver 0.5 (fun ω : Fin 4 → Bool => 3 ≤ uspehi ω) = 0.3125 ∧ (0.3125 : ℝ) ≠ 0.25 := by
  refine ⟨by rw [Ver_natanko]; norm_num [Pn, Nat.choose], naloga1_d.1, ?_, by norm_num⟩
  rw [Ver_mnozica {3, 4} _ _ fun ω => by rw [naloga1_d.1]; simp, sum_pair (by decide)]
  norm_num [Pn, Nat.choose]

/-- Preveri se 5, »0,6875«: to je P(k = 2, 3 ali 4) = P(vsaj 2), ne P(vsaj 3) = 0,3125.
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#kviz5-06875
besedilo: »To je $k = 2$, $3$ in $4$, torej »vsaj $2$«.« -/
theorem kviz5_06875 : (∀ ω : Fin 4 → Bool, 2 ≤ uspehi ω ↔ uspehi ω = 2 ∨ uspehi ω = 3 ∨ uspehi ω = 4) ∧
    Ver 0.5 (fun ω : Fin 4 → Bool => 2 ≤ uspehi ω) = 0.6875 ∧
    Ver 0.5 (fun ω : Fin 4 → Bool => 3 ≤ uspehi ω) ≠ 0.6875 := by
  refine ⟨fun ω => by have := uspehi_le ω; omega, ?_, by rw [kviz5_025.2.2.1]; norm_num⟩
  rw [Ver_vsaj_dva]; norm_num [Pn, Nat.choose]

/-- Preveri se 5, »0,0625«: to je le P₄(4); prišteti je treba še P₄(3), 0,0625 + 0,25 = 0,3125.
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#kviz5-00625
besedilo: »To je samo $k = 4$. Prišteti moraš še $k = 3$.« -/
theorem kviz5_00625 : Ver 0.5 (fun ω : Fin 4 → Bool => uspehi ω = 4) = 0.0625 ∧
    Ver 0.5 (fun ω : Fin 4 → Bool => 3 ≤ uspehi ω) = Ver 0.5 (fun ω : Fin 4 → Bool => uspehi ω = 4) +
      Ver 0.5 (fun ω : Fin 4 → Bool => uspehi ω = 3) ∧
    Ver 0.5 (fun ω : Fin 4 → Bool => 3 ≤ uspehi ω) ≠ 0.0625 := by
  have h : Ver 0.5 (fun ω : Fin 4 → Bool => uspehi ω = 4) = 0.0625 := by
    rw [Ver_natanko]; norm_num [Pn, Nat.choose]
  rw [h, kviz5_025.1, kviz5_025.2.2.1]; norm_num

/-- Z analogijo (mešalna miza): štiri stikala od petih gor: `C(5,4) = 5`, verjetnost P₅(4) = C(5,4)·p⁴·q.
trditev: MAT-SS-4/zaporedje-neodvisnih-poskusov#mesalna-miza
besedilo: »Zmnožek obeh je verjetnost, da so gor točno štiri stikala, ne glede na to, katera.« -/
theorem mesalna_miza (p : ℝ) : Nat.choose 5 4 = 5 ∧ Pn 5 4 p = 5 * p ^ 4 * (1 - p) := by
  refine ⟨by decide, ?_⟩
  unfold Pn; rw [show Nat.choose 5 4 = 5 by decide]; norm_num

end Evklid.Lekcije.MAT_SS_4.ZaporedjeNeodvisnihPoskusov
