/-
vir: content/lessons/UNI-ULFKKT-STATVAR/klasicna-verjetnost.md
sha256: 57256dec5863c0d8b5b96c54d1d4d34ce575e24399caf701b37211de1f8e9435
Model: splošna pravila veljajo za poljubno verjetnostno mero μ na merljivem prostoru, P(A) je `μ.real A`, P(A | B) je
Mathlibova pogojna mera `ProbabilityTheory.cond` (`pog`). Klasična verjetnost je `klas A` = |A|/|Ω|. Naloge s hipotezami
(bolezen, šarža, obrat) so v modelu `model h t`: hipoteza i ima verjetnost h i, dogodek E ima pri njej verjetnost t i;
`Pk` in `Pp` sta verjetnost in pogojna verjetnost v končnem modelu z utežmi. Odstotki so deleži.
Približki so dokazani z mejo polovice zadnjega zapisanega mesta (ali manjšo).
Ni v Leanu: zgodba, risbe, analogije, opombe o rabi v stroki; formula za razporeditve z enakimi elementi (navedena brez
dokaza); povprečna pogostost mesta v genomu; opis pogojne neodvisnosti testov (v modelu je vgrajena kot produkt).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFKKT_STATVAR.KlasicnaVerjetnost

open Finset MeasureTheory
open scoped Nat

/-- Klasična verjetnost: ugodni izidi deljeno z vsemi. -/
def klas {Ω : Type*} [Fintype Ω] (A : Finset Ω) : ℚ := #A / Fintype.card Ω

/-- Klasična pogojna verjetnost. -/
def klasPog {Ω : Type*} [DecidableEq Ω] (A B : Finset Ω) : ℚ := #(A ∩ B) / #B

/-- Pogojna verjetnost dogodka A pri pogoju B za mero μ. -/
noncomputable def pog {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) (A B : Set Ω) : ℝ :=
  (ProbabilityTheory.cond μ B).real A

/-- Verjetnost v končnem modelu z utežmi p. -/
def Pk {Ω : Type*} (p : Ω → ℚ) (A : Finset Ω) : ℚ := ∑ x ∈ A, p x

/-- Pogojna verjetnost v končnem modelu. -/
def Pp {Ω : Type*} [DecidableEq Ω] (p : Ω → ℚ) (A B : Finset Ω) : ℚ := Pk p (A ∩ B) / Pk p B

/-- Hipoteza i ima verjetnost h i; dogodek E (druga komponenta) ima pri njej verjetnost t i. -/
def model {ι : Type*} (h t : ι → ℚ) : ι × Bool → ℚ := fun x => h x.1 * if x.2 then t x.1 else 1 - t x.1

/-- Dogodek »velja hipoteza i«. -/
def hip {ι : Type*} [Fintype ι] [DecidableEq ι] (i : ι) : Finset (ι × Bool) := {i} ×ˢ univ

/-- Dogodek E. -/
def dogodekE (ι : Type*) [Fintype ι] : Finset (ι × Bool) := univ ×ˢ {true}

/-- Pošten kovanec kot mera, za zglede izpolnljivosti. -/
noncomputable def kov : Measure Bool := (2⁻¹ : ENNReal) • (Measure.dirac true + Measure.dirac false)

instance : IsProbabilityMeasure kov :=
  ⟨by rw [kov, _root_.smul_apply, _root_.add_apply, measure_univ, measure_univ, one_add_one_eq_two, smul_eq_mul,
    ENNReal.inv_mul_cancel (by simp) (by simp)]⟩

/-- Pomožno: vsaka stran kovanca ima verjetnost 1/2.
pomozno -/
theorem kov_stran (b : Bool) : kov.real {b} = 1 / 2 := by
  cases b <;> simp [kov, Measure.real]

/-- Pomožno: gotov dogodek ima pozitivno verjetnost.
pomozno -/
theorem kov_univ : 0 < kov.real Set.univ := by rw [probReal_univ]; norm_num

/-- Pomožno: pogojna verjetnost je P(A ∩ B)/P(B).
pomozno -/
theorem pog_def {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ] 
    (A B : Set Ω) (hB : MeasurableSet B) : pog μ A B = μ.real (A ∩ B) / μ.real B := by
  rw [pog, Measure.real, ProbabilityTheory.cond_apply hB, ENNReal.toReal_mul, ENNReal.toReal_inv, Set.inter_comm,
    div_eq_inv_mul]
  rfl

/-- Pomožno: vsota po popolnem sistemu.
pomozno -/
theorem popolna {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ] 
    {n : ℕ} (H : Fin n → Set Ω) (hm : ∀ i, MeasurableSet (H i)) (hd : ∀ i j, i ≠ j → Disjoint (H i) (H j))
    (hu : ⋃ i, H i = Set.univ) (hp : ∀ i, 0 < μ.real (H i)) (A : Set Ω) (hA : MeasurableSet A) :
    μ.real A = ∑ i, μ.real (A ∩ H i) ∧ ∀ i, μ.real (A ∩ H i) = μ.real (H i) * pog μ A (H i) := by
  constructor
  · have h : A = ⋃ i ∈ (univ : Finset (Fin n)), A ∩ H i := by
      simp only [Finset.mem_univ, Set.iUnion_true, ← Set.inter_iUnion, hu, Set.inter_univ]
    conv_lhs => rw [h]
    exact measureReal_biUnion_finset (fun i _ j _ hij => (hd i j hij).mono Set.inter_subset_right Set.inter_subset_right)
      fun i _ => hA.inter (hm i)
  · intro i
    rw [pog_def μ A _ (hm i), mul_div_cancel₀ _ (hp i).ne']

/-- Pomožno: v modelu imajo hipoteze verjetnosti h i.
pomozno -/
theorem model_hip {ι : Type*} [Fintype ι] [DecidableEq ι] (h t : ι → ℚ) (i : ι) : Pk (model h t) (hip i) = h i := by
  simp [Pk, hip, model]; ring

/-- Pomožno: v modelu ima E verjetnost ∑ h i · t i.
pomozno -/
theorem model_E {ι : Type*} [Fintype ι] (h t : ι → ℚ) : Pk (model h t) (dogodekE ι) = ∑ i, h i * t i := by
  simp [Pk, dogodekE, model]

/-- Pomožno: presek hipoteze in E.
pomozno -/
theorem model_presek {ι : Type*} [Fintype ι] [DecidableEq ι] (h t : ι → ℚ) (i : ι) :
    Pk (model h t) (hip i ∩ dogodekE ι) = h i * t i := by
  have e : hip i ∩ dogodekE ι = {(i, true)} := by ext ⟨a, b⟩; simp [hip, dogodekE]
  simp [e, Pk, model]

/-- Pomožno: pogojna verjetnost E pri hipotezi i je t i.
pomozno -/
theorem model_pogojna {ι : Type*} [Fintype ι] [DecidableEq ι] (h t : ι → ℚ) (i : ι) (hi : h i ≠ 0) :
    Pp (model h t) (dogodekE ι) (hip i) = t i := by
  rw [Pp, inter_comm, model_presek, model_hip, mul_div_cancel_left₀ _ hi]

/-- Pomožno: Bayesova formula v modelu.
pomozno -/
theorem model_bayes {ι : Type*} [Fintype ι] [DecidableEq ι] (h t : ι → ℚ) (i : ι) :
    Pp (model h t) (hip i) (dogodekE ι) = h i * t i / ∑ j, h j * t j := by
  rw [Pp, model_presek, model_E]

/-! ## Razlaga: verjetnost -/

/-- Definicija: če so izidi enako verjetni, je P(A) = |A|/|Ω|.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#klasicna
besedilo: »$$P(A) = \frac{|A|}{|\Omega|},$$« -/
theorem klasicna {Ω : Type*} [Fintype Ω] [MeasurableSpace Ω] [MeasurableSingletonClass Ω] (μ : Measure Ω)
    [IsProbabilityMeasure μ] (h : ∀ x y : Ω, μ.real {x} = μ.real {y}) (A : Finset Ω) :
    μ.real (A : Set Ω) = #A / Fintype.card Ω ∧ (klas A : ℝ) = #A / Fintype.card Ω := by
  refine ⟨?_, by simp [klas]⟩
  have hs : ∀ (x : Ω) (B : Finset Ω), μ.real (B : Set Ω) = #B * μ.real {x} := by
    intro x B
    rw [← sum_measureReal_singleton, Finset.sum_congr rfl fun y _ => h y x, sum_const, nsmul_eq_mul]
  rcases A.eq_empty_or_nonempty with rfl | ⟨x, -⟩
  · simp
  · have h1 := hs x univ
    rw [coe_univ, probReal_univ, card_univ] at h1
    have h0 : (Fintype.card Ω : ℝ) ≠ 0 := by intro h2; rw [h2] at h1; simp at h1
    rw [hs x A, eq_div_iff h0, mul_assoc, mul_comm (μ.real {x}), ← h1, mul_one]
example := klasicna kov (fun x y => by rw [kov_stran, kov_stran]) {true}

/-- Kolmogorovovi aksiomi (tudi za števno mnogo dogodkov).
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#aksiomi
besedilo: »$P(A) \geq 0$, $P(\Omega) = 1$ in za nezdružljive dogodke ($A \cap B = \emptyset$) $P(A \cup B) = P(A) + P(B)$ (natančneje: verjetnost unije števno mnogo paroma nezdružljivih dogodkov je vsota njihovih verjetnosti« -/
theorem aksiomi {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ] : (∀ A, 0 ≤ μ.real A) ∧
    μ.real Set.univ = 1 ∧ (∀ A B, MeasurableSet B → A ∩ B = ∅ → μ.real (A ∪ B) = μ.real A + μ.real B) ∧
    ∀ A : ℕ → Set Ω, (∀ i, MeasurableSet (A i)) → (∀ i j, i ≠ j → Disjoint (A i) (A j)) → μ (⋃ i, A i) = ∑' i, μ (A i) :=
  ⟨fun _ => measureReal_nonneg, probReal_univ,
    fun _ _ hB h => measureReal_union (Set.disjoint_iff_inter_eq_empty.mpr h) hB,
    fun _ hm hd => measure_iUnion (fun i j hij => hd i j hij) hm⟩
example := (aksiomi kov).2.2.1 {true} {false} (by simp) (by simp)
example := (aksiomi kov).2.2.2 (fun _ => ∅) (fun _ => MeasurableSet.empty) (fun _ _ _ => disjoint_bot_left)

/-- Klasična definicija izpolnjuje aksiome.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#klasicna-aksiomi
besedilo: »Klasična definicija jih izpolnjuje.« -/
theorem klasicna_aksiomi {Ω : Type*} [Fintype Ω] [Nonempty Ω] [DecidableEq Ω] : (∀ A : Finset Ω, 0 ≤ klas A) ∧
    klas (univ : Finset Ω) = 1 ∧ ∀ A B : Finset Ω, A ∩ B = ∅ → klas (A ∪ B) = klas A + klas B := by
  refine ⟨fun A => by unfold klas; positivity, ?_, fun A B h => ?_⟩
  · rw [klas, card_univ, div_self]; exact_mod_cast Fintype.card_ne_zero
  · rw [klas, card_union_of_disjoint (disjoint_iff_inter_eq_empty.mpr h)]; push_cast; rw [add_div]; rfl
example := (klasicna_aksiomi (Ω := Fin 6)).2.2 {0} {1} (by decide)

/-- Nasprotni dogodek.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#nasprotni
besedilo: »$P(A^c) = 1 - P(A)$, ker sta $A$ in $A^c$ nezdružljiva in skupaj dasta $\Omega$;« -/
theorem nasprotni {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ] (A : Set Ω)
    (hA : MeasurableSet A) : μ.real Aᶜ = 1 - μ.real A ∧ A ∩ Aᶜ = ∅ ∧ A ∪ Aᶜ = Set.univ :=
  ⟨probReal_compl_eq_one_sub hA, Set.inter_compl_self A, Set.union_compl_self A⟩
example := nasprotni kov {true} (by simp)

/-- Vsota poljubnih dogodkov.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#unija
besedilo: »$$P(A \cup B) = P(A) + P(B) - P(A \cap B).$$« -/
theorem unija {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ] (A B : Set Ω)
    (hB : MeasurableSet B) : μ.real (A ∪ B) = μ.real A + μ.real B - μ.real (A ∩ B) := by
  rw [← measureReal_union_add_inter hB]; ring
example := unija kov {true} {false} (by simp)

/-- Dokaz formule za unijo: razpad na nezdružljive dele.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#unija-dokaz
besedilo: »$A \cup B$ razpade na nezdružljiva dela $A$ in $B \setminus A$, $B$ pa na nezdružljiva dela $A \cap B$ in $B \setminus A$. Torej $P(A \cup B) = P(A) + P(B \setminus A)$ in $P(B \setminus A) = P(B) - P(A \cap B)$« -/
theorem unija_dokaz {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ] (A B : Set Ω)
    (hA : MeasurableSet A) (hB : MeasurableSet B) : (A ∪ B = A ∪ B \ A ∧ Disjoint A (B \ A)) ∧
    (B = A ∩ B ∪ B \ A ∧ Disjoint (A ∩ B) (B \ A)) ∧ μ.real (A ∪ B) = μ.real A + μ.real (B \ A) ∧
    μ.real (B \ A) = μ.real B - μ.real (A ∩ B) := by
  have h1 : Disjoint A (B \ A) := Set.disjoint_sdiff_right
  have h2 : B = A ∩ B ∪ B \ A := by rw [Set.inter_comm, Set.inter_union_sdiff]
  have h3 : Disjoint (A ∩ B) (B \ A) := h1.mono_left Set.inter_subset_left
  refine ⟨⟨Set.union_sdiff_self.symm, h1⟩, ⟨h2, h3⟩, ?_, ?_⟩
  · rw [← Set.union_sdiff_self, measureReal_union h1 (hB.diff hA)]
  · have h4 := measureReal_union (μ := μ) h3 (hB.diff hA)
    rw [← h2] at h4
    linarith
example := unija_dokaz kov {true} {false} (by simp) (by simp)

/-! ## Razlaga: štetje -/

/-- Zaporedja prvih k izbir (zadnja izbira je na začetku seznama); `m l` je množica možnosti po dosedanjih izbirah l. -/
def zaporedja {α : Type*} [DecidableEq α] (m : List α → Finset α) : ℕ → Finset (List α)
  | 0 => {[]}
  | k + 1 => (zaporedja m k).biUnion fun l => (m l).image (· :: l)

/-- Pravilo produkta za k korakov: množica možnosti sme biti odvisna od prejšnjih izbir, njihovo število ne.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#pravilo-produkta
besedilo: »Če izbiro opravimo v $k$ zaporednih korakih in je v $i$-tem koraku $n_i$ možnosti (ne glede na prejšnje izbire), je vseh izbir $n_1 \cdot n_2 \cdots n_k$.« -/
theorem pravilo_produkta {α : Type*} [DecidableEq α] (m : List α → Finset α) (n : ℕ → ℕ) (k : ℕ)
    (h : ∀ i < k, ∀ l ∈ zaporedja m i, #(m l) = n i) : #(zaporedja m k) = ∏ i ∈ range k, n i := by
  induction k with
  | zero => simp [zaporedja]
  | succ k ih =>
    rw [prod_range_succ, ← ih fun i hi => h i (hi.trans k.lt_succ_self), zaporedja, card_biUnion]
    · rw [sum_congr rfl fun l hl => (card_image_of_injective _ (fun _ _ e => (List.cons.inj e).1)).trans
        (h k k.lt_succ_self l hl), sum_const, smul_eq_mul]
    · intro a _ b _ hab
      simp only [disjoint_left, mem_image, not_exists, not_and]
      rintro _ ⟨x, _, rfl⟩ y _ hy
      exact hab (List.cons.inj hy).2.symm
example := pravilo_produkta (fun l : List (Fin 4) => univ \ l.toFinset) (4 - ·) 3 (by decide +kernel)

/-- Permutacije so izbire k = n brez ponavljanja.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#permutacije
besedilo: »Pri $k = n$ brez ponavljanja dobimo **permutacije**, $n!$« -/
theorem permutacije (n : ℕ) : Fintype.card (Fin n ↪ Fin n) = n ! := by
  rw [Fintype.card_embedding_eq, Fintype.card_fin, Nat.descFactorial_self]

/-- Število kombinacij.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#kombinacije
besedilo: »$$\binom{n}{k} = \frac{n!}{k!\,(n-k)!}.$$« -/
theorem kombinacije (n k : ℕ) (hk : k ≤ n) : #(powersetCard k (univ : Finset (Fin n))) = n.choose k ∧
    (n.choose k : ℚ) = (n ! : ℚ) / ((k ! : ℚ) * ((n - k)! : ℚ)) :=
  ⟨by rw [card_powersetCard, card_univ, Fintype.card_fin], Nat.cast_choose ℚ hk⟩
example := kombinacije 12 5 (by norm_num)

/-- Vrstica tabele »s ponavljanjem«: urejeno n^k, neurejeno (multimnožica velikosti k) C(n + k − 1, k).
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#s-ponavljanjem
besedilo: »| s ponav. | $n^k$ | $\dbinom{n+k-1}{k}$ |« -/
theorem s_ponavljanjem (n k : ℕ) : Fintype.card (Fin k → Fin n) = n ^ k ∧
    Fintype.card (Sym (Fin n) k) = (n + k - 1).choose k :=
  ⟨by simp, by rw [Sym.card_sym_eq_choose, Fintype.card_fin]⟩

/-- Zgleda iz biologije: 4096 zaporedij DNA, 792 izbir miši.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#dna-in-misi
besedilo: »zaporedje DNA dolžine $6$ iz štirih nukleotidov je urejena izbira s ponavljanjem, $4^6 = 4096$ možnosti; izbira $5$ miši izmed $12$ za poskus je neurejena izbira brez ponavljanja, $\binom{12}{5} = 792$ možnosti.« -/
theorem dna_in_misi : Fintype.card (Fin 6 → Fin 4) = 4 ^ 6 ∧ 4 ^ 6 = 4096 ∧
    #(powersetCard 5 (univ : Finset (Fin 12))) = Nat.choose 12 5 ∧ Nat.choose 12 5 = 792 :=
  ⟨by simp, rfl, (kombinacije 12 5 (by norm_num)).1, by decide +kernel⟩

/-! ## Razlaga: pogojna verjetnost -/

/-- Definicija pogojne verjetnosti.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#pogojna
besedilo: »Za dogodek $B$ s $P(B) > 0$ je **pogojna verjetnost** dogodka $A$ pri pogoju $B$  $$P(A \mid B) = \frac{P(A \cap B)}{P(B)}.$$« -/
theorem pogojna {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) (A B : Set Ω) [IsProbabilityMeasure μ]
    (hB : MeasurableSet B) (_h0 : 0 < μ.real B) :
    (ProbabilityTheory.cond μ B).real A = μ.real (A ∩ B) / μ.real B := pog_def μ A B hB
example := pogojna kov {true} {true} (by simp) (by rw [kov_stran]; norm_num)

/-- Definicija pogojne verjetnosti, sama formula.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#pogojna-formula
besedilo: »$$P(A \mid B) = \frac{P(A \cap B)}{P(B)}.$$« -/
theorem pogojna_formula {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) (A B : Set Ω) [IsProbabilityMeasure μ]
    (hB : MeasurableSet B) (_h0 : 0 < μ.real B) : pog μ A B = μ.real (A ∩ B) / μ.real B := pog_def μ A B hB
example := pogojna_formula kov {true} {true} (by simp) (by rw [kov_stran]; norm_num)

/-- Pri enako verjetnih izidih je pogojna verjetnost |A ∩ B|/|B|; pravilo množenja.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#pravilo-mnozenja
besedilo: »Pri enako verjetnih izidih je to natanko $|A \cap B|/|B|$ iz tabele. Iz definicije sledi **pravilo množenja** $P(A \cap B) = P(B)\,P(A \mid B)$.« -/
theorem pravilo_mnozenja : (∀ {Ω : Type} [Fintype Ω] [DecidableEq Ω] (A B : Finset Ω), 0 < #B →
      klas (A ∩ B) / klas B = #(A ∩ B) / #B) ∧
    ∀ {Ω : Type} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ] (A B : Set Ω), MeasurableSet B →
      0 < μ.real B → μ.real (A ∩ B) = μ.real B * pog μ A B := by
  refine ⟨fun {Ω} _ _ A B hB => ?_, fun μ _ A B hB h => by rw [pog_def μ A B hB, mul_div_cancel₀ _ h.ne']⟩
  have h : (Fintype.card Ω : ℚ) ≠ 0 := by
    obtain ⟨x, -⟩ := card_pos.mp hB
    have : Nonempty Ω := ⟨x⟩
    exact_mod_cast Fintype.card_ne_zero
  rw [klas, klas, div_div_div_cancel_right₀ h]
example := pravilo_mnozenja.1 ({5} : Finset (Fin 6)) {1, 3, 5} (by decide)
example := pravilo_mnozenja.2 kov {true} {true} (by simp) (by rw [kov_stran]; norm_num)

/-- Verjetnosti stanj v uvodu: bolan (true) 0,001, zdrav 0,999. -/
def stanje : Bool → ℚ := fun d => if d then 0.001 else 0.999

/-- Verjetnost pozitivnega testa pri bolnem 0,99, pri zdravem 0,05. -/
def test : Bool → ℚ := fun d => if d then 0.99 else 0.05

/-- Uvod: P(pozitiven | bolan) = 0,99, P(bolan | pozitiven) ≈ 0,02.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#razlicni
besedilo: »sta različni števili. V uvodu je $P(\text{pozitiven} \mid \text{bolan}) = 0{,}99$, $P(\text{bolan} \mid \text{pozitiven})$ pa le okoli $0{,}02$« -/
theorem razlicni : Pp (model stanje test) (dogodekE Bool) (hip true) = 0.99 ∧
    |Pp (model stanje test) (hip true) (dogodekE Bool) - 0.02| < 0.005 ∧
    Pp (model stanje test) (dogodekE Bool) (hip true) ≠ Pp (model stanje test) (hip true) (dogodekE Bool) := by
  rw [model_pogojna _ _ _ (by norm_num [stanje]), model_bayes, abs_lt]
  norm_num [stanje, test]

/-- Formula o popolni verjetnosti.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#popolna-verjetnost
besedilo: »Naj dogodki $H_1, \dots, H_n$ tvorijo **popoln sistem**: so paroma nezdružljivi, njihova unija je $\Omega$ in $P(H_i) > 0$. Potem je za vsak dogodek $A$  $$P(A) = \sum_{i=1}^{n} P(H_i)\,P(A \mid H_i).$$« -/
theorem popolna_verjetnost {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ] {n : ℕ}
    (H : Fin n → Set Ω) (hm : ∀ i, MeasurableSet (H i)) (hd : ∀ i j, i ≠ j → Disjoint (H i) (H j))
    (hu : ⋃ i, H i = Set.univ) (hp : ∀ i, 0 < μ.real (H i)) (A : Set Ω) (hA : MeasurableSet A) :
    μ.real A = ∑ i, μ.real (H i) * pog μ A (H i) := by
  obtain ⟨h1, h2⟩ := popolna μ H hm hd hu hp A hA
  rw [h1, Finset.sum_congr rfl fun i _ => h2 i]
example := popolna_verjetnost kov (fun _ : Fin 1 => Set.univ) (fun _ => MeasurableSet.univ) (fun i j h => absurd (Subsingleton.elim i j) h)
  (Set.iUnion_const _) (fun _ => kov_univ) {true} (by simp)

/-- Formula o popolni verjetnosti, sama enačba.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#popolna-formula
besedilo: »$$P(A) = \sum_{i=1}^{n} P(H_i)\,P(A \mid H_i).$$« -/
theorem popolna_formula {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ] {n : ℕ}
    (H : Fin n → Set Ω) (hm : ∀ i, MeasurableSet (H i)) (hd : ∀ i j, i ≠ j → Disjoint (H i) (H j))
    (hu : ⋃ i, H i = Set.univ) (hp : ∀ i, 0 < μ.real (H i)) (A : Set Ω) (hA : MeasurableSet A) :
    μ.real A = ∑ i, μ.real (H i) * pog μ A (H i) := popolna_verjetnost μ H hm hd hu hp A hA
example := popolna_formula kov (fun _ : Fin 1 => Set.univ) (fun _ => MeasurableSet.univ) (fun i j h => absurd (Subsingleton.elim i j) h)
  (Set.iUnion_const _) (fun _ => kov_univ) {true} (by simp)

/-- Dokaz formule o popolni verjetnosti.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#popolna-dokaz
besedilo: »$A = (A \cap H_1) \cup \dots \cup (A \cap H_n)$, deli so paroma nezdružljivi, zato $P(A) = \sum P(A \cap H_i)$; vsak člen po pravilu množenja zapišemo kot $P(H_i)\,P(A \mid H_i)$« -/
theorem popolna_dokaz {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ] {n : ℕ}
    (H : Fin n → Set Ω) (hm : ∀ i, MeasurableSet (H i)) (hd : ∀ i j, i ≠ j → Disjoint (H i) (H j))
    (hu : ⋃ i, H i = Set.univ) (hp : ∀ i, 0 < μ.real (H i)) (A : Set Ω) (hA : MeasurableSet A) :
    A = ⋃ i, A ∩ H i ∧ (∀ i j, i ≠ j → Disjoint (A ∩ H i) (A ∩ H j)) ∧ μ.real A = ∑ i, μ.real (A ∩ H i) ∧
    ∀ i, μ.real (A ∩ H i) = μ.real (H i) * pog μ A (H i) := by
  obtain ⟨h1, h2⟩ := popolna μ H hm hd hu hp A hA
  exact ⟨by rw [← Set.inter_iUnion, hu, Set.inter_univ],
    fun i j h => (hd i j h).mono Set.inter_subset_right Set.inter_subset_right, h1, h2⟩
example := popolna_dokaz kov (fun _ : Fin 1 => Set.univ) (fun _ => MeasurableSet.univ) (fun i j h => absurd (Subsingleton.elim i j) h)
  (Set.iUnion_const _) (fun _ => kov_univ) {true} (by simp)

/-- Bayesova formula.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#bayes
besedilo: »Pri istih predpostavkah in $P(A) > 0$ je  $$P(H_k \mid A) = \frac{P(H_k)\,P(A \mid H_k)}{\sum_{i=1}^{n} P(H_i)\,P(A \mid H_i)}.$$« -/
theorem bayes {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ] {n : ℕ}
    (H : Fin n → Set Ω) (hm : ∀ i, MeasurableSet (H i)) (hd : ∀ i j, i ≠ j → Disjoint (H i) (H j))
    (hu : ⋃ i, H i = Set.univ) (hp : ∀ i, 0 < μ.real (H i)) (A : Set Ω) (hA : MeasurableSet A) (_h0 : 0 < μ.real A)
    (k : Fin n) : pog μ (H k) A = μ.real (H k) * pog μ A (H k) / ∑ i, μ.real (H i) * pog μ A (H i) := by
  rw [pog_def μ (H k) A hA, Set.inter_comm, (popolna μ H hm hd hu hp A hA).2 k,
    ← popolna_verjetnost μ H hm hd hu hp A hA]
example := bayes kov (fun _ : Fin 1 => Set.univ) (fun _ => MeasurableSet.univ) (fun i j h => absurd (Subsingleton.elim i j) h)
  (Set.iUnion_const _) (fun _ => kov_univ) {true} (by simp) (by rw [kov_stran]; norm_num) 0

/-- Bayesova formula, sama enačba.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#bayes-formula
besedilo: »$$P(H_k \mid A) = \frac{P(H_k)\,P(A \mid H_k)}{\sum_{i=1}^{n} P(H_i)\,P(A \mid H_i)}.$$« -/
theorem bayes_formula {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ] {n : ℕ}
    (H : Fin n → Set Ω) (hm : ∀ i, MeasurableSet (H i)) (hd : ∀ i j, i ≠ j → Disjoint (H i) (H j))
    (hu : ⋃ i, H i = Set.univ) (hp : ∀ i, 0 < μ.real (H i)) (A : Set Ω) (hA : MeasurableSet A) (h0 : 0 < μ.real A)
    (k : Fin n) : pog μ (H k) A = μ.real (H k) * pog μ A (H k) / ∑ i, μ.real (H i) * pog μ A (H i) :=
  bayes μ H hm hd hu hp A hA h0 k
example := bayes_formula kov (fun _ : Fin 1 => Set.univ) (fun _ => MeasurableSet.univ)
  (fun i j h => absurd (Subsingleton.elim i j) h) (Set.iUnion_const _) (fun _ => kov_univ) {true} (by simp)
  (by rw [kov_stran]; norm_num) 0

/-- Dokaz Bayesove formule.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#bayes-dokaz
besedilo: »Po definiciji $P(H_k \mid A) = P(H_k \cap A)/P(A)$; števec je po pravilu množenja $P(H_k)\,P(A \mid H_k)$, imenovalec po formuli o popolni verjetnosti« -/
theorem bayes_dokaz {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ] {n : ℕ}
    (H : Fin n → Set Ω) (hm : ∀ i, MeasurableSet (H i)) (hd : ∀ i j, i ≠ j → Disjoint (H i) (H j))
    (hu : ⋃ i, H i = Set.univ) (hp : ∀ i, 0 < μ.real (H i)) (A : Set Ω) (hA : MeasurableSet A) (k : Fin n) :
    pog μ (H k) A = μ.real (H k ∩ A) / μ.real A ∧ μ.real (H k ∩ A) = μ.real (H k) * pog μ A (H k) ∧
    μ.real A = ∑ i, μ.real (H i) * pog μ A (H i) :=
  ⟨pog_def μ (H k) A hA, by rw [Set.inter_comm]; exact (popolna μ H hm hd hu hp A hA).2 k,
    popolna_verjetnost μ H hm hd hu hp A hA⟩
example := bayes_dokaz kov (fun _ : Fin 1 => Set.univ) (fun _ => MeasurableSet.univ) (fun i j h => absurd (Subsingleton.elim i j) h)
  (Set.iUnion_const _) (fun _ => kov_univ) {true} (by simp) 0

/-- Kocka (izid i pomeni i + 1 pik): P(A) = 1/6, P(A | B) = 1/3, P(B | A) = 1.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#kocka
besedilo: »$P(A) = 1/6$. Pri pogoju $B$ so možni le izidi $2, 4, 6$, zato $P(A \mid B) = 1/3$. $P(B \mid A) = 1$: če pade šestica, je število gotovo sodo. Pogoj spremeni prostor izidov: pri $P(A \mid B)$ je to $\{2, 4, 6\}$, pri $P(B \mid A)$ le $\{6\}$.« -/
theorem kocka : klas ({5} : Finset (Fin 6)) = 1 / 6 ∧ (univ.filter fun i : Fin 6 => Even (i.val + 1)) = {1, 3, 5} ∧
    klasPog ({5} : Finset (Fin 6)) {1, 3, 5} = 1 / 3 ∧ klasPog ({1, 3, 5} : Finset (Fin 6)) {5} = 1 := by
  refine ⟨by norm_num [klas], by decide, ?_, ?_⟩
  · rw [klasPog, show #(({5} : Finset (Fin 6)) ∩ {1, 3, 5}) = 1 by decide, show #({1, 3, 5} : Finset (Fin 6)) = 3 by decide]
    norm_num
  · rw [klasPog, show #(({1, 3, 5} : Finset (Fin 6)) ∩ {5}) = 1 by decide, card_singleton]
    norm_num

/-! ## Neodvisnost -/

/-- Neodvisnost: Mathlibova definicija je enakovredna produktnemu pravilu.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#neodvisna
besedilo: »Dogodka $A$ in $B$ sta **neodvisna**, če je  $$P(A \cap B) = P(A)\,P(B).$$« -/
theorem neodvisna {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ] (A B : Set Ω)
    (hA : MeasurableSet A) (hB : MeasurableSet B) :
    ProbabilityTheory.IndepSet A B μ ↔ μ.real (A ∩ B) = μ.real A * μ.real B := by
  rw [ProbabilityTheory.indepSet_iff_measure_inter_eq_mul hA hB μ, Measure.real, Measure.real, Measure.real,
    ← ENNReal.toReal_mul, ENNReal.toReal_eq_toReal_iff' (measure_ne_top _ _)
      (ENNReal.mul_ne_top (measure_ne_top _ _) (measure_ne_top _ _))]
example := neodvisna kov {true} Set.univ (by simp) MeasurableSet.univ

/-- Neodvisnost, sama enačba.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#neodvisna-formula
besedilo: »$$P(A \cap B) = P(A)\,P(B).$$« -/
theorem neodvisna_formula {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ] (A B : Set Ω)
    (hA : MeasurableSet A) (hB : MeasurableSet B) (h : ProbabilityTheory.IndepSet A B μ) :
    μ.real (A ∩ B) = μ.real A * μ.real B := (neodvisna μ A B hA hB).mp h
example := neodvisna_formula kov {true} Set.univ (by simp) MeasurableSet.univ
  ((neodvisna kov {true} Set.univ (by simp) MeasurableSet.univ).mpr (by rw [Set.inter_univ, probReal_univ, mul_one]))

/-- Pri P(B) > 0 je neodvisnost enakovredna P(A | B) = P(A).
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#neodvisna-pogojna
besedilo: »Pri $P(B) > 0$ je to enakovredno $P(A \mid B) = P(A)$« -/
theorem neodvisna_pogojna {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ] (A B : Set Ω)
    (hB : MeasurableSet B) (h0 : 0 < μ.real B) : μ.real (A ∩ B) = μ.real A * μ.real B ↔ pog μ A B = μ.real A := by
  rw [pog_def μ A B hB, div_eq_iff h0.ne']
example := neodvisna_pogojna kov {true} {true} (by simp) (by rw [kov_stran]; norm_num)

/-- Nezdružljiva dogodka: pri B se A ne zgodi, verjetnost unije je vsota.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#nezdruzljiva
besedilo: »**Nezdružljiva:** $A \cap B = \emptyset$. Ko vemo, da se je zgodil $B$, se $A$ gotovo ni zgodil. Verjetnost unije je $P(A) + P(B)$.« -/
theorem nezdruzljiva {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ] (A B : Set Ω)
    (hB : MeasurableSet B) (h : A ∩ B = ∅) : (∀ x ∈ B, x ∉ A) ∧ pog μ A B = 0 ∧ μ.real (A ∪ B) = μ.real A + μ.real B :=
  ⟨fun x hx hA => (h ▸ (⟨hA, hx⟩ : x ∈ A ∩ B) : x ∈ (∅ : Set Ω)), by rw [pog_def μ A B hB, h]; simp,
    (aksiomi μ).2.2.1 A B hB h⟩
example := nezdruzljiva kov {true} {false} (by simp) (by simp)

/-- Neodvisna dogodka: verjetnost unije.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#neodvisna-unija
besedilo: »**Neodvisna:** $P(A \cap B) = P(A)\,P(B)$. Ko vemo za $B$, se verjetnost $A$ ne spremeni. Verjetnost unije je $P(A) + P(B) - P(A)P(B)$.« -/
theorem neodvisna_unija {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ] (A B : Set Ω)
    (hB : MeasurableSet B) (h0 : 0 < μ.real B) (h : μ.real (A ∩ B) = μ.real A * μ.real B) :
    pog μ A B = μ.real A ∧ μ.real (A ∪ B) = μ.real A + μ.real B - μ.real A * μ.real B :=
  ⟨(neodvisna_pogojna μ A B hB h0).mp h, by rw [unija μ A B hB, h]⟩
example := neodvisna_unija kov {true} Set.univ MeasurableSet.univ kov_univ
  (by rw [Set.inter_univ, probReal_univ, mul_one])

/-- Nezdružljiva dogodka s pozitivnima verjetnostma nista neodvisna.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#nista-neodvisna
besedilo: »Nezdružljiva dogodka s pozitivnima verjetnostma nista nikoli neodvisna: $P(A \cap B) = 0$, a $P(A)P(B) > 0$.« -/
theorem nista_neodvisna {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) (A B : Set Ω) (h : A ∩ B = ∅)
    (hA : 0 < μ.real A) (hB : 0 < μ.real B) : μ.real (A ∩ B) ≠ μ.real A * μ.real B ∧ μ.real (A ∩ B) = 0 ∧
    0 < μ.real A * μ.real B := by
  have h0 : μ.real (A ∩ B) = 0 := by rw [h]; simp
  exact ⟨by rw [h0]; exact (mul_pos hA hB).ne, h0, mul_pos hA hB⟩
example := nista_neodvisna kov {true} {false} (by simp) (by rw [kov_stran]; norm_num) (by rw [kov_stran]; norm_num)

/-- Detektorja (false pomeni odpoved): neodvisno 0,0025; s skupnim vodom, ki odpove z 0,01, približno 0,0125.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#detektorja
besedilo: »$P(\text{noben}) = 0{,}05 \cdot 0{,}05 = 0{,}0025$. S skupnim vodom pa oba odpovesta že, ko odpove vod: verjetnost je vsaj $0{,}01$ (natančneje $0{,}01 + 0{,}99 \cdot 0{,}0025 \approx 0{,}0125$« -/
theorem detektorja : (0.05 * 0.05 : ℚ) = 0.0025 ∧
    Pk (fun x : Bool × Bool => (if x.1 then 0.95 else 0.05) * if x.2 then 0.95 else 0.05) {(false, false)} = 0.0025 ∧
    Pk (model (fun v : Bool => if v then 0.99 else 0.01) fun v => if v then 0.0025 else 1) (dogodekE Bool) =
      0.01 + 0.99 * 0.0025 ∧ |(0.01 + 0.99 * 0.0025 : ℚ) - 0.0125| < 0.00005 ∧ (0.01 : ℚ) ≤ 0.01 + 0.99 * 0.0025 := by
  rw [model_E, abs_lt]
  norm_num [Pk]

/-! ## Primer 1 -/

/-- Pomožno: zaporedij z G (= 2) natanko na mestih iz s je 3^(6 - #s).
pomozno -/
theorem st_mesta (s : Finset (Fin 6)) :
    #(univ.filter fun f : Fin 6 → Fin 4 => (univ.filter fun i => f i = 2) = s) = 3 ^ (6 - #s) := by
  have e : (univ.filter fun f : Fin 6 → Fin 4 => (univ.filter fun i => f i = 2) = s) =
      Fintype.piFinset fun i => if i ∈ s then {2} else {2}ᶜ := by
    ext f
    simp only [mem_filter, Finset.mem_univ, true_and, Fintype.mem_piFinset, Finset.ext_iff]
    refine forall_congr' fun i => ?_
    by_cases hi : i ∈ s <;> simp [hi]
  rw [e, Fintype.card_piFinset]
  have e2 : ∀ i, #(if i ∈ s then ({2} : Finset (Fin 4)) else {2}ᶜ) = if i ∈ s then 1 else 3 := by
    intro i; split_ifs <;> rfl
  simp_rw [e2]
  rw [Finset.prod_ite, prod_const_one, one_mul, prod_const, filter_not, filter_mem_eq_inter, univ_inter,
    card_sdiff_of_subset (subset_univ s), card_univ, Fintype.card_fin]

/-- Pomožno: zaporedij z natanko dvema G je 15 · 81.
pomozno -/
theorem dva_G : #(univ.filter fun f : Fin 6 → Fin 4 => #(univ.filter fun i => f i = 2) = 2) = 15 * 81 := by
  rw [Finset.card_eq_sum_card_fiberwise (f := fun f : Fin 6 → Fin 4 => univ.filter fun i => f i = 2)
    (t := powersetCard 2 univ)]
  · rw [Finset.sum_congr rfl (g := fun _ => 81), sum_const, smul_eq_mul, card_powersetCard]
    · rfl
    intro s hs
    have h3 := (mem_powersetCard.mp hs).2
    have h4 := st_mesta s
    rw [h3] at h4
    rw [show (81 : ℕ) = 3 ^ (6 - 2) from rfl, ← h4]
    refine congrArg Finset.card ?_
    ext f
    simp only [mem_filter, Finset.mem_univ, true_and, and_iff_right_iff_imp]
    rintro rfl
    exact h3
  · intro f hf
    simp only [coe_filter, Finset.mem_univ, true_and, Set.mem_ofPred_eq] at hf
    exact mem_coe.mpr (mem_powersetCard.mpr ⟨subset_univ _, hf⟩)

/-- Primer 1, formule: vseh zaporedij n^k, izbira mest za G in ostala mesta.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#primer1-formula
besedilo: »$|\Omega| = n^k$; $P(A) = \dfrac{|A|}{|\Omega|}$; izbira mest za G: $\dbinom{6}{2}$, ostala mesta $3^4$« -/
theorem primer1_formula : (∀ n k : ℕ, Fintype.card (Fin k → Fin n) = n ^ k) ∧
    (∀ {Ω : Type} [Fintype Ω] (A : Finset Ω), klas A = #A / Fintype.card Ω) ∧
    #(powersetCard 2 (univ : Finset (Fin 6))) = Nat.choose 6 2 ∧
    ∀ s ∈ powersetCard 2 (univ : Finset (Fin 6)),
      #(univ.filter fun f : Fin 6 → Fin 4 => (univ.filter fun i => f i = 2) = s) = 3 ^ 4 :=
  ⟨fun n k => by simp, fun _ => rfl, by simp, fun s hs => by rw [st_mesta, (mem_powersetCard.mp hs).2]⟩
example := primer1_formula.2.2.2 {0, 1} (by decide)

/-- Primer 1 (a).
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#primer1-a
besedilo: »(a) Vrstni red šteje, ponavljanje je dovoljeno: $|\Omega| = 4^6 = 4096$.« -/
theorem primer1_a : Fintype.card (Fin 6 → Fin 4) = 4 ^ 6 ∧ 4 ^ 6 = 4096 := by simp

/-- Primer 1 (b): GAATTC (A = 0, C = 1, G = 2, T = 3).
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#primer1-b
besedilo: »Ugoden je en sam izid: $P = 1/4096 \approx 2{,}44 \cdot 10^{-4}$« -/
theorem primer1_b : klas ({![2, 0, 0, 3, 3, 1]} : Finset (Fin 6 → Fin 4)) = 1 / 4096 ∧
    |(1 / 4096 : ℚ) - 2.44 * 10 ^ (-4 : ℤ)| < 0.005 * 10 ^ (-4 : ℤ) := by
  refine ⟨by rw [klas, card_singleton, primer1_a.1]; norm_num, ?_⟩
  rw [abs_lt]; norm_num

/-- Primer 1 (c): izbira mest in ostala mesta.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#primer1-c-stetje
besedilo: »(c) Najprej izberemo, kateri dve mesti sta G: $\binom{6}{2} = 15$ načinov. Na preostalih štirih mestih je lahko le A, C ali T: $3^4 = 81$ možnosti.« -/
theorem primer1_c_stetje : #(powersetCard 2 (univ : Finset (Fin 6))) = Nat.choose 6 2 ∧ Nat.choose 6 2 = 15 ∧
    Fintype.card (Fin 4 → Fin 3) = 3 ^ 4 ∧ 3 ^ 4 = 81 := ⟨by simp, rfl, by simp, rfl⟩

/-- Primer 1 (c): verjetnost natanko dveh G.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#primer1-c
besedilo: »Ugodnih je $15 \cdot 81 = 1215$, zato $P = 1215/4096 \approx 0{,}297$.« -/
theorem primer1_c : #(univ.filter fun f : Fin 6 → Fin 4 => #(univ.filter fun i => f i = 2) = 2) = 15 * 81 ∧
    15 * 81 = 1215 ∧ klas (univ.filter fun f : Fin 6 → Fin 4 => #(univ.filter fun i => f i = 2) = 2) = 1215 / 4096 ∧
    |(1215 / 4096 : ℚ) - 0.297| < 0.0005 := by
  refine ⟨dva_G, rfl, by rw [klas, dva_G, primer1_a.1]; norm_num, ?_⟩
  rw [abs_lt]; norm_num

/-- Primer 1, odgovor.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#primer1-odgovor
besedilo: »Odgovor: zaporedij je $4096$; verjetnost za GAATTC je $1/4096$; natanko dva G ima približno $29{,}7\,\%$ zaporedij.« -/
theorem primer1_odgovor : Fintype.card (Fin 6 → Fin 4) = 4096 ∧
    klas ({![2, 0, 0, 3, 3, 1]} : Finset (Fin 6 → Fin 4)) = 1 / 4096 ∧
    |klas (univ.filter fun f : Fin 6 → Fin 4 => #(univ.filter fun i => f i = 2) = 2) - 0.297| < 0.0005 :=
  ⟨by simp, primer1_b.1, by rw [primer1_c.2.2.1]; exact primer1_c.2.2.2⟩

/-! ## Primer 2 -/

/-- Pomožno: podmnožic z n elementi, od tega natanko j iz K, je (#K nad j) · (N - #K nad n - j).
pomozno -/
theorem hipergeo {α : Type*} [Fintype α] [DecidableEq α] (K : Finset α) (n j : ℕ) (hj : j ≤ n) :
    #((powersetCard n (univ : Finset α)).filter fun s => #(s ∩ K) = j) =
      (#K).choose j * (Fintype.card α - #K).choose (n - j) := by
  rw [← card_compl, ← card_powersetCard, ← card_powersetCard, ← card_product]
  refine Finset.card_bij' (fun s _ => (s ∩ K, s \ K)) (fun p _ => p.1 ∪ p.2) ?_ ?_ ?_ ?_
  · intro s hs
    simp only [mem_filter, mem_powersetCard] at hs
    have := card_sdiff_add_card_inter s K
    simp only [mem_product, mem_powersetCard]
    refine ⟨⟨inter_subset_right, hs.2⟩, fun x hx => ?_, by omega⟩
    simp only [mem_sdiff] at hx
    simpa using hx.2
  · rintro ⟨a, b⟩ hp
    simp only [mem_product, mem_powersetCard] at hp
    obtain ⟨⟨ha, ha'⟩, hb, hb'⟩ := hp
    have hd : Disjoint a b := disjoint_left.mpr fun x h1 h2 => (mem_compl.mp (hb h2)) (ha h1)
    have he : (a ∪ b) ∩ K = a := by
      ext x
      simp only [mem_inter, mem_union]
      constructor
      · rintro ⟨h | h, hk⟩
        · exact h
        · exact absurd hk (mem_compl.mp (hb h))
      · exact fun h => ⟨.inl h, ha h⟩
    simp only [mem_filter, mem_powersetCard]
    exact ⟨⟨subset_univ _, by rw [card_union_of_disjoint hd]; omega⟩, by rw [he, ha']⟩
  · intro s _
    ext x
    simp only [mem_union, mem_inter, mem_sdiff]
    tauto
  · rintro ⟨a, b⟩ hp
    simp only [mem_product, mem_powersetCard] at hp
    obtain ⟨⟨ha, -⟩, hb, -⟩ := hp
    refine Prod.ext ?_ ?_ <;> ext x <;> simp only [mem_inter, mem_union, mem_sdiff] <;>
      have h1 := @ha x <;> have h2 := @hb x <;> rw [mem_compl] at h2 <;> tauto

/-- Kontaminirane epruvete v primeru 2. -/
def kont4 : Finset (Fin 20) := {0, 1, 2, 3}

/-- Delež izborov n epruvet, med katerimi je natanko j kontaminiranih iz K. -/
def delez {N : ℕ} (K : Finset (Fin N)) (n j : ℕ) : ℚ :=
  #((powersetCard n (univ : Finset (Fin N))).filter fun s => #(s ∩ K) = j) / #(powersetCard n (univ : Finset (Fin N)))

/-- Primer 2, formula: natanko j kontaminiranih; vsaj ena je nasprotni dogodek.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#primer2-formula
besedilo: »$P(\text{natanko } j) = \dfrac{\binom{K}{j}\binom{N-K}{n-j}}{\binom{N}{n}}$; $P(\geq 1) = 1 - P(0)$« -/
theorem primer2_formula (N n j : ℕ) (K : Finset (Fin N)) (hj : j ≤ n) (hn : n ≤ N) :
    delez K n j = ((#K).choose j * (N - #K).choose (n - j) : ℕ) / (N.choose n : ℕ) ∧
    (#((powersetCard n (univ : Finset (Fin N))).filter fun s => 1 ≤ #(s ∩ K)) : ℚ) /
      #(powersetCard n (univ : Finset (Fin N))) = 1 - delez K n 0 := by
  have h0 : (#(powersetCard n (univ : Finset (Fin N))) : ℚ) ≠ 0 := by
    rw [card_powersetCard, card_univ, Fintype.card_fin]; exact_mod_cast (Nat.choose_pos hn).ne'
  constructor
  · rw [delez, hipergeo K n j hj, card_powersetCard, card_univ, Fintype.card_fin]
  · rw [delez, eq_sub_iff_add_eq, ← add_div, div_eq_one_iff_eq h0]
    have h := card_filter_add_card_filter_not (s := powersetCard n (univ : Finset (Fin N))) (fun s => #(s ∩ K) = 0)
    have e : (powersetCard n (univ : Finset (Fin N))).filter (fun s => ¬ #(s ∩ K) = 0) =
        (powersetCard n (univ : Finset (Fin N))).filter fun s => 1 ≤ #(s ∩ K) :=
      filter_congr fun s _ => by omega
    rw [e] at h
    rw [add_comm]
    exact_mod_cast h
example := primer2_formula 20 5 1 kont4 (by norm_num) (by norm_num)

/-- Primer 2, korak 1.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#primer2-vse
besedilo: »Vseh izbir: vrstni red ne šteje, brez ponavljanja, $\binom{20}{5} = 15\,504$.« -/
theorem primer2_vse : #(powersetCard 5 (univ : Finset (Fin 20))) = Nat.choose 20 5 ∧ Nat.choose 20 5 = 15504 :=
  ⟨by simp, by decide +kernel⟩

/-- Primer 2, korak 2: nobena kontaminirana.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#primer2-nobena
besedilo: »Nobena kontaminirana: vseh $5$ iz $16$ čistih, $\binom{16}{5} = 4368$; $P(0) = 4368/15\,504 \approx 0{,}282$.« -/
theorem primer2_nobena : #((powersetCard 5 (univ : Finset (Fin 20))).filter fun s => #(s ∩ kont4) = 0) = Nat.choose 16 5 ∧
    Nat.choose 16 5 = 4368 ∧ delez kont4 5 0 = 4368 / 15504 ∧ |(4368 / 15504 : ℚ) - 0.282| < 0.0005 := by
  have h : #((powersetCard 5 (univ : Finset (Fin 20))).filter fun s => #(s ∩ kont4) = 0) = Nat.choose 16 5 := by
    rw [hipergeo kont4 5 0 (by norm_num)]; decide +kernel
  have h2 : Nat.choose 16 5 = 4368 := by decide +kernel
  refine ⟨h, h2, by rw [delez, h, h2, primer2_vse.1, primer2_vse.2]; norm_num, ?_⟩
  rw [abs_lt]; norm_num

/-- Primer 2, korak 3: vsaj ena.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#primer2-vsaj-ena
besedilo: »Vsaj ena: nasprotni dogodek, $P(\geq 1) = 1 - 0{,}282 = 0{,}718$« -/
theorem primer2_vsaj_ena : (#((powersetCard 5 (univ : Finset (Fin 20))).filter fun s => 1 ≤ #(s ∩ kont4)) : ℚ) /
      #(powersetCard 5 (univ : Finset (Fin 20))) = 1 - delez kont4 5 0 ∧ (1 - 0.282 : ℚ) = 0.718 ∧
    |(1 - delez kont4 5 0) - 0.718| < 0.0005 := by
  refine ⟨(primer2_formula 20 5 0 kont4 (by norm_num) (by norm_num)).2, by norm_num, ?_⟩
  rw [primer2_nobena.2.2.1, abs_lt]; norm_num

/-- Primer 2, korak 4: natanko ena.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#primer2-ena
besedilo: »Natanko ena: eno izmed $4$ kontaminiranih in štiri izmed $16$ čistih, $4 \cdot 1820 = 7280$ izbir; $P(1) = 7280/15\,504 \approx 0{,}470$.« -/
theorem primer2_ena : #((powersetCard 5 (univ : Finset (Fin 20))).filter fun s => #(s ∩ kont4) = 1) = 4 * 1820 ∧
    4 * 1820 = 7280 ∧ delez kont4 5 1 = 7280 / 15504 ∧ |(7280 / 15504 : ℚ) - 0.470| < 0.0005 := by
  have h : #((powersetCard 5 (univ : Finset (Fin 20))).filter fun s => #(s ∩ kont4) = 1) = 4 * 1820 := by
    rw [hipergeo kont4 5 1 (by norm_num)]; decide +kernel
  refine ⟨h, rfl, by rw [delez, h, primer2_vse.1, primer2_vse.2]; norm_num, ?_⟩
  rw [abs_lt]; norm_num

/-- Primer 2, odgovor (28 %, 72 %, 47 %).
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#primer2-odgovor
besedilo: »Odgovor: z verjetnostjo okoli $28\,\%$ kontrola kontaminacije sploh ne odkrije, vsaj eno kontaminirano epruveto najde z verjetnostjo okoli $72\,\%$, natanko eno z okoli $47\,\%$.« -/
theorem primer2_odgovor : |delez kont4 5 0 - 0.28| < 0.005 ∧ |(1 - delez kont4 5 0) - 0.72| < 0.005 ∧
    |delez kont4 5 1 - 0.47| < 0.005 := by
  rw [primer2_nobena.2.2.1, primer2_ena.2.2.1, abs_lt, abs_lt, abs_lt]; norm_num

/-! ## Primer 3 -/

/-- Verjetnost dveh pozitivnih testov pri danem stanju (pogojna neodvisnost). -/
def dvaTesta : Bool → ℚ := fun d => test d ^ 2

/-- Primer 3, formula: popolna verjetnost in Bayes za D in njegov komplement.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#primer3-formula
besedilo: »$P(+) = P(D)P(+ \mid D) + P(D^c)P(+ \mid D^c)$; $P(D \mid +) = \dfrac{P(D)P(+ \mid D)}{P(+)}$« -/
theorem primer3_formula {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ] (D T : Set Ω)
    (hD : MeasurableSet D) (hT : MeasurableSet T) (h1 : 0 < μ.real D) (h2 : 0 < μ.real Dᶜ) :
    μ.real T = μ.real D * pog μ T D + μ.real Dᶜ * pog μ T Dᶜ ∧ pog μ D T = μ.real D * pog μ T D / μ.real T := by
  have e1 : μ.real D * pog μ T D = μ.real (T ∩ D) := by rw [pog_def μ T D hD, mul_div_cancel₀ _ h1.ne']
  have e2 : μ.real Dᶜ * pog μ T Dᶜ = μ.real (T ∩ Dᶜ) := by rw [pog_def μ T _ hD.compl, mul_div_cancel₀ _ h2.ne']
  rw [e1, e2]
  refine ⟨?_, by rw [pog_def μ D T hT, Set.inter_comm]⟩
  rw [← Set.sdiff_eq]
  exact (measureReal_inter_add_sdiff hD).symm
example := primer3_formula kov {true} {false} (by simp) (by simp) (by rw [kov_stran]; norm_num)
  (by rw [show ({true} : Set Bool)ᶜ = {false} by ext b; cases b <;> simp, kov_stran]; norm_num)

/-- Primer 3, korak 1.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#primer3-stanji
besedilo: »Popoln sistem sta $D$ (bolan) in $D^c$ (zdrav), $P(D^c) = 0{,}999$.« -/
theorem primer3_stanji : (∀ d : Bool, d = true ∨ d = false) ∧ Pk (model stanje test) (hip true) = 0.001 ∧
    Pk (model stanje test) (hip false) = 0.999 ∧ (1 - 0.001 : ℚ) = 0.999 := by
  rw [model_hip, model_hip]; norm_num [stanje]

/-- Primer 3 (a).
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#primer3-a
besedilo: »(a) $P(+) = 0{,}001 \cdot 0{,}99 + 0{,}999 \cdot 0{,}05 = 0{,}00099 + 0{,}04995 = 0{,}05094$.« -/
theorem primer3_a : Pk (model stanje test) (dogodekE Bool) = 0.001 * 0.99 + 0.999 * 0.05 ∧
    (0.001 * 0.99 + 0.999 * 0.05 : ℚ) = 0.00099 + 0.04995 ∧ (0.00099 + 0.04995 : ℚ) = 0.05094 := by
  rw [model_E]; norm_num [stanje, test]

/-- Primer 3 (b).
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#primer3-b
besedilo: »(b) Bayes: $P(D \mid +) = 0{,}00099/0{,}05094 \approx 0{,}0194$, okoli $1{,}9\,\%$.« -/
theorem primer3_b : Pp (model stanje test) (hip true) (dogodekE Bool) = 0.00099 / 0.05094 ∧
    |(0.00099 / 0.05094 : ℚ) - 0.0194| < 0.00005 ∧ |(0.00099 / 0.05094 : ℚ) - 0.019| < 0.0005 := by
  rw [model_bayes, abs_lt, abs_lt]; norm_num [stanje, test]

/-- Primer 3, korak 4: lažno pozitivnih je približno 50-krat več.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#primer3-razmerje
besedilo: »lažno pozitivnih ($0{,}04995$) je okoli $50$-krat več kot resnično pozitivnih ($0{,}00099$)« -/
theorem primer3_razmerje : (0.999 * 0.05 : ℚ) = 0.04995 ∧ (0.001 * 0.99 : ℚ) = 0.00099 ∧
    |(0.04995 / 0.00099 : ℚ) - 50| < 0.5 := by
  rw [abs_lt]; norm_num

/-- Primer 3, korak 5.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#primer3-dva
besedilo: »(c) Pri danem stanju sta testa neodvisna: $P(++ \mid D) = 0{,}99^2 = 0{,}9801$, $P(++ \mid D^c) = 0{,}05^2 = 0{,}0025$.« -/
theorem primer3_dva : Pp (model stanje dvaTesta) (dogodekE Bool) (hip true) = 0.99 ^ 2 ∧ (0.99 ^ 2 : ℚ) = 0.9801 ∧
    Pp (model stanje dvaTesta) (dogodekE Bool) (hip false) = 0.05 ^ 2 ∧ (0.05 ^ 2 : ℚ) = 0.0025 := by
  rw [model_pogojna _ _ _ (by norm_num [stanje]), model_pogojna _ _ _ (by norm_num [stanje])]
  norm_num [dvaTesta, test]

/-- Primer 3 (c).
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#primer3-c
besedilo: »$P(D \mid ++) = \dfrac{0{,}001 \cdot 0{,}9801}{0{,}001 \cdot 0{,}9801 + 0{,}999 \cdot 0{,}0025} \approx \dfrac{0{,}000980}{0{,}000980 + 0{,}002498} \approx 0{,}282$.« -/
theorem primer3_c : Pp (model stanje dvaTesta) (hip true) (dogodekE Bool) =
      0.001 * 0.9801 / (0.001 * 0.9801 + 0.999 * 0.0025) ∧ |(0.001 * 0.9801 : ℚ) - 0.000980| < 0.0000005 ∧
    |(0.999 * 0.0025 : ℚ) - 0.002498| ≤ 0.0000005 ∧ |(0.000980 / (0.000980 + 0.002498) : ℚ) - 0.282| < 0.0005 ∧
    |(0.001 * 0.9801 / (0.001 * 0.9801 + 0.999 * 0.0025) : ℚ) - 0.282| < 0.0005 := by
  rw [model_bayes, abs_lt, abs_le, abs_lt, abs_lt]; norm_num [stanje, test, dvaTesta]

/-- Primer 3, korak 7: zaporedna uporaba Bayesove formule da isto.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#primer3-zaporedno
besedilo: »Enak rezultat dobimo, če aposteriorno verjetnost po prvem testu ($0{,}0194$) vzamemo za apriorno pri drugem« -/
theorem primer3_zaporedno (a p q : ℚ) (hs : a * p + (1 - a) * q ≠ 0) :
    (a * p / (a * p + (1 - a) * q)) * p /
      ((a * p / (a * p + (1 - a) * q)) * p + (1 - a * p / (a * p + (1 - a) * q)) * q) =
    a * p ^ 2 / (a * p ^ 2 + (1 - a) * q ^ 2) := by
  have h1 : (a * p / (a * p + (1 - a) * q)) * p = a * p ^ 2 / (a * p + (1 - a) * q) := by ring
  have h2 : (1 - a * p / (a * p + (1 - a) * q)) * q = (1 - a) * q ^ 2 / (a * p + (1 - a) * q) := by
    rw [one_sub_div hs]; ring
  rw [h1, h2, ← add_div, div_div_div_cancel_right₀ hs]
example := primer3_zaporedno 0.001 0.99 0.05 (by norm_num)

/-- Primer 3 (d).
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#primer3-d
besedilo: »(d) Pozitivnih: $0{,}05094 \cdot 100\,000 \approx 5094$, od tega le $99$ bolnih.« -/
theorem primer3_d : (0.05094 * 100000 : ℚ) = 5094 ∧ (0.001 * 0.99 * 100000 : ℚ) = 99 := by norm_num

/-! ## Primer 4 -/

/-- Primer 4, formula: pogojna verjetnost.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#primer4-formula
besedilo: »$P(E \mid B) = \dfrac{P(E \cap B)}{P(B)}$« -/
theorem primer4_formula {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ] (E B : Set Ω)
    (hB : MeasurableSet B) : pog μ E B = μ.real (E ∩ B) / μ.real B := pog_def μ E B hB
example := primer4_formula kov {true} {true} (by simp)

/-- Dominanten fenotip (true je alel A). -/
def dominanten : Finset (Bool × Bool) := {(true, true), (true, false), (false, true)}

/-- Heterozigot. -/
def heterozigot : Finset (Bool × Bool) := {(true, false), (false, true)}

/-- Primer 4, korak 1: štirje izidi po 1/4.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#primer4-izidi
besedilo: »Prostor izidov (alel od matere, alel od očeta): $\{AA, Aa, aA, aa\}$, vsi z verjetnostjo $1/4$.« -/
theorem primer4_izidi : (univ : Finset (Bool × Bool)) = {(true, true), (true, false), (false, true), (false, false)} ∧
    ∀ x : Bool × Bool, klas {x} = 1 / 4 := ⟨by decide, fun x => by norm_num [klas]⟩

/-- Primer 4, korak 2.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#primer4-dominanten
besedilo: »Dominanten fenotip: $B = \{AA, Aa, aA\}$, $P(B) = 3/4$.« -/
theorem primer4_dominanten : (univ.filter fun x : Bool × Bool => x.1 = true ∨ x.2 = true) = dominanten ∧
    klas dominanten = 3 / 4 := by
  refine ⟨by decide, ?_⟩
  rw [klas, show #dominanten = 3 by decide]; norm_num

/-- Primer 4, odgovor: 2/3; brez pogoja 1/2.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#primer4-odgovor
besedilo: »Heterozigot je $E = \{Aa, aA\}$, kar je v celoti v $B$; $P(E \cap B) = 2/4$. Torej $P = (2/4)/(3/4) = 2/3$. Brez podatka o fenotipu bi bila $1/2$« -/
theorem primer4_odgovor : (univ.filter fun x : Bool × Bool => x.1 ≠ x.2) = heterozigot ∧ heterozigot ⊆ dominanten ∧
    klas (heterozigot ∩ dominanten) = 2 / 4 ∧ (2 / 4 : ℚ) / (3 / 4) = 2 / 3 ∧
    klas (heterozigot ∩ dominanten) / klas dominanten = 2 / 3 ∧ klas heterozigot = 1 / 2 := by
  have h1 : klas (heterozigot ∩ dominanten) = 2 / 4 := by
    rw [klas, show #(heterozigot ∩ dominanten) = 2 by decide]; norm_num
  refine ⟨by decide, by decide, h1, by norm_num, by rw [h1, primer4_dominanten.2]; norm_num, ?_⟩
  rw [klas, show #heterozigot = 2 by decide]; norm_num

/-! ## Pogoste napake in povzetek -/

/-- Klasična verjetnost: pri enako verjetnih izidih velja vsota natanko pri prazni množici skupnih izidov; splošno odštejemo presek.
pomozno -/
theorem klas_unija {Ω : Type*} [Fintype Ω] [Nonempty Ω] [DecidableEq Ω] (A B : Finset Ω) :
    (klas (A ∪ B) = klas A + klas B ↔ A ∩ B = ∅) ∧ klas (A ∪ B) = klas A + klas B - klas (A ∩ B) := by
  have h0 : (Fintype.card Ω : ℚ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  have h : (#(A ∪ B) : ℚ) + #(A ∩ B) = #A + #B := by exact_mod_cast card_union_add_card_inter A B
  have h2 : klas (A ∪ B) = klas A + klas B - klas (A ∩ B) := by
    simp only [klas]; rw [← add_div, ← h, ← sub_div, add_sub_cancel_right]
  refine ⟨?_, h2⟩
  rw [h2, sub_eq_self, klas, div_eq_zero_iff, or_iff_left h0, Nat.cast_eq_zero, card_eq_zero]

/-- Napaka: za vsako verjetnost velja vsota natanko tedaj, ko je P(A ∩ B) = 0; A ∩ B = ∅ zadošča, a ni nujen (zgled s presekom verjetnosti 0); sicer odštejemo presek, sama vsota pa je lahko nad 1.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#napaka-vsota
besedilo: »$P(A \cup B) = P(A) + P(B)$ velja le, če je $P(A \cap B) = 0$, na primer pri $A \cap B = \emptyset$; sicer odštej $P(A \cap B)$, drugače lahko dobiš verjetnost nad $1$.« -/
theorem napaka_vsota {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ] (A B : Set Ω)
    (hB : MeasurableSet B) : (μ.real (A ∪ B) = μ.real A + μ.real B ↔ μ.real (A ∩ B) = 0) ∧
    (A ∩ B = ∅ → μ.real (A ∩ B) = 0) ∧ μ.real (A ∪ B) = μ.real A + μ.real B - μ.real (A ∩ B) ∧
    (∃ (ν : Measure Bool) (_ : IsProbabilityMeasure ν) (C D : Set Bool), (C ∩ D).Nonempty ∧
      ν.real (C ∪ D) = ν.real C + ν.real D) ∧
    ∃ (ν : Measure Bool) (_ : IsProbabilityMeasure ν) (C D : Set Bool), 1 < ν.real C + ν.real D := by
  have h := unija μ A B hB
  refine ⟨by rw [h, sub_eq_self], fun e => by rw [e, measureReal_empty], h,
    ⟨Measure.dirac true, inferInstance, {false}, {false}, by simp, by simp [measureReal_def]⟩,
    ⟨kov, inferInstance, Set.univ, {true}, by rw [probReal_univ, kov_stran]; norm_num⟩⟩
example := (napaka_vsota kov {true} {false} (by simp)).2.1 (by simp)

/-- Povzetek: klasična verjetnost, nasprotni dogodek in unija.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#povzetek-klasicna
besedilo: »Klasična verjetnost: $P(A) = |A|/|\Omega|$ pri enako verjetnih izidih; $P(A^c) = 1 - P(A)$, $P(A \cup B) = P(A) + P(B) - P(A \cap B)$.« -/
theorem povzetek_klasicna {Ω : Type*} [Fintype Ω] [Nonempty Ω] [DecidableEq Ω] (A B : Finset Ω) :
    klas A = #A / Fintype.card Ω ∧ klas Aᶜ = 1 - klas A ∧ klas (A ∪ B) = klas A + klas B - klas (A ∩ B) := by
  refine ⟨rfl, ?_, (klas_unija A B).2⟩
  have h := (klasicna_aksiomi (Ω := Ω)).2.2 A Aᶜ (inter_compl A)
  rw [union_compl, (klasicna_aksiomi (Ω := Ω)).2.1] at h
  linarith
example := povzetek_klasicna ({0, 1} : Finset (Fin 6)) {1, 2}

/-- Povzetek: štetje.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#povzetek-stetje
besedilo: »urejeno brez ponavljanja $n!/(n-k)!$, s ponavljanjem $n^k$; neurejeno $\binom{n}{k}$; permutacije $n!$.« -/
theorem povzetek_stetje (n k : ℕ) (hk : k ≤ n) : (Fintype.card (Fin k ↪ Fin n) : ℚ) = (n ! : ℚ) / ((n - k)! : ℚ) ∧
    Fintype.card (Fin k → Fin n) = n ^ k ∧ #(powersetCard k (univ : Finset (Fin n))) = n.choose k ∧
    Fintype.card (Equiv.Perm (Fin n)) = n ! := by
  refine ⟨?_, by simp, by simp, by rw [Fintype.card_perm, Fintype.card_fin]⟩
  rw [Fintype.card_embedding_eq, Fintype.card_fin, Fintype.card_fin, eq_div_iff (by positivity)]
  exact_mod_cast (by rw [mul_comm]; exact Nat.factorial_mul_descFactorial hk)
example := povzetek_stetje 7 5 (by norm_num)

/-- Povzetek: pogojna verjetnost.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#povzetek-pogojna
besedilo: »Pogojna verjetnost $P(A \mid B) = P(A \cap B)/P(B)$« -/
theorem povzetek_pogojna {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ] (A B : Set Ω)
    (hB : MeasurableSet B) : pog μ A B = μ.real (A ∩ B) / μ.real B := pog_def μ A B hB
example := povzetek_pogojna kov {true} {true} (by simp)

/-- Povzetek: popolna verjetnost in Bayes.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#povzetek-bayes
besedilo: »Popolna verjetnost $P(A) = \sum P(H_i)P(A \mid H_i)$; Bayes $P(H_k \mid A) = P(H_k)P(A \mid H_k)/P(A)$.« -/
theorem povzetek_bayes {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ] {n : ℕ}
    (H : Fin n → Set Ω) (hm : ∀ i, MeasurableSet (H i)) (hd : ∀ i j, i ≠ j → Disjoint (H i) (H j))
    (hu : ⋃ i, H i = Set.univ) (hp : ∀ i, 0 < μ.real (H i)) (A : Set Ω) (hA : MeasurableSet A) (k : Fin n) :
    μ.real A = ∑ i, μ.real (H i) * pog μ A (H i) ∧ pog μ (H k) A = μ.real (H k) * pog μ A (H k) / μ.real A := by
  obtain ⟨h1, h2, h3⟩ := bayes_dokaz μ H hm hd hu hp A hA k
  exact ⟨h3, by rw [h1, h2]⟩
example := povzetek_bayes kov (fun _ : Fin 1 => Set.univ) (fun _ => MeasurableSet.univ)
  (fun i j h => absurd (Subsingleton.elim i j) h) (Set.iUnion_const _) (fun _ => kov_univ) {true} (by simp) 0

/-- Povzetek: neodvisnost ni isto kot nezdružljivost.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#povzetek-neodvisnost
besedilo: »Neodvisnost: $P(A \cap B) = P(A)P(B)$; ni isto kot nezdružljivost.« -/
theorem povzetek_neodvisnost {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ] (A B : Set Ω)
    (hA : MeasurableSet A) (hB : MeasurableSet B) :
    (ProbabilityTheory.IndepSet A B μ ↔ μ.real (A ∩ B) = μ.real A * μ.real B) ∧
    (A ∩ B = ∅ → 0 < μ.real A → 0 < μ.real B → ¬ ProbabilityTheory.IndepSet A B μ) :=
  ⟨neodvisna μ A B hA hB, fun h h1 h2 hi => (nista_neodvisna μ A B h h1 h2).1 ((neodvisna μ A B hA hB).mp hi)⟩
example := (povzetek_neodvisnost kov {true} {false} (by simp) (by simp)).2 (by simp) (by rw [kov_stran]; norm_num)
  (by rw [kov_stran]; norm_num)

/-! ## Naloga 1 -/

/-- Verjetnosti šarž: dobra (true) 0,9, slaba 0,1. -/
def sarza : Bool → ℚ := fun d => if d then 0.9 else 0.1

/-- Ena kontaminirana epruveta (dobra šarža). -/
def kont1 : Finset (Fin 20) := {0}

/-- Pet kontaminiranih epruvet (slaba šarža). -/
def kont5 : Finset (Fin 20) := {0, 1, 2, 3, 4}

/-- Verjetnost dogodka E pri dani šarži. -/
def pregled : Bool → ℚ
  | true => delez kont1 4 1
  | false => delez kont5 4 1

/-- Naloga 1, korak 1.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#naloga1-hipotezi
besedilo: »Hipotezi: $H_1$ (dobra, $P(H_1) = 0{,}9$) in $H_2$ (slaba, $P(H_2) = 0{,}1$); dogodek $E$: »med $4$ izbranimi je natanko $1$ kontaminirana«. Vseh izbir je $\binom{20}{4} = 4845$.« -/
theorem naloga1_hipotezi : Pk (model sarza pregled) (hip true) = 0.9 ∧ Pk (model sarza pregled) (hip false) = 0.1 ∧
    #(powersetCard 4 (univ : Finset (Fin 20))) = Nat.choose 20 4 ∧ Nat.choose 20 4 = 4845 :=
  ⟨by rw [model_hip]; rfl, by rw [model_hip]; rfl, by simp, by decide +kernel⟩

/-- Naloga 1 (a), dobra šarža.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#naloga1-dobra
besedilo: »(a) Dobra šarža: kontaminirano izberemo na $\binom{1}{1} = 1$ način, preostale tri izmed $19$ čistih na $\binom{19}{3} = 969$ načinov; $P(E \mid H_1) = 969/4845 = 0{,}2$.« -/
theorem naloga1_dobra : Nat.choose 1 1 = 1 ∧ Nat.choose 19 3 = 969 ∧
    #((powersetCard 4 (univ : Finset (Fin 20))).filter fun s => #(s ∩ kont1) = 1) = 969 ∧
    delez kont1 4 1 = 969 / 4845 ∧ (969 / 4845 : ℚ) = 0.2 := by
  have h : #((powersetCard 4 (univ : Finset (Fin 20))).filter fun s => #(s ∩ kont1) = 1) = 969 := by
    rw [hipergeo kont1 4 1 (by norm_num)]; decide +kernel
  refine ⟨rfl, by decide +kernel, h, ?_, by norm_num⟩
  rw [delez, h, naloga1_hipotezi.2.2.1, naloga1_hipotezi.2.2.2]; norm_num

/-- Naloga 1 (a), slaba šarža.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#naloga1-slaba
besedilo: »Slaba šarža: $\binom{5}{1}\binom{15}{3} = 5 \cdot 455 = 2275$; $P(E \mid H_2) = 2275/4845 \approx 0{,}470$.« -/
theorem naloga1_slaba : Nat.choose 5 1 * Nat.choose 15 3 = 5 * 455 ∧ 5 * 455 = 2275 ∧
    #((powersetCard 4 (univ : Finset (Fin 20))).filter fun s => #(s ∩ kont5) = 1) = 2275 ∧
    delez kont5 4 1 = 2275 / 4845 ∧ |(2275 / 4845 : ℚ) - 0.470| < 0.0005 := by
  have h : #((powersetCard 4 (univ : Finset (Fin 20))).filter fun s => #(s ∩ kont5) = 1) = 2275 := by
    rw [hipergeo kont5 4 1 (by norm_num)]; decide +kernel
  refine ⟨by decide +kernel, rfl, h, ?_, by rw [abs_lt]; norm_num⟩
  rw [delez, h, naloga1_hipotezi.2.2.1, naloga1_hipotezi.2.2.2]; norm_num

/-- Pomožno: verjetnosti v modelu šarž.
pomozno -/
theorem pregled_v : pregled true = 0.2 ∧ pregled false = 2275 / 4845 := by
  constructor
  · rw [pregled, naloga1_dobra.2.2.2.1]; norm_num
  · rw [pregled, naloga1_slaba.2.2.2.1]

/-- Naloga 1 (b), popolna verjetnost.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#naloga1-popolna
besedilo: »(b) Popolna verjetnost: $P(E) = 0{,}9 \cdot 0{,}2 + 0{,}1 \cdot 0{,}470 \approx 0{,}180 + 0{,}047 = 0{,}227$.« -/
theorem naloga1_popolna : |Pk (model sarza pregled) (dogodekE Bool) - (0.9 * 0.2 + 0.1 * 0.470)| < 0.0001 ∧
    (0.9 * 0.2 + 0.1 * 0.470 : ℚ) = 0.180 + 0.047 ∧ (0.180 + 0.047 : ℚ) = 0.227 := by
  rw [model_E, Fintype.sum_bool, pregled_v.1, pregled_v.2, abs_lt]; norm_num [sarza]

/-- Naloga 1 (b), Bayes.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#naloga1-bayes
besedilo: »Bayes: $P(H_2 \mid E) = 0{,}047/0{,}227 \approx 0{,}207$. Ena najdena kontaminirana epruveta poveča verjetnost slabe šarže z $10\,\%$ na okoli $21\,\%$.« -/
theorem naloga1_bayes : |Pp (model sarza pregled) (hip false) (dogodekE Bool) - 0.207| < 0.0005 ∧
    |(0.047 / 0.227 : ℚ) - 0.207| < 0.0005 ∧ Pk (model sarza pregled) (hip false) = 0.1 ∧
    |Pp (model sarza pregled) (hip false) (dogodekE Bool) - 0.21| < 0.005 := by
  rw [model_bayes, Fintype.sum_bool, pregled_v.1, pregled_v.2, naloga1_hipotezi.2.1, abs_lt, abs_lt, abs_lt]
  norm_num [sarza]

/-- Naloga 1 (c), aposteriorni verjetnosti.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#naloga1-aposteriorni
besedilo: »$P(H_1 \mid E) \approx 0{,}793$ in $P(H_2 \mid E) \approx 0{,}207$.« -/
theorem naloga1_aposteriorni : |Pp (model sarza pregled) (hip true) (dogodekE Bool) - 0.793| < 0.0005 ∧
    |Pp (model sarza pregled) (hip false) (dogodekE Bool) - 0.207| < 0.0005 := by
  rw [model_bayes, model_bayes, Fintype.sum_bool, pregled_v.1, pregled_v.2, abs_lt, abs_lt]
  norm_num [sarza]

/-- Naloga 1 (c): po najdbi ene kontaminirane je med preostalimi 16 epruvetami 0 oziroma 4 kontaminiranih.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#naloga1-preostale
besedilo: »Če je šarža dobra, je bila edina kontaminirana že najdena: med preostalimi $16$ ni nobene, verjetnost $0$. Če je slaba, so med $16$ preostalimi še $4$ kontaminirane: verjetnost $4/16 = 0{,}25$.« -/
theorem naloga1_preostale (s : Finset (Fin 20)) (hs : #s = 4) : #sᶜ = 16 ∧ (#(s ∩ kont1) = 1 → #(sᶜ ∩ kont1) = 0) ∧
    (#(s ∩ kont5) = 1 → #(sᶜ ∩ kont5) = 4) ∧ (4 / 16 : ℚ) = 0.25 := by
  have h0 := card_add_card_compl s
  rw [Fintype.card_fin] at h0
  have h : ∀ K : Finset (Fin 20), #(s ∩ K) + #(sᶜ ∩ K) = #K := fun K => by
    have h1 := card_inter_add_card_sdiff K s
    rw [inter_comm s, inter_comm sᶜ, ← sdiff_eq_inter_compl]
    exact h1
  have h1 := h kont1
  have h5 := h kont5
  rw [show #kont1 = 1 by decide] at h1
  rw [show #kont5 = 5 by decide] at h5
  exact ⟨by omega, by omega, by omega, by norm_num⟩
example := (naloga1_preostale {0, 5, 6, 7} (by decide)).2.1 (by decide)

/-- Naloga 1 (c): naslednja kontaminirana.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#naloga1-naslednja
besedilo: »$P(\text{naslednja kontaminirana} \mid E) \approx 0{,}793 \cdot 0 + 0{,}207 \cdot 0{,}25 \approx 0{,}052$.« -/
theorem naloga1_naslednja : (0.793 * 0 + 0.207 * 0.25 : ℚ) = 0.05175 ∧ |(0.05175 : ℚ) - 0.052| < 0.0005 ∧
    |Pp (model sarza pregled) (hip true) (dogodekE Bool) * 0 +
      Pp (model sarza pregled) (hip false) (dogodekE Bool) * 0.25 - 0.052| < 0.0005 := by
  rw [model_bayes, model_bayes, Fintype.sum_bool, pregled_v.1, pregled_v.2, abs_lt, abs_lt]
  norm_num [sarza]

/-! ## Naloga 2 -/

/-- Naloga 2, korak 1.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#naloga2-definicija
besedilo: »Definicija: za $P(B) > 0$ je $P(A \mid B) = P(A \cap B)/P(B)$.« -/
theorem naloga2_definicija {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ] (A B : Set Ω)
    (hB : MeasurableSet B) (_h0 : 0 < μ.real B) : pog μ A B = μ.real (A ∩ B) / μ.real B := pog_def μ A B hB
example := naloga2_definicija kov {true} {true} (by simp) (by rw [kov_stran]; norm_num)

/-- Naloga 2, korak 2: popolna verjetnost.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#naloga2-popolna
besedilo: »Popolna verjetnost: $H_1, \dots, H_n$ paroma nezdružljivi, unija $\Omega$, $P(H_i) > 0$. Iz $A = \bigcup_i (A \cap H_i)$ in aditivnosti: $P(A) = \sum_i P(A \cap H_i) = \sum_i P(H_i)P(A \mid H_i)$.« -/
theorem naloga2_popolna {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ] {n : ℕ}
    (H : Fin n → Set Ω) (hm : ∀ i, MeasurableSet (H i)) (hd : ∀ i j, i ≠ j → Disjoint (H i) (H j))
    (hu : ⋃ i, H i = Set.univ) (hp : ∀ i, 0 < μ.real (H i)) (A : Set Ω) (hA : MeasurableSet A) :
    A = ⋃ i, A ∩ H i ∧ μ.real A = ∑ i, μ.real (A ∩ H i) ∧
    ∑ i, μ.real (A ∩ H i) = ∑ i, μ.real (H i) * pog μ A (H i) := by
  obtain ⟨h1, -, h3, h4⟩ := popolna_dokaz μ H hm hd hu hp A hA
  exact ⟨h1, h3, Finset.sum_congr rfl fun i _ => h4 i⟩
example := naloga2_popolna kov (fun _ : Fin 1 => Set.univ) (fun _ => MeasurableSet.univ)
  (fun i j h => absurd (Subsingleton.elim i j) h) (Set.iUnion_const _) (fun _ => kov_univ) {true} (by simp)

/-- Naloga 2, korak 3: Bayes.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#naloga2-bayes
besedilo: »Bayes: pri dodatnem pogoju $P(A) > 0$ je $P(H_k \mid A) = P(H_k \cap A)/P(A) = P(H_k)P(A \mid H_k)/\sum_i P(H_i)P(A \mid H_i)$.« -/
theorem naloga2_bayes {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ] {n : ℕ}
    (H : Fin n → Set Ω) (hm : ∀ i, MeasurableSet (H i)) (hd : ∀ i j, i ≠ j → Disjoint (H i) (H j))
    (hu : ⋃ i, H i = Set.univ) (hp : ∀ i, 0 < μ.real (H i)) (A : Set Ω) (hA : MeasurableSet A) (h0 : 0 < μ.real A)
    (k : Fin n) : pog μ (H k) A = μ.real (H k ∩ A) / μ.real A ∧
    μ.real (H k ∩ A) / μ.real A = μ.real (H k) * pog μ A (H k) / ∑ i, μ.real (H i) * pog μ A (H i) :=
  ⟨pog_def μ _ A hA, by rw [← pog_def μ _ A hA]; exact bayes μ H hm hd hu hp A hA h0 k⟩
example := naloga2_bayes kov (fun _ : Fin 1 => Set.univ) (fun _ => MeasurableSet.univ)
  (fun i j h => absurd (Subsingleton.elim i j) h) (Set.iUnion_const _) (fun _ => kov_univ) {true} (by simp)
  (by rw [kov_stran]; norm_num) 0

/-- Naloga 2 (a): neodvisnost od komplementa.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#naloga2-komplement
besedilo: »(a) $A = (A \cap B) \cup (A \cap B^c)$ nezdružljivo, zato $P(A \cap B^c) = P(A) - P(A \cap B) = P(A) - P(A)P(B) = P(A)(1 - P(B)) = P(A)P(B^c)$.« -/
theorem naloga2_komplement {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ] (A B : Set Ω)
    (hB : MeasurableSet B) (h : μ.real (A ∩ B) = μ.real A * μ.real B) :
    A = A ∩ B ∪ A ∩ Bᶜ ∧ Disjoint (A ∩ B) (A ∩ Bᶜ) ∧ μ.real (A ∩ Bᶜ) = μ.real A - μ.real (A ∩ B) ∧
    μ.real A - μ.real (A ∩ B) = μ.real A - μ.real A * μ.real B ∧
    μ.real A - μ.real A * μ.real B = μ.real A * (1 - μ.real B) ∧
    μ.real A * (1 - μ.real B) = μ.real A * μ.real Bᶜ := by
  have h1 := measureReal_inter_add_sdiff (μ := μ) (s := A) hB
  rw [Set.sdiff_eq] at h1
  refine ⟨(Set.inter_union_compl A B).symm, ?_, by linarith, by rw [h], by ring, by rw [(nasprotni μ B hB).1]⟩
  exact disjoint_compl_right.mono Set.inter_subset_right Set.inter_subset_right
example := naloga2_komplement kov {true} Set.univ MeasurableSet.univ
  (by rw [Set.inter_univ, probReal_univ, mul_one])

/-- Naloga 2 (b).
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#naloga2-nezdruzljiva
besedilo: »(b) Če je $A \cap B = \emptyset$, je $P(A \cap B) = 0$, a $P(A)P(B) > 0$; produktno pravilo ne velja.« -/
theorem naloga2_nezdruzljiva {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) (A B : Set Ω) (h : A ∩ B = ∅)
    (hA : 0 < μ.real A) (hB : 0 < μ.real B) : μ.real (A ∩ B) = 0 ∧ 0 < μ.real A * μ.real B ∧
    μ.real (A ∩ B) ≠ μ.real A * μ.real B :=
  ⟨(nista_neodvisna μ A B h hA hB).2.1, (nista_neodvisna μ A B h hA hB).2.2, (nista_neodvisna μ A B h hA hB).1⟩
example := naloga2_nezdruzljiva kov {true} {false} (by simp) (by rw [kov_stran]; norm_num) (by rw [kov_stran]; norm_num)

/-! ## Naloga 3: dva meta kovanca (true je cifra) -/

/-- Prvi met je cifra. -/
def mA : Finset (Bool × Bool) := univ.filter fun x => x.1 = true

/-- Drugi met je cifra. -/
def mB : Finset (Bool × Bool) := univ.filter fun x => x.2 = true

/-- Oba meta sta enaka. -/
def mE : Finset (Bool × Bool) := univ.filter fun x => x.1 = x.2

/-- Naloga 3, korak 1.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#naloga3-izidi
besedilo: »$\Omega = \{CC, CG, GC, GG\}$ ($C$ cifra, $G$ grb), vsi izidi z verjetnostjo $1/4$.« -/
theorem naloga3_izidi : (univ : Finset (Bool × Bool)) = {(true, true), (true, false), (false, true), (false, false)} ∧
    ∀ x : Bool × Bool, klas {x} = 1 / 4 := ⟨by decide, fun x => by norm_num [klas]⟩

/-- Pomožno: klasična verjetnost na dveh metih iz moči množice.
pomozno -/
theorem klas4 (A : Finset (Bool × Bool)) (n : ℕ) (h : #A = n) : klas A = n / 4 := by
  rw [klas, h]; norm_num

/-- Naloga 3, korak 2.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#naloga3-dogodki
besedilo: »$A = \{CC, CG\}$, $B = \{CC, GC\}$, $E = \{CC, GG\}$; vsak ima verjetnost $1/2$.« -/
theorem naloga3_dogodki : mA = {(true, true), (true, false)} ∧ mB = {(true, true), (false, true)} ∧
    mE = {(true, true), (false, false)} ∧ klas mA = 1 / 2 ∧ klas mB = 1 / 2 ∧ klas mE = 1 / 2 := by
  refine ⟨by decide, by decide, by decide, ?_, ?_, ?_⟩ <;> rw [klas4 _ 2 (by decide)] <;> norm_num

/-- Naloga 3, korak 3: paroma neodvisni.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#naloga3-pari
besedilo: »Pari: $A \cap B = \{CC\}$, $A \cap E = \{CC\}$, $B \cap E = \{CC\}$, vsak z verjetnostjo $1/4 = \tfrac12 \cdot \tfrac12$. Paroma so neodvisni.« -/
theorem naloga3_pari : (mA ∩ mB = {(true, true)} ∧ mA ∩ mE = {(true, true)} ∧ mB ∩ mE = {(true, true)}) ∧
    klas ({(true, true)} : Finset (Bool × Bool)) = 1 / 4 ∧ (1 / 4 : ℚ) = 1 / 2 * (1 / 2) ∧
    klas (mA ∩ mB) = klas mA * klas mB ∧ klas (mA ∩ mE) = klas mA * klas mE ∧ klas (mB ∩ mE) = klas mB * klas mE := by
  obtain ⟨-, -, -, h1, h2, h3⟩ := naloga3_dogodki
  refine ⟨by decide, naloga3_izidi.2 _, by norm_num, ?_, ?_, ?_⟩ <;>
    rw [klas4 _ 1 (by decide)] <;> simp only [h1, h2, h3] <;> norm_num

/-- Naloga 3, korak 4: vsi trije niso neodvisni.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#naloga3-trije
besedilo: »Vsi trije: $A \cap B \cap E = \{CC\}$ z verjetnostjo $1/4$, produkt pa je $1/8$. Neodvisnost vseh treh ne velja.« -/
theorem naloga3_trije : mA ∩ mB ∩ mE = {(true, true)} ∧ klas (mA ∩ mB ∩ mE) = 1 / 4 ∧
    klas mA * klas mB * klas mE = 1 / 8 ∧ klas (mA ∩ mB ∩ mE) ≠ klas mA * klas mB * klas mE := by
  obtain ⟨-, -, -, h1, h2, h3⟩ := naloga3_dogodki
  have h4 : klas (mA ∩ mB ∩ mE) = 1 / 4 := by rw [klas4 _ 1 (by decide)]; norm_num
  refine ⟨by decide, h4, ?_, ?_⟩
  · rw [h1, h2, h3]; norm_num
  · rw [h4, h1, h2, h3]; norm_num

/-! ## Drugače -/

/-- Na sliki: med 5094 pozitivnimi je 99 bolnih, približno 1,9 %.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#slika-delez
besedilo: »med vsemi vejami »test +« ($99 + 4995 = 5094$) je bolnih $99$, torej $99/5094 \approx 1{,}9\,\%$« -/
theorem slika_delez : (100000 * 0.001 * 0.99 : ℚ) = 99 ∧ (100000 * 0.999 * 0.05 : ℚ) = 4995 ∧ 99 + 4995 = 5094 ∧
    |(99 / 5094 : ℚ) - 0.019| < 0.0005 := by
  rw [abs_lt]; norm_num

/-- Uporaba: pri prevalenci 10 % je P(D | +) ≈ 0,69.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#prevalenca-deset
besedilo: »pri prevalenci $10\,\%$ je $P(D \mid +) \approx 0{,}69$« -/
theorem prevalenca_deset :
    |Pp (model (fun d : Bool => if d then 0.1 else 0.9) test) (hip true) (dogodekE Bool) - 0.69| < 0.005 := by
  rw [model_bayes, abs_lt]; norm_num [test]

/-- Verjetnosti obratov. -/
def obrat : Fin 3 → ℚ := ![0.5, 0.3, 0.2]

/-- Deleži kontaminiranih vzorcev po obratih. -/
def okuzen : Fin 3 → ℚ := ![0.01, 0.02, 0.05]

/-- Obrati, korak 1.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#obrati-hipoteze
besedilo: »**Hipoteze in apriorne verjetnosti:** $P(H_1) = 0{,}5$; $P(H_2) = 0{,}3$; $P(H_3) = 0{,}2$ – skupaj $1$.« -/
theorem obrati_hipoteze : Pk (model obrat okuzen) (hip 0) = 0.5 ∧ Pk (model obrat okuzen) (hip 1) = 0.3 ∧
    Pk (model obrat okuzen) (hip 2) = 0.2 ∧ (0.5 + 0.3 + 0.2 : ℚ) = 1 := by
  rw [model_hip, model_hip, model_hip]; norm_num [obrat]

/-- Obrati, korak 2.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#obrati-pogojne
besedilo: »**Pogojne verjetnosti podatka:** $P(K \mid H_1) = 0{,}01$; $P(K \mid H_2) = 0{,}02$; $P(K \mid H_3) = 0{,}05$.« -/
theorem obrati_pogojne : Pp (model obrat okuzen) (dogodekE _) (hip 0) = 0.01 ∧
    Pp (model obrat okuzen) (dogodekE _) (hip 1) = 0.02 ∧ Pp (model obrat okuzen) (dogodekE _) (hip 2) = 0.05 := by
  rw [model_pogojna _ _ _ (by norm_num [obrat]), model_pogojna _ _ _ (by norm_num [obrat]),
    model_pogojna _ _ _ (by norm_num [obrat])]
  norm_num [okuzen]

/-- Obrati, korak 3.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#obrati-veje
besedilo: »**Zmnožki (veje drevesa):** $0{,}5 \cdot 0{,}01 = 0{,}005$; $0{,}3 \cdot 0{,}02 = 0{,}006$; $0{,}2 \cdot 0{,}05 = 0{,}010$.« -/
theorem obrati_veje : (0.5 * 0.01 : ℚ) = 0.005 ∧ (0.3 * 0.02 : ℚ) = 0.006 ∧ (0.2 * 0.05 : ℚ) = 0.010 := by norm_num

/-- Obrati, korak 4.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#obrati-popolna
besedilo: »**Popolna verjetnost (vsota vej):** $P(K) = 0{,}005 + 0{,}006 + 0{,}010 = 0{,}021$.« -/
theorem obrati_popolna : Pk (model obrat okuzen) (dogodekE _) = 0.005 + 0.006 + 0.010 ∧
    (0.005 + 0.006 + 0.010 : ℚ) = 0.021 := by
  rw [model_E, Fin.sum_univ_three]; norm_num [obrat, okuzen]

/-- Obrati, korak 5.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#obrati-bayes
besedilo: »**Bayes (delež vsake veje):** $0{,}005/0{,}021 \approx 0{,}238$; $0{,}006/0{,}021 \approx 0{,}286$; $0{,}010/0{,}021 \approx 0{,}476$.« -/
theorem obrati_bayes : |Pp (model obrat okuzen) (hip 0) (dogodekE _) - 0.238| < 0.0005 ∧
    |Pp (model obrat okuzen) (hip 1) (dogodekE _) - 0.286| < 0.0005 ∧
    |Pp (model obrat okuzen) (hip 2) (dogodekE _) - 0.476| < 0.0005 ∧
    Pp (model obrat okuzen) (hip 0) (dogodekE _) = 0.005 / 0.021 ∧
    Pp (model obrat okuzen) (hip 1) (dogodekE _) = 0.006 / 0.021 ∧
    Pp (model obrat okuzen) (hip 2) (dogodekE _) = 0.010 / 0.021 := by
  rw [model_bayes, model_bayes, model_bayes, Fin.sum_univ_three, abs_lt, abs_lt, abs_lt]
  norm_num [obrat, okuzen]

/-- Obrati, korak 6.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#obrati-preizkus
besedilo: »**Preizkus:** $0{,}238 + 0{,}286 + 0{,}476 = 1{,}000$. ✓« -/
theorem obrati_preizkus : (0.238 + 0.286 + 0.476 : ℚ) = 1 := by norm_num

/-- Obrati, sklep: najverjetnejši je tretji obrat, čeprav ima najmanjšo apriorno verjetnost.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#obrati-sklep
besedilo: »najverjetneje iz tretjega obrata, čeprav ta da najmanj vzorcev« -/
theorem obrati_sklep : Pp (model obrat okuzen) (hip 0) (dogodekE _) < Pp (model obrat okuzen) (hip 2) (dogodekE _) ∧
    Pp (model obrat okuzen) (hip 1) (dogodekE _) < Pp (model obrat okuzen) (hip 2) (dogodekE _) ∧
    obrat 2 < obrat 0 ∧ obrat 2 < obrat 1 := by
  obtain ⟨-, -, -, h1, h2, h3⟩ := obrati_bayes
  rw [h1, h2, h3]; norm_num [obrat]

/-! ## Preveri se -/

/-- Kviz 1: kdaj sta obrnjeni pogojni verjetnosti enaki in za kateri faktor se razlikujeta.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#kviz1-obrnjeni
besedilo: »To velja le, če je $P(A) = P(B)$ ali $P(A \cap B) = 0$; sicer se razlikujeta za faktor $P(A)/P(B)$.« -/
theorem kviz1_obrnjeni {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ] (A B : Set Ω)
    (hA : MeasurableSet A) (hB : MeasurableSet B) (a0 : 0 < μ.real A) (b0 : 0 < μ.real B) :
    (pog μ A B = pog μ B A ↔ μ.real A = μ.real B ∨ μ.real (A ∩ B) = 0) ∧
    pog μ A B = μ.real A / μ.real B * pog μ B A := by
  rw [pog_def μ A B hB, pog_def μ B A hA, Set.inter_comm B A]
  constructor
  · rw [div_eq_div_iff b0.ne' a0.ne', mul_eq_mul_left_iff]
  · rw [div_mul_div_comm, mul_comm (μ.real A), mul_div_mul_right _ _ a0.ne']
example := kviz1_obrnjeni kov {true} {false} (by simp) (by simp) (by rw [kov_stran]; norm_num) (by rw [kov_stran]; norm_num)

/-- Kviz 1, odgovor.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#kviz1-odgovor
besedilo: »Iz $P(A \mid B) = P(A)$ sledi $P(A \cap B) = P(B)P(A \mid B) = P(A)P(B)$, kar je definicija neodvisnosti.« -/
theorem kviz1_odgovor {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ] (A B : Set Ω)
    (hB : MeasurableSet B) (b0 : 0 < μ.real B) (h : pog μ A B = μ.real A) :
    μ.real (A ∩ B) = μ.real B * pog μ A B ∧ μ.real B * pog μ A B = μ.real A * μ.real B :=
  ⟨by rw [pog_def μ A B hB, mul_div_cancel₀ _ b0.ne'], by rw [h, mul_comm]⟩
example := kviz1_odgovor kov {true} Set.univ MeasurableSet.univ kov_univ
  (by rw [pog_def _ _ _ MeasurableSet.univ, Set.inter_univ, probReal_univ, div_one])

/-- Kviz 2: urejenih izbir je 12!/7!, deliti je treba s 5! = 120.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#kviz2-urejene
besedilo: »To je število urejenih izbir $12!/7!$. V skupini vrstni red ne šteje, zato deli še s $5! = 120$.« -/
theorem kviz2_urejene : Fintype.card (Fin 5 ↪ Fin 12) = 12 ! / 7 ! ∧ 12 ! / 7 ! = 95040 ∧ 5 ! = 120 ∧
    95040 / 120 = Nat.choose 12 5 := by
  rw [Fintype.card_embedding_eq, Fintype.card_fin, Fintype.card_fin]
  decide +kernel

/-- Kviz 2: 12^5 šteje urejene izbire s ponavljanjem.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#kviz2-ponavljanje
besedilo: »To je $12^5$, kot da bi lahko isto miš izbrali večkrat in bi vrstni red štel.« -/
theorem kviz2_ponavljanje : Fintype.card (Fin 5 → Fin 12) = 12 ^ 5 ∧ 12 ^ 5 = 248832 := by simp

/-- Kviz 2, odgovor.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#kviz2-odgovor
besedilo: »$\binom{12}{5} = 12!/(5!\,7!) = 792$.« -/
theorem kviz2_odgovor : Nat.choose 12 5 = 12 ! / (5 ! * 7 !) ∧ 12 ! / (5 ! * 7 !) = 792 := by decide +kernel

/-- Model s podatki kviza 3: A je prva komponenta, B druga. -/
def podatki : Bool × Bool → ℚ := fun x => (if x.1 then 0.6 else 0.4) * 0.5

/-- Dogodek A v kvizu 3. -/
def kA : Finset (Bool × Bool) := {(true, true), (true, false)}

/-- Dogodek B v kvizu 3. -/
def kB : Finset (Bool × Bool) := {(true, true), (false, true)}

/-- Kviz 3: podatki so skladni (model obstaja), dogodka sta neodvisna.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#kviz3-skladni
besedilo: »Podatki so skladni: $P(A \cap B) = 0{,}3$ je manjša od obeh verjetnosti. Celo $P(A)P(B) = 0{,}3$, zato sta $A$ in $B$ neodvisna« -/
theorem kviz3_skladni : (0.3 : ℚ) < 0.6 ∧ (0.3 : ℚ) < 0.5 ∧ (∀ x, 0 ≤ podatki x) ∧ Pk podatki univ = 1 ∧
    Pk podatki kA = 0.6 ∧ Pk podatki kB = 0.5 ∧ Pk podatki (kA ∩ kB) = 0.3 ∧
    Pk podatki (kA ∩ kB) = Pk podatki kA * Pk podatki kB := by
  have e : kA ∩ kB = {(true, true)} := by decide
  refine ⟨by norm_num, by norm_num, fun x => ?_, ?_, ?_, ?_, ?_, ?_⟩
  · unfold podatki; split_ifs <;> norm_num
  all_goals norm_num [e, Pk, kA, kB, podatki, Fintype.sum_prod_type]

/-- Kviz 3, odgovor: vsota šteje presek dvakrat; verjetnost unije je 0,8.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#kviz3-odgovor
besedilo: »Vsota $P(A) + P(B)$ šteje presek dvakrat; $P(A \cup B) = 0{,}8$.« -/
theorem kviz3_odgovor : Pk podatki kA + Pk podatki kB = Pk podatki (kA ∪ kB) + Pk podatki (kA ∩ kB) ∧
    Pk podatki (kA ∪ kB) = 0.8 := by
  have h : Pk podatki (kA ∪ kB) + Pk podatki (kA ∩ kB) = Pk podatki kA + Pk podatki kB := Finset.sum_union_inter
  refine ⟨h.symm, ?_⟩
  obtain ⟨-, -, -, -, h1, h2, h3, -⟩ := kviz3_skladni
  rw [h1, h2, h3] at h
  linarith

/-- Kviz 4: v ambulanti (20 %) okoli 0,83, pri 0,1 % okoli 0,019.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#kviz4
besedilo: »V ambulanti: $0{,}2 \cdot 0{,}99/(0{,}2 \cdot 0{,}99 + 0{,}8 \cdot 0{,}05) = 0{,}198/0{,}238 \approx 0{,}83$. Pri prevalenci $0{,}1\,\%$ je okoli $0{,}019$.« -/
theorem kviz4 : Pp (model (fun d : Bool => if d then 0.2 else 0.8) test) (hip true) (dogodekE Bool) =
      0.2 * 0.99 / (0.2 * 0.99 + 0.8 * 0.05) ∧ (0.2 * 0.99 / (0.2 * 0.99 + 0.8 * 0.05) : ℚ) = 0.198 / 0.238 ∧
    |(0.198 / 0.238 : ℚ) - 0.83| < 0.005 ∧ |Pp (model stanje test) (hip true) (dogodekE Bool) - 0.019| < 0.0005 := by
  rw [model_bayes, model_bayes, abs_lt, abs_lt]; norm_num [stanje, test]

/-- Kviz 5: tri semena, vsako vzklije z verjetnostjo 0,8 neodvisno.
trditev: UNI-ULFKKT-STATVAR/klasicna-verjetnost#kviz5
besedilo: »$P(\text{nobeno}) = 0{,}2^3 = 0{,}008$, zato $P(\geq 1) = 1 - 0{,}008 = 0{,}992$.« -/
theorem kviz5 : Pk (fun f : Fin 3 → Bool => ∏ i, if f i then (0.8 : ℚ) else 0.2) {fun _ => false} = 0.2 ^ 3 ∧
    (0.2 ^ 3 : ℚ) = 0.008 ∧ (1 - 0.008 : ℚ) = 0.992 ∧
    Pk (fun f : Fin 3 → Bool => ∏ i, if f i then (0.8 : ℚ) else 0.2) {fun _ => false}ᶜ = 0.992 := by
  have h1 : Pk (fun f : Fin 3 → Bool => ∏ i, if f i then (0.8 : ℚ) else 0.2) {fun _ => false} = 0.2 ^ 3 := by simp [Pk]
  have h2 : Pk (fun f : Fin 3 → Bool => ∏ i, if f i then (0.8 : ℚ) else 0.2) univ = 1 := by
    rw [Pk, ← Fintype.prod_sum (fun (_ : Fin 3) (b : Bool) => if b then (0.8 : ℚ) else 0.2)]
    norm_num
  refine ⟨h1, by norm_num, by norm_num, ?_⟩
  rw [Pk] at h1 h2 ⊢
  have h3 := Finset.sum_add_sum_compl ({fun _ => false} : Finset (Fin 3 → Bool))
    (fun f : Fin 3 → Bool => ∏ i, if f i then (0.8 : ℚ) else 0.2)
  rw [h1, h2] at h3
  linarith

end Evklid.Lekcije.UNI_ULFKKT_STATVAR.KlasicnaVerjetnost
