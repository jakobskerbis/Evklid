/-
vir: content/lessons/UNI-ULFMF-ALGEBRA1/vektorski-prostori.md
sha256: 5ed839a737a0588272250318839480fbeb6b60c3448cb4861108cc2af8117011
Model: V je poljuben vektorski prostor nad ℝ (`Module ℝ V`), ℝⁿ so funkcije `Fin n → ℝ`, ogrinjača je `Submodule.span`,
»množica U je podprostor« je `Podprostor U` (U je nosilec nekega Mathlibovega `Submodule`), ℝ_n[x] je
`Polynomial.degreeLE ℝ n`, dimenzija je `Module.finrank`, neodvisnost je `LinearIndependent`. Število prostih spremenljivk
sistema A x = 0 z n neznankami je n − rang A. »V isti ravnini skozi izhodišče« pomeni dimenzija ogrinjače ≤ 2. Enote (m) so
izpuščene.
Ni v Leanu: zgodba in zgodovina, premik drona in žog kot opis, Gaussova eliminacija kot postopek (dokazano je, kaj da vsaka
stopničasta matrika, ki jo dobimo z obrnljivo matriko vrstičnih operacij), korak za korakom po skici dokaza leme o zamenjavi (lema sama je dokazana), tabela podprostorov v ℝ³, neskončnorazsežni
prostori kot primer, risbe, vrstice, ki naštevajo, kaj znati za izpit.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFMF_ALGEBRA1.VektorskiProstori

open Matrix

/-- Množica U je vektorski podprostor. -/
def Podprostor {V : Type*} [AddCommGroup V] [Module ℝ V] (U : Set V) : Prop := ∃ S : Submodule ℝ V, (S : Set V) = U

/-! ## Pomožni izreki -/

/-- Pomožno: merilo za podprostor.
pomozno -/
theorem merilo {V : Type*} [AddCommGroup V] [Module ℝ V] (U : Set V) :
    (Podprostor U ↔ (U.Nonempty ∧ (∀ u ∈ U, ∀ v ∈ U, u + v ∈ U) ∧ ∀ (l : ℝ), ∀ u ∈ U, l • u ∈ U)) ∧
    (Podprostor U ↔ (0 ∈ U ∧ ∀ u ∈ U, ∀ v ∈ U, ∀ a b : ℝ, a • u + b • v ∈ U)) := by
  constructor
  · constructor
    · rintro ⟨S, rfl⟩
      exact ⟨⟨0, S.zero_mem⟩, fun u hu v hv => S.add_mem hu hv, fun l u hu => S.smul_mem l hu⟩
    · rintro ⟨⟨u, hu⟩, h1, h2⟩
      exact ⟨{ carrier := U, add_mem' := fun ha hb => h1 _ ha _ hb, zero_mem' := by simpa using h2 0 u hu,
               smul_mem' := fun l x hx => h2 l x hx }, rfl⟩
  · constructor
    · rintro ⟨S, rfl⟩
      exact ⟨S.zero_mem, fun u hu v hv a b => S.add_mem (S.smul_mem a hu) (S.smul_mem b hv)⟩
    · rintro ⟨h0, h1⟩
      exact ⟨{ carrier := U, add_mem' := fun ha hb => by simpa using h1 _ ha _ hb 1 1, zero_mem' := h0,
               smul_mem' := fun l x hx => by simpa using h1 x hx x hx l 0 }, rfl⟩

/-- Pomožno: brez ničelnega vektorja ni podprostora.
pomozno -/
theorem brez_nicle {V : Type*} [AddCommGroup V] [Module ℝ V] {U : Set V} (h : (0 : V) ∉ U) : ¬ Podprostor U :=
  fun hU => h ((merilo U).2.mp hU).1

/-- Pomožno: razsežnost ogrinjače dveh neodvisnih vektorjev.
pomozno -/
theorem dim_2 {V : Type*} [AddCommGroup V] [Module ℝ V] {u v : V} (h : LinearIndependent ℝ ![u, v]) :
    Module.finrank ℝ (Submodule.span ℝ {u, v}) = 2 := by
  have h1 := finrank_span_eq_card h
  have h2 : Set.range ![u, v] = {u, v} := by
    simp only [Matrix.range_cons, Matrix.range_empty, Set.union_empty, Set.singleton_union]
  rwa [h2, Fintype.card_fin] at h1

/-- Pomožno: vrednosti trojice.
pomozno -/
theorem obseg_3 {V : Type*} (u v w : V) : Set.range ![u, v, w] = {u, v, w} := by
  simp only [Matrix.range_cons, Matrix.range_empty, Set.union_empty, Set.singleton_union]

/-- Pomožno: razsežnost ogrinjače treh neodvisnih vektorjev.
pomozno -/
theorem dim_3 {V : Type*} [AddCommGroup V] [Module ℝ V] {u v w : V} (h : LinearIndependent ℝ ![u, v, w]) :
    Module.finrank ℝ (Submodule.span ℝ {u, v, w}) = 3 := by
  have h1 := finrank_span_eq_card h
  have h2 : Set.range ![u, v, w] = {u, v, w} := by
    simp only [Matrix.range_cons, Matrix.range_empty, Set.union_empty, Set.singleton_union]
  rwa [h2, Fintype.card_fin] at h1

/-- Pomožno: neodvisnost treh vektorjev po koeficientih.
pomozno -/
theorem neodvisni_3 {V : Type*} [AddCommGroup V] [Module ℝ V] {u v w : V} : LinearIndependent ℝ ![u, v, w] ↔
    ∀ a b c : ℝ, a • u + b • v + c • w = 0 → a = 0 ∧ b = 0 ∧ c = 0 := by
  rw [Fintype.linearIndependent_iff]
  simp only [Fin.sum_univ_three]
  constructor
  · intro h a b c h1
    have := h ![a, b, c] h1
    exact ⟨this 0, this 1, this 2⟩
  · intro h g h1 i
    obtain ⟨h2, h3, h4⟩ := h _ _ _ h1
    fin_cases i <;> assumption

/-- Pomožno: polinomi stopnje največ n in razsežnost.
pomozno -/
theorem polinomi (n : ℕ) : (∀ p : Polynomial ℝ, p ∈ Polynomial.degreeLE ℝ n ↔ p.natDegree ≤ n) ∧
    Module.finrank ℝ (Polynomial.degreeLE ℝ n) = n + 1 := by
  have h : ∀ p : Polynomial ℝ, p ∈ Polynomial.degreeLE ℝ n ↔ p.natDegree ≤ n := fun p => by
    rw [Polynomial.mem_degreeLE, Polynomial.natDegree_le_iff_degree_le]
  refine ⟨h, ?_⟩
  have h2 : Polynomial.degreeLE ℝ n = Polynomial.degreeLT ℝ (n + 1) := by
    ext p; rw [h, Polynomial.mem_degreeLT, Polynomial.degree_lt_iff_coeff_zero, Polynomial.natDegree_le_iff_coeff_eq_zero]
    exact Iff.rfl
  rw [h2, (Polynomial.degreeLTEquiv ℝ (n + 1)).finrank_eq, Module.finrank_fin_fun]

/-- Pomožno: polinomi stopnje ≤ 2 po koeficientih.
pomozno -/
theorem zapis_2 (p : Polynomial ℝ) : p ∈ Polynomial.degreeLE ℝ 2 ↔
    ∃ c0 c1 c2 : ℝ, p = Polynomial.C c0 + Polynomial.C c1 * Polynomial.X + Polynomial.C c2 * Polynomial.X ^ 2 := by
  constructor
  · intro h
    have h1 := (polinomi 2).1 p |>.mp h
    have h2 := p.as_sum_range' 3 (by omega)
    refine ⟨p.coeff 0, p.coeff 1, p.coeff 2, ?_⟩
    conv_lhs => rw [h2]
    simp [Finset.sum_range_succ, ← Polynomial.C_mul_X_pow_eq_monomial]
  · rintro ⟨c0, c1, c2, rfl⟩
    refine ((polinomi 2).1 _).mpr ?_
    compute_degree

/-- Pomožno: polinomi stopnje ≤ 3 po koeficientih.
pomozno -/
theorem zapis_3 (p : Polynomial ℝ) : p ∈ Polynomial.degreeLE ℝ 3 ↔
    ∃ c0 c1 c2 c3 : ℝ, p = Polynomial.C c0 + Polynomial.C c1 * Polynomial.X + Polynomial.C c2 * Polynomial.X ^ 2 +
      Polynomial.C c3 * Polynomial.X ^ 3 := by
  constructor
  · intro h
    have h1 := (polinomi 3).1 p |>.mp h
    have h2 := p.as_sum_range' 4 (by omega)
    refine ⟨p.coeff 0, p.coeff 1, p.coeff 2, p.coeff 3, ?_⟩
    conv_lhs => rw [h2]
    simp [Finset.sum_range_succ, ← Polynomial.C_mul_X_pow_eq_monomial]
  · rintro ⟨c0, c1, c2, c3, rfl⟩
    refine ((polinomi 3).1 _).mpr ?_
    compute_degree

/-- Pomožno: primerjava koeficientov.
pomozno -/
theorem primerjava (a0 a1 a2 a3 b0 b1 b2 b3 : ℝ) :
    Polynomial.C a0 + Polynomial.C a1 * Polynomial.X + Polynomial.C a2 * Polynomial.X ^ 2 + Polynomial.C a3 * Polynomial.X ^ 3 =
    Polynomial.C b0 + Polynomial.C b1 * Polynomial.X + Polynomial.C b2 * Polynomial.X ^ 2 + Polynomial.C b3 * Polynomial.X ^ 3 ↔
      (a0 = b0 ∧ a1 = b1 ∧ a2 = b2 ∧ a3 = b3) := by
  constructor
  · intro h
    have h0 := congrArg (fun p : Polynomial ℝ => p.coeff 0) h
    have h1 := congrArg (fun p : Polynomial ℝ => p.coeff 1) h
    have h2 := congrArg (fun p : Polynomial ℝ => p.coeff 2) h
    have h3 := congrArg (fun p : Polynomial ℝ => p.coeff 3) h
    simp [Polynomial.coeff_X, Polynomial.coeff_C, Polynomial.coeff_X_pow] at h0 h1 h2 h3
    exact ⟨h0, h1, h2, h3⟩
  · rintro ⟨rfl, rfl, rfl, rfl⟩; rfl

/-! ## Razlaga -/

/-- Rešitve homogenega sistema in polinomi so zaprti za seštevanje.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#uvod
besedilo: »Če sta $x$ in $y$ rešitvi **homogenega** sistema $A\mathbf{x} = \mathbf{0}$, sta rešitvi tudi $x + y$ in vsak večkratnik $\lambda x$. Dva polinoma stopnje največ $2$ data v vsoti spet tak polinom, dve matriki $2 \times 3$ spet matriko $2 \times 3$.« -/
theorem uvod {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (x y : Fin n → ℝ) (hx : A *ᵥ x = 0) (hy : A *ᵥ y = 0) :
    A *ᵥ (x + y) = 0 ∧ (∀ l : ℝ, A *ᵥ (l • x) = 0) ∧
    (∀ p q : Polynomial ℝ, p.natDegree ≤ 2 → q.natDegree ≤ 2 → (p + q).natDegree ≤ 2) ∧
    ∀ M N : Matrix (Fin 2) (Fin 3) ℝ, ∃ K : Matrix (Fin 2) (Fin 3) ℝ, M + N = K := by
  refine ⟨by rw [Matrix.mulVec_add, hx, hy, add_zero], fun l => by rw [Matrix.mulVec_smul, hx, smul_zero],
    fun p q hp hq => (Polynomial.natDegree_add_le p q).trans (max_le hp hq), fun M N => ⟨M + N, rfl⟩⟩

example := uvod (1 : Matrix (Fin 2) (Fin 2) ℝ) 0 0 (by simp) (by simp)
example := (uvod (1 : Matrix (Fin 2) (Fin 2) ℝ) 0 0 (by simp) (by simp)).2.2.1 0 0 (by simp) (by simp)

/-- Pravila vektorskega prostora.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#pravila
besedilo: »seštevanje je asociativno in komutativno, obstaja ničelni vektor $\mathbf{0}$, vsak $u$ ima nasprotni vektor $-u$, veljata distributivnosti, $\lambda(\mu u) = (\lambda\mu) u$ in $1 \cdot u = u$.« -/
theorem pravila {V : Type*} [AddCommGroup V] [Module ℝ V] (u v w : V) (l m : ℝ) :
    (u + v) + w = u + (v + w) ∧ u + v = v + u ∧ u + 0 = u ∧ u + (-u) = 0 ∧ l • (u + v) = l • u + l • v ∧
      (l + m) • u = l • u + m • u ∧ l • (m • u) = (l * m) • u ∧ (1 : ℝ) • u = u :=
  ⟨add_assoc u v w, add_comm u v, add_zero u, add_neg_cancel u, smul_add l u v, add_smul l m u, smul_smul l m u,
    one_smul ℝ u⟩

/-- Prostor polinomov.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#tabela-polinomi
besedilo: »| $\mathbb{R}_n[x]$ | polinomi stopnje $\le n$ | polinom $0$ |« -/
theorem tabela_polinomi (n : ℕ) : (∀ p : Polynomial ℝ, p ∈ Polynomial.degreeLE ℝ n ↔ p.natDegree ≤ n) ∧
    (0 : Polynomial ℝ) ∈ Polynomial.degreeLE ℝ n ∧ ∀ p ∈ Polynomial.degreeLE ℝ n, 0 + p = p :=
  ⟨(polinomi n).1, Submodule.zero_mem _, fun p _ => zero_add p⟩

example := (tabela_polinomi 2).2.2 0 (Submodule.zero_mem _)

/-- Pomožno: premici.
pomozno -/
theorem premici : Podprostor {p : ℝ × ℝ | p.2 = 2 * p.1} ∧ ¬ Podprostor {p : ℝ × ℝ | p.2 = 2 * p.1 + 1} ∧
    (0 : ℝ × ℝ) ∉ {p : ℝ × ℝ | p.2 = 2 * p.1 + 1} ∧ (0 : ℝ × ℝ) ∈ {p : ℝ × ℝ | p.2 = 2 * p.1} := by
  have h0 : (0 : ℝ × ℝ) ∉ {p : ℝ × ℝ | p.2 = 2 * p.1 + 1} := fun h => by
    have h' : (0 : ℝ) = 2 * 0 + 1 := h
    norm_num at h'
  refine ⟨(merilo _).2.mpr ⟨?_, ?_⟩, brez_nicle h0, h0, ?_⟩
  · change (0 : ℝ) = 2 * 0; norm_num
  · intro u hu v hv a b
    have hu' : u.2 = 2 * u.1 := hu
    have hv' : v.2 = 2 * v.1 := hv
    change a * u.2 + b * v.2 = 2 * (a * u.1 + b * v.1)
    rw [hu', hv']; ring
  · change (0 : ℝ) = 2 * 0; norm_num

/-- Podprostor: definicija, ekvivalentno merilo in premici.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#podprostor
besedilo: »Premici $y = 2x$ in $y = 2x + 1$ sta vzporedni, podprostor pa je le prva. Odloča zaprtost za obe operaciji. Podmnožica $U \subseteq V$ je **vektorski podprostor**, če je neprazna in zaprta za obe operaciji: za vse $u, v \in U$ in $\lambda \in \mathbb{R}$ velja $u + v \in U$ in $\lambda u \in U$. Ekvivalentno: $\mathbf{0} \in U$ in $\alpha u + \beta v \in U$ za vse $u, v \in U$ in vse skalarje $\alpha, \beta$.« -/
theorem podprostor {V : Type*} [AddCommGroup V] [Module ℝ V] (U : Set V) :
    (Podprostor U ↔ (U.Nonempty ∧ (∀ u ∈ U, ∀ v ∈ U, u + v ∈ U) ∧ ∀ (l : ℝ), ∀ u ∈ U, l • u ∈ U)) ∧
    (Podprostor U ↔ (0 ∈ U ∧ ∀ u ∈ U, ∀ v ∈ U, ∀ a b : ℝ, a • u + b • v ∈ U)) ∧
    (∀ x : ℝ, (2 * x + 1) - 2 * x = 1) ∧ Podprostor {p : ℝ × ℝ | p.2 = 2 * p.1} ∧
    ¬ Podprostor {p : ℝ × ℝ | p.2 = 2 * p.1 + 1} :=
  ⟨(merilo U).1, (merilo U).2, fun x => by ring, premici.1, premici.2.1⟩

example := (podprostor (Set.univ : Set ℝ)).1.mp ⟨⊤, rfl⟩
example := (podprostor (Set.univ : Set ℝ)).2.1.mp ⟨⊤, rfl⟩

/-- Hiter test.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#hiter-test
besedilo: »Hiter test: če $\mathbf{0} \notin U$, $U$ ni podprostor. Zato premica $y = 2x + 1$ odpade: ne gre skozi izhodišče. Premica $y = 2x$ pa test prestane in je podprostor.« -/
theorem hiter_test : (∀ {V : Type} [AddCommGroup V] [Module ℝ V] (U : Set V), (0 : V) ∉ U → ¬ Podprostor U) ∧
    (0 : ℝ × ℝ) ∉ {p : ℝ × ℝ | p.2 = 2 * p.1 + 1} ∧ ¬ Podprostor {p : ℝ × ℝ | p.2 = 2 * p.1 + 1} ∧
    (0 : ℝ × ℝ) ∈ {p : ℝ × ℝ | p.2 = 2 * p.1} ∧ Podprostor {p : ℝ × ℝ | p.2 = 2 * p.1} :=
  ⟨fun _ h => brez_nicle h, premici.2.2.1, premici.2.1, premici.2.2.2, premici.1⟩

example := hiter_test.1 {p : ℝ × ℝ | p.2 = 2 * p.1 + 1} premici.2.2.1

/-- Pomožno: rešitve homogenega sistema so podprostor.
pomozno -/
theorem homogeni_podprostor {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) : Podprostor {x | A *ᵥ x = 0} :=
  ⟨LinearMap.ker A.mulVecLin, by ext x; simp⟩

/-- Množica rešitev homogenega in nehomogenega sistema.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#mnozica-resitev
besedilo: »Množica rešitev homogenega sistema $A\mathbf{x} = \mathbf{0}$ je vedno podprostor v $\mathbb{R}^n$. Množica rešitev nehomogenega sistema $A\mathbf{x} = \mathbf{b}$ z $\mathbf{b} \neq \mathbf{0}$ ni, saj $\mathbf{0}$ ni njena rešitev.« -/
theorem mnozica_resitev {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (b : Fin m → ℝ) (hb : b ≠ 0) :
    Podprostor {x | A *ᵥ x = 0} ∧ A *ᵥ 0 ≠ b ∧ ¬ Podprostor {x | A *ᵥ x = b} := by
  have h : A *ᵥ 0 ≠ b := by rw [Matrix.mulVec_zero]; exact hb.symm
  exact ⟨homogeni_podprostor A, h, brez_nicle h⟩

example := mnozica_resitev (1 : Matrix (Fin 2) (Fin 2) ℝ) 1 one_ne_zero

/-- Unija koordinatnih osi in presek podprostorov.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#unija-osi
besedilo: »Ni. Vsebuje $\mathbf{0}$ in je zaprta za množenje s skalarjem, a ni zaprta za seštevanje: $(1, 0) + (0, 1) = (1, 1)$, za to točko pa $xy = 1 \neq 0$. Unija podprostorov v splošnem ni podprostor, presek pa vedno je.« -/
theorem unija_osi : (0 : ℝ × ℝ) ∈ {p : ℝ × ℝ | p.1 * p.2 = 0} ∧
    (∀ (l : ℝ), ∀ p ∈ {p : ℝ × ℝ | p.1 * p.2 = 0}, l • p ∈ {p : ℝ × ℝ | p.1 * p.2 = 0}) ∧
    ((1, 0) : ℝ × ℝ) + (0, 1) = (1, 1) ∧ (1 * 1 : ℝ) = 1 ∧ (1 : ℝ) ≠ 0 ∧ ¬ Podprostor {p : ℝ × ℝ | p.1 * p.2 = 0} ∧
    (∃ S T : Submodule ℝ (ℝ × ℝ), ¬ Podprostor ((S : Set (ℝ × ℝ)) ∪ T)) ∧
    ∀ {V : Type} [AddCommGroup V] [Module ℝ V] (U W : Set V), Podprostor U → Podprostor W → Podprostor (U ∩ W) := by
  have hn : ¬ Podprostor {p : ℝ × ℝ | p.1 * p.2 = 0} := by
    intro h
    have h1 := ((merilo _).1.mp h).2.1 (1, 0) (by change (1 : ℝ) * 0 = 0; norm_num) (0, 1) (by change (0 : ℝ) * 1 = 0; norm_num)
    have h2 : ((1 : ℝ) + 0) * (0 + 1) = 0 := h1
    norm_num at h2
  refine ⟨by change (0 : ℝ) * 0 = 0; norm_num, fun l p hp => ?_, by simp, by norm_num, one_ne_zero, hn,
    ⟨LinearMap.ker (LinearMap.fst ℝ ℝ ℝ), LinearMap.ker (LinearMap.snd ℝ ℝ ℝ), ?_⟩, ?_⟩
  · have h : p.1 * p.2 = 0 := hp
    change (l * p.1) * (l * p.2) = 0
    linear_combination l ^ 2 * h
  · convert hn using 2
    ext p; simp
  · rintro V _ _ _ _ ⟨S, rfl⟩ ⟨T, rfl⟩
    exact ⟨S ⊓ T, Submodule.coe_inf⟩

example := unija_osi.2.1 2 (0, 0) (by change (0 : ℝ) * 0 = 0; norm_num)
example := unija_osi.2.2.2.2.2.2.2 (V := ℝ) Set.univ Set.univ ⟨⊤, rfl⟩ ⟨⊤, rfl⟩

/-- Linearna ogrinjača je množica vseh linearnih kombinacij in je podprostor; je tudi najmanjši podprostor z vektorji.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#ogrinjaca
besedilo: »Kaj vse dosežemo z danimi vektorji? Vektor $\alpha_1 v_1 + \alpha_2 v_2 + \ldots + \alpha_k v_k$ je **linearna kombinacija** vektorjev $v_1, \ldots, v_k$. Množica vseh njihovih linearnih kombinacij je **linearna ogrinjača** $\mathcal{L}\{v_1, \ldots, v_k\}$. Ogrinjača je vedno podprostor. Pravimo, da vektorji $v_1, \ldots, v_k$ **napenjajo** $V$, če je $\mathcal{L}\{v_1, \ldots, v_k\} = V$.« -/
theorem ogrinjaca {V : Type*} [AddCommGroup V] [Module ℝ V] {k : ℕ} (v : Fin k → V) :
    (Submodule.span ℝ (Set.range v) : Set V) = {x | ∃ a : Fin k → ℝ, ∑ i, a i • v i = x} ∧
    Podprostor {x | ∃ a : Fin k → ℝ, ∑ i, a i • v i = x} ∧
    (Submodule.span ℝ (Set.range v) = ⊤ ↔ ∀ x, ∃ a : Fin k → ℝ, ∑ i, a i • v i = x) := by
  have h : (Submodule.span ℝ (Set.range v) : Set V) = {x | ∃ a : Fin k → ℝ, ∑ i, a i • v i = x} := by
    ext x; exact Submodule.mem_span_range_iff_exists_fun ℝ
  refine ⟨h, ⟨_, h⟩, ?_⟩
  rw [Submodule.eq_top_iff']
  exact forall_congr' fun x => Submodule.mem_span_range_iff_exists_fun ℝ

/-- Linearna neodvisnost: definicija.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#neodvisnost-1
besedilo: »$$\alpha_1 v_1 + \ldots + \alpha_k v_k = \mathbf{0}$$« -/
theorem neodvisnost_1 {V : Type*} [AddCommGroup V] [Module ℝ V] {k : ℕ} (v : Fin k → V) :
    LinearIndependent ℝ v ↔ ∀ a : Fin k → ℝ, ∑ i, a i • v i = 0 → ∀ i, a i = 0 := Fintype.linearIndependent_iff

example := (neodvisnost_1 (Fin.elim0 : Fin 0 → ℝ)).mp linearIndependent_empty_type Fin.elim0 (by simp)

/-- Odvisni vektorji: vsaj eden je odveč.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#odvisnost
besedilo: »sledi $\alpha_1 = \ldots = \alpha_k = 0$. Če obstaja netrivialna kombinacija, ki da $\mathbf{0}$, so **linearno odvisni**. Takrat je vsaj eden od njih linearna kombinacija ostalih in je »odveč«: ogrinjača se brez njega ne zmanjša.« -/
theorem odvisnost {V : Type*} [AddCommGroup V] [Module ℝ V] {k : ℕ} (v : Fin k → V) :
    (LinearIndependent ℝ v ↔ ∀ a : Fin k → ℝ, ∑ i, a i • v i = 0 → ∀ i, a i = 0) ∧
    (¬ LinearIndependent ℝ v ↔ ∃ a : Fin k → ℝ, ∑ i, a i • v i = 0 ∧ ∃ i, a i ≠ 0) ∧
    (¬ LinearIndependent ℝ v → ∃ i, v i ∈ Submodule.span ℝ (v '' (Set.univ \ {i})) ∧
      Submodule.span ℝ (v '' (Set.univ \ {i})) = Submodule.span ℝ (Set.range v)) := by
  refine ⟨Fintype.linearIndependent_iff, Fintype.not_linearIndependent_iff, fun h => ?_⟩
  rw [linearIndependent_iff_notMem_span] at h
  push Not at h
  obtain ⟨i, hi⟩ := h
  refine ⟨i, hi, le_antisymm (Submodule.span_mono (Set.image_subset_range _ _)) ?_⟩
  rw [Submodule.span_le]
  rintro _ ⟨j, rfl⟩
  by_cases hj : j = i
  · rw [hj]; exact hi
  · exact Submodule.subset_span ⟨j, ⟨Set.mem_univ j, hj⟩, rfl⟩

example := (odvisnost (fun _ : Fin 1 => (0 : ℝ))).2.2 (by
  rw [Fintype.not_linearIndependent_iff]; exact ⟨fun _ => 1, by simp, 0, one_ne_zero⟩)

/-- Pomožno: neodvisnost stolpcev.
pomozno -/
theorem stolpci {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) :
    LinearIndependent ℝ A.col ↔ ∀ a, A *ᵥ a = 0 → a = 0 := by
  have h : ∀ a, A *ᵥ a = ∑ j, a j • A.col j := fun a => by
    ext i; simp [Matrix.mulVec, dotProduct, Matrix.col, Finset.sum_apply, mul_comm]
  rw [Fintype.linearIndependent_iff]
  simp only [h, funext_iff, Pi.zero_apply]

/-- Preverjanje neodvisnosti s homogenim sistemom in determinanto.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#preverjanje
besedilo: »Neodvisnost preverjaš s homogenim sistemom. Vektorje zapišeš kot stolpce matrike $A$ in rešiš $A\boldsymbol{\alpha} = \mathbf{0}$. Če ima sistem le trivialno rešitev, so neodvisni. Za $n$ vektorjev v $\mathbb{R}^n$ je to isto kot $\det A \neq 0$.« -/
theorem preverjanje {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (B : Matrix (Fin n) (Fin n) ℝ) :
    (LinearIndependent ℝ A.col ↔ ∀ a, A *ᵥ a = 0 → a = 0) ∧ (LinearIndependent ℝ B.col ↔ B.det ≠ 0) :=
  ⟨stolpci A, by rw [Matrix.linearIndependent_col_iff_isUnit, Matrix.isUnit_iff_isUnit_det, isUnit_iff_ne_zero]⟩

example := (preverjanje (1 : Matrix (Fin 2) (Fin 2) ℝ) 1).1.mp ((stolpci 1).mpr fun a h => by simpa using h) 0 (by simp)

/-- Dva vektorja sta odvisna natanko takrat, ko sta vzporedna (eden je večkratnik drugega); trije natanko takrat, ko ležijo v isti ravnini skozi izhodišče.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#geometrijska-slika
besedilo: »Geometrijska slika v $\mathbb{R}^3$: dva vektorja sta odvisna natanko takrat, ko sta vzporedna. Trije vektorji so odvisni natanko takrat, ko ležijo v isti ravnini skozi izhodišče.« -/
theorem geometrijska_slika (u v w : Fin 3 → ℝ) :
    (¬ LinearIndependent ℝ ![u, v] ↔ u = 0 ∨ ∃ t : ℝ, v = t • u) ∧
    (¬ LinearIndependent ℝ ![u, v, w] ↔ Module.finrank ℝ (Submodule.span ℝ (Set.range ![u, v, w])) ≤ 2) := by
  constructor
  · rcases eq_or_ne u 0 with rfl | hu
    · simp only [true_or, iff_true]
      exact fun h => h.ne_zero 0 rfl
    · rw [LinearIndependent.pair_iff' hu]
      push Not
      exact ⟨fun ⟨a, ha⟩ => Or.inr ⟨a, ha.symm⟩, fun h => ⟨(h.resolve_left hu).choose, (h.resolve_left hu).choose_spec.symm⟩⟩
  · rw [linearIndependent_iff_card_eq_finrank_span, Fintype.card_fin]
    have := finrank_range_le_card (R := ℝ) ![u, v, w]
    rw [Fintype.card_fin] at this
    unfold Set.finrank at *
    omega

/-- Pomožno: enoličen zapis v bazi.
pomozno -/
theorem zapis_v_bazi {V : Type*} [AddCommGroup V] [Module ℝ V] {n : ℕ} (b : Module.Basis (Fin n) ℝ V) (v : V) :
    ∃! a : Fin n → ℝ, v = ∑ i, a i • b i := by
  refine ⟨fun i => b.repr v i, (b.sum_repr v).symm, fun a ha => ?_⟩
  funext i; rw [ha]; simp [Finsupp.single_apply]

/-- Zapis vektorja v bazi.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#zapis-v-bazi
besedilo: »$$v = \alpha_1 b_1 + \ldots + \alpha_n b_n.$$« -/
theorem zapis {V : Type*} [AddCommGroup V] [Module ℝ V] {n : ℕ} (b : Module.Basis (Fin n) ℝ V) (v : V) :
    ∃! a : Fin n → ℝ, v = ∑ i, a i • b i := zapis_v_bazi b v

/-- Standardna baza prostora ℝ₂[x].
pomozno -/
theorem standardna_polinomi : LinearIndependent ℝ ![(1 : Polynomial ℝ), Polynomial.X, Polynomial.X ^ 2] ∧
    Submodule.span ℝ {(1 : Polynomial ℝ), Polynomial.X, Polynomial.X ^ 2} = Polynomial.degreeLE ℝ 2 := by
  constructor
  · rw [neodvisni_3]
    intro a b c h
    have h2 := (primerjava a b c 0 0 0 0 0).mp (by
      simp only [Polynomial.smul_eq_C_mul, mul_one] at h
      simp only [Polynomial.C_0, zero_mul, add_zero]; exact h)
    exact ⟨h2.1, h2.2.1, h2.2.2.1⟩
  · ext p
    rw [Submodule.mem_span_triple, zapis_2]
    simp only [Polynomial.smul_eq_C_mul, mul_one, eq_comm]

/-- Koordinate: napenjanje da obstoj, neodvisnost enoličnost; standardni bazi.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#koordinate
besedilo: »Števila $(\alpha_1, \ldots, \alpha_n)$ so **koordinate** vektorja $v$ glede na bazo. Napenjanje zagotovi, da zapis obstaja, neodvisnost pa, da je en sam. **Standardna baza** prostora $\mathbb{R}^3$ je $e_1 = (1,0,0)$, $e_2 = (0,1,0)$, $e_3 = (0,0,1)$. Standardna baza prostora $\mathbb{R}_2[x]$ je $1, x, x^2$.« -/
theorem koordinate {V : Type*} [AddCommGroup V] [Module ℝ V] {n : ℕ} (b : Fin n → V) :
    (Submodule.span ℝ (Set.range b) = ⊤ → ∀ v, ∃ a : Fin n → ℝ, v = ∑ i, a i • b i) ∧
    (LinearIndependent ℝ b → ∀ a c : Fin n → ℝ, ∑ i, a i • b i = ∑ i, c i • b i → a = c) ∧
    (∀ v : Fin 3 → ℝ, ∃! a : Fin 3 → ℝ, v = a 0 • ![1, 0, 0] + a 1 • ![0, 1, 0] + a 2 • ![0, 0, 1]) ∧
    LinearIndependent ℝ ![(1 : Polynomial ℝ), Polynomial.X, Polynomial.X ^ 2] ∧
    Submodule.span ℝ {(1 : Polynomial ℝ), Polynomial.X, Polynomial.X ^ 2} = Polynomial.degreeLE ℝ 2 := by
  refine ⟨fun h v => ?_, fun h a c hac => ?_, fun v => ⟨v, ?_, fun a ha => ?_⟩, standardna_polinomi⟩
  · obtain ⟨a, ha⟩ := (ogrinjaca b).2.2.mp h v; exact ⟨a, ha.symm⟩
  · have h1 : ∑ i, (a i - c i) • b i = 0 := by simp only [sub_smul, Finset.sum_sub_distrib, hac, sub_self]
    funext i; exact sub_eq_zero.mp (Fintype.linearIndependent_iff.mp h _ h1 i)
  · ext i; fin_cases i <;> simp
  · rw [ha]; ext i; fin_cases i <;> simp

example := (koordinate (fun _ : Fin 1 => (1 : ℝ))).1 (by rw [Set.range_const]; exact Ideal.span_singleton_one)
example := (koordinate (fun _ : Fin 1 => (1 : ℝ))).2.1 (by rw [Fintype.linearIndependent_iff]; intro g h i; simpa [Subsingleton.elim i 0] using h)
  1 1 rfl

/-- Dimenzija je dobro določena; dimenzije prostorov iz tabele.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#dimenzija
besedilo: »vse imajo **enako število elementov**. To število je **dimenzija** $\dim V$. Velja $\dim \mathbb{R}^n = n$, $\dim \mathbb{R}_n[x] = n + 1$ in $\dim \mathbb{R}^{m \times n} = mn$.« -/
theorem dimenzija {V : Type*} [AddCommGroup V] [Module ℝ V] {k l : ℕ} (b : Module.Basis (Fin k) ℝ V)
    (c : Module.Basis (Fin l) ℝ V) : k = l ∧ Module.finrank ℝ V = k ∧ (∀ n : ℕ, Module.finrank ℝ (Fin n → ℝ) = n) ∧
    (∀ n : ℕ, Module.finrank ℝ (Polynomial.degreeLE ℝ n) = n + 1) ∧
    ∀ m n : ℕ, Module.finrank ℝ (Matrix (Fin m) (Fin n) ℝ) = m * n := by
  have h1 := Module.finrank_eq_card_basis b
  have h2 := Module.finrank_eq_card_basis c
  rw [Fintype.card_fin] at h1 h2
  refine ⟨h1.symm.trans h2, h1, fun n => Module.finrank_fin_fun ℝ, fun n => (polinomi n).2, fun m n => ?_⟩
  simp [Module.finrank_matrix]

/-- Pomožno: več vektorjev od dimenzije je odvisnih, n neodvisnih je baza.
pomozno -/
theorem dejstvi {V : Type*} [AddCommGroup V] [Module ℝ V] [Module.Finite ℝ V] {k : ℕ} (v : Fin k → V) :
    (Module.finrank ℝ V < k → ¬ LinearIndependent ℝ v) ∧
    (k = Module.finrank ℝ V → LinearIndependent ℝ v → Submodule.span ℝ (Set.range v) = ⊤) := by
  refine ⟨fun h hv => ?_, fun h hv => ?_⟩
  · have := hv.fintype_card_le_finrank; rw [Fintype.card_fin] at this; omega
  · refine Submodule.eq_top_of_finrank_eq ?_
    rw [finrank_span_eq_card hv, Fintype.card_fin, h]

/-- Dejstvi o prostoru dimenzije n.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#dejstvi
besedilo: »Več kot $n$ vektorjev je vedno linearno odvisnih. Natanko $n$ linearno neodvisnih vektorjev je že baza.« -/
theorem dejstvi_n {V : Type*} [AddCommGroup V] [Module ℝ V] [Module.Finite ℝ V] {k n : ℕ} (hn : Module.finrank ℝ V = n)
    (v : Fin k → V) : (n < k → ¬ LinearIndependent ℝ v) ∧
    (k = n → LinearIndependent ℝ v → Submodule.span ℝ (Set.range v) = ⊤) := by
  subst hn; exact dejstvi v

example := (dejstvi_n (Module.finrank_fin_fun ℝ (n := 1)) (0 : Fin 2 → Fin 1 → ℝ)).1 (by norm_num)
example := (dejstvi_n (Module.finrank_fin_fun ℝ (n := 2)) (fun i => (Pi.basisFun ℝ (Fin 2)) i)).2 rfl
  (Pi.basisFun ℝ (Fin 2)).linearIndependent

/-- Dva vektorja ne napenjata ℝ³, štirje so odvisni.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#dva-in-stirje
besedilo: »Oboje ne. Dva vektorja napenjata največ ravnino, ker je $\dim \mathcal{L}\{v_1, v_2\} \le 2 < 3$. Štirje vektorji v prostoru dimenzije $3$ so vedno odvisni, ker jih je več kot $\dim \mathbb{R}^3$. Homogeni sistem s tremi enačbami in štirimi neznankami ima vedno prosto spremenljivko.« -/
theorem dva_in_stirje : (∀ v : Fin 2 → Fin 3 → ℝ, Module.finrank ℝ (Submodule.span ℝ (Set.range v)) ≤ 2 ∧
      Submodule.span ℝ (Set.range v) ≠ ⊤) ∧ (2 < 3) ∧ (∀ v : Fin 4 → Fin 3 → ℝ, ¬ LinearIndependent ℝ v) ∧
    ∀ A : Matrix (Fin 3) (Fin 4) ℝ, ∃ x, x ≠ 0 ∧ A *ᵥ x = 0 := by
  have h4 : ∀ v : Fin 4 → Fin 3 → ℝ, ¬ LinearIndependent ℝ v := fun v =>
    (dejstvi v).1 (by rw [Module.finrank_fin_fun]; norm_num)
  refine ⟨fun v => ?_, by norm_num, h4, fun A => ?_⟩
  · have h : Module.finrank ℝ (Submodule.span ℝ (Set.range v)) ≤ 2 := by
      have h0 := finrank_range_le_card (R := ℝ) v
      rwa [Fintype.card_fin] at h0
    refine ⟨h, fun h1 => ?_⟩
    rw [h1, finrank_top, Module.finrank_fin_fun] at h; norm_num at h
  · have h := h4 A.col
    rw [stolpci] at h
    push Not at h
    obtain ⟨x, h1, h2⟩ := h
    exact ⟨x, h2, h1⟩

/-! ## Primer 1 -/

/-- Množica U iz Primera 1. -/
def U1 : Set (ℝ × ℝ × ℝ) := {p | p.1 - 2 * p.2.1 + p.2.2 = 0}

/-- Množica W iz Primera 1. -/
def W1 : Set (ℝ × ℝ × ℝ) := {p | p.1 - 2 * p.2.1 + p.2.2 = 1}

/-- Primer 1, ničelni vektor je v U.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#primer-1-nicla
besedilo: »Za $U$: $\mathbf{0} = (0,0,0)$ izpolni $0 - 0 + 0 = 0$, torej $\mathbf{0} \in U$.« -/
theorem primer1_nicla : (0 - 0 + 0 : ℝ) = 0 ∧ ((0, 0, 0) : ℝ × ℝ × ℝ) ∈ U1 := by
  refine ⟨by norm_num, ?_⟩
  change (0 : ℝ) - 2 * 0 + 0 = 0; norm_num

/-- Primer 1, zaprtost.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#primer-1-zaprtost
besedilo: »Za $\alpha u + \beta v$ dobimo $(\alpha x_1 + \beta x_2) - 2(\alpha y_1 + \beta y_2) + (\alpha z_1 + \beta z_2) = \alpha(x_1 - 2y_1 + z_1) + \beta(x_2 - 2y_2 + z_2) = \alpha \cdot 0 + \beta \cdot 0 = 0$« -/
theorem primer1_zaprtost (a b x1 y1 z1 x2 y2 z2 : ℝ) (hu : ((x1, y1, z1) : ℝ × ℝ × ℝ) ∈ U1)
    (hv : ((x2, y2, z2) : ℝ × ℝ × ℝ) ∈ U1) :
    (a * x1 + b * x2) - 2 * (a * y1 + b * y2) + (a * z1 + b * z2) =
      a * (x1 - 2 * y1 + z1) + b * (x2 - 2 * y2 + z2) ∧
    a * (x1 - 2 * y1 + z1) + b * (x2 - 2 * y2 + z2) = a * 0 + b * 0 ∧ a * 0 + b * 0 = 0 := by
  have hu' : x1 - 2 * y1 + z1 = 0 := hu
  have hv' : x2 - 2 * y2 + z2 = 0 := hv
  exact ⟨by ring, by rw [hu', hv'], by ring⟩

example := primer1_zaprtost 1 1 0 0 0 0 0 0 primer1_nicla.2 primer1_nicla.2

/-- Pomožno: U1 je podprostor.
pomozno -/
theorem U1_podprostor : Podprostor U1 := by
  refine (merilo _).2.mpr ⟨primer1_nicla.2, ?_⟩
  rintro ⟨x1, y1, z1⟩ hu ⟨x2, y2, z2⟩ hv a b
  obtain ⟨h1, h2, h3⟩ := primer1_zaprtost a b x1 y1 z1 x2 y2 z2 hu hv
  exact h1.trans (h2.trans h3)

/-- Primer 1, U je podprostor.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#primer-1-podprostor
besedilo: »Torej $\alpha u + \beta v \in U$ in $U$ je podprostor.« -/
theorem primer1_podprostor : (∀ u ∈ U1, ∀ v ∈ U1, ∀ a b : ℝ, a • u + b • v ∈ U1) ∧ Podprostor U1 :=
  ⟨((merilo _).2.mp U1_podprostor).2, U1_podprostor⟩

example := primer1_podprostor.1 0 primer1_nicla.2 0 primer1_nicla.2 1 1

/-- Primer 1, W ne vsebuje ničelnega vektorja.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#primer-1-w
besedilo: »Za $W$: vstavimo $\mathbf{0}$ in dobimo $0 \neq 1$, zato $\mathbf{0} \notin W$.« -/
theorem primer1_w : (0 - 2 * 0 + 0 : ℝ) = 0 ∧ (0 : ℝ) ≠ 1 ∧ (0 : ℝ × ℝ × ℝ) ∉ W1 := by
  refine ⟨by norm_num, by norm_num, fun h => ?_⟩
  have h' : (0 : ℝ) - 2 * 0 + 0 = 1 := h
  norm_num at h'

/-- Primer 1, odgovor.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#primer-1-odgovor
besedilo: »Odgovor: $U$ je podprostor, $W$ ni. $W$ je ravnina, vzporedna $U$, ki ne gre skozi izhodišče.« -/
theorem primer1_odgovor : Podprostor U1 ∧ ¬ Podprostor W1 ∧ (∀ p, p ∈ W1 ↔ p - (1, 0, 0) ∈ U1) ∧
    (0 : ℝ × ℝ × ℝ) ∉ W1 := by
  refine ⟨U1_podprostor, brez_nicle primer1_w.2.2, fun p => ?_, primer1_w.2.2⟩
  change p.1 - 2 * p.2.1 + p.2.2 = 1 ↔ (p.1 - 1) - 2 * (p.2.1 - 0) + (p.2.2 - 0) = 0
  constructor <;> intro h <;> linarith

/-! ## Primer 2 -/

/-- Pomožno: trije vektorji v ℝ³ in determinanta.
pomozno -/
theorem trije_det (v : Fin 3 → Fin 3 → ℝ) : LinearIndependent ℝ v ↔ (Matrix.of v).det ≠ 0 := by
  have := (preverjanje (0 : Matrix (Fin 3) (Fin 3) ℝ) (Matrix.of v)ᵀ).2
  rw [Matrix.det_transpose] at this
  exact this

/-- Merilo z determinanto (vektorji so stolpci).
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#primer-2-formula
besedilo: »Trije vektorji v $\mathbb{R}^3$ so neodvisni $\iff \det\begin{bmatrix} v_1 & v_2 & v_3 \end{bmatrix} \neq 0$.« -/
theorem primer2_formula (v : Fin 3 → Fin 3 → ℝ) : LinearIndependent ℝ v ↔ (Matrix.of v)ᵀ.det ≠ 0 := by
  rw [Matrix.det_transpose]; exact trije_det v

/-- Vektorji iz Primera 2. -/
def d1 : Fin 3 → ℝ := ![1, 2, 1]
/-- Drugi vektor. -/
def d2 : Fin 3 → ℝ := ![2, 1, 0]
/-- Tretji vektor. -/
def d3 : Fin 3 → ℝ := ![1, -1, -1]

/-- Primer 2, razvoj determinante.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#primer-2-razvoj
besedilo: »Razvoj po prvi vrstici: $1 \cdot (-1 - 0) - 2 \cdot (-2 - 0) + 1 \cdot (-2 - 1)$.« -/
theorem primer2_razvoj : det !![1, 2, 1; 2, 1, 0; 1, -1, (-1 : ℝ)] = 1 * (-1 - 0) - 2 * (-2 - 0) + 1 * (-2 - 1) := by
  simp [Matrix.det_fin_three]; norm_num

/-- Primer 2, determinanta je nič.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#primer-2-nic
besedilo: »To je $-1 + 4 - 3 = 0$, zato so vektorji linearno odvisni.« -/
theorem primer2_nic : (-1 + 4 - 3 : ℝ) = 0 ∧ det !![1, 2, 1; 2, 1, 0; 1, -1, (-1 : ℝ)] = -1 + 4 - 3 ∧
    ¬ LinearIndependent ℝ ![d1, d2, d3] := by
  have h : det !![1, 2, 1; 2, 1, 0; 1, -1, (-1 : ℝ)] = -1 + 4 - 3 := by rw [primer2_razvoj]; norm_num
  refine ⟨by norm_num, h, ?_⟩
  rw [trije_det]
  have h2 : Matrix.of ![d1, d2, d3] = !![1, 2, 1; 2, 1, 0; 1, -1, (-1 : ℝ)] := by
    ext i j; fin_cases i <;> fin_cases j <;> rfl
  rw [h2, h]; norm_num

/-- Primer 2, zveza.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#primer-2-zveza
besedilo: »Iščemo zvezo. Opazimo $v_2 - v_1 = (2 - 1,\ 1 - 2,\ 0 - 1) = (1, -1, -1) = v_3$.« -/
theorem primer2_zveza : d2 - d1 = ![2 - 1, 1 - 2, 0 - 1] ∧ ![2 - 1, 1 - 2, 0 - 1] = ![1, -1, (-1 : ℝ)] ∧
    d2 - d1 = d3 := by
  refine ⟨?_, by norm_num, ?_⟩ <;> ext i <;> fin_cases i <;> norm_num [d1, d2, d3]

/-- Primer 2, odgovor.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#primer-2-odgovor
besedilo: »Odgovor: vektorji so odvisni, velja $v_1 - v_2 + v_3 = \mathbf{0}$. Noben par ni vzporeden, a vsi trije ležijo v isti ravnini, zato je $\dim \mathcal{L}\{v_1, v_2, v_3\} = 2$. Dron s temi ukazi ostane v eni ravnini in ne doseže vsake točke nad igriščem.« -/
theorem primer2_odgovor : ¬ LinearIndependent ℝ ![d1, d2, d3] ∧ d1 - d2 + d3 = 0 ∧ LinearIndependent ℝ ![d1, d2] ∧
    LinearIndependent ℝ ![d1, d3] ∧ LinearIndependent ℝ ![d2, d3] ∧
    Module.finrank ℝ (Submodule.span ℝ {d1, d2, d3}) = 2 ∧ ∃ x, x ∉ Submodule.span ℝ {d1, d2, d3} := by
  have h12 : LinearIndependent ℝ ![d1, d2] := by
    rw [LinearIndependent.pair_iff]; intro s t h
    have h0 := congrFun h 0; have h2 := congrFun h 2
    norm_num [d1, d2] at h0 h2; constructor <;> linarith
  have h13 : LinearIndependent ℝ ![d1, d3] := by
    rw [LinearIndependent.pair_iff]; intro s t h
    have h0 := congrFun h 0; have h1 := congrFun h 1
    norm_num [d1, d3] at h0 h1; constructor <;> linarith
  have h23 : LinearIndependent ℝ ![d2, d3] := by
    rw [LinearIndependent.pair_iff]; intro s t h
    have h0 := congrFun h 0; have h2 := congrFun h 2
    norm_num [d2, d3] at h0 h2; constructor <;> linarith
  have hs : Submodule.span ℝ {d1, d2, d3} = Submodule.span ℝ {d1, d2} := by
    apply le_antisymm
    · rw [Submodule.span_le]
      rintro x (rfl | rfl | rfl)
      · exact Submodule.subset_span (by simp)
      · exact Submodule.subset_span (by simp)
      · rw [← primer2_zveza.2.2]
        exact Submodule.sub_mem _ (Submodule.subset_span (by simp)) (Submodule.subset_span (by simp))
    · exact Submodule.span_mono (by intro x hx; rcases hx with rfl | rfl <;> simp)
  have hd : Module.finrank ℝ (Submodule.span ℝ {d1, d2, d3}) = 2 := by rw [hs]; exact dim_2 h12
  refine ⟨primer2_nic.2.2, by rw [← primer2_zveza.2.2]; abel, h12, h13, h23, hd, ?_⟩
  by_contra hx
  push Not at hx
  rw [Submodule.eq_top_iff'.mpr hx, finrank_top, Module.finrank_fin_fun] at hd
  norm_num at hd

/-! ## Primer 3 -/

/-- Podprostor U iz Primera 3. -/
def U3 : Set (Fin 4 → ℝ) := {v | v 0 + v 1 - v 2 = 0 ∧ v 1 - 2 * v 2 + v 3 = 0}

/-- Prvi vektor baze. -/
def e1 : Fin 4 → ℝ := ![-1, 2, 1, 0]
/-- Drugi vektor baze. -/
def e2 : Fin 4 → ℝ := ![1, -1, 0, 1]

/-- Primer 3, y.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#primer-3-y
besedilo: »Iz druge enačbe: $y = 2z - w$.« -/
theorem primer3_y (y z w : ℝ) : y - 2 * z + w = 0 ↔ y = 2 * z - w := by constructor <;> intro h <;> linarith

/-- Primer 3, x.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#primer-3-x
besedilo: »Iz prve: $x = z - y = z - (2z - w) = -z + w$.« -/
theorem primer3_x (x y z w : ℝ) (hy : y = 2 * z - w) : (x + y - z = 0 ↔ x = z - y) ∧ z - y = z - (2 * z - w) ∧
    z - (2 * z - w) = -z + w := by
  subst hy; refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, rfl, by ring⟩

example := primer3_x 0 1 1 1 (by norm_num)

/-- Primer 3, splošna rešitev.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#primer-3-splosna
besedilo: »Splošna rešitev: $(x, y, z, w) = z\,(-1, 2, 1, 0) + w\,(1, -1, 0, 1)$.« -/
theorem primer3_splosna (x y z w : ℝ) : ![x, y, z, w] ∈ U3 ↔ ![x, y, z, w] = z • ![-1, 2, 1, 0] + w • ![1, -1, 0, 1] := by
  change (x + y - z = 0 ∧ y - 2 * z + w = 0) ↔ _
  constructor
  · rintro ⟨h, k⟩
    ext i; fin_cases i <;> simp <;> linarith
  · intro h
    have h0 := congrFun h 0; have h1 := congrFun h 1
    simp at h0 h1; constructor <;> linarith

/-- Pomožno: baza U3.
pomozno -/
theorem U3_baza : LinearIndependent ℝ ![e1, e2] ∧ (Submodule.span ℝ {e1, e2} : Set (Fin 4 → ℝ)) = U3 := by
  constructor
  · rw [LinearIndependent.pair_iff]; intro s t h
    have h2 := congrFun h 2; have h3 := congrFun h 3
    simp [e1, e2] at h2 h3; exact ⟨h2, h3⟩
  · ext v
    have hv : v = ![v 0, v 1, v 2, v 3] := by ext i; fin_cases i <;> rfl
    rw [SetLike.mem_coe, Submodule.mem_span_pair]
    constructor
    · rintro ⟨a, b, rfl⟩
      constructor <;> simp [e1, e2] <;> ring
    · intro h
      refine ⟨v 2, v 3, ?_⟩
      rw [hv] at h
      have := (primer3_splosna _ _ _ _).mp h
      rw [← hv] at this; exact this.symm

/-- Primer 3, vektorja napenjata U in sta neodvisna.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#primer-3-baza
besedilo: »Vektorja $b_1 = (-1, 2, 1, 0)$ in $b_2 = (1, -1, 0, 1)$ napenjata $U$. Neodvisna sta: iz $\alpha b_1 + \beta b_2 = \mathbf{0}$ tretja komponenta da $\alpha = 0$, četrta pa $\beta = 0$.« -/
theorem primer3_baza : (Submodule.span ℝ {e1, e2} : Set (Fin 4 → ℝ)) = U3 ∧
    (∀ a b : ℝ, (a • e1 + b • e2) 2 = a ∧ (a • e1 + b • e2) 3 = b) ∧ LinearIndependent ℝ ![e1, e2] := by
  refine ⟨U3_baza.2, fun a b => ?_, U3_baza.1⟩
  simp [e1, e2]

/-- Primer 3, preizkus.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#primer-3-preizkus
besedilo: »Preizkus za $b_1$: $-1 + 2 - 1 = 0$ in $2 - 2 + 0 = 0$. Za $b_2$: $1 - 1 - 0 = 0$ in $-1 - 0 + 1 = 0$.« -/
theorem primer3_preizkus : (-1 + 2 - 1 : ℝ) = 0 ∧ (2 - 2 + 0 : ℝ) = 0 ∧ (1 - 1 - 0 : ℝ) = 0 ∧ (-1 - 0 + 1 : ℝ) = 0 ∧
    e1 ∈ U3 ∧ e2 ∈ U3 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, ?_, ?_⟩ <;> constructor <;> norm_num [e1, e2]

/-- Primer 3, odgovor.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#primer-3-odgovor
besedilo: »Odgovor: baza je $\{(-1, 2, 1, 0),\ (1, -1, 0, 1)\}$, $\dim U = 2$. Vektorji imajo sicer $4$ komponente, a $U$ je »ravnina« v $\mathbb{R}^4$.« -/
theorem primer3_odgovor : LinearIndependent ℝ ![e1, e2] ∧ (Submodule.span ℝ {e1, e2} : Set (Fin 4 → ℝ)) = U3 ∧
    Module.finrank ℝ (Submodule.span ℝ {e1, e2}) = 2 := ⟨U3_baza.1, U3_baza.2, dim_2 U3_baza.1⟩

/-! ## Primer 4 -/

/-- Polinom 1 + x. -/
noncomputable def p1 : Polynomial ℝ := 1 + Polynomial.X
/-- Polinom x + x². -/
noncomputable def p2 : Polynomial ℝ := Polynomial.X + Polynomial.X ^ 2
/-- Polinom 1 + x². -/
noncomputable def p3 : Polynomial ℝ := 1 + Polynomial.X ^ 2

/-- Pomožno: kombinacija po koeficientih.
pomozno -/
theorem kombinacija (a b c c0 c1 c2 : ℝ) : a • p1 + b • p2 + c • p3 =
    Polynomial.C c0 + Polynomial.C c1 * Polynomial.X + Polynomial.C c2 * Polynomial.X ^ 2 ↔
      (a + c = c0 ∧ a + b = c1 ∧ b + c = c2) := by
  have h := primerjava (a + c) (a + b) (b + c) 0 c0 c1 c2 0
  simp only [Polynomial.C_0, zero_mul, add_zero, and_true] at h
  rw [← h]
  have : a • p1 + b • p2 + c • p3 = Polynomial.C (a + c) + Polynomial.C (a + b) * Polynomial.X +
      Polynomial.C (b + c) * Polynomial.X ^ 2 := by
    simp only [p1, p2, p3, Polynomial.smul_eq_C_mul, Polynomial.C_add]; ring
  rw [this]

/-- Pomožno: p₁, p₂, p₃ so baza ℝ₂[x].
pomozno -/
theorem polinomska_baza : LinearIndependent ℝ ![p1, p2, p3] ∧ Submodule.span ℝ {p1, p2, p3} = Polynomial.degreeLE ℝ 2 := by
  constructor
  · rw [neodvisni_3]; intro a b c h
    have := (kombinacija a b c 0 0 0).mp (by rw [h]; simp)
    obtain ⟨h1, h2, h3⟩ := this
    refine ⟨?_, ?_, ?_⟩ <;> linarith
  · ext p
    rw [Submodule.mem_span_triple, zapis_2]
    constructor
    · rintro ⟨a, b, c, rfl⟩
      exact ⟨a + c, a + b, b + c, (kombinacija _ _ _ _ _ _).mpr ⟨rfl, rfl, rfl⟩⟩
    · rintro ⟨c0, c1, c2, rfl⟩
      exact ⟨(c0 + c1 - c2) / 2, (c1 + c2 - c0) / 2, (c0 + c2 - c1) / 2, (kombinacija _ _ _ _ _ _).mpr
        ⟨by ring, by ring, by ring⟩⟩

/-- Primer 4, determinanta.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#primer-4-det
besedilo: »$\det\begin{bmatrix} 1 & 1 & 0 \\ 0 & 1 & 1 \\ 1 & 0 & 1 \end{bmatrix} = 1 \cdot (1 - 0) - 1 \cdot (0 - 1) + 0 = 2 \neq 0$, torej so neodvisni.« -/
theorem primer4_det : det !![1, 1, 0; 0, 1, 1; 1, 0, (1 : ℝ)] = 1 * (1 - 0) - 1 * (0 - 1) + 0 ∧
    (1 * (1 - 0) - 1 * (0 - 1) + 0 : ℝ) = 2 ∧ (2 : ℝ) ≠ 0 ∧ LinearIndependent ℝ ![p1, p2, p3] := by
  refine ⟨?_, by norm_num, by norm_num, polinomska_baza.1⟩
  simp [Matrix.det_fin_three]

/-- Primer 4, tvorijo bazo.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#primer-4-baza
besedilo: »Ker so trije in $\dim \mathbb{R}_2[x] = 3$, tvorijo bazo.« -/
theorem primer4_baza : Module.finrank ℝ (Polynomial.degreeLE ℝ 2) = 3 ∧ LinearIndependent ℝ ![p1, p2, p3] ∧
    Submodule.span ℝ {p1, p2, p3} = Polynomial.degreeLE ℝ 2 := ⟨(polinomi 2).2, polinomska_baza⟩

/-- Pomožno: q = 2 + 3x + x² po koeficientih.
pomozno -/
theorem q_zapis : (2 + 3 * Polynomial.X + Polynomial.X ^ 2 : Polynomial ℝ) =
    Polynomial.C 2 + Polynomial.C 3 * Polynomial.X + Polynomial.C 1 * Polynomial.X ^ 2 := by
  rw [Polynomial.C_1, one_mul]; rfl

/-- Primer 4, sistem.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#primer-4-sistem
besedilo: »Iz $a\,p_1 + b\,p_2 + c\,p_3 = q$ primerjamo koeficiente pri $1$, $x$ in $x^2$: $a + c = 2$, $a + b = 3$, $b + c = 1$.« -/
theorem primer4_sistem (a b c : ℝ) : a • p1 + b • p2 + c • p3 = 2 + 3 * Polynomial.X + Polynomial.X ^ 2 ↔
    (a + c = 2 ∧ a + b = 3 ∧ b + c = 1) := by rw [q_zapis, kombinacija]

/-- Primer 4, koordinate.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#primer-4-koordinate
besedilo: »Seštejemo vse tri enačbe: $2(a + b + c) = 6$, torej $a + b + c = 3$. Od tega odštejemo vsako enačbo: $b = 1$, $c = 0$, $a = 2$. Koordinate so $(2, 1, 0)$, res $q = 2p_1 + p_2$.« -/
theorem primer4_koordinate (a b c : ℝ) : ((a + c = 2 ∧ a + b = 3 ∧ b + c = 1) → 2 * (a + b + c) = 6 ∧ a + b + c = 3) ∧
    (a • p1 + b • p2 + c • p3 = 2 + 3 * Polynomial.X + Polynomial.X ^ 2 ↔ (a, b, c) = ((2, 1, 0) : ℝ × ℝ × ℝ)) ∧
    2 + 3 * Polynomial.X + Polynomial.X ^ 2 = (2 : ℝ) • p1 + p2 := by
  refine ⟨fun ⟨h, k, l⟩ => ⟨by linarith, by linarith⟩, ?_, ?_⟩
  · rw [primer4_sistem, Prod.mk.injEq, Prod.mk.injEq]
    constructor
    · rintro ⟨h, k, l⟩; refine ⟨?_, ?_, ?_⟩ <;> linarith
    · rintro ⟨rfl, rfl, rfl⟩; norm_num
  · have := (primer4_sistem 2 1 0).mpr (by norm_num)
    rw [← this, one_smul, zero_smul, add_zero]

example := (primer4_koordinate 2 1 0).1 (by norm_num)

/-! ## Pogoste napake in povzetek -/

/-- Ravnina x − 2y + z = 1 ne vsebuje izhodišča.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#napaka-ravnina
besedilo: »ravnina $x - 2y + z = 1$ ne vsebuje $\mathbf{0}$.« -/
theorem napaka_ravnina : (0 : ℝ × ℝ × ℝ) ∉ W1 ∧ ¬ Podprostor W1 := ⟨primer1_w.2.2, primer1_odgovor.2.1⟩

/-- Presek podprostorov je podprostor, unija pa natanko tedaj, ko je eden vsebovan v drugem.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#unija
besedilo: »Popravek: presek podprostorov je podprostor, unija pa le, če je eden vsebovan v drugem.« -/
theorem unija {V : Type*} [AddCommGroup V] [Module ℝ V] (S T : Submodule ℝ V) :
    Podprostor ((S : Set V) ∩ T) ∧ (Podprostor ((S : Set V) ∪ T) ↔ S ≤ T ∨ T ≤ S) := by
  refine ⟨⟨S ⊓ T, Submodule.coe_inf⟩, ?_⟩
  constructor
  · rintro ⟨W, hW⟩
    by_contra! h
    obtain ⟨⟨x, hx, hx'⟩, ⟨y, hy, hy'⟩⟩ := And.intro (IsConcreteLE.not_le_iff_exists.1 h.1) (IsConcreteLE.not_le_iff_exists.1 h.2)
    have a : x ∈ W := by rw [← SetLike.mem_coe, hW]; exact Or.inl hx
    have b : y ∈ W := by rw [← SetLike.mem_coe, hW]; exact Or.inr hy
    have c := W.add_mem a b
    rw [← SetLike.mem_coe, hW] at c
    rcases c with c | c
    · exact hy' (by simpa using S.sub_mem c hx)
    · exact hx' (by simpa using T.sub_mem c hy)
  · rintro (h | h)
    · exact ⟨T, (Set.union_eq_self_of_subset_left h).symm⟩
    · exact ⟨S, (Set.union_eq_self_of_subset_right h).symm⟩

/-- Pomožno: razsežnost množice rešitev.
pomozno -/
theorem dim_resitev {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) :
    Module.finrank ℝ (LinearMap.ker A.mulVecLin) = n - A.rank := by
  have h := LinearMap.finrank_range_add_finrank_ker A.mulVecLin
  rw [Module.finrank_fin_fun] at h
  have h2 : A.rank = Module.finrank ℝ (LinearMap.range A.mulVecLin) := rfl
  omega

/-- Dimenzija je število vektorjev v bazi, pri množici rešitev število prostih spremenljivk.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#napaka-dimenzija
besedilo: »$\dim U$ je število vektorjev v bazi $U$; pri množici rešitev je to število prostih spremenljivk.« -/
theorem napaka_dimenzija {V : Type*} [AddCommGroup V] [Module ℝ V] (U : Submodule ℝ V) {k : ℕ}
    (b : Module.Basis (Fin k) ℝ U) : Module.finrank ℝ U = k ∧
    ∀ {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ), Module.finrank ℝ (LinearMap.ker A.mulVecLin) = n - A.rank :=
  ⟨by rw [Module.finrank_eq_card_basis b, Fintype.card_fin], dim_resitev⟩

/-- Povzetek: podprostor.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#povzetek-podprostor
besedilo: »Podprostor vsebuje $\mathbf{0}$ in je zaprt za linearne kombinacije. Množica rešitev $A\mathbf{x} = \mathbf{0}$ je podprostor.« -/
theorem povzetek_podprostor {V : Type*} [AddCommGroup V] [Module ℝ V] {m n : ℕ} (U : Set V) (A : Matrix (Fin m) (Fin n) ℝ) :
    (Podprostor U → 0 ∈ U ∧ ∀ u ∈ U, ∀ v ∈ U, ∀ a b : ℝ, a • u + b • v ∈ U) ∧ Podprostor {x | A *ᵥ x = 0} :=
  ⟨(merilo U).2.mp, homogeni_podprostor A⟩

example := (povzetek_podprostor (Set.univ : Set ℝ) (1 : Matrix (Fin 2) (Fin 2) ℝ)).1 ⟨⊤, rfl⟩

/-- Povzetek: dimenzija.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#povzetek-dimenzija
besedilo: »Dimenzija je število vektorjev v bazi: $\dim \mathbb{R}^n = n$, $\dim \mathbb{R}_n[x] = n + 1$. Pri množici rešitev je enaka številu prostih spremenljivk.« -/
theorem povzetek_dimenzija {V : Type*} [AddCommGroup V] [Module ℝ V] {k : ℕ} (b : Module.Basis (Fin k) ℝ V) :
    Module.finrank ℝ V = k ∧ (∀ n : ℕ, Module.finrank ℝ (Fin n → ℝ) = n) ∧
    (∀ n : ℕ, Module.finrank ℝ (Polynomial.degreeLE ℝ n) = n + 1) ∧
    ∀ {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ), Module.finrank ℝ (LinearMap.ker A.mulVecLin) = n - A.rank :=
  ⟨(dimenzija b b).2.1, (dimenzija b b).2.2.1, (dimenzija b b).2.2.2.1, dim_resitev⟩

/-- Za izpit: množica rešitev je podprostor s številom prostih spremenljivk za dimenzijo.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#izpit-resitve
besedilo: »množica rešitev $A\mathbf{x} = \mathbf{0}$ podprostor in da je njena dimenzija število prostih spremenljivk.« -/
theorem izpit_resitve {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) : Podprostor {x | A *ᵥ x = 0} ∧
    ((LinearMap.ker A.mulVecLin : Submodule ℝ (Fin n → ℝ)) : Set (Fin n → ℝ)) = {x | A *ᵥ x = 0} ∧
    Module.finrank ℝ (LinearMap.ker A.mulVecLin) = n - A.rank :=
  ⟨homogeni_podprostor A, by ext x; simp, dim_resitev A⟩

/-! ## Naloga 1 -/

/-- Vektor v₁. -/
def v1 : Fin 4 → ℝ := ![1, 1, 0, 2]
/-- Vektor v₂. -/
def v2 : Fin 4 → ℝ := ![2, 1, 1, 3]
/-- Vektor v₃. -/
def v3 : Fin 4 → ℝ := ![1, -1, 2, 0]
/-- Vektor v₄ s parametrom. -/
def v4 (a : ℝ) : Fin 4 → ℝ := ![1, 2, -1, a]
/-- Vektor b₂. -/
def b2 : Fin 4 → ℝ := ![0, -1, 1, -1]
/-- Vektor (0, 0, 0, 1). -/
def b3 : Fin 4 → ℝ := ![0, 0, 0, 1]

/-- Naloga 1, prvi korak.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#naloga-1-korak-1
besedilo: »$V_2 - 2V_1 = (0, -1, 1, -1)$, $V_3 - V_1 = (0, -2, 2, -2)$, $V_4 - V_1 = (0, 1, -1, a - 2)$« -/
theorem naloga1_korak1 (a : ℝ) : v2 - (2 : ℝ) • v1 = ![0, -1, 1, -1] ∧ v3 - v1 = ![0, -2, 2, -2] ∧
    v4 a - v1 = ![0, 1, -1, a - 2] := by
  refine ⟨?_, ?_, ?_⟩ <;> ext i <;> fin_cases i <;> norm_num [v1, v2, v3, v4]

/-- Naloga 1, drugi korak.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#naloga-1-korak-2
besedilo: »Tretja vrstica je dvakratnik druge, zato po $V_3 - 2V_2$ postane ničelna. Četrti prištejemo drugo: $(0, 0, 0, a - 3)$.« -/
theorem naloga1_korak2 (a : ℝ) : ![0, -2, 2, -2] = (2 : ℝ) • ![0, -1, 1, (-1 : ℝ)] ∧
    ![0, -2, 2, -2] - (2 : ℝ) • ![0, -1, 1, (-1 : ℝ)] = 0 ∧
    ![0, 1, -1, a - 2] + ![0, -1, 1, -1] = ![0, 0, 0, a - 3] := by
  refine ⟨?_, ?_, ?_⟩ <;> ext i <;> fin_cases i <;> norm_num
  ring

/-- Pomožno: zveze med vektorji.
pomozno -/
theorem zveze (a : ℝ) : b2 = v2 - (2 : ℝ) • v1 ∧ v2 = (2 : ℝ) • v1 + b2 ∧ v3 = v1 + (2 : ℝ) • b2 ∧
    v4 a = v1 - b2 + (a - 3) • b3 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ext i <;> fin_cases i <;> norm_num [v1, v2, v3, v4, b2, b3]

/-- Pomožno: neodvisnost baz.
pomozno -/
theorem N1_neodvisni : LinearIndependent ℝ ![v1, b2] ∧ LinearIndependent ℝ ![v1, b2, b3] := by
  constructor
  · rw [LinearIndependent.pair_iff]; intro s t h
    have h0 := congrFun h 0; have h2 := congrFun h 2
    simp [v1, b2] at h0 h2; exact ⟨h0, h2⟩
  · rw [neodvisni_3]; intro s t u h
    have h0 := congrFun h 0; have h2 := congrFun h 2; have h3 := congrFun h 3
    simp [v1, b2, b3] at h0 h2 h3
    subst h0 h2; simpa using h3

/-- Pomožno: ogrinjača pri a = 3.
pomozno -/
theorem N1_a3 : Submodule.span ℝ {v1, v2, v3, v4 3} = Submodule.span ℝ {v1, b2} := by
  obtain ⟨z1, z2, z3, z4⟩ := zveze 3
  have m1 : v1 ∈ Submodule.span ℝ {v1, b2} := Submodule.subset_span (by simp)
  have m2 : b2 ∈ Submodule.span ℝ {v1, b2} := Submodule.subset_span (by simp)
  apply le_antisymm
  · rw [Submodule.span_le]
    rintro x (rfl | rfl | rfl | rfl)
    · exact m1
    · rw [z2]; exact Submodule.add_mem _ (Submodule.smul_mem _ _ m1) m2
    · rw [z3]; exact Submodule.add_mem _ m1 (Submodule.smul_mem _ _ m2)
    · rw [z4, sub_self, zero_smul, add_zero]; exact Submodule.sub_mem _ m1 m2
  · rw [Submodule.span_le]
    rintro x (rfl | rfl)
    · exact Submodule.subset_span (by simp)
    · rw [z1]; exact Submodule.sub_mem _ (Submodule.subset_span (by simp)) (Submodule.smul_mem _ _ (Submodule.subset_span (by simp)))

/-- Pomožno: ogrinjača pri a ≠ 3.
pomozno -/
theorem N1_a (a : ℝ) (ha : a ≠ 3) : Submodule.span ℝ {v1, v2, v3, v4 a} = Submodule.span ℝ {v1, b2, b3} := by
  obtain ⟨z1, z2, z3, z4⟩ := zveze a
  have m1 : v1 ∈ Submodule.span ℝ {v1, b2, b3} := Submodule.subset_span (by simp)
  have m2 : b2 ∈ Submodule.span ℝ {v1, b2, b3} := Submodule.subset_span (by simp)
  have m3 : b3 ∈ Submodule.span ℝ {v1, b2, b3} := Submodule.subset_span (by simp)
  have n1 : v1 ∈ Submodule.span ℝ {v1, v2, v3, v4 a} := Submodule.subset_span (by simp)
  have n2 : b2 ∈ Submodule.span ℝ {v1, v2, v3, v4 a} := by
    rw [z1]; exact Submodule.sub_mem _ (Submodule.subset_span (by simp)) (Submodule.smul_mem _ _ n1)
  have n4 : v4 a ∈ Submodule.span ℝ {v1, v2, v3, v4 a} := Submodule.subset_span (by simp)
  apply le_antisymm
  · rw [Submodule.span_le]
    rintro x (rfl | rfl | rfl | rfl)
    · exact m1
    · rw [z2]; exact Submodule.add_mem _ (Submodule.smul_mem _ _ m1) m2
    · rw [z3]; exact Submodule.add_mem _ m1 (Submodule.smul_mem _ _ m2)
    · rw [z4]; exact Submodule.add_mem _ (Submodule.sub_mem _ m1 m2) (Submodule.smul_mem _ _ m3)
  · rw [Submodule.span_le]
    rintro x (rfl | rfl | rfl)
    · exact n1
    · exact n2
    · have h : b3 = (a - 3)⁻¹ • (v4 a - v1 + b2) := by
        rw [z4, eq_inv_smul_iff₀ (sub_ne_zero.mpr ha)]; abel
      rw [h]; exact Submodule.smul_mem _ _ (Submodule.add_mem _ (Submodule.sub_mem _ n4 n1) n2)

/-- Naloga 1, dimenzija in baza; štirje vektorji so vedno odvisni.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#naloga-1-dimenzija
besedilo: »Če je $a \neq 3$, ostanejo tri neničelne vrstice: $\dim U = 3$, baza je npr. $(1, 1, 0, 2)$, $(0, -1, 1, -1)$, $(0, 0, 0, 1)$. Če je $a = 3$, ostaneta dve: $\dim U = 2$, baza je $b_1 = (1, 1, 0, 2)$, $b_2 = (0, -1, 1, -1)$. V nobenem primeru ni $U = \mathbb{R}^4$ in štirje vektorji so odvisni za vsak $a$.« -/
theorem naloga1_dimenzija (a : ℝ) :
    (a ≠ 3 → Module.finrank ℝ (Submodule.span ℝ {v1, v2, v3, v4 a}) = 3 ∧ LinearIndependent ℝ ![v1, b2, b3] ∧
      Submodule.span ℝ {v1, b2, b3} = Submodule.span ℝ {v1, v2, v3, v4 a}) ∧
    (a = 3 → Module.finrank ℝ (Submodule.span ℝ {v1, v2, v3, v4 a}) = 2 ∧ LinearIndependent ℝ ![v1, b2] ∧
      Submodule.span ℝ {v1, b2} = Submodule.span ℝ {v1, v2, v3, v4 a}) ∧
    Submodule.span ℝ {v1, v2, v3, v4 a} ≠ ⊤ ∧ ¬ LinearIndependent ℝ ![v1, v2, v3, v4 a] := by
  have h1 : a ≠ 3 → Module.finrank ℝ (Submodule.span ℝ {v1, v2, v3, v4 a}) = 3 := fun h => by
    rw [N1_a a h]; exact dim_3 N1_neodvisni.2
  have h2 : a = 3 → Module.finrank ℝ (Submodule.span ℝ {v1, v2, v3, v4 a}) = 2 := by
    rintro rfl; rw [N1_a3]; exact dim_2 N1_neodvisni.1
  refine ⟨fun h => ⟨h1 h, N1_neodvisni.2, (N1_a a h).symm⟩, fun h => ⟨h2 h, N1_neodvisni.1, by rw [h, N1_a3]⟩, fun h => ?_, ?_⟩
  · have h3 : Module.finrank ℝ (Submodule.span ℝ {v1, v2, v3, v4 a}) = 4 := by
      rw [h, finrank_top, Module.finrank_fin_fun]
    by_cases ha : a = 3
    · rw [h2 ha] at h3; norm_num at h3
    · rw [h1 ha] at h3; norm_num at h3
  · rw [Fintype.not_linearIndependent_iff]
    refine ⟨![3, -2, 1, 0], ?_, 0, by simp⟩
    rw [Fin.sum_univ_four]
    ext i; fin_cases i <;> norm_num [v1, v2, v3, v4]

example := (naloga1_dimenzija 0).1 (by norm_num)
example := (naloga1_dimenzija 3).2.1 rfl

/-- Naloga 1, izražava.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#naloga-1-izrazava
besedilo: »Za (b) beremo iz eliminacije. Velja $b_1 = v_1$ in $b_2 = v_2 - 2v_1$. Iz $v_3 - v_1 = 2b_2$ sledi $v_3 = v_1 + 2(v_2 - 2v_1) = -3v_1 + 2v_2$. Pri $a = 3$ je $v_4 - v_1 = -b_2$, torej $v_4 = v_1 - (v_2 - 2v_1) = 3v_1 - v_2$.« -/
theorem naloga1_izrazava : b2 = v2 - (2 : ℝ) • v1 ∧ v3 - v1 = (2 : ℝ) • b2 ∧ v3 = v1 + (2 : ℝ) • (v2 - (2 : ℝ) • v1) ∧
    v1 + (2 : ℝ) • (v2 - (2 : ℝ) • v1) = (-3 : ℝ) • v1 + (2 : ℝ) • v2 ∧ v4 3 - v1 = -b2 ∧
    v4 3 = v1 - (v2 - (2 : ℝ) • v1) ∧ v1 - (v2 - (2 : ℝ) • v1) = (3 : ℝ) • v1 - v2 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> ext i <;> fin_cases i <;> norm_num [v1, v2, v3, v4, b2]

/-- Naloga 1, preizkus.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#naloga-1-preizkus
besedilo: »Preizkus: $-3v_1 + 2v_2 = (-3 + 4,\ -3 + 2,\ 0 + 2,\ -6 + 6) = (1, -1, 2, 0)$ in $3v_1 - v_2 = (3 - 2,\ 3 - 1,\ 0 - 1,\ 6 - 3) = (1, 2, -1, 3)$.« -/
theorem naloga1_preizkus : (-3 : ℝ) • v1 + (2 : ℝ) • v2 = ![-3 + 4, -3 + 2, 0 + 2, -6 + 6] ∧
    ![-3 + 4, -3 + 2, 0 + 2, -6 + 6] = ![1, -1, 2, (0 : ℝ)] ∧
    (3 : ℝ) • v1 - v2 = ![3 - 2, 3 - 1, 0 - 1, 6 - 3] ∧ ![3 - 2, 3 - 1, 0 - 1, 6 - 3] = ![1, 2, -1, (3 : ℝ)] := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ext i <;> fin_cases i <;> norm_num [v1, v2]

/-- Podprostor W iz Naloge 1. -/
def W : Set (Fin 4 → ℝ) := {v | v 0 + v 2 - v 3 = 0}

/-- Naloga 1, splošni vektor v preseku.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#naloga-1-presek
besedilo: »Za (c) je splošni vektor iz $U$ enak $s\,b_1 + t\,b_2 = (s,\ s - t,\ t,\ 2s - t)$. V $W$ leži natanko takrat, ko je $x + z - w = s + t - (2s - t) = -s + 2t = 0$, torej $s = 2t$.« -/
theorem naloga1_presek (s t : ℝ) : s • v1 + t • b2 = ![s, s - t, t, 2 * s - t] ∧
    (s • v1 + t • b2 ∈ W ↔ s + t - (2 * s - t) = 0) ∧ s + t - (2 * s - t) = -s + 2 * t ∧
    (s + t - (2 * s - t) = 0 ↔ s = 2 * t) := by
  have h : s • v1 + t • b2 = ![s, s - t, t, 2 * s - t] := by
    ext i; fin_cases i <;> simp [v1, b2] <;> ring
  refine ⟨h, by rw [h]; exact Iff.rfl, by ring, ⟨fun h => by linarith, fun h => by linarith⟩⟩

/-- Naloga 1, vektor preseka.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#naloga-1-vektor
besedilo: »Vstavimo $s = 2t$: $(2t,\ t,\ t,\ 3t) = t\,(2, 1, 1, 3)$. Preizkus v enačbi za $W$: $2 + 1 - 3 = 0$.« -/
theorem naloga1_vektor (t : ℝ) : ![2 * t, 2 * t - t, t, 2 * (2 * t) - t] = ![2 * t, t, t, 3 * t] ∧
    ![2 * t, t, t, 3 * t] = t • ![2, 1, 1, 3] ∧ (2 + 1 - 3 : ℝ) = 0 := by
  refine ⟨?_, ?_, by norm_num⟩ <;> ext i <;> fin_cases i <;> simp <;> ring

/-- Naloga 1, odgovor.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#naloga-1-odgovor
besedilo: »Odgovor: $\dim U = 2$ za $a = 3$ in $\dim U = 3$ sicer. Pri $a = 3$ je $v_3 = -3v_1 + 2v_2$, $v_4 = 3v_1 - v_2$, presek $U \cap W$ pa je premica z bazo $\{(2, 1, 1, 3)\} = \{v_2\}$ in dimenzijo $1$.« -/
theorem naloga1_odgovor : Module.finrank ℝ (Submodule.span ℝ {v1, v2, v3, v4 3}) = 2 ∧
    (∀ a, a ≠ 3 → Module.finrank ℝ (Submodule.span ℝ {v1, v2, v3, v4 a}) = 3) ∧
    v3 = (-3 : ℝ) • v1 + (2 : ℝ) • v2 ∧ v4 3 = (3 : ℝ) • v1 - v2 ∧ v2 = ![2, 1, 1, 3] ∧
    (Submodule.span ℝ {v2} : Set (Fin 4 → ℝ)) = (Submodule.span ℝ {v1, v2, v3, v4 3} : Set (Fin 4 → ℝ)) ∩ W ∧
    Module.finrank ℝ (Submodule.span ℝ {v2}) = 1 := by
  have i := naloga1_izrazava
  refine ⟨((naloga1_dimenzija 3).2.1 rfl).1, fun a h => ((naloga1_dimenzija a).1 h).1, i.2.2.1.trans i.2.2.2.1,
    i.2.2.2.2.2.1.trans i.2.2.2.2.2.2, rfl, ?_, finrank_span_singleton fun h => ?_⟩
  · rw [N1_a3]
    ext x
    rw [Set.mem_inter_iff, SetLike.mem_coe, SetLike.mem_coe, Submodule.mem_span_singleton, Submodule.mem_span_pair]
    constructor
    · rintro ⟨t, rfl⟩
      have h : t • v2 = (2 * t) • v1 + t • b2 := by
        ext i; fin_cases i <;> simp [v1, v2, b2] <;> ring
      refine ⟨⟨2 * t, t, h.symm⟩, ?_⟩
      rw [h]; exact (naloga1_presek _ _).2.1.mpr (by ring)
    · rintro ⟨⟨s, t, rfl⟩, hW⟩
      have hs := (naloga1_presek s t).2.2.2.mp ((naloga1_presek s t).2.1.mp hW)
      refine ⟨t, ?_⟩
      subst hs
      ext i; fin_cases i <;> simp [v1, v2, b2] <;> ring
  · have := congrFun h 0; simp [v2] at this

example := naloga1_odgovor.2.1 0 (by norm_num)

/-! ## Naloga 2 in razdelek Bolj natančno -/

/-- Naloga 2, definiciji.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#naloga-2-definiciji
besedilo: »Definiciji. Vektorji $v_1, \ldots, v_k$ so linearno neodvisni, če iz $\alpha_1 v_1 + \ldots + \alpha_k v_k = \mathbf{0}$ sledi $\alpha_1 = \ldots = \alpha_k = 0$. Baza prostora $V$ je zaporedje vektorjev, ki je linearno neodvisno in napenja $V$.« -/
theorem naloga2_definiciji {V : Type*} [AddCommGroup V] [Module ℝ V] {k : ℕ} (v : Fin k → V) :
    (LinearIndependent ℝ v ↔ ∀ a : Fin k → ℝ, ∑ i, a i • v i = 0 → ∀ i, a i = 0) ∧
    ((∃ b : Module.Basis (Fin k) ℝ V, ⇑b = v) ↔ (LinearIndependent ℝ v ∧ Submodule.span ℝ (Set.range v) = ⊤)) := by
  refine ⟨Fintype.linearIndependent_iff, ?_, ?_⟩
  · rintro ⟨b, rfl⟩; exact ⟨b.linearIndependent, b.span_eq⟩
  · rintro ⟨h1, h2⟩; exact ⟨Module.Basis.mk h1 h2.ge, Module.Basis.coe_mk h1 h2.ge⟩

example := (naloga2_definiciji (Fin.elim0 : Fin 0 → ℝ)).1.mp linearIndependent_empty_type Fin.elim0 (by simp)

/-- Pomožno: če je β ≠ 0, je w kombinacija ostalih.
pomozno -/
theorem izrazi_w {V : Type*} [AddCommGroup V] [Module ℝ V] {k : ℕ} (v : Fin k → V) (w : V) (a : Fin k → ℝ) (b : ℝ)
    (h : ∑ i, a i • v i + b • w = 0) (hb : b ≠ 0) :
    w = ∑ i, (-(a i / b)) • v i ∧ w ∈ Submodule.span ℝ (Set.range v) := by
  have h1 : w = ∑ i, (-(a i / b)) • v i := by
    have h2 : b • w = -∑ i, a i • v i := eq_neg_of_add_eq_zero_right h
    have h3 : w = b⁻¹ • (b • w) := (inv_smul_smul₀ hb w).symm
    rw [h3, h2, smul_neg, Finset.smul_sum, ← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [smul_smul, neg_smul, div_eq_inv_mul]
  exact ⟨h1, (Submodule.mem_span_range_iff_exists_fun ℝ).mpr ⟨_, h1.symm⟩⟩

/-- Pomožno: dodani vektor zunaj ogrinjače ohrani neodvisnost.
pomozno -/
theorem dodaj {V : Type*} [AddCommGroup V] [Module ℝ V] {k : ℕ} (v : Fin k → V) (w : V)
    (hv : LinearIndependent ℝ v) (hw : w ∉ Submodule.span ℝ (Set.range v)) (a : Fin k → ℝ) (b : ℝ)
    (h : ∑ i, a i • v i + b • w = 0) : b = 0 ∧ ∀ i, a i = 0 := by
  have hb : b = 0 := by
    by_contra hb; exact hw (izrazi_w v w a b h hb).2
  refine ⟨hb, Fintype.linearIndependent_iff.mp hv a ?_⟩
  rwa [hb, zero_smul, add_zero] at h

/-- Naloga 2, dokaz (a): vsi koeficienti so 0.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#naloga-2-a
besedilo: »Dokaz (a). Naj bo $\alpha_1 v_1 + \ldots + \alpha_k v_k + \beta w = \mathbf{0}$. Pokazati moramo, da so vsi koeficienti enaki $0$.« -/
theorem naloga2_a {V : Type*} [AddCommGroup V] [Module ℝ V] {k : ℕ} (v : Fin k → V) (w : V)
    (hv : LinearIndependent ℝ v) (hw : w ∉ Submodule.span ℝ (Set.range v)) (a : Fin k → ℝ) (b : ℝ)
    (h : ∑ i, a i • v i + b • w = 0) : (∀ i, a i = 0) ∧ b = 0 := (dodaj v w hv hw a b h).symm

/-- Pomožno: priča – zaporedje (1, 0) in w = (0, 1).
pomozno -/
theorem prica : LinearIndependent ℝ ![![(1 : ℝ), 0]] ∧ ![(0 : ℝ), 1] ∉ Submodule.span ℝ (Set.range ![![(1 : ℝ), 0]]) := by
  refine ⟨LinearIndependent.of_subsingleton 0 (by simp), fun h => ?_⟩
  rw [Matrix.range_cons, Matrix.range_empty, Set.union_empty, Submodule.mem_span_singleton] at h
  obtain ⟨t, ht⟩ := h
  have := congrFun ht 1
  norm_num at this

example := naloga2_a (![![(1 : ℝ), 0]]) (![0, 1]) prica.1 prica.2 0 0 (by simp)

/-- Naloga 2, dokaz (a): β = 0.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#naloga-2-beta
besedilo: »Če bi bil $\beta \neq 0$, bi lahko delili: $w = -\frac{\alpha_1}{\beta} v_1 - \ldots - \frac{\alpha_k}{\beta} v_k$. Potem bi bil $w \in \mathcal{L}\{v_1, \ldots, v_k\}$, kar nasprotuje predpostavki. Torej je $\beta = 0$.« -/
theorem naloga2_beta {V : Type*} [AddCommGroup V] [Module ℝ V] {k : ℕ} (v : Fin k → V) (w : V)
    (hw : w ∉ Submodule.span ℝ (Set.range v)) (a : Fin k → ℝ) (b : ℝ) (h : ∑ i, a i • v i + b • w = 0) :
    (b ≠ 0 → w = ∑ i, (-(a i / b)) • v i ∧ w ∈ Submodule.span ℝ (Set.range v)) ∧ b = 0 := by
  refine ⟨izrazi_w v w a b h, ?_⟩
  by_contra hb; exact hw (izrazi_w v w a b h hb).2

example := naloga2_beta (![![(1 : ℝ), 0]]) (![0, 1]) prica.2 0 0 (by simp)

/-- Naloga 2, dokaz (a): sklep.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#naloga-2-sklep-a
besedilo: »Ostane $\alpha_1 v_1 + \ldots + \alpha_k v_k = \mathbf{0}$. Ker so $v_1, \ldots, v_k$ neodvisni, je $\alpha_1 = \ldots = \alpha_k = 0$. Vsi koeficienti so torej $0$ in vektorji $v_1, \ldots, v_k, w$ so neodvisni.« -/
theorem naloga2_sklep_a {V : Type*} [AddCommGroup V] [Module ℝ V] {k : ℕ} (v : Fin k → V) (w : V)
    (hv : LinearIndependent ℝ v) (hw : w ∉ Submodule.span ℝ (Set.range v)) :
    (∀ a : Fin k → ℝ, ∑ i, a i • v i = 0 → ∀ i, a i = 0) ∧ LinearIndependent ℝ (Fin.snoc v w : Fin (k + 1) → V) :=
  ⟨Fintype.linearIndependent_iff.mp hv, linearIndependent_finSnoc.mpr ⟨hv, hw⟩⟩

example := naloga2_sklep_a (![![(1 : ℝ), 0]]) (![0, 1]) prica.1 prica.2

/-- Naloga 2, dokaz (b), obstoj.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#naloga-2-obstoj
besedilo: »Dokaz (b), obstoj: baza napenja $V$, zato je vsak $v \in V$ linearna kombinacija vektorjev $b_1, \ldots, b_n$.« -/
theorem naloga2_obstoj {V : Type*} [AddCommGroup V] [Module ℝ V] {n : ℕ} (b : Module.Basis (Fin n) ℝ V) :
    Submodule.span ℝ (Set.range b) = ⊤ ∧ ∀ v, ∃ a : Fin n → ℝ, v = ∑ i, a i • b i :=
  ⟨b.span_eq, fun v => (zapis_v_bazi b v).exists⟩

/-- Pomožno: enoličnost koordinat.
pomozno -/
theorem enolicnost {V : Type*} [AddCommGroup V] [Module ℝ V] {n : ℕ} (b : Fin n → V) (hb : LinearIndependent ℝ b)
    (a c : Fin n → ℝ) (h : ∑ i, a i • b i = ∑ i, c i • b i) :
    ∑ i, (a i - c i) • b i = 0 ∧ (∀ i, a i - c i = 0) ∧ ∀ i, a i = c i := by
  have h1 : ∑ i, (a i - c i) • b i = 0 := by simp only [sub_smul, Finset.sum_sub_distrib, h, sub_self]
  have h2 := Fintype.linearIndependent_iff.mp hb _ h1
  exact ⟨h1, h2, fun i => sub_eq_zero.mp (h2 i)⟩

/-- Naloga 2, dokaz (b), enoličnost.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#naloga-2-enolicnost
besedilo: »Dokaz (b), enoličnost: naj bo $v = \sum \alpha_i b_i = \sum \beta_i b_i$. Odštejemo: $\sum (\alpha_i - \beta_i) b_i = \mathbf{0}$. Zaradi neodvisnosti je $\alpha_i - \beta_i = 0$, torej $\alpha_i = \beta_i$ za vse $i$.« -/
theorem naloga2_enolicnost {V : Type*} [AddCommGroup V] [Module ℝ V] {n : ℕ} (b : Fin n → V)
    (hb : LinearIndependent ℝ b) (v : V) (a c : Fin n → ℝ) (h1 : v = ∑ i, a i • b i) (h2 : v = ∑ i, c i • b i) :
    ∑ i, (a i - c i) • b i = 0 ∧ (∀ i, a i - c i = 0) ∧ ∀ i, a i = c i := enolicnost b hb a c (h1.symm.trans h2)

example := naloga2_enolicnost (![![(1 : ℝ), 0]]) prica.1 (![2, 0]) (![2]) (![2]) (by simp) (by simp)

/-! ## Naloga 3 -/

/-- Množica U iz Naloge 3. -/
def UP : Set (Polynomial ℝ) := {p | p ∈ Polynomial.degreeLE ℝ 3 ∧ p.eval 1 = 0 ∧ p.eval (-1) = 0}

/-- Množica M iz Naloge 3. -/
def MP : Set (Polynomial ℝ) := {p | p ∈ Polynomial.degreeLE ℝ 3 ∧ p.eval 1 = 1}

/-- Naloga 3, M ni podprostor.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#naloga-3-m
besedilo: »$M$ ni podprostor: ničelni polinom ima v točki $1$ vrednost $0 \neq 1$, zato $\mathbf{0} \notin M$.« -/
theorem naloga3_m : (0 : Polynomial ℝ).eval 1 = 0 ∧ (0 : ℝ) ≠ 1 ∧ (0 : Polynomial ℝ) ∉ MP ∧ ¬ Podprostor MP := by
  have h : (0 : Polynomial ℝ) ∉ MP := fun h => by simpa using h.2
  exact ⟨by simp, by norm_num, h, brez_nicle h⟩

/-- Pomožno: UP je podprostor.
pomozno -/
theorem UP_zaprtost : (0 : Polynomial ℝ) ∈ UP ∧ ∀ p ∈ UP, ∀ r ∈ UP, ∀ a b : ℝ, a • p + b • r ∈ UP := by
  refine ⟨⟨Submodule.zero_mem _, by simp, by simp⟩, ?_⟩
  rintro p ⟨hp, hp1, hp2⟩ r ⟨hr, hr1, hr2⟩ a b
  exact ⟨Submodule.add_mem _ (Submodule.smul_mem _ _ hp) (Submodule.smul_mem _ _ hr), by simp [hp1, hr1],
    by simp [hp2, hr2]⟩

/-- Naloga 3, U je podprostor.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#naloga-3-u
besedilo: »$U$ je podprostor. Ničelni polinom je v $U$. Za $p, r \in U$ in $\alpha, \beta \in \mathbb{R}$ velja $(\alpha p + \beta r)(1) = \alpha p(1) + \beta r(1) = 0$ in enako v točki $-1$, torej $\alpha p + \beta r \in U$.« -/
theorem naloga3_u : Podprostor UP ∧ (0 : Polynomial ℝ) ∈ UP ∧
    ∀ p ∈ UP, ∀ r ∈ UP, ∀ a b : ℝ, (a • p + b • r).eval 1 = a * p.eval 1 + b * r.eval 1 ∧
      a * p.eval 1 + b * r.eval 1 = 0 ∧ (a • p + b • r).eval (-1) = 0 ∧ a • p + b • r ∈ UP := by
  refine ⟨(merilo _).2.mpr UP_zaprtost, UP_zaprtost.1, fun p hp r hr a b => ?_⟩
  have h := UP_zaprtost.2 p hp r hr a b
  exact ⟨by simp, by rw [hp.2.1, hr.2.1]; ring, h.2.2, h⟩

example := naloga3_u.2.2 0 UP_zaprtost.1 0 UP_zaprtost.1 1 1

/-- Pomožno: polinom s koeficienti c₀, …, c₃. -/
noncomputable def P (c0 c1 c2 c3 : ℝ) : Polynomial ℝ :=
  Polynomial.C c0 + Polynomial.C c1 * Polynomial.X + Polynomial.C c2 * Polynomial.X ^ 2 + Polynomial.C c3 * Polynomial.X ^ 3

/-- Naloga 3, pogoja.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#naloga-3-pogoja
besedilo: »Naj bo $p = c_0 + c_1 x + c_2 x^2 + c_3 x^3$. Pogoja sta $c_0 + c_1 + c_2 + c_3 = 0$ in $c_0 - c_1 + c_2 - c_3 = 0$.« -/
theorem naloga3_pogoja (c0 c1 c2 c3 : ℝ) :
    P c0 c1 c2 c3 ∈ UP ↔ (c0 + c1 + c2 + c3 = 0 ∧ c0 - c1 + c2 - c3 = 0) := by
  have h : P c0 c1 c2 c3 ∈ Polynomial.degreeLE ℝ 3 := (zapis_3 _).mpr ⟨c0, c1, c2, c3, rfl⟩
  have h1 : (P c0 c1 c2 c3).eval 1 = c0 + c1 + c2 + c3 := by simp [P]
  have h2 : (P c0 c1 c2 c3).eval (-1) = c0 - c1 + c2 - c3 := by simp [P]; ring
  change (_ ∧ _ ∧ _) ↔ _
  rw [h1, h2]; exact and_iff_right h

/-- Naloga 3, vsota in razlika enačb.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#naloga-3-vsota
besedilo: »Vsota enačb da $2(c_0 + c_2) = 0$, razlika $2(c_1 + c_3) = 0$. Torej $c_0 = -c_2$ in $c_1 = -c_3$; prosti sta $c_2$ in $c_3$.« -/
theorem naloga3_vsota (c0 c1 c2 c3 : ℝ) :
    (c0 + c1 + c2 + c3) + (c0 - c1 + c2 - c3) = 2 * (c0 + c2) ∧
    (c0 + c1 + c2 + c3) - (c0 - c1 + c2 - c3) = 2 * (c1 + c3) ∧
    ((c0 + c1 + c2 + c3 = 0 ∧ c0 - c1 + c2 - c3 = 0) ↔ (c0 = -c2 ∧ c1 = -c3)) := by
  refine ⟨by ring, by ring, ⟨fun ⟨h, k⟩ => ⟨by linarith, by linarith⟩, ?_⟩⟩
  rintro ⟨rfl, rfl⟩; constructor <;> ring

/-- Polinom x² − 1. -/
noncomputable def r1 : Polynomial ℝ := Polynomial.X ^ 2 - 1
/-- Polinom x³ − x. -/
noncomputable def r2 : Polynomial ℝ := Polynomial.X ^ 3 - Polynomial.X

/-- Pomožno: kombinacija polinomov r₁ in r₂.
pomozno -/
theorem r_kombinacija (a b : ℝ) : a • r1 + b • r2 = P (-a) (-b) a b := by
  simp only [r1, r2, P, Polynomial.smul_eq_C_mul, Polynomial.C_neg]; ring

/-- Pomožno: baza U.
pomozno -/
theorem UP_baza : LinearIndependent ℝ ![r1, r2] ∧ (Submodule.span ℝ {r1, r2} : Set (Polynomial ℝ)) = UP := by
  constructor
  · rw [LinearIndependent.pair_iff]; intro s t h
    rw [r_kombinacija] at h
    have h2 := (primerjava (-s) (-t) s t 0 0 0 0).mp (by rw [P] at h; rw [h]; simp)
    exact h2.2.2
  · ext p
    rw [SetLike.mem_coe, Submodule.mem_span_pair]
    constructor
    · rintro ⟨a, b, rfl⟩
      rw [r_kombinacija, naloga3_pogoja]; constructor <;> ring
    · intro h
      obtain ⟨c0, c1, c2, c3, hp⟩ := (zapis_3 p).mp h.1
      have hp' : p = P c0 c1 c2 c3 := hp
      rw [hp'] at h ⊢
      obtain ⟨h1, h2⟩ := (naloga3_vsota _ _ _ _).2.2.mp ((naloga3_pogoja _ _ _ _).mp h)
      exact ⟨c2, c3, by rw [r_kombinacija, h1, h2]⟩

/-- Naloga 3, splošni element.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#naloga-3-splosni
besedilo: »Splošni element: $p = c_2 (x^2 - 1) + c_3 (x^3 - x)$. Polinoma $p_1 = x^2 - 1$ in $p_2 = x^3 - x$ napenjata $U$. Neodvisna sta, ker imata različni stopnji: v $\alpha p_1 + \beta p_2 = 0$ koeficient pri $x^3$ da $\beta = 0$, pri $x^2$ pa $\alpha = 0$.« -/
theorem naloga3_splosni : (∀ p, p ∈ UP ↔ ∃ c2 c3 : ℝ, p = c2 • (Polynomial.X ^ 2 - 1) + c3 • (Polynomial.X ^ 3 - Polynomial.X)) ∧
    (Submodule.span ℝ {r1, r2} : Set (Polynomial ℝ)) = UP ∧ r1.natDegree = 2 ∧ r2.natDegree = 3 ∧
    (∀ a b : ℝ, (a • r1 + b • r2).coeff 3 = b ∧ (a • r1 + b • r2).coeff 2 = a) ∧ LinearIndependent ℝ ![r1, r2] := by
  refine ⟨fun p => ?_, UP_baza.2, by unfold r1; compute_degree!, by unfold r2; compute_degree!, fun a b => ?_, UP_baza.1⟩
  · rw [← UP_baza.2, SetLike.mem_coe, Submodule.mem_span_pair]
    simp only [r1, r2, eq_comm]
  · rw [r_kombinacija]
    simp [P, Polynomial.coeff_X_pow]

/-- Naloga 3, baza in dimenzija.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#naloga-3-baza
besedilo: »Torej je $\{x^2 - 1,\ x^3 - x\}$ baza in $\dim U = 2$, kar je število prostih spremenljivk: $4 - 2 = 2$.« -/
theorem naloga3_baza : LinearIndependent ℝ ![r1, r2] ∧ (Submodule.span ℝ {r1, r2} : Set (Polynomial ℝ)) = UP ∧
    Module.finrank ℝ (Submodule.span ℝ {r1, r2}) = 2 ∧ 4 - 2 = 2 := ⟨UP_baza.1, UP_baza.2, dim_2 UP_baza.1, rfl⟩

/-- Polinom q = 2x³ + 3x² − 2x − 3. -/
noncomputable def q : Polynomial ℝ := P (-3) (-2) 3 2

/-- Naloga 3, q je v U.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#naloga-3-q
besedilo: »Za (c): $q(1) = 2 + 3 - 2 - 3 = 0$ in $q(-1) = -2 + 3 + 2 - 3 = 0$, torej $q \in U$.« -/
theorem naloga3_q : (2 + 3 - 2 - 3 : ℝ) = 0 ∧ (-2 + 3 + 2 - 3 : ℝ) = 0 ∧ q.eval 1 = 0 ∧ q.eval (-1) = 0 ∧ q ∈ UP := by
  have h : q ∈ UP := (naloga3_pogoja _ _ _ _).mpr (by norm_num)
  exact ⟨by norm_num, by norm_num, h.2.1, h.2.2, h⟩

/-- Naloga 3, koordinate polinoma q.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#naloga-3-koordinate
besedilo: »Iz $q = \alpha (x^2 - 1) + \beta (x^3 - x)$ primerjamo koeficienta pri $x^2$ in $x^3$: $\alpha = 3$, $\beta = 2$. Preizkus pri $x$ in $1$: $-\beta = -2$ in $-\alpha = -3$, kar se ujema.« -/
theorem naloga3_koordinate (a b : ℝ) : (q = a • (Polynomial.X ^ 2 - 1) + b • (Polynomial.X ^ 3 - Polynomial.X) ↔
    (a = 3 ∧ b = 2)) ∧ (a • (Polynomial.X ^ 2 - 1) + b • (Polynomial.X ^ 3 - Polynomial.X) : Polynomial ℝ).coeff 1 = -b ∧
    (a • (Polynomial.X ^ 2 - 1) + b • (Polynomial.X ^ 3 - Polynomial.X) : Polynomial ℝ).coeff 0 = -a ∧ q.coeff 1 = -2 ∧ q.coeff 0 = -3 := by
  refine ⟨?_, by simp [Polynomial.coeff_X, Polynomial.coeff_X_pow, Polynomial.coeff_one], by simp [Polynomial.coeff_X, Polynomial.coeff_X_pow], by simp [q, P, Polynomial.coeff_C], by simp [q, P]⟩
  have h := r_kombinacija a b
  rw [r1, r2] at h
  rw [h, q, P, P, primerjava]
  constructor
  · rintro ⟨h1, h2, h3, h4⟩; exact ⟨h3.symm, h4.symm⟩
  · rintro ⟨rfl, rfl⟩; exact ⟨rfl, rfl, rfl, rfl⟩

/-- Naloga 3, odgovor.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#naloga-3-odgovor
besedilo: »Odgovor: $M$ ni podprostor, $U$ je podprostor z bazo $\{x^2 - 1,\ x^3 - x\}$ in $\dim U = 2$; koordinate polinoma $q$ so $(3, 2)$, saj je $q = 3(x^2 - 1) + 2(x^3 - x)$.« -/
theorem naloga3_odgovor : ¬ Podprostor MP ∧ Podprostor UP ∧ LinearIndependent ℝ ![r1, r2] ∧
    (Submodule.span ℝ {r1, r2} : Set (Polynomial ℝ)) = UP ∧ Module.finrank ℝ (Submodule.span ℝ {r1, r2}) = 2 ∧
    q = (3 : ℝ) • (Polynomial.X ^ 2 - 1) + (2 : ℝ) • (Polynomial.X ^ 3 - Polynomial.X) :=
  ⟨naloga3_m.2.2.2, naloga3_u.1, UP_baza.1, UP_baza.2, dim_2 UP_baza.1, (naloga3_koordinate 3 2).1.mpr ⟨rfl, rfl⟩⟩

/-! ## Korak za korakom -/

/-- Pomožno: vrstice produkta E · A so v ogrinjači vrstic A.
pomozno -/
theorem vrstice_produkta {m k n : ℕ} (E : Matrix (Fin k) (Fin m) ℝ) (A : Matrix (Fin m) (Fin n) ℝ) :
    Submodule.span ℝ (Set.range (E * A).row) ≤ Submodule.span ℝ (Set.range A.row) := by
  rw [Submodule.span_le]
  rintro _ ⟨i, rfl⟩
  have : (E * A).row i = ∑ j, E i j • A.row j := by
    ext s; simp [Matrix.row, Matrix.mul_apply, Finset.sum_apply]
  rw [this]
  exact Submodule.sum_mem _ fun j _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨j, rfl⟩)

/-- Pomožno: neničelne vrstice stopničaste matrike B so neodvisne in napenjajo ogrinjačo vseh vrstic.
pomozno -/
theorem stopnicasta {k n : ℕ} (B : Matrix (Fin k) (Fin n) ℝ) (h : B.IsRowEchelon) :
    LinearIndependent ℝ (fun i : {i // B i ≠ 0} => B i) ∧
    Submodule.span ℝ (Set.range fun i : {i // B i ≠ 0} => B i) = Submodule.span ℝ (Set.range B.row) ∧
    B.rank = Nat.card {i // B i ≠ 0} := by
  classical
  have hl : ∀ i, ∃ c : WithTop (Fin n), (∀ j : Fin n, (j : WithTop (Fin n)) < c → B i j = 0) ∧ ∀ d : Fin n, c = d → B i d ≠ 0 := by
    intro i
    by_cases h0 : B i = 0
    · exact ⟨⊤, fun j _ => by rw [h0]; rfl, fun d hd => absurd hd (WithTop.top_ne_coe)⟩
    · obtain ⟨c, hc1, hc2⟩ := Matrix.row_ne_zero_iff_exists_isLeadingEntry.mp h0
      exact ⟨c, fun j hj => hc1 j (WithTop.coe_lt_coe.mp hj), fun d hd => by rw [← WithTop.coe_injective hd]; exact hc2⟩
  choose l hl using hl
  have hp : B.IsPivotedBy l := ⟨h, hl⟩
  have hr : B.rank = Nat.card {i // B i ≠ 0} := by
    rw [hp.rank_eq, Nat.card_eq_fintype_card, Fintype.card_subtype]
    congr 1
    ext i; simp only [Finset.mem_filter, ne_eq, hp.eq_top_iff]
  have hs : Submodule.span ℝ (Set.range fun i : {i // B i ≠ 0} => B i) = Submodule.span ℝ (Set.range B.row) := by
    refine le_antisymm (Submodule.span_mono ?_) (Submodule.span_le.2 ?_)
    · rintro _ ⟨i, rfl⟩; exact ⟨i, rfl⟩
    · rintro _ ⟨i, rfl⟩
      by_cases h0 : B i = 0
      · change B i ∈ _; rw [h0]; exact Submodule.zero_mem _
      · exact Submodule.subset_span ⟨⟨i, h0⟩, rfl⟩
  refine ⟨?_, hs, hr⟩
  rw [linearIndependent_iff_card_eq_finrank_span, Set.finrank, hs, ← Matrix.rank_eq_finrank_span_row, hr, Nat.card_eq_fintype_card]

/-- Vrstične operacije so množenje z obrnljivo matriko E z leve; ogrinjače vrstic ne spremenijo.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#postopek-ogrinjaca
besedilo: »Vrstične operacije ne spremenijo ogrinjače vrstic.« -/
theorem postopek_ogrinjaca {k n : ℕ} (E : Matrix (Fin k) (Fin k) ℝ) (A : Matrix (Fin k) (Fin n) ℝ) (hE : E.det ≠ 0) :
    Submodule.span ℝ (Set.range (E * A).row) = Submodule.span ℝ (Set.range A.row) := by
  refine le_antisymm (vrstice_produkta E A) ?_
  have := vrstice_produkta E⁻¹ (E * A)
  rwa [Matrix.nonsing_inv_mul_cancel_left _ _ (Ne.isUnit hE)] at this

/-- Pomožno: matrika vrstičnih operacij E za d₁, d₂, d₃ in stopničasta oblika.
pomozno -/
theorem p2_stopnice : (!![1, 0, 0; -2, 1, 0; 1, -1, 1] : Matrix (Fin 3) (Fin 3) ℝ).det ≠ 0 ∧
    !![1, 0, 0; -2, 1, 0; 1, -1, 1] * Matrix.of ![d1, d2, d3] = !![1, 2, 1; 0, -3, -2; 0, 0, 0] ∧
    (!![1, 2, 1; 0, -3, -2; 0, 0, 0] : Matrix (Fin 3) (Fin 3) ℝ).IsRowEchelon := by
  refine ⟨by simp [Matrix.det_fin_three], ?_, ?_⟩
  · ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_three, d1, d2, d3] <;> norm_num
  · intro i j hij c hc
    fin_cases i <;> fin_cases j <;> try exact absurd hij (by decide)
    all_goals fin_cases c <;> first | rfl | exact absurd (hc 0 (by decide)) (by simp)

example := postopek_ogrinjaca (!![1, 0, 0; -2, 1, 0; 1, -1, 1]) (Matrix.of ![d1, d2, d3]) p2_stopnice.1

/-- Rang je število neničelnih vrstic stopničaste oblike in razsežnost ogrinjače vektorjev.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#postopek-rang
besedilo: »Preštej neničelne vrstice. To število je **rang** in je enako $\dim \mathcal{L}\{v_1, \ldots, v_k\}$.« -/
theorem postopek_rang {k n : ℕ} (v : Fin k → Fin n → ℝ) (E : Matrix (Fin k) (Fin k) ℝ) (hE : E.det ≠ 0)
    (hB : (E * Matrix.of v).IsRowEchelon) : Nat.card {i // (E * Matrix.of v) i ≠ 0} = (Matrix.of v).rank ∧
    (Matrix.of v).rank = Module.finrank ℝ (Submodule.span ℝ (Set.range v)) := by
  have h : (Matrix.of v).rank = Module.finrank ℝ (Submodule.span ℝ (Set.range v)) := (Matrix.of v).rank_eq_finrank_span_row
  refine ⟨?_, h⟩
  rw [← (stopnicasta _ hB).2.2, Matrix.rank_eq_finrank_span_row, postopek_ogrinjaca E _ hE, h]; rfl

example := postopek_rang (![d1, d2, d3]) (!![1, 0, 0; -2, 1, 0; 1, -1, 1]) p2_stopnice.1 (by rw [p2_stopnice.2.1]; exact p2_stopnice.2.2)

/-- Vektorji so neodvisni natanko tedaj, ko je rang enak k, sicer je manjši.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#postopek-neodvisnost
besedilo: »Če je rang enak $k$, so vektorji neodvisni. Če je manjši, so odvisni.« -/
theorem postopek_neodvisnost {k n : ℕ} (v : Fin k → Fin n → ℝ) : (LinearIndependent ℝ v ↔ (Matrix.of v).rank = k) ∧
    (¬ LinearIndependent ℝ v ↔ (Matrix.of v).rank < k) := by
  have h : LinearIndependent ℝ v ↔ (Matrix.of v).rank = k := by
    rw [linearIndependent_iff_card_eq_finrank_span, Fintype.card_fin, Matrix.rank_eq_finrank_span_row, eq_comm]; rfl
  refine ⟨h, ?_⟩
  have := (Matrix.of v).rank_le_height
  rw [h]; omega

/-- Neničelne vrstice stopničaste oblike so neodvisne in napenjajo ogrinjačo danih vektorjev.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#postopek-baza
besedilo: »Neničelne vrstice stopničaste oblike so baza ogrinjače.« -/
theorem postopek_baza {k n : ℕ} (v : Fin k → Fin n → ℝ) (E : Matrix (Fin k) (Fin k) ℝ) (hE : E.det ≠ 0)
    (hB : (E * Matrix.of v).IsRowEchelon) : LinearIndependent ℝ (fun i : {i // (E * Matrix.of v) i ≠ 0} => (E * Matrix.of v) i) ∧
    Submodule.span ℝ (Set.range fun i : {i // (E * Matrix.of v) i ≠ 0} => (E * Matrix.of v) i) = Submodule.span ℝ (Set.range v) :=
  ⟨(stopnicasta _ hB).1, (stopnicasta _ hB).2.1.trans (postopek_ogrinjaca E _ hE)⟩

example := postopek_baza (![d1, d2, d3]) (!![1, 0, 0; -2, 1, 0; 1, -1, 1]) p2_stopnice.1 (by rw [p2_stopnice.2.1]; exact p2_stopnice.2.2)

/-- Postopek za primer 2.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#postopek-primer-2
besedilo: »Za primer 2: iz vrstic $(1,2,1)$, $(2,1,0)$, $(1,-1,-1)$ z $V_2 - 2V_1$ in $V_3 - V_1$ dobimo $(0,-3,-2)$ in $(0,-3,-2)$. Po odštetju je tretja vrstica ničelna. Rang je $2$, vektorji so odvisni, ogrinjača je ravnina z bazo $(1,2,1)$, $(0,-3,-2)$.« -/
theorem postopek_primer2 : d2 - (2 : ℝ) • d1 = ![0, -3, -2] ∧ d3 - d1 = ![0, -3, -2] ∧ (d3 - d1) - (d2 - (2 : ℝ) • d1) = 0 ∧
    (Matrix.of ![d1, d2, d3]).rank = 2 ∧ ¬ LinearIndependent ℝ ![d1, d2, d3] ∧ LinearIndependent ℝ ![d1, ![0, -3, -2]] ∧
    Submodule.span ℝ {d1, ![0, -3, -2]} = Submodule.span ℝ {d1, d2, d3} ∧ Module.finrank ℝ (Submodule.span ℝ {d1, d2, d3}) = 2 := by
  have h1 : d2 - (2 : ℝ) • d1 = ![0, -3, -2] := by ext i; fin_cases i <;> norm_num [d1, d2]
  have h2 : d3 - d1 = ![0, -3, -2] := by ext i; fin_cases i <;> norm_num [d1, d3]
  have hd := primer2_odgovor.2.2.2.2.2.1
  refine ⟨h1, h2, by rw [h1, h2, sub_self], ?_, primer2_odgovor.1, ?_, le_antisymm (Submodule.span_le.2 ?_) (Submodule.span_le.2 ?_), hd⟩
  · rw [(postopek_rang ![d1, d2, d3] _ p2_stopnice.1 (by rw [p2_stopnice.2.1]; exact p2_stopnice.2.2)).2, obseg_3, hd]
  · rw [LinearIndependent.pair_iff]; intro s t h
    have h0 := congrFun h 0; have h3 := congrFun h 1
    norm_num [d1] at h0 h3; constructor <;> linarith
  · rintro x (rfl | rfl)
    · exact Submodule.subset_span (by simp)
    · rw [← h2]; exact Submodule.sub_mem _ (Submodule.subset_span (by simp)) (Submodule.subset_span (by simp))
  · rintro x (rfl | rfl | rfl)
    · exact Submodule.subset_span (by simp)
    · exact Submodule.mem_span_pair.2 ⟨2, 1, by rw [← h1]; module⟩
    · exact Submodule.mem_span_pair.2 ⟨1, 1, by rw [← h2]; module⟩

/-! ## Bolj natančno -/

/-- Lema o zamenjavi (Steinitz).
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#steinitz
besedilo: »**Lema o zamenjavi (Steinitz).** Če $u_1, \ldots, u_m$ napenjajo $V$ in so $w_1, \ldots, w_k \in V$ linearno neodvisni, je $k \le m$.« -/
theorem steinitz {V : Type*} [AddCommGroup V] [Module ℝ V] {m k : ℕ} (u : Fin m → V) (w : Fin k → V)
    (hu : Submodule.span ℝ (Set.range u) = ⊤) (hw : LinearIndependent ℝ w) : k ≤ m := by
  have hf : Module.Finite ℝ V := ⟨⟨(Set.finite_range u).toFinset, by simpa using hu⟩⟩
  have h1 := hw.fintype_card_le_finrank
  have h2 := finrank_range_le_card (R := ℝ) u
  rw [Set.finrank, hu, finrank_top] at h2
  rw [Fintype.card_fin] at h1 h2
  exact h1.trans h2

/-- Pomožno: standardna baza ℝ².
pomozno -/
theorem prica_baza : Submodule.span ℝ (Set.range (Pi.basisFun ℝ (Fin 2))) = ⊤ ∧
    LinearIndependent ℝ (Pi.basisFun ℝ (Fin 2)) := ⟨(Pi.basisFun ℝ (Fin 2)).span_eq, (Pi.basisFun ℝ (Fin 2)).linearIndependent⟩

example := steinitz (Pi.basisFun ℝ (Fin 2)) (Pi.basisFun ℝ (Fin 2)) prica_baza.1 prica_baza.2

/-- Posledica: bazi imata enako število elementov.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#posledica
besedilo: »**Posledica.** Če sta $\{b_1, \ldots, b_n\}$ in $\{c_1, \ldots, c_m\}$ bazi, uporabimo lemo v obe smeri: $m \le n$ in $n \le m$. Torej je dimenzija dobro definirana.« -/
theorem posledica {V : Type*} [AddCommGroup V] [Module ℝ V] {n m : ℕ} (b : Module.Basis (Fin n) ℝ V)
    (c : Module.Basis (Fin m) ℝ V) : m ≤ n ∧ n ≤ m ∧ m = n := by
  have h1 := steinitz b c b.span_eq c.linearIndependent
  have h2 := steinitz c b c.span_eq b.linearIndependent
  exact ⟨h1, h2, le_antisymm h1 h2⟩

/-- Enoličnost koordinat.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#enolicnost-koordinat
besedilo: »**Enoličnost koordinat.** Iz $\sum \alpha_i b_i = \sum \beta_i b_i$ sledi $\sum (\alpha_i - \beta_i) b_i = \mathbf{0}$ in zaradi neodvisnosti $\alpha_i = \beta_i$ za vse $i$.« -/
theorem enolicnost_koordinat {V : Type*} [AddCommGroup V] [Module ℝ V] {n : ℕ} (b : Fin n → V)
    (hb : LinearIndependent ℝ b) (a c : Fin n → ℝ) (h : ∑ i, a i • b i = ∑ i, c i • b i) :
    ∑ i, (a i - c i) • b i = 0 ∧ ∀ i, a i = c i := ⟨(enolicnost b hb a c h).1, (enolicnost b hb a c h).2.2⟩

example := enolicnost_koordinat (![![(1 : ℝ), 0]]) prica.1 (![2]) (![2]) rfl

/-- Dopolnitev do baze in dimenzija podprostora.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#dopolnitev
besedilo: »**Dopolnitev do baze.** Vsako neodvisno množico v končnorazsežnem prostoru lahko dopolnimo do baze. Iz vsake končne množice, ki napenja $V$, lahko izberemo bazo. Za podprostor $U \subseteq V$ zato velja $\dim U \le \dim V$, enakost pa natanko tedaj, ko je $U = V$.« -/
theorem dopolnitev {V : Type*} [AddCommGroup V] [Module ℝ V] [Module.Finite ℝ V] :
    (∀ s : Set V, LinearIndepOn ℝ id s → ∃ b, s ⊆ b ∧ LinearIndepOn ℝ id b ∧ Submodule.span ℝ b = ⊤) ∧
    (∀ s : Set V, s.Finite → Submodule.span ℝ s = ⊤ → ∃ b ⊆ s, LinearIndepOn ℝ id b ∧ Submodule.span ℝ b = ⊤) ∧
    ∀ U : Submodule ℝ V, Module.finrank ℝ U ≤ Module.finrank ℝ V ∧ (Module.finrank ℝ U = Module.finrank ℝ V ↔ U = ⊤) := by
  refine ⟨fun s hs => ?_, fun s _ hs => ?_, fun U => ⟨U.finrank_le, Submodule.eq_top_of_finrank_eq, ?_⟩⟩
  · obtain ⟨b, -, h1, h2, h3⟩ := exists_linearIndepOn_id_extension hs (Set.subset_univ s)
    exact ⟨b, h1, h3, Submodule.eq_top_iff'.mpr fun x => h2 (Set.mem_univ x)⟩
  · obtain ⟨b, h1, -, h2, h3⟩ := exists_linearIndepOn_id_extension (linearIndepOn_empty ℝ id) (Set.empty_subset s)
    refine ⟨b, h1, h3, ?_⟩
    rw [eq_top_iff, ← hs, Submodule.span_le]; exact h2
  · rintro rfl; exact finrank_top ℝ V

example := (dopolnitev (V := ℝ)).1 ∅ (linearIndepOn_empty ℝ id)
example := (dopolnitev (V := ℝ)).2.1 {1} (Set.finite_singleton 1) Ideal.span_singleton_one

/-! ## Preveri se -/

/-- Kviz: homogena enačba in neničelna desna stran.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#kviz-homogena
besedilo: »Podprostor je množica rešitev **homogene** enačbe. Tu je desna stran po preureditvi $1 \neq 0$.« -/
theorem kviz_homogena (x y : ℝ) : (y = 2 * x + 1 ↔ y - 2 * x = 1) ∧ (1 : ℝ) ≠ 0 ∧
    Podprostor {p : ℝ × ℝ | p.2 - 2 * p.1 = 0} := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, one_ne_zero, ?_⟩
  have h : {p : ℝ × ℝ | p.2 - 2 * p.1 = 0} = {p : ℝ × ℝ | p.2 = 2 * p.1} := by
    ext p; exact sub_eq_zero
  rw [h]; exact premici.1

/-- Kviz: izhodišče ne leži na premici.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#kviz-izhodisce
besedilo: »Za $(0, 0)$ dobimo $0 = 2 \cdot 0 + 1 = 1$, kar ne drži. Brez $\mathbf{0}$ množica ne more biti podprostor.« -/
theorem kviz_izhodisce : (2 * 0 + 1 : ℝ) = 1 ∧ (0 : ℝ) ≠ 1 ∧ ¬ Podprostor {p : ℝ × ℝ | p.2 = 2 * p.1 + 1} :=
  ⟨by norm_num, by norm_num, premici.2.1⟩

/-- Kviz: dva nevzporedna vektorja dasta dimenzijo vsaj 2; 3 pove šele determinanta.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#kviz-dimenzija
besedilo: »Že dva nevzporedna vektorja napenjata ravnino, zato je $\dim \mathcal{L}\{u, v, w\} \ge 2$. Ali je $3$, pove šele determinanta.« -/
theorem kviz_dimenzija (u v w : Fin 3 → ℝ) (h : LinearIndependent ℝ ![u, v]) :
    Module.finrank ℝ (Submodule.span ℝ {u, v}) = 2 ∧ 2 ≤ Module.finrank ℝ (Submodule.span ℝ {u, v, w}) ∧
      ((Matrix.of ![u, v, w]).det ≠ 0 ↔ Module.finrank ℝ (Submodule.span ℝ {u, v, w}) = 3) := by
  have h2 := dim_2 h
  refine ⟨h2, ?_, ?_⟩
  · rw [← h2]; exact Submodule.finrank_mono (Submodule.span_mono (by intro x hx; rcases hx with rfl | rfl <;> simp))
  · rw [← trije_det, linearIndependent_iff_card_eq_finrank_span, Fintype.card_fin, Set.finrank, eq_comm]
    have h3 : Set.range ![u, v, w] = {u, v, w} := by
      exact obseg_3 u v w
    rw [h3]

example := kviz_dimenzija d1 d2 d3 primer2_odgovor.2.2.1

/-- Kviz: ravnina x + y + z = 0.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#kviz-ravnina
besedilo: »Iz $x = -y - z$ sta $y$ in $z$ prosti. Baza je $(-1, 1, 0)$, $(-1, 0, 1)$, torej $\dim U = 2$.« -/
theorem kviz_ravnina : (∀ x y z : ℝ, x + y + z = 0 ↔ x = -y - z) ∧ LinearIndependent ℝ ![![-1, 1, 0], ![-1, 0, (1 : ℝ)]] ∧
    (Submodule.span ℝ {![-1, 1, 0], ![-1, 0, (1 : ℝ)]} : Set (Fin 3 → ℝ)) = {v | v 0 + v 1 + v 2 = 0} ∧
    Module.finrank ℝ (Submodule.span ℝ {![-1, 1, 0], ![-1, 0, (1 : ℝ)]}) = 2 := by
  have h : LinearIndependent ℝ ![![-1, 1, 0], ![-1, 0, (1 : ℝ)]] := by
    rw [LinearIndependent.pair_iff]; intro s t h
    have h1 := congrFun h 1; have h2 := congrFun h 2
    simp at h1 h2; exact ⟨h1, h2⟩
  refine ⟨fun x y z => ⟨fun h => by linarith, fun h => by linarith⟩, h, ?_, dim_2 h⟩
  ext v
  rw [SetLike.mem_coe, Submodule.mem_span_pair]
  constructor
  · rintro ⟨a, b, rfl⟩; change _ = (0 : ℝ); simp
  · intro hv
    have hv' : v 0 + v 1 + v 2 = 0 := hv
    refine ⟨v 1, v 2, ?_⟩
    ext i; fin_cases i <;> simp
    linarith

/-- Matrika iz kviza s parametrom. -/
def KA (a : ℝ) : Matrix (Fin 3) (Fin 3) ℝ := !![1, 1, 0; 0, 1, a; 1, 0, 1]

/-- Kviz: determinanta s parametrom.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#kviz-parameter
besedilo: »$\det = 1 \cdot (1 - 0) - 1 \cdot (0 - a) + 0 = 1 + a$, kar je $0$ pri $a = -1$. Takrat velja $(1,1,0) - (0,1,-1) = (1,0,1)$.« -/
theorem kviz_parameter (a : ℝ) : (KA a).det = 1 * (1 - 0) - 1 * (0 - a) + 0 ∧ 1 * (1 - 0) - 1 * (0 - a) + 0 = 1 + a ∧
    (1 + a = 0 ↔ a = -1) ∧ ![1, 1, 0] - ![0, 1, -1] = ![1, 0, (1 : ℝ)] := by
  refine ⟨?_, by ring, ⟨fun h => by linarith, fun h => by linarith⟩, by
    ext i; fin_cases i <;> norm_num⟩
  rw [KA]; simp [Matrix.det_fin_three]

/-- Kviz: a = 0.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#kviz-a-0
besedilo: »Pri $a = 0$ je determinanta $1 \neq 0$. Ničla v vektorju še ne pomeni odvisnosti.« -/
theorem kviz_a0 : (KA 0).det = 1 ∧ (1 : ℝ) ≠ 0 ∧ LinearIndependent ℝ ![![1, 1, 0], ![0, 1, 0], ![1, 0, (1 : ℝ)]] := by
  have h : (KA 0).det = 1 := by rw [(kviz_parameter 0).1]; norm_num
  refine ⟨h, one_ne_zero, (trije_det _).mpr ?_⟩
  change (KA 0).det ≠ 0
  rw [h]; exact one_ne_zero

/-- Kviz: a = 1.
trditev: UNI-ULFMF-ALGEBRA1/vektorski-prostori#kviz-a-1
besedilo: »Pri $a = 1$ je determinanta $2$« -/
theorem kviz_a1 : (KA 1).det = 2 := by rw [(kviz_parameter 1).1]; norm_num

end Evklid.Lekcije.UNI_ULFMF_ALGEBRA1.VektorskiProstori
