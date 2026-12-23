/-
vir: content/lessons/UNI-ULFMF-ALGEBRA1/linearne-preslikave.md
sha256: 3e6fb68cfcb2d04d5a9baf1db3d210c9b98469766e956c437ce07883025b4d81
Model: linearna preslikava je Mathlibova `U →ₗ[ℝ] V`, funkcija f je linearna, če je enaka neki taki preslikavi
(`JeLinearna f`), jedro je `LinearMap.ker`, slika `LinearMap.range`, matrika glede na bazi B in C je
`LinearMap.toMatrix B C`, koordinate so `B.repr`, prehodna matrika P je `B.toMatrix B'`. ℝⁿ so funkcije `Fin n → ℝ`,
ℝ_n[x] je `Polynomial.degreeLE ℝ n`, ogrinjača `Submodule.span`, dimenzija `Module.finrank`.
Ni v Leanu: zgodbe (dietetičarka, radiolog, monitor) kot opis, slike z mrežo, tabela preslikav z opisi mreže in tabela štirih
preslikav ℝ³ → ℝ³, prehod med bazama na obeh straneh (Q⁻¹AP), Gaussova eliminacija in vodilni elementi kot postopek (dokazane so
vrstice in končni bazi), recepta po korakih, vrstice, ki naštevajo, kaj znati za izpit.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFMF_ALGEBRA1.LinearnePreslikave

open Matrix

/-- Funkcija f je linearna preslikava. -/
def JeLinearna {U V : Type*} [AddCommGroup U] [Module ℝ U] [AddCommGroup V] [Module ℝ V] (f : U → V) : Prop :=
  ∃ L : U →ₗ[ℝ] V, ∀ u, L u = f u

/-! ## Pomožni izreki -/

/-- Pomožno: linearnost po definiciji.
pomozno -/
theorem linearna_iff {U V : Type*} [AddCommGroup U] [Module ℝ U] [AddCommGroup V] [Module ℝ V] (f : U → V) :
    JeLinearna f ↔ ((∀ u v, f (u + v) = f u + f v) ∧ ∀ (l : ℝ) u, f (l • u) = l • f u) := by
  constructor
  · rintro ⟨L, hL⟩
    exact ⟨fun u v => by rw [← hL, ← hL, ← hL, map_add], fun l u => by rw [← hL, ← hL, map_smul]⟩
  · rintro ⟨h1, h2⟩
    exact ⟨{ toFun := f, map_add' := h1, map_smul' := h2 }, fun _ => rfl⟩

/-- Pomožno: linearna preslikava slika 0 v 0.
pomozno -/
theorem nicla {U V : Type*} [AddCommGroup U] [Module ℝ U] [AddCommGroup V] [Module ℝ V] {f : U → V} (h : JeLinearna f) :
    f 0 = 0 := by
  obtain ⟨L, hL⟩ := h; rw [← hL, map_zero]

/-- Pomožno: razsežnost ogrinjače dveh neodvisnih vektorjev.
pomozno -/
theorem dim_2 {V : Type*} [AddCommGroup V] [Module ℝ V] {u v : V} (h : LinearIndependent ℝ ![u, v]) :
    Module.finrank ℝ (Submodule.span ℝ {u, v}) = 2 := by
  have h1 := finrank_span_eq_card h
  have h2 : Set.range ![u, v] = {u, v} := by
    simp only [Matrix.range_cons, Matrix.range_empty, Set.union_empty, Set.singleton_union]
  rwa [h2, Fintype.card_fin] at h1

/-- Pomožno: vektor iz ℝ³ po komponentah.
pomozno -/
theorem vek3 (v : Fin 3 → ℝ) : v = ![v 0, v 1, v 2] := by ext i; fin_cases i <;> rfl

/-- Pomožno: produkt matrike 3 × 3 z vektorjem.
pomozno -/
theorem mul3 (a b c d e f g h k x y z : ℝ) : !![a, b, c; d, e, f; g, h, k] *ᵥ ![x, y, z] =
    ![a * x + b * y + c * z, d * x + e * y + f * z, g * x + h * y + k * z] := by
  ext i; fin_cases i <;> simp only [Matrix.mulVec, dotProduct, Fin.sum_univ_three] <;> simp

/-- Pomožno: polinom c₀ + c₁x + c₂x². -/
noncomputable def P (c0 c1 c2 : ℝ) : Polynomial ℝ :=
  Polynomial.C c0 + Polynomial.C c1 * Polynomial.X + Polynomial.C c2 * Polynomial.X ^ 2

/-- Pomožno: primerjava koeficientov.
pomozno -/
theorem primerjava (a0 a1 a2 b0 b1 b2 : ℝ) : P a0 a1 a2 = P b0 b1 b2 ↔ (a0 = b0 ∧ a1 = b1 ∧ a2 = b2) := by
  constructor
  · intro h
    have h0 := congrArg (fun p : Polynomial ℝ => p.coeff 0) h
    have h1 := congrArg (fun p : Polynomial ℝ => p.coeff 1) h
    have h2 := congrArg (fun p : Polynomial ℝ => p.coeff 2) h
    simp [P, Polynomial.coeff_X, Polynomial.coeff_C, Polynomial.coeff_X_pow] at h0 h1 h2
    exact ⟨h0, h1, h2⟩
  · rintro ⟨rfl, rfl, rfl⟩; rfl

/-- Pomožno: polinomi stopnje ≤ 2 so natanko P c₀ c₁ c₂.
pomozno -/
theorem zapis_2 (p : Polynomial ℝ) : p ∈ Polynomial.degreeLE ℝ 2 ↔ ∃ c0 c1 c2 : ℝ, p = P c0 c1 c2 := by
  have h0 : p ∈ Polynomial.degreeLE ℝ 2 ↔ p.natDegree ≤ 2 := by
    rw [Polynomial.mem_degreeLE, Polynomial.natDegree_le_iff_degree_le]; rfl
  rw [h0]
  constructor
  · intro h1
    have h2 := p.as_sum_range' 3 (by omega)
    refine ⟨p.coeff 0, p.coeff 1, p.coeff 2, ?_⟩
    conv_lhs => rw [h2]
    simp [P, Finset.sum_range_succ, ← Polynomial.C_mul_X_pow_eq_monomial]
  · rintro ⟨c0, c1, c2, rfl⟩
    unfold P; compute_degree

/-- Pomožno: ogrinjača {1, x} so polinomi P a b 0; dimenziji.
pomozno -/
theorem ogrinjaca_1x : (∀ p : Polynomial ℝ, p ∈ Submodule.span ℝ {(1 : Polynomial ℝ), Polynomial.X} ↔ ∃ a b : ℝ, p = P a b 0) ∧
    Module.finrank ℝ (Submodule.span ℝ {(1 : Polynomial ℝ), Polynomial.X}) = 2 ∧
    Module.finrank ℝ (Submodule.span ℝ {(1 : Polynomial ℝ)}) = 1 := by
  have h : ∀ a b : ℝ, a • (1 : Polynomial ℝ) + b • Polynomial.X = P a b 0 := fun a b => by
    simp [P, Polynomial.smul_eq_C_mul]
  refine ⟨fun p => ?_, dim_2 ?_, finrank_span_singleton one_ne_zero⟩
  · rw [Submodule.mem_span_pair]; simp only [h, eq_comm]
  · rw [LinearIndependent.pair_iff]; intro s t hst
    rw [h, show (0 : Polynomial ℝ) = P 0 0 0 by simp [P], primerjava] at hst
    exact ⟨hst.1, hst.2.1⟩

/-- Pomožno: ℝ₁[x] je ogrinjača {1, x}.
pomozno -/
theorem stopnja_1 : Polynomial.degreeLE ℝ 1 = Submodule.span ℝ {(1 : Polynomial ℝ), Polynomial.X} := by
  ext p
  rw [ogrinjaca_1x.1, Polynomial.mem_degreeLE]
  have h0 : p.degree ≤ 1 ↔ p.natDegree ≤ 1 := by rw [Polynomial.natDegree_le_iff_degree_le]; rfl
  rw [h0]
  constructor
  · intro h
    refine ⟨p.coeff 0, p.coeff 1, ?_⟩
    have h2 := p.as_sum_range' 2 (by omega)
    conv_lhs => rw [h2]
    simp [P, Finset.sum_range_succ, ← Polynomial.C_mul_X_pow_eq_monomial]
  · rintro ⟨a, b, rfl⟩
    have : P a b 0 = Polynomial.C a + Polynomial.C b * Polynomial.X := by simp [P]
    rw [this]; compute_degree

/-! ## Razlaga -/

/-- Odvajanje polinomov in množenje z matriko sta linearna.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#uvod
besedilo: »Enako se obnašata odvajanje polinomov, $(p + q)' = p' + q'$ in $(\lambda p)' = \lambda p'$, ter množenje z matriko, $A(\mathbf{x} + \mathbf{y}) = A\mathbf{x} + A\mathbf{y}$.« -/
theorem uvod {m n : ℕ} (p q : Polynomial ℝ) (l : ℝ) (A : Matrix (Fin m) (Fin n) ℝ) (x y : Fin n → ℝ) :
    Polynomial.derivative (p + q) = Polynomial.derivative p + Polynomial.derivative q ∧
    Polynomial.derivative (l • p) = l • Polynomial.derivative p ∧ A *ᵥ (x + y) = A *ᵥ x + A *ᵥ y :=
  ⟨Polynomial.derivative_add, Polynomial.derivative_smul l p, Matrix.mulVec_add A x y⟩

/-- Odvajanje je linearna preslikava iz polinomov stopnje ≤ n v polinome stopnje ≤ n − 1 (n je tu zapisan kot n + 1).
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#odvajanje
besedilo: »Linearno je tudi odvajanje $D\colon \mathbb{R}_n[x] \to \mathbb{R}_{n-1}[x]$« -/
theorem odvajanje (n : ℕ) : ∃ D : Polynomial.degreeLE ℝ ((n + 1 : ℕ) : WithBot ℕ) →ₗ[ℝ] Polynomial.degreeLE ℝ (n : WithBot ℕ),
    ∀ p, (D p : Polynomial ℝ) = Polynomial.derivative (p : Polynomial ℝ) := by
  refine ⟨(Polynomial.derivative.domRestrict _).codRestrict _ fun p => ?_, fun p => rfl⟩
  have h := Polynomial.mem_degreeLE.1 p.2
  rw [← Polynomial.natDegree_le_iff_degree_le] at h
  rw [LinearMap.domRestrict_apply, Polynomial.mem_degreeLE, ← Polynomial.natDegree_le_iff_degree_le]
  exact (Polynomial.natDegree_derivative_le _).trans (by omega)

/-- Premik ni linearna preslikava.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#premik
besedilo: »| premik $\mathbf{x} \mapsto \mathbf{x} + \mathbf{b}$, $\mathbf{b} \neq \mathbf{0}$ | izhodišče se premakne v $\mathbf{b}$ | ne |« -/
theorem premik {V : Type*} [AddCommGroup V] [Module ℝ V] (b : V) (hb : b ≠ 0) :
    (0 : V) + b = b ∧ ¬ JeLinearna fun x : V => x + b :=
  ⟨zero_add b, fun h => hb (by simpa using nicla h)⟩

example := premik (1 : ℝ) one_ne_zero

/-- Preslikava (x, y) ↦ (x², y) ni linearna, premico y = x preslika v parabolo x = y².
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#kvadrat
besedilo: »| $(x, y) \mapsto (x^2, y)$ | premica $y = x$ se ukrivi v parabolo $x = y^2$ | ne |« -/
theorem kvadrat : (fun p : ℝ × ℝ => (p.1 ^ 2, p.2)) '' {p | p.2 = p.1} = {p | p.1 = p.2 ^ 2} ∧
    ¬ JeLinearna fun p : ℝ × ℝ => (p.1 ^ 2, p.2) := by
  constructor
  · ext ⟨a, b⟩
    simp only [Set.mem_image, Prod.exists, Prod.mk.injEq]
    constructor
    · rintro ⟨x, y, h, rfl, rfl⟩
      have h' : y = x := h
      change x ^ 2 = y ^ 2; rw [h']
    · intro h
      have h' : a = b ^ 2 := h
      exact ⟨b, b, rfl, h'.symm, rfl⟩
  · intro h
    have h1 := congrArg Prod.fst (((linearna_iff _).mp h).2 2 (1, 0))
    norm_num at h1

/-- Definicija linearnosti.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#definicija
besedilo: »$$L(u + v) = L(u) + L(v), \qquad L(\lambda u) = \lambda L(u).$$« -/
theorem definicija {U V : Type*} [AddCommGroup U] [Module ℝ U] [AddCommGroup V] [Module ℝ V] (L : U →ₗ[ℝ] V) (u v : U) (l : ℝ) :
    L (u + v) = L u + L v ∧ L (l • u) = l • L u := ⟨map_add L u v, map_smul L l u⟩

/-- Ničelni vektor se preslika v ničelnega.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#nicelni-vektor
besedilo: »Takoj sledi $L(\mathbf{0}) = L(0 \cdot \mathbf{0}) = 0 \cdot L(\mathbf{0}) = \mathbf{0}$. Linearna preslikava vedno slika ničelni vektor v ničelnega, zato premik iz tabele odpade že na prvem preizkusu.« -/
theorem nicelni_vektor : (∀ {U V : Type} [AddCommGroup U] [Module ℝ U] [AddCommGroup V] [Module ℝ V] (L : U →ₗ[ℝ] V),
      L 0 = L ((0 : ℝ) • (0 : U)) ∧ L ((0 : ℝ) • (0 : U)) = (0 : ℝ) • L 0 ∧ (0 : ℝ) • L 0 = 0 ∧ L 0 = 0) ∧
    ∀ {V : Type} [AddCommGroup V] [Module ℝ V] (b : V), b ≠ 0 → ¬ JeLinearna fun x : V => x + b :=
  ⟨fun L => ⟨by rw [zero_smul], map_smul L 0 0, zero_smul ℝ _, map_zero L⟩, fun b hb => (premik b hb).2⟩

example := nicelni_vektor.2 (1 : ℝ) one_ne_zero

/-- Funkcija 2x + 1 ni linearna preslikava; linearne preslikave ℝ → ℝ so natanko x ↦ kx.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#afina
besedilo: »Ni. Velja $f(0) = 1 \neq 0$, linearna preslikava pa mora $0$ slikati v $0$. Tudi $f(1 + 1) = 5$, $f(1) + f(1) = 6$. Linearne preslikave $\mathbb{R} \to \mathbb{R}$ so natanko $x \mapsto kx$. Funkcija $2x + 1$ je *afina*: linearna preslikava, ki ji sledi premik.« -/
theorem afina : (2 * 0 + 1 : ℝ) = 1 ∧ (1 : ℝ) ≠ 0 ∧ (¬ JeLinearna fun x : ℝ => 2 * x + 1) ∧ (2 * (1 + 1) + 1 : ℝ) = 5 ∧
    ((2 * 1 + 1) + (2 * 1 + 1) : ℝ) = 6 ∧ (∀ f : ℝ → ℝ, JeLinearna f ↔ ∃ k, ∀ x, f x = k * x) ∧
    ∃ (L : ℝ →ₗ[ℝ] ℝ) (b : ℝ), ∀ x, 2 * x + 1 = L x + b := by
  have key : ∀ f : ℝ → ℝ, JeLinearna f ↔ ∃ k, ∀ x, f x = k * x := by
    intro f
    rw [linearna_iff]
    constructor
    · rintro ⟨-, h⟩
      exact ⟨f 1, fun x => by have := h x 1; rwa [smul_eq_mul, mul_one, smul_eq_mul, mul_comm] at this⟩
    · rintro ⟨k, h⟩
      exact ⟨fun u v => by rw [h, h, h]; ring, fun l u => by rw [h, h, smul_eq_mul, smul_eq_mul]; ring⟩
  refine ⟨by norm_num, one_ne_zero, fun h => ?_, by norm_num, by norm_num, key, (2 : ℝ) • LinearMap.id, 1, fun x => by simp⟩
  have := nicla h; norm_num at this

/-- Slike baznih vektorjev določijo preslikavo.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#bazni-vektorji
besedilo: »naj bo $u_1, \ldots, u_n$ baza prostora $U$. Vsak $u$ zapišemo kot $u = \alpha_1 u_1 + \ldots + \alpha_n u_n$.« -/
theorem bazni_vektorji {U V : Type*} [AddCommGroup U] [Module ℝ U] [AddCommGroup V] [Module ℝ V] {n : ℕ}
    (B : Module.Basis (Fin n) ℝ U) (u : U) : (∃ a : Fin n → ℝ, u = ∑ i, a i • B i) ∧
    ∀ L K : U →ₗ[ℝ] V, (∀ i, L (B i) = K (B i)) → L = K :=
  ⟨⟨fun i => B.repr u i, (B.sum_repr u).symm⟩, fun _ _ h => B.ext h⟩

example := (bazni_vektorji (V := ℝ) (Pi.basisFun ℝ (Fin 2)) 0).2 0 0 (fun _ => rfl)

/-- Slika linearne kombinacije.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#slika-kombinacije
besedilo: »$$L(u) = \alpha_1 L(u_1) + \ldots + \alpha_n L(u_n).$$« -/
theorem slika_kombinacije {U V : Type*} [AddCommGroup U] [Module ℝ U] [AddCommGroup V] [Module ℝ V] {n : ℕ}
    (L : U →ₗ[ℝ] V) (b : Fin n → U) (a : Fin n → ℝ) (u : U) (hu : u = ∑ i, a i • b i) : L u = ∑ i, a i • L (b i) := by
  rw [hu, map_sum]; simp only [map_smul]

example := slika_kombinacije (LinearMap.proj 0 : (Fin 2 → ℝ) →ₗ[ℝ] ℝ) (![![1, 0], ![0, 1]]) (![2, 3]) (![2, 3]) (by simp)

/-- Vrtenje ravnine za kot φ. -/
noncomputable def Vrtenje (f : ℝ) : Matrix (Fin 2) (Fin 2) ℝ := !![Real.cos f, -Real.sin f; Real.sin f, Real.cos f]

/-- Vrtenje za 90°: sliki baznih vektorjev.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#vrtenje
besedilo: »vrtenje ravnine za $90^\circ$ v pozitivni smeri pošlje puščico $e_1 = (1, 0)$ v $(0, 1)$, puščico $e_2 = (0, 1)$ pa v $(-1, 0)$.« -/
theorem vrtenje : Vrtenje (Real.pi / 2) *ᵥ ![1, 0] = ![0, 1] ∧ Vrtenje (Real.pi / 2) *ᵥ ![0, 1] = ![-1, 0] := by
  constructor <;> ext i <;> fin_cases i <;> simp [Vrtenje]

/-- Matrika vrtenja za 90°.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#vrtenje-matrika
besedilo: »$$A = \begin{bmatrix} 0 & -1 \\ 1 & 0 \end{bmatrix}.$$« -/
theorem vrtenje_matrika : Vrtenje (Real.pi / 2) = !![0, -1; 1, 0] := by simp [Vrtenje]

/-- Matrika preslikave: v j-tem stolpcu so koordinate L(u_j).
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#matrika
besedilo: »Splošno izberemo bazo $B = \{u_1, \ldots, u_n\}$ prostora $U$ in bazo $C = \{v_1, \ldots, v_m\}$ prostora $V$. **Matrika** $A$ preslikave $L$ glede na $B$ in $C$ ima v $j$-tem **stolpcu** koordinate vektorja $L(u_j)$ v bazi $C$. Matrika je velikosti $m \times n$ in velja« -/
theorem matrika {U V : Type*} [AddCommGroup U] [Module ℝ U] [AddCommGroup V] [Module ℝ V] {m n : ℕ}
    (B : Module.Basis (Fin n) ℝ U) (C : Module.Basis (Fin m) ℝ V) (L : U →ₗ[ℝ] V) :
    (∀ i j, (LinearMap.toMatrix B C L) i j = C.repr (L (B j)) i) ∧
      ∀ u, (C.repr (L u) : Fin m → ℝ) = LinearMap.toMatrix B C L *ᵥ B.repr u :=
  ⟨fun i j => LinearMap.toMatrix_apply B C L i j, fun u => (LinearMap.toMatrix_mulVec_repr B C L u).symm⟩

/-- Koordinate slike.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#matrika-koordinate
besedilo: »$$[L(u)]_C = A\,[u]_B.$$« -/
theorem matrika_koordinate {U V : Type*} [AddCommGroup U] [Module ℝ U] [AddCommGroup V] [Module ℝ V] {m n : ℕ}
    (B : Module.Basis (Fin n) ℝ U) (C : Module.Basis (Fin m) ℝ V) (L : U →ₗ[ℝ] V) (u : U) :
    (C.repr (L u) : Fin m → ℝ) = LinearMap.toMatrix B C L *ᵥ B.repr u := (matrika B C L).2 u

/-- Jedro in slika sta podprostora.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#jedro-in-slika
besedilo: »**Jedro** preslikave je $\ker L = \{u \in U : L(u) = \mathbf{0}\}$, vse, kar se »zbriše«. **Slika** je $\operatorname{im} L = \{L(u) : u \in U\}$, vse, kar preslikava doseže. Jedro je podprostor v $U$, slika pa podprostor v $V$.« -/
theorem jedro_in_slika {U V : Type*} [AddCommGroup U] [Module ℝ U] [AddCommGroup V] [Module ℝ V] (L : U →ₗ[ℝ] V) :
    (∃ S : Submodule ℝ U, (S : Set U) = {u | L u = 0} ∧ S = LinearMap.ker L) ∧
    ∃ S : Submodule ℝ V, (S : Set V) = {v | ∃ u, L u = v} ∧ S = LinearMap.range L :=
  ⟨⟨LinearMap.ker L, by ext x; simp, rfl⟩, ⟨LinearMap.range L, by ext x; simp, rfl⟩⟩

/-- Pomožno: A x je kombinacija stolpcev.
pomozno -/
theorem stolpci {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) (x : Fin n → ℝ) : A *ᵥ x = ∑ j, x j • A.col j := by
  ext i; simp [Matrix.mulVec, dotProduct, Matrix.col, Finset.sum_apply, mul_comm]

/-- Jedro in slika preslikave x ↦ A x.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#jedro-matrike
besedilo: »Za $L(\mathbf{x}) = A\mathbf{x}$ je jedro množica rešitev homogenega sistema $A\mathbf{x} = \mathbf{0}$. Slika je ogrinjača stolpcev matrike $A$, ker je $A\mathbf{x} = x_1 \mathbf{a}_1 + \ldots + x_n \mathbf{a}_n$.« -/
theorem jedro_matrike {m n : ℕ} (A : Matrix (Fin m) (Fin n) ℝ) :
    (∀ x, x ∈ LinearMap.ker A.mulVecLin ↔ A *ᵥ x = 0) ∧
    LinearMap.range A.mulVecLin = Submodule.span ℝ (Set.range A.col) ∧ ∀ x, A *ᵥ x = ∑ j, x j • A.col j :=
  ⟨fun x => by rw [LinearMap.mem_ker, Matrix.mulVecLin_apply], Matrix.range_mulVecLin A, stolpci A⟩

/-- Injektivnost in jedro.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#injektivnost
besedilo: »$L$ je **injektivna** natanko tedaj, ko je $\ker L = \{\mathbf{0}\}$. Iz $L(u) = L(v)$ namreč sledi $L(u - v) = \mathbf{0}$.« -/
theorem injektivnost {U V : Type*} [AddCommGroup U] [Module ℝ U] [AddCommGroup V] [Module ℝ V] (L : U →ₗ[ℝ] V) :
    (Function.Injective L ↔ LinearMap.ker L = ⊥) ∧ ∀ u v, L u = L v → L (u - v) = 0 :=
  ⟨LinearMap.ker_eq_bot.symm, fun u v h => by rw [map_sub, h, sub_self]⟩

example := (injektivnost (0 : ℝ →ₗ[ℝ] ℝ)).2 0 0 rfl

/-- Pomožno: dimenzijska formula.
pomozno -/
theorem formula {U V : Type*} [AddCommGroup U] [Module ℝ U] [Module.Finite ℝ U] [AddCommGroup V] [Module ℝ V] (L : U →ₗ[ℝ] V) :
    Module.finrank ℝ (LinearMap.ker L) + Module.finrank ℝ (LinearMap.range L) = Module.finrank ℝ U := by
  rw [add_comm]; exact LinearMap.finrank_range_add_finrank_ker L

/-- Dimenzijska formula.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#dimenzijska-formula
besedilo: »$$\dim \ker L + \dim \operatorname{im} L = \dim U.$$« -/
theorem dimenzijska_formula {U V : Type*} [AddCommGroup U] [Module ℝ U] [Module.Finite ℝ U] [AddCommGroup V] [Module ℝ V]
    (L : U →ₗ[ℝ] V) : Module.finrank ℝ (LinearMap.ker L) + Module.finrank ℝ (LinearMap.range L) = Module.finrank ℝ U :=
  formula L

/-- Rang preslikave je rang njene matrike v poljubnih bazah.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#rang
besedilo: »Število $\dim \operatorname{im} L$ je **rang** preslikave in je enako rangu njene matrike.« -/
theorem rang {U V : Type*} [AddCommGroup U] [Module ℝ U] [AddCommGroup V] [Module ℝ V] {m n : ℕ}
    (B : Module.Basis (Fin n) ℝ U) (C : Module.Basis (Fin m) ℝ V) (L : U →ₗ[ℝ] V) :
    (LinearMap.toMatrix B C L).rank = Module.finrank ℝ (LinearMap.range L) := by
  rw [Matrix.rank_eq_finrank_range_toLin _ C B, Matrix.toLin_toMatrix]

/-- Iz ℝ³ v ℝ² ni injektivne linearne preslikave.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#r3-r2
besedilo: »Slika leži v $\mathbb{R}^2$, zato je $\dim \operatorname{im} L \le 2$. Iz formule sledi $\dim \ker L = 3 - \dim \operatorname{im} L \ge 1$. Jedro torej vsebuje neničelni vektor in $L$ ni injektivna.« -/
theorem r3_r2 (L : (Fin 3 → ℝ) →ₗ[ℝ] (Fin 2 → ℝ)) : Module.finrank ℝ (LinearMap.range L) ≤ 2 ∧
    Module.finrank ℝ (LinearMap.ker L) = 3 - Module.finrank ℝ (LinearMap.range L) ∧
    1 ≤ Module.finrank ℝ (LinearMap.ker L) ∧ (∃ x, x ≠ 0 ∧ L x = 0) ∧ ¬ Function.Injective L := by
  have h1 := formula L
  have h2 := (LinearMap.range L).finrank_le
  rw [Module.finrank_fin_fun] at h1 h2
  have h3 : 1 ≤ Module.finrank ℝ (LinearMap.ker L) := by omega
  have h4 : LinearMap.ker L ≠ ⊥ := fun h => by rw [h, finrank_bot] at h3; omega
  obtain ⟨x, hx, h0⟩ := (Submodule.ne_bot_iff _).mp h4
  exact ⟨h2, by omega, h3, ⟨x, h0, hx⟩, fun h => h4 ((injektivnost L).1.mp h)⟩

/-- Prehodna matrika za b₁ = (1, 1), b₂ = (1, −1).
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#prehodna
besedilo: »$$P = \begin{bmatrix} 1 & 1 \\ 1 & -1 \end{bmatrix}, \qquad [u]_B = P\,[u]_{B'}.$$« -/
theorem prehodna (s t : ℝ) : (!![1, 1; 1, (-1 : ℝ)]).col 0 = ![1, 1] ∧ (!![1, 1; 1, (-1 : ℝ)]).col 1 = ![1, -1] ∧
    s • ![1, 1] + t • ![1, -1] = !![1, 1; 1, (-1 : ℝ)] *ᵥ ![s, t] := by
  refine ⟨?_, ?_, ?_⟩ <;> ext i <;> fin_cases i <;> simp [Matrix.col]

/-- Pomožno: prehodna matrika in koordinate.
pomozno -/
theorem prehod {U : Type*} [AddCommGroup U] [Module ℝ U] {n : ℕ} (B B' : Module.Basis (Fin n) ℝ U) :
    (B.toMatrix B')⁻¹ = B'.toMatrix B ∧ (∀ u, (B.repr u : Fin n → ℝ) = B.toMatrix B' *ᵥ B'.repr u) ∧
    ∀ u, (B'.repr u : Fin n → ℝ) = (B.toMatrix B')⁻¹ *ᵥ B.repr u := by
  have h : (B.toMatrix B')⁻¹ = B'.toMatrix B := Matrix.inv_eq_right_inv (B.toMatrix_mul_toMatrix_flip B')
  exact ⟨h, fun u => (B'.toMatrix_mulVec_repr B u).symm, fun u => by rw [h]; exact (B.toMatrix_mulVec_repr B' u).symm⟩

/-- Koordinate v novi in stari bazi.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#koordinate-3-1
besedilo: »Vektor z novima koordinatama $(3, 1)$ je $3b_1 + 1b_2 = (4, 2)$. Res: $P \cdot (3, 1) = (3 + 1,\ 3 - 1) = (4, 2)$. V obratno smer računamo s $P^{-1}$: $[u]_{B'} = P^{-1}[u]_B$.« -/
theorem koordinate_3_1 : (3 : ℝ) • ![1, 1] + (1 : ℝ) • ![1, -1] = ![4, (2 : ℝ)] ∧
    !![1, 1; 1, (-1 : ℝ)] *ᵥ ![3, 1] = ![3 + 1, 3 - 1] ∧ ![3 + 1, 3 - 1] = ![4, (2 : ℝ)] ∧
    ∀ {U : Type} [AddCommGroup U] [Module ℝ U] {n : ℕ} (B B' : Module.Basis (Fin n) ℝ U) (u : U),
      (B'.repr u : Fin n → ℝ) = (B.toMatrix B')⁻¹ *ᵥ B.repr u := by
  refine ⟨?_, ?_, ?_, fun B B' => (prehod B B').2.2⟩ <;> ext i <;> fin_cases i <;> norm_num

/-- Pomožno: matrika v novi bazi.
pomozno -/
theorem nova_matrika {U : Type*} [AddCommGroup U] [Module ℝ U] {n : ℕ} (B B' : Module.Basis (Fin n) ℝ U) (L : U →ₗ[ℝ] U) :
    LinearMap.toMatrix B' B' L = (B.toMatrix B')⁻¹ * LinearMap.toMatrix B B L * B.toMatrix B' := by
  rw [(prehod B B').1]; exact (basis_toMatrix_mul_linearMap_toMatrix_mul_basis_toMatrix B' B B' B L).symm

/-- Matrika v novi bazi.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#zamenjava-baze
besedilo: »$$A' = P^{-1} A P.$$« -/
theorem zamenjava_baze {U : Type*} [AddCommGroup U] [Module ℝ U] {n : ℕ} (B B' : Module.Basis (Fin n) ℝ U) (L : U →ₗ[ℝ] U) :
    LinearMap.toMatrix B' B' L = (B.toMatrix B')⁻¹ * LinearMap.toMatrix B B L * B.toMatrix B' := nova_matrika B B' L

/-! ## Primer 1 -/

/-- Predpis iz Primera 1. -/
def l1 (v : Fin 3 → ℝ) : Fin 2 → ℝ := ![v 0 - v 1, v 1 - v 2]

/-- Matrika iz Primera 1. -/
def A1 : Matrix (Fin 2) (Fin 3) ℝ := !![1, -1, 0; 0, 1, -1]

/-- Matrika v standardnih bazah.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#primer-1-formula
besedilo: »$j$-ti stolpec matrike $= L(e_j)$; $\;L(\mathbf{x}) = A\mathbf{x}$« -/
theorem primer1_formula {m n : ℕ} (L : (Fin n → ℝ) →ₗ[ℝ] (Fin m → ℝ)) :
    (∀ j, (LinearMap.toMatrix' L).col j = L (Pi.single j 1)) ∧ ∀ x, L x = LinearMap.toMatrix' L *ᵥ x := by
  refine ⟨fun j => ?_, fun x => (LinearMap.toMatrix'_mulVec L x).symm⟩
  ext i; exact LinearMap.toMatrix'_apply L i j

/-- Primer 1, slike baznih vektorjev.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#primer-1-slike
besedilo: »$L(e_1) = L(1, 0, 0) = (1, 0)$, $L(e_2) = L(0, 1, 0) = (-1, 1)$, $L(e_3) = L(0, 0, 1) = (0, -1)$.« -/
theorem primer1_slike : l1 ![1, 0, 0] = ![1, 0] ∧ l1 ![0, 1, 0] = ![-1, 1] ∧ l1 ![0, 0, 1] = ![0, -1] := by
  refine ⟨?_, ?_, ?_⟩ <;> ext i <;> fin_cases i <;> simp [l1]

/-- Primer 1, matrika.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#primer-1-matrika
besedilo: »Slike zložimo v stolpce: $A = \begin{bmatrix} 1 & -1 & 0 \\ 0 & 1 & -1 \end{bmatrix}$, velikost $2 \times 3$, ker gre $\mathbb{R}^3 \to \mathbb{R}^2$.« -/
theorem primer1_matrika : A1.col 0 = l1 ![1, 0, 0] ∧ A1.col 1 = l1 ![0, 1, 0] ∧ A1.col 2 = l1 ![0, 0, 1] ∧
    ∀ v, l1 v = A1 *ᵥ v := by
  refine ⟨?_, ?_, ?_, fun v => ?_⟩
  · ext i; fin_cases i <;> simp [l1, A1, Matrix.col]
  · ext i; fin_cases i <;> simp [l1, A1, Matrix.col]
  · ext i; fin_cases i <;> simp [l1, A1, Matrix.col]
  · ext i; fin_cases i <;> simp [l1, A1, Matrix.mulVec, dotProduct, Fin.sum_univ_three] <;> ring

/-- Primer 1, produkt.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#primer-1-produkt
besedilo: »$A \cdot (2, 5, 1) = (1 \cdot 2 - 1 \cdot 5 + 0 \cdot 1,\ 0 \cdot 2 + 1 \cdot 5 - 1 \cdot 1) = (-3, 4)$.« -/
theorem primer1_produkt : A1 *ᵥ ![2, 5, 1] = ![1 * 2 - 1 * 5 + 0 * 1, 0 * 2 + 1 * 5 - 1 * 1] ∧
    ![1 * 2 - 1 * 5 + 0 * 1, 0 * 2 + 1 * 5 - 1 * 1] = ![-3, (4 : ℝ)] := by
  rw [← primer1_matrika.2.2.2]
  constructor <;> ext i <;> fin_cases i <;> norm_num [l1]

/-- Primer 1, preizkus po predpisu.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#primer-1-preizkus
besedilo: »$L(2, 5, 1) = (2 - 5,\ 5 - 1) = (-3, 4)$« -/
theorem primer1_preizkus : l1 ![2, 5, 1] = ![2 - 5, 5 - 1] ∧ ![2 - 5, 5 - 1] = ![-3, (4 : ℝ)] := by
  constructor <;> ext i <;> fin_cases i <;> norm_num [l1]

/-- Primer 1, odgovor.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#primer-1-odgovor
besedilo: »Odgovor: $A = \begin{bmatrix} 1 & -1 & 0 \\ 0 & 1 & -1 \end{bmatrix}$ in $L(2, 5, 1) = (-3, 4)$.« -/
theorem primer1_odgovor : (∀ v, l1 v = !![1, -1, 0; 0, 1, -1] *ᵥ v) ∧ l1 ![2, 5, 1] = ![-3, 4] :=
  ⟨primer1_matrika.2.2.2, primer1_preizkus.1.trans primer1_preizkus.2⟩

/-! ## Primer 2 -/

/-- Matrika iz Primera 2. -/
def A2 : Matrix (Fin 3) (Fin 3) ℝ := !![1, 2, 1; 2, 4, 3; 1, 2, 2]

/-- Jedro, slika in dimenzijska formula za matriko 3 × 3.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#primer-2-formula
besedilo: »$\ker L$ = rešitve $A\mathbf{x} = \mathbf{0}$; $\operatorname{im} L$ = ogrinjača stolpcev $A$; $\dim \ker L + \dim \operatorname{im} L = 3$« -/
theorem primer2_formula (A : Matrix (Fin 3) (Fin 3) ℝ) : (∀ x, x ∈ LinearMap.ker A.mulVecLin ↔ A *ᵥ x = 0) ∧
    LinearMap.range A.mulVecLin = Submodule.span ℝ (Set.range A.col) ∧
    Module.finrank ℝ (LinearMap.ker A.mulVecLin) + Module.finrank ℝ (LinearMap.range A.mulVecLin) = 3 :=
  ⟨(jedro_matrike A).1, (jedro_matrike A).2.1, by rw [formula, Module.finrank_fin_fun]⟩

/-- Primer 2, eliminacija.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#primer-2-eliminacija
besedilo: »$V_2 - 2V_1 = (0, 0, 1)$, $V_3 - V_1 = (0, 0, 1)$, nato $V_3 - V_2 = (0, 0, 0)$.« -/
theorem primer2_eliminacija : A2 1 - (2 : ℝ) • A2 0 = ![0, 0, 1] ∧ A2 2 - A2 0 = ![0, 0, 1] ∧
    (A2 2 - A2 0) - (A2 1 - (2 : ℝ) • A2 0) = ![0, 0, 0] := by
  refine ⟨?_, ?_, ?_⟩ <;> ext i <;> fin_cases i <;> norm_num [A2]

/-- Primer 2, jedro.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#primer-2-jedro
besedilo: »Jedro: iz druge vrstice $x_3 = 0$, iz prve $x_1 = -2x_2$. Torej $\mathbf{x} = x_2(-2, 1, 0)$.« -/
theorem primer2_jedro (x : Fin 3 → ℝ) : (A2 *ᵥ x = 0 ↔ (x 2 = 0 ∧ x 0 = -2 * x 1)) ∧
    (A2 *ᵥ x = 0 ↔ x = x 1 • ![-2, 1, 0]) := by
  have h : A2 *ᵥ x = 0 ↔ (x 2 = 0 ∧ x 0 = -2 * x 1) := by
    conv_lhs => rw [vek3 x, A2, mul3]
    constructor
    · intro h
      have h0 := congrFun h 0; have h1 := congrFun h 1
      simp at h0 h1; constructor <;> linarith
    · rintro ⟨h0, h1⟩
      rw [h0, h1]; ext i; fin_cases i <;> simp; ring
  refine ⟨h, h.trans ⟨fun ⟨h0, h1⟩ => ?_, fun h1 => ?_⟩⟩
  · ext i; fin_cases i
    · simp [h1, mul_comm]
    · simp
    · simp [h0]
  · have e0 := congrFun h1 0; have e2 := congrFun h1 2
    simp at e0 e2; exact ⟨e2, by linarith⟩

/-- Primer 2, preizkus.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#primer-2-preizkus
besedilo: »Preizkus: $A \cdot (-2, 1, 0) = (-2 + 2,\ -4 + 4,\ -2 + 2) = (0, 0, 0)$.« -/
theorem primer2_preizkus : A2 *ᵥ ![-2, 1, 0] = ![-2 + 2, -4 + 4, -2 + 2] ∧ ![-2 + 2, -4 + 4, -2 + 2] = ![0, 0, (0 : ℝ)] := by
  rw [A2, mul3]
  constructor <;> ext i <;> fin_cases i <;> norm_num

/-- Pomožno: jedro in slika matrike A2.
pomozno -/
theorem primer2_bazi : LinearMap.ker A2.mulVecLin = Submodule.span ℝ {![-2, 1, 0]} ∧
    LinearMap.range A2.mulVecLin = Submodule.span ℝ {![1, 2, 1], ![1, 3, 2]} ∧
    Module.finrank ℝ (LinearMap.ker A2.mulVecLin) = 1 ∧ Module.finrank ℝ (LinearMap.range A2.mulVecLin) = 2 := by
  have h1 : LinearMap.ker A2.mulVecLin = Submodule.span ℝ {![-2, 1, 0]} := by
    ext x
    rw [LinearMap.mem_ker, Matrix.mulVecLin_apply, (primer2_jedro x).2, Submodule.mem_span_singleton]
    constructor
    · intro h; exact ⟨x 1, h.symm⟩
    · rintro ⟨a, rfl⟩; simp
  have h2 : LinearMap.range A2.mulVecLin = Submodule.span ℝ {![1, 2, 1], ![1, 3, 2]} := by
    ext y
    rw [LinearMap.mem_range, Submodule.mem_span_pair]
    constructor
    · rintro ⟨x, rfl⟩
      refine ⟨x 0 + 2 * x 1, x 2, ?_⟩
      rw [Matrix.mulVecLin_apply, vek3 x, A2, mul3]
      ext i; fin_cases i <;> simp <;> ring
    · rintro ⟨a, b, rfl⟩
      refine ⟨![a, 0, b], ?_⟩
      rw [Matrix.mulVecLin_apply, A2, mul3]
      ext i; fin_cases i <;> simp <;> ring
  refine ⟨h1, h2, ?_, ?_⟩
  · rw [h1]; refine finrank_span_singleton fun h => ?_
    have := congrFun h 1; simp at this
  · rw [h2]; refine dim_2 ?_
    rw [LinearIndependent.pair_iff]; intro s t h
    have e0 := congrFun h 0; have e1 := congrFun h 1
    simp at e0 e1; constructor <;> linarith

/-- Primer 2, odgovor.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#primer-2-odgovor
besedilo: »Odgovor: $\ker L = \mathcal{L}\{(-2, 1, 0)\}$ z dimenzijo $1$, $\operatorname{im} L = \mathcal{L}\{(1, 2, 1), (1, 3, 2)\}$ z dimenzijo $2$. Res $1 + 2 = 3$.« -/
theorem primer2_odgovor : LinearMap.ker A2.mulVecLin = Submodule.span ℝ {![-2, 1, 0]} ∧
    Module.finrank ℝ (LinearMap.ker A2.mulVecLin) = 1 ∧
    LinearMap.range A2.mulVecLin = Submodule.span ℝ {![1, 2, 1], ![1, 3, 2]} ∧
    Module.finrank ℝ (LinearMap.range A2.mulVecLin) = 2 ∧ 1 + 2 = 3 :=
  ⟨primer2_bazi.1, primer2_bazi.2.2.1, primer2_bazi.2.1, primer2_bazi.2.2.2, rfl⟩

/-! ## Primer 3 -/

/-- Matrika odvajanja v bazi {1, x, x²}. -/
def AD : Matrix (Fin 3) (Fin 3) ℝ := !![0, 1, 0; 0, 0, 2; 0, 0, 0]

/-- Primer 3, slike baznih vektorjev.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#primer-3-slike
besedilo: »Slike baznih vektorjev: $D(1) = 0$, $D(x) = 1$, $D(x^2) = 2x$.« -/
theorem primer3_slike : Polynomial.derivative (1 : Polynomial ℝ) = 0 ∧ Polynomial.derivative (Polynomial.X : Polynomial ℝ) = 1 ∧
    Polynomial.derivative (Polynomial.X ^ 2 : Polynomial ℝ) = 2 * Polynomial.X := by
  refine ⟨Polynomial.derivative_one, Polynomial.derivative_X, ?_⟩
  rw [Polynomial.derivative_X_pow]; simp; rfl

/-- Pomožno: odvod polinoma P.
pomozno -/
theorem odvod_P (a b c : ℝ) : Polynomial.derivative (P a b c) = P b (2 * c) 0 := by
  simp only [P, Polynomial.derivative_add, Polynomial.derivative_C, Polynomial.derivative_C_mul, Polynomial.derivative_X,
    Polynomial.derivative_X_pow, Polynomial.C_mul, Polynomial.C_0]
  simp; ring

/-- Primer 3, matrika: stolpci so koordinate slik.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#primer-3-matrika
besedilo: »Njihove koordinate v $B$ so $(0, 0, 0)$, $(1, 0, 0)$, $(0, 2, 0)$. To so stolpci: $A = \begin{bmatrix} 0 & 1 & 0 \\ 0 & 0 & 2 \\ 0 & 0 & 0 \end{bmatrix}$.« -/
theorem primer3_matrika : Polynomial.derivative (P 1 0 0) = P 0 0 0 ∧ Polynomial.derivative (P 0 1 0) = P 1 0 0 ∧
    Polynomial.derivative (P 0 0 1) = P 0 2 0 ∧ AD.col 0 = ![0, 0, 0] ∧ AD.col 1 = ![1, 0, 0] ∧ AD.col 2 = ![0, 2, 0] := by
  refine ⟨by rw [odvod_P]; norm_num, by rw [odvod_P]; norm_num, by rw [odvod_P]; norm_num, ?_, ?_, ?_⟩ <;>
    ext i <;> fin_cases i <;> simp [AD, Matrix.col]

/-- Primer 3, računanje odvoda z matriko.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#primer-3-racun
besedilo: »$[p]_B = (3, -1, 4)$, zato $A[p]_B = (-1,\ 2 \cdot 4,\ 0) = (-1, 8, 0)$, kar je polinom $-1 + 8x$.« -/
theorem primer3_racun : 3 - Polynomial.X + 4 * Polynomial.X ^ 2 = P 3 (-1) 4 ∧ AD *ᵥ ![3, -1, 4] = ![-1, 2 * 4, 0] ∧
    ![-1, 2 * 4, 0] = ![-1, 8, (0 : ℝ)] ∧ P (-1) 8 0 = -1 + 8 * Polynomial.X := by
  refine ⟨?_, ?_, by norm_num, ?_⟩
  · simp only [P, Polynomial.C_neg, Polynomial.C_1]
    rw [show (Polynomial.C 3 : Polynomial ℝ) = 3 from rfl, show (Polynomial.C 4 : Polynomial ℝ) = 4 from rfl]; ring
  · rw [AD, mul3]; ext i; fin_cases i <;> norm_num
  · simp only [P, Polynomial.C_neg, Polynomial.C_1, Polynomial.C_0]
    rw [show (Polynomial.C 8 : Polynomial ℝ) = 8 from rfl]; ring

/-- Primer 3, preizkus z odvajanjem.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#primer-3-preizkus
besedilo: »Preizkus z odvajanjem: $(3 - x + 4x^2)' = -1 + 8x$.« -/
theorem primer3_preizkus : Polynomial.derivative (3 - Polynomial.X + 4 * Polynomial.X ^ 2 : Polynomial ℝ) = -1 + 8 * Polynomial.X := by
  rw [primer3_racun.1, odvod_P, ← primer3_racun.2.2.2]; norm_num

/-- Primer 3, jedro.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#primer-3-jedro
besedilo: »Jedro: $p' = 0$ natanko za konstante, $\ker D = \mathcal{L}\{1\}$, dimenzija $1$.« -/
theorem primer3_jedro : (∀ p ∈ Polynomial.degreeLE ℝ 2, Polynomial.derivative p = 0 ↔ ∃ c : ℝ, p = Polynomial.C c) ∧
    (∀ p ∈ Polynomial.degreeLE ℝ 2, Polynomial.derivative p = 0 ↔ p ∈ Submodule.span ℝ {(1 : Polynomial ℝ)}) ∧
    Module.finrank ℝ (Submodule.span ℝ {(1 : Polynomial ℝ)}) = 1 := by
  have h : ∀ p ∈ Polynomial.degreeLE ℝ 2, Polynomial.derivative p = 0 ↔ ∃ c : ℝ, p = Polynomial.C c := by
    intro p _
    constructor
    · intro h; exact ⟨_, Polynomial.eq_C_of_derivative_eq_zero h⟩
    · rintro ⟨c, rfl⟩; exact Polynomial.derivative_C
  refine ⟨h, fun p hp => (h p hp).trans ?_, ogrinjaca_1x.2.2⟩
  rw [Submodule.mem_span_singleton]
  simp only [Polynomial.smul_eq_C_mul, mul_one, eq_comm]

example := primer3_jedro.1 0 (Submodule.zero_mem _)

/-- Pomožno: slika odvajanja.
pomozno -/
theorem slika_odvoda (q : Polynomial ℝ) : (∃ p ∈ Polynomial.degreeLE ℝ 2, Polynomial.derivative p = q) ↔
    q ∈ Polynomial.degreeLE ℝ 1 := by
  rw [stopnja_1, ogrinjaca_1x.1]
  constructor
  · rintro ⟨p, hp, rfl⟩
    obtain ⟨a, b, c, rfl⟩ := (zapis_2 p).mp hp
    exact ⟨b, 2 * c, odvod_P a b c⟩
  · rintro ⟨a, b, rfl⟩
    refine ⟨P 0 a (b / 2), (zapis_2 _).mpr ⟨_, _, _, rfl⟩, ?_⟩
    rw [odvod_P, mul_div_cancel₀ b two_ne_zero]

/-- Primer 3, slika.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#primer-3-slika
besedilo: »Slika: odvod polinoma stopnje $\le 2$ ima stopnjo $\le 1$ in vsak tak polinom je odvod nekega, zato $\operatorname{im} D = \mathbb{R}_1[x] = \mathcal{L}\{1, x\}$, dimenzija $2$.« -/
theorem primer3_slika : (∀ q : Polynomial ℝ, (∃ p ∈ Polynomial.degreeLE ℝ 2, Polynomial.derivative p = q) ↔
      q ∈ Polynomial.degreeLE ℝ 1) ∧ Polynomial.degreeLE ℝ 1 = Submodule.span ℝ {(1 : Polynomial ℝ), Polynomial.X} ∧
    Module.finrank ℝ (Polynomial.degreeLE ℝ 1) = 2 :=
  ⟨slika_odvoda, stopnja_1, by rw [stopnja_1]; exact ogrinjaca_1x.2.1⟩

/-- Primer 3, odgovor.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#primer-3-odgovor
besedilo: »Odgovor: matrika je $A$ iz 2. koraka, $D(p) = -1 + 8x$, jedro so konstante, slika $\mathbb{R}_1[x]$. Velja $1 + 2 = 3 = \dim \mathbb{R}_2[x]$.« -/
theorem primer3_odgovor : AD = !![0, 1, 0; 0, 0, 2; 0, 0, 0] ∧
    Polynomial.derivative (3 - Polynomial.X + 4 * Polynomial.X ^ 2 : Polynomial ℝ) = -1 + 8 * Polynomial.X ∧
    (∀ p ∈ Polynomial.degreeLE ℝ 2, Polynomial.derivative p = 0 ↔ ∃ c : ℝ, p = Polynomial.C c) ∧
    (∀ q : Polynomial ℝ, (∃ p ∈ Polynomial.degreeLE ℝ 2, Polynomial.derivative p = q) ↔ q ∈ Polynomial.degreeLE ℝ 1) ∧
    Module.finrank ℝ (Submodule.span ℝ {(1 : Polynomial ℝ)}) + Module.finrank ℝ (Polynomial.degreeLE ℝ 1) = 3 ∧
    Module.finrank ℝ (Polynomial.degreeLE ℝ 2) = 3 := by
  refine ⟨rfl, primer3_preizkus, primer3_jedro.1, slika_odvoda, by rw [ogrinjaca_1x.2.2, primer3_slika.2.2], ?_⟩
  have h : (Polynomial.degreeLE ℝ 2 : Submodule ℝ (Polynomial ℝ)) = Polynomial.degreeLT ℝ 3 := by
    ext p
    rw [Polynomial.mem_degreeLT, Polynomial.degree_lt_iff_coeff_zero, Polynomial.mem_degreeLE]
    exact Polynomial.degree_le_iff_coeff_zero p 2 |>.trans
      ⟨fun h m hm => h m (by exact_mod_cast hm), fun h m hm => h m (by exact_mod_cast hm)⟩
  rw [h, (Polynomial.degreeLTEquiv ℝ 3).finrank_eq, Module.finrank_fin_fun]

example := primer3_odgovor.2.2.1 0 (Submodule.zero_mem _)

/-! ## Primer 4 -/

/-- Matrika v standardni bazi. -/
def A4 : Matrix (Fin 2) (Fin 2) ℝ := !![3, 1; 0, 2]
/-- Prehodna matrika. -/
def P4 : Matrix (Fin 2) (Fin 2) ℝ := !![1, 1; 0, -1]

/-- Primer 4, P je sam svoj inverz.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#primer-4-inverz
besedilo: »$P = \begin{bmatrix} 1 & 1 \\ 0 & -1 \end{bmatrix}$. Izračunamo $P \cdot P = \begin{bmatrix} 1 & 0 \\ 0 & 1 \end{bmatrix}$, zato je $P^{-1} = P$.« -/
theorem primer4_inverz : P4.col 0 = ![1, 0] ∧ P4.col 1 = ![1, -1] ∧ P4 * P4 = !![1, 0; 0, 1] ∧ P4⁻¹ = P4 := by
  have h : P4 * P4 = !![1, 0; 0, 1] := by
    ext i j; fin_cases i <;> fin_cases j <;> norm_num [P4, Matrix.mul_apply, Fin.sum_univ_two]
  refine ⟨?_, ?_, h, Matrix.inv_eq_right_inv (by rw [h, Matrix.one_fin_two])⟩ <;>
    ext i <;> fin_cases i <;> simp [P4, Matrix.col]

/-- Primer 4, koordinate.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#primer-4-koordinate
besedilo: »Koordinate: $P^{-1} \cdot (5, -2) = (5 - 2,\ 2) = (3, 2)$. Preizkus: $3b_1 + 2b_2 = (3 + 2,\ 0 - 2) = (5, -2)$.« -/
theorem primer4_koordinate : P4⁻¹ *ᵥ ![5, -2] = ![5 - 2, 2] ∧ ![5 - 2, 2] = ![3, (2 : ℝ)] ∧
    (3 : ℝ) • ![1, (0 : ℝ)] + (2 : ℝ) • ![1, (-1 : ℝ)] = ![3 + 2, 0 - 2] ∧ ![3 + 2, 0 - 2] = ![5, (-2 : ℝ)] := by
  rw [primer4_inverz.2.2.2]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ext i <;> fin_cases i <;> norm_num [P4]

/-- Primer 4, produkt AP.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#primer-4-ap
besedilo: »$AP = \begin{bmatrix} 3 & 1 \\ 0 & 2 \end{bmatrix}\begin{bmatrix} 1 & 1 \\ 0 & -1 \end{bmatrix} = \begin{bmatrix} 3 & 2 \\ 0 & -2 \end{bmatrix}$.« -/
theorem primer4_ap : A4 * P4 = !![3, 1; 0, 2] * !![1, 1; 0, -1] ∧
    (!![3, 1; 0, 2] * !![1, 1; 0, -1] : Matrix (Fin 2) (Fin 2) ℝ) = !![3, 2; 0, -2] := by
  refine ⟨rfl, ?_⟩
  ext i j; fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_apply, Fin.sum_univ_two]

/-- Primer 4, diagonalna matrika.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#primer-4-diagonalna
besedilo: »$A' = \begin{bmatrix} 1 & 1 \\ 0 & -1 \end{bmatrix}\begin{bmatrix} 3 & 2 \\ 0 & -2 \end{bmatrix} = \begin{bmatrix} 3 & 0 \\ 0 & 2 \end{bmatrix}$. Matrika je diagonalna: $L(b_1) = 3b_1$ in $L(b_2) = 2b_2$. Preslikava v tej bazi le raztegne vsako smer posebej.« -/
theorem primer4_diagonalna : P4⁻¹ * (A4 * P4) = !![1, 1; 0, -1] * !![3, 2; 0, -2] ∧
    (!![1, 1; 0, -1] * !![3, 2; 0, -2] : Matrix (Fin 2) (Fin 2) ℝ) = !![3, 0; 0, 2] ∧
    A4 *ᵥ ![1, 0] = (3 : ℝ) • ![1, 0] ∧ A4 *ᵥ ![1, -1] = (2 : ℝ) • ![1, -1] := by
  refine ⟨by rw [primer4_inverz.2.2.2, primer4_ap.1, primer4_ap.2]; rfl, ?_, ?_, ?_⟩
  · ext i j; fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_apply, Fin.sum_univ_two]
  · ext i; fin_cases i <;> norm_num [A4]
  · ext i; fin_cases i <;> norm_num [A4]

/-! ## Pogoste napake in povzetek -/

/-- Linearna funkcija 2x + 1 ni linearna preslikava.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#napaka-linearna
besedilo: »Ker $f(0) \neq 0$, ni linearna preslikava. Popravek: najprej preveri $L(\mathbf{0}) = \mathbf{0}$; premiki in prosti členi niso linearni.« -/
theorem napaka_linearna : (2 * 0 + 1 : ℝ) ≠ 0 ∧ (¬ JeLinearna fun x : ℝ => 2 * x + 1) ∧
    (∀ f : ℝ → ℝ, JeLinearna f → f 0 = 0) ∧ ∀ b : ℝ, b ≠ 0 → ¬ JeLinearna fun x : ℝ => x + b :=
  ⟨by norm_num, afina.2.2.1, fun _ h => nicla h, fun b hb => (premik b hb).2⟩

example := napaka_linearna.2.2.1 (fun x => x) ⟨LinearMap.id, fun _ => rfl⟩
example := napaka_linearna.2.2.2 1 one_ne_zero

/-- Smer prehodne matrike; PAP⁻¹ je v splošnem druga matrika.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#napaka-smer
besedilo: »**Napačna smer prehodne matrike.** Študent pomnoži stare koordinate s $P$ in misli, da dobi nove. $P$ pretvarja **iz novih v stare**. Popravek: $[u]_{B'} = P^{-1}[u]_B$ in $A' = P^{-1}AP$, ne $PAP^{-1}$.« -/
theorem napaka_smer : (∀ {U : Type} [AddCommGroup U] [Module ℝ U] {n : ℕ} (B B' : Module.Basis (Fin n) ℝ U) (L : U →ₗ[ℝ] U) (u : U),
      (B.repr u : Fin n → ℝ) = B.toMatrix B' *ᵥ B'.repr u ∧ (B'.repr u : Fin n → ℝ) = (B.toMatrix B')⁻¹ *ᵥ B.repr u ∧
      LinearMap.toMatrix B' B' L = (B.toMatrix B')⁻¹ * LinearMap.toMatrix B B L * B.toMatrix B') ∧
    ∃ A Q : Matrix (Fin 2) (Fin 2) ℝ, IsUnit Q.det ∧ Q⁻¹ * A * Q ≠ Q * A * Q⁻¹ := by
  refine ⟨fun B B' L u => ⟨(prehod B B').2.1 u, (prehod B B').2.2 u, nova_matrika B B' L⟩,
    !![1, 0; 0, 2], !![1, 1; 0, 1], by simp [Matrix.det_fin_two], fun h => ?_⟩
  have hi : (!![1, 1; 0, 1] : Matrix (Fin 2) (Fin 2) ℝ)⁻¹ = !![1, -1; 0, 1] := Matrix.inv_eq_right_inv (by
    ext i j; fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_apply, Fin.sum_univ_two])
  rw [hi] at h
  have h1 := congrFun (congrFun h 0) 1
  norm_num [Matrix.mul_apply, Fin.sum_univ_two] at h1

/-- Prvi stolpec stopničaste oblike iz primera 2 ne leži v sliki; slika je ravnina x − y + z = 0.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#napaka-stolpci
besedilo: »V primeru 2 je 1. stolpec stopničaste oblike $(1, 0, 0)$, ki sploh ni v sliki (slika je ravnina $x - y + z = 0$).« -/
theorem napaka_stolpci : !![1, 0, 0; -2, 1, 0; 1, -1, 1] * A2 = !![1, 2, 1; 0, 0, 1; 0, 0, 0] ∧
    (!![1, 2, 1; 0, 0, 1; 0, 0, 0] : Matrix (Fin 3) (Fin 3) ℝ).IsRowEchelon ∧
    (!![1, 2, 1; 0, 0, 1; 0, 0, 0] : Matrix (Fin 3) (Fin 3) ℝ).col 0 = ![1, 0, 0] ∧
    (∀ y : Fin 3 → ℝ, y ∈ LinearMap.range A2.mulVecLin ↔ y 0 - y 1 + y 2 = 0) ∧ ![1, 0, 0] ∉ LinearMap.range A2.mulVecLin := by
  have h : ∀ y : Fin 3 → ℝ, y ∈ LinearMap.range A2.mulVecLin ↔ y 0 - y 1 + y 2 = 0 := fun y => by
    rw [primer2_bazi.2.1, Submodule.mem_span_pair]
    constructor
    · rintro ⟨a, b, rfl⟩; simp; ring
    · intro hy
      refine ⟨3 * y 0 - y 1, y 1 - 2 * y 0, ?_⟩
      ext i; fin_cases i <;> simp <;> linarith
  refine ⟨?_, ?_, ?_, h, by rw [h]; simp⟩
  · ext i j; fin_cases i <;> fin_cases j <;> simp [A2, Matrix.mul_apply, Fin.sum_univ_three] <;> norm_num
  · intro i j hij c hc
    fin_cases i <;> fin_cases j <;> try exact absurd hij (by decide)
    all_goals fin_cases c <;> first | rfl | exact absurd (hc 0 (by decide)) (by simp)
  · ext i; fin_cases i <;> rfl

/-- Povzetek: linearnost.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#povzetek-linearnost
besedilo: »$L\colon U \to V$ je linearna, če ohranja vsoto in množenje s skalarjem; vedno velja $L(\mathbf{0}) = \mathbf{0}$.« -/
theorem povzetek_linearnost {U V : Type*} [AddCommGroup U] [Module ℝ U] [AddCommGroup V] [Module ℝ V] (f : U → V) :
    (JeLinearna f ↔ ((∀ u v, f (u + v) = f u + f v) ∧ ∀ (l : ℝ) u, f (l • u) = l • f u)) ∧ (JeLinearna f → f 0 = 0) :=
  ⟨linearna_iff f, nicla⟩

example := (povzetek_linearnost (fun x : ℝ => x)).2 ⟨LinearMap.id, fun _ => rfl⟩

/-- Povzetek: matrika preslikave.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#povzetek-matrika
besedilo: »Matrika preslikave ima v $j$-tem stolpcu koordinate $L(u_j)$ v bazi $C$ prostora $V$; velja $[L(u)]_C = A[u]_B$.« -/
theorem povzetek_matrika {U V : Type*} [AddCommGroup U] [Module ℝ U] [AddCommGroup V] [Module ℝ V] {m n : ℕ}
    (B : Module.Basis (Fin n) ℝ U) (C : Module.Basis (Fin m) ℝ V) (L : U →ₗ[ℝ] V) :
    (∀ i j, (LinearMap.toMatrix B C L) i j = C.repr (L (B j)) i) ∧
      ∀ u, (C.repr (L u) : Fin m → ℝ) = LinearMap.toMatrix B C L *ᵥ B.repr u := matrika B C L

/-- Povzetek: jedro in slika.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#povzetek-jedro
besedilo: »Jedro $\ker L$ (rešitve $A\mathbf{x} = \mathbf{0}$) je podprostor domene, slika $\operatorname{im} L$ (ogrinjača stolpcev) podprostor kodomene. $L$ je injektivna $\iff \ker L = \{\mathbf{0}\}$.« -/
theorem povzetek_jedro {U V : Type*} [AddCommGroup U] [Module ℝ U] [AddCommGroup V] [Module ℝ V] (L : U →ₗ[ℝ] V) {m n : ℕ}
    (A : Matrix (Fin m) (Fin n) ℝ) : (∃ S : Submodule ℝ U, (S : Set U) = {u | L u = 0}) ∧
    (∃ S : Submodule ℝ V, (S : Set V) = {v | ∃ u, L u = v}) ∧ (∀ x, x ∈ LinearMap.ker A.mulVecLin ↔ A *ᵥ x = 0) ∧
    LinearMap.range A.mulVecLin = Submodule.span ℝ (Set.range A.col) ∧ (Function.Injective L ↔ LinearMap.ker L = ⊥) :=
  ⟨(jedro_in_slika L).1.imp fun _ h => h.1, (jedro_in_slika L).2.imp fun _ h => h.1, (jedro_matrike A).1, (jedro_matrike A).2.1,
    (injektivnost L).1⟩

/-- Povzetek: dimenzijska formula.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#povzetek-formula
besedilo: »Dimenzijska formula: $\dim \ker L + \dim \operatorname{im} L = \dim U$.« -/
theorem povzetek_formula {U V : Type*} [AddCommGroup U] [Module ℝ U] [Module.Finite ℝ U] [AddCommGroup V] [Module ℝ V]
    (L : U →ₗ[ℝ] V) : Module.finrank ℝ (LinearMap.ker L) + Module.finrank ℝ (LinearMap.range L) = Module.finrank ℝ U :=
  formula L

/-- Povzetek: prehodna matrika.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#povzetek-prehodna
besedilo: »Prehodna matrika $P$ ima v stolpcih novo bazo v starih koordinatah: $[u]_B = P[u]_{B'}$, nova matrika preslikave je $A' = P^{-1}AP$.« -/
theorem povzetek_prehodna {U : Type*} [AddCommGroup U] [Module ℝ U] {n : ℕ} (B B' : Module.Basis (Fin n) ℝ U) (L : U →ₗ[ℝ] U) :
    (∀ i j, B.toMatrix B' i j = B.repr (B' j) i) ∧ (∀ u, (B.repr u : Fin n → ℝ) = B.toMatrix B' *ᵥ B'.repr u) ∧
    LinearMap.toMatrix B' B' L = (B.toMatrix B')⁻¹ * LinearMap.toMatrix B B L * B.toMatrix B' :=
  ⟨fun _ _ => rfl, (prehod B B').2.1, nova_matrika B B' L⟩

/-! ## Naloga 1 -/

/-- Predpis L(p) = (x + 1)p′ − 2p. -/
noncomputable def LN (p : Polynomial ℝ) : Polynomial ℝ := (Polynomial.X + 1) * Polynomial.derivative p - 2 * p

/-- Matrika preslikave L v bazi {1, x, x²}. -/
def AN : Matrix (Fin 3) (Fin 3) ℝ := !![-2, 1, 0; 0, -1, 2; 0, 0, 0]

/-- Naloga 1, linearnost.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#naloga-1-linearnost
besedilo: »Linearnost: odvajanje je linearno, zato je $L(p + q) = (x + 1)(p' + q') - 2(p + q) = L(p) + L(q)$ in $L(\lambda p) = (x + 1)\lambda p' - 2\lambda p = \lambda L(p)$.« -/
theorem naloga1_linearnost (p q : Polynomial ℝ) (l : ℝ) :
    LN (p + q) = (Polynomial.X + 1) * (Polynomial.derivative p + Polynomial.derivative q) - 2 * (p + q) ∧
    LN (p + q) = LN p + LN q ∧
    LN (l • p) = (Polynomial.X + 1) * (l • Polynomial.derivative p) - 2 * (l • p) ∧ LN (l • p) = l • LN p := by
  refine ⟨by rw [LN, Polynomial.derivative_add], by simp only [LN, Polynomial.derivative_add]; ring,
    by rw [LN, Polynomial.derivative_smul], ?_⟩
  rw [LN, LN, Polynomial.derivative_smul]; simp only [Polynomial.smul_eq_C_mul]; ring

/-- Pomožno: L po koeficientih.
pomozno -/
theorem LN_P (a b c : ℝ) : LN (P a b c) = P (b - 2 * a) (2 * c - b) 0 := by
  rw [LN, odvod_P]
  simp only [P, Polynomial.C_sub, Polynomial.C_mul, Polynomial.C_0]
  rw [show (Polynomial.C 2 : Polynomial ℝ) = 2 from rfl]; ring

/-- Naloga 1, slike baznih vektorjev.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#naloga-1-slike
besedilo: »Slike baznih vektorjev: $L(1) = -2$, $L(x) = (x + 1) - 2x = 1 - x$, $L(x^2) = 2x(x + 1) - 2x^2 = 2x$.« -/
theorem naloga1_slike : LN 1 = -2 ∧ LN Polynomial.X = (Polynomial.X + 1) - 2 * Polynomial.X ∧
    (Polynomial.X + 1) - 2 * Polynomial.X = (1 - Polynomial.X : Polynomial ℝ) ∧
    LN (Polynomial.X ^ 2) = 2 * Polynomial.X * (Polynomial.X + 1) - 2 * Polynomial.X ^ 2 ∧
    2 * Polynomial.X * (Polynomial.X + 1) - 2 * Polynomial.X ^ 2 = (2 * Polynomial.X : Polynomial ℝ) := by
  obtain ⟨h1, h2, h3⟩ := primer3_slike
  refine ⟨by rw [LN, h1]; ring, by rw [LN, h2]; ring, by ring, by rw [LN, h3]; ring, by ring⟩

/-- Naloga 1, matrika.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#naloga-1-matrika
besedilo: »Njihove koordinate v $B$ so $(-2, 0, 0)$, $(1, -1, 0)$, $(0, 2, 0)$. To so stolpci: $A = \begin{bmatrix} -2 & 1 & 0 \\ 0 & -1 & 2 \\ 0 & 0 & 0 \end{bmatrix}$.« -/
theorem naloga1_matrika : LN (P 1 0 0) = P (-2) 0 0 ∧ LN (P 0 1 0) = P 1 (-1) 0 ∧ LN (P 0 0 1) = P 0 2 0 ∧
    AN.col 0 = ![-2, 0, 0] ∧ AN.col 1 = ![1, -1, 0] ∧ AN.col 2 = ![0, 2, 0] := by
  refine ⟨by rw [LN_P]; norm_num, by rw [LN_P]; norm_num, by rw [LN_P]; norm_num, ?_, ?_, ?_⟩ <;>
    ext i <;> fin_cases i <;> simp [AN, Matrix.col]

/-- Naloga 1, vrednost.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#naloga-1-vrednost
besedilo: »$[p]_B = (3, -1, 4)$, zato $A[p]_B = (-6 - 1,\ 1 + 8,\ 0) = (-7, 9, 0)$, torej $L(p) = -7 + 9x$. Preizkus po predpisu: $(x + 1)(8x - 1) - 2(3 - x + 4x^2) = 8x^2 + 7x - 1 - 6 + 2x - 8x^2 = 9x - 7$.« -/
theorem naloga1_vrednost : AN *ᵥ ![3, -1, 4] = ![-6 - 1, 1 + 8, 0] ∧ ![-6 - 1, 1 + 8, 0] = ![-7, 9, (0 : ℝ)] ∧
    LN (3 - Polynomial.X + 4 * Polynomial.X ^ 2) = -7 + 9 * Polynomial.X ∧
    (Polynomial.X + 1) * (8 * Polynomial.X - 1) - 2 * (3 - Polynomial.X + 4 * Polynomial.X ^ 2) =
      (8 * Polynomial.X ^ 2 + 7 * Polynomial.X - 1 - 6 + 2 * Polynomial.X - 8 * Polynomial.X ^ 2 : Polynomial ℝ) ∧
    8 * Polynomial.X ^ 2 + 7 * Polynomial.X - 1 - 6 + 2 * Polynomial.X - 8 * Polynomial.X ^ 2 =
      (9 * Polynomial.X - 7 : Polynomial ℝ) := by
  refine ⟨?_, by norm_num, by rw [LN, primer3_preizkus]; ring, by ring, by ring⟩
  rw [AN, mul3]; ext i; fin_cases i <;> norm_num

/-- Naloga 1, jedro.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#naloga-1-jedro
besedilo: »Iz druge vrstice $x_2 = 2x_3$, iz prve $x_1 = \tfrac12 x_2 = x_3$. Torej $\ker L = \mathcal{L}\{(1, 2, 1)\}$, to je polinom $1 + 2x + x^2 = (x + 1)^2$. Preizkus: $(x + 1) \cdot 2(x + 1) - 2(x + 1)^2 = 0$.« -/
theorem naloga1_jedro : (∀ a b c : ℝ, AN *ᵥ ![a, b, c] = 0 ↔ (b = 2 * c ∧ a = 1 / 2 * b)) ∧
    (∀ b c : ℝ, b = 2 * c → 1 / 2 * b = c) ∧
    (∀ p ∈ Polynomial.degreeLE ℝ 2, LN p = 0 ↔ p ∈ Submodule.span ℝ {P 1 2 1}) ∧
    1 + 2 * Polynomial.X + Polynomial.X ^ 2 = ((Polynomial.X + 1) ^ 2 : Polynomial ℝ) ∧
    P 1 2 1 = 1 + 2 * Polynomial.X + Polynomial.X ^ 2 ∧
    (Polynomial.X + 1) * (2 * (Polynomial.X + 1)) - 2 * (Polynomial.X + 1) ^ 2 = (0 : Polynomial ℝ) := by
  refine ⟨fun a b c => ?_, fun b c h => by rw [h]; ring, fun p hp => ?_, by ring, ?_, by ring⟩
  · rw [AN, mul3]
    constructor
    · intro h
      have h0 := congrFun h 0; have h1 := congrFun h 1
      simp at h0 h1; constructor <;> linarith
    · rintro ⟨rfl, rfl⟩; ext i; fin_cases i <;> simp
  · obtain ⟨a, b, c, rfl⟩ := (zapis_2 p).mp hp
    have hs : ∀ t : ℝ, t • P 1 2 1 = P t (2 * t) t := fun t => by
      simp only [P, Polynomial.smul_eq_C_mul, Polynomial.C_1, Polynomial.C_mul]; ring
    rw [LN_P, show (0 : Polynomial ℝ) = P 0 0 0 by simp [P], primerjava, Submodule.mem_span_singleton]
    simp only [hs, primerjava]
    constructor
    · rintro ⟨h1, h2, -⟩; exact ⟨a, rfl, by linarith, by linarith⟩
    · rintro ⟨t, rfl, rfl, rfl⟩; exact ⟨by ring, by ring, trivial⟩
  · simp only [P, Polynomial.C_1, one_mul]; rfl

example := naloga1_jedro.2.1 2 1 (by norm_num)
example := naloga1_jedro.2.2.1 0 (Submodule.zero_mem _)

/-- Pomožno: slika L.
pomozno -/
theorem LN_slika (q : Polynomial ℝ) : (∃ p ∈ Polynomial.degreeLE ℝ 2, LN p = q) ↔ q ∈ Polynomial.degreeLE ℝ 1 := by
  rw [stopnja_1, ogrinjaca_1x.1]
  constructor
  · rintro ⟨p, hp, rfl⟩
    obtain ⟨a, b, c, rfl⟩ := (zapis_2 p).mp hp
    exact ⟨_, _, LN_P a b c⟩
  · rintro ⟨a, b, rfl⟩
    refine ⟨P (-(a + b) / 2) (-b) 0, (zapis_2 _).mpr ⟨_, _, _, rfl⟩, ?_⟩
    rw [LN_P, primerjava]; exact ⟨by ring, by ring, rfl⟩

/-- Naloga 1, slika.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#naloga-1-slika
besedilo: »$\operatorname{im} L = \mathcal{L}\{-2,\ 1 - x\} = \mathbb{R}_1[x]$.« -/
theorem naloga1_slika : (∀ q : Polynomial ℝ, (∃ p ∈ Polynomial.degreeLE ℝ 2, LN p = q) ↔
      q ∈ Submodule.span ℝ {(-2 : Polynomial ℝ), 1 - Polynomial.X}) ∧
    Submodule.span ℝ {(-2 : Polynomial ℝ), 1 - Polynomial.X} = Polynomial.degreeLE ℝ 1 := by
  have h : Submodule.span ℝ {(-2 : Polynomial ℝ), 1 - Polynomial.X} = Polynomial.degreeLE ℝ 1 := by
    ext q
    have hs : ∀ a b : ℝ, a • (-2 : Polynomial ℝ) + b • (1 - Polynomial.X) = P (-2 * a + b) (-b) 0 := fun a b => by
      simp only [P, Polynomial.smul_eq_C_mul, Polynomial.C_add, Polynomial.C_mul, Polynomial.C_neg, Polynomial.C_0]
      rw [show (Polynomial.C 2 : Polynomial ℝ) = 2 from rfl]; ring
    rw [stopnja_1, ogrinjaca_1x.1, Submodule.mem_span_pair]
    simp only [hs]
    constructor
    · rintro ⟨a, b, rfl⟩; exact ⟨_, _, rfl⟩
    · rintro ⟨a, b, rfl⟩; exact ⟨-(a + b) / 2, -b, by rw [primerjava]; exact ⟨by ring, by ring, rfl⟩⟩
  exact ⟨fun q => by rw [LN_slika, h], h⟩

/-- Naloga 1, korak 7: razsežnosti jedra in slike, L ni injektivna in ni surjektivna.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#naloga-1-dimenziji
besedilo: »$\dim \ker L = 1$ in $\dim \operatorname{im} L = 2$, vsota je $3 = \dim \mathbb{R}_2[x]$. Ker jedro ni $\{\mathbf{0}\}$, $L$ ni injektivna; ker $x^2$ ni v sliki, ni surjektivna.« -/
theorem naloga1_dimenziji : ∃ L : Polynomial.degreeLE ℝ 2 →ₗ[ℝ] Polynomial.degreeLE ℝ 2, (∀ p, (L p : Polynomial ℝ) = LN p) ∧
    Module.finrank ℝ (LinearMap.ker L) = 1 ∧ Module.finrank ℝ (LinearMap.range L) = 2 ∧ 1 + 2 = 3 ∧
    Module.finrank ℝ (Polynomial.degreeLE ℝ 2) = 3 ∧ LinearMap.ker L ≠ ⊥ ∧ ¬ Function.Injective L ∧
    (∀ p, (L p : Polynomial ℝ) ≠ Polynomial.X ^ 2) ∧ ¬ Function.Surjective L := by
  have hm : ∀ p ∈ Polynomial.degreeLE ℝ 2, LN p ∈ Polynomial.degreeLE ℝ 2 := fun p hp => by
    obtain ⟨a, b, c, rfl⟩ := (zapis_2 p).mp hp
    rw [LN_P]; exact (zapis_2 _).mpr ⟨_, _, _, rfl⟩
  let L : Polynomial.degreeLE ℝ 2 →ₗ[ℝ] Polynomial.degreeLE ℝ 2 :=
    { toFun := fun p => ⟨LN p, hm p p.2⟩
      map_add' := fun p q => Subtype.ext (by simp only [LN, Submodule.coe_add, Polynomial.derivative_add]; ring)
      map_smul' := fun a p => Subtype.ext (by
        simp only [LN, Submodule.coe_smul, Polynomial.derivative_smul, RingHom.id_apply, mul_smul_comm, smul_sub]) }
  have hL : ∀ p, (L p : Polynomial ℝ) = LN p := fun p => rfl
  have h3 : Module.finrank ℝ (Polynomial.degreeLE ℝ 2) = 3 := primer3_odgovor.2.2.2.2.2
  have hx : ∀ p, (L p : Polynomial ℝ) ≠ Polynomial.X ^ 2 := fun p h => by
    have := (LN_slika (Polynomial.X ^ 2)).1 ⟨p, p.2, h⟩
    rw [Polynomial.mem_degreeLE, Polynomial.degree_X_pow] at this
    exact absurd this (by decide)
  have hr : Module.finrank ℝ (LinearMap.range L) = 2 := by
    rw [(Submodule.equivMapOfInjective _ (Submodule.injective_subtype (Polynomial.degreeLE ℝ 2)) (LinearMap.range L)).finrank_eq]
    rw [show (LinearMap.range L).map (Polynomial.degreeLE ℝ 2).subtype = Polynomial.degreeLE ℝ 1 from ?_]
    · exact primer3_slika.2.2
    · ext q
      rw [← LN_slika]
      simp only [Submodule.mem_map, LinearMap.mem_range]
      constructor
      · rintro ⟨_, ⟨p, rfl⟩, rfl⟩; exact ⟨p, p.2, rfl⟩
      · rintro ⟨p, hp, rfl⟩; exact ⟨_, ⟨⟨p, hp⟩, rfl⟩, rfl⟩
  have : Module.Finite ℝ (Polynomial.degreeLE ℝ 2) := Module.finite_of_finrank_pos (by rw [h3]; norm_num)
  have hf := formula L
  have hk : Module.finrank ℝ (LinearMap.ker L) = 1 := by omega
  have hb : LinearMap.ker L ≠ ⊥ := fun h => by rw [h, finrank_bot] at hk; omega
  refine ⟨L, hL, hk, hr, rfl, h3, hb, fun h => hb (LinearMap.ker_eq_bot.2 h), hx, fun h => ?_⟩
  obtain ⟨p, hp⟩ := h ⟨Polynomial.X ^ 2, by rw [Polynomial.mem_degreeLE, Polynomial.degree_X_pow]; rfl⟩
  exact hx p (congrArg Subtype.val hp)

/-- Prehodna matrika Naloge 1. -/
def PN : Matrix (Fin 3) (Fin 3) ℝ := !![1, 1, 1; 0, 1, 2; 0, 0, 1]

/-- Naloga 1, prehodna matrika.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#naloga-1-prehodna
besedilo: »Prehodna matrika ima v stolpcih koordinate polinomov $1$, $x + 1$, $(x + 1)^2 = 1 + 2x + x^2$ v bazi $B$: $P = \begin{bmatrix} 1 & 1 & 1 \\ 0 & 1 & 2 \\ 0 & 0 & 1 \end{bmatrix}$, njen obrat je $P^{-1} = \begin{bmatrix} 1 & -1 & 1 \\ 0 & 1 & -2 \\ 0 & 0 & 1 \end{bmatrix}$.« -/
theorem naloga1_prehodna : (Polynomial.X + 1) ^ 2 = (1 + 2 * Polynomial.X + Polynomial.X ^ 2 : Polynomial ℝ) ∧
    1 = P (PN 0 0) (PN 1 0) (PN 2 0) ∧ Polynomial.X + 1 = P (PN 0 1) (PN 1 1) (PN 2 1) ∧
    (Polynomial.X + 1) ^ 2 = P (PN 0 2) (PN 1 2) (PN 2 2) ∧ PN⁻¹ = !![1, -1, 1; 0, 1, -2; 0, 0, 1] := by
  refine ⟨by ring, by simp [P, PN], by simp [P, PN, add_comm], ?_, Matrix.inv_eq_right_inv ?_⟩
  · rw [show P (PN 0 2) (PN 1 2) (PN 2 2) = P 1 2 1 from rfl, naloga1_jedro.2.2.2.2.1]; ring
  · ext i j; fin_cases i <;> fin_cases j <;> norm_num [PN, Matrix.mul_apply, Fin.sum_univ_three]

/-- Naloga 1, matrika v novi bazi.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#naloga-1-nova-matrika
besedilo: »$AP = \begin{bmatrix} -2 & -1 & 0 \\ 0 & -1 & 0 \\ 0 & 0 & 0 \end{bmatrix}$ in $A' = P^{-1}(AP) = \begin{bmatrix} -2 & 0 & 0 \\ 0 & -1 & 0 \\ 0 & 0 & 0 \end{bmatrix}$.« -/
theorem naloga1_nova_matrika : AN * PN = !![-2, -1, 0; 0, -1, 0; 0, 0, 0] ∧
    PN⁻¹ * (AN * PN) = !![-2, 0, 0; 0, -1, 0; 0, 0, 0] := by
  have h : AN * PN = !![-2, -1, 0; 0, -1, 0; 0, 0, 0] := by
    ext i j; fin_cases i <;> fin_cases j <;> norm_num [AN, PN, Matrix.mul_apply, Fin.sum_univ_three]
  refine ⟨h, ?_⟩
  rw [h, naloga1_prehodna.2.2.2.2]
  ext i j; fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_apply, Fin.sum_univ_three]

/-- Naloga 1, preizkus brez matrik.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#naloga-1-preizkus
besedilo: »$L(1) = -2 \cdot 1$, $L(x + 1) = (x + 1) - 2(x + 1) = -(x + 1)$, $L\big((x + 1)^2\big) = 0$.« -/
theorem naloga1_preizkus : LN 1 = -2 * 1 ∧ LN (Polynomial.X + 1) = (Polynomial.X + 1) - 2 * (Polynomial.X + 1) ∧
    (Polynomial.X + 1) - 2 * (Polynomial.X + 1) = (-(Polynomial.X + 1) : Polynomial ℝ) ∧
    LN ((Polynomial.X + 1) ^ 2) = 0 := by
  refine ⟨by rw [naloga1_slike.1]; ring, ?_, by ring, ?_⟩
  · rw [LN, Polynomial.derivative_add, Polynomial.derivative_X, Polynomial.derivative_one]; ring
  · rw [← naloga1_jedro.2.2.2.1, ← naloga1_jedro.2.2.2.2.1, LN_P]; norm_num [P]

/-- Naloga 1, odgovor.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#naloga-1-odgovor
besedilo: »Odgovor: $L(3 - x + 4x^2) = -7 + 9x$; $\ker L = \mathcal{L}\{(x + 1)^2\}$, $\operatorname{im} L = \mathbb{R}_1[x]$, $L$ ni ne injektivna ne surjektivna; v bazi $B'$ je matrika diagonalna z $-2$, $-1$, $0$ na diagonali, torej $L$ vsak vektor baze $B'$ le pomnoži s številom, tretjega z $0$ (ta razpenja jedro).« -/
theorem naloga1_odgovor : LN (3 - Polynomial.X + 4 * Polynomial.X ^ 2) = -7 + 9 * Polynomial.X ∧
    (∀ p ∈ Polynomial.degreeLE ℝ 2, LN p = 0 ↔ p ∈ Submodule.span ℝ {(Polynomial.X + 1) ^ 2}) ∧
    (∀ q : Polynomial ℝ, (∃ p ∈ Polynomial.degreeLE ℝ 2, LN p = q) ↔ q ∈ Polynomial.degreeLE ℝ 1) ∧
    (∃ p ∈ Polynomial.degreeLE ℝ 2, p ≠ 0 ∧ LN p = 0) ∧
    (∃ q ∈ Polynomial.degreeLE ℝ 2, ¬ ∃ p ∈ Polynomial.degreeLE ℝ 2, LN p = q) ∧
    PN⁻¹ * (AN * PN) = !![-2, 0, 0; 0, -1, 0; 0, 0, 0] ∧ LN 1 = -2 * 1 ∧
    LN (Polynomial.X + 1) = -(Polynomial.X + 1) ∧ LN ((Polynomial.X + 1) ^ 2) = 0 := by
  have h0 : (0 : Polynomial ℝ) = P 0 0 0 := by simp [P]
  refine ⟨naloga1_vrednost.2.2.1, fun p hp => ?_, LN_slika, ⟨P 1 2 1, (zapis_2 _).mpr ⟨_, _, _, rfl⟩, fun h => ?_, ?_⟩,
    ⟨P 0 0 1, (zapis_2 _).mpr ⟨_, _, _, rfl⟩, fun h => ?_⟩, naloga1_nova_matrika.2, naloga1_preizkus.1,
    naloga1_preizkus.2.1.trans naloga1_preizkus.2.2.1, naloga1_preizkus.2.2.2⟩
  · rw [naloga1_jedro.2.2.1 p hp, naloga1_jedro.2.2.2.2.1, naloga1_jedro.2.2.2.1]
  · rw [h0, primerjava] at h; exact one_ne_zero h.1
  · rw [LN_P, h0]; norm_num
  · rw [LN_slika, stopnja_1, ogrinjaca_1x.1] at h
    obtain ⟨a, b, hab⟩ := h
    rw [primerjava] at hab; exact one_ne_zero hab.2.2

example := naloga1_odgovor.2.1 0 (Submodule.zero_mem _)

/-! ## Naloga 2 -/

/-- Naloga 2, formula.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#naloga-2-formula
besedilo: »naj bosta $U$ in $V$ vektorska prostora, $U$ končnorazsežen, in $L\colon U \to V$ linearna. Potem je $\dim \ker L + \dim \operatorname{im} L = \dim U$.« -/
theorem naloga2_formula {U V : Type*} [AddCommGroup U] [Module ℝ U] [Module.Finite ℝ U] [AddCommGroup V] [Module ℝ V]
    (L : U →ₗ[ℝ] V) : Module.finrank ℝ (LinearMap.ker L) + Module.finrank ℝ (LinearMap.range L) = Module.finrank ℝ U :=
  formula L

/-- Naloga 2 (a).
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#naloga-2-a
besedilo: »(a) Slika je podprostor v $\mathbb{R}^3$, zato je $\dim \operatorname{im} L \in \{0, 1, 2, 3\}$. Iz formule je $\dim \ker L = 5 - \dim \operatorname{im} L \in \{2, 3, 4, 5\}$. Jedro ima vedno dimenzijo vsaj $2$, zato $L$ ni nikoli injektivna; vrednost $2$ doseže natanko surjektivna $L$, vrednost $5$ ničelna preslikava.« -/
theorem naloga2_a (L : (Fin 5 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ)) : Module.finrank ℝ (LinearMap.range L) ∈ ({0, 1, 2, 3} : Set ℕ) ∧
    Module.finrank ℝ (LinearMap.ker L) = 5 - Module.finrank ℝ (LinearMap.range L) ∧
    Module.finrank ℝ (LinearMap.ker L) ∈ ({2, 3, 4, 5} : Set ℕ) ∧ 2 ≤ Module.finrank ℝ (LinearMap.ker L) ∧
    ¬ Function.Injective L ∧ (Module.finrank ℝ (LinearMap.ker L) = 2 ↔ Function.Surjective L) ∧
    (Module.finrank ℝ (LinearMap.ker L) = 5 ↔ L = 0) := by
  have h1 := formula L
  have h2 := (LinearMap.range L).finrank_le
  rw [Module.finrank_fin_fun] at h1 h2
  have h3 : 2 ≤ Module.finrank ℝ (LinearMap.ker L) := by omega
  simp only [Set.mem_insert_iff, Set.mem_singleton_iff]
  refine ⟨by omega, by omega, by omega, h3, fun h => ?_, ?_, ?_⟩
  · rw [(injektivnost L).1.mp h, finrank_bot] at h3; omega
  · rw [← LinearMap.range_eq_top]
    constructor
    · intro h; exact Submodule.eq_top_of_finrank_eq (by rw [Module.finrank_fin_fun]; omega)
    · intro h; rw [h, finrank_top, Module.finrank_fin_fun] at h1; omega
  · rw [← LinearMap.range_eq_bot, ← Submodule.finrank_eq_zero (R := ℝ)]; omega

/-- Naloga 2 (b), ℝ³.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#naloga-2-b
besedilo: »(b) Če je $\ker L = \operatorname{im} L$, imata enako dimenzijo $k$ in formula da $2k = \dim U$. Za $U = \mathbb{R}^3$ bi moralo biti $2k = 3$, kar za celo število $k$ ni mogoče: take preslikave ni.« -/
theorem naloga2_b : (∀ {U : Type} [AddCommGroup U] [Module ℝ U] [Module.Finite ℝ U] (L : U →ₗ[ℝ] U),
      LinearMap.ker L = LinearMap.range L → 2 * Module.finrank ℝ (LinearMap.ker L) = Module.finrank ℝ U) ∧
    (¬ ∃ k : ℕ, 2 * k = 3) ∧ ¬ ∃ L : (Fin 3 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ), LinearMap.ker L = LinearMap.range L := by
  have key : ∀ {U : Type} [AddCommGroup U] [Module ℝ U] [Module.Finite ℝ U] (L : U →ₗ[ℝ] U),
      LinearMap.ker L = LinearMap.range L → 2 * Module.finrank ℝ (LinearMap.ker L) = Module.finrank ℝ U := by
    intro U _ _ _ L h
    have := formula L
    rw [← h] at this; omega
  refine ⟨key, fun ⟨k, hk⟩ => by omega, fun ⟨L, hL⟩ => ?_⟩
  have := key L hL
  rw [Module.finrank_fin_fun] at this; omega

/-- Matrika preslikave (x₁, x₂, x₃, x₄) ↦ (x₃, x₄, 0, 0). -/
def E4 : Matrix (Fin 4) (Fin 4) ℝ := !![0, 0, 1, 0; 0, 0, 0, 1; 0, 0, 0, 0; 0, 0, 0, 0]

/-- Pomožno: predpis preslikave E4.
pomozno -/
theorem E4_predpis (x : Fin 4 → ℝ) : E4 *ᵥ x = ![x 2, x 3, 0, 0] := by
  ext i; fin_cases i <;> simp [E4, Matrix.mulVec, dotProduct, Fin.sum_univ_four]

/-- Naloga 2 (b), ℝ⁴.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#naloga-2-b-4
besedilo: »Za $U = \mathbb{R}^4$ je $k = 2$ in preslikava obstaja, na primer $L(x_1, x_2, x_3, x_4) = (x_3, x_4, 0, 0)$. Njeno jedro so vektorji z $x_3 = x_4 = 0$, torej $\mathcal{L}\{e_1, e_2\}$; njena slika so vektorji oblike $(a, b, 0, 0)$, torej prav tako $\mathcal{L}\{e_1, e_2\}$.« -/
theorem naloga2_b4 : 2 * 2 = 4 ∧ (∀ x : Fin 4 → ℝ, E4.mulVecLin x = ![x 2, x 3, 0, 0]) ∧
    (∀ x, x ∈ LinearMap.ker E4.mulVecLin ↔ (x 2 = 0 ∧ x 3 = 0)) ∧
    (∀ y, y ∈ LinearMap.range E4.mulVecLin ↔ ∃ a b : ℝ, y = ![a, b, 0, 0]) ∧
    LinearMap.ker E4.mulVecLin = Submodule.span ℝ {![1, 0, 0, 0], ![0, 1, 0, 0]} ∧
    LinearMap.range E4.mulVecLin = Submodule.span ℝ {![1, 0, 0, 0], ![0, 1, 0, 0]} := by
  have h1 : ∀ x, x ∈ LinearMap.ker E4.mulVecLin ↔ (x 2 = 0 ∧ x 3 = 0) := by
    intro x
    rw [LinearMap.mem_ker, Matrix.mulVecLin_apply, E4_predpis]
    constructor
    · intro h; exact ⟨congrFun h 0, congrFun h 1⟩
    · rintro ⟨h, k⟩; rw [h, k]; ext i; fin_cases i <;> rfl
  have h2 : ∀ y, y ∈ LinearMap.range E4.mulVecLin ↔ ∃ a b : ℝ, y = ![a, b, 0, 0] := by
    intro y
    simp only [LinearMap.mem_range, Matrix.mulVecLin_apply, E4_predpis]
    constructor
    · rintro ⟨x, rfl⟩; exact ⟨_, _, rfl⟩
    · rintro ⟨a, b, rfl⟩; exact ⟨![0, 0, a, b], by simp⟩
  have hs : ∀ a b : ℝ, a • ![1, 0, 0, 0] + b • ![0, 1, 0, 0] = ![a, b, 0, (0 : ℝ)] := fun a b => by
    ext i; fin_cases i <;> simp
  refine ⟨rfl, fun x => E4_predpis x, h1, h2, ?_, ?_⟩
  · ext x
    rw [h1, Submodule.mem_span_pair]
    simp only [hs]
    constructor
    · rintro ⟨h, k⟩; refine ⟨x 0, x 1, ?_⟩; ext i; fin_cases i <;> simp [h, k]
    · rintro ⟨a, b, rfl⟩; exact ⟨rfl, rfl⟩
  · ext y
    rw [h2, Submodule.mem_span_pair]
    simp only [hs, eq_comm]

example := naloga2_b.1 E4.mulVecLin (naloga2_b4.2.2.2.2.1.trans naloga2_b4.2.2.2.2.2.symm)

/-- Naloga 2 (c), prva smer.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#naloga-2-c-1
besedilo: »(c) Smer $\Rightarrow$: naj bo $L$ injektivna in $u \in \ker L$. Potem je $L(u) = \mathbf{0} = L(\mathbf{0})$ in zaradi injektivnosti $u = \mathbf{0}$.« -/
theorem naloga2_c1 {U V : Type*} [AddCommGroup U] [Module ℝ U] [AddCommGroup V] [Module ℝ V] (L : U →ₗ[ℝ] V)
    (h : Function.Injective L) (u : U) (hu : u ∈ LinearMap.ker L) : L u = 0 ∧ (0 : V) = L 0 ∧ u = 0 :=
  ⟨hu, (map_zero L).symm, h (by rw [map_zero]; exact hu)⟩

example := naloga2_c1 (LinearMap.id : ℝ →ₗ[ℝ] ℝ) Function.injective_id 0 (Submodule.zero_mem _)

/-- Naloga 2 (c), druga smer.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#naloga-2-c-2
besedilo: »Smer $\Leftarrow$: naj bo $\ker L = \{\mathbf{0}\}$ in $L(u) = L(v)$. Zaradi linearnosti je $L(u - v) = L(u) - L(v) = \mathbf{0}$, torej $u - v \in \ker L$, zato $u - v = \mathbf{0}$ in $u = v$.« -/
theorem naloga2_c2 {U V : Type*} [AddCommGroup U] [Module ℝ U] [AddCommGroup V] [Module ℝ V] (L : U →ₗ[ℝ] V)
    (h : LinearMap.ker L = ⊥) (u v : U) (huv : L u = L v) :
    L (u - v) = L u - L v ∧ L u - L v = 0 ∧ u - v ∈ LinearMap.ker L ∧ u - v = 0 ∧ u = v := by
  have h1 : u - v ∈ LinearMap.ker L := (injektivnost L).2 u v huv
  have h2 : u - v = 0 := by rw [h] at h1; exact h1
  exact ⟨map_sub L u v, sub_eq_zero.mpr huv, h1, h2, sub_eq_zero.mp h2⟩

example := naloga2_c2 (LinearMap.id : ℝ →ₗ[ℝ] ℝ) LinearMap.ker_id 0 0 rfl

/-! ## Naloga 3 -/

/-- Matrika s parametrom t. -/
def At (t : ℝ) : Matrix (Fin 3) (Fin 3) ℝ := !![1, 1, t; 1, t, 1; t, 1, 1]

/-- Naloga 3, determinanta.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#naloga-3-det
besedilo: »Razvoj determinante po prvi vrstici: $\det A_t = 1 \cdot (t - 1) - 1 \cdot (1 - t) + t \cdot (1 - t^2) = -t^3 + 3t - 2$.« -/
theorem naloga3_det (t : ℝ) : (At t).det = 1 * (t - 1) - 1 * (1 - t) + t * (1 - t ^ 2) ∧
    1 * (t - 1) - 1 * (1 - t) + t * (1 - t ^ 2) = -t ^ 3 + 3 * t - 2 := by
  refine ⟨?_, by ring⟩
  rw [At]; simp [Matrix.det_fin_three]; ring

/-- Naloga 3, razcep.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#naloga-3-razcep
besedilo: »Ničla $t = 1$: $-1 + 3 - 2 = 0$. Po deljenju s $(t - 1)$ dobimo $-t^3 + 3t - 2 = -(t - 1)(t^2 + t - 2) = -(t - 1)^2(t + 2)$.« -/
theorem naloga3_razcep (t : ℝ) : (-1 + 3 - 2 : ℝ) = 0 ∧ -t ^ 3 + 3 * t - 2 = -(t - 1) * (t ^ 2 + t - 2) ∧
    -(t - 1) * (t ^ 2 + t - 2) = -(t - 1) ^ 2 * (t + 2) := ⟨by norm_num, by ring, by ring⟩

/-- Pomožno: kdaj je det ≠ 0.
pomozno -/
theorem det_At (t : ℝ) : (At t).det ≠ 0 ↔ (t ≠ 1 ∧ t ≠ -2) := by
  rw [(naloga3_det t).1, (naloga3_det t).2, (naloga3_razcep t).2.1, (naloga3_razcep t).2.2, neg_mul, neg_ne_zero,
    mul_ne_zero_iff, pow_ne_zero_iff two_ne_zero, sub_ne_zero, ne_eq (t + 2), ← eq_neg_iff_add_eq_zero]

/-- Pomožno: kvadratna matrika: bijektivnost, jedro, slika in determinanta.
pomozno -/
theorem kvadratna {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) : (Function.Bijective A.mulVecLin ↔ A.det ≠ 0) ∧
    (A.det ≠ 0 → LinearMap.ker A.mulVecLin = ⊥ ∧ LinearMap.range A.mulVecLin = ⊤) := by
  have h1 : Function.Injective A.mulVecLin ↔ A.det ≠ 0 := by
    rw [← isUnit_iff_ne_zero, ← Matrix.isUnit_iff_isUnit_det, ← Matrix.mulVec_injective_iff_isUnit]; rfl
  have h2 := LinearMap.injective_iff_surjective (f := A.mulVecLin)
  refine ⟨⟨fun h => h1.mp h.1, fun h => ⟨h1.mpr h, h2.mp (h1.mpr h)⟩⟩, fun h => ?_⟩
  exact ⟨LinearMap.ker_eq_bot.mpr (h1.mpr h), LinearMap.range_eq_top.mpr (h2.mp (h1.mpr h))⟩

/-- Naloga 3 (a).
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#naloga-3-a
besedilo: »(a) $L_t$ je obrnljiva natanko tedaj, ko je $\det A_t \neq 0$, torej za vse $t$ razen $t = 1$ in $t = -2$. Takrat je $\ker L_t = \{\mathbf{0}\}$ in $\operatorname{im} L_t = \mathbb{R}^3$.« -/
theorem naloga3_a (t : ℝ) : (Function.Bijective (At t).mulVecLin ↔ (At t).det ≠ 0) ∧ ((At t).det ≠ 0 ↔ (t ≠ 1 ∧ t ≠ -2)) ∧
    ((At t).det ≠ 0 → LinearMap.ker (At t).mulVecLin = ⊥ ∧ LinearMap.range (At t).mulVecLin = ⊤) :=
  ⟨(kvadratna _).1, det_At t, (kvadratna _).2⟩

example := (naloga3_a 0).2.2 ((det_At 0).mpr (by norm_num))

/-- Pomožno: baza ravnine x₁ + x₂ + x₃ = 0.
pomozno -/
theorem ravnina : (∀ x : Fin 3 → ℝ, x ∈ Submodule.span ℝ {![-1, 1, 0], ![-1, 0, (1 : ℝ)]} ↔ x 0 + x 1 + x 2 = 0) ∧
    LinearIndependent ℝ ![![-1, 1, 0], ![-1, 0, (1 : ℝ)]] := by
  constructor
  · intro x
    rw [Submodule.mem_span_pair]
    constructor
    · rintro ⟨a, b, rfl⟩; simp
    · intro h; refine ⟨x 1, x 2, ?_⟩
      ext i; fin_cases i <;> simp
      linarith
  · rw [LinearIndependent.pair_iff]; intro s t h
    have h1 := congrFun h 1; have h2 := congrFun h 2
    simp at h1 h2; exact ⟨h1, h2⟩

/-- Pomožno: premica skozi (1, 1, 1).
pomozno -/
theorem premica : (∀ x : Fin 3 → ℝ, x ∈ Submodule.span ℝ {![1, 1, (1 : ℝ)]} ↔ (x 0 = x 2 ∧ x 1 = x 2)) ∧
    Module.finrank ℝ (Submodule.span ℝ {![1, 1, (1 : ℝ)]}) = 1 := by
  constructor
  · intro x
    rw [Submodule.mem_span_singleton]
    constructor
    · rintro ⟨a, rfl⟩; simp
    · rintro ⟨h, k⟩; exact ⟨x 2, by ext i; fin_cases i <;> simp [h, k]⟩
  · refine finrank_span_singleton fun h => ?_
    have := congrFun h 0; simp at this

/-- Pomožno: jedro in slika pri t = 1.
pomozno -/
theorem t1 : (∀ x, x ∈ LinearMap.ker (At 1).mulVecLin ↔ x 0 + x 1 + x 2 = 0) ∧
    LinearMap.range (At 1).mulVecLin = Submodule.span ℝ {![1, 1, 1]} := by
  have h : ∀ x : Fin 3 → ℝ, At 1 *ᵥ x = (x 0 + x 1 + x 2) • ![1, 1, 1] := fun x => by
    conv_lhs => rw [vek3 x, At, mul3]
    ext i; fin_cases i <;> simp
  constructor
  · intro x
    rw [LinearMap.mem_ker, Matrix.mulVecLin_apply, h]
    constructor
    · intro h1; simpa using congrFun h1 0
    · intro h1; rw [h1, zero_smul]
  · ext y
    rw [LinearMap.mem_range, Submodule.mem_span_singleton]
    simp only [Matrix.mulVecLin_apply, h]
    constructor
    · rintro ⟨x, rfl⟩; exact ⟨_, rfl⟩
    · rintro ⟨a, rfl⟩; exact ⟨![a, 0, 0], by simp⟩

/-- Naloga 3 (b), t = 1.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#naloga-3-t1
besedilo: »(b) $t = 1$: vse tri vrstice so $(1, 1, 1)$, rang je $1$. Jedro je ravnina $x_1 + x_2 + x_3 = 0$ s prostima $x_2, x_3$: baza $(-1, 1, 0)$, $(-1, 0, 1)$. Slika je ogrinjača edinega neodvisnega stolpca: $\operatorname{im} L_1 = \mathcal{L}\{(1, 1, 1)\}$. Dimenziji: $2 + 1 = 3$.« -/
theorem naloga3_t1 : (∀ i, At 1 i = ![1, 1, 1]) ∧ (At 1).rank = 1 ∧
    (∀ x, x ∈ LinearMap.ker (At 1).mulVecLin ↔ x 0 + x 1 + x 2 = 0) ∧
    LinearMap.ker (At 1).mulVecLin = Submodule.span ℝ {![-1, 1, 0], ![-1, 0, 1]} ∧
    LinearIndependent ℝ ![![-1, 1, 0], ![-1, 0, (1 : ℝ)]] ∧
    LinearMap.range (At 1).mulVecLin = Submodule.span ℝ {![1, 1, 1]} ∧
    Module.finrank ℝ (LinearMap.ker (At 1).mulVecLin) = 2 ∧ Module.finrank ℝ (LinearMap.range (At 1).mulVecLin) = 1 ∧ 2 + 1 = 3 := by
  have hk : LinearMap.ker (At 1).mulVecLin = Submodule.span ℝ {![-1, 1, 0], ![-1, 0, 1]} := by
    ext x; rw [t1.1, ravnina.1]
  have hr : Module.finrank ℝ (LinearMap.range (At 1).mulVecLin) = 1 := by rw [t1.2]; exact premica.2
  refine ⟨fun i => ?_, hr, t1.1, hk, ravnina.2, t1.2, by rw [hk]; exact dim_2 ravnina.2, hr, rfl⟩
  ext j; fin_cases i <;> fin_cases j <;> simp [At]

/-- Pomožno: jedro in slika pri t = −2.
pomozno -/
theorem t2 : LinearMap.ker (At (-2)).mulVecLin = Submodule.span ℝ {![1, 1, 1]} ∧
    (∀ y, y ∈ LinearMap.range (At (-2)).mulVecLin ↔ y 0 + y 1 + y 2 = 0) := by
  have h : ∀ x : Fin 3 → ℝ, At (-2) *ᵥ x = ![x 0 + x 1 - 2 * x 2, x 0 - 2 * x 1 + x 2, -2 * x 0 + x 1 + x 2] := fun x => by
    conv_lhs => rw [vek3 x, At, mul3]
    ext i; fin_cases i <;> simp <;> ring
  constructor
  · ext x
    rw [LinearMap.mem_ker, Matrix.mulVecLin_apply, h, premica.1]
    constructor
    · intro h1
      have e0 := congrFun h1 0; have e1 := congrFun h1 1
      simp at e0 e1; constructor <;> linarith
    · rintro ⟨h1, h2⟩; rw [h1, h2]; ext i; fin_cases i <;> simp <;> ring
  · intro y
    rw [LinearMap.mem_range]
    simp only [Matrix.mulVecLin_apply, h]
    constructor
    · rintro ⟨x, rfl⟩; simp; ring
    · intro h1
      refine ⟨![(2 * y 0 + y 1) / 3, (y 0 - y 1) / 3, 0], ?_⟩
      ext i; fin_cases i <;> simp <;> linarith

/-- Naloga 3, eliminacija pri t = −2.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#naloga-3-t2-eliminacija
besedilo: »$A_{-2} = \begin{bmatrix} 1 & 1 & -2 \\ 1 & -2 & 1 \\ -2 & 1 & 1 \end{bmatrix}$. Eliminacija: $V_2 - V_1 = (0, -3, 3)$, $V_3 + 2V_1 = (0, 3, -3)$, nato $V_3 + V_2 = (0, 0, 0)$. Rang je $2$« -/
theorem naloga3_t2_eliminacija : At (-2) = !![1, 1, -2; 1, -2, 1; -2, 1, 1] ∧ At (-2) 1 - At (-2) 0 = ![0, -3, 3] ∧
    At (-2) 2 + (2 : ℝ) • At (-2) 0 = ![0, 3, -3] ∧ ![0, 3, -3] + ![0, -3, 3] = ![0, 0, (0 : ℝ)] ∧ (At (-2)).rank = 2 := by
  refine ⟨rfl, ?_, ?_, ?_, ?_⟩
  · ext i; fin_cases i <;> norm_num [At]
  · ext i; fin_cases i <;> norm_num [At]
  · ext i; fin_cases i <;> norm_num
  · have h1 := formula (At (-2)).mulVecLin
    rw [t2.1, premica.2, Module.finrank_fin_fun] at h1
    have h2 : (At (-2)).rank = Module.finrank ℝ (LinearMap.range (At (-2)).mulVecLin) := rfl
    omega

/-- Naloga 3, jedro pri t = −2.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#naloga-3-t2-jedro
besedilo: »Torej $\ker L_{-2} = \mathcal{L}\{(1, 1, 1)\}$. Preizkus: vsota vsake vrstice matrike $A_{-2}$ je $1 + 1 - 2 = 0$.« -/
theorem naloga3_t2_jedro : LinearMap.ker (At (-2)).mulVecLin = Submodule.span ℝ {![1, 1, 1]} ∧
    (∀ i, ∑ j, At (-2) i j = 0) ∧ (1 + 1 - 2 : ℝ) = 0 := by
  refine ⟨t2.1, fun i => ?_, by norm_num⟩
  rw [Fin.sum_univ_three]; fin_cases i <;> norm_num [At]

/-- Naloga 3, slika pri t = −2.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#naloga-3-t2-slika
besedilo: »Slika: prvotna stolpca $(1, 1, -2)$ in $(1, -2, 1)$. Vsota komponent vsakega stolpca je $0$, zato je $\operatorname{im} L_{-2}$ ravnina $y_1 + y_2 + y_3 = 0$. Dimenziji: $1 + 2 = 3$.« -/
theorem naloga3_t2_slika : (At (-2)).col 0 = ![1, 1, -2] ∧ (At (-2)).col 1 = ![1, -2, 1] ∧
    (∀ j, ∑ i, At (-2) i j = 0) ∧ (∀ y, y ∈ LinearMap.range (At (-2)).mulVecLin ↔ y 0 + y 1 + y 2 = 0) ∧
    LinearMap.range (At (-2)).mulVecLin = Submodule.span ℝ {![1, 1, -2], ![1, -2, 1]} ∧
    Module.finrank ℝ (LinearMap.ker (At (-2)).mulVecLin) = 1 ∧ Module.finrank ℝ (LinearMap.range (At (-2)).mulVecLin) = 2 ∧
    1 + 2 = 3 := by
  refine ⟨?_, ?_, fun j => ?_, t2.2, ?_, by rw [t2.1]; exact premica.2, naloga3_t2_eliminacija.2.2.2.2, rfl⟩
  · ext i; fin_cases i <;> simp [At, Matrix.col]
  · ext i; fin_cases i <;> simp [At, Matrix.col]
  · rw [Fin.sum_univ_three]; fin_cases j <;> norm_num [At]
  · ext y
    rw [t2.2, Submodule.mem_span_pair]
    constructor
    · intro h; refine ⟨(2 * y 0 + y 1) / 3, (y 0 - y 1) / 3, ?_⟩
      ext i; fin_cases i <;> simp <;> linarith
    · rintro ⟨a, b, rfl⟩; simp; ring

/-- Naloga 3, odgovor.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#naloga-3-odgovor
besedilo: »Odgovor: $L_t$ je obrnljiva za $t \notin \{1, -2\}$. Pri $t = 1$ je jedro ravnina $x_1 + x_2 + x_3 = 0$ in slika premica $\mathcal{L}\{(1, 1, 1)\}$; pri $t = -2$ je obratno, jedro je premica $\mathcal{L}\{(1, 1, 1)\}$ in slika ravnina $y_1 + y_2 + y_3 = 0$.« -/
theorem naloga3_odgovor : (∀ t, Function.Bijective (At t).mulVecLin ↔ t ∉ ({1, -2} : Set ℝ)) ∧
    (∀ x, x ∈ LinearMap.ker (At 1).mulVecLin ↔ x 0 + x 1 + x 2 = 0) ∧
    LinearMap.range (At 1).mulVecLin = Submodule.span ℝ {![1, 1, 1]} ∧
    LinearMap.ker (At (-2)).mulVecLin = Submodule.span ℝ {![1, 1, 1]} ∧
    ∀ y, y ∈ LinearMap.range (At (-2)).mulVecLin ↔ y 0 + y 1 + y 2 = 0 := by
  refine ⟨fun t => ?_, t1.1, t1.2, t2.1, t2.2⟩
  rw [(kvadratna _).1, det_At]; simp

/-! ## Bolj natančno -/

/-- Napenjanje: slike jedrnih vektorjev odpadejo.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#dokaz-napenjanje
besedilo: »*Napenjanje.* Za $u = \sum \alpha_i w_i + \sum \beta_j u_j$ je $L(u) = \sum \beta_j L(u_j)$, ker je $L(w_i) = \mathbf{0}$.« -/
theorem dokaz_napenjanje {U V : Type*} [AddCommGroup U] [Module ℝ U] [AddCommGroup V] [Module ℝ V] {k m : ℕ} (L : U →ₗ[ℝ] V)
    (w : Fin k → U) (u : Fin m → U) (hw : ∀ i, L (w i) = 0) (a : Fin k → ℝ) (b : Fin m → ℝ) :
    L (∑ i, a i • w i + ∑ j, b j • u j) = ∑ j, b j • L (u j) := by
  simp [map_sum, hw]

example := dokaz_napenjanje (0 : ℝ →ₗ[ℝ] ℝ) (fun _ : Fin 1 => 1) (fun _ : Fin 1 => 1) (fun _ => rfl) 0 0

/-- Neodvisnost slik dopolnilnih vektorjev (w napenja jedro, w in u skupaj sta neodvisna).
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#dokaz-neodvisnost
besedilo: »*Neodvisnost.* Iz $\sum \beta_j L(u_j) = \mathbf{0}$ sledi $L\big(\sum \beta_j u_j\big) = \mathbf{0}$, torej $\sum \beta_j u_j \in \ker L$ in je enak $\sum \gamma_i w_i$. Ker so vsi $w_i$ in $u_j$ skupaj baza, so vsi $\beta_j = 0$.« -/
theorem dokaz_neodvisnost {U V : Type*} [AddCommGroup U] [Module ℝ U] [AddCommGroup V] [Module ℝ V] {k m : ℕ} (L : U →ₗ[ℝ] V)
    (w : Fin k → U) (u : Fin m → U) (hw : Submodule.span ℝ (Set.range w) = LinearMap.ker L)
    (hu : LinearIndependent ℝ (Sum.elim w u)) (b : Fin m → ℝ) (h : ∑ j, b j • L (u j) = 0) :
    L (∑ j, b j • u j) = 0 ∧ (∃ c : Fin k → ℝ, ∑ j, b j • u j = ∑ i, c i • w i) ∧ ∀ j, b j = 0 := by
  have h1 : L (∑ j, b j • u j) = 0 := by rw [map_sum]; simpa using h
  have h2 : ∑ j, b j • u j ∈ Submodule.span ℝ (Set.range w) := by rw [hw]; exact h1
  obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp h2
  refine ⟨h1, ⟨c, hc.symm⟩, fun j => ?_⟩
  have h3 := Fintype.linearIndependent_iff.mp hu (Sum.elim (fun i => -c i) b) (by
    rw [Fintype.sum_sum_type]
    simp only [Sum.elim_inl, Sum.elim_inr, neg_smul, Finset.sum_neg_distrib, hc]
    exact neg_add_cancel _) (Sum.inr j)
  simpa using h3

example := dokaz_neodvisnost (LinearMap.proj 0 : (Fin 2 → ℝ) →ₗ[ℝ] ℝ) (![![0, 1]]) (![![1, 0]]) (by
  ext x
  rw [Matrix.range_cons, Matrix.range_empty, Set.union_empty, Submodule.mem_span_singleton, LinearMap.mem_ker]
  constructor
  · rintro ⟨t, rfl⟩; simp
  · intro h; exact ⟨x 1, by ext i; fin_cases i <;> simp_all⟩) (by
  rw [Fintype.linearIndependent_iff]
  intro g hg
  rw [Fintype.sum_sum_type] at hg
  have h0 := congrFun hg 0
  have h1 := congrFun hg 1
  simp at h0 h1
  rintro (i | i) <;> fin_cases i <;> assumption) 0 (by simp)

/-- Dopolnitev baze jedra da bazo slike.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#baza-slike
besedilo: »Izberemo bazo $w_1, \ldots, w_k$ jedra in jo dopolnimo do baze $w_1, \ldots, w_k, u_{k+1}, \ldots, u_n$ prostora $U$. Trdimo, da je $L(u_{k+1}), \ldots, L(u_n)$ baza slike.« -/
theorem baza_slike {U V : Type*} [AddCommGroup U] [Module ℝ U] [AddCommGroup V] [Module ℝ V] (L : U →ₗ[ℝ] V) {k r : ℕ}
    (b : Module.Basis (Fin k ⊕ Fin r) ℝ U) (h : Submodule.span ℝ (Set.range fun i => b (Sum.inl i)) = LinearMap.ker L) :
    LinearIndependent ℝ (fun j : Fin r => L (b (Sum.inr j))) ∧ Submodule.span ℝ (Set.range fun j : Fin r => L (b (Sum.inr j))) = LinearMap.range L := by
  constructor
  · have hi := (linearIndependent_sum.1 b.linearIndependent)
    refine hi.2.1.map ?_
    rw [← h]; exact hi.2.2.symm
  · rw [LinearMap.range_eq_map, ← b.span_eq, Submodule.map_span, ← Set.range_comp]
    refine le_antisymm (Submodule.span_mono ?_) (Submodule.span_le.2 ?_)
    · rintro _ ⟨j, rfl⟩; exact ⟨Sum.inr j, rfl⟩
    · rintro _ ⟨i | j, rfl⟩
      · have : b (Sum.inl i) ∈ LinearMap.ker L := h ▸ Submodule.subset_span ⟨i, rfl⟩
        simp only [Function.comp, LinearMap.mem_ker.1 this]; exact Submodule.zero_mem _
      · exact Submodule.subset_span ⟨j, rfl⟩

/-- Pomožno: standardna baza ℝ², razdeljena na jedrni in dopolnilni vektor prve projekcije.
pomozno -/
theorem prica_slike : Submodule.span ℝ (Set.range fun i : Fin 1 => ((Pi.basisFun ℝ (Fin 2)).reindex
      ((Equiv.swap 0 1).trans (finSumFinEquiv (m := 1) (n := 1)).symm)) (Sum.inl i)) = LinearMap.ker (LinearMap.proj 0 : (Fin 2 → ℝ) →ₗ[ℝ] ℝ) := by
  ext x
  rw [Set.range_unique, Submodule.mem_span_singleton, LinearMap.mem_ker, LinearMap.proj_apply]
  constructor
  · rintro ⟨a, rfl⟩; simp [finSumFinEquiv]
  · intro h; refine ⟨x 1, ?_⟩
    ext i; fin_cases i <;> simp [finSumFinEquiv, h]

example := baza_slike (LinearMap.proj 0 : (Fin 2 → ℝ) →ₗ[ℝ] ℝ) _ prica_slike

/-- Posledica za U → U.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#posledica
besedilo: »Torej $\dim \operatorname{im} L = n - k$. Posledica za $L\colon U \to U$: $L$ je injektivna $\iff$ surjektivna $\iff$ obrnljiva. Pri kvadratni matriki je to isto kot $\det A \neq 0$.« -/
theorem posledica {U V : Type*} [AddCommGroup U] [Module ℝ U] [Module.Finite ℝ U] [AddCommGroup V] [Module ℝ V]
    (K : U →ₗ[ℝ] V) (L : U →ₗ[ℝ] U) {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) :
    Module.finrank ℝ (LinearMap.range K) = Module.finrank ℝ U - Module.finrank ℝ (LinearMap.ker K) ∧
    (Function.Injective L ↔ Function.Surjective L) ∧ (Function.Surjective L ↔ Function.Bijective L) ∧
    (Function.Bijective A.mulVecLin ↔ A.det ≠ 0) := by
  have h := formula K
  have h2 := LinearMap.injective_iff_surjective (f := L)
  exact ⟨by omega, h2, ⟨fun hs => ⟨h2.mpr hs, hs⟩, fun hb => hb.2⟩, (kvadratna A).1⟩

/-- Kompozitum.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#kompozitum
besedilo: »Če imata $L$ in $K$ matriki $A$ in $M$ v ustreznih bazah, ima $K \circ L$ matriko $MA$.« -/
theorem kompozitum {U V W : Type*} [AddCommGroup U] [Module ℝ U] [AddCommGroup V] [Module ℝ V] [AddCommGroup W] [Module ℝ W]
    {l m n : ℕ} (B : Module.Basis (Fin n) ℝ U) (C : Module.Basis (Fin m) ℝ V) (D : Module.Basis (Fin l) ℝ W)
    (L : U →ₗ[ℝ] V) (K : V →ₗ[ℝ] W) :
    LinearMap.toMatrix B D (K ∘ₗ L) = LinearMap.toMatrix C D K * LinearMap.toMatrix B C L := LinearMap.toMatrix_comp B C D K L

/-- Izpeljava A' = P⁻¹AP; podobni matriki imata enako determinanto in rang.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#izpeljava
besedilo: »**Izpeljava $A' = P^{-1}AP$.** Iz $[u]_B = P[u]_{B'}$ in $[L(u)]_B = A[u]_B$ dobimo $[L(u)]_{B'} = P^{-1}[L(u)]_B = P^{-1}AP\,[u]_{B'}$. Matriki $A$ in $A'$ sta **podobni**. Podobne matrike imajo enako determinanto in rang, saj opisujejo isto preslikavo.« -/
theorem izpeljava {U : Type*} [AddCommGroup U] [Module ℝ U] {n : ℕ} (B B' : Module.Basis (Fin n) ℝ U) (L : U →ₗ[ℝ] U) (u : U) :
    (B.repr u : Fin n → ℝ) = B.toMatrix B' *ᵥ B'.repr u ∧ (B.repr (L u) : Fin n → ℝ) = LinearMap.toMatrix B B L *ᵥ B.repr u ∧
    (B'.repr (L u) : Fin n → ℝ) = (B.toMatrix B')⁻¹ *ᵥ B.repr (L u) ∧
    (B'.repr (L u) : Fin n → ℝ) = ((B.toMatrix B')⁻¹ * LinearMap.toMatrix B B L * B.toMatrix B') *ᵥ B'.repr u ∧
    LinearMap.toMatrix B' B' L = (B.toMatrix B')⁻¹ * LinearMap.toMatrix B B L * B.toMatrix B' ∧
    (LinearMap.toMatrix B' B' L).det = (LinearMap.toMatrix B B L).det ∧
    (LinearMap.toMatrix B' B' L).rank = (LinearMap.toMatrix B B L).rank := by
  have hu : IsUnit (B.toMatrix B').det := (Matrix.isUnit_iff_isUnit_det _).mp
    (IsUnit.of_mul_eq_one _ (B.toMatrix_mul_toMatrix_flip B'))
  have hu2 : IsUnit ((B.toMatrix B')⁻¹).det := by rw [Matrix.det_nonsing_inv]; exact hu.ringInverse
  refine ⟨(prehod B B').2.1 u, matrika_koordinate B B L u, (prehod B B').2.2 (L u), ?_, nova_matrika B B' L, ?_, ?_⟩
  · rw [← nova_matrika]; exact matrika_koordinate B' B' L u
  · rw [LinearMap.det_toMatrix, LinearMap.det_toMatrix]
  · rw [nova_matrika B B' L, Matrix.rank_mul_eq_left_of_isUnit_det _ _ hu, Matrix.rank_mul_eq_right_of_isUnit_det _ _ hu2]

/-! ## Preveri se -/

/-- Kviz: jedro.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#kviz-jedro
besedilo: »Jedro je podprostor domene; $L$ je injektivna natanko tedaj, ko je jedro $\{\mathbf{0}\}$.« -/
theorem kviz_jedro {U V : Type*} [AddCommGroup U] [Module ℝ U] [AddCommGroup V] [Module ℝ V] (L : U →ₗ[ℝ] V) :
    (∃ S : Submodule ℝ U, (S : Set U) = {u | L u = 0}) ∧ (Function.Injective L ↔ {u | L u = 0} = {0}) := by
  refine ⟨(jedro_in_slika L).1.imp fun _ h => h.1, ?_⟩
  rw [(injektivnost L).1, ← SetLike.coe_set_eq]
  have h : (LinearMap.ker L : Set U) = {u | L u = 0} := by ext x; simp
  rw [h]; rfl

/-- Kviz: linearne preslikave ℝ → ℝ.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#kviz-kx
besedilo: »Linearne preslikave $\mathbb{R} \to \mathbb{R}$ so le $x \mapsto kx$. Na primer $f(1 + 1) = 5$, $f(1) + f(1) = 6$.« -/
theorem kviz_kx : (∀ f : ℝ → ℝ, JeLinearna f ↔ ∃ k, ∀ x, f x = k * x) ∧ (2 * (1 + 1) + 1 : ℝ) = 5 ∧
    ((2 * 1 + 1) + (2 * 1 + 1) : ℝ) = 6 := ⟨afina.2.2.2.2.2.1, by norm_num, by norm_num⟩

/-- Kviz: surjektivna ℝ⁴ → ℝ³.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#kviz-surjektivna
besedilo: »Surjektivna pomeni $\operatorname{im} L = \mathbb{R}^3$, torej $\dim \ker L = 4 - 3 = 1$.« -/
theorem kviz_surjektivna (L : (Fin 4 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ)) (h : Function.Surjective L) :
    LinearMap.range L = ⊤ ∧ Module.finrank ℝ (LinearMap.ker L) = 4 - 3 ∧ 4 - 3 = 1 := by
  have h1 := formula L
  have h2 := LinearMap.range_eq_top.mpr h
  rw [h2, finrank_top, Module.finrank_fin_fun, Module.finrank_fin_fun] at h1
  exact ⟨h2, by omega, rfl⟩

example := kviz_surjektivna (LinearMap.funLeft ℝ ℝ Fin.castSucc)
  (LinearMap.funLeft_surjective_of_injective ℝ ℝ _ (Fin.castSucc_injective 3))

/-- Kviz: predpis (x + y, 2y). -/
def lk (v : Fin 2 → ℝ) : Fin 2 → ℝ := ![v 0 + v 1, 2 * v 1]

/-- Kviz: stolpca matrike.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#kviz-stolpca
besedilo: »$L(e_1) = (1, 0)$ je prvi stolpec, $L(e_2) = (1, 2)$ drugi stolpec.« -/
theorem kviz_stolpca : lk ![1, 0] = ![1, 0] ∧ lk ![0, 1] = ![1, 2] ∧ ∀ v, lk v = !![1, 1; 0, 2] *ᵥ v := by
  refine ⟨?_, ?_, fun v => ?_⟩
  · ext i; fin_cases i <;> simp [lk]
  · ext i; fin_cases i <;> simp [lk]
  · ext i; fin_cases i <;> simp [lk, Matrix.mulVec, dotProduct, Fin.sum_univ_two]

/-- Kviz: zamenjan vrstni red koordinat.
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#kviz-vrstni-red
besedilo: »$2b_1 + 4b_2 = (6, -2)$.« -/
theorem kviz_vrstni_red : (2 : ℝ) • ![1, 1] + (4 : ℝ) • ![1, -1] = ![6, (-2 : ℝ)] := by
  ext i; fin_cases i <;> norm_num

/-- Kviz: produkt P · (6, 2) namesto P⁻¹ · (6, 2).
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#kviz-napacna-smer
besedilo: »To je $P \cdot (6, 2)$. Matrika $P$ pretvarja iz novih koordinat v stare; za nove potrebuješ $P^{-1}$.« -/
theorem kviz_napacna_smer : !![1, 1; 1, (-1 : ℝ)] *ᵥ ![6, 2] = ![8, 4] ∧ !![1, 1; 1, (-1 : ℝ)]⁻¹ *ᵥ ![6, 2] = ![4, 2] := by
  have hi : (!![1, 1; 1, -1] : Matrix (Fin 2) (Fin 2) ℝ)⁻¹ = !![1 / 2, 1 / 2; 1 / 2, -1 / 2] := Matrix.inv_eq_right_inv (by
    ext i j; fin_cases i <;> fin_cases j <;> norm_num [Matrix.mul_apply, Fin.sum_univ_two])
  rw [hi]
  constructor <;> ext i <;> fin_cases i <;> norm_num

/-- Kviz: koordinate vektorja (6, 2).
trditev: UNI-ULFMF-ALGEBRA1/linearne-preslikave#kviz-koordinate
besedilo: »Rešimo $a(1, 1) + b(1, -1) = (6, 2)$: $a + b = 6$, $a - b = 2$, torej $a = 4$, $b = 2$. Preizkus: $4b_1 + 2b_2 = (6, 2)$.« -/
theorem kviz_koordinate (a b : ℝ) : (a • ![1, 1] + b • ![1, -1] = ![6, (2 : ℝ)] ↔ (a + b = 6 ∧ a - b = 2)) ∧
    ((a + b = 6 ∧ a - b = 2) ↔ (a = 4 ∧ b = 2)) ∧ (4 : ℝ) • ![1, 1] + (2 : ℝ) • ![1, -1] = ![6, (2 : ℝ)] := by
  refine ⟨⟨fun h => ?_, fun ⟨h, k⟩ => ?_⟩, ⟨fun ⟨h, k⟩ => ⟨by linarith, by linarith⟩, ?_⟩, ?_⟩
  · have h0 := congrFun h 0; have h1 := congrFun h 1
    simp at h0 h1; exact ⟨h0, by linarith⟩
  · ext i; fin_cases i <;> simp <;> linarith
  · rintro ⟨rfl, rfl⟩; norm_num
  · ext i; fin_cases i <;> norm_num

end Evklid.Lekcije.UNI_ULFMF_ALGEBRA1.LinearnePreslikave
