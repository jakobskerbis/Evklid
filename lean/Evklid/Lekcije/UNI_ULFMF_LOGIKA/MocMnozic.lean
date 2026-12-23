/-
vir: content/lessons/UNI-ULFMF-LOGIKA/moc-mnozic.md
sha256: dcc32a0073eb2c063d573ea8b26b08510d5e5b0a3d9a91cf63f2e130654c32fc
Model: ℕ iz lekcije (od 1) je množica `N1 = {n : ℕ | 1 ≤ n}`; A ∼ B je `EM A B` (obstaja bijekcija A → B), bijekcije so zapisane
s predpisi in `Set.BijOn`; |A| < |B| in ℵ₀, 𝔠 so kardinalna števila Mathliba. Deljenje v π je celo (števec je vedno sod).
Neštevnost (0, 1) in ℝ ter izrek Cantor–Schröder–Bernstein sta iz Mathliba; diagonalna konstrukcija je dokazana posebej, za
poljubno zaporedje realnih števil: `dec x k` je decimalka ⌊x·10ᵏ⁺¹⌋ mod 10 (k šteje od 0; pri dvojnem zapisu je to končni).
Ni v Leanu: zgodba o stolih, dvojni decimalni zapisi (0,0999… = 0,1), hipoteza kontinuuma (nedokazljivost v ZFC), verjetnost in
druge uporabe (dokazano je, da ima števna množica mero 0 in da imajo iracionalna števila v [0, 1] mero 1), navodila (razdelek Korak za korakom), vprašanja.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFMF_LOGIKA.MocMnozic

open Cardinal

/-- Naravna števila lekcije: 1, 2, 3, … -/
abbrev N1 : Set ℕ := {n | 1 ≤ n}
/-- Enako močni množici: obstaja bijekcija A → B. -/
def EM {α β : Type*} (A : Set α) (B : Set β) : Prop := ∃ f : A → B, Function.Bijective f

variable {α β : Type*} (A : Set α) (B : Set β)

/-- Bijekcija s predpisom f da enako moč.
pomozno -/
theorem em_bij {A : Set α} {B : Set β} (f : α → β) (h : Set.BijOn f A B) : EM A B := ⟨h.equiv f, (h.equiv f).bijective⟩

/-- Enaka moč ohrani neštevnost.
pomozno -/
theorem em_countable {A : Set α} {B : Set β} (h : EM A B) : A.Countable ↔ B.Countable := by
  obtain ⟨f, hf⟩ := h
  rw [← Set.countable_coe_iff, ← Set.countable_coe_iff]
  exact ⟨fun _ => hf.surjective.countable, fun _ => hf.injective.countable⟩

/-- Razlaga 1: enaka moč pomeni obstoj injektivne in surjektivne funkcije; to je enakost kardinalnih števil.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#enako-mocni
besedilo: »Množici $A$ in $B$ sta **enako močni**, $A \sim B$ ali $|A| = |B|$, če obstaja kakšna bijekcija $f\colon A \to B$.« -/
theorem enako_mocni (B : Set α) : (EM A B ↔ ∃ f : A → B, Function.Injective f ∧ Function.Surjective f) ∧
    (EM A B ↔ #A = #B) :=
  ⟨Iff.rfl, ⟨fun ⟨f, hf⟩ => Cardinal.eq.mpr ⟨Equiv.ofBijective f hf⟩, fun h =>
    let ⟨e⟩ := Cardinal.eq.mp h; ⟨e, e.bijective⟩⟩⟩

/-- Razlaga 2: |A| = n natanko tedaj, ko je A ∼ {1, …, n}; prava podmnožica končne množice ima manj elementov.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#koncne
besedilo: »Množica $A$ ima $n$ elementov, $|A| = n$, če je $A \sim \{1, 2, \dots, n\}$. Štetje »ena, dve, tri« je ravno taka bijekcija. Tu velja, kar poznaš: prava podmnožica ima manj elementov.« -/
theorem koncne (A : Finset α) (n : ℕ) : (A.card = n ↔ Nonempty (A ≃ Finset.Icc 1 n)) ∧ ∀ C ⊂ A, C.card < A.card :=
  ⟨⟨fun h => ⟨Finset.equivOfCardEq (by simp [h])⟩, fun ⟨e⟩ => by simpa using Fintype.card_congr e⟩,
    fun _ h => Finset.card_lt_card h⟩

example := (koncne ({1, 2, 3} : Finset ℕ) 3).2 {1, 2} (by decide)

/-- Soda števila 2, 4, 6, … -/
abbrev Soda : Set ℕ := {n | 1 ≤ n ∧ Even n}

/-- n ↦ 2n je bijekcija ℕ → S.
pomozno -/
theorem soda_bij : Set.BijOn (fun n : ℕ => 2 * n) N1 Soda := by
  refine ⟨fun n hn => ?_, fun n _ m _ h => ?_, fun s hs => ?_⟩
  · have h1 : 1 ≤ n := hn
    exact ⟨show 1 ≤ 2 * n by omega, even_two_mul n⟩
  · have h1 : 2 * n = 2 * m := h
    omega
  · obtain ⟨h1, k, hk⟩ := hs
    exact ⟨k, show 1 ≤ k by omega, show 2 * k = s by omega⟩

/-- Razlaga 3: n ↦ 2n je bijekcija na soda števila, čeprav so prava podmnožica ℕ.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#soda
besedilo: »Funkcija $f(n) = 2n$ je bijekcija $\mathbb{N} \to S$: iz $2n = 2m$ sledi $n = m$, in vsako sodo število $2k$ je $f(k)$. Torej $S \sim \mathbb{N}$, čeprav je $S$ prava podmnožica $\mathbb{N}$.« -/
theorem soda : Set.BijOn (fun n : ℕ => 2 * n) N1 Soda ∧ EM Soda N1 ∧ Soda ⊂ N1 := by
  refine ⟨soda_bij, ?_, ⟨fun n h => h.1, fun h => absurd (h (show 1 ∈ N1 from le_refl 1)).2 (by decide)⟩⟩
  exact ⟨_, (soda_bij.equiv _).symm.bijective⟩

/-- Razlaga 4: neprazna množica je števna natanko tedaj, ko so njeni elementi členi nekega zaporedja.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#stevne
besedilo: »Enakovredno (za neprazno $A$): njene elemente lahko zapišemo v zaporedje $a_1, a_2, a_3, \dots$, v katerem se vsak pojavi; ponovitve so dovoljene.« -/
theorem stevne (hA : A.Nonempty) : A.Countable ↔ ∃ a : ℕ → α, A = Set.range a :=
  ⟨fun h => h.exists_eq_range hA, fun ⟨a, h⟩ => h ▸ Set.countable_range a⟩

example := stevne ({1} : Set ℕ) ⟨1, rfl⟩

/-- f(n) = n/2 za sod n, −(n − 1)/2 za lih n. -/
def fZ (n : ℕ) : ℤ := if n % 2 = 0 then (n : ℤ) / 2 else -(((n : ℤ) - 1) / 2)
/-- Inverz: g(z) = 2z za z > 0, 1 − 2z za z ≤ 0. -/
def gZ (z : ℤ) : ℕ := if 0 < z then (2 * z).toNat else (1 - 2 * z).toNat

/-- gZ je inverz fZ.
pomozno -/
theorem fg (z : ℤ) : fZ (gZ z) = z ∧ 1 ≤ gZ z := by
  unfold fZ gZ; split_ifs <;> constructor <;> omega
/-- fZ je levo obrnljiva na ℕ.
pomozno -/
theorem gf (n : ℕ) (hn : 1 ≤ n) : gZ (fZ n) = n := by
  unfold fZ gZ; split_ifs <;> omega
/-- gZ je bijekcija ℤ → ℕ.
pomozno -/
theorem gZ_bij : Set.BijOn gZ Set.univ N1 :=
  ⟨fun z _ => (fg z).2, fun x _ y _ h => by rw [← (fg x).1, ← (fg y).1, h], fun n hn => ⟨fZ n, trivial, gf n hn⟩⟩

/-- Razlaga 4: ta f je bijekcija ℕ → ℤ, zato je ℤ števno neskončna.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#cela
besedilo: »$$f(n) = \begin{cases} \dfrac{n}{2}, & n \text{ sod},\\[2mm] -\dfrac{n-1}{2}, & n \text{ lih}. \end{cases}$$« -/
theorem cela : Set.BijOn fZ N1 Set.univ ∧ EM N1 (Set.univ : Set ℤ) := by
  have h : Set.BijOn fZ N1 Set.univ :=
    ⟨fun _ _ => trivial, fun x hx y hy h => by rw [← gf x hx, ← gf y hy, h], fun z _ => ⟨gZ z, (fg z).2, (fg z).1⟩⟩
  exact ⟨h, em_bij _ h⟩

/-- Razlaga 3 (premisli): prvi členi zaporedja f in natanko en n za vsak z.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#vrsta-cela
besedilo: »Vrsta $0, 1, -1, 2, -2, 3, -3, \dots$ zajame vsako celo število natanko enkrat.« -/
theorem vrsta_cela : [1, 2, 3, 4, 5, 6, 7].map fZ = [0, 1, -1, 2, -2, 3, -3] ∧ ∀ z : ℤ, ∃! n : ℕ, 1 ≤ n ∧ fZ n = z :=
  ⟨by decide, fun z => ⟨gZ z, ⟨(fg z).2, (fg z).1⟩, fun n hn => by rw [← hn.2, gf n hn.1]⟩⟩

/-- Razlaga 5: ℚ je števna, med različnima ulomkoma jih je neskončno.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#racionalna
besedilo: »Torej je $\mathbb{Q}$ števna, čeprav med vsakima dvema ulomkoma leži neskončno drugih.« -/
theorem racionalna : (Set.univ : Set ℚ).Countable ∧ ∀ a b : ℚ, a < b → {q : ℚ | a < q ∧ q < b}.Infinite :=
  ⟨Set.countable_univ, fun _ _ h => Set.Ioo_infinite h⟩

example := racionalna.2 0 1 (by norm_num)

/-- Razlaga 6, prvo pravilo.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#pravilo-podmnozica
besedilo: »Vsaka podmnožica števne množice je števna.« -/
theorem pravilo_podmnozica (C : Set α) (h : C ⊆ A) (hA : A.Countable) : C.Countable := hA.mono h

example := pravilo_podmnozica (Set.univ : Set ℕ) {1} (Set.subset_univ _) Set.countable_univ

/-- Razlaga 6: unija, produkt in unija števno mnogo števnih množic.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#pravilo-unija
besedilo: »Če sta $A$ in $B$ števni, sta števni tudi $A \cup B$ in $A \times B$. Tudi unija števno mnogo števnih množic je števna.« -/
theorem pravilo_unija (C : Set α) (hA : A.Countable) (hB : B.Countable) (hC : C.Countable) (F : ℕ → Set α)
    (hF : ∀ i, (F i).Countable) : (A ∪ C).Countable ∧ (A ×ˢ B).Countable ∧ (⋃ i, F i).Countable :=
  ⟨hA.union hC, hA.prod hB, Set.countable_iUnion hF⟩

example := pravilo_unija ({1} : Set ℕ) ({2} : Set ℕ) {3} (Set.countable_singleton _) (Set.countable_singleton _)
  (Set.countable_singleton _) (fun i => {i}) fun _ => Set.countable_singleton _

/-- Razlaga 6, tretje pravilo.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#pravilo-nestevna
besedilo: »Če je $A \subseteq B$ in $A$ neštevna, je neštevna tudi $B$.« -/
theorem pravilo_nestevna (C : Set α) (h : A ⊆ C) (hA : ¬ A.Countable) : ¬ C.Countable := fun hC => hA (hC.mono h)

example := pravilo_nestevna (Set.univ : Set ℝ) Set.univ subset_rfl Cardinal.not_countable_real

/-- (0, 1) je neštevna.
pomozno -/
theorem enotski : ¬ (Set.Ioo (0 : ℝ) 1).Countable := by rw [Real.Ioo_countable_iff]; norm_num

/-- Razlaga 7: (0, 1) je neštevna.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#nestevna
besedilo: »Cantor je dokazal, da je interval $(0, 1)$ neštevna množica. Dokaz je s protislovjem.« -/
theorem nestevna : ¬ (Set.Ioo (0 : ℝ) 1).Countable := enotski

/-- Decimalka števila x na mestu k + 1 (k = 0, 1, …): ⌊x · 10ᵏ⁺¹⌋ mod 10. -/
noncomputable def dec (x : ℝ) (k : ℕ) : ℕ := (⌊x * 10 ^ (k + 1)⌋₊) % 10

/-- Diagonala na realnih številih: x iz (0, 1), sestavljen po pravilu, ni na seznamu.
pomozno -/
theorem diagonala_realna (a : ℕ → ℝ) : ∃ x ∈ Set.Ioo (0 : ℝ) 1,
    (∀ k, dec x k = if dec (a k) k = 5 then 4 else 5) ∧ ∀ k, x ≠ a k := by
  let c : ℕ → Fin 10 := fun k => if dec (a k) k = 5 then 4 else 5
  have hc : ∀ k, c k = 4 ∨ c k = 5 := fun k => by simp only [c]; split_ifs <;> simp
  have hlt : ∀ b : ℕ → Fin 10, (∀ k, b k = 4 ∨ b k = 5) → Real.ofDigits b ∈ Set.Ioo (0 : ℝ) 1 := by
    intro b hb
    have h := Real.ofDigits_eq_sum_add_ofDigits b 1
    have h0 := Real.ofDigits_nonneg fun i => b (i + 1)
    have h1 := Real.ofDigits_le_one fun i => b (i + 1)
    simp only [Finset.sum_range_one, Real.ofDigitsTerm] at h
    rw [h]
    rcases hb 0 with e | e <;> rw [e] <;> constructor <;> norm_num <;> linarith
  have hd : ∀ k, dec (Real.ofDigits c) k = c k := by
    intro k
    have h := Real.ofDigits_eq_sum_add_ofDigits c (k + 1)
    have ht := hlt (fun i => c (i + (k + 1))) fun i => hc _
    have hN : ∀ m, ∃ N : ℕ, (∑ i ∈ Finset.range m, Real.ofDigitsTerm c i) * 10 ^ m = N := by
      intro m
      induction m with
      | zero => exact ⟨0, by simp⟩
      | succ m ih =>
        obtain ⟨N, hN⟩ := ih
        refine ⟨N * 10 + c m, ?_⟩
        rw [Finset.sum_range_succ, add_mul, pow_succ, ← mul_assoc, hN, ← pow_succ, Real.ofDigitsTerm]
        push_cast
        rw [mul_assoc, inv_mul_cancel₀ (by positivity), mul_one]
    obtain ⟨N, hN⟩ := hN k
    have e : Real.ofDigits c * 10 ^ (k + 1) = ((N * 10 + c k : ℕ) : ℝ) + Real.ofDigits fun i => c (i + (k + 1)) := by
      rw [h, Finset.sum_range_succ, add_mul, add_mul, pow_succ, ← mul_assoc, hN, ← pow_succ, Real.ofDigitsTerm]
      push_cast
      field_simp
    have hf : ⌊Real.ofDigits c * 10 ^ (k + 1)⌋₊ = N * 10 + c k := by
      rw [Nat.floor_eq_iff (mul_nonneg (Real.ofDigits_nonneg c) (by positivity)), e]
      constructor <;> linarith [ht.1, ht.2]
    rw [dec, hf]
    have := (c k).2
    omega
  refine ⟨Real.ofDigits c, hlt c hc, fun k => ?_, fun k e => ?_⟩
  · rw [hd]; simp only [c]; split_ifs <;> rfl
  · have h := hd k
    rw [e] at h
    simp only [c] at h
    split_ifs at h with h5
    · rw [h5] at h; exact absurd h (by decide)
    · exact h5 h

/-- Razlaga 7: za vsak seznam a₁, a₂, … realnih števil obstaja x iz (0, 1) z decimalkami po pravilu; na k-tem mestu se razlikuje od a_k, zato x ≠ a_k. Za decimalke 3, 5, 4, 4 iz tabele dobimo 5, 4, 5, 5.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#diagonala
besedilo: »po pravilu: $x_k = 4$, če je $k$-ta decimalka števila $a_k$ enaka $5$, sicer $x_k = 5$.« -/
theorem diagonala (a : ℕ → ℝ) : (∃ x ∈ Set.Ioo (0 : ℝ) 1, (∀ k, dec x k = if dec (a k) k = 5 then 4 else 5) ∧
    (∀ k, dec x k ≠ dec (a k) k) ∧ ∀ k, x ≠ a k) ∧
      [3, 5, 4, 4].map (fun c => if c = 5 then 4 else 5) = [5, 4, 5, 5] := by
  obtain ⟨x, hx, h1, h2⟩ := diagonala_realna a
  exact ⟨⟨x, hx, h1, fun k => by rw [h1]; split_ifs <;> omega, h2⟩, by decide⟩

/-- Razlaga 7: za vsako zaporedje obstaja število iz (0, 1), ki ga na njem ni.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#ni-zaporedja
besedilo: »nobeno zaporedje ne zajame vseh števil iz $(0, 1)$.« -/
theorem ni_zaporedja (a : ℕ → ℝ) : ∃ x ∈ Set.Ioo (0 : ℝ) 1, ∀ k, x ≠ a k :=
  let ⟨x, hx, _, h⟩ := diagonala_realna a
  ⟨x, hx, h⟩

/-- Razlaga 7: ℝ je neštevna, njena moč je 𝔠.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#realna
besedilo: »Ker je $(0, 1) \subseteq \mathbb{R}$, je neštevna tudi $\mathbb{R}$. Moč $\mathbb{R}$ imenujemo **kontinuum** in jo označimo s $\mathfrak{c}$.« -/
theorem realna : ¬ (Set.univ : Set ℝ).Countable ∧ #ℝ = 𝔠 := ⟨pravilo_nestevna _ _ (Set.subset_univ _) enotski, mk_real⟩

/-- Razlaga 8: iz injekcij A → B in B → A sledi bijekcija.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#csb
besedilo: »Izrek Cantor–Schröder–Bernstein pravi: iz $|A| \le |B|$ in $|B| \le |A|$ sledi $|A| = |B|$. Bijekcije torej ni treba vedno sestaviti; zadostujeta dve injekciji.« -/
theorem csb (f : A → B) (g : B → A) (hf : Function.Injective f) (hg : Function.Injective g) : EM A B :=
  Function.Embedding.schroeder_bernstein hf hg

example := csb N1 N1 id id (fun _ _ h => h) fun _ _ h => h

/-! ## Primer 1 -/

/-- T = {3, 6, 9, …} = {3k; k ∈ ℕ}. -/
abbrev T3 : Set ℕ := {t | ∃ k, 1 ≤ k ∧ t = 3 * k}

/-- Primer 1: predlagana f(n) = 3n je bijekcija ℕ → T.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#primer-1-pravilo
besedilo: »obstaja bijekcija $\mathbb{N} \to A$. Predlog: $f(n) = 3n$.« -/
theorem primer1_pravilo : Set.BijOn (fun n : ℕ => 3 * n) N1 T3 := by
  refine ⟨fun n hn => ⟨n, hn, rfl⟩, fun n _ m _ h => ?_, fun t ⟨k, hk, ht⟩ => ⟨k, hk, ht.symm⟩⟩
  have h1 : 3 * n = 3 * m := h
  omega

/-- Primer 1, korak 1.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#primer-1-injektivnost
besedilo: »1. Injektivnost: iz $f(n) = f(m)$ sledi $3n = 3m$, torej $n = m$.« -/
theorem primer1_injektivnost (n m : ℕ) : 3 * n = 3 * m ↔ n = m := by omega

/-- Primer 1, korak 2.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#primer-1-surjektivnost
besedilo: »2. Surjektivnost: vsak element $T$ je oblike $3k$ s $k \in \mathbb{N}$ in $f(k) = 3k$.« -/
theorem primer1_surjektivnost : ∀ t ∈ T3, ∃ k ∈ N1, 3 * k = t := fun _ ⟨k, hk, ht⟩ => ⟨k, hk, ht.symm⟩

example := primer1_surjektivnost 6 ⟨2, by norm_num, rfl⟩

/-- Primer 1, korak 3.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#primer-1-enaka-moc
besedilo: »3. Torej je $f$ bijekcija in $T \sim \mathbb{N}$.« -/
theorem primer1_enaka_moc : Set.BijOn (fun n : ℕ => 3 * n) N1 T3 ∧ EM T3 N1 :=
  ⟨primer1_pravilo, _, (primer1_pravilo.equiv _).symm.bijective⟩

/-- Primer 1, korak 4.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#primer-1-51
besedilo: »4. Iz $3n = 51$ dobimo $n = 17$; preverimo: $3 \cdot 17 = 51$.« -/
theorem primer1_51 : (∀ n : ℕ, (3 * n = 51 ↔ n = 17)) ∧ 3 * 17 = 51 := ⟨fun n => by omega, by norm_num⟩

/-! ## Primer 2 -/

/-- x ↦ 3x + 2 je bijekcija (0, 1) → (2, 5).
pomozno -/
theorem interval_bij : Set.BijOn (fun x : ℝ => 3 * x + 2) (Set.Ioo 0 1) (Set.Ioo 2 5) := by
  refine ⟨fun x hx => ⟨?_, ?_⟩, fun x _ y _ h => ?_, fun y hy => ⟨(y - 2) / 3, ⟨?_, ?_⟩, ?_⟩⟩
  · dsimp only; linarith [hx.1]
  · dsimp only; linarith [hx.2]
  · have h1 : 3 * x + 2 = 3 * y + 2 := h
    linarith
  · linarith [hy.1]
  · linarith [hy.2]
  · dsimp only; ring

/-- Primer 2: f(x) = 3x + 2 je edina linearna funkcija kx + n s f(0) = 2, f(1) = 5; inverz (y − 2)/3.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#primer-2-pravilo
besedilo: »Linearna funkcija, ki krajišče $0$ pošlje v $2$ in $1$ v $5$: $f(x) = 3x + 2$, inverz $f^{-1}(y) = \dfrac{y - 2}{3}$.« -/
theorem primer2_pravilo : (∀ k n : ℝ, (k * 0 + n = 2 ∧ k * 1 + n = 5 ↔ k = 3 ∧ n = 2)) ∧
    ∀ x y : ℝ, (3 * x + 2 = y ↔ x = (y - 2) / 3) := by
  refine ⟨fun k n => ⟨fun h => ⟨by linarith [h.1, h.2], by linarith [h.1]⟩, fun h => by rw [h.1, h.2]; norm_num⟩, fun x y => ?_⟩
  constructor <;> intro h <;> linarith

/-- Primer 2, korak 1.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#primer-2-slika
besedilo: »1. Če je $0 < x < 1$, je $2 < 3x + 2 < 5$, torej $f$ res slika v $(2, 5)$.« -/
theorem primer2_slika (x : ℝ) (h : 0 < x ∧ x < 1) : 2 < 3 * x + 2 ∧ 3 * x + 2 < 5 := interval_bij.mapsTo h

example := primer2_slika 0.2 (by norm_num)

/-- Primer 2, korak 2.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#primer-2-injektivnost
besedilo: »2. Injektivnost: iz $3x + 2 = 3x' + 2$ sledi $x = x'$.« -/
theorem primer2_injektivnost (x x' : ℝ) : 3 * x + 2 = 3 * x' + 2 ↔ x = x' := by
  constructor <;> intro h <;> linarith

/-- Primer 2, korak 3.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#primer-2-surjektivnost
besedilo: »3. Surjektivnost: za $y \in (2, 5)$ je $x = \frac{y - 2}{3} \in (0, 1)$ in $f(x) = y$.« -/
theorem primer2_surjektivnost (y : ℝ) (h : y ∈ Set.Ioo (2 : ℝ) 5) :
    (y - 2) / 3 ∈ Set.Ioo (0 : ℝ) 1 ∧ 3 * ((y - 2) / 3) + 2 = y :=
  ⟨⟨by linarith [h.1], by linarith [h.2]⟩, by ring⟩

example := primer2_surjektivnost 4.1 (by constructor <;> norm_num)

/-- Primer 2, korak 4.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#primer-2-vrednost
besedilo: »4. $f(0{,}2) = 3 \cdot 0{,}2 + 2 = 2{,}6$.« -/
theorem primer2_vrednost : (3 : ℝ) * 0.2 + 2 = 2.6 := by norm_num

/-- Primer 2, korak 5.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#primer-2-inverz
besedilo: »5. $f^{-1}(4{,}1) = \dfrac{4{,}1 - 2}{3} = 0{,}7$.« -/
theorem primer2_inverz : (∀ x : ℝ, (3 * x + 2 = 4.1 ↔ x = (4.1 - 2) / 3)) ∧ ((4.1 : ℝ) - 2) / 3 = 0.7 :=
  ⟨fun x => primer2_pravilo.2 x 4.1, by norm_num⟩

/-- Primer 2, korak 6.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#primer-2-nestevna
besedilo: »6. Ker je $(2, 5) \sim (0, 1)$ in je $(0, 1)$ neštevna, je neštevna tudi $(2, 5)$. Če bi bila $(2, 5)$ števna, bi kompozitum njenega naštetja z $f^{-1}$ naštel tudi $(0, 1)$.« -/
theorem primer2_nestevna : EM (Set.Ioo (2 : ℝ) 5) (Set.Ioo (0 : ℝ) 1) ∧ ¬ (Set.Ioo (2 : ℝ) 5).Countable :=
  ⟨⟨_, (interval_bij.equiv _).symm.bijective⟩, (em_countable (em_bij _ interval_bij)).not.mp enotski⟩

/-- Primer 2, odgovor.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#primer-2
besedilo: »7. Odgovor: intervala sta enako močna z bijekcijo $f(x) = 3x + 2$; $f(0{,}2) = 2{,}6$, v $4{,}1$ se preslika $0{,}7$; $(2, 5)$ je neštevna.« -/
theorem primer2 : Set.BijOn (fun x : ℝ => 3 * x + 2) (Set.Ioo 0 1) (Set.Ioo 2 5) ∧ (3 : ℝ) * 0.2 + 2 = 2.6 ∧
    (∀ x : ℝ, (3 * x + 2 = 4.1 ↔ x = 0.7)) ∧ ¬ (Set.Ioo (2 : ℝ) 5).Countable := by
  refine ⟨interval_bij, by norm_num, fun x => ?_, primer2_nestevna.2⟩
  constructor <;> intro h <;> linarith

/-! ## Primer 3 -/

/-- Mesto para (m, n) pri štetju po diagonalah: π(m, n) = (m + n − 2)(m + n − 1)/2 + m. -/
def p (m n : ℕ) : ℕ := (m + n - 2) * (m + n - 1) / 2 + m
/-- Število parov pred diagonalo s. -/
def pred (s : ℕ) : ℕ := (s - 2) * (s - 1) / 2

/-- Naslednja diagonala ima en par več.
pomozno -/
theorem pred_nasl (s : ℕ) (hs : 2 ≤ s) : pred (s + 1) = pred s + (s - 1) := by
  obtain ⟨t, rfl⟩ := Nat.exists_eq_add_of_le hs
  have h1 := Nat.two_mul_div_two_of_even (Nat.even_mul_succ_self t)
  have h2 := Nat.two_mul_div_two_of_even (Nat.even_mul_succ_self (t + 1))
  have e1 : pred (2 + t) = t * (t + 1) / 2 := by unfold pred; congr 2 <;> omega
  have e2 : pred (2 + t + 1) = (t + 1) * (t + 1 + 1) / 2 := by unfold pred; congr 2 <;> omega
  have h3 : (t + 1) * (t + 1 + 1) = t * (t + 1) + 2 * (t + 1) := by ring
  rw [e1, e2]; omega
/-- Število parov pred diagonalo narašča.
pomozno -/
theorem pred_mono (s t : ℕ) (h : s ≤ t) : pred s ≤ pred t :=
  Nat.div_le_div_right (Nat.mul_le_mul (by omega) (by omega))
/-- π loči in ureja pare: najprej po diagonalah, na diagonali po m.
pomozno -/
theorem p_ureja (m n m' n' : ℕ) (hm : 1 ≤ m) (hn : 1 ≤ n) (hm' : 1 ≤ m')
    (h : m + n < m' + n' ∨ m + n = m' + n' ∧ m < m') : p m n < p m' n' := by
  have e : p m n = pred (m + n) + m := rfl
  have e' : p m' n' = pred (m' + n') + m' := rfl
  rcases h with h | h
  · have h1 := pred_mono _ _ (show m + n + 1 ≤ m' + n' from h)
    rw [pred_nasl _ (by omega)] at h1
    omega
  · rw [e, e', h.1]; omega
/-- π je bijekcija ℕ × ℕ → ℕ.
pomozno -/
theorem p_bij : Set.BijOn (fun q : ℕ × ℕ => p q.1 q.2) (N1 ×ˢ N1) N1 := by
  refine ⟨fun q hq => ?_, ?_, ?_⟩
  · have h1 : 1 ≤ q.1 := hq.1
    exact h1.trans (Nat.le_add_left _ _)
  · rintro ⟨m, n⟩ ⟨hm, hn⟩ ⟨m', n'⟩ ⟨hm', hn'⟩ h
    have hm : 1 ≤ m := hm
    have hn : 1 ≤ n := hn
    have hm' : 1 ≤ m' := hm'
    have hn' : 1 ≤ n' := hn'
    have h : p m n = p m' n' := h
    by_contra hne
    have h1 : (m + n < m' + n' ∨ m + n = m' + n' ∧ m < m') ∨ (m' + n' < m + n ∨ m' + n' = m + n ∧ m' < m) := by
      by_contra h2
      exact hne (Prod.ext (show m = m' by omega) (show n = n' by omega))
    rcases h1 with h1 | h1
    · exact absurd h (p_ureja m n m' n' hm hn hm' h1).ne
    · exact absurd h (p_ureja m' n' m n hm' hn' hm h1).ne'
  · intro k hk
    replace hk : 1 ≤ k := hk
    induction k, hk using Nat.le_induction with
    | base => exact ⟨(1, 1), ⟨le_refl 1, le_refl 1⟩, by decide⟩
    | succ k hk ih =>
      obtain ⟨⟨m, n⟩, ⟨hm, hn⟩, h⟩ := ih
      have hm : 1 ≤ m := hm
      have hn : 1 ≤ n := hn
      have h : pred (m + n) + m = k := h
      by_cases h1 : n = 1
      · subst h1
        refine ⟨(1, m + 1), ⟨le_refl 1, show 1 ≤ m + 1 by omega⟩, ?_⟩
        change pred (1 + (m + 1)) + 1 = k + 1
        rw [show 1 + (m + 1) = m + 1 + 1 by ring, pred_nasl _ (by omega)]
        omega
      · refine ⟨(m + 1, n - 1), ⟨show 1 ≤ m + 1 by omega, show 1 ≤ n - 1 by omega⟩, ?_⟩
        change pred (m + 1 + (n - 1)) + (m + 1) = k + 1
        rw [show m + 1 + (n - 1) = m + n by omega]
        omega

/-- Parov z m + n < s je (s − 2)(s − 1)/2.
pomozno -/
theorem pred_diag (s : ℕ) :
    ((Finset.Icc 1 s ×ˢ Finset.Icc 1 s).filter fun q => q.1 + q.2 < s).card = (s - 2) * (s - 1) / 2 := by
  have h : (Finset.Icc 1 s ×ˢ Finset.Icc 1 s).filter (fun q => q.1 + q.2 < s) =
      (Finset.range (s - 1)).biUnion fun i => (Finset.Icc 1 i).image fun m => (m, i + 1 - m) := by
    ext ⟨m, n⟩
    simp only [Finset.mem_filter, Finset.mem_product, Finset.mem_Icc, Finset.mem_biUnion, Finset.mem_range,
      Finset.mem_image, Prod.mk.injEq]
    constructor
    · intro h; exact ⟨m + n - 1, by omega, m, by omega, rfl, by omega⟩
    · rintro ⟨i, hi, a, ha, rfl, rfl⟩; omega
  rw [h, Finset.card_biUnion]
  · rw [Finset.sum_congr rfl fun i _ => by
      rw [Finset.card_image_of_injective _ fun a b h => (Prod.mk.inj h).1, Nat.card_Icc, Nat.add_sub_cancel],
      Finset.sum_range_id, mul_comm]
    congr 1
  · intro i _ j _ hij
    rw [Function.onFun, Finset.disjoint_left]
    rintro ⟨m, n⟩ h1 h2
    simp only [Finset.mem_image, Finset.mem_Icc, Prod.mk.injEq] at h1 h2
    omega

/-- Primer 3: na diagonali s je s − 1 parov, pred njo jih je (preštetih) 1 + 2 + … + (s − 2) = (s − 2)(s − 1)/2.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#primer-3-pred-diagonalo
besedilo: »Diagonala $s = m + n$ ima $s - 1$ parov. Pred njo je $1 + 2 + \dots + (s - 2) = \dfrac{(s-2)(s-1)}{2}$ parov,« -/
theorem primer3_pred_diagonalo (s : ℕ) (hs : 2 ≤ s) :
    ((Finset.Icc 1 s ×ˢ Finset.Icc 1 s).filter fun q => q.1 + q.2 = s).card = s - 1 ∧
    ((Finset.Icc 1 s ×ˢ Finset.Icc 1 s).filter fun q => q.1 + q.2 < s).card = ∑ i ∈ Finset.range (s - 1), i ∧
    ∑ i ∈ Finset.range (s - 1), i = (s - 2) * (s - 1) / 2 := by
  have hv : ∑ i ∈ Finset.range (s - 1), i = (s - 2) * (s - 1) / 2 := by
    rw [Finset.sum_range_id, mul_comm]; congr 1
  refine ⟨?_, (pred_diag s).trans hv.symm, hv⟩
  · have h : (Finset.Icc 1 s ×ˢ Finset.Icc 1 s).filter (fun q => q.1 + q.2 = s) =
        (Finset.Icc 1 (s - 1)).image fun m => (m, s - m) := by
      ext ⟨m, n⟩
      simp only [Finset.mem_filter, Finset.mem_product, Finset.mem_Icc, Finset.mem_image, Prod.mk.injEq]
      constructor
      · intro h; exact ⟨m, by omega, rfl, by omega⟩
      · rintro ⟨a, h1, rfl, rfl⟩; omega
    rw [h, Finset.card_image_of_injective _ fun a b h => (Prod.mk.inj h).1]
    simp

example := primer3_pred_diagonalo 7 (by norm_num)

/-- Primer 3: ta π je bijekcija ℕ × ℕ → ℕ, ki pare ureja po diagonalah, na diagonali po m; zato je π(m, n) mesto para.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#primer-3-formula
besedilo: »$$\pi(m, n) = \frac{(m+n-2)(m+n-1)}{2} + m.$$« -/
theorem primer3_formula : Set.BijOn (fun q : ℕ × ℕ => (q.1 + q.2 - 2) * (q.1 + q.2 - 1) / 2 + q.1) (N1 ×ˢ N1) N1 ∧
    ∀ q ∈ N1 ×ˢ N1, ∀ q' ∈ N1 ×ˢ N1, q.1 + q.2 < q'.1 + q'.2 ∨ q.1 + q.2 = q'.1 + q'.2 ∧ q.1 < q'.1 →
      p q.1 q.2 < p q'.1 q'.2 :=
  ⟨p_bij, fun _ hq _ hq' h => p_ureja _ _ _ _ hq.1 hq.2 hq'.1 h⟩

example := primer3_formula.2 (1, 1) (by simp) (1, 2) (by simp) (by simp)

/-- Primer 3, korak 1.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#primer-3-korak-1
besedilo: »1. Za $(3, 4)$ je $s = 7$. Pred diagonalo je $\frac{5 \cdot 6}{2} = 15$ parov.« -/
theorem primer3_korak1 : 3 + 4 = 7 ∧ pred 7 = 5 * 6 / 2 ∧ 5 * 6 / 2 = 15 := by decide

/-- Primer 3, korak 2.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#primer-3-korak-2
besedilo: »2. Na diagonali je par tretji, ker je $m = 3$. Mesto: $15 + 3 = 18$.« -/
theorem primer3_korak2 : p 3 4 = 15 + 3 ∧ 15 + 3 = 18 := by decide

/-- Primer 3, korak 3.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#primer-3-korak-3
besedilo: »Za $s = 7$ je to $15$, za $s = 8$ pa $\frac{6 \cdot 7}{2} = 21$.« -/
theorem primer3_korak3 : pred 7 = 15 ∧ pred 8 = 6 * 7 / 2 ∧ 6 * 7 / 2 = 21 := by decide

/-- Primer 3, korak 4: par na mestu 20 ima m + n = 7.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#primer-3-korak-4
besedilo: »4. Ker je $15 < 20 \le 21$, je mesto $20$ na diagonali $s = 7$.« -/
theorem primer3_korak4 : (15 < 20 ∧ 20 ≤ 21) ∧ ∀ q ∈ N1 ×ˢ N1, p q.1 q.2 = 20 → q.1 + q.2 = 7 := by
  refine ⟨by norm_num, fun q hq h => ?_⟩
  have h1 := p_bij.injOn hq (show (5, 2) ∈ N1 ×ˢ N1 by simp) (h.trans (by decide))
  rw [h1]; rfl

example := primer3_korak4.2 (5, 2) (by simp) (by decide)

/-- Primer 3, korak 5: na mestu 20 je natanko par (5, 2).
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#primer-3-korak-5
besedilo: »5. Na njej je par na mestu $20 - 15 = 5$, torej $m = 5$ in $n = 7 - 5 = 2$.« -/
theorem primer3_korak5 : 20 - 15 = 5 ∧ 7 - 5 = 2 ∧ ∀ q ∈ N1 ×ˢ N1, (p q.1 q.2 = 20 ↔ q = (5, 2)) :=
  ⟨by norm_num, by norm_num, fun q hq =>
    ⟨fun h => p_bij.injOn hq (show (5, 2) ∈ N1 ×ˢ N1 by simp) (h.trans (by decide)), fun h => by rw [h]; decide⟩⟩

example := primer3_korak5.2.2 (5, 2) (by simp)

/-- Primer 3, korak 6.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#primer-3-korak-6
besedilo: »6. Preverimo s formulo: $\pi(5, 2) = 15 + 5 = 20$.« -/
theorem primer3_korak6 : p 5 2 = 15 + 5 ∧ 15 + 5 = 20 := by decide

/-- Primer 3, odgovor.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#primer-3
besedilo: »7. Odgovor: par $(3, 4)$ je na $18$. mestu, na $20$. mestu je par $(5, 2)$. Ker vsak par dobi natanko eno končno mesto in je vsako mesto zasedeno, je $\pi$ bijekcija in $\mathbb{N} \times \mathbb{N} \sim \mathbb{N}$.« -/
theorem primer3 : p 3 4 = 18 ∧ p 5 2 = 20 ∧ Set.BijOn (fun q : ℕ × ℕ => p q.1 q.2) (N1 ×ˢ N1) N1 ∧
    EM (N1 ×ˢ N1) N1 := ⟨by decide, by decide, p_bij, em_bij _ p_bij⟩

/-! ## Primer 4 in pogoste napake -/

/-- Primer 4, korak 2.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#primer-4-korak-2
besedilo: »2. Vemo, da je $\mathbb{Q}$ števna in da je $\mathbb{R} = \mathbb{Q} \cup \mathbb{I}$.« -/
theorem primer4_korak2 : (Set.range ((↑) : ℚ → ℝ)).Countable ∧
    (Set.univ : Set ℝ) = Set.range ((↑) : ℚ → ℝ) ∪ {x | Irrational x} :=
  ⟨Set.countable_range _, (Set.union_compl_self _).symm⟩

/-- Primer 4: iracionalna števila so neštevna.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#primer-4
besedilo: »Torej je $\mathbb{I}$ neštevna: iracionalnih števil je »več« kot racionalnih.« -/
theorem primer4 : ¬ {x : ℝ | Irrational x}.Countable := fun h => by
  apply Cardinal.not_countable_real
  rw [primer4_korak2.2]
  exact primer4_korak2.1.union h

/-- Pogoste napake: soda števila so enako močna z ℕ.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#napaka-podmnozica
besedilo: »$f(n) = 2n$ je bijekcija $\mathbb{N} \to S$.« -/
theorem napaka_podmnozica : Set.BijOn (fun n : ℕ => 2 * n) N1 Soda := soda_bij

/-- Pogoste napake: neuspešna funkcija ne ovrže enake moči.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#napaka-ena-funkcija
besedilo: »Funkcija $g(n) = n$ iz $\mathbb{N}$ v $\mathbb{Z}$ ni surjektivna, a $\mathbb{Z} \sim \mathbb{N}$.« -/
theorem napaka_ena_funkcija : ¬ Set.SurjOn (fun n : ℕ => (n : ℤ)) N1 Set.univ ∧ EM (Set.univ : Set ℤ) N1 := by
  refine ⟨fun h => ?_, em_bij _ gZ_bij⟩
  obtain ⟨n, -, hn⟩ := h (Set.mem_univ (-1))
  have h1 : (n : ℤ) = -1 := hn
  omega

/-! ## Povzetek in Za izpit -/

/-- Povzetek: soda števila, ℤ, ℕ × ℕ, ℚ ter podmnožica, končna unija in produkt števnih množic.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#povzetek-stevne
besedilo: »Števne so: množica sodih števil, $\mathbb{Z}$ ($0, 1, -1, 2, -2, \dots$), $\mathbb{N} \times \mathbb{N}$ (diagonale), $\mathbb{Q}$. Podmnožica, končna unija in produkt števnih množic so števni.« -/
theorem povzetek_stevne (C : Set α) (hA : A.Countable) (hB : B.Countable) (hC : C.Countable) : Soda.Countable ∧
    (Set.univ : Set ℤ).Countable ∧ (N1 ×ˢ N1).Countable ∧ (Set.univ : Set ℚ).Countable ∧ (∀ D ⊆ A, D.Countable) ∧
    (A ∪ C).Countable ∧ (A ×ˢ B).Countable :=
  ⟨Set.to_countable _, Set.to_countable _, Set.to_countable _, Set.to_countable _, fun _ h => hA.mono h, hA.union hC,
    hA.prod hB⟩

example := povzetek_stevne ({1} : Set ℕ) ({2} : Set ℕ) {3} (Set.countable_singleton _) (Set.countable_singleton _)
  (Set.countable_singleton _)

/-- Povzetek: (0, 1), ℝ, vsak interval (a, b) z a < b, iracionalna števila; moč ℝ je 𝔠.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#povzetek-nestevne
besedilo: »Neštevne so: $(0, 1)$ (Cantorjev diagonalni argument), $\mathbb{R}$, vsak interval $(a, b)$, iracionalna števila; moč $\mathbb{R}$ je kontinuum $\mathfrak{c}$.« -/
theorem povzetek_nestevne : ¬ (Set.Ioo (0 : ℝ) 1).Countable ∧ ¬ (Set.univ : Set ℝ).Countable ∧
    (∀ a b : ℝ, a < b → ¬ (Set.Ioo a b).Countable) ∧ ¬ {x : ℝ | Irrational x}.Countable ∧ #ℝ = 𝔠 :=
  ⟨enotski, realna.1, fun a b h => by rw [Real.Ioo_countable_iff]; exact not_le.mpr h, primer4, mk_real⟩

example := povzetek_nestevne.2.2.1 2 5 (by norm_num)

/-- Povzetek: |A| ≤ |B| je obstoj injekcije; obe neenakosti dasta enakost.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#povzetek-csb
besedilo: »$|A| \le |B|$ pomeni injekcijo $A \to B$; iz $|A| \le |B|$ in $|B| \le |A|$ sledi $|A| = |B|$.« -/
theorem povzetek_csb (B : Set α) : (#A ≤ #B ↔ ∃ f : A → B, Function.Injective f) ∧ (#A ≤ #B ∧ #B ≤ #A ↔ #A = #B) :=
  ⟨⟨fun ⟨f⟩ => ⟨f, f.injective⟩, fun ⟨f, hf⟩ => ⟨⟨f, hf⟩⟩⟩, ⟨fun h => le_antisymm h.1 h.2, fun h => ⟨h.le, h.ge⟩⟩⟩

/-- Za izpit: Cantorjev izrek; D = {a; a ∉ f(a)} ni slika nobenega elementa.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#izpit-cantor
besedilo: »Cantorjev izrek $|A| < |\mathcal{P}(A)|$ z dokazom (množica $D = \{a \in A ;\ a \notin f(a)\}$).« -/
theorem izpit_cantor {α : Type} (f : α → Set α) : #α < #(Set α) ∧ ∀ d, f d ≠ {a | a ∉ f a} := by
  refine ⟨by rw [Cardinal.mk_set]; exact Cardinal.cantor _, fun d h => ?_⟩
  have h1 : d ∈ f d ↔ d ∉ f d := by rw [Set.ext_iff] at h; exact h d
  tauto

/-! ## Naloga 1 -/

/-- F(a, b) = π(g(a), g(b)). -/
def Fz (q : ℤ × ℤ) : ℕ := p (gZ q.1) (gZ q.2)

/-- F je bijekcija ℤ × ℤ → ℕ.
pomozno -/
theorem Fz_bij : Set.BijOn Fz Set.univ N1 := by
  have h : Set.BijOn (fun q : ℤ × ℤ => (gZ q.1, gZ q.2)) Set.univ (N1 ×ˢ N1) := by
    refine ⟨fun q _ => ⟨(fg _).2, (fg _).2⟩, fun q _ q' _ h => ?_, fun q hq => ⟨(fZ q.1, fZ q.2), trivial, ?_⟩⟩
    · have h1 := (Prod.mk.inj h)
      exact Prod.ext (gZ_bij.injOn trivial trivial h1.1) (gZ_bij.injOn trivial trivial h1.2)
    · exact Prod.ext (gf _ hq.1) (gf _ hq.2)
  have h2 := p_bij.comp h
  exact h2.congr fun q _ => by rw [Function.comp_apply, Fz]

/-- Naloga 1, korak 1: g je inverz funkcije f; g(0) = 1, g(1) = 2, g(−1) = 3.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#naloga-1-inverz
besedilo: »Torej $g(z) = 2z$ za $z > 0$ in $g(z) = 1 - 2z$ za $z \le 0$. Preverimo: $g(0) = 1$, $g(1) = 2$, $g(-1) = 3$.« -/
theorem naloga1_inverz : (∀ z : ℤ, (gZ z : ℤ) = if 0 < z then 2 * z else 1 - 2 * z) ∧ (∀ z, fZ (gZ z) = z) ∧
    (∀ n ∈ N1, gZ (fZ n) = n) ∧ gZ 0 = 1 ∧ gZ 1 = 2 ∧ gZ (-1) = 3 := by
  refine ⟨fun z => ?_, fun z => (fg z).1, gf, by decide, by decide, by decide⟩
  unfold gZ; split_ifs <;> omega

example := naloga1_inverz.2.2.1 1 (le_refl 1)

/-- Naloga 1, korak 2.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#naloga-1-bijekcija
besedilo: »Kompozitum dveh bijekcij je bijekcija, zato je $F$ bijekcija in $\mathbb{Z} \times \mathbb{Z} \sim \mathbb{N}$.« -/
theorem naloga1_bijekcija : Set.BijOn Fz Set.univ N1 ∧ EM (Set.univ : Set (ℤ × ℤ)) N1 := ⟨Fz_bij, em_bij _ Fz_bij⟩

/-- Naloga 1, korak 3.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#naloga-1-korak-3
besedilo: »3. $g(-3) = 1 - 2 \cdot (-3) = 7$ in $g(2) = 2 \cdot 2 = 4$.« -/
theorem naloga1_korak3 : gZ (-3) = 7 ∧ (1 : ℤ) - 2 * (-3) = 7 ∧ gZ 2 = 2 * 2 ∧ 2 * 2 = 4 := by decide

/-- Naloga 1, korak 4.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#naloga-1-korak-4
besedilo: »4. Par $(7, 4)$ leži na diagonali $s = 11$. Pred njo je $\frac{9 \cdot 10}{2} = 45$ parov, zato je $F(-3, 2) = 45 + 7 = 52$.« -/
theorem naloga1_korak4 : 7 + 4 = 11 ∧ pred 11 = 9 * 10 / 2 ∧ 9 * 10 / 2 = 45 ∧ Fz (-3, 2) = 45 + 7 ∧ 45 + 7 = 52 := by
  decide

/-- Naloga 1, korak 5: par (m, n) na mestu 100 ima m + n = 15.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#naloga-1-korak-5
besedilo: »5. Mesto $100$: pred diagonalo $s = 15$ je $\frac{13 \cdot 14}{2} = 91$ parov, pred diagonalo $s = 16$ pa $\frac{14 \cdot 15}{2} = 105$. Ker je $91 < 100 \le 105$, je mesto $100$ na diagonali $s = 15$.« -/
theorem naloga1_korak5 : (pred 15 = 13 * 14 / 2 ∧ 13 * 14 / 2 = 91) ∧ (pred 16 = 14 * 15 / 2 ∧ 14 * 15 / 2 = 105) ∧
    (91 < 100 ∧ 100 ≤ 105) ∧ ∀ q ∈ N1 ×ˢ N1, p q.1 q.2 = 100 → q.1 + q.2 = 15 := by
  refine ⟨by decide, by decide, by decide, fun q hq h => ?_⟩
  rw [p_bij.injOn hq (show (9, 6) ∈ N1 ×ˢ N1 by simp) (h.trans (by decide))]; rfl

example := naloga1_korak5.2.2.2 (9, 6) (by simp) (by decide)

/-- Naloga 1, korak 6.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#naloga-1-korak-6
besedilo: »6. Na njej je to par na mestu $100 - 91 = 9$, torej $m = 9$ in $n = 15 - 9 = 6$.« -/
theorem naloga1_korak6 : 100 - 91 = 9 ∧ 15 - 9 = 6 ∧ p 9 6 = 100 := by decide

/-- Naloga 1, korak 7.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#naloga-1-korak-7
besedilo: »7. Nazaj v $\mathbb{Z}$: $a = f(9) = -\frac{9 - 1}{2} = -4$ in $b = f(6) = \frac{6}{2} = 3$.« -/
theorem naloga1_korak7 : fZ 9 = -((9 - 1) / 2) ∧ -((9 - 1) / 2) = (-4 : ℤ) ∧ fZ 6 = 6 / 2 ∧ (6 : ℤ) / 2 = 3 := by decide

/-- Naloga 1, korak 8.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#naloga-1-korak-8
besedilo: »8. Preverimo: $g(-4) = 1 + 8 = 9$, $g(3) = 6$ in $\pi(9, 6) = 91 + 9 = 100$.« -/
theorem naloga1_korak8 : gZ (-4) = 1 + 8 ∧ 1 + 8 = 9 ∧ gZ 3 = 6 ∧ p 9 6 = 91 + 9 ∧ 91 + 9 = 100 := by decide

/-- Naloga 1, odgovor: na mestu 100 je natanko par (−4, 3).
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#naloga-1
besedilo: »9. Odgovor: $g(z) = 2z$ za $z > 0$, $g(z) = 1 - 2z$ za $z \le 0$; $F(-3, 2) = 52$; na mestu $100$ je par $(-4, 3)$.« -/
theorem naloga1 : (∀ z : ℤ, (gZ z : ℤ) = if 0 < z then 2 * z else 1 - 2 * z) ∧ Fz (-3, 2) = 52 ∧
    ∀ q, (Fz q = 100 ↔ q = (-4, 3)) := by
  have e : Fz (-4, 3) = 100 := by decide
  refine ⟨naloga1_inverz.1, by decide, fun q => ⟨fun h => ?_, fun h => h ▸ e⟩⟩
  have h1 : Fz q = Fz (-4, 3) := h.trans e.symm
  exact Fz_bij.injOn (Set.mem_univ q) (Set.mem_univ _) h1

/-! ## Naloga 2 -/

/-- x je oblike 1/n, n = 1, 2, 3, … -/
def Obrat (x : ℝ) : Prop := ∃ n : ℕ, 1 ≤ n ∧ x = 1 / n

open Classical in
/-- h(0) = 1/2, h(1/n) = 1/(n + 2), sicer h(x) = x. -/
noncomputable def h (x : ℝ) : ℝ := if x = 0 then 1 / 2 else if Obrat x then 1 / (1 / x + 2) else x

/-- Vrednosti h na zaporedju.
pomozno -/
theorem h_obrat (n : ℕ) (hn : 1 ≤ n) : h (1 / n) = 1 / ((n + 2 : ℕ) : ℝ) := by
  have h0 : (n : ℝ) ≠ 0 := by exact_mod_cast (show n ≠ 0 by omega)
  rw [h, ite_eq_right (one_div_ne_zero h0), ite_eq_left ⟨n, hn, rfl⟩, one_div_one_div]; push_cast; rfl
/-- h(0) = 1/2.
pomozno -/
theorem h_nic : h 0 = 1 / ((2 : ℕ) : ℝ) := by rw [h, ite_eq_left rfl]; norm_num
/-- h izven zaporedja.
pomozno -/
theorem h_sicer (x : ℝ) (h0 : x ≠ 0) (h1 : ¬ Obrat x) : h x = x := by rw [h, ite_eq_right h0, ite_eq_right h1]
/-- Vsaka točka zaporedja (0 ali 1/n) se slika v 1/k s k ≥ 2, k = 2 le za 0.
pomozno -/
theorem h_bij : Set.BijOn h (Set.Icc 0 1) (Set.Ioo 0 1) := by
  have inv : ∀ a b : ℕ, 1 ≤ a → 1 ≤ b → (1 : ℝ) / a = 1 / b → a = b := fun a b _ _ e => by
    rw [one_div, one_div, inv_inj] at e
    exact_mod_cast e
  have kos : ∀ x, (∃ k : ℕ, 2 ≤ k ∧ h x = 1 / k ∧ ((x = 0 ∧ k = 2) ∨ (3 ≤ k ∧ x = 1 / ((k - 2 : ℕ) : ℝ)))) ∨
      (x ≠ 0 ∧ ¬ Obrat x ∧ h x = x) := by
    intro x
    by_cases h0 : x = 0
    · exact Or.inl ⟨2, le_rfl, by rw [h0]; exact h_nic, Or.inl ⟨h0, rfl⟩⟩
    by_cases h1 : Obrat x
    · obtain ⟨n, hn, rfl⟩ := h1
      exact Or.inl ⟨n + 2, by omega, h_obrat n hn, Or.inr ⟨by omega, by simp⟩⟩
    · exact Or.inr ⟨h0, h1, h_sicer x h0 h1⟩
  refine ⟨fun x hx => ?_, fun x _ y _ e => ?_, fun y hy => ?_⟩
  · rcases kos x with ⟨k, hk, e, -⟩ | ⟨h0, h1, e⟩
    · have hk' : (2 : ℝ) ≤ k := by exact_mod_cast hk
      rw [e]
      exact ⟨by positivity, by rw [div_lt_one (by linarith)]; linarith⟩
    · rw [e]
      exact ⟨lt_of_le_of_ne hx.1 (Ne.symm h0), lt_of_le_of_ne hx.2 fun h => h1 ⟨1, le_rfl, by rw [h]; norm_num⟩⟩
  · rcases kos x with ⟨k, hk, ex, hx⟩ | ⟨x0, x1, ex⟩ <;> rcases kos y with ⟨l, hl, ey, hy⟩ | ⟨y0, y1, ey⟩
    · rw [ex, ey] at e
      obtain rfl := inv k l (by omega) (by omega) e
      rcases hx with hx | hx <;> rcases hy with hy | hy
      · rw [hx.1, hy.1]
      · omega
      · omega
      · rw [hx.2, hy.2]
    · exact absurd ⟨k, by omega, by rw [← ey, ← e, ex]⟩ y1
    · exact absurd ⟨l, by omega, by rw [← ex, e, ey]⟩ x1
    · rw [← ex, ← ey, e]
  · by_cases h1 : Obrat y
    · obtain ⟨n, hn, rfl⟩ := h1
      have h2 : 2 ≤ n := by
        by_contra h2
        obtain rfl : n = 1 := by omega
        have := hy.2; norm_num at this
      by_cases h3 : n = 2
      · exact ⟨0, ⟨le_rfl, zero_le_one⟩, by rw [h_nic, h3]⟩
      · refine ⟨1 / ((n - 2 : ℕ) : ℝ), ⟨by positivity, ?_⟩, ?_⟩
        · have h4 : (1 : ℝ) ≤ ((n - 2 : ℕ) : ℝ) := by exact_mod_cast (show 1 ≤ n - 2 by omega)
          rw [div_le_one (by linarith)]; exact h4
        · rw [h_obrat _ (by omega), show n - 2 + 2 = n by omega]
    · exact ⟨y, ⟨hy.1.le, hy.2.le⟩, h_sicer y hy.1.ne' h1⟩

/-- 3/10 ni oblike 1/n.
pomozno -/
theorem ni_obrat : ¬ Obrat (3 / 10) := by
  rintro ⟨n, hn, e⟩
  have h0 : (n : ℝ) ≠ 0 := by exact_mod_cast (show n ≠ 0 by omega)
  rw [div_eq_div_iff (by norm_num) h0] at e
  have e1 : 3 * n = 1 * 10 := by exact_mod_cast e
  omega

/-- Zaporedje c₁ = 0, c_k = 1/(k − 1) za k ≥ 2. -/
noncomputable def c (k : ℕ) : ℝ := if k = 1 then 0 else 1 / ((k - 1 : ℕ) : ℝ)

/-- Naloga 2, korak 1: členi zaporedja so različni.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#naloga-2-zaporedje
besedilo: »izberemo zaporedje različnih točk $c_1 = 0$, $c_2 = 1$, $c_3 = \frac{1}{2}$, $c_4 = \frac{1}{3}$, …, torej $c_k = \frac{1}{k-1}$ za $k \ge 2$« -/
theorem naloga2_zaporedje : c 1 = 0 ∧ c 2 = 1 ∧ c 3 = 1 / 2 ∧ c 4 = 1 / 3 ∧
    (∀ k : ℕ, 2 ≤ k → c k = 1 / ((k - 1 : ℕ) : ℝ)) ∧ Set.InjOn c N1 := by
  refine ⟨by simp [c], by simp [c], by simp [c], by norm_num [c], fun k hk => by rw [c, ite_eq_right (by omega)], ?_⟩
  intro a ha b hb e
  have ha : 1 ≤ a := ha
  have hb : 1 ≤ b := hb
  unfold c at e
  split_ifs at e with h1 h2 h2
  · omega
  · have : ((b - 1 : ℕ) : ℝ) ≠ 0 := by exact_mod_cast (show b - 1 ≠ 0 by omega)
    exact absurd e.symm (one_div_ne_zero this)
  · have : ((a - 1 : ℕ) : ℝ) ≠ 0 := by exact_mod_cast (show a - 1 ≠ 0 by omega)
    exact absurd e (one_div_ne_zero this)
  · rw [one_div, one_div, inv_inj] at e
    have e2 : a - 1 = b - 1 := by exact_mod_cast e
    omega

example := naloga2_zaporedje.2.2.2.2.1 3 (by norm_num)

/-- Naloga 2, korak 2: predpis h.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#naloga-2-predpis
besedilo: »2. Predpis: $h(c_k) = c_{k+2}$, to je $h(0) = \frac{1}{2}$ in $h\!\left(\frac{1}{n}\right) = \frac{1}{n+2}$ za $n \in \mathbb{N}$; za vse druge $x$ je $h(x) = x$.« -/
theorem naloga2_predpis : (∀ k ∈ N1, h (c k) = c (k + 2)) ∧ h 0 = 1 / 2 ∧
    (∀ n ∈ N1, h (1 / n) = 1 / ((n : ℝ) + 2)) ∧ ∀ x : ℝ, x ≠ 0 ∧ ¬ Obrat x → h x = x := by
  refine ⟨fun k hk => ?_, by rw [h_nic]; norm_num, fun n hn => by rw [h_obrat n hn]; push_cast; rfl,
    fun x hx => h_sicer x hx.1 hx.2⟩
  have hk : 1 ≤ k := hk
  have e : c (k + 2) = 1 / ((k + 1 : ℕ) : ℝ) := by rw [c, ite_eq_right (by omega)]; rfl
  rw [e, c]
  split_ifs with h1
  · rw [h_nic, h1]
  · rw [h_obrat _ (by omega), show k - 1 + 2 = k + 1 by omega]

example := naloga2_predpis.1 1 (le_refl 1)

/-- Naloga 2, korak 5 (in 3, 4): vsak y iz (0, 1) je slika; če je y = c_k, je k ≥ 3 in y = h(c_{k−2}), sicer y = h(y).
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#naloga-2-surjektivnost
besedilo: »5. Surjektivnost: naj bo $y \in (0, 1)$. Če je $y = c_k$, je $k \ge 3$ in $y = h(c_{k-2})$. Sicer je $y = h(y)$.« -/
theorem naloga2_surjektivnost (y : ℝ) (hy : y ∈ Set.Ioo (0 : ℝ) 1) :
    (∀ k ∈ N1, y = c k → 3 ≤ k ∧ y = h (c (k - 2))) ∧ ((∀ k ∈ N1, y ≠ c k) → y = h y) := by
  have hz := naloga2_zaporedje
  constructor
  · intro k hk e
    have hk : 1 ≤ k := hk
    have h3 : 3 ≤ k := by
      by_contra h3
      have h4 : k = 1 ∨ k = 2 := by omega
      rcases h4 with rfl | rfl
      · rw [hz.1] at e; exact absurd e hy.1.ne'
      · rw [hz.2.1] at e; exact absurd e hy.2.ne
    refine ⟨h3, ?_⟩
    rw [naloga2_predpis.1 (k - 2) (show 1 ≤ k - 2 by omega), show k - 2 + 2 = k by omega]; exact e
  · intro hc
    refine (h_sicer y hy.1.ne' ?_).symm
    rintro ⟨n, hn, e⟩
    exact hc (n + 1) (show 1 ≤ n + 1 by omega) (by rw [e, hz.2.2.2.2.1 (n + 1) (by omega)]; rfl)

example := (naloga2_surjektivnost (1 / 2) (by constructor <;> norm_num)).1 3 (by simp) naloga2_zaporedje.2.2.1.symm

/-- Naloga 2, korak 6.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#naloga-2-vrednosti
besedilo: »6. Vrednosti: $h(0) = \frac{1}{2}$, $h(1) = \frac{1}{3}$, $h\!\left(\frac{1}{5}\right) = \frac{1}{7}$. Število $0{,}3 = \frac{3}{10}$ ni oblike $\frac{1}{n}$, zato $h(0{,}3) = 0{,}3$.« -/
theorem naloga2_vrednosti : h 0 = 1 / 2 ∧ h 1 = 1 / 3 ∧ h (1 / 5) = 1 / 7 ∧ (0.3 : ℝ) = 3 / 10 ∧ ¬ Obrat (3 / 10) ∧
    h 0.3 = 0.3 := by
  have h1 := h_obrat 1 le_rfl
  have h5 := h_obrat 5 (by norm_num)
  norm_num at h1 h5
  refine ⟨naloga2_predpis.2.1, h1, h5, by norm_num, ni_obrat, ?_⟩
  rw [show (0.3 : ℝ) = 3 / 10 by norm_num]
  exact h_sicer _ (by norm_num) ni_obrat

/-- Naloga 2, korak 7: v 1/4 se preslika natanko 1/2.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#naloga-2-cetrtina
besedilo: »7. Iz $\frac{1}{n+2} = \frac{1}{4}$ sledi $n = 2$: v $\frac{1}{4}$ se preslika $\frac{1}{2}$.« -/
theorem naloga2_cetrtina : (∀ n : ℕ, (1 / ((n : ℝ) + 2) = 1 / 4 ↔ n = 2)) ∧
    ∀ x ∈ Set.Icc (0 : ℝ) 1, (h x = 1 / 4 ↔ x = 1 / 2) := by
  have h2 : h (1 / 2) = 1 / 4 := by
    have := h_obrat 2 (by norm_num)
    norm_num at this
    exact this
  refine ⟨fun n => ?_, fun x hx => ⟨fun e => h_bij.injOn hx ⟨by norm_num, by norm_num⟩ (e.trans h2.symm), fun e => e ▸ h2⟩⟩
  rw [one_div, one_div, inv_inj]
  constructor
  · intro e
    have e1 : (n : ℝ) = 2 := by linarith
    exact_mod_cast e1
  · rintro rfl; norm_num

example := naloga2_cetrtina.2 (1 / 2) ⟨by norm_num, by norm_num⟩

/-- Naloga 2, odgovor.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#naloga-2
besedilo: »8. Odgovor: $h$ je bijekcija, zato $[0, 1] \sim (0, 1)$; $h(0) = \frac{1}{2}$, $h(1) = \frac{1}{3}$, $h\!\left(\frac{1}{5}\right) = \frac{1}{7}$, $h(0{,}3) = 0{,}3$, v $\frac{1}{4}$ se preslika $\frac{1}{2}$.« -/
theorem naloga2 : Set.BijOn h (Set.Icc 0 1) (Set.Ioo 0 1) ∧ EM (Set.Icc (0 : ℝ) 1) (Set.Ioo (0 : ℝ) 1) ∧ h 0 = 1 / 2 ∧
    h 1 = 1 / 3 ∧ h (1 / 5) = 1 / 7 ∧ h 0.3 = 0.3 ∧ h (1 / 2) = 1 / 4 :=
  ⟨h_bij, em_bij _ h_bij, naloga2_vrednosti.1, naloga2_vrednosti.2.1, naloga2_vrednosti.2.2.1,
    naloga2_vrednosti.2.2.2.2.2, (naloga2_cetrtina.2 (1 / 2) ⟨by norm_num, by norm_num⟩).mpr rfl⟩

/-! ## Naloga 3 -/

/-- Končne podmnožice ℕ so števne.
pomozno -/
theorem koncne_stevne : {B : Set ℕ | B.Finite}.Countable := by
  refine (Set.countable_range fun F : Finset ℕ => (F : Set ℕ)).mono fun B hB => ?_
  exact ⟨hB.toFinset, hB.coe_toFinset⟩
/-- Potenčna množica ℕ ni števna.
pomozno -/
theorem potencna_nestevna : ¬ (Set.univ : Set (Set ℕ)).Countable := fun hc => by
  obtain ⟨f, hf⟩ := hc.exists_eq_range Set.univ_nonempty
  exact Function.cantor_surjective f (Set.range_eq_univ.mp hf.symm)

/-- Naloga 3, korak 1: množica podmnožic množice {1, …, n} je končna in ima 2ⁿ elementov.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#naloga-3-potenca
besedilo: »Za $n \in \mathbb{N}$ naj bo $\mathcal{F}_n$ množica vseh podmnožic množice $\{1, 2, \dots, n\}$. Ta je končna, ima $2^n$ elementov.« -/
theorem naloga3_potenca (n : ℕ) : {B : Set ℕ | B ⊆ Set.Icc 1 n}.Finite ∧ {B : Set ℕ | B ⊆ Set.Icc 1 n}.ncard = 2 ^ n := by
  refine ⟨(Set.finite_Icc 1 n).finite_subsets, (Set.ncard_powerset _ (Set.finite_Icc 1 n)).trans ?_⟩
  rw [← Finset.coe_Icc, Set.ncard_coe_finset, Nat.card_Icc, Nat.add_sub_cancel]

/-- Naloga 3, korak 2: končne podmnožice so unija množic podmnožic {1, …, n} (tu množice {0, …, n}, ker Lean šteje ℕ od 0), števna in neskončna množica.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#naloga-3-koncne
besedilo: »Torej je $\mathcal{F} = \mathcal{F}_1 \cup \mathcal{F}_2 \cup \dots$ unija števno mnogo končnih (torej števnih) množic in je števna. Ker vsebuje vse enojce $\{n\}$, je neskončna, torej števno neskončna.« -/
theorem naloga3_koncne : {B : Set ℕ | B.Finite} = ⋃ n : ℕ, {B | B ⊆ Set.Iic n} ∧
    (∀ n : ℕ, {B | B ⊆ Set.Iic n}.Finite) ∧ {B : Set ℕ | B.Finite}.Countable ∧ {B : Set ℕ | B.Finite}.Infinite := by
  refine ⟨?_, fun n => (Set.finite_Iic n).finite_subsets, koncne_stevne, ?_⟩
  · ext B
    constructor
    · intro hB
      obtain ⟨n, hn⟩ := Set.Finite.bddAbove hB
      exact Set.mem_iUnion.mpr ⟨n, fun x hx => hn hx⟩
    · intro hB
      obtain ⟨n, hn⟩ := Set.mem_iUnion.mp hB
      exact (Set.finite_Iic n).subset hn
  · exact (Set.infinite_range_of_injective Set.singleton_injective).mono (by rintro _ ⟨n, rfl⟩; exact Set.finite_singleton n)

/-- Naloga 3, korak 4: D = {n; n ∉ Bₙ} se od vsake Bₖ razlikuje v elementu k, zato zaporedje ne zajame vseh podmnožic.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#naloga-3-diagonala
besedilo: »4. Za vsak $k$ velja: $k \in D$ natanko tedaj, ko $k \notin B_k$. Množici $D$ in $B_k$ se torej razlikujeta v elementu $k$, zato $D \ne B_k$ za vsak $k$. A $D \subseteq \mathbb{N}$, protislovje. Takega zaporedja ni.« -/
theorem naloga3_diagonala (B : ℕ → Set ℕ) (D : Set ℕ) (hD : D = {n | n ∉ B n}) :
    (∀ k, (k ∈ D ↔ k ∉ B k)) ∧ (∀ k, D ≠ B k) ∧ ¬ ∀ C : Set ℕ, ∃ k, C = B k := by
  have h1 : ∀ k, (k ∈ D ↔ k ∉ B k) := fun k => by rw [hD]; rfl
  have h2 : ∀ k, D ≠ B k := fun k e => by have := h1 k; rw [← e] at this; tauto
  exact ⟨h1, h2, fun h => let ⟨k, hk⟩ := h D; h2 k hk⟩

example := naloga3_diagonala (fun _ => ∅) Set.univ (by simp)

/-- Naloga 3, korak 3: P(ℕ) ni števna.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#naloga-3-potencna
besedilo: »3. $\mathcal{P}(\mathbb{N})$ je neštevna. Recimo, da je $B_1, B_2, B_3, \dots$ zaporedje, v katerem nastopi vsaka podmnožica $\mathbb{N}$. Naj bo $D = \{n \in \mathbb{N} ;\ n \notin B_n\}$.« -/
theorem naloga3_potencna : ¬ (Set.univ : Set (Set ℕ)).Countable := potencna_nestevna

/-- Naloga 3, korak 5.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#naloga-3-neskoncne
besedilo: »5. $\mathcal{N}$ je neštevna. Velja $\mathcal{P}(\mathbb{N}) = \mathcal{F} \cup \mathcal{N}$. Če bi bila $\mathcal{N}$ števna, bi bila $\mathcal{P}(\mathbb{N})$ unija dveh števnih množic, torej števna, kar nasprotuje koraku 4.« -/
theorem naloga3_neskoncne : (Set.univ : Set (Set ℕ)) = {B | B.Finite} ∪ {B | B.Infinite} ∧
    ¬ {B : Set ℕ | B.Infinite}.Countable := by
  have h1 : (Set.univ : Set (Set ℕ)) = {B | B.Finite} ∪ {B | B.Infinite} := (Set.union_compl_self _).symm
  exact ⟨h1, fun hc => potencna_nestevna (h1 ▸ koncne_stevne.union hc)⟩

/-- Naloga 3, odgovor; splošno: če neštevni množici A odvzamemo števno C, ostane neštevna.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#naloga-3
besedilo: »6. Odgovor: $\mathcal{F}$ je števno neskončna, $\mathcal{N}$ je neštevna. Sklep je enak kot pri $\mathbb{R} = \mathbb{Q} \cup \mathbb{I}$: če neštevni množici odvzamemo števno, ostane neštevna.« -/
theorem naloga3 : ({B : Set ℕ | B.Finite}.Countable ∧ {B : Set ℕ | B.Finite}.Infinite) ∧
    ¬ {B : Set ℕ | B.Infinite}.Countable ∧ ∀ C : Set α, ¬ A.Countable ∧ C.Countable → ¬ (A \ C).Countable :=
  ⟨⟨koncne_stevne, naloga3_koncne.2.2.2⟩, naloga3_neskoncne.2, fun C h hc =>
    h.1 ((hc.union h.2).mono fun x hx => by by_cases hxC : x ∈ C <;> simp [hx, hxC])⟩

example := (naloga3 (Set.univ : Set ℝ)).2.2 {0} ⟨Cardinal.not_countable_real, Set.countable_singleton 0⟩

/-! ## Drugače -/

/-- Uporaba: Lebesguova mera števne množice je 0.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#mera
besedilo: »Števna množica ima dolžino (Lebesguovo mero) $0$.« -/
theorem mera (S : Set ℝ) (hS : S.Countable) : MeasureTheory.volume S = 0 := hS.measure_zero _

example := mera (Set.range ((↑) : ℚ → ℝ)) (Set.countable_range _)

/-- Uporaba: delež iracionalnih števil v [0, 1] (Lebesguova mera, verjetnost pri enakomerni izbiri) je 1.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#mera-iracionalnih
besedilo: »Zato je naključno izbrano število iz $[0, 1]$ z verjetnostjo $1$ iracionalno.« -/
theorem mera_iracionalnih : MeasureTheory.volume (Set.Icc (0 : ℝ) 1) = 1 ∧
    MeasureTheory.volume (Set.Icc (0 : ℝ) 1 ∩ {x | Irrational x}) = 1 := by
  have h : MeasureTheory.volume (Set.range ((↑) : ℚ → ℝ)) = 0 := (Set.countable_range _).measure_zero _
  have e : Set.Icc (0 : ℝ) 1 ∩ {x | Irrational x} = Set.Icc 0 1 \ Set.range ((↑) : ℚ → ℝ) := rfl
  refine ⟨by simp, ?_⟩
  rw [e, MeasureTheory.measure_sdiff_null h]; simp

/-- Korak za korakom, 4.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#korak-preveri
besedilo: »v vrsti za $\mathbb{Z}$ je $f(7) = -\frac{7 - 1}{2} = -3$, pri parih je $\pi(2, 3) = \frac{3 \cdot 4}{2} + 2 = 8$. Formulo vedno preveri na majhnem primeru, npr. $\pi(1, 1) = 1$.« -/
theorem korak_preveri : fZ 7 = -((7 - 1) / 2) ∧ -((7 - 1) / 2) = (-3 : ℤ) ∧ p 2 3 = 3 * 4 / 2 + 2 ∧ 3 * 4 / 2 + 2 = 8 ∧
    p 1 1 = 1 := by decide

/-- Bolj natančno: a ↦ {a} je injekcija; za vsako f: A → P(A) množica D = {a; a ∉ f(a)} ni slika, zato surjekcije ni in |A| < |P(A)|.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#cantor
besedilo: »**Cantorjev izrek.** Za vsako množico $A$ velja $|A| < |\mathcal{P}(A)|$. Injekcija $a \mapsto \{a\}$ da $|A| \le |\mathcal{P}(A)|$. Recimo, da je $f\colon A \to \mathcal{P}(A)$ surjektivna. Naj bo $D = \{a \in A ;\ a \notin f(a)\}$. Ker je $f$ surjektivna, je $D = f(d)$ za neki $d$. Če je $d \in D$, potem po definiciji $D$ velja $d \notin f(d) = D$. Če je $d \notin D$, potem $d \in f(d) = D$. Oboje je protislovje, torej surjekcije ni.« -/
theorem cantor {α : Type} : #α < #(Set α) ∧ Function.Injective (fun a : α => ({a} : Set α)) ∧
    (∀ (f : α → Set α) (d : α), {a | a ∉ f a} ≠ f d) ∧ ¬ ∃ f : α → Set α, Function.Surjective f :=
  ⟨(izpit_cantor fun _ => ∅).1, Set.singleton_injective, fun f d => ((izpit_cantor f).2 d).symm,
    fun ⟨f, hf⟩ => Function.cantor_surjective f hf⟩

/-- Bolj natančno: ℵ₀ = |ℕ| < |P(ℕ)| < |P(P(ℕ))|, za vsako množico je večja; |P(ℕ)| = 𝔠.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#posledica
besedilo: »Posledica: $\aleph_0 = |\mathbb{N}| < |\mathcal{P}(\mathbb{N})| < |\mathcal{P}(\mathcal{P}(\mathbb{N}))| < \dots$ Neskončnosti ni konca. Velja $|\mathcal{P}(\mathbb{N})| = \mathfrak{c}$« -/
theorem posledica : ℵ₀ = #ℕ ∧ #ℕ < #(Set ℕ) ∧ #(Set ℕ) < #(Set (Set ℕ)) ∧ (∀ α : Type, #α < #(Set α)) ∧ #(Set ℕ) = 𝔠 :=
  ⟨Cardinal.mk_nat.symm, cantor.1, cantor.1, fun _ => cantor.1, Cardinal.mk_set_nat⟩

/-- Bolj natančno: A je neskončna natanko tedaj, ko je enako močna s kakšno svojo pravo podmnožico; n ↦ n + 1 je bijekcija ℕ → ℕ \ {1}.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#dedekind
besedilo: »Množica je neskončna natanko tedaj, ko je enako močna s kakšno svojo pravo podmnožico (ob predpostavki izbirnega aksioma). Primer: $\mathbb{N} \sim \mathbb{N} \setminus \{1\}$ prek $n \mapsto n + 1$.« -/
theorem dedekind : (A.Infinite ↔ ∃ C ⊂ A, EM A C) ∧ Set.BijOn (fun n : ℕ => n + 1) N1 (N1 \ {1}) ∧ EM N1 (N1 \ {1}) := by
  have hb : Set.BijOn (fun n : ℕ => n + 1) N1 (N1 \ {1}) := by
    refine ⟨fun n hn => ?_, fun n _ m _ h => Nat.succ_injective h, fun s hs => ?_⟩
    · have h1 : 1 ≤ n := hn
      exact ⟨show 1 ≤ n + 1 by omega, show ¬ n + 1 = 1 by omega⟩
    · have h1 : 1 ≤ s := hs.1
      have h2 : ¬ s = 1 := hs.2
      exact ⟨s - 1, show 1 ≤ s - 1 by omega, show s - 1 + 1 = s by omega⟩
  refine ⟨⟨fun h => ?_, fun ⟨C, hC, hE⟩ hA => ?_⟩, hb, em_bij _ hb⟩
  · obtain ⟨a, ha⟩ := h.nonempty
    refine ⟨A \ {a}, ⟨Set.sdiff_subset, fun h1 => (h1 ha).2 rfl⟩, (enako_mocni A _).2.mpr ?_⟩
    have hi : (A \ {a}).Infinite := h.sdiff (Set.finite_singleton a)
    have h2 := Cardinal.mk_insert (s := A \ {a}) (a := a) fun h => h.2 rfl
    rw [Set.insert_sdiff_singleton, Set.insert_eq_of_mem ha, Cardinal.add_one_eq (Cardinal.infinite_iff.mp hi.to_subtype)] at h2
    exact h2
  · obtain ⟨g, hg⟩ := hE
    have h1 := Set.ncard_lt_ncard hC hA
    rw [← Nat.card_coe_set_eq, ← Nat.card_coe_set_eq, Nat.card_congr (Equiv.ofBijective g hg)] at h1
    exact lt_irrefl _ h1

/-- Bolj natančno: injekciji x ↦ (x + 1)/2 in identiteta dasta [0, 1) ∼ (0, 1).
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#csb-primer
besedilo: »Primer: $[0, 1) \sim (0, 1)$, ker $x \mapsto \frac{x + 1}{2}$ injektivno slika $[0, 1)$ v $(0, 1)$, identiteta pa $(0, 1)$ v $[0, 1)$.« -/
theorem csb_primer : EM (Set.Ico (0 : ℝ) 1) (Set.Ioo (0 : ℝ) 1) ∧
    Set.MapsTo (fun x : ℝ => (x + 1) / 2) (Set.Ico 0 1) (Set.Ioo 0 1) ∧
    Set.InjOn (fun x : ℝ => (x + 1) / 2) (Set.Ico 0 1) ∧ Set.Ioo (0 : ℝ) 1 ⊆ Set.Ico 0 1 := by
  have h1 : Set.MapsTo (fun x : ℝ => (x + 1) / 2) (Set.Ico 0 1) (Set.Ioo 0 1) := fun x hx =>
    ⟨by dsimp only; linarith [hx.1], by dsimp only; linarith [hx.2]⟩
  have h2 : Set.InjOn (fun x : ℝ => (x + 1) / 2) (Set.Ico 0 1) := fun x _ y _ e => by
    have e1 : (x + 1) / 2 = (y + 1) / 2 := e
    linarith
  have h3 : Set.Ioo (0 : ℝ) 1 ⊆ Set.Ico 0 1 := Set.Ioo_subset_Ico_self
  exact ⟨csb _ _ (h1.restrict _ _ _) (Set.inclusion h3) (h1.restrict_inj.mpr h2) (Set.inclusion_injective h3), h1, h2, h3⟩

/-! ## Preveri se -/

/-- Kviz: soda števila.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#kviz-soda
besedilo: »$f(n) = 2n$ je injektivna in zadene vsako sodo število, zato $S \sim \mathbb{N}$.« -/
theorem kviz_soda : Set.InjOn (fun n : ℕ => 2 * n) N1 ∧ Set.SurjOn (fun n : ℕ => 2 * n) N1 Soda ∧ EM Soda N1 :=
  ⟨soda_bij.injOn, soda_bij.surjOn, soda.2.1⟩

/-- Kviz: 6 parov pred diagonalo 5.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#kviz-diagonala
besedilo: »Pred diagonalo $5$ je že $1 + 2 + 3 = 6$ parov.« -/
theorem kviz_diagonala : pred 5 = 1 + 2 + 3 ∧ 1 + 2 + 3 = 6 := by decide

/-- Kviz: 6 je število parov pred diagonalo, mesto je 6 + 2.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#kviz-pristej
besedilo: »To je število parov pred diagonalo $m + n = 5$. Prišteti moraš še $m = 2$.« -/
theorem kviz_pristej : 2 + 3 = 5 ∧ pred 5 = 6 ∧ p 2 3 = pred 5 + 2 := by decide

/-- Kviz: par (2, 3) je na mestu 8.
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#kviz-mesto
besedilo: »Pred diagonalo $s = 5$ je $\frac{3 \cdot 4}{2} = 6$ parov, na diagonali je $(2, 3)$ drugi: $6 + 2 = 8$.« -/
theorem kviz_mesto : pred 5 = 3 * 4 / 2 ∧ 3 * 4 / 2 = 6 ∧ p 2 3 = 6 + 2 ∧ 6 + 2 = 8 := by decide

/-- Kviz: 4x − 1 je bijekcija (0, 1) → (−1, 3).
trditev: UNI-ULFMF-LOGIKA/moc-mnozic#kviz-interval
besedilo: »$f(0) = -1$ in $f(1) = 3$; linearna funkcija s pozitivnim naklonom je injektivna in zadene vsako točko vmes, zato je bijekcija $(0, 1) \to (-1, 3)$.« -/
theorem kviz_interval : (4 : ℝ) * 0 - 1 = -1 ∧ (4 : ℝ) * 1 - 1 = 3 ∧
    Set.BijOn (fun x : ℝ => 4 * x - 1) (Set.Ioo 0 1) (Set.Ioo (-1) 3) := by
  refine ⟨by norm_num, by norm_num, fun x hx => ⟨?_, ?_⟩, fun x _ y _ e => ?_, fun y hy => ⟨(y + 1) / 4, ⟨?_, ?_⟩, ?_⟩⟩
  · dsimp only; linarith [hx.1]
  · dsimp only; linarith [hx.2]
  · have e1 : 4 * x - 1 = 4 * y - 1 := e
    linarith
  · linarith [hy.1]
  · linarith [hy.2]
  · dsimp only; ring

end Evklid.Lekcije.UNI_ULFMF_LOGIKA.MocMnozic
