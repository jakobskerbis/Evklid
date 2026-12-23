/-
vir: content/lessons/UNI-ULFMF-ALGEBRA2/grupe.md
sha256: 59b1cbf23013f860d6996cda76680f846633999296934798a19ce75209dc3734
Model: grupa je `Group G` (operacija je množenje, enota 1), podgrupa `Subgroup G`, homomorfizem `G →* K`, red elementa
`orderOf`, `ℤ_n` je `ZMod n`. Permutacije iz S₅, S₇ in S₃ so elementi `Equiv.Perm (Fin n)`; točke 1, …, n so ostanki po
modulu n (točka n je 0), `c[1, 3, 5]` je cikel (1 3 5), produkt στ pomeni najprej τ, nato σ. Tip permutacije je
`cycleType` (dolžine ciklov brez negibnih točk). `GL_n(ℝ)` je `GL (Fin n) ℝ`, `ℝ \ {0}` je `ℝˣ`.
Ni v Leanu: zgodba o ikozaedru, osi in vrtenja telesa (štetje osi v 3. primeru, tir in stabilizator oglišča; dokazana je le
vsota 60), simetrije trikotnika kot gibanja ravnine (dokazane so trditve o S₃), da je
grupa vrtenj ikozaedra izomorfna A₅ in da je vsaka grupa reda 15 ciklična, risbe, biologija kapsid, zgodovina, naloge
brez trditve, nasveti.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFMF_ALGEBRA2.Grupe

open Equiv Finset Matrix
open scoped Nat Pointwise MatrixGroups

/-- Prvi aksiom grupe.
trditev: UNI-ULFMF-ALGEBRA2/grupe#asociativnost
besedilo: »**asociativnost:** $(a \ast b) \ast c = a \ast (b \ast c)$ za vse $a, b, c$;« -/
theorem asociativnost {G : Type*} [Group G] : ∀ a b c : G, (a * b) * c = a * (b * c) := mul_assoc

/-- Drugi aksiom grupe.
trditev: UNI-ULFMF-ALGEBRA2/grupe#enota
besedilo: »**enota:** obstaja $e \in G$ z $e \ast a = a \ast e = a$ za vse $a$;« -/
theorem enota {G : Type*} [Group G] : ∃ e : G, ∀ a : G, e * a = a ∧ a * e = a :=
  ⟨1, fun a => ⟨one_mul a, mul_one a⟩⟩

/-- Tretji aksiom grupe; `e` je enota.
trditev: UNI-ULFMF-ALGEBRA2/grupe#inverzi
besedilo: »**inverzi:** za vsak $a$ obstaja $a^{-1}$ z $a \ast a^{-1} = a^{-1} \ast a = e$.« -/
theorem inverzi {G : Type*} [Group G] : ∀ a : G, ∃ b : G, a * b = 1 ∧ b * a = 1 :=
  fun a => ⟨a⁻¹, mul_inv_cancel a, inv_mul_cancel a⟩

/-- Grupa z `ab = ba` je natanko komutativna (Abelova) grupa.
trditev: UNI-ULFMF-ALGEBRA2/grupe#komutativna
besedilo: »Če velja še $a \ast b = b \ast a$ za vse $a, b$, je grupa **komutativna** (Abelova).« -/
theorem komutativna {G : Type*} [g : Group G] :
    (∀ a b : G, a * b = b * a) ↔ ∃ h : CommGroup G, h.toGroup = g := by
  constructor
  · intro h
    exact ⟨{ g with mul_comm := h }, rfl⟩
  · rintro ⟨h, rfl⟩ a b
    exact mul_comm a b

/-- Primeri grup in neprimera.
trditev: UNI-ULFMF-ALGEBRA2/grupe#primeri
besedilo: »Primeri: $(\mathbb Z, +)$ z enoto $0$; $(\mathbb R \setminus \{0\}, \cdot)$ z enoto $1$; $\mathrm{GL}_n(\mathbb R)$ (obrnljive matrike $n \times n$ z množenjem), ki za $n \ge 2$ ni komutativna; $\mathbb Z_n = \{0, 1, \dots, n - 1\}$ s seštevanjem po modulu $n$. Ni grupa: $(\mathbb N, +)$, ker $3$ nima nasprotnega elementa; $(\mathbb Z, \cdot)$, ker $2$ nima obratnega.« -/
theorem primeri : (∀ z : ℤ, z + 0 = z ∧ 0 + z = z ∧ z + -z = 0) ∧
    (∀ u : ℝˣ, u * 1 = u ∧ 1 * u = u ∧ u * u⁻¹ = 1) ∧
    (∀ (n : ℕ) (A : GL (Fin n) ℝ), A * A⁻¹ = 1) ∧
    (∀ k : ℕ, ∃ A B : GL (Fin (k + 2)) ℝ, A * B ≠ B * A) ∧
    (∀ (k : ℕ) (a b : Fin (k + 1)), ((a + b : Fin (k + 1)) : ℕ) = (a + b) % (k + 1)) ∧
    (∀ (k : ℕ) (a : Fin (k + 1)), a + -a = 0) ∧
    (¬ ∃ m : ℕ, 3 + m = 0) ∧ ¬ ∃ m : ℤ, 2 * m = 1 := by
  refine ⟨fun z => by simp, fun u => by simp, fun n A => mul_inv_cancel A, fun k => ?_, fun k a b => Fin.val_add a b,
    fun k a => add_neg_cancel a, by simp, by omega⟩
  have h01 : (0 : Fin (k + 2)) ≠ 1 := by simp
  have h := fun (i j : Fin (k + 2)) (hij : i ≠ j) (x : ℝ) => transvection_mul_transvection_same i j hij x (-x)
  have h' := fun (i j : Fin (k + 2)) (hij : i ≠ j) (x : ℝ) => transvection_mul_transvection_same i j hij (-x) x
  refine ⟨⟨transvection 0 1 1, transvection 0 1 (-1), by simp [h _ _ h01], by simp [h' _ _ h01]⟩,
    ⟨transvection 1 0 1, transvection 1 0 (-1), by simp [h _ _ h01.symm], by simp [h' _ _ h01.symm]⟩, fun hc => ?_⟩
  have h2 := congrArg (fun M : GL (Fin (k + 2)) ℝ => (M : Matrix (Fin (k + 2)) (Fin (k + 2)) ℝ) 0 0) hc
  simp [transvection, Matrix.add_mul, Matrix.mul_add, h01.symm] at h2

/-- Ortogonalne matrike so grupa za množenje.
trditev: UNI-ULFMF-ALGEBRA2/grupe#ortogonalne
besedilo: »(Da: $Q_1Q_2$ je ortogonalna, $Q^{-1} = Q^T$ je ortogonalna, $I$ je enota.)« -/
theorem ortogonalne {n : ℕ} (P Q : Matrix (Fin n) (Fin n) ℝ) (hP : P ∈ orthogonalGroup (Fin n) ℝ)
    (hQ : Q ∈ orthogonalGroup (Fin n) ℝ) : P * Q ∈ orthogonalGroup (Fin n) ℝ ∧ Q⁻¹ = Qᵀ ∧
    Q⁻¹ ∈ orthogonalGroup (Fin n) ℝ ∧ (1 : Matrix (Fin n) (Fin n) ℝ) ∈ orthogonalGroup (Fin n) ℝ := by
  have h1 : Q * Qᵀ = 1 := by simpa [star_eq_conjTranspose] using (mem_orthogonalGroup_iff (Fin n) ℝ).1 hQ
  have h2 : Q⁻¹ = Qᵀ := inv_eq_right_inv h1
  refine ⟨mul_mem hP hQ, h2, ?_, one_mem _⟩
  rw [h2, mem_orthogonalGroup_iff]
  simpa [star_eq_conjTranspose] using mul_eq_one_comm.1 h1

example := ortogonalne (n := 2) 1 1 (one_mem _) (one_mem _)

/-- Enoličnost enote in inverza, inverz produkta, krajšanje.
trditev: UNI-ULFMF-ALGEBRA2/grupe#prve-lastnosti
besedilo: »V grupi je enota ena sama, vsak element ima en sam inverz, velja $(ab)^{-1} = b^{-1}a^{-1}$ in krajšanje: iz $ab = ac$ sledi $b = c$.« -/
theorem prve_lastnosti {G : Type*} [Group G] : (∃! e : G, ∀ a : G, e * a = a ∧ a * e = a) ∧
    (∀ a : G, ∃! b : G, a * b = 1 ∧ b * a = 1) ∧ (∀ a b : G, (a * b)⁻¹ = b⁻¹ * a⁻¹) ∧
    ∀ a b c : G, a * b = a * c → b = c := by
  refine ⟨⟨1, by simp, fun e he => by simpa using (he 1).1⟩,
    fun a => ⟨a⁻¹, by simp, fun b hb => eq_inv_of_mul_eq_one_right hb.1⟩, mul_inv_rev, fun a b c h => mul_left_cancel h⟩

example := (prve_lastnosti (G := Perm (Fin 3))).2.2.2 1 1 1 rfl

/-- Koraki dokaza prvih lastnosti.
trditev: UNI-ULFMF-ALGEBRA2/grupe#prve-dokaz
besedilo: »**Dokaz.** Če sta $e$ in $e'$ enoti, je $e = ee' = e'$. Če sta $b$ in $c$ inverza od $a$, je $b = b(ac) = (ba)c = c$. Ker je $(ab)(b^{-1}a^{-1}) = a(bb^{-1})a^{-1} = e$, je $b^{-1}a^{-1}$ inverz od $ab$. Krajšanje: obe strani $ab = ac$ pomnožimo z leve z $a^{-1}$. $\square$« -/
theorem prve_dokaz {G : Type*} [Group G] (e e' a b c d : G) (he : ∀ x, e * x = x ∧ x * e = x)
    (he' : ∀ x, e' * x = x ∧ x * e' = x) (hb : a * b = 1 ∧ b * a = 1) (hc : a * c = 1 ∧ c * a = 1) :
    (e = e * e' ∧ e * e' = e') ∧ (b = b * (a * c) ∧ b * (a * c) = (b * a) * c ∧ (b * a) * c = c) ∧
    ((a * d) * (d⁻¹ * a⁻¹) = a * (d * d⁻¹) * a⁻¹ ∧ a * (d * d⁻¹) * a⁻¹ = 1 ∧ (a * d)⁻¹ = d⁻¹ * a⁻¹) ∧
    ∀ x y : G, a * x = a * y → a⁻¹ * (a * x) = a⁻¹ * (a * y) ∧ x = y := by
  refine ⟨⟨((he' e).2).symm, (he e').1⟩, ⟨by simp [hc.1], (mul_assoc b a c).symm, by simp [hb.2]⟩,
    ⟨by group, by group, mul_inv_rev a d⟩, fun x y h => ⟨by rw [h], mul_left_cancel h⟩⟩

example := prve_dokaz (G := Perm (Fin 3)) 1 1 1 1 1 1 (by simp) (by simp) (by simp) (by simp)

/-- Red elementa, ciklična grupa, `ℤ_n` z generatorjem 1.
trditev: UNI-ULFMF-ALGEBRA2/grupe#red-elementa
besedilo: »**Red elementa** $a$ je najmanjši $k \ge 1$ z $a^k = e$ (če obstaja). Grupa je **ciklična**, če obstaja $g$, da je vsak element cela potenca $g$ (tudi $g^0 = e$ in $g^{-k} = (g^{-1})^k$); tedaj $G = \langle g \rangle$. $\mathbb Z_n$ je ciklična z generatorjem $1$.« -/
theorem red_elementa {G : Type*} [Group G] :
    (∀ a : G, (∃ k ≥ 1, a ^ k = 1) → IsLeast {k : ℕ | 1 ≤ k ∧ a ^ k = 1} (orderOf a)) ∧
    (IsCyclic G ↔ ∃ g : G, ∀ x : G, ∃ k : ℤ, x = g ^ k) ∧
    (∀ (g : G) (k : ℕ), g ^ 0 = 1 ∧ g ^ (-(k : ℤ)) = g⁻¹ ^ k) ∧
    (∀ g : G, (∀ x : G, ∃ k : ℤ, x = g ^ k) ↔ Subgroup.zpowers g = ⊤) ∧
    ∀ (n : ℕ) (x : ZMod n), ∃ k : ℤ, x = k • (1 : ZMod n) := by
  refine ⟨?_, ?_, fun g k => by simp, ?_, fun n x => ?_⟩
  · rintro a ⟨k, hk, ha⟩
    have hp : 0 < orderOf a := orderOf_pos_iff.2 (isOfFinOrder_iff_pow_eq_one.2 ⟨k, hk, ha⟩)
    exact ⟨⟨hp, pow_orderOf_eq_one a⟩, fun m hm => orderOf_le_of_pow_eq_one hm.1 hm.2⟩
  · constructor
    · rintro ⟨g, hg⟩
      exact ⟨g, fun x => by obtain ⟨k, hk⟩ := hg x; exact ⟨k, hk.symm⟩⟩
    · rintro ⟨g, hg⟩
      exact ⟨g, fun x => by obtain ⟨k, hk⟩ := hg x; exact ⟨k, hk.symm⟩⟩
  · intro g
    rw [Subgroup.eq_top_iff']
    exact forall_congr' fun x => by simp only [Subgroup.mem_zpowers_iff, eq_comm]
  · obtain ⟨k, hk⟩ := ZMod.intCast_surjective x
    exact ⟨k, by simp [hk]⟩

example := (red_elementa (G := Perm (Fin 3))).1 1 ⟨1, le_rfl, by simp⟩

/-- Red elementa 4 v ℤ₆.
trditev: UNI-ULFMF-ALGEBRA2/grupe#red-stiri
besedilo: »($4, 8 \equiv 2, 12 \equiv 0$, torej red $3$.)« -/
theorem red_stiri : (4 + 4 : ZMod 6) = 2 ∧ (4 + 4 + 4 : ZMod 6) = 0 ∧ addOrderOf (4 : ZMod 6) = 3 := by
  have : Fact (Nat.Prime 3) := ⟨by norm_num⟩
  exact ⟨by decide, by decide, addOrderOf_eq_prime (by decide) (by decide)⟩

/-- Podmnožica je podgrupa natanko tedaj, ko je za isto operacijo sama grupa.
trditev: UNI-ULFMF-ALGEBRA2/grupe#podgrupa
besedilo: »Podmnožica $H \subseteq G$ je **podgrupa** ($H \le G$), če je za isto operacijo sama grupa.« -/
theorem podgrupa {G : Type*} [Group G] (H : Set G) : (∃ K : Subgroup G, (K : Set G) = H) ↔
    ∃ g : Group H, ∀ a b : H, ((g.mul a b : H) : G) = (a : G) * b := by
  constructor
  · rintro ⟨K, rfl⟩
    exact ⟨inferInstanceAs (Group K), fun a b => rfl⟩
  · rintro ⟨g, hg⟩
    have hm : ∀ a b : H, ((a * b : H) : G) = (a : G) * b := hg
    have h1 : ((1 : H) : G) = 1 := by
      have := hm 1 1
      rw [mul_one] at this
      exact (mul_eq_left (a := ((1 : H) : G))).1 (by simpa using this.symm)
    refine ⟨{ carrier := H, mul_mem' := fun {a b} ha hb => ?_, one_mem' := ?_, inv_mem' := fun {a} ha => ?_ }, rfl⟩
    · rw [← hm ⟨a, ha⟩ ⟨b, hb⟩]; exact Subtype.property _
    · rw [← h1]; exact Subtype.property _
    · have h := hm ⟨a, ha⟩ (⟨a, ha⟩ : H)⁻¹
      rw [mul_inv_cancel, h1] at h
      rw [show a⁻¹ = (((⟨a, ha⟩ : H)⁻¹ : H) : G) from (eq_inv_of_mul_eq_one_right h.symm).symm]
      exact Subtype.property _

/-- Dokaz kriterija za podgrupo: iz `ab⁻¹ ∈ H` sledijo enota, inverzi in zaprtost; podgrupa pogoju zadošča.
trditev: UNI-ULFMF-ALGEBRA2/grupe#kriterij
besedilo: »**Dokaz.** Podgrupa očitno zadošča pogoju. Obratno: vzemimo $a \in H$; za $b = a$ je $e = aa^{-1} \in H$. Iz $e, b \in H$ sledi $b^{-1} = eb^{-1} \in H$. Za $a, b \in H$ je zato $ab = a(b^{-1})^{-1} \in H$. Asociativnost se podeduje iz $G$. $\square$« -/
theorem kriterij {G : Type*} [Group G] :
    (∀ (K : Subgroup G) (a b : G), a ∈ K → b ∈ K → a * b⁻¹ ∈ K) ∧
    ∀ H : Set G, H.Nonempty → (∀ a ∈ H, ∀ b ∈ H, a * b⁻¹ ∈ H) →
      (∀ a ∈ H, 1 = a * a⁻¹ ∧ (1 : G) ∈ H) ∧ (∀ b ∈ H, b⁻¹ = 1 * b⁻¹ ∧ b⁻¹ ∈ H) ∧
      (∀ a ∈ H, ∀ b ∈ H, a * b = a * b⁻¹⁻¹ ∧ a * b ∈ H) ∧ ∃ K : Subgroup G, (K : Set G) = H := by
  refine ⟨fun K a b ha hb => K.mul_mem ha (K.inv_mem hb), fun H ⟨a₀, h₀⟩ h => ?_⟩
  have h1 : (1 : G) ∈ H := by simpa using h a₀ h₀ a₀ h₀
  have hi : ∀ b ∈ H, b⁻¹ ∈ H := fun b hb => by simpa using h 1 h1 b hb
  have hm : ∀ a ∈ H, ∀ b ∈ H, a * b ∈ H := fun a ha b hb => by simpa using h a ha b⁻¹ (hi b hb)
  exact ⟨fun a _ => ⟨by simp, h1⟩, fun b hb => ⟨by simp, hi b hb⟩, fun a ha b hb => ⟨by simp, hm a ha b hb⟩,
    ⟨{ carrier := H, mul_mem' := fun {a b} ha hb => hm a ha b hb, one_mem' := h1, inv_mem' := fun {a} ha => hi a ha }, rfl⟩⟩

example := (kriterij (G := Perm (Fin 3))).2 {1} ⟨1, rfl⟩ (by simp)

/-- Primeri podgrup.
trditev: UNI-ULFMF-ALGEBRA2/grupe#podgrupe-primeri
besedilo: »Primeri: $\mathrm{SO}(n) \le \mathrm O(n) \le \mathrm{GL}_n(\mathbb R)$; $n\mathbb Z \le \mathbb Z$; $\{0, 2, 4\} \le \mathbb Z_6$.« -/
theorem podgrupe_primeri (n : ℕ) (m : ℤ) :
    (∀ Q : Matrix (Fin n) (Fin n) ℝ, Q ∈ specialOrthogonalGroup (Fin n) ℝ ↔ Q ∈ orthogonalGroup (Fin n) ℝ ∧ Q.det = 1) ∧
    (∀ Q ∈ orthogonalGroup (Fin n) ℝ, ∃ A : GL (Fin n) ℝ, (A : Matrix (Fin n) (Fin n) ℝ) = Q) ∧
    (∃ K : AddSubgroup ℤ, (K : Set ℤ) = {x | ∃ k, x = m * k}) ∧
    ∃ K : AddSubgroup (ZMod 6), (K : Set (ZMod 6)) = {0, 2, 4} := by
  refine ⟨fun Q => mem_specialOrthogonalGroup_iff, fun Q hQ => ?_, ⟨AddSubgroup.zmultiples m, ?_⟩,
    ⟨{ carrier := {0, 2, 4}, add_mem' := ?_, zero_mem' := by simp, neg_mem' := ?_ }, rfl⟩⟩
  · have h1 : Q * Qᵀ = 1 := by simpa [star_eq_conjTranspose] using (mem_orthogonalGroup_iff (Fin n) ℝ).1 hQ
    exact ⟨⟨Q, Qᵀ, h1, mul_eq_one_comm.1 h1⟩, rfl⟩
  · ext x
    simp [AddSubgroup.mem_zmultiples_iff, eq_comm, mul_comm]
  · intro a b; revert a b; simp only [Set.mem_insert_iff, Set.mem_singleton_iff]; decide
  · intro a; revert a; simp only [Set.mem_insert_iff, Set.mem_singleton_iff]; decide

example := (podgrupe_primeri 2 3).2.1 1 (one_mem _)

/-- Levi odsek.
trditev: UNI-ULFMF-ALGEBRA2/grupe#odsek
besedilo: »Za $H \le G$ in $a \in G$ je $aH = \{ah : h \in H\}$ **levi odsek** podgrupe $H$.« -/
theorem odsek {G : Type*} [Group G] (H : Subgroup G) (a : G) : a • (H : Set G) = {x | ∃ h ∈ H, x = a * h} := by
  ext x
  simp [Set.mem_smul_set, eq_comm]

/-- Lagrangeov izrek.
trditev: UNI-ULFMF-ALGEBRA2/grupe#lagrange
besedilo: »**Izrek (Lagrange).** Če je $G$ končna in $H \le G$, potem $\lvert H \rvert$ deli $\lvert G \rvert$.« -/
theorem lagrange {G : Type*} [Group G] [Finite G] (H : Subgroup G) : Nat.card H ∣ Nat.card G :=
  H.card_subgroup_dvd_card

/-- Pomožno: odseka s skupnim elementom sta enaka.
pomozno -/
theorem odseka_enaka {G : Type*} [Group G] (H : Subgroup G) (a b x : G) (ha : x ∈ a • (H : Set G))
    (hb : x ∈ b • (H : Set G)) : a • (H : Set G) = b • (H : Set G) := by
  rw [mem_leftCoset_iff] at ha hb
  rw [leftCoset_eq_iff]
  have := H.mul_mem ha (H.inv_mem hb)
  simpa [mul_assoc] using this

/-- Pomožno: število elementov grupe je število odsekov krat red podgrupe.
pomozno -/
theorem stevilo_odsekov {G : Type*} [Group G] (H : Subgroup G) :
    Nat.card G = Nat.card (G ⧸ H) * Nat.card H := by
  rw [mul_comm, ← H.card_mul_index]; rfl

/-- Dokaz Lagrangeovega izreka po korakih; `G ⧸ H` je množica levih odsekov.
trditev: UNI-ULFMF-ALGEBRA2/grupe#lagrange-dokaz
besedilo: »**Dokaz.** (i) Vsak odsek ima $\lvert H \rvert$ elementov: preslikava $h \mapsto ah$ je injektivna zaradi krajšanja. (ii) Dva odseka sta enaka ali disjunktna: če je $x \in aH \cap bH$, je $x = ah_1 = bh_2$, torej $a = bh_2h_1^{-1} \in bH$ in $aH \subseteq bH$; simetrično $bH \subseteq aH$. (iii) Vsak $a$ leži v $aH$, saj $e \in H$. Odseki torej razdelijo $G$ na enako velike kose, zato $\lvert G \rvert = k \cdot \lvert H \rvert$, kjer je $k$ število odsekov. $\square$« -/
theorem lagrange_dokaz {G : Type*} [Group G] [Finite G] (H : Subgroup G) :
    (∀ a : G, Function.Injective (fun h : H => a * (h : G)) ∧ Nat.card ↑(a • (H : Set G)) = Nat.card H) ∧
    (∀ a b x h₁ h₂ : G, h₁ ∈ H → h₂ ∈ H → x = a * h₁ → x = b * h₂ → a = b * h₂ * h₁⁻¹ ∧ a ∈ b • (H : Set G) ∧
      a • (H : Set G) = b • (H : Set G)) ∧
    (∀ a : G, a ∈ a • (H : Set G)) ∧ Nat.card G = Nat.card (G ⧸ H) * Nat.card H := by
  refine ⟨fun a => ⟨fun h k hk => Subtype.ext (mul_left_cancel hk), Nat.card_congr (Subgroup.leftCosetEquivSubgroup a)⟩,
    fun a b x h₁ h₂ m₁ m₂ e₁ e₂ => ?_, fun a => mem_own_leftCoset H.toSubmonoid a, stevilo_odsekov H⟩
  have ha : a = b * h₂ * h₁⁻¹ := by rw [← e₂, e₁]; simp
  have hx : a ∈ b • (H : Set G) := by
    rw [mem_leftCoset_iff, ha]
    simpa [mul_assoc] using H.mul_mem m₂ (H.inv_mem m₁)
  exact ⟨ha, hx, odseka_enaka H a b a (mem_own_leftCoset H.toSubmonoid a) hx⟩

example := (lagrange_dokaz (⊤ : Subgroup (Perm (Fin 3)))).2.1 1 1 1 1 1 trivial trivial (by simp) (by simp)

/-- Disjunktni cikli komutirajo, red cikla je njegova dolžina (število premaknjenih točk).
trditev: UNI-ULFMF-ALGEBRA2/grupe#cikli
besedilo: »disjunktni cikli komutirajo, cikel dolžine $k$ ima red $k$« -/
theorem cikli {n : ℕ} : (∀ σ τ : Perm (Fin n), σ.Disjoint τ → σ * τ = τ * σ) ∧
    ∀ σ : Perm (Fin n), σ.IsCycle → orderOf σ = #σ.support :=
  ⟨fun _ _ h => h.commute, fun _ h => h.orderOf⟩

example := (cikli (n := 3)).1 1 1 (Equiv.Perm.disjoint_one_left 1)

/-- Predznak pove parnost števila transpozicij; sode permutacije so grupa reda n!/2.
trditev: UNI-ULFMF-ALGEBRA2/grupe#predznak
besedilo: »**Predznak** $\operatorname{sgn}\sigma$ je $+1$, če je $\sigma$ produkt sodega števila transpozicij (soda permutacija), in $-1$ sicer. Sode permutacije tvorijo **alternirajočo grupo** $A_n$ reda $\frac{n!}{2}$ (za $n \ge 2$)« -/
theorem predznak (n : ℕ) :
    (∀ σ : Perm (Fin n), Perm.sign σ = 1 ↔
      ∃ l : List (Perm (Fin n)), (∀ t ∈ l, t.IsSwap) ∧ l.prod = σ ∧ Even l.length) ∧
    (∀ σ : Perm (Fin n), Perm.sign σ ≠ 1 → Perm.sign σ = -1) ∧
    (∀ σ : Perm (Fin n), σ ∈ alternatingGroup (Fin n) ↔ Perm.sign σ = 1) ∧
    (2 ≤ n → Nat.card (alternatingGroup (Fin n)) = n ! / 2) := by
  refine ⟨fun σ => ?_, fun σ h => (Int.units_eq_one_or _).resolve_left h, fun σ => Perm.mem_alternatingGroup, fun hn => ?_⟩
  · constructor
    · intro h
      obtain ⟨l, hl, hs⟩ := (Perm.truncSwapFactors σ).out
      refine ⟨l, hs, hl, ?_⟩
      rw [← hl, Perm.sign_prod_list_swap hs] at h
      by_contra ho
      rw [Nat.not_even_iff_odd] at ho
      rw [ho.neg_one_pow] at h
      exact absurd h (by decide)
    · rintro ⟨l, hs, rfl, he⟩
      rw [Perm.sign_prod_list_swap hs, he.neg_one_pow]
  · have : Nontrivial (Fin n) := Fin.nontrivial_iff_two_le.2 hn
    have h := two_mul_card_alternatingGroup (α := Fin n)
    rw [Fintype.card_perm, Fintype.card_fin] at h
    rw [Nat.card_eq_fintype_card]
    omega

example := (predznak 3).2.2.2 (by norm_num)

/-- Homomorfizem, izomorfizem, jedro in slika.
trditev: UNI-ULFMF-ALGEBRA2/grupe#homomorfizem
besedilo: »**Definicija.** Preslikava $f\colon G \to K$ med grupama je **homomorfizem**, če je $f(ab) = f(a)f(b)$ za vse $a, b \in G$. Bijektiven homomorfizem je **izomorfizem** ($G \cong K$). **Jedro** je $\ker f = \{a \in G : f(a) = e_K\}$, **slika** pa $\operatorname{im} f = f(G)$.« -/
theorem homomorfizem {G K : Type*} [Group G] [Group K] :
    (∀ f : G → K, (∃ F : G →* K, ⇑F = f) ↔ ∀ a b, f (a * b) = f a * f b) ∧
    (∀ f : G →* K, Function.Bijective f ↔ ∃ F : G ≃* K, F.toMonoidHom = f) ∧
    ∀ f : G →* K, (f.ker : Set G) = {a | f a = 1} ∧ (f.range : Set K) = Set.range f := by
  refine ⟨fun f => ⟨?_, fun h => ⟨MonoidHom.mk' f h, rfl⟩⟩, fun f => ⟨fun h => ⟨MulEquiv.ofBijective f h, rfl⟩, ?_⟩,
    fun f => ⟨rfl, f.coe_range⟩⟩
  · rintro ⟨F, rfl⟩ a b; exact map_mul F a b
  · rintro ⟨F, rfl⟩; exact F.bijective

/-- Lastnosti homomorfizma.
trditev: UNI-ULFMF-ALGEBRA2/grupe#homo-lastnosti
besedilo: »Za homomorfizem velja $f(e_G) = e_K$ in $f(a^{-1}) = f(a)^{-1}$; $\ker f$ je podgrupa v $G$, $\operatorname{im} f$ je podgrupa v $K$; $f$ je injektiven natanko tedaj, ko je $\ker f = \{e_G\}$.« -/
theorem homo_lastnosti {G K : Type*} [Group G] [Group K] (f : G →* K) :
    f 1 = 1 ∧ (∀ a, f a⁻¹ = (f a)⁻¹) ∧ (∃ H : Subgroup G, (H : Set G) = {a | f a = 1}) ∧
    (∃ H : Subgroup K, (H : Set K) = Set.range f) ∧ (Function.Injective f ↔ {a | f a = 1} = {1}) := by
  refine ⟨map_one f, map_inv f, ⟨f.ker, rfl⟩, ⟨f.range, f.coe_range⟩, ?_⟩
  rw [injective_iff_map_eq_one]
  constructor
  · intro h; ext a; exact ⟨fun ha => h a ha, fun ha => by rw [Set.mem_singleton_iff.1 ha]; exact map_one f⟩
  · intro h a ha
    have : a ∈ {a | f a = 1} := ha
    rw [h] at this; exact this

/-- Koraki dokaza lastnosti homomorfizma.
trditev: UNI-ULFMF-ALGEBRA2/grupe#homo-dokaz
besedilo: »**Dokaz.** Iz $f(e) = f(ee) = f(e)f(e)$ s krajšanjem $f(e) = e_K$. Iz $f(a)f(a^{-1}) = f(e) = e_K$ sledi $f(a^{-1}) = f(a)^{-1}$. Za $a, b \in \ker f$ je $f(ab^{-1}) = e_K e_K^{-1} = e_K$, zato je $\ker f$ po kriteriju podgrupa; za sliko podobno. Če je $f$ injektiven, je v jedru le $e_G$. Obratno: iz $f(a) = f(b)$ sledi $f(ab^{-1}) = e_K$, torej $ab^{-1} \in \ker f = \{e\}$ in $a = b$. $\square$« -/
theorem homo_dokaz {G K : Type*} [Group G] [Group K] (f : G →* K) :
    (f 1 = f (1 * 1) ∧ f (1 * 1) = f 1 * f 1 ∧ f 1 = 1) ∧
    (∀ a, f a * f a⁻¹ = f 1 ∧ f 1 = 1 ∧ f a⁻¹ = (f a)⁻¹) ∧
    (∀ a b, f a = 1 → f b = 1 → f (a * b⁻¹) = 1 * 1⁻¹ ∧ (1 : K) * 1⁻¹ = 1) ∧
    (∀ x ∈ Set.range f, ∀ y ∈ Set.range f, x * y⁻¹ ∈ Set.range f) ∧
    (Function.Injective f → ∀ a, f a = 1 → a = 1) ∧
    ((∀ a, f a = 1 → a = 1) → ∀ a b, f a = f b → f (a * b⁻¹) = 1 ∧ a * b⁻¹ = 1 ∧ a = b) := by
  refine ⟨by simp, fun a => ⟨by rw [← map_mul]; simp, by simp, by simp⟩, fun a b ha hb => by simp [ha, hb], ?_,
    fun h a ha => h (by rw [ha, map_one]), fun h a b hab => ?_⟩
  · rintro x ⟨a, rfl⟩ y ⟨b, rfl⟩
    exact ⟨a * b⁻¹, by simp⟩
  · have h1 : f (a * b⁻¹) = 1 := by simp [hab]
    exact ⟨h1, h _ h1, mul_inv_eq_one.1 (h _ h1)⟩

example := (homo_dokaz (MonoidHom.id (Perm (Fin 3)))).2.2.1 1 1 rfl rfl

/-- Primeri homomorfizmov z jedri; eksponentna funkcija je izomorfizem.
trditev: UNI-ULFMF-ALGEBRA2/grupe#homo-primeri
besedilo: »Primeri: $\det\colon \mathrm{GL}_n(\mathbb R) \to \mathbb R \setminus \{0\}$ z jedrom $\mathrm{SL}_n(\mathbb R)$; $\operatorname{sgn}\colon S_n \to \{1, -1\}$ z jedrom $A_n$; $\exp\colon (\mathbb R, +) \to (\mathbb R_{>0}, \cdot)$ je izomorfizem, saj $e^{x+y} = e^xe^y$.« -/
theorem homo_primeri (n : ℕ) :
    (∀ A B : GL (Fin n) ℝ, GeneralLinearGroup.det (A * B) = GeneralLinearGroup.det A * GeneralLinearGroup.det B) ∧
    (∀ A : GL (Fin n) ℝ, GeneralLinearGroup.det A = 1 ↔
      ∃ S : SpecialLinearGroup (Fin n) ℝ, (S : Matrix (Fin n) (Fin n) ℝ) = A) ∧
    (Perm.sign : Perm (Fin n) →* ℤˣ).ker = alternatingGroup (Fin n) ∧
    (∀ x y : ℝ, Real.exp (x + y) = Real.exp x * Real.exp y) ∧
    Set.BijOn Real.exp Set.univ (Set.Ioi 0) := by
  refine ⟨map_mul _, fun A => ?_, rfl, Real.exp_add, fun x _ => Real.exp_pos x, Real.exp_injective.injOn, fun y hy => ?_⟩
  · rw [Units.ext_iff]
    exact ⟨fun h => ⟨⟨A, h⟩, rfl⟩, fun ⟨S, hS⟩ => by simp [← hS]⟩
  · exact ⟨Real.log y, trivial, Real.exp_log hy⟩

/-- Premik za 1 je bijekcija, ni pa homomorfizem.
trditev: UNI-ULFMF-ALGEBRA2/grupe#premik
besedilo: »$f\colon \mathbb Z \to \mathbb Z$, $f(x) = x + 1$, ni homomorfizem, čeprav je bijekcija« -/
theorem premik : Function.Bijective (fun x : ℤ => x + 1) ∧ ¬ ∃ F : ℤ →+ ℤ, ∀ x, F x = x + 1 := by
  refine ⟨⟨fun a b h => by simpa using h, fun b => ⟨b - 1, by simp⟩⟩, ?_⟩
  rintro ⟨F, h⟩
  have := h 0
  simp at this

/-- Zakaj premik ni homomorfizem.
trditev: UNI-ULFMF-ALGEBRA2/grupe#premik-zakaj
besedilo: »Homomorfizem mora enoto poslati v enoto, $f(0) = 0$. Tu je $f(0) = 1$. Res: $f(1 + 1) = 3$, $f(1) + f(1) = 4$.« -/
theorem premik_zakaj : (∀ F : ℤ →+ ℤ, F 0 = 0) ∧ ∀ f : ℤ → ℤ, (∀ x, f x = x + 1) →
    f 0 = 1 ∧ f (1 + 1) = 3 ∧ f 1 + f 1 = 4 :=
  ⟨fun F => map_zero F, fun f h => by simp only [h]; norm_num⟩

example := premik_zakaj.2 (fun x => x + 1) (fun _ => rfl)

/-- Permutacija σ = (1 3 5)(2 4) v S₅. -/
@[expose] def σ : Perm (Fin 5) := c[1, 3, 5] * c[2, 4]

/-- Permutacija τ = (1 2)(3 4 5) v S₅. -/
@[expose] def τ : Perm (Fin 5) := c[1, 2] * c[3, 4, 5]

/-- Pomožno: red permutacije, preverjen s potencami.
pomozno -/
theorem red_iz_potenc {n : ℕ} (ρ : Perm (Fin n)) (k : ℕ) (hk : 0 < k) (h : ρ ^ k = 1)
    (h' : ∀ m, m < k → 0 < m → ρ ^ m ≠ 1) : orderOf ρ = k := (orderOf_eq_iff hk).2 ⟨h, h'⟩

/-- Pomožno: red σ.
pomozno -/
theorem red_sigma : orderOf σ = 6 := red_iz_potenc _ _ (by norm_num) (by decide) (by decide)

/-- Produkt στ po točkah.
trditev: UNI-ULFMF-ALGEBRA2/grupe#sigma-tau
besedilo: »Točka $2$: $\tau$ v $1$, $\sigma$ v $3$; točka $3$: $\tau$ v $4$, $\sigma$ v $2$. Točka $5$: $\tau$ v $3$, $\sigma$ v $5$, torej negibna. Sledi $\sigma\tau = (1\;4)(2\;3)$.« -/
theorem sigma_tau : (τ 2 = 1 ∧ σ 1 = 3) ∧ (τ 3 = 4 ∧ σ 4 = 2) ∧ (τ 5 = 3 ∧ σ 3 = 5 ∧ (σ * τ) 5 = 5) ∧
    σ * τ = c[1, 4] * c[2, 3] := by decide

/-- Produkt τσ; S₅ ni komutativna.
trditev: UNI-ULFMF-ALGEBRA2/grupe#tau-sigma
besedilo: »Na enak način $\tau\sigma = (1\;4)(2\;5)$. Ker $\sigma\tau \ne \tau\sigma$, $S_5$ ni komutativna.« -/
theorem tau_sigma : τ * σ = c[1, 4] * c[2, 5] ∧ σ * τ ≠ τ * σ ∧ ¬ ∀ a b : Perm (Fin 5), a * b = b * a :=
  ⟨by decide, by decide, fun h => absurd (h σ τ) (by decide)⟩

/-- Red σ.
trditev: UNI-ULFMF-ALGEBRA2/grupe#red-sigma
besedilo: »Red: cikla dolžin $3$ in $2$ dasta $\operatorname{lcm}(3, 2) = 6$.« -/
theorem red_sigma_lcm : orderOf σ = Nat.lcm 3 2 ∧ Nat.lcm 3 2 = 6 := ⟨red_sigma, rfl⟩

/-- Predznak σ: zapis s tremi transpozicijami.
trditev: UNI-ULFMF-ALGEBRA2/grupe#predznak-sigma
besedilo: »Predznak: $2 + 1 = 3$ transpozicije, liha permutacija, $\operatorname{sgn}\sigma = -1$.« -/
theorem predznak_sigma : σ = c[1, 5] * c[1, 3] * c[2, 4] ∧ 2 + 1 = 3 ∧ Perm.sign σ = -1 := by decide

/-- Inverz σ.
trditev: UNI-ULFMF-ALGEBRA2/grupe#inverz-sigma
besedilo: »Inverz: $\sigma^{-1} = (1\;5\;3)(2\;4)$.« -/
theorem inverz_sigma : σ⁻¹ = c[1, 5, 3] * c[2, 4] := by decide

/-- Odgovor prvega primera.
trditev: UNI-ULFMF-ALGEBRA2/grupe#odgovor-sigma
besedilo: »Odgovor: $\sigma\tau = (1\;4)(2\;3)$, $\tau\sigma = (1\;4)(2\;5)$; $\sigma$ ima red $6$, je liha, $\sigma^{-1} = (1\;5\;3)(2\;4)$.« -/
theorem odgovor_sigma : σ * τ = c[1, 4] * c[2, 3] ∧ τ * σ = c[1, 4] * c[2, 5] ∧ orderOf σ = 6 ∧ Perm.sign σ = -1 ∧
    σ⁻¹ = c[1, 5, 3] * c[2, 4] := ⟨by decide, by decide, red_sigma, by decide, by decide⟩

/-- Vsota elementov po redih.
trditev: UNI-ULFMF-ALGEBRA2/grupe#ikozaeder-vsota
besedilo: »Skupaj: $1 + 24 + 20 + 15 = 60$.« -/
theorem ikozaeder_vsota : 1 + 24 + 20 + 15 = 60 := by norm_num

/-- Determinanta kot homomorfizem GL₂(ℝ) → ℝ \ {0}. -/
noncomputable abbrev f : GL (Fin 2) ℝ →* ℝˣ := GeneralLinearGroup.det

/-- Pomožno: vrednost f je determinanta matrike.
pomozno -/
theorem f_vred (A : GL (Fin 2) ℝ) : ((f A : ℝˣ) : ℝ) = (A : Matrix (Fin 2) (Fin 2) ℝ).det := rfl

/-- Pomožno: matrika z neničelno determinanto kot element GL₂.
pomozno -/
theorem obstaja_gl (M : Matrix (Fin 2) (Fin 2) ℝ) (h : M.det ≠ 0) : ∃ A : GL (Fin 2) ℝ, A.val = M :=
  ⟨GeneralLinearGroup.mkOfDetNeZero M h, rfl⟩

/-- Pomožno: strižna matrika je v jedru in ni enota, zato f ni injektiven.
pomozno -/
theorem ni_injektiven : (!![1, 1; 0, 1] : Matrix (Fin 2) (Fin 2) ℝ) ≠ 1 ∧
    (!![1, 1; 0, 1] : Matrix (Fin 2) (Fin 2) ℝ).det = 1 ∧ ¬ Function.Injective f := by
  have h1 : (!![1, 1; 0, 1] : Matrix (Fin 2) (Fin 2) ℝ) ≠ 1 := fun h => by simpa using congrFun (congrFun h 0) 1
  have h2 : (!![1, 1; 0, 1] : Matrix (Fin 2) (Fin 2) ℝ).det = 1 := by simp [det_fin_two]
  refine ⟨h1, h2, fun hi => ?_⟩
  obtain ⟨A, hA⟩ := obstaja_gl _ (by rw [h2]; norm_num)
  have : A = 1 := hi (by rw [map_one]; ext; rw [f_vred]; exact (congrArg det hA).trans h2)
  exact h1 (by rw [← hA, this]; rfl)

/-- Podatki: determinanta produkta, jedro, injektivnost.
trditev: UNI-ULFMF-ALGEBRA2/grupe#det-podatki
besedilo: »$\det(AB) = \det A \cdot \det B$; $\ker f = \{A : f(A) = 1\}$; $f$ injektiven natanko, ko je $\ker f$ trivialno.« -/
theorem det_podatki : (∀ A B : Matrix (Fin 2) (Fin 2) ℝ, (A * B).det = A.det * B.det) ∧
    (f.ker : Set (GL (Fin 2) ℝ)) = {A | f A = 1} ∧ (Function.Injective f ↔ f.ker = ⊥) :=
  ⟨det_mul, rfl, (MonoidHom.ker_eq_bot_iff f).symm⟩

/-- f je homomorfizem.
trditev: UNI-ULFMF-ALGEBRA2/grupe#det-homo
besedilo: »(a) Za $A, B \in \mathrm{GL}_2$ je $f(AB) = \det(AB) = \det A \det B = f(A)f(B)$; $f$ je homomorfizem.« -/
theorem det_homo (A B : GL (Fin 2) ℝ) : ((f (A * B) : ℝˣ) : ℝ) = (A.val * B.val).det ∧
    (A.val * B.val).det = A.val.det * B.val.det ∧ f (A * B) = f A * f B :=
  ⟨rfl, det_mul _ _, map_mul f A B⟩

/-- Pomožno: jedro determinante so matrike iz SL₂.
pomozno -/
theorem v_jedru (A : GL (Fin 2) ℝ) : A ∈ f.ker ↔ ∃ S : SpecialLinearGroup (Fin 2) ℝ, S.val = A.val := by
  rw [MonoidHom.mem_ker, Units.ext_iff]
  exact ⟨fun h => ⟨⟨A.val, h⟩, rfl⟩, fun ⟨S, hS⟩ => by rw [f_vred, ← hS]; exact S.2⟩

/-- Jedro determinante.
trditev: UNI-ULFMF-ALGEBRA2/grupe#det-jedro
besedilo: »Jedro: $\ker f = \{A : \det A = 1\} = \mathrm{SL}_2(\mathbb R)$, po trditvi podgrupa.« -/
theorem det_jedro : (f.ker : Set (GL (Fin 2) ℝ)) = {A | A.val.det = 1} ∧
    (∀ A : GL (Fin 2) ℝ, A ∈ f.ker ↔ ∃ S : SpecialLinearGroup (Fin 2) ℝ, S.val = A.val) ∧
    ∃ K : Subgroup (GL (Fin 2) ℝ), (K : Set (GL (Fin 2) ℝ)) = {A | A.val.det = 1} := by
  have h : (f.ker : Set (GL (Fin 2) ℝ)) = {A | A.val.det = 1} := by
    ext A; exact Units.ext_iff
  exact ⟨h, v_jedru, f.ker, h⟩

/-- Slika determinante.
trditev: UNI-ULFMF-ALGEBRA2/grupe#det-slika
besedilo: »Slika: za vsak $t \ne 0$ je $\det\begin{pmatrix} t & 0 \\ 0 & 1 \end{pmatrix} = t$, zato $\operatorname{im} f = \mathbb R \setminus \{0\}$.« -/
theorem det_slika : (∀ t : ℝ, t ≠ 0 → (!![t, 0; 0, 1] : Matrix (Fin 2) (Fin 2) ℝ).det = t) ∧ Set.range f = Set.univ := by
  have h : ∀ t : ℝ, (!![t, 0; 0, 1] : Matrix (Fin 2) (Fin 2) ℝ).det = t := fun t => by simp [det_fin_two]
  refine ⟨fun t _ => h t, Set.eq_univ_of_forall fun t => ?_⟩
  obtain ⟨A, hA⟩ := obstaja_gl _ (by rw [h t]; exact t.ne_zero)
  exact ⟨A, by ext; rw [f_vred, hA, h]⟩

example := det_slika.1 2 (by norm_num)

/-- f ni injektiven.
trditev: UNI-ULFMF-ALGEBRA2/grupe#det-ni-inj
besedilo: »(b) Matrika $\begin{pmatrix} 1 & 1 \\ 0 & 1 \end{pmatrix} \ne I$ ima determinanto $1$, je v jedru; jedro ni trivialno, $f$ ni injektiven.« -/
theorem det_ni_inj : (!![1, 1; 0, 1] : Matrix (Fin 2) (Fin 2) ℝ) ≠ 1 ∧
    (!![1, 1; 0, 1] : Matrix (Fin 2) (Fin 2) ℝ).det = 1 ∧ f.ker ≠ ⊥ ∧ ¬ Function.Injective f :=
  ⟨ni_injektiven.1, ni_injektiven.2.1, fun h => ni_injektiven.2.2 ((MonoidHom.ker_eq_bot_iff f).1 h), ni_injektiven.2.2⟩

/-- Predstavnik odseka A₀ = diag(2, 1). -/
@[expose] def A₀ : Matrix (Fin 2) (Fin 2) ℝ := !![2, 0; 0, 1]

/-- Pomožno: determinanta A₀.
pomozno -/
theorem det_A₀ : A₀.det = 2 := by simp [A₀, det_fin_two]

/-- Odsek je vsebovan v matrikah z determinanto 2.
trditev: UNI-ULFMF-ALGEBRA2/grupe#odsek-v
besedilo: »(c) Vzemimo $A_0 = \begin{pmatrix} 2 & 0 \\ 0 & 1 \end{pmatrix}$, $\det A_0 = 2$. Za $S \in \mathrm{SL}_2$ je $\det(A_0S) = 2 \cdot 1 = 2$, torej $A_0\,\mathrm{SL}_2 \subseteq \{B : \det B = 2\}$.« -/
theorem odsek_v : A₀ = !![2, 0; 0, 1] ∧ A₀.det = 2 ∧
    (∀ S : SpecialLinearGroup (Fin 2) ℝ, (A₀ * S.val).det = 2 * 1) ∧
    {B | ∃ S : SpecialLinearGroup (Fin 2) ℝ, B = A₀ * S.val} ⊆ {B : Matrix (Fin 2) (Fin 2) ℝ | B.det = 2} := by
  have h : ∀ S : SpecialLinearGroup (Fin 2) ℝ, (A₀ * S.val).det = 2 * 1 := fun S => by rw [det_mul, det_A₀, S.2]
  refine ⟨rfl, det_A₀, h, ?_⟩
  rintro B ⟨S, rfl⟩
  exact (h S).trans (by norm_num)

/-- Obratna vsebovanost.
trditev: UNI-ULFMF-ALGEBRA2/grupe#odsek-iz
besedilo: »Obratno, če je $\det B = 2$, je $\det(A_0^{-1}B) = \frac{2}{2} = 1$, torej $S = A_0^{-1}B \in \mathrm{SL}_2$ in $B = A_0S$.« -/
theorem odsek_iz (B : Matrix (Fin 2) (Fin 2) ℝ) (hB : B.det = 2) : (A₀⁻¹ * B).det = 2 / 2 ∧ (2 / 2 : ℝ) = 1 ∧
    ∃ S : SpecialLinearGroup (Fin 2) ℝ, S.val = A₀⁻¹ * B ∧ B = A₀ * S.val := by
  have h : (A₀⁻¹ * B).det = 2 / 2 := by rw [det_mul, det_nonsing_inv, det_A₀, hB, Ring.inverse_eq_inv']; norm_num
  have hu : IsUnit A₀.det := by rw [det_A₀]; norm_num
  exact ⟨h, by norm_num, ⟨A₀⁻¹ * B, h.trans (by norm_num)⟩, rfl, by simp [mul_nonsing_inv_cancel_left _ _ hu]⟩

example := odsek_iz A₀ det_A₀

/-- Odgovor primera z determinanto; plasti so odseki jedra.
trditev: UNI-ULFMF-ALGEBRA2/grupe#det-odgovor
besedilo: »Odgovor: $f$ je homomorfizem z jedrom $\mathrm{SL}_2(\mathbb R)$ in sliko $\mathbb R \setminus \{0\}$, ni injektiven; matrike z determinanto $2$ so natanko odsek $A_0\,\mathrm{SL}_2(\mathbb R)$ z $A_0 = \operatorname{diag}(2, 1)$. Odseki jedra so ravno »plasti« z isto vrednostjo $f$.« -/
theorem det_odgovor : (∀ A B, f (A * B) = f A * f B) ∧
    (∀ A : GL (Fin 2) ℝ, A ∈ f.ker ↔ ∃ S : SpecialLinearGroup (Fin 2) ℝ, S.val = A.val) ∧ Set.range f = Set.univ ∧
    ¬ Function.Injective f ∧ A₀ = diagonal ![2, 1] ∧
    {B : Matrix (Fin 2) (Fin 2) ℝ | B.det = 2} = {B | ∃ S : SpecialLinearGroup (Fin 2) ℝ, B = A₀ * S.val} ∧
    ∀ A : GL (Fin 2) ℝ, A • (f.ker : Set (GL (Fin 2) ℝ)) = {B | f B = f A} := by
  refine ⟨map_mul f, v_jedru, det_slika.2, ni_injektiven.2.2, ?_, ?_, fun A => ?_⟩
  · ext i j; fin_cases i <;> fin_cases j <;> simp [A₀]
  · refine Set.Subset.antisymm (fun B hB => ?_) odsek_v.2.2.2
    obtain ⟨-, -, S, -, h⟩ := odsek_iz B hB
    exact ⟨S, h⟩
  · ext B
    rw [mem_leftCoset_iff, SetLike.mem_coe, MonoidHom.mem_ker, map_mul, map_inv, inv_mul_eq_one, eq_comm]
    rfl

set_option maxRecDepth 4000 in
/-- Permutacija ρ iz naloge v S₇ (7 je 0). Podane so le slike točk; razcep, red in predznak so sklep.
trditev: UNI-ULFMF-ALGEBRA2/grupe#rho
besedilo: »$\rho = (1\;3)(2\;5)(4\;6\;7)$. Red je $\operatorname{lcm}(2, 2, 3) = 6$. Transpozicij je $1 + 1 + 2 = 4$, zato je $\rho$ soda, $\operatorname{sgn}\rho = 1$.« -/
theorem rho (ρ : Perm (Fin 7)) (h1 : ρ 1 = 3) (h2 : ρ 2 = 5) (h3 : ρ 3 = 1) (h4 : ρ 4 = 6) (h5 : ρ 5 = 2)
    (h6 : ρ 6 = 7) (h7 : ρ 7 = 4) :
    ρ = c[1, 3] * c[2, 5] * c[4, 6, 7] ∧ ρ.cycleType = {2, 2, 3} ∧ orderOf ρ = Nat.lcm (Nat.lcm 2 2) 3 ∧
    Nat.lcm (Nat.lcm 2 2) 3 = 6 ∧ ρ = c[1, 3] * c[2, 5] * (c[4, 7] * c[4, 6]) ∧ 1 + 1 + 2 = 4 ∧ Perm.sign ρ = 1 := by
  have h7' : ρ 0 = 4 := h7
  have h : ρ = c[1, 3] * c[2, 5] * c[4, 6, 7] := by
    ext x; fin_cases x <;> simp [*] <;> decide
  clear h1 h2 h3 h4 h5 h6 h7 h7'
  subst h
  have ht : (c[1, 3] * c[2, 5] * c[4, 6, 7] : Perm (Fin 7)).cycleType = {2, 2, 3} := by
    rw [Perm.Disjoint.cycleType_mul (Perm.disjoint_iff_disjoint_support.2 (by decide)),
      Perm.Disjoint.cycleType_mul (Perm.disjoint_iff_disjoint_support.2 (by decide)),
      Perm.isSwap_iff_cycleType.1 ⟨1, 3, by decide, by decide⟩, Perm.isSwap_iff_cycleType.1 ⟨2, 5, by decide, by decide⟩,
      Perm.IsThreeCycle.cycleType (card_support_eq_three_iff.1 (by decide))]
    rfl
  exact ⟨rfl, ht, red_iz_potenc _ _ (by decide) (by decide) (by decide), by decide, by decide, by decide, by decide⟩

example := rho (c[1, 3] * c[2, 5] * c[4, 6, 7]) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
  (by decide)

/-- Red ni vsota dolžin.
trditev: UNI-ULFMF-ALGEBRA2/grupe#red-ni-vsota
besedilo: »Permutacija $(1\;2\;3)(4\;5)$ nima reda $5$, ampak $\operatorname{lcm}(3, 2) = 6$. Vsota dolžin je le število premaknjenih točk.« -/
theorem red_ni_vsota (ρ : Perm (Fin 5)) (h : ρ = c[1, 2, 3] * c[4, 5]) :
    orderOf ρ ≠ 5 ∧ orderOf ρ = Nat.lcm 3 2 ∧ Nat.lcm 3 2 = 6 ∧ #ρ.support = 3 + 2 := by
  subst h
  have : orderOf (c[1, 2, 3] * c[4, 5] : Perm (Fin 5)) = 6 := red_iz_potenc _ _ (by decide) (by decide) (by decide)
  rw [this]
  decide

example := red_ni_vsota _ rfl

/-- Liha števila niso podgrupa.
trditev: UNI-ULFMF-ALGEBRA2/grupe#liha
besedilo: »Množica lihih celih števil ni podgrupa $(\mathbb Z, +)$: $1 + 1 = 2$ ni liho, $0$ ni v množici.« -/
theorem liha : (¬ ∃ K : AddSubgroup ℤ, (K : Set ℤ) = {x | Odd x}) ∧ ¬ Odd (1 + 1 : ℤ) ∧ ¬ Odd (0 : ℤ) := by
  refine ⟨?_, by decide, by decide⟩
  rintro ⟨K, hK⟩
  have h : (0 : ℤ) ∈ (K : Set ℤ) := K.zero_mem
  rw [hK] at h
  exact absurd h (by decide : ¬ Odd (0 : ℤ))

/-- Inverz produkta obrne vrstni red.
trditev: UNI-ULFMF-ALGEBRA2/grupe#inverz-produkta
besedilo: »V nekomutativni grupi je pravilno $b^{-1}a^{-1}$. Pri matrikah: $(AB)^{-1} = B^{-1}A^{-1}$.« -/
theorem inverz_produkta : (∀ (G : Type) [Group G] (a b : G), (a * b)⁻¹ = b⁻¹ * a⁻¹) ∧
    (∀ (G : Type) [Group G] (a b : G), (a * b)⁻¹ = a⁻¹ * b⁻¹ ↔ a * b = b * a) ∧
    ∀ (n : ℕ) (A B : Matrix (Fin n) (Fin n) ℝ), (A * B)⁻¹ = B⁻¹ * A⁻¹ := by
  refine ⟨fun G _ a b => mul_inv_rev a b, fun G _ a b => ?_, fun n A B => Matrix.mul_inv_rev A B⟩
  rw [← mul_inv_rev b a, _root_.inv_inj]

/-- Povzetek grupe.
trditev: UNI-ULFMF-ALGEBRA2/grupe#povzetek-grupa
besedilo: »Grupa: zaprtost, asociativnost, enota, inverzi; enota in inverzi so enolični, $(ab)^{-1} = b^{-1}a^{-1}$.« -/
theorem povzetek_grupa {G : Type*} [Group G] : (∀ a b c : G, (a * b) * c = a * (b * c)) ∧
    (∃! e : G, ∀ a : G, e * a = a ∧ a * e = a) ∧ (∀ a : G, ∃! b : G, a * b = 1 ∧ b * a = 1) ∧
    ∀ a b : G, (a * b)⁻¹ = b⁻¹ * a⁻¹ :=
  ⟨mul_assoc, prve_lastnosti.1, prve_lastnosti.2.1, mul_inv_rev⟩

/-- Povzetek homomorfizma.
trditev: UNI-ULFMF-ALGEBRA2/grupe#povzetek-homo
besedilo: »Homomorfizem $f(ab) = f(a)f(b)$; $f(e) = e$; jedro in slika sta podgrupi; injektiven natanko pri trivialnem jedru. Primera: $\det$ z jedrom $\mathrm{SL}_n$, $\operatorname{sgn}$ z jedrom $A_n$.« -/
theorem povzetek_homo {G K : Type*} [Group G] [Group K] (f : G →* K) (n : ℕ) : (∀ a b, f (a * b) = f a * f b) ∧ f 1 = 1 ∧
    (∃ H : Subgroup G, (H : Set G) = {a | f a = 1}) ∧ (∃ H : Subgroup K, (H : Set K) = Set.range f) ∧
    (Function.Injective f ↔ {a | f a = 1} = {1}) ∧
    (∀ A : GL (Fin n) ℝ, GeneralLinearGroup.det A = 1 ↔
      ∃ S : SpecialLinearGroup (Fin n) ℝ, (S : Matrix (Fin n) (Fin n) ℝ) = A) ∧
    (Perm.sign : Perm (Fin n) →* ℤˣ).ker = alternatingGroup (Fin n) :=
  ⟨map_mul f, map_one f, (homo_lastnosti f).2.2.1, (homo_lastnosti f).2.2.2.1, (homo_lastnosti f).2.2.2.2,
    (homo_primeri n).2.1, rfl⟩

/-- Permutacije iz S₅ z danim tipom (dolžine ciklov brez negibnih točk). -/
@[expose] def tip (m : Multiset ℕ) : Finset (Perm (Fin 5)) := univ.filter fun g => g.cycleType = m

/-- Pomožno: število permutacij danega tipa.
pomozno -/
theorem st_tip (m : Multiset ℕ) (h : m.sum ≤ 5 ∧ ∀ a ∈ m, 2 ≤ a) :
    #(tip m) = 5 ! / ((5 - m.sum)! * m.prod * ∏ n ∈ m.toFinset, (m.count n)!) := by
  have := Perm.card_of_cycleType (Fin 5) m
  rw [Fintype.card_fin, ite_eq_left h] at this
  exact this

/-- Pomožno: red in predznak po tipu.
pomozno -/
theorem red_tip (m : Multiset ℕ) (g : Perm (Fin 5)) (h : g ∈ tip m) :
    orderOf g = m.lcm ∧ Perm.sign g = (-1) ^ (m.sum + m.card) := by
  have h : g.cycleType = m := by simpa [tip] using h
  exact ⟨by rw [← h, Perm.lcm_cycleType], by rw [← h, Perm.sign_of_cycleType]⟩

/-- Pomožno: vse permutacije tipa imajo isti red in isti predznak.
pomozno -/
theorem slike_tip (m : Multiset ℕ) (h : m.sum ≤ 5 ∧ ∀ a ∈ m, 2 ≤ a) (h0 : 0 < #(tip m)) :
    (tip m).image orderOf = {m.lcm} ∧ (tip m).image Perm.sign = {(-1) ^ (m.sum + m.card)} := by
  have _ := h
  have hn := card_pos.1 h0
  constructor
  · rw [image_congr (g := fun _ => m.lcm) fun g hg => (red_tip m g hg).1, image_const hn]
  · rw [image_congr (g := fun _ => (-1) ^ (m.sum + m.card)) fun g hg => (red_tip m g hg).2, image_const hn]

/-- Transpozicije v S₅; vse imajo red 2.
trditev: UNI-ULFMF-ALGEBRA2/grupe#tip-2
besedilo: »Transpozicije $(a\;b)$: $\binom52 = 10$, red $2$.« -/
theorem tip_2 : #(tip {2}) = Nat.choose 5 2 ∧ Nat.choose 5 2 = 10 ∧ (tip {2}).image orderOf = {2} := by
  have h : #(tip {2}) = 10 := (st_tip _ (by decide)).trans (by decide)
  exact ⟨h, by decide, (slike_tip _ (by decide) (by omega)).1.trans (by decide)⟩

/-- Dve disjunktni transpoziciji.
trditev: UNI-ULFMF-ALGEBRA2/grupe#tip-22
besedilo: »Dve disjunktni transpoziciji: $\frac{\binom52\binom32}{2} = \frac{10 \cdot 3}{2} = 15$, red $2$ (deljenje z $2$, ker vrstni red transpozicij ni pomemben).« -/
theorem tip_22 : #(tip {2, 2}) = Nat.choose 5 2 * Nat.choose 3 2 / 2 ∧ Nat.choose 5 2 * Nat.choose 3 2 / 2 = 10 * 3 / 2 ∧
    10 * 3 / 2 = 15 ∧ (tip {2, 2}).image orderOf = {2} := by
  have h : #(tip {2, 2}) = 15 := (st_tip _ (by decide)).trans (by decide)
  exact ⟨h, by decide, by decide, (slike_tip _ (by decide) (by omega)).1.trans (by decide)⟩

/-- Trojni cikli.
trditev: UNI-ULFMF-ALGEBRA2/grupe#tip-3
besedilo: »Trojni cikli: $\binom53 \cdot 2 = 20$ (tri točke, dva cikla na njih), red $3$.« -/
theorem tip_3 : #(tip {3}) = Nat.choose 5 3 * 2 ∧ Nat.choose 5 3 * 2 = 20 ∧ (tip {3}).image orderOf = {3} := by
  have h : #(tip {3}) = 20 := (st_tip _ (by decide)).trans (by decide)
  exact ⟨h, by decide, (slike_tip _ (by decide) (by omega)).1.trans (by decide)⟩

/-- Trojni cikel in transpozicija.
trditev: UNI-ULFMF-ALGEBRA2/grupe#tip-32
besedilo: »Trojni cikel in transpozicija: $20 \cdot 1 = 20$, red $\operatorname{lcm}(3, 2) = 6$.« -/
theorem tip_32 : #(tip {3, 2}) = 20 * 1 ∧ 20 * 1 = 20 ∧ (tip {3, 2}).image orderOf = {Nat.lcm 3 2} ∧ Nat.lcm 3 2 = 6 := by
  have h : #(tip {3, 2}) = 20 := (st_tip _ (by decide)).trans (by decide)
  exact ⟨h, by decide, (slike_tip _ (by decide) (by omega)).1.trans (by decide), by decide⟩

/-- Četverni cikli.
trditev: UNI-ULFMF-ALGEBRA2/grupe#tip-4
besedilo: »Četverni cikli: $\binom54 \cdot 3! = 30$, red $4$.« -/
theorem tip_4 : #(tip {4}) = Nat.choose 5 4 * 3 ! ∧ Nat.choose 5 4 * 3 ! = 30 ∧ (tip {4}).image orderOf = {4} := by
  have h : #(tip {4}) = 30 := (st_tip _ (by decide)).trans (by decide)
  exact ⟨h, by decide, (slike_tip _ (by decide) (by omega)).1.trans (by decide)⟩

/-- Petkratni cikli.
trditev: UNI-ULFMF-ALGEBRA2/grupe#tip-5
besedilo: »Petkratni cikli: $4! = 24$, red $5$.« -/
theorem tip_5 : #(tip {5}) = 4 ! ∧ 4 ! = 24 ∧ (tip {5}).image orderOf = {5} := by
  have h : #(tip {5}) = 24 := (st_tip _ (by decide)).trans (by decide)
  exact ⟨h, by decide, (slike_tip _ (by decide) (by omega)).1.trans (by decide)⟩

/-- Vsota po tipih je red grupe S₅.
trditev: UNI-ULFMF-ALGEBRA2/grupe#tipi-vsota
besedilo: »Vsota: $1 + 10 + 15 + 20 + 20 + 30 + 24 = 120$.« -/
theorem tipi_vsota : #(tip 0) + #(tip {2}) + #(tip {2, 2}) + #(tip {3}) + #(tip {3, 2}) + #(tip {4}) + #(tip {5}) =
    1 + 10 + 15 + 20 + 20 + 30 + 24 ∧ 1 + 10 + 15 + 20 + 20 + 30 + 24 = 120 ∧ Fintype.card (Perm (Fin 5)) = 120 := by
  have h0 : #(tip 0) = 1 := (st_tip _ (by decide)).trans (by decide)
  rw [h0, tip_2.1, tip_22.1, tip_3.1, tip_32.1, tip_4.1, tip_5.1]
  exact ⟨by decide, by decide, by simp [Fintype.card_perm, Nat.factorial]⟩

/-- Sode permutacije v S₅; tip z dolžinami k ima vsoto k − 1 transpozicij.
trditev: UNI-ULFMF-ALGEBRA2/grupe#sode-s5
besedilo: »(b) Število transpozicij po tipih: $0, 1, 2, 2, 3, 3, 4$. Sode so identiteta, dvojne transpozicije, trojni in petkratni cikli: $1 + 15 + 20 + 24 = 60 = \frac{5!}{2}$.« -/
theorem sode_s5 : (([0, {2}, {2, 2}, {3}, {3, 2}, {4}, {5}] : List (Multiset ℕ)).map fun m => (m.map (· - 1)).sum) =
      [0, 1, 2, 2, 3, 3, 4] ∧
    ((tip 0).image Perm.sign = {1} ∧ (tip {2, 2}).image Perm.sign = {1} ∧ (tip {3}).image Perm.sign = {1} ∧
      (tip {5}).image Perm.sign = {1}) ∧
    ((tip {2}).image Perm.sign = {-1} ∧ (tip {3, 2}).image Perm.sign = {-1} ∧ (tip {4}).image Perm.sign = {-1}) ∧
    #(tip 0) + #(tip {2, 2}) + #(tip {3}) + #(tip {5}) = 1 + 15 + 20 + 24 ∧ 1 + 15 + 20 + 24 = 60 ∧ 60 = 5 ! / 2 ∧
    Nat.card (alternatingGroup (Fin 5)) = 60 := by
  have h0 : #(tip 0) = 1 := (st_tip _ (by decide)).trans (by decide)
  have h2 : #(tip {2}) = 10 := tip_2.1.trans (by decide)
  have h22 : #(tip {2, 2}) = 15 := tip_22.1.trans (by decide)
  have h3 : #(tip {3}) = 20 := tip_3.1.trans (by decide)
  have h32 : #(tip {3, 2}) = 20 := tip_32.1.trans (by decide)
  have h4 : #(tip {4}) = 30 := tip_4.1.trans (by decide)
  have h5 : #(tip {5}) = 24 := tip_5.1.trans (by decide)
  refine ⟨by decide, ⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩, by rw [h0, h22, h3, h5], by decide, by decide,
    ((predznak 5).2.2.2 (by norm_num)).trans (by decide)⟩ <;>
  exact (slike_tip _ (by decide) (by omega)).2.trans (by decide)

/-- Lagrangeov izrek (dokaz pri izpitu).
trditev: UNI-ULFMF-ALGEBRA2/grupe#lagrange-izpit
besedilo: »Izrek: če je $G$ končna grupa in $H \le G$, potem $\lvert H \rvert$ deli $\lvert G \rvert$.« -/
theorem lagrange_izpit {G : Type*} [Group G] [Finite G] : ∀ H : Subgroup G, Nat.card H ∣ Nat.card G :=
  fun H => H.card_subgroup_dvd_card

/-- Preslikava na odsek je bijekcija.
trditev: UNI-ULFMF-ALGEBRA2/grupe#odsek-bijekcija
besedilo: »Dokaz: preslikava $H \to aH$, $h \mapsto ah$, je bijekcija (surjektivna po definiciji, injektivna zaradi krajšanja), zato $\lvert aH \rvert = \lvert H \rvert$.« -/
theorem odsek_bijekcija {G : Type*} [Group G] (H : Subgroup G) (a : G) :
    Set.BijOn (fun h => a * h) (H : Set G) (a • (H : Set G)) ∧ Nat.card ↑(a • (H : Set G)) = Nat.card H := by
  refine ⟨⟨fun h hh => ⟨h, hh, rfl⟩, fun x _ y _ h => mul_left_cancel h, fun x hx => ?_⟩,
    Nat.card_congr (Subgroup.leftCosetEquivSubgroup a)⟩
  obtain ⟨h, hh, rfl⟩ := hx
  exact ⟨h, hh, rfl⟩

/-- Odseka s skupnim elementom sta enaka.
trditev: UNI-ULFMF-ALGEBRA2/grupe#odseka
besedilo: »Če $aH \cap bH \ne \emptyset$, je $ah_1 = bh_2$, torej $a = bh_2h_1^{-1}$ in za vsak $h$ je $ah = b(h_2h_1^{-1}h) \in bH$; torej $aH \subseteq bH$, simetrično enakost.« -/
theorem odseka {G : Type*} [Group G] (H : Subgroup G) (a b : G) (hab : (a • (H : Set G) ∩ b • (H : Set G)).Nonempty) :
    (∃ h₁ ∈ H, ∃ h₂ ∈ H, a * h₁ = b * h₂ ∧ a = b * h₂ * h₁⁻¹ ∧
      ∀ h ∈ H, a * h = b * (h₂ * h₁⁻¹ * h) ∧ b * (h₂ * h₁⁻¹ * h) ∈ b • (H : Set G)) ∧
    a • (H : Set G) ⊆ b • (H : Set G) ∧ a • (H : Set G) = b • (H : Set G) := by
  obtain ⟨x, hx, hy⟩ := hab
  have he := odseka_enaka H a b x hx hy
  obtain ⟨h₁, m₁, rfl⟩ := hx
  obtain ⟨h₂, m₂, e⟩ := hy
  have e : b * h₂ = a * h₁ := e
  have ha : a = b * h₂ * h₁⁻¹ := by rw [e]; simp
  refine ⟨⟨h₁, m₁, h₂, m₂, e.symm, ha, fun h hh => ⟨?_, ⟨_, H.mul_mem (H.mul_mem m₂ (H.inv_mem m₁)) hh, rfl⟩⟩⟩, he.le, he⟩
  conv_lhs => rw [ha]
  simp [mul_assoc]

example := odseka (⊤ : Subgroup (Perm (Fin 3))) 1 1 ⟨1, by simp⟩

/-- Odseki pokrijejo grupo, so paroma disjunktni in enako veliki.
trditev: UNI-ULFMF-ALGEBRA2/grupe#odseki-razbitje
besedilo: »Ker $a = ae \in aH$, odseki pokrijejo $G$. So paroma disjunktni in enako veliki, zato $\lvert G \rvert = k\lvert H \rvert$. $\square$« -/
theorem odseki_razbitje {G : Type*} [Group G] [Finite G] (H : Subgroup G) :
    (∀ a : G, a = a * 1 ∧ a * 1 ∈ a • (H : Set G)) ∧ (⋃ a : G, a • (H : Set G)) = Set.univ ∧
    (∀ a b : G, a • (H : Set G) = b • (H : Set G) ∨ Disjoint (a • (H : Set G)) (b • (H : Set G))) ∧
    (∀ a : G, Nat.card ↑(a • (H : Set G)) = Nat.card H) ∧ Nat.card G = Nat.card (G ⧸ H) * Nat.card H := by
  have h1 : ∀ a : G, a ∈ a • (H : Set G) := fun a => mem_own_leftCoset H.toSubmonoid a
  refine ⟨fun a => by simpa using h1 a, Set.eq_univ_of_forall fun a => Set.mem_iUnion.2 ⟨a, h1 a⟩, fun a b => ?_,
    fun a => (odsek_bijekcija H a).2, stevilo_odsekov H⟩
  by_cases h : (a • (H : Set G) ∩ b • (H : Set G)).Nonempty
  · obtain ⟨x, hx, hy⟩ := h
    exact Or.inl (odseka_enaka H a b x hx hy)
  · exact Or.inr (Set.disjoint_iff_inter_eq_empty.2 (Set.not_nonempty_iff_eq_empty.1 h))

/-- Grupa praštevilskega reda je ciklična.
trditev: UNI-ULFMF-ALGEBRA2/grupe#prastevilski-red
besedilo: »Naj bo $\lvert G \rvert = p$ in $g \ne e$. Red $\langle g \rangle$ deli $p$ in je večji od $1$, torej je $p$. Zato $\langle g \rangle = G$.« -/
theorem prastevilski_red {G : Type*} [Group G] (p : ℕ) (hp : p.Prime) (hG : Nat.card G = p) (g : G) (hg : g ≠ 1) :
    Nat.card (Subgroup.zpowers g) ∣ p ∧ 1 < Nat.card (Subgroup.zpowers g) ∧ Nat.card (Subgroup.zpowers g) = p ∧
    Subgroup.zpowers g = ⊤ := by
  have : Finite G := Nat.finite_of_card_ne_zero (by rw [hG]; exact hp.ne_zero)
  have h1 : Nat.card (Subgroup.zpowers g) ∣ p := hG ▸ Subgroup.card_subgroup_dvd_card _
  have h2 : Nat.card (Subgroup.zpowers g) ≠ 1 := by
    rw [Nat.card_zpowers, Ne, orderOf_eq_one_iff]; exact hg
  have h3 := (hp.eq_one_or_self_of_dvd _ h1).resolve_left h2
  exact ⟨h1, by rw [h3]; exact hp.one_lt, h3, Subgroup.eq_top_of_card_eq _ (h3.trans hG.symm)⟩

example := prastevilski_red (G := Multiplicative (ZMod 2)) 2 (by norm_num) (by simp)
  (Multiplicative.ofAdd 1) (by decide)

/-- Homomorfizem ℤ₅ → ℤ₆: petkratnik slike enice je 0.
trditev: UNI-ULFMF-ALGEBRA2/grupe#z5-z6
besedilo: »Naj bo $f\colon \mathbb Z_5 \to \mathbb Z_6$ homomorfizem in $x = f(1)$. Ker je v $\mathbb Z_5$ vsota petih enic enaka $0$, je $5x = f(0) = 0$ v $\mathbb Z_6$.« -/
theorem z5_z6 (f : ZMod 5 →+ ZMod 6) (x : ZMod 6) (hx : x = f 1) : (1 + 1 + 1 + 1 + 1 : ZMod 5) = 0 ∧ 5 • x = f 0 ∧
    f 0 = 0 := by
  subst hx
  exact ⟨by decide, by rw [← map_nsmul]; congr 1, map_zero f⟩

example := z5_z6 0 0 rfl

/-- Homomorfizem ℤ₅ → ℤ₆ je ničeln.
trditev: UNI-ULFMF-ALGEBRA2/grupe#z5-z6-nic
besedilo: »Red $x$ v $\mathbb Z_6$ deli $6$ (Lagrange) in deli $5$ (ker $5x = 0$), torej je $1$ in $x = 0$. Potem je $f(k) = kx = 0$ za vse $k$.« -/
theorem z5_z6_nic (f : ZMod 5 →+ ZMod 6) (x : ZMod 6) (hx : x = f 1) : addOrderOf x ∣ 6 ∧ addOrderOf x ∣ 5 ∧
    addOrderOf x = 1 ∧ x = 0 ∧ ∀ k : ZMod 5, f k = k.val • x ∧ f k = 0 := by
  have h5 : 5 • x = 0 := (z5_z6 f x hx).2.1.trans (map_zero f)
  have h1 : addOrderOf x ∣ 6 := by simpa using addOrderOf_dvd_card (x := x)
  have h2 : addOrderOf x ∣ 5 := addOrderOf_dvd_of_nsmul_eq_zero h5
  have h3 : addOrderOf x = 1 := Nat.dvd_one.1 (by simpa using Nat.dvd_sub h1 h2)
  have h0 : x = 0 := AddMonoid.addOrderOf_eq_one_iff.1 h3
  refine ⟨h1, h2, h3, h0, fun k => ?_⟩
  have hk : f k = k.val • x := by
    rw [hx, ← map_nsmul]; congr 1; simp
  exact ⟨hk, by rw [hk, h0, smul_zero]⟩

example := z5_z6_nic 0 0 rfl

/-- Permutacij treh oglišč je 6.
trditev: UNI-ULFMF-ALGEBRA2/grupe#s3-red
besedilo: »vseh $3! = 6$ permutacij oglišč« -/
theorem s3_red : Fintype.card (Perm (Fin 3)) = 3 ! ∧ 3 ! = 6 := by decide

/-- Vrtenja tvorijo podgrupo A₃, zrcaljenja so liha, produkt dveh zrcaljenj je vrtenje.
trditev: UNI-ULFMF-ALGEBRA2/grupe#vrtenja
besedilo: »Vrtenja $\{\mathrm{id}, (1\;2\;3), (1\;3\;2)\}$ tvorijo podgrupo reda $3$ (to je $A_3$), zrcaljenja so liha. Dve zrcaljenji zaporedoma dasta vrtenje: $(1\;2)(2\;3) = (1\;2\;3)$.« -/
theorem vrtenja : (∃ K : Subgroup (Perm (Fin 3)), (K : Set (Perm (Fin 3))) = {1, c[1, 2, 3], c[1, 3, 2]} ∧
      Nat.card K = 3 ∧ K = alternatingGroup (Fin 3)) ∧
    (Perm.sign (c[1, 2] : Perm (Fin 3)) = -1 ∧ Perm.sign (c[1, 3] : Perm (Fin 3)) = -1 ∧
      Perm.sign (c[2, 3] : Perm (Fin 3)) = -1) ∧
    (c[1, 2] * c[2, 3] : Perm (Fin 3)) = c[1, 2, 3] ∧
    ∀ g h : Perm (Fin 3), Perm.sign g = -1 → Perm.sign h = -1 → Perm.sign (g * h) = 1 := by
  refine ⟨⟨alternatingGroup (Fin 3), ?_, ((predznak 3).2.2.2 (by norm_num)).trans (by decide), rfl⟩, by decide, by decide,
    fun g h hg hh => by rw [map_mul, hg, hh]; decide⟩
  ext g
  simp only [SetLike.mem_coe, Perm.mem_alternatingGroup, Set.mem_insert_iff, Set.mem_singleton_iff]
  revert g
  decide

example := vrtenja.2.2.2 c[1, 2] c[1, 2] (by decide) (by decide)

/-- Delovanje grupe: vsak element določa bijekcijo; red grupe je tir krat stabilizator.
trditev: UNI-ULFMF-ALGEBRA2/grupe#tir
besedilo: »Grupa $G$ **deluje** na množici $X$, če vsak $g$ določa bijekcijo $x \mapsto g \cdot x$ in velja $(gh) \cdot x = g \cdot (h \cdot x)$. **Izrek o tiru in stabilizatorju:** $\lvert G \rvert = \lvert G \cdot x \rvert \cdot \lvert G_x \rvert$.« -/
theorem tir {G X : Type*} [Group G] [MulAction G X] : (∀ g : G, Function.Bijective fun x : X => g • x) ∧
    (∀ (g h : G) (x : X), (g * h) • x = g • (h • x)) ∧
    ∀ x : X, Nat.card G = Nat.card (MulAction.orbit G x) * Nat.card (MulAction.stabilizer G x) :=
  ⟨MulAction.bijective, mul_smul, fun x => by
    rw [stevilo_odsekov (MulAction.stabilizer G x), Nat.card_congr (MulAction.orbitEquivQuotientStabilizer G x)]⟩

/-- Edinke, kvocient, prvi izrek o izomorfizmu, GL/SL.
trditev: UNI-ULFMF-ALGEBRA2/grupe#edinke
besedilo: »Podgrupa $N$ je **edinka**, če je $gNg^{-1} = N$ za vse $g$. Jedro vsakega homomorfizma je edinka; na odsekih edinke je naravna operacija $(aN)(bN) = abN$. **Prvi izrek o izomorfizmu:** $G/\ker f \cong \operatorname{im} f$; na primer $\mathrm{GL}_n/\mathrm{SL}_n \cong \mathbb R \setminus \{0\}$.« -/
theorem edinke {G K : Type*} [Group G] [Group K] :
    (∀ N : Subgroup G, N.Normal ↔ ∀ g : G, (fun n => g * n * g⁻¹) '' (N : Set G) = N) ∧
    (∀ f : G →* K, f.ker.Normal) ∧
    (∀ (N : Subgroup G) [N.Normal] (a b : G), ((a : G ⧸ N) * (b : G ⧸ N)) = ((a * b : G) : G ⧸ N)) ∧
    (∀ f : G →* K, Nonempty (G ⧸ f.ker ≃* f.range)) ∧
    ∀ n : ℕ, Nonempty (GL (Fin (n + 1)) ℝ ⧸ (GeneralLinearGroup.det : GL (Fin (n + 1)) ℝ →* ℝˣ).ker ≃* ℝˣ) := by
  refine ⟨fun N => ⟨fun h g => ?_, fun h => ⟨fun x hx g => ?_⟩⟩, fun f => f.normal_ker, fun N _ a b => rfl,
    fun f => ⟨QuotientGroup.quotientKerEquivRange f⟩,
    fun n => ⟨QuotientGroup.quotientKerEquivOfSurjective _ fun u => ?_⟩⟩
  · ext x
    constructor
    · rintro ⟨y, hy, rfl⟩; exact h.conj_mem y hy g
    · intro hx
      exact ⟨g⁻¹ * x * g, by simpa using h.conj_mem x hx g⁻¹, by group⟩
  · have : g * x * g⁻¹ ∈ (N : Set G) := by rw [← h g]; exact ⟨x, hx, rfl⟩
    exact this
  · have hd : (diagonal (Fin.cons (u : ℝ) fun _ => 1) : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ).det = u := by
      simp [det_diagonal, Fin.prod_univ_succ]
    exact ⟨GeneralLinearGroup.mkOfDetNeZero _ (hd.trans_ne u.ne_zero), Units.ext hd⟩

/-- V vrstici tabele grupe se element ne ponovi.
trditev: UNI-ULFMF-ALGEBRA2/grupe#tabela
besedilo: »V vrstici $a$ se $a$ ponovi: $a \cdot e = a \cdot a$ bi s krajšanjem dalo $e = a$. V tabeli grupe je vsak element v vsaki vrstici natanko enkrat.« -/
theorem tabela {G : Type*} [Group G] (e a : G) : (a * e = a * a → e = a) ∧ ∀ x y : G, ∃! z : G, x * z = y :=
  ⟨fun h => mul_left_cancel h, fun x y => ⟨x⁻¹ * y, by simp, fun z hz => by rw [← hz]; simp⟩⟩

example := (tabela (1 : Perm (Fin 3)) 1).1 rfl

/-- Tabela seštevanja v ℤ₃: vrstica je 0+x, 1+x, 2+x.
trditev: UNI-ULFMF-ALGEBRA2/grupe#latinski
besedilo: »To je $\mathbb Z_3$ z $a = 1$, $b = 2$: vsaka vrstica in stolpec je permutacija elementov (latinski kvadrat).« -/
theorem latinski : (∀ a : ZMod 3, Function.Bijective fun x => a + x) ∧ (∀ a : ZMod 3, Function.Bijective fun x => x + a) ∧
    (1 + 1 : ZMod 3) = 2 ∧ (1 + 2 : ZMod 3) = 0 ∧ (2 + 2 : ZMod 3) = 1 := by decide

/-- Število permutacij desetih elementov.
trditev: UNI-ULFMF-ALGEBRA2/grupe#deset
besedilo: »$10! = 3\,628\,800$.«
besedilo-kratko: cela razlaga odgovora je ta enačba -/
theorem deset : Fintype.card (Perm (Fin 10)) = 10 ! ∧ 10 ! = 3628800 := by
  constructor
  · rw [Fintype.card_perm, Fintype.card_fin]
  · decide

/-- Produkt dveh disjunktnih transpozicij je sod in ima red 2.
trditev: UNI-ULFMF-ALGEBRA2/grupe#dvojna
besedilo: »Red je $\operatorname{lcm}(2, 2) = 2$, in je soda.« -/
theorem dvojna : (tip {2, 2}).image orderOf = {Nat.lcm 2 2} ∧ Nat.lcm 2 2 = 2 ∧ (tip {2, 2}).image Perm.sign = {1} :=
  ⟨tip_22.2.2.2.trans (by decide), by decide, sode_s5.2.1.2.1⟩

/-- Trojni cikel in transpozicija: red 6, liha.
trditev: UNI-ULFMF-ALGEBRA2/grupe#sest
besedilo: »$\operatorname{lcm}(3, 2) = 6$, transpozicij je $2 + 1 = 3$, torej liha.« -/
theorem sest : (tip {3, 2}).image orderOf = {Nat.lcm 3 2} ∧ Nat.lcm 3 2 = 6 ∧ 2 + 1 = 3 ∧
    (tip {3, 2}).image Perm.sign = {-1} :=
  ⟨tip_32.2.2.1, by decide, by norm_num, sode_s5.2.2.1.2.1⟩

/-- Osrednji izrek (a): razcep na disjunktne cikle, enoličen do vrstnega reda (množica faktorjev je ena sama).
trditev: UNI-ULFMF-ALGEBRA2/grupe#razcep
besedilo: »(a) Vsaka permutacija je produkt disjunktnih ciklov, enolično do vrstnega reda.« -/
theorem razcep {α : Type*} [Fintype α] [DecidableEq α] (σ : Perm α) :
    ∃! s : Finset (Perm α), ∃ h : (∀ f ∈ s, f.IsCycle) ∧ (s : Set (Perm α)).Pairwise Perm.Disjoint,
      s.noncommProd id (fun _ ha _ hb hab => (h.2 ha hb hab).commute) = σ := by
  refine ⟨σ.cycleFactorsFinset, ?_, ?_⟩
  · obtain ⟨a, b, c⟩ := Perm.cycleFactorsFinset_eq_finset.1 (rfl : σ.cycleFactorsFinset = _)
    exact ⟨⟨a, b⟩, c⟩
  · rintro s ⟨⟨a, b⟩, c⟩
    exact (Perm.cycleFactorsFinset_eq_finset.2 ⟨a, b, c⟩).symm

/-- Osrednji izrek (b): red je lcm dolžin ciklov.
trditev: UNI-ULFMF-ALGEBRA2/grupe#red
besedilo: »(b) Red permutacije je najmanjši skupni večkratnik ($\operatorname{lcm}$) dolžin njenih ciklov.« -/
theorem red {α : Type*} [Fintype α] [DecidableEq α] (σ : Perm α) : orderOf σ = σ.cycleType.lcm :=
  (Perm.lcm_cycleType σ).symm

/-- Osrednji izrek (c): produkt transpozicij obstaja, parnost njihovega števila je vedno enaka.
trditev: UNI-ULFMF-ALGEBRA2/grupe#transpozicije
besedilo: »(c) Vsaka permutacija je produkt transpozicij; parnost njihovega števila je za dano permutacijo vedno enaka.« -/
theorem transpozicije {α : Type*} [Fintype α] [DecidableEq α] (σ : Perm α) :
    (∃ l : List (Perm α), l.prod = σ ∧ ∀ g ∈ l, g.IsSwap) ∧
    ∀ l m : List (Perm α), l.prod = σ → m.prod = σ → (∀ g ∈ l, g.IsSwap) → (∀ g ∈ m, g.IsSwap) →
      l.length % 2 = m.length % 2 := by
  refine ⟨?_, fun l m hl hm h1 h2 => ?_⟩
  · obtain ⟨l, h⟩ := (Perm.truncSwapFactors σ).out
    exact ⟨l, h.1, h.2⟩
  · have a := Perm.sign_prod_list_swap h1
    have b := Perm.sign_prod_list_swap h2
    rw [hl] at a; rw [hm, a] at b
    rcases Nat.even_or_odd l.length with x | x <;> rcases Nat.even_or_odd m.length with y | y
    · rw [Nat.even_iff.1 x, Nat.even_iff.1 y]
    · rw [x.neg_one_pow, y.neg_one_pow] at b; exact absurd b (by decide)
    · rw [x.neg_one_pow, y.neg_one_pow] at b; exact absurd b (by decide)
    · rw [Nat.odd_iff.1 x, Nat.odd_iff.1 y]

example := (transpozicije (c[0, 1] : Perm (Fin 3))).2 [c[0, 1]] [c[0, 1], c[1, 2], c[1, 2]] (by decide) (by decide)
  (by simpa using ⟨0, 1, by decide, by decide⟩)
  (by simpa using ⟨⟨0, 1, by decide, by decide⟩, 1, 2, by decide, by decide⟩)

/-- Pomožno: menjava (a b) prestavi zvezdo transpozicij iz b v a.
pomozno -/
theorem zvezda {α : Type*} [DecidableEq α] (a b : α) (l : List α) (ha : a ∉ l) (hb : b ∉ l) :
    swap a b * (l.map (swap b)).reverse.prod = (l.map (swap a)).reverse.prod * swap a b := by
  induction l with
  | nil => simp
  | cons x l ih =>
    simp only [List.mem_cons, not_or] at ha hb
    have h : swap a b * swap b x = swap a x * swap a b := by
      have := Equiv.swap_apply_apply (swap a b) b x
      rw [swap_apply_right, swap_apply_of_ne_of_ne (Ne.symm ha.1) (Ne.symm hb.1), swap_inv] at this
      rw [this]
      simp [mul_assoc]
    simp only [List.map_cons, List.reverse_cons, List.prod_append, List.prod_singleton]
    rw [← mul_assoc, ih ha.2 hb.2, mul_assoc, h, mul_assoc]

/-- Cikel (a a₂ … a_k) je produkt (a a_k)⋯(a a₂), torej k − 1 transpozicij; `(a :: l).formPerm` je cikel po seznamu.
trditev: UNI-ULFMF-ALGEBRA2/grupe#cikel-transpozicije
besedilo: »$(a_1\;a_2\;\dots\;a_k) = (a_1\;a_k)\cdots(a_1\;a_3)(a_1\;a_2)$, torej je cikel dolžine $k$ produkt $k - 1$ transpozicij.« -/
theorem cikel_transpozicije {α : Type*} [DecidableEq α] (a : α) (l : List α) (h : (a :: l).Nodup) :
    (a :: l).formPerm = (l.map (swap a)).reverse.prod ∧ (∀ g ∈ (l.map (swap a)).reverse, g.IsSwap) ∧
    (l.map (swap a)).reverse.length = (a :: l).length - 1 := by
  refine ⟨?_, ?_, by simp⟩
  · induction l generalizing a with
    | nil => simp
    | cons b l ih =>
      simp only [List.nodup_cons, List.mem_cons, not_or] at h
      rw [List.formPerm_cons_cons, ih b (List.nodup_cons.2 h.2), zvezda a b l h.1.2 h.2.1]
      simp
  · intro g hg
    simp only [List.mem_reverse, List.mem_map] at hg
    obtain ⟨x, hx, rfl⟩ := hg
    exact ⟨a, x, fun e => (List.nodup_cons.1 h).1 (e ▸ hx), rfl⟩

example := cikel_transpozicije (1 : Fin 5) [3, 4] (by decide)

/-- Red elementa deli moč grupe in je red ciklične podgrupe; grupa praštevilskega reda je ciklična.
trditev: UNI-ULFMF-ALGEBRA2/grupe#lagrange-red
besedilo: »**Posledica.** Red vsakega elementa deli $\lvert G \rvert$ (red $a$ je red podgrupe $\langle a \rangle$). Grupa praštevilskega reda je ciklična« -/
theorem lagrange_red {G : Type*} [Group G] [Finite G] :
    (∀ g : G, orderOf g ∣ Nat.card G ∧ orderOf g = Nat.card (Subgroup.zpowers g)) ∧
    ((Nat.card G).Prime → IsCyclic G) :=
  ⟨fun g => ⟨orderOf_dvd_natCard g, (Nat.card_zpowers g).symm⟩, fun h => by
    have : Fact (Nat.card G).Prime := ⟨h⟩
    exact isCyclic_of_prime_card rfl⟩

example := (lagrange_red (G := Multiplicative (ZMod 3))).2 (by norm_num)

/-- Grupa s 15 elementi nima elementa reda 4 ne podgrupe reda 6.
trditev: UNI-ULFMF-ALGEBRA2/grupe#petnajst
besedilo: »Ne in ne. Po Lagrangeu red elementa in red podgrupe delita $15$. Delitelji števila $15$ so le $1, 3, 5, 15$.« -/
theorem petnajst {G : Type*} [Group G] (hG : Nat.card G = 15) :
    ((¬ ∃ g : G, orderOf g = 4) ∧ ¬ ∃ H : Subgroup G, Nat.card H = 6) ∧
    ((∀ g : G, orderOf g ∣ 15) ∧ ∀ H : Subgroup G, Nat.card H ∣ 15) ∧ Nat.divisors 15 = {1, 3, 5, 15} := by
  have h1 : ∀ g : G, orderOf g ∣ 15 := fun g => hG ▸ orderOf_dvd_natCard g
  have h2 : ∀ H : Subgroup G, Nat.card H ∣ 15 := fun H => hG ▸ H.card_subgroup_dvd_card
  exact ⟨⟨fun ⟨g, h⟩ => absurd (h ▸ h1 g) (by decide), fun ⟨H, h⟩ => absurd (h ▸ h2 H) (by decide)⟩, ⟨h1, h2⟩, by decide⟩

example := petnajst (G := Multiplicative (ZMod 15)) (by simp)

/-- Red elementa kot red ciklične podgrupe deli 15.
trditev: UNI-ULFMF-ALGEBRA2/grupe#kviz-petnajst
besedilo: »Red $a$ je red podgrupe $\langle a \rangle$, ta po Lagrangeu deli $15$.« -/
theorem kviz_petnajst {G : Type*} [Group G] (hG : Nat.card G = 15) (a : G) :
    orderOf a = Nat.card (Subgroup.zpowers a) ∧ Nat.card (Subgroup.zpowers a) ∣ 15 :=
  ⟨(Nat.card_zpowers a).symm, (petnajst hG).2.1.2 _⟩

example := kviz_petnajst (G := Multiplicative (ZMod 15)) (by simp) (Multiplicative.ofAdd 3)

/-- V ℤ₈ ima 2 red 4.
trditev: UNI-ULFMF-ALGEBRA2/grupe#z8
besedilo: »Grupa $\mathbb Z_8$ ima $8$ elementov in element $2$ reda $4$; red elementa mora red grupe le deliti.« -/
theorem z8 : Fintype.card (ZMod 8) = 8 ∧ addOrderOf (2 : ZMod 8) = 4 ∧ 4 ∣ 8 ∧
    ∀ (G : Type) [Group G] (g : G), orderOf g ∣ Nat.card G :=
  ⟨by decide, (addOrderOf_eq_iff (by norm_num)).2 ⟨by decide, by decide⟩, by decide, fun _ _ g => orderOf_dvd_natCard g⟩

/-- V ℤ₁₅ ima 5 red 3 in 3 red 5.
trditev: UNI-ULFMF-ALGEBRA2/grupe#z15
besedilo: »Grupa $\mathbb Z_{15}$ ima tudi elemente reda $3$ in $5$, npr. $5$ in $3$.« -/
theorem z15 : addOrderOf (5 : ZMod 15) = 3 ∧ addOrderOf (3 : ZMod 15) = 5 :=
  ⟨(addOrderOf_eq_iff (by norm_num)).2 ⟨by decide, by decide⟩, (addOrderOf_eq_iff (by norm_num)).2 ⟨by decide, by decide⟩⟩

/-- Sₙ ima n! elementov; razcep, red, k − 1 transpozicij in moč Aₙ.
trditev: UNI-ULFMF-ALGEBRA2/grupe#moc-sn
besedilo: »$S_n$ ima $n!$ elementov; razcep na disjunktne cikle, red je $\operatorname{lcm}$ dolžin, cikel dolžine $k$ je $k - 1$ transpozicij; $A_n$ ima $\frac{n!}{2}$ elementov.« -/
theorem moc_sn (n : ℕ) : Fintype.card (Perm (Fin n)) = n ! ∧
    (∀ σ : Perm (Fin n), ∃! s : Finset (Perm (Fin n)), ∃ h : (∀ f ∈ s, f.IsCycle) ∧
      (s : Set (Perm (Fin n))).Pairwise Perm.Disjoint,
      s.noncommProd id (fun _ ha _ hb he => (h.2 ha hb he).commute) = σ) ∧
    (∀ σ : Perm (Fin n), orderOf σ = σ.cycleType.lcm) ∧
    (∀ (a : Fin n) (l : List (Fin n)), (a :: l).Nodup → (a :: l).formPerm = (l.map (swap a)).reverse.prod ∧
      (l.map (swap a)).reverse.length = (a :: l).length - 1) ∧
    (2 ≤ n → Nat.card (alternatingGroup (Fin n)) = n ! / 2) :=
  ⟨by simp [Fintype.card_perm], razcep, red, fun a l h => ⟨(cikel_transpozicije a l h).1, (cikel_transpozicije a l h).2.2⟩,
    (predznak n).2.2.2⟩

example := (moc_sn 5).2.2.2.2 (by norm_num)

/-- Obrat Lagrangeovega izreka ne velja: A₄ nima podgrupe reda 6 (vsebovala bi vseh 9 kvadratov).
trditev: UNI-ULFMF-ALGEBRA2/grupe#a4
besedilo: »$A_4$ ima $12$ elementov, a nobene podgrupe reda $6$.« -/
theorem a4 : Nat.card (alternatingGroup (Fin 4)) = 12 ∧ 6 ∣ 12 ∧
    ¬ ∃ H : Subgroup (alternatingGroup (Fin 4)), Nat.card H = 6 := by
  have h12 : Nat.card (alternatingGroup (Fin 4)) = 12 := ((predznak 4).2.2.2 (by norm_num)).trans (by decide)
  refine ⟨h12, by decide, fun ⟨H, hH⟩ => ?_⟩
  have hi : H.index = 2 := by
    have := H.card_mul_index
    rw [hH, h12] at this
    omega
  have hs : ((univ.image fun g : alternatingGroup (Fin 4) => g ^ 2 : Finset _) : Set (alternatingGroup (Fin 4))) ⊆ H := by
    intro x hx
    simp only [coe_image, coe_univ, Set.image_univ, Set.mem_range] at hx
    obtain ⟨g, rfl⟩ := hx
    exact Subgroup.sq_mem_of_index_two hi g
  have h9 : #(univ.image fun g : alternatingGroup (Fin 4) => g ^ 2) = 9 := by decide +kernel
  have := Set.ncard_le_ncard hs (Set.toFinite _)
  rw [Set.ncard_coe_finset, h9, ← Nat.card_coe_set_eq] at this
  have h6 : Nat.card (H : Set (alternatingGroup (Fin 4))) = 6 := hH
  omega

/-- Red 10 zahteva cikla dolžin 5 in 2 (ali cikel dolžine 10), torej vsaj 7 točk.
trditev: UNI-ULFMF-ALGEBRA2/grupe#red-deset
besedilo: »(c) Red $10$ bi zahteval cikla dolžin $5$ in $2$, torej $7$ točk. V $S_5$ jih je le $5$, zato elementa reda $10$ ni (čeprav $10$ deli $120$).« -/
theorem red_deset : (∀ (n : ℕ) (g : Perm (Fin n)), orderOf g = 10 →
      (5 ∈ g.cycleType ∧ 2 ∈ g.cycleType ∨ 10 ∈ g.cycleType) ∧ 7 ≤ n) ∧ 5 + 2 = 7 ∧
    (¬ ∃ g : Perm (Fin 5), orderOf g = 10) ∧ 10 ∣ 120 := by
  have k : ∀ (n : ℕ) (g : Perm (Fin n)), orderOf g = 10 →
      (5 ∈ g.cycleType ∧ 2 ∈ g.cycleType ∨ 10 ∈ g.cycleType) ∧ 7 ≤ n := by
    intro n g h
    have hd : ∀ a ∈ g.cycleType, a = 2 ∨ a = 5 ∨ a = 10 := fun a ha => by
      have h1 : a ∣ 10 := h ▸ Perm.dvd_of_mem_cycleType ha
      have h2 := Perm.two_le_of_mem_cycleType ha
      have h3 := Nat.le_of_dvd (by norm_num) h1
      interval_cases a <;> simp_all
    have hl : g.cycleType.lcm = 10 := (Perm.lcm_cycleType g).trans h
    have hs : g.cycleType.sum ≤ n := by
      rw [Perm.sum_cycleType]; simpa using card_le_univ g.support
    have hm : 5 ∈ g.cycleType ∧ 2 ∈ g.cycleType ∨ 10 ∈ g.cycleType := by
      by_cases h0 : 10 ∈ g.cycleType
      · exact Or.inr h0
      · refine Or.inl ⟨?_, ?_⟩ <;> by_contra hc
        · have : g.cycleType.lcm ∣ 2 := Multiset.lcm_dvd.2 fun a ha => by
            rcases hd a ha with rfl | rfl | rfl
            · exact dvd_rfl
            · exact absurd ha hc
            · exact absurd ha h0
          rw [hl] at this; exact absurd this (by decide)
        · have : g.cycleType.lcm ∣ 5 := Multiset.lcm_dvd.2 fun a ha => by
            rcases hd a ha with rfl | rfl | rfl
            · exact absurd ha hc
            · exact dvd_rfl
            · exact absurd ha h0
          rw [hl] at this; exact absurd this (by decide)
    refine ⟨hm, ?_⟩
    rcases hm with ⟨h5, h2⟩ | h10
    · obtain ⟨t, ht⟩ := Multiset.exists_cons_of_mem h5
      rw [ht] at h2 hs
      have h2 : 2 ∈ t := (Multiset.mem_cons.1 h2).resolve_left (by decide)
      have := Multiset.le_sum_of_mem h2
      rw [Multiset.sum_cons] at hs
      omega
    · have := Multiset.le_sum_of_mem h10
      omega
  exact ⟨k, by norm_num, fun ⟨g, h⟩ => absurd (k 5 g h).2 (by decide), by decide⟩

set_option maxRecDepth 4000 in
example := red_deset.1 7 (c[0, 1, 2, 3, 4] * c[5, 6]) (red_iz_potenc _ _ (by decide) (by decide) (by decide))

/-- Pomožno: število elementov danega reda v S₅, preverjeno s potencami.
pomozno -/
theorem redi_potence : (List.map (fun k => #(univ.filter fun g : Perm (Fin 5) =>
      g ^ k = 1 ∧ ∀ m < k, 0 < m → g ^ m ≠ 1)) [1, 2, 3, 4, 5, 6]) = [1, 25, 20, 30, 24, 20] ∧
    ∀ g : Perm (Fin 5), ∃ k ∈ [1, 2, 3, 4, 5, 6], g ^ k = 1 ∧ ∀ m < k, 0 < m → g ^ m ≠ 1 := by decide +kernel

/-- Pomožno: število elementov reda k.
pomozno -/
theorem redi_filter (k : ℕ) (hk : 0 < k) : (univ.filter fun g : Perm (Fin 5) => orderOf g = k) =
    univ.filter fun g => g ^ k = 1 ∧ ∀ m < k, 0 < m → g ^ m ≠ 1 := filter_congr fun _ _ => orderOf_eq_iff hk

/-- Tabela redov v S₅.
trditev: UNI-ULFMF-ALGEBRA2/grupe#redi-s5
besedilo: »Odgovor: redi $1, 2, 3, 4, 5, 6$ z $1, 25, 20, 30, 24, 20$ elementi; $A_5$ ima $60$ elementov; elementa reda $10$ ni.« -/
theorem redi_s5 : (List.map (fun k => #(univ.filter fun g : Perm (Fin 5) => orderOf g = k)) [1, 2, 3, 4, 5, 6]) =
    [1, 25, 20, 30, 24, 20] ∧ (∀ g : Perm (Fin 5), orderOf g ∈ [1, 2, 3, 4, 5, 6]) ∧
    Nat.card (alternatingGroup (Fin 5)) = 60 ∧ ¬ ∃ g : Perm (Fin 5), orderOf g = 10 := by
  refine ⟨(List.map_congr_left fun k hk => ?_).trans redi_potence.1, fun g => ?_, sode_s5.2.2.2.2.2.2, red_deset.2.2.1⟩
  · rw [redi_filter k (by revert k; decide)]
  · obtain ⟨k, hk, h⟩ := redi_potence.2 g
    have hp : ∀ m ∈ [1, 2, 3, 4, 5, 6], 0 < m := by decide
    rwa [(orderOf_eq_iff (hp k hk)).2 h]

/-- Edini tip z redom 6 v S₅ je trojni cikel in disjunktna transpozicija.
trditev: UNI-ULFMF-ALGEBRA2/grupe#edini-tip-6
besedilo: »To je edini tip z redom $6$ v $S_5$.« -/
theorem edini_tip_6 : ∀ g : Perm (Fin 5), orderOf g = 6 ↔ g.cycleType = {3, 2} := by
  have hs : tip {3, 2} ⊆ univ.filter fun g : Perm (Fin 5) => orderOf g = 6 := fun g hg =>
    mem_filter.2 ⟨Finset.mem_univ g, (red_tip _ g hg).1.trans (by decide)⟩
  have h6 : #(univ.filter fun g : Perm (Fin 5) => orderOf g = 6) = 20 := by
    have := redi_s5.1
    simp only [List.map_cons, List.cons.injEq] at this
    exact this.2.2.2.2.2.1
  have he := eq_of_subset_of_card_le hs (by rw [h6, tip_32.1])
  intro g
  have := Finset.ext_iff.1 he g
  simpa [tip] using this.symm

/-- V S₅ ni cikla dolžine 6.
trditev: UNI-ULFMF-ALGEBRA2/grupe#ni-cikla-6
besedilo: »V $S_5$ je le $5$ točk; cikla dolžine $6$ ni.« -/
theorem ni_cikla_6 : Fintype.card (Fin 5) = 5 ∧ ¬ ∃ g : Perm (Fin 5), g.IsCycle ∧ #g.support = 6 :=
  ⟨by decide, fun ⟨g, _, h⟩ => absurd (h ▸ card_le_univ g.support) (by decide)⟩

/-- Cayleyjev izrek: množenje z leve vloži grupo v permutacije njenih elementov in po oštevilčenju v Sₙ.
trditev: UNI-ULFMF-ALGEBRA2/grupe#cayley
besedilo: »Vsaka grupa reda $n$ je izomorfna neki podgrupi $S_n$: element $a$ permutira elemente grupe z $x \mapsto ax$.« -/
theorem cayley {G : Type*} [Group G] (n : ℕ) (hG : Nat.card G = n) (hn : n ≠ 0) :
    (∃ F : G →* Perm G, Function.Injective F ∧ ∀ a x : G, F a x = a * x) ∧
    ∃ K : Subgroup (Perm (Fin n)), Nonempty (G ≃* K) := by
  have hF : Function.Injective (MulAction.toPermHom G G) := MulAction.toPerm_injective
  have : Finite G := Nat.finite_of_card_ne_zero (hG ▸ hn)
  let e : G ≃ Fin n := (Finite.equivFin G).trans (finCongr hG)
  let F : G →* Perm (Fin n) := (permCongrHom e).toMonoidHom.comp (MulAction.toPermHom G G)
  exact ⟨⟨MulAction.toPermHom G G, hF, fun _ _ => rfl⟩, F.range,
    ⟨MonoidHom.ofInjective (f := F) ((permCongrHom e).injective.comp hF)⟩⟩

example := cayley (G := Multiplicative (ZMod 4)) 4 (by simp) (by norm_num)

end Evklid.Lekcije.UNI_ULFMF_ALGEBRA2.Grupe
