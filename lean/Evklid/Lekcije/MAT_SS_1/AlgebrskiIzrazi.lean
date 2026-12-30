/-
vir: content/lessons/MAT-SS-1/algebrski-izrazi.md
sha256: d84443ecc2d6c5d2b467989cdfb78da055cad1a9a1d2c75a603a051ae2460ed1
Model: spremenljivke so realna števila (obrazci v Povzetku tudi elementi poljubnega komutativnega kolobarja, pri
»izraza namesto a in b« mnogočleniki ℝ[X]). Pravokotnik in kvader sta množici točk (`pravokotnik`, `kvader`, zmnožki
intervalov), ploščina in prostornina njuna mera; površina kvadra je dvakratna vsota ploščin treh različnih ploskev.
Enočlenik v Razlagi 2 je monom z dvema spremenljivkama (`enoc`), spremenljivi del je množica njegovih eksponentov
(`support`). Enote (cm, cm², cm³) so izpuščene.
Ni v Leanu: definicije in poimenovanja (algebrski izraz, spremenljivka, neznanka, enočlenik, koeficient,
spremenljivi del, podobni enočleniki, dvočlenik, tričlenik, mnogočlenik) ter razlika med izrazom in enačbo
(Razlaga 1, Ustno vprašanje 3) kot opis pojmov; »nepodobnih enočlenikov ne moremo združiti« na splošno (dokazano je, da
3x + 2x² ni enak nobenemu enočleniku c·xᵏ);
štetje členov pred združevanjem (m·n členov, »pri dveh dvočlenikih štirje«) kot trditev o zapisu, ne o
vrednosti; risbe in simulacija kot sliki (razrez kvadrata s stranico a + b in skorja kocke sta dokazana kot množici
točk, razrez kocke sladkorja le s številom kock); besedila nalog in vprašanja; »skoraj polovico kocke« (Primer 3) je
dokazano kot 488 < 1000/2 in 488 > 1000·2/5; nasveti in postopki (negativno število vstavi v oklepaju, člene uredi po
padajočih potencah, ne izberi ničle pri preizkusu) kot navodila (dokazano je, da napačni x² + 6 namesto
(x + 2)(x + 3) pri x = 0 da isto vrednost, pri x = 1 pa ne); točkovanje maturitetnih nalog; besedila
ponujenih odgovorov v Preveri se (dokazano je, da so napačne vrednosti oz. izrazi res različni od pravilnih).
Pogoj x > 2 v Nalogi 2 je potreben le za geometrijo; algebrske enakosti veljajo za vsak realni x.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_1.AlgebrskiIzrazi

open Polynomial MeasureTheory

/-! ## Modela: pravokotnik in kvader kot množici točk -/

/-- Pravokotnik v ravnini: točke (x, y) z x₁ < x ≤ x₂ in y₁ < y ≤ y₂. -/
def pravokotnik (x₁ x₂ y₁ y₂ : ℝ) : Set (ℝ × ℝ) := Set.Ioc x₁ x₂ ×ˢ Set.Ioc y₁ y₂

/-- Kvader v prostoru: točke (x, y, z) z a₁ < x ≤ a₂, b₁ < y ≤ b₂ in c₁ < z ≤ c₂. -/
def kvader (a₁ a₂ b₁ b₂ c₁ c₂ : ℝ) : Set (ℝ × ℝ × ℝ) :=
  Set.Ioc a₁ a₂ ×ˢ Set.Ioc b₁ b₂ ×ˢ Set.Ioc c₁ c₂

/-- Ploščina pravokotnika (mera množice točk) je zmnožek dolžin stranic.
pomozno -/
theorem ploscina {x₁ x₂ y₁ y₂ : ℝ} (hx : x₁ ≤ x₂) (hy : y₁ ≤ y₂) :
    volume.real (pravokotnik x₁ x₂ y₁ y₂) = (x₂ - x₁) * (y₂ - y₁) := by
  rw [pravokotnik, Measure.volume_eq_prod, measureReal_prod_prod, Real.volume_real_Ioc_of_le hx,
    Real.volume_real_Ioc_of_le hy]

/-- Prostornina kvadra (mera množice točk) je zmnožek dolžin robov.
pomozno -/
theorem prostornina {a₁ a₂ b₁ b₂ c₁ c₂ : ℝ} (ha : a₁ ≤ a₂) (hb : b₁ ≤ b₂) (hc : c₁ ≤ c₂) :
    volume.real (kvader a₁ a₂ b₁ b₂ c₁ c₂) = (a₂ - a₁) * ((b₂ - b₁) * (c₂ - c₁)) := by
  rw [kvader, Measure.volume_eq_prod, measureReal_prod_prod, Measure.volume_eq_prod, measureReal_prod_prod,
    Real.volume_real_Ioc_of_le ha, Real.volume_real_Ioc_of_le hb, Real.volume_real_Ioc_of_le hc]

/-- Razrez kvadrata s stranico a + b z enim navpičnim in enim vodoravnim rezom: štirje deli ga pokrijejo in se ne
prekrivajo.
pomozno -/
theorem razrez (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    pravokotnik 0 (a + b) 0 (a + b) = pravokotnik 0 a 0 a ∪ pravokotnik a (a + b) 0 a ∪
      pravokotnik 0 a a (a + b) ∪ pravokotnik a (a + b) a (a + b) ∧
    [pravokotnik 0 a 0 a, pravokotnik a (a + b) 0 a, pravokotnik 0 a a (a + b),
      pravokotnik a (a + b) a (a + b)].Pairwise Disjoint := by
  constructor
  · ext ⟨x, y⟩
    simp only [pravokotnik, Set.mem_union, Set.mem_prod, Set.mem_Ioc]
    constructor
    · rintro ⟨⟨h1, h2⟩, h3, h4⟩
      rcases le_or_gt x a with hx | hx <;> rcases le_or_gt y a with hy | hy <;> simp [*]
    · rintro (((⟨⟨h1, h2⟩, h3, h4⟩ | ⟨⟨h1, h2⟩, h3, h4⟩) | ⟨⟨h1, h2⟩, h3, h4⟩) | ⟨⟨h1, h2⟩, h3, h4⟩) <;>
        refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith
  · simp only [List.pairwise_cons, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq,
      Set.disjoint_left, pravokotnik, Set.mem_prod, Set.mem_Ioc, Prod.forall]
    refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩, ?_, by simp, by simp⟩ <;> rintro x y ⟨⟨h1, h2⟩, h3, h4⟩ ⟨⟨h5, h6⟩, h7, h8⟩ <;>
      linarith

/-! ## Zakaj se tega učimo -/

/-- Zakaj se tega učimo: dno kvadratnega pekača s stranico 20 cm ima ploščino 20·20 = 400 cm².
trditev: MAT-SS-1/algebrski-izrazi#pekac-dno
besedilo: »Recimo, da meri $20\,\text{cm}$. Za dno potrebuješ $20 \cdot 20 = 400\,\text{cm}^2$ peki papirja.« -/
theorem pekac_dno : volume.real (pravokotnik 0 20 0 20) = 20 * 20 ∧ (20 * 20 : ℝ) = 400 := by
  rw [ploscina (by norm_num) (by norm_num)]; norm_num

/-- Zakaj se tega učimo: pekač 20 cm ima dno 20·20 = 400 cm², večji (25 cm) 25·25 = 625 cm²,
napačna ocena 400 + 5² = 425 cm² zgreši za 200 cm², kar sta trakova 20 cm × 5 cm.
trditev: MAT-SS-1/algebrski-izrazi#pekac
besedilo: »Izmeri ali izračunaj: $25 \cdot 25 = 625\,\text{cm}^2$. Manjka kar $200\,\text{cm}^2$.« -/
theorem pekac : (20 : ℝ) * 20 = 400 ∧ (400 : ℝ) + 5 ^ 2 = 425 ∧ (25 : ℝ) * 25 = 625 ∧
    (625 : ℝ) - 425 = 200 ∧ (2 * (20 * 5) : ℝ) = 200 ∧ (25 : ℝ) ^ 2 = 20 ^ 2 + 2 * (20 * 5) + 5 ^ 2 := by
  norm_num

/-! ## Razlaga 1: vrednost izraza -/

/-- Razlaga 1: vrednost 3x² − 5x + 2 pri x = 2 je 3·4 − 10 + 2 = 4.
trditev: MAT-SS-1/algebrski-izrazi#vrednost-x2
besedilo: »Pri $x = 2$ je njegova vrednost $3 \cdot 4 - 10 + 2 = 4$.« -/
theorem vrednost_x2 : (3 : ℝ) * 2 ^ 2 - 5 * 2 + 2 = 4 := by
  calc (3 : ℝ) * 2 ^ 2 - 5 * 2 + 2 = 3 * 4 - 10 + 2 := by norm_num
    _ = 4 := by norm_num

/-- Razlaga 1: vrednost 3x² − 5x + 2 pri x = −1 je 3·(−1)² − 5·(−1) + 2 = 3 + 5 + 2 = 10.
trditev: MAT-SS-1/algebrski-izrazi#vrednost-xm1
besedilo: »Pri $x = -1$ je $3 \cdot (-1)^2 - 5 \cdot (-1) + 2 = 3 + 5 + 2 = 10$.« -/
theorem vrednost_xm1 : (3 : ℝ) * (-1) ^ 2 - 5 * (-1) + 2 = 10 := by
  calc (3 : ℝ) * (-1) ^ 2 - 5 * (-1) + 2 = 3 + 5 + 2 := by norm_num
    _ = 10 := by norm_num

/-! ## Razlaga 2: enočleniki -/

/-- Enočlenik c·aᵐ·bⁿ kot mnogočlenik spremenljivk a = X₀ in b = X₁ s celimi koeficienti. -/
noncomputable def enoc (c : ℤ) (m n : ℕ) : MvPolynomial (Fin 2) ℤ :=
  MvPolynomial.C c * MvPolynomial.X 0 ^ m * MvPolynomial.X 1 ^ n

/-- Enočlenik `enoc c m n` je monom z eksponentoma m in n.
pomozno -/
theorem enoc_monomial (c : ℤ) (m n : ℕ) :
    enoc c m n = MvPolynomial.monomial (Finsupp.single 0 m + Finsupp.single 1 n) c := by
  rw [enoc, MvPolynomial.X_pow_eq_monomial, MvPolynomial.X_pow_eq_monomial, MvPolynomial.C_mul_monomial,
    MvPolynomial.monomial_mul_monomial, mul_one, mul_one]

/-- Razlaga 2: enočlenik −4a²b³ ima koeficient −4 in stopnjo 2 + 3 = 5; 5ab in −2ab imata enak spremenljivi del
(enake eksponente), 5ab in 5a²b pa ne.
trditev: MAT-SS-1/algebrski-izrazi#enoclenik-stopnja
besedilo: »Število $-4$ je **koeficient**, **stopnja** enočlenika pa je vsota eksponentov: $2 + 3 = 5$. Enočlenika sta **podobna**, če imata enak **spremenljivi del** (vse, kar ostane, ko odmisliš koeficient): $5ab$ in $-2ab$ sta podobna, $5ab$ in $5a^2b$ pa nista.« -/
theorem enoclenik_stopnja :
    (enoc (-4) 2 3).coeff (Finsupp.single 0 2 + Finsupp.single 1 3) = -4 ∧
    (enoc (-4) 2 3).totalDegree = 2 + 3 ∧ 2 + 3 = 5 ∧
    (enoc 5 1 1).support = (enoc (-2) 1 1).support ∧ (enoc 5 1 1).support ≠ (enoc 5 2 1).support := by
  simp only [enoc_monomial]
  refine ⟨by simp, ?_, trivial, ?_, ?_⟩
  · rw [MvPolynomial.totalDegree_monomial _ (by norm_num), Finsupp.sum_add_index' (by simp) (by simp)]
    simp
  · rw [MvPolynomial.support_monomial, MvPolynomial.support_monomial]; simp
  · rw [MvPolynomial.support_monomial, MvPolynomial.support_monomial]
    simp only [show (5 : ℤ) ≠ 0 by norm_num, ite_false, ne_eq, Finset.singleton_inj]
    intro h
    have := DFunLike.congr_fun h 0
    simp at this

/-- Razlaga 2: podobne enočlenike seštejemo s seštevanjem koeficientov: 5ab − 2ab = 3ab.
trditev: MAT-SS-1/algebrski-izrazi#podobna
besedilo: »Podobne enočlenike seštejemo tako, da seštejemo koeficiente, spremenljivi del pa ostane: $5ab - 2ab = 3ab$.« -/
theorem podobna (a b : ℝ) : 5 * a * b - 2 * a * b = 3 * a * b := by ring

/-- Razlaga 2 in Povzetek: aᵐ · aⁿ = aᵐ⁺ⁿ (m, n naravna).
trditev: MAT-SS-1/algebrski-izrazi#potenci
besedilo: »po pravilu $a^m \cdot a^n = a^{m+n}$« -/
theorem potenci (a : ℝ) (m n : ℕ) : a ^ m * a ^ n = a ^ (m + n) := (pow_add a m n).symm

/-- Razlaga 2: (−3a²b)(4ab³) = −12a³b⁴.
trditev: MAT-SS-1/algebrski-izrazi#enoclenika
besedilo: »$(-3a^2b) \cdot (4ab^3) = -12a^3b^4$« -/
theorem enoclenika (a b : ℝ) : (-3 * a ^ 2 * b) * (4 * a * b ^ 3) = -12 * a ^ 3 * b ^ 4 := by ring

/-! ## Razlaga 3: mnogočleniki -/

/-- Razlaga 3: mnogočlenik 2x³ − 5x + 7 ima stopnjo 3.
trditev: MAT-SS-1/algebrski-izrazi#stopnja
besedilo: »pri $2x^3 - 5x + 7$ torej $3$« -/
theorem stopnja : (2 * X ^ 3 - 5 * X + 7 : ℝ[X]).natDegree = 3 := by
  compute_degree!

/-- Razlaga 3: (3x² − 2x + 1) − (x² + 4x − 5) = 3x² − 2x + 1 − x² − 4x + 5 = 2x² − 6x + 6.
trditev: MAT-SS-1/algebrski-izrazi#razlika-mnogoclenikov
besedilo: »$$(3x^2 - 2x + 1) - (x^2 + 4x - 5) = 3x^2 - 2x + 1 - x^2 - 4x + 5 = 2x^2 - 6x + 6$$« -/
theorem razlika_mnogoclenikov (x : ℝ) :
    (3 * x ^ 2 - 2 * x + 1) - (x ^ 2 + 4 * x - 5) = 2 * x ^ 2 - 6 * x + 6 := by
  calc (3 * x ^ 2 - 2 * x + 1) - (x ^ 2 + 4 * x - 5) = 3 * x ^ 2 - 2 * x + 1 - x ^ 2 - 4 * x + 5 := by ring
    _ = 2 * x ^ 2 - 6 * x + 6 := by ring

/-- Razlaga 3, Primer 1 (formula) in Povzetek: minus pred oklepajem spremeni predznak vsakemu členu:
−(p + q − r) = −p − q + r.
trditev: MAT-SS-1/algebrski-izrazi#minus-oklepaj
besedilo: »$-(p + q - r) = -p - q + r$« -/
theorem minus_oklepaj (p q r : ℝ) : -(p + q - r) = -p - q + r := by ring

/-- Primer 1 (formula): podobne člene združimo, mxᵏ + nxᵏ = (m + n)xᵏ.
trditev: MAT-SS-1/algebrski-izrazi#zdruzi
besedilo: »$m x^k + n x^k = (m + n) x^k$« -/
theorem zdruzi (m n x : ℝ) (k : ℕ) : m * x ^ k + n * x ^ k = (m + n) * x ^ k := by ring

/-! ## Razlaga 4 in 5: množenje -/

/-- Razlaga 4: razčlenjevalni zakon a(b + c) = ab + ac.
trditev: MAT-SS-1/algebrski-izrazi#distributivnost
besedilo: »razčlenjevalni zakon (distributivnost) $a(b + c) = ab + ac$« -/
theorem distributivnost (a b c : ℝ) : a * (b + c) = a * b + a * c := mul_add a b c

/-- Razlaga 4: −2x(3x² − x + 4) = −6x³ + 2x² − 8x.
trditev: MAT-SS-1/algebrski-izrazi#enoclenik-krat
besedilo: »$$-2x(3x^2 - x + 4) = -6x^3 + 2x^2 - 8x$$« -/
theorem enoclenik_krat (x : ℝ) : -2 * x * (3 * x ^ 2 - x + 4) = -6 * x ^ 3 + 2 * x ^ 2 - 8 * x := by ring

/-- Razlaga 5 in Povzetek: (a + b)(c + d) = ac + ad + bc + bd.
trditev: MAT-SS-1/algebrski-izrazi#vsak-z-vsakim
besedilo: »$$(a + b)(c + d) = ac + ad + bc + bd.$$« -/
theorem vsak_z_vsakim (a b c d : ℝ) : (a + b) * (c + d) = a * c + a * d + b * c + b * d := by ring

/-- Razlaga 5: (2x + 3)(x − 5) = 2x² − 10x + 3x − 15 = 2x² − 7x − 15.
trditev: MAT-SS-1/algebrski-izrazi#razlaga5-primer
besedilo: »$(2x + 3)(x - 5) = 2x^2 - 10x + 3x - 15 = 2x^2 - 7x - 15$« -/
theorem razlaga5_primer (x : ℝ) : (2 * x + 3) * (x - 5) = 2 * x ^ 2 - 7 * x - 15 := by
  calc (2 * x + 3) * (x - 5) = 2 * x ^ 2 - 10 * x + 3 * x - 15 := by ring
    _ = 2 * x ^ 2 - 7 * x - 15 := by ring

/-! ## Razlaga 6: kvadrat dvočlenika -/

/-- Razlaga 6, tabela: (a + b)² in a² + b² za 3 + 2, 5 + 1, 4 + 3, 20 + 5 ter razlike 12, 10, 24, 200,
ki so po vrsti 2·a·b.
trditev: MAT-SS-1/algebrski-izrazi#tabela
besedilo: »| $3 + 2$ | $25$ | $13$ | | $5 + 1$ | $36$ | $26$ | | $4 + 3$ | $49$ | $25$ | | $20 + 5$ | $625$ | $425$ |« -/
theorem tabela :
    ((3 + 2 : ℝ) ^ 2 = 25 ∧ (3 : ℝ) ^ 2 + 2 ^ 2 = 13 ∧ (25 : ℝ) - 13 = 12 ∧ (12 : ℝ) = 2 * 3 * 2) ∧
    ((5 + 1 : ℝ) ^ 2 = 36 ∧ (5 : ℝ) ^ 2 + 1 ^ 2 = 26 ∧ (36 : ℝ) - 26 = 10 ∧ (10 : ℝ) = 2 * 5 * 1) ∧
    ((4 + 3 : ℝ) ^ 2 = 49 ∧ (4 : ℝ) ^ 2 + 3 ^ 2 = 25 ∧ (49 : ℝ) - 25 = 24 ∧ (24 : ℝ) = 2 * 4 * 3) ∧
    ((20 + 5 : ℝ) ^ 2 = 625 ∧ (20 : ℝ) ^ 2 + 5 ^ 2 = 425 ∧ (625 : ℝ) - 425 = 200 ∧
      (200 : ℝ) = 2 * 20 * 5) := by
  norm_num

/-- Razlaga 6: razlike r(a, b) = (a + b)² − (a² + b²) za pare iz tabele so 12, 10, 24 in 200, v vsaki vrstici je razlika
2·a·b.
trditev: MAT-SS-1/algebrski-izrazi#razlike-stolpcev
besedilo: »Razlike med drugim in tretjim stolpcem so po vrsti $12$, $10$, $24$ in $200$. Niso naključne. Pri $3 + 2$ je $12 = 2 \cdot 3 \cdot 2$, pri $5 + 1$ je $10 = 2 \cdot 5 \cdot 1$.« -/
theorem razlike_stolpcev :
    let r : ℝ × ℝ → ℝ := fun p => (p.1 + p.2) ^ 2 - (p.1 ^ 2 + p.2 ^ 2)
    [(3, 2), (5, 1), (4, 3), (20, 5)].map r = [12, 10, 24, 200] ∧
    (∀ p ∈ [((3 : ℝ), (2 : ℝ)), (5, 1), (4, 3), (20, 5)], r p = 2 * p.1 * p.2) ∧
    (12 : ℝ) = 2 * 3 * 2 ∧ (10 : ℝ) = 2 * 5 * 1 := by
  intro r
  refine ⟨by simp only [r, List.map_cons, List.map_nil]; norm_num, fun p _ => by simp only [r]; ring, by norm_num,
    by norm_num⟩
/-- Predpostavka trditve `razlike_stolpcev` (vrstica tabele) se da izpolniti: vrstica 4 + 3. -/
example := razlike_stolpcev.2.1 (4, 3) (by simp)

/-- Razlaga 6, Premisli: po vzorcu (10 + 3)² − (10² + 3²) = 2·10·3 = 60; preverba 169 − 109 = 60.
trditev: MAT-SS-1/algebrski-izrazi#premisli-10-3
besedilo: »Po vzorcu je $2 \cdot 10 \cdot 3 = 60$. Preverba: $169 - 109 = 60$.« -/
theorem premisli_10_3 : (10 + 3 : ℝ) ^ 2 - (10 ^ 2 + 3 ^ 2) = 2 * 10 * 3 ∧ (2 * 10 * 3 : ℝ) = 60 ∧
    (10 + 3 : ℝ) ^ 2 = 169 ∧ (10 ^ 2 + 3 ^ 2 : ℝ) = 109 ∧ (169 : ℝ) - 109 = 60 := by
  norm_num

/-- Razlaga 6: razlika med kvadratom vsote in vsoto kvadratov je vedno 2ab.
trditev: MAT-SS-1/algebrski-izrazi#razlika-vedno
besedilo: »Razlika je torej vedno $2ab$.« -/
theorem razlika_vedno (a b : ℝ) : (a + b) ^ 2 - (a ^ 2 + b ^ 2) = 2 * a * b := by ring

/-- Razlaga 6: (a + b)² = (a + b)(a + b) = a² + ab + ba + b² in ba = ab.
trditev: MAT-SS-1/algebrski-izrazi#kvadrat-razpis
besedilo: »Isto da račun: $(a + b)^2 = (a + b)(a + b) = a^2 + ab + ba + b^2$. Ker je $ba = ab$« -/
theorem kvadrat_razpis (a b : ℝ) : (a + b) ^ 2 = (a + b) * (a + b) ∧
    (a + b) * (a + b) = a ^ 2 + a * b + b * a + b ^ 2 ∧ b * a = a * b := by
  refine ⟨by ring, by ring, by ring⟩

/-- Razlaga 6 (razrez kvadrata): (a + b)² = (a + b)(a + b) = a² + ab + ba + b² = a² + 2ab + b².
trditev: MAT-SS-1/algebrski-izrazi#kvadrat-vsote
besedilo: »$$(a + b)^2 = a^2 + 2ab + b^2$$« -/
theorem kvadrat_vsote (a b : ℝ) : (a + b) ^ 2 = a ^ 2 + 2 * a * b + b ^ 2 := by
  calc (a + b) ^ 2 = (a + b) * (a + b) := sq (a + b)
    _ = a ^ 2 + a * b + b * a + b ^ 2 := by ring
    _ = a ^ 2 + 2 * a * b + b ^ 2 := by ring

/-- Razlaga 6, Pregled, Povzetek: (a − b)² = a² − 2ab + b².
trditev: MAT-SS-1/algebrski-izrazi#kvadrat-razlike
besedilo: »$$(a - b)^2 = a^2 - 2ab + b^2$$« -/
theorem kvadrat_razlike (a b : ℝ) : (a - b) ^ 2 = a ^ 2 - 2 * a * b + b ^ 2 := by ring

/-- Razlaga 6: pri razliki je minus le pri srednjem členu, ker je (−b)² = b².
trditev: MAT-SS-1/algebrski-izrazi#minus-b-kvadrat
besedilo: »Pri razliki je minus le pri srednjem členu, saj je $(-b)^2 = b^2$.« -/
theorem minus_b_kvadrat (b : ℝ) : (-b) ^ 2 = b ^ 2 := neg_sq b

/-- Razlaga 6: (x + 4)² = x² + 8x + 16.
trditev: MAT-SS-1/algebrski-izrazi#x-plus-4
besedilo: »$(x + 4)^2 = x^2 + 8x + 16$« -/
theorem x_plus_4 (x : ℝ) : (x + 4) ^ 2 = x ^ 2 + 8 * x + 16 := by ring

/-- Razlaga 6: (3x − 2)² = (3x)² − 2·3x·2 + 2² = 9x² − 12x + 4.
trditev: MAT-SS-1/algebrski-izrazi#trix-minus-2
besedilo: »$(3x - 2)^2 = (3x)^2 - 2 \cdot 3x \cdot 2 + 2^2 = 9x^2 - 12x + 4$« -/
theorem trix_minus_2 (x : ℝ) : (3 * x - 2) ^ 2 = 9 * x ^ 2 - 12 * x + 4 := by
  calc (3 * x - 2) ^ 2 = (3 * x) ^ 2 - 2 * (3 * x) * 2 + 2 ^ 2 := by ring
    _ = 9 * x ^ 2 - 12 * x + 4 := by ring

/-- Razlaga 6, simulacija: (x + 3)² razpade na x², dva pravokotnika 3x in 9: x² + 3x + 3x + 9 = x² + 6x + 9.
trditev: MAT-SS-1/algebrski-izrazi#simulacija-kvadrat
besedilo: »Opazuj, da kvadrat $(x + 3)^2$ razpade na kvadrat $x^2$, dva enaka pravokotnika $3x$ in kvadratek $9$, kot napove $(x + 3)^2 = x^2 + 6x + 9$.« -/
theorem simulacija_kvadrat (x : ℝ) : (x + 3) ^ 2 = x ^ 2 + 3 * x + 3 * x + 9 ∧
    x ^ 2 + 3 * x + 3 * x + 9 = x ^ 2 + 6 * x + 9 := by
  constructor <;> ring

/-! ## Razlaga 7: zmnožek vsote in razlike -/

/-- Razlaga 7: (a + b)(a − b) = a² − ab + ab − b², srednja člena pa imata vsoto 0.
trditev: MAT-SS-1/algebrski-izrazi#srednja-clena
besedilo: »Pri $(a + b)(a - b) = a^2 - ab + ab - b^2$ se srednja člena uničita« -/
theorem srednja_clena (a b : ℝ) : (a + b) * (a - b) = a ^ 2 - a * b + a * b - b ^ 2 ∧ -(a * b) + a * b = 0 := by
  constructor <;> ring

/-- Razlaga 7: (a + b)(a − b) = a² − ab + ab − b² = a² − b².
trditev: MAT-SS-1/algebrski-izrazi#vsota-krat-razlika
besedilo: »$$(a + b)(a - b) = a^2 - b^2.$$« -/
theorem vsota_krat_razlika (a b : ℝ) : (a + b) * (a - b) = a ^ 2 - b ^ 2 := by
  calc (a + b) * (a - b) = a ^ 2 - a * b + a * b - b ^ 2 := by ring
    _ = a ^ 2 - b ^ 2 := by ring

/-- Razlaga 7: (2x + 5)(2x − 5) = 4x² − 25.
trditev: MAT-SS-1/algebrski-izrazi#razlaga7-primer
besedilo: »Primer: $(2x + 5)(2x - 5) = 4x^2 - 25$.« -/
theorem razlaga7_primer (x : ℝ) : (2 * x + 5) * (2 * x - 5) = 4 * x ^ 2 - 25 := by ring

/-- Razlaga 7, simulacija: pravokotnika 3x in −3x se izničita: (x + 3)(x − 3) = x² + 3x − 3x − 9 = x² − 9.
trditev: MAT-SS-1/algebrski-izrazi#simulacija-razlika
besedilo: »pravokotnika $3x$ in $-3x$ se izničita (rdeči deli imajo negativno ploščino), zato ostane $(x + 3)(x - 3) = x^2 - 9$.« -/
theorem simulacija_razlika (x : ℝ) : (x + 3) * (x - 3) = x ^ 2 + 3 * x - 3 * x - 9 ∧
    x ^ 2 + 3 * x - 3 * x - 9 = x ^ 2 - 9 := by
  constructor <;> ring

/-! ## Razlaga 8: kub dvočlenika -/

/-- Razlaga 8: kocka z robom 3 ima 3³ = 27 kock, ne 2³ + 1³ = 9; razrez 2 + 1 da 2·2·2 = 8, tri plošče
2·2·1 (12), tri palčke 2·1·1 (6) in eno kocko: 8 + 12 + 6 + 1 = 27.
trditev: MAT-SS-1/algebrski-izrazi#kocka-sladkorja
besedilo: »Potrebuješ $3^3 = 27$ kock, ne pa $2^3 + 1^3 = 9$. Rob razdeli na $2 + 1$ in razstavi kocko: dobiš kocko $2 \cdot 2 \cdot 2 = 8$, tri plošče $2 \cdot 2 \cdot 1$ (skupaj $12$), tri palčke $2 \cdot 1 \cdot 1$ (skupaj $6$) in eno samo kocko. Res je $8 + 12 + 6 + 1 = 27$.« -/
theorem kocka_sladkorja : (3 : ℝ) ^ 3 = 27 ∧ (2 : ℝ) ^ 3 + 1 ^ 3 = 9 ∧ (2 * 2 * 2 : ℝ) = 8 ∧
    3 * (2 * 2 * 1 : ℝ) = 12 ∧ 3 * (2 * 1 * 1 : ℝ) = 6 ∧ (8 + 12 + 6 + 1 : ℝ) = 27 := by
  norm_num

/-- Razlaga 8: (a + b)³ = (a + b)²(a + b) = (a² + 2ab + b²)(a + b) = a³ + a²b + 2a²b + 2ab² + ab² + b³.
trditev: MAT-SS-1/algebrski-izrazi#kub-razpis
besedilo: »Kub izpeljemo iz kvadrata: $(a + b)^3 = (a + b)^2(a + b) = (a^2 + 2ab + b^2)(a + b)$. Pomnožimo vsak člen z vsakim: $a^3 + a^2b + 2a^2b + 2ab^2 + ab^2 + b^3$.« -/
theorem kub_razpis (a b : ℝ) : (a + b) ^ 3 = (a + b) ^ 2 * (a + b) ∧
    (a + b) ^ 2 * (a + b) = (a ^ 2 + 2 * a * b + b ^ 2) * (a + b) ∧
    (a ^ 2 + 2 * a * b + b ^ 2) * (a + b) =
      a ^ 3 + a ^ 2 * b + 2 * a ^ 2 * b + 2 * a * b ^ 2 + a * b ^ 2 + b ^ 3 := by
  refine ⟨by ring, by ring, by ring⟩

/-- Razlaga 8 in Ustno vprašanje 2: (a + b)³ = (a + b)²(a + b) = (a² + 2ab + b²)(a + b)
= a³ + a²b + 2a²b + 2ab² + ab² + b³ = a³ + 3a²b + 3ab² + b³.
trditev: MAT-SS-1/algebrski-izrazi#kub-vsote
besedilo: »$$(a + b)^3 = a^3 + 3a^2b + 3ab^2 + b^3$$« -/
theorem kub_vsote (a b : ℝ) : (a + b) ^ 3 = a ^ 3 + 3 * a ^ 2 * b + 3 * a * b ^ 2 + b ^ 3 := by
  calc (a + b) ^ 3 = (a + b) ^ 2 * (a + b) := pow_succ (a + b) 2
    _ = (a ^ 2 + 2 * a * b + b ^ 2) * (a + b) := by rw [kvadrat_vsote]
    _ = a ^ 3 + a ^ 2 * b + 2 * a ^ 2 * b + 2 * a * b ^ 2 + a * b ^ 2 + b ^ 3 := by ring
    _ = a ^ 3 + 3 * a ^ 2 * b + 3 * a * b ^ 2 + b ^ 3 := by ring

/-- Razlaga 8 in Ustno vprašanje 2: iz kuba vsote z −b namesto b: (a − b)³ = a³ − 3a²b + 3ab² − b³.
trditev: MAT-SS-1/algebrski-izrazi#kub-razlike
besedilo: »Če namesto $b$ vstavimo $-b$, dobimo $(a - b)^3 = a^3 - 3a^2b + 3ab^2 - b^3$« -/
theorem kub_razlike (a b : ℝ) : (a - b) ^ 3 = a ^ 3 - 3 * a ^ 2 * b + 3 * a * b ^ 2 - b ^ 3 := by
  calc (a - b) ^ 3 = (a + -b) ^ 3 := by ring
    _ = a ^ 3 + 3 * a ^ 2 * (-b) + 3 * a * (-b) ^ 2 + (-b) ^ 3 := kub_vsote a (-b)
    _ = a ^ 3 - 3 * a ^ 2 * b + 3 * a * b ^ 2 - b ^ 3 := by ring

/-- Razlaga 8, Pregled in Primer 3 (obrazec): (a − b)³ = a³ − 3a²b + 3ab² − b³ v vsakem komutativnem kolobarju
(torej tudi, če sta a in b izraza); isto da (a − b)²(a − b).
trditev: MAT-SS-1/algebrski-izrazi#kub-razlike-obrazec
besedilo: »$(a - b)^3 = a^3 - 3a^2b + 3ab^2 - b^3$« -/
theorem kub_razlike_obrazec {R : Type*} [CommRing R] (a b : R) :
    (a - b) ^ 3 = a ^ 3 - 3 * a ^ 2 * b + 3 * a * b ^ 2 - b ^ 3 ∧
    (a - b) ^ 3 = (a ^ 2 - 2 * a * b + b ^ 2) * (a - b) := by
  constructor <;> ring

/-- Razlaga 8: (x + 2)³ = x³ + 6x² + 12x + 8 in (x − 2)³ = x³ − 6x² + 12x − 8.
trditev: MAT-SS-1/algebrski-izrazi#razlaga8-primera
besedilo: »Primera: $(x + 2)^3 = x^3 + 6x^2 + 12x + 8$ in $(x - 2)^3 = x^3 - 6x^2 + 12x - 8$.« -/
theorem razlaga8_primera (x : ℝ) : (x + 2) ^ 3 = x ^ 3 + 6 * x ^ 2 + 12 * x + 8 ∧
    (x - 2) ^ 3 = x ^ 3 - 6 * x ^ 2 + 12 * x - 8 := by
  constructor <;> ring

/-- Razlaga 8, Premisli: kocka z robom 4 = 3 + 1: plošče 3·3·1 (3·9 = 27), palčke 3·1·1 (9),
27 + 27 + 9 + 1 = 64 = 4³.
trditev: MAT-SS-1/algebrski-izrazi#premisli-kocka4
besedilo: »Plošče so $3 \cdot 3 \cdot 1$, skupaj $3 \cdot 9 = 27$ kock. Palčke so $3 \cdot 1 \cdot 1$, skupaj $9$ kock. Z veliko kocko $27$ in eno samo kocko je to $27 + 27 + 9 + 1 = 64 = 4^3$.« -/
theorem premisli_kocka4 : 3 * (3 * 3 * 1 : ℝ) = 3 * 9 ∧ (3 * 9 : ℝ) = 27 ∧ 3 * (3 * 1 * 1 : ℝ) = 9 ∧
    (27 + 27 + 9 + 1 : ℝ) = 64 ∧ (64 : ℝ) = 4 ^ 3 ∧ (4 : ℝ) ^ 3 = (3 + 1) ^ 3 := by
  norm_num

/-! ## Razlaga 9: pregled obrazcev -/

/-- Razlaga 9: obrazci veljajo tudi, če sta A in B poljubna izraza (mnogočlenika v x); pri (2x − 5)² je A = 2x in
B = 5.
trditev: MAT-SS-1/algebrski-izrazi#izraza-namesto-crk
besedilo: »Črki $a$ in $b$ lahko nadomestimo s poljubnima izrazoma, tudi z enočlenikoma: pri $(2x - 5)^2$ je $a = 2x$ in $b = 5$.« -/
theorem izraza_namesto_crk :
    (∀ A B : ℝ[X], (A + B) ^ 2 = A ^ 2 + 2 * A * B + B ^ 2 ∧ (A - B) ^ 2 = A ^ 2 - 2 * A * B + B ^ 2 ∧
      (A + B) * (A - B) = A ^ 2 - B ^ 2 ∧ (A + B) ^ 3 = A ^ 3 + 3 * A ^ 2 * B + 3 * A * B ^ 2 + B ^ 3 ∧
      (A - B) ^ 3 = A ^ 3 - 3 * A ^ 2 * B + 3 * A * B ^ 2 - B ^ 3) ∧
    (2 * X - 5 : ℝ[X]) ^ 2 = (2 * X) ^ 2 - 2 * (2 * X) * 5 + 5 ^ 2 := by
  refine ⟨fun A B => ⟨by ring, by ring, by ring, by ring, by ring⟩, by ring⟩

/-! ## Razlaga 10: preizkus -/

/-- Razlaga 10 in Pogoste napake: napačni razvoj x² + 6 namesto (x + 2)(x + 3) se pri x = 0 ujema, pri
x = 1 pa ne; zato ničla napako skrije.
pomozno – izrek pokaže nasvet le na enem zgledu (x² + 6 namesto (x + 2)(x + 3)); lekcija trdi splošno -/
theorem preizkus_nicla : (0 + 2 : ℝ) * (0 + 3) = 0 ^ 2 + 6 ∧ (1 + 2 : ℝ) * (1 + 3) ≠ 1 ^ 2 + 6 := by
  norm_num

/-! ## Rešeni primeri -/

/-- Primer 1, korak 2: 2x² − x² = x², −3x − 4x = −7x in 5 + 7 = 12.
trditev: MAT-SS-1/algebrski-izrazi#primer1-zdruzi
besedilo: »Združimo člene z $x^2$: $2x^2 - x^2 = x^2$. Združimo člene z $x$: $-3x - 4x = -7x$. Združimo števila: $5 + 7 = 12$.« -/
theorem primer1_zdruzi (x : ℝ) : 2 * x ^ 2 - x ^ 2 = x ^ 2 ∧ -3 * x - 4 * x = -7 * x ∧ (5 : ℝ) + 7 = 12 := by
  refine ⟨by ring, by ring, by norm_num⟩

/-- Primer 1, koraki 1–3: (2x² − 3x + 5) − (x² + 4x − 7) = 2x² − 3x + 5 − x² − 4x + 7 = x² − 7x + 12,
z združitvami 2x² − x² = x², −3x − 4x = −7x, 5 + 7 = 12.
trditev: MAT-SS-1/algebrski-izrazi#primer1
besedilo: »Poenostavljen izraz je $x^2 - 7x + 12$.« -/
theorem primer1 (x : ℝ) : (2 * x ^ 2 - 3 * x + 5) - (x ^ 2 + 4 * x - 7) = x ^ 2 - 7 * x + 12 ∧
    2 * x ^ 2 - x ^ 2 = x ^ 2 ∧ -3 * x - 4 * x = -7 * x ∧ (5 : ℝ) + 7 = 12 := by
  refine ⟨?_, by ring, by ring, by norm_num⟩
  calc (2 * x ^ 2 - 3 * x + 5) - (x ^ 2 + 4 * x - 7) = 2 * x ^ 2 - 3 * x + 5 - x ^ 2 - 4 * x + 7 := by ring
    _ = x ^ 2 - 7 * x + 12 := by ring

/-- Primer 1, korak 4: vrednost pri x = 2 je 2² − 7·2 + 12 = 4 − 14 + 12 = 2.
trditev: MAT-SS-1/algebrski-izrazi#primer1-vrednost
besedilo: »Vrednost pri $x = 2$: $2^2 - 7 \cdot 2 + 12 = 4 - 14 + 12 = 2$.« -/
theorem primer1_vrednost : (2 : ℝ) ^ 2 - 7 * 2 + 12 = 2 := by
  calc (2 : ℝ) ^ 2 - 7 * 2 + 12 = 4 - 14 + 12 := by norm_num
    _ = 2 := by norm_num

/-- Primer 1, korak 5: izvirni izraz pri x = 2: (2·4 − 6 + 5) − (4 + 8 − 7) = 7 − 5 = 2.
trditev: MAT-SS-1/algebrski-izrazi#primer1-preizkus
besedilo: »Preizkus z izvirnim izrazom: $(2 \cdot 4 - 6 + 5) - (4 + 8 - 7) = 7 - 5 = 2$.« -/
theorem primer1_preizkus :
    (2 * (2 : ℝ) ^ 2 - 3 * 2 + 5) - ((2 : ℝ) ^ 2 + 4 * 2 - 7) = 2 := by
  calc (2 * (2 : ℝ) ^ 2 - 3 * 2 + 5) - ((2 : ℝ) ^ 2 + 4 * 2 - 7) = (2 * 4 - 6 + 5) - (4 + 8 - 7) := by
        norm_num
    _ = 7 - 5 := by norm_num
    _ = 2 := by norm_num

/-- Primer 1, odgovor: izvirni izraz je za vsak x enak x² − 7x + 12, pri x = 2 pa ima (in z njim razviti izraz)
vrednost 2.
trditev: MAT-SS-1/algebrski-izrazi#primer1-odgovor
besedilo: »Odgovor: izraz je enak $x^2 - 7x + 12$, njegova vrednost pri $x = 2$ je $2$.« -/
theorem primer1_odgovor :
    let f : ℝ → ℝ := fun x => (2 * x ^ 2 - 3 * x + 5) - (x ^ 2 + 4 * x - 7)
    (∀ x, f x = x ^ 2 - 7 * x + 12) ∧ f 2 = 2 := by
  intro f
  exact ⟨fun x => by simp only [f]; ring, by simp only [f]; norm_num⟩

/-- Primer 2 (obrazec), Povzetek in Ponovitev: vsak člen z vsakim, v vsakem komutativnem kolobarju (tudi za izraze).
trditev: MAT-SS-1/algebrski-izrazi#zmnozek-obrazec
besedilo: »$(a + b)(c + d) = ac + ad + bc + bd$« -/
theorem zmnozek_obrazec {R : Type*} [CommRing R] (a b c d : R) :
    (a + b) * (c + d) = a * c + a * d + b * c + b * d := by ring

/-- Primer 2 (obrazec), Povzetek in Ponovitev: zmnožek vsote in razlike je razlika kvadratov, v vsakem komutativnem
kolobarju; sledi iz pravila »vsak z vsakim« s c = a in d = −b.
trditev: MAT-SS-1/algebrski-izrazi#razlika-obrazec
besedilo: »$(a + b)(a - b) = a^2 - b^2$« -/
theorem razlika_obrazec {R : Type*} [CommRing R] (a b : R) : (a + b) * (a - b) = a ^ 2 - b ^ 2 := by
  calc (a + b) * (a - b) = (a + b) * (a + -b) := by rw [sub_eq_add_neg]
    _ = a * a + a * -b + b * a + b * -b := zmnozek_obrazec a b a (-b)
    _ = a ^ 2 - b ^ 2 := by ring

/-- Primer 2, korak 1: (3x − 2)(2x + 5) = 6x² + 15x − 4x − 10 = 6x² + 11x − 10.
trditev: MAT-SS-1/algebrski-izrazi#primer2-prvi
besedilo: »$(3x - 2)(2x + 5) = 6x^2 + 15x - 4x - 10 = 6x^2 + 11x - 10$« -/
theorem primer2_prvi (x : ℝ) : (3 * x - 2) * (2 * x + 5) = 6 * x ^ 2 + 11 * x - 10 := by
  calc (3 * x - 2) * (2 * x + 5) = 6 * x ^ 2 + 15 * x - 4 * x - 10 := by ring
    _ = 6 * x ^ 2 + 11 * x - 10 := by ring

/-- Primer 2, korak 2: (x − 4)(x + 4) = x² − 4² = x² − 16.
trditev: MAT-SS-1/algebrski-izrazi#primer2-drugi
besedilo: »Drugi zmnožek je zmnožek vsote in razlike: $(x - 4)(x + 4) = x^2 - 16$.« -/
theorem primer2_drugi (x : ℝ) : (x - 4) * (x + 4) = x ^ 2 - 4 ^ 2 ∧ x ^ 2 - 4 ^ 2 = x ^ 2 - 16 := by
  constructor <;> ring

/-- Primer 2, korak 3: (6x² + 11x − 10) − (x² − 16) = 6x² + 11x − 10 − x² + 16 (brez oklepaja bi bilo narobe).
trditev: MAT-SS-1/algebrski-izrazi#primer2-minus
besedilo: »Drugi rezultat damo v oklepaj, ker pred njim stoji minus: $(6x^2 + 11x - 10) - (x^2 - 16) = 6x^2 + 11x - 10 - x^2 + 16$.« -/
theorem primer2_minus (x : ℝ) :
    (6 * x ^ 2 + 11 * x - 10) - (x ^ 2 - 16) = 6 * x ^ 2 + 11 * x - 10 - x ^ 2 + 16 ∧
    (6 * x ^ 2 + 11 * x - 10) - (x ^ 2 - 16) ≠ 6 * x ^ 2 + 11 * x - 10 - x ^ 2 - 16 := by
  refine ⟨by ring, fun h => ?_⟩
  linarith

/-- Primer 2, korak 4: 6x² − x² = 5x², −10 + 16 = 6; rezultat je 5x² + 11x + 6.
trditev: MAT-SS-1/algebrski-izrazi#primer2-zdruzi
besedilo: »Združimo podobne člene: $6x^2 - x^2 = 5x^2$, člen $11x$ ostane, $-10 + 16 = 6$. Rezultat: $5x^2 + 11x + 6$.« -/
theorem primer2_zdruzi (x : ℝ) : 6 * x ^ 2 - x ^ 2 = 5 * x ^ 2 ∧ (-10 : ℝ) + 16 = 6 ∧
    6 * x ^ 2 + 11 * x - 10 - x ^ 2 + 16 = 5 * x ^ 2 + 11 * x + 6 := by
  refine ⟨by ring, by norm_num, by ring⟩

/-- Primer 2, koraki 1–4: (3x − 2)(2x + 5) − (x − 4)(x + 4) = (6x² + 11x − 10) − (x² − 16)
= 6x² + 11x − 10 − x² + 16 = 5x² + 11x + 6.
trditev: MAT-SS-1/algebrski-izrazi#primer2
besedilo: »Odgovor: izraz je enak $5x^2 + 11x + 6$.« -/
theorem primer2 (x : ℝ) : (3 * x - 2) * (2 * x + 5) - (x - 4) * (x + 4) = 5 * x ^ 2 + 11 * x + 6 := by
  calc (3 * x - 2) * (2 * x + 5) - (x - 4) * (x + 4) = (6 * x ^ 2 + 11 * x - 10) - (x ^ 2 - 16) := by
        rw [primer2_prvi]; ring
    _ = 6 * x ^ 2 + 11 * x - 10 - x ^ 2 + 16 := by ring
    _ = 5 * x ^ 2 + 11 * x + 6 := by ring

/-- Primer 2, korak 5: preizkus pri x = 1: (1)·(7) − (−3)·(5) = 7 + 15 = 22 in 5 + 11 + 6 = 22.
trditev: MAT-SS-1/algebrski-izrazi#primer2-preizkus
besedilo: »Preizkus pri $x = 1$: izvirni izraz je $(1) \cdot (7) - (-3) \cdot (5) = 7 + 15 = 22$, rezultat pa $5 + 11 + 6 = 22$.« -/
theorem primer2_preizkus : (3 * 1 - 2 : ℝ) * (2 * 1 + 5) - (1 - 4) * (1 + 4) = 22 ∧
    (5 * 1 ^ 2 + 11 * 1 + 6 : ℝ) = 22 := by
  constructor
  · calc (3 * 1 - 2 : ℝ) * (2 * 1 + 5) - (1 - 4) * (1 + 4) = 1 * 7 - (-3) * 5 := by norm_num
      _ = 7 + 15 := by norm_num
      _ = 22 := by norm_num
  · norm_num

/-- Primer 3, korak 2: skorja kocke z robom x > 2 so točke kocke, ki niso v sredici (ta je od vsake ploskve odmaknjena
za 1); njena prostornina je x³ − (x − 2)³.
trditev: MAT-SS-1/algebrski-izrazi#primer3-skorja
besedilo: »Skorja je cela kocka brez sredice: $V = x^3 - (x - 2)^3$.« -/
theorem primer3_skorja (x : ℝ) (hx : 2 < x) :
    kvader 1 (x - 1) 1 (x - 1) 1 (x - 1) ⊆ kvader 0 x 0 x 0 x ∧
    volume.real (kvader 0 x 0 x 0 x \ kvader 1 (x - 1) 1 (x - 1) 1 (x - 1)) = x ^ 3 - (x - 2) ^ 3 := by
  have hs : kvader 1 (x - 1) 1 (x - 1) 1 (x - 1) ⊆ kvader 0 x 0 x 0 x := by
    refine Set.prod_mono ?_ (Set.prod_mono ?_ ?_) <;> exact Set.Ioc_subset_Ioc (by norm_num) (by linarith)
  have hm : MeasurableSet (kvader 1 (x - 1) 1 (x - 1) 1 (x - 1)) :=
    measurableSet_Ioc.prod (measurableSet_Ioc.prod measurableSet_Ioc)
  have hf : volume (kvader 0 x 0 x 0 x) ≠ ⊤ :=
    (((Metric.isBounded_Ioc _ _).prod ((Metric.isBounded_Ioc _ _).prod
      (Metric.isBounded_Ioc _ _))).measure_lt_top).ne
  refine ⟨hs, ?_⟩
  rw [measureReal_sdiff hs hm hf, prostornina (by linarith) (by linarith) (by linarith),
    prostornina (by linarith) (by linarith) (by linarith)]
  ring
/-- Predpostavka trditve `primer3_skorja` se da izpolniti (x = 10). -/
example := primer3_skorja 10 (by norm_num)

/-- Primer 3, korak 3: obrazec za kub razlike z a = x in b = 2 da (x − 2)³ = x³ − 3x²·2 + 3x·2² − 2³
= x³ − 6x² + 12x − 8.
trditev: MAT-SS-1/algebrski-izrazi#primer3-kub
besedilo: »Razvijemo kub razlike z $a = x$ in $b = 2$: $(x - 2)^3 = x^3 - 6x^2 + 12x - 8$.« -/
theorem primer3_kub (x : ℝ) : (x - 2) ^ 3 = x ^ 3 - 3 * x ^ 2 * 2 + 3 * x * 2 ^ 2 - 2 ^ 3 ∧
    x ^ 3 - 3 * x ^ 2 * 2 + 3 * x * 2 ^ 2 - 2 ^ 3 = x ^ 3 - 6 * x ^ 2 + 12 * x - 8 :=
  ⟨kub_razlike x 2, by ring⟩

/-- Primer 3: sredica ima rob x − 1 − 1 = x − 2; skorja V = x³ − (x − 2)³ = x³ − x³ + 6x² − 12x + 8
= 6x² − 12x + 8, kjer je (x − 2)³ = x³ − 6x² + 12x − 8.
trditev: MAT-SS-1/algebrski-izrazi#primer3
besedilo: »$V = x^3 - x^3 + 6x^2 - 12x + 8 = 6x^2 - 12x + 8$« -/
theorem primer3 (x : ℝ) : x - 1 - 1 = x - 2 ∧ (x - 2) ^ 3 = x ^ 3 - 6 * x ^ 2 + 12 * x - 8 ∧
    x ^ 3 - (x - 2) ^ 3 = 6 * x ^ 2 - 12 * x + 8 := by
  refine ⟨by ring, by ring, ?_⟩
  calc x ^ 3 - (x - 2) ^ 3 = x ^ 3 - (x ^ 3 - 6 * x ^ 2 + 12 * x - 8) := by ring
    _ = x ^ 3 - x ^ 3 + 6 * x ^ 2 - 12 * x + 8 := by ring
    _ = 6 * x ^ 2 - 12 * x + 8 := by ring

/-- Primer 3, Premisli: pri x = 10 je V = 6·100 − 12·10 + 8 = 600 − 120 + 8 = 488; preizkus
1000 − 512 = 488 = 10³ − 8³; to je manj kot polovica kocke (1000/2) in več kot 2/5 kocke.
trditev: MAT-SS-1/algebrski-izrazi#primer3-vrednost
besedilo: »$6 \cdot 100 - 12 \cdot 10 + 8 = 600 - 120 + 8 = 488$. Preizkus: $1000 - 512 = 488$. Kuhar odreže $488\,\text{cm}^3$ skorje, skoraj polovico kocke.« -/
theorem primer3_vrednost : (6 * 10 ^ 2 - 12 * 10 + 8 : ℝ) = 488 ∧ (10 : ℝ) ^ 3 - 8 ^ 3 = 488 ∧
    (488 : ℝ) < 1000 / 2 ∧ (1000 : ℝ) * 2 / 5 < 488 := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num⟩
  calc (6 * 10 ^ 2 - 12 * 10 + 8 : ℝ) = 6 * 100 - 12 * 10 + 8 := by norm_num
    _ = 600 - 120 + 8 := by norm_num
    _ = 488 := by norm_num

/-! ## Pogoste napake -/

/-- Pogoste napake 1 in Ustno vprašanje 1: (2 + 3)² = 25, 2² + 3² = 13, zato (a + b)² ≠ a² + b² v
splošnem; prav tako (a + b)³ ≠ a³ + b³ v splošnem (2 + 1: 27 ≠ 9).
trditev: MAT-SS-1/algebrski-izrazi#napaka-kvadrat
besedilo: »Preizkus: $(2 + 3)^2 = 25$, vendar $2^2 + 3^2 = 13$.« -/
theorem napaka_kvadrat : (2 + 3 : ℝ) ^ 2 = 25 ∧ (2 : ℝ) ^ 2 + 3 ^ 2 = 13 ∧
    (¬ ∀ a b : ℝ, (a + b) ^ 2 = a ^ 2 + b ^ 2) ∧ (¬ ∀ a b : ℝ, (a + b) ^ 3 = a ^ 3 + b ^ 3) := by
  refine ⟨by norm_num, by norm_num, fun h => ?_, fun h => ?_⟩
  · have := h 2 3; norm_num at this
  · have := h 2 1; norm_num at this

/-- Pogoste napake 2: (x − 3)² = x² − 6x + 9; izraza x² − 9 in x² − 6x − 9 nista enaka (x − 3)²;
x² − 9 je (x − 3)(x + 3).
trditev: MAT-SS-1/algebrski-izrazi#napaka-x-minus-3
besedilo: »Izraz $x^2 - 9$ je rezultat zmnožka $(x - 3)(x + 3)$, kar je drug primer. Pravilno: $(x - 3)^2 = x^2 - 6x + 9$.« -/
theorem napaka_x_minus_3 :
    (∀ x : ℝ, (x - 3) ^ 2 = x ^ 2 - 6 * x + 9) ∧ (¬ ∀ x : ℝ, (x - 3) ^ 2 = x ^ 2 - 9) ∧
    (¬ ∀ x : ℝ, (x - 3) ^ 2 = x ^ 2 - 6 * x - 9) ∧ (∀ x : ℝ, (x - 3) * (x + 3) = x ^ 2 - 9) := by
  refine ⟨fun x => by ring, fun h => ?_, fun h => ?_, fun x => by ring⟩
  · have := h 0; norm_num at this
  · have := h 0; norm_num at this

/-- Pogoste napake 3: 5x − (2x − 3) = 5x − 2x + 3 = 3x + 3, nikoli 3x − 3.
trditev: MAT-SS-1/algebrski-izrazi#napaka-minus
besedilo: »Pravilno: $5x - (2x - 3) = 5x - 2x + 3 = 3x + 3$.« -/
theorem napaka_minus (x : ℝ) : 5 * x - (2 * x - 3) = 3 * x + 3 ∧ 5 * x - (2 * x - 3) ≠ 3 * x - 3 := by
  have h : 5 * x - (2 * x - 3) = 3 * x + 3 := by
    calc 5 * x - (2 * x - 3) = 5 * x - 2 * x + 3 := by ring
      _ = 3 * x + 3 := by ring
  refine ⟨h, ?_⟩
  rw [h]; intro h'; linarith

/-- Pogoste napake 4: (x + 2)(x + 3) = x² + 3x + 2x + 6 = x² + 5x + 6, ne x² + 6.
trditev: MAT-SS-1/algebrski-izrazi#napaka-vsak-z-vsakim
besedilo: »$(x + 2)(x + 3) = x^2 + 3x + 2x + 6 = x^2 + 5x + 6$« -/
theorem napaka_vsak_z_vsakim : (∀ x : ℝ, (x + 2) * (x + 3) = x ^ 2 + 5 * x + 6) ∧
    (¬ ∀ x : ℝ, (x + 2) * (x + 3) = x ^ 2 + 6) := by
  refine ⟨fun x => ?_, fun h => ?_⟩
  · calc (x + 2) * (x + 3) = x ^ 2 + 3 * x + 2 * x + 6 := by ring
      _ = x ^ 2 + 5 * x + 6 := by ring
  · have := h 1; norm_num at this

/-- Pogoste napake 5 in Ponovitev: 3x + 2x² ni 5x³, 3x·2x ni 6x; pravilno 3x + 2x = 5x in 3x·2x = 6x².
trditev: MAT-SS-1/algebrski-izrazi#napaka-enoclenika
besedilo: »$3x + 2x = 5x$ in $3x \cdot 2x = 6x^2$« -/
theorem napaka_enoclenika : (¬ ∀ x : ℝ, 3 * x + 2 * x ^ 2 = 5 * x ^ 3) ∧
    (¬ ∀ x : ℝ, 3 * x * (2 * x) = 6 * x) ∧ (∀ x : ℝ, 3 * x + 2 * x = 5 * x) ∧
    (∀ x : ℝ, 3 * x * (2 * x) = 6 * x ^ 2) := by
  refine ⟨fun h => ?_, fun h => ?_, fun x => by ring, fun x => by ring⟩
  · have := h 2; norm_num at this
  · have := h 2; norm_num at this

/-! ## Povzetek in Ponovitev -/

/-- Povzetek in Ponovitev: (a ± b)² = a² ± 2ab + b² (oba predznaka), v vsakem komutativnem kolobarju.
trditev: MAT-SS-1/algebrski-izrazi#kvadrat-plus-minus
besedilo: »$(a \pm b)^2 = a^2 \pm 2ab + b^2$« -/
theorem kvadrat_plus_minus {R : Type*} [CommRing R] (a b : R) :
    (a + b) ^ 2 = a ^ 2 + 2 * a * b + b ^ 2 ∧ (a - b) ^ 2 = a ^ 2 - 2 * a * b + b ^ 2 := by
  constructor <;> ring

/-- Povzetek in Ponovitev: (a ± b)³ = a³ ± 3a²b + 3ab² ± b³ (oba predznaka), v vsakem komutativnem kolobarju.
trditev: MAT-SS-1/algebrski-izrazi#kub-plus-minus
besedilo: »$(a \pm b)^3 = a^3 \pm 3a^2b + 3ab^2 \pm b^3$« -/
theorem kub_plus_minus {R : Type*} [CommRing R] (a b : R) :
    (a + b) ^ 3 = a ^ 3 + 3 * a ^ 2 * b + 3 * a * b ^ 2 + b ^ 3 ∧
    (a - b) ^ 3 = a ^ 3 - 3 * a ^ 2 * b + 3 * a * b ^ 2 - b ^ 3 := by
  constructor <;> ring

/-- Ponovitev: (a + b)² = a² + b² velja le, če je a = 0 ali b = 0; sicer manjka mešani člen 2ab.
trditev: MAT-SS-1/algebrski-izrazi#mesani-clen
besedilo: »$(a + b)^2 \ne a^2 + b^2$: ne pozabi mešanega člena $2ab$.« -/
theorem mesani_clen : (∀ a b : ℝ, (a + b) ^ 2 = a ^ 2 + b ^ 2 ↔ a = 0 ∨ b = 0) ∧
    ∀ a b : ℝ, (a + b) ^ 2 = a ^ 2 + b ^ 2 + 2 * a * b := by
  refine ⟨fun a b => ?_, fun a b => by ring⟩
  rw [← mul_eq_zero]
  constructor <;> intro h <;> linarith [add_sq a b]

/-- Ponovitev: 3x + 2x² ni enak nobenemu enočleniku c·xᵏ (ostane tak), 3x·2x pa je 6x².
trditev: MAT-SS-1/algebrski-izrazi#nepodobna-ostaneta
besedilo: »Seštevaš samo podobne člene: $3x + 2x^2$ ostane tak, $3x \cdot 2x = 6x^2$.« -/
theorem nepodobna_ostaneta : (¬ ∃ (c : ℝ) (k : ℕ), ∀ x : ℝ, 3 * x + 2 * x ^ 2 = c * x ^ k) ∧
    ∀ x : ℝ, 3 * x * (2 * x) = 6 * x ^ 2 := by
  refine ⟨?_, fun x => by ring⟩
  rintro ⟨c, k, h⟩
  have h1 := h 1
  have h2 := h (-1)
  simp only [one_pow, mul_one] at h1
  rcases neg_one_pow_eq_or ℝ k with hk | hk <;> rw [hk] at h2 <;> linarith

/-! ## Za maturo -/

/-- Naloga 1: (x + 2)³ = x³ + 3·x²·2 + 3·x·2² + 2³ = x³ + 6x² + 12x + 8.
trditev: MAT-SS-1/algebrski-izrazi#naloga1-kub
besedilo: »$(x + 2)^3 = x^3 + 3 \cdot x^2 \cdot 2 + 3 \cdot x \cdot 2^2 + 2^3 = x^3 + 6x^2 + 12x + 8$« -/
theorem naloga1_kub (x : ℝ) : (x + 2) ^ 3 = x ^ 3 + 6 * x ^ 2 + 12 * x + 8 := by
  calc (x + 2) ^ 3 = x ^ 3 + 3 * x ^ 2 * 2 + 3 * x * 2 ^ 2 + 2 ^ 3 := kub_vsote x 2
    _ = x ^ 3 + 6 * x ^ 2 + 12 * x + 8 := by ring

/-- Naloga 1: x(x + 3)² = x(x² + 6x + 9) = x³ + 6x² + 9x.
trditev: MAT-SS-1/algebrski-izrazi#naloga1-drugi
besedilo: »$x(x + 3)^2 = x(x^2 + 6x + 9) = x^3 + 6x^2 + 9x$« -/
theorem naloga1_drugi (x : ℝ) : x * (x + 3) ^ 2 = x ^ 3 + 6 * x ^ 2 + 9 * x := by
  calc x * (x + 3) ^ 2 = x * (x ^ 2 + 6 * x + 9) := by ring
    _ = x ^ 3 + 6 * x ^ 2 + 9 * x := by ring

/-- Naloga 1, korak 3: razlika razvitih izrazov x³ + 6x² + 12x + 8 − (x³ + 6x² + 9x) z odpravljenim oklepajem je
x³ + 6x² + 12x + 8 − x³ − 6x² − 9x = 3x + 8.
trditev: MAT-SS-1/algebrski-izrazi#naloga1-odstej
besedilo: »Odštejemo, minus spremeni predznak vsem členom: $x^3 + 6x^2 + 12x + 8 - x^3 - 6x^2 - 9x = 3x + 8$.« -/
theorem naloga1_odstej (x : ℝ) :
    (x ^ 3 + 6 * x ^ 2 + 12 * x + 8) - (x ^ 3 + 6 * x ^ 2 + 9 * x) =
      x ^ 3 + 6 * x ^ 2 + 12 * x + 8 - x ^ 3 - 6 * x ^ 2 - 9 * x ∧
    x ^ 3 + 6 * x ^ 2 + 12 * x + 8 - x ^ 3 - 6 * x ^ 2 - 9 * x = 3 * x + 8 := by
  constructor <;> ring

/-- Naloga 1: (x + 2)³ − x(x + 3)² = x³ + 6x² + 12x + 8 − x³ − 6x² − 9x = 3x + 8.
trditev: MAT-SS-1/algebrski-izrazi#naloga1
besedilo: »Odgovor: $(x + 2)^3 - x(x + 3)^2 = 3x + 8$.« -/
theorem naloga1 (x : ℝ) : (x + 2) ^ 3 - x * (x + 3) ^ 2 = 3 * x + 8 := by
  calc (x + 2) ^ 3 - x * (x + 3) ^ 2
      = (x ^ 3 + 6 * x ^ 2 + 12 * x + 8) - (x ^ 3 + 6 * x ^ 2 + 9 * x) := by
        rw [naloga1_kub, naloga1_drugi]
    _ = x ^ 3 + 6 * x ^ 2 + 12 * x + 8 - x ^ 3 - 6 * x ^ 2 - 9 * x := by ring
    _ = 3 * x + 8 := by ring

/-- Naloga 1, korak 4: preizkus pri x = 1: 3³ − 1·4² = 27 − 16 = 11 in 3 + 8 = 11.
trditev: MAT-SS-1/algebrski-izrazi#naloga1-preizkus
besedilo: »Preizkus pri $x = 1$: izvirni izraz je $3^3 - 1 \cdot 4^2 = 27 - 16 = 11$, rezultat pa $3 + 8 = 11$.« -/
theorem naloga1_preizkus : (1 + 2 : ℝ) ^ 3 - 1 * (1 + 3) ^ 2 = 11 ∧ (3 * 1 + 8 : ℝ) = 11 := by
  constructor
  · calc (1 + 2 : ℝ) ^ 3 - 1 * (1 + 3) ^ 2 = 3 ^ 3 - 1 * 4 ^ 2 := by norm_num
      _ = 27 - 16 := by norm_num
      _ = 11 := by norm_num
  · norm_num

/-- Naloga 2 a), korak 1: (x + 2)(x − 2) = x² − 2² = x² − 4.
trditev: MAT-SS-1/algebrski-izrazi#naloga2a-zmnozek
besedilo: »a) Zmnožek vsote in razlike: $(x + 2)(x - 2) = x^2 - 4$.« -/
theorem naloga2a_zmnozek (x : ℝ) : (x + 2) * (x - 2) = x ^ 2 - 2 ^ 2 ∧ x ^ 2 - 2 ^ 2 = x ^ 2 - 4 :=
  ⟨vsota_krat_razlika x 2, by ring⟩

/-- Naloga 2 a), korak 2: kvader z robovi x, x + 2, x − 2 (x > 2) ima prostornino x(x + 2)(x − 2) = x(x² − 4) = x³ − 4x.
trditev: MAT-SS-1/algebrski-izrazi#naloga2a-kvader
besedilo: »a) Prostornina kvadra: $x(x + 2)(x - 2) = x(x^2 - 4) = (x^3 - 4x)\,\text{cm}^3$.« -/
theorem naloga2a_kvader (x : ℝ) (hx : 2 < x) :
    volume.real (kvader 0 x 0 (x + 2) 0 (x - 2)) = x * (x + 2) * (x - 2) ∧
    x * (x + 2) * (x - 2) = x * (x ^ 2 - 4) ∧ x * (x ^ 2 - 4) = x ^ 3 - 4 * x := by
  rw [prostornina (by linarith) (by linarith) (by linarith)]
  refine ⟨by ring, by ring, by ring⟩
/-- Predpostavka trditve `naloga2a_kvader` se da izpolniti (x = 5). -/
example := naloga2a_kvader 5 (by norm_num)

/-- Naloga 2 a): (x + 2)(x − 2) = x² − 4 in prostornina x(x + 2)(x − 2) = x(x² − 4) = x³ − 4x.
trditev: MAT-SS-1/algebrski-izrazi#naloga2a
besedilo: »1. a) Zmnožek vsote in razlike: $(x + 2)(x - 2) = x^2 - 4$. 2. a) Prostornina kvadra: $x(x + 2)(x - 2) = x(x^2 - 4) = (x^3 - 4x)\,\text{cm}^3$.« -/
theorem naloga2a (x : ℝ) : (x + 2) * (x - 2) = x ^ 2 - 4 ∧ x * (x + 2) * (x - 2) = x ^ 3 - 4 * x := by
  refine ⟨by ring, ?_⟩
  calc x * (x + 2) * (x - 2) = x * (x ^ 2 - 4) := by ring
    _ = x ^ 3 - 4 * x := by ring

/-- Naloga 2 b), korak 3: ploskve kvadra so pravokotniki x × (x + 2), x × (x − 2) in (x + 2) × (x − 2) (x > 2), njihove
ploščine so x² + 2x, x² − 2x in x² − 4.
trditev: MAT-SS-1/algebrski-izrazi#naloga2b-ploskve
besedilo: »b) Ploščine treh različnih ploskev: $x(x + 2) = x^2 + 2x$, $x(x - 2) = x^2 - 2x$ in $(x + 2)(x - 2) = x^2 - 4$.« -/
theorem naloga2b_ploskve (x : ℝ) (hx : 2 < x) :
    (volume.real (pravokotnik 0 x 0 (x + 2)) = x * (x + 2) ∧ x * (x + 2) = x ^ 2 + 2 * x) ∧
    (volume.real (pravokotnik 0 x 0 (x - 2)) = x * (x - 2) ∧ x * (x - 2) = x ^ 2 - 2 * x) ∧
    (volume.real (pravokotnik 0 (x + 2) 0 (x - 2)) = (x + 2) * (x - 2) ∧ (x + 2) * (x - 2) = x ^ 2 - 4) := by
  rw [ploscina (by linarith) (by linarith), ploscina (by linarith) (by linarith),
    ploscina (by linarith) (by linarith)]
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ?_, ?_⟩ <;> ring
/-- Predpostavka trditve `naloga2b_ploskve` se da izpolniti (x = 5). -/
example := naloga2b_ploskve 5 (by norm_num)

/-- Naloga 2 b), korak 4: površina kvadra je dvakratna vsota ploščin treh različnih ploskev:
2[(x² + 2x) + (x² − 2x) + (x² − 4)] = 2(3x² − 4) = 6x² − 8 (x > 2).
trditev: MAT-SS-1/algebrski-izrazi#naloga2b-povrsina
besedilo: »b) Površina: $2\big[(x^2 + 2x) + (x^2 - 2x) + (x^2 - 4)\big] = 2(3x^2 - 4) = (6x^2 - 8)\,\text{cm}^2$.« -/
theorem naloga2b_povrsina (x : ℝ) (hx : 2 < x) :
    2 * (volume.real (pravokotnik 0 x 0 (x + 2)) + volume.real (pravokotnik 0 x 0 (x - 2)) +
      volume.real (pravokotnik 0 (x + 2) 0 (x - 2))) = 2 * ((x ^ 2 + 2 * x) + (x ^ 2 - 2 * x) + (x ^ 2 - 4)) ∧
    2 * ((x ^ 2 + 2 * x) + (x ^ 2 - 2 * x) + (x ^ 2 - 4)) = 2 * (3 * x ^ 2 - 4) ∧
    2 * (3 * x ^ 2 - 4) = 6 * x ^ 2 - 8 := by
  obtain ⟨⟨a1, a2⟩, ⟨b1, b2⟩, c1, c2⟩ := naloga2b_ploskve x hx
  rw [a1, a2, b1, b2, c1, c2]
  refine ⟨rfl, by ring, by ring⟩
/-- Predpostavka trditve `naloga2b_povrsina` se da izpolniti (x = 5). -/
example := naloga2b_povrsina 5 (by norm_num)

/-- Naloga 2 b): ploskve x(x + 2) = x² + 2x, x(x − 2) = x² − 2x, (x + 2)(x − 2) = x² − 4; površina
2[(x² + 2x) + (x² − 2x) + (x² − 4)] = 2(3x² − 4) = 6x² − 8.
trditev: MAT-SS-1/algebrski-izrazi#naloga2b
besedilo: »3. b) Ploščine treh različnih ploskev: $x(x + 2) = x^2 + 2x$, $x(x - 2) = x^2 - 2x$ in $(x + 2)(x - 2) = x^2 - 4$. 4. b) Površina: $2\big[(x^2 + 2x) + (x^2 - 2x) + (x^2 - 4)\big] = 2(3x^2 - 4) = (6x^2 - 8)\,\text{cm}^2$.« -/
theorem naloga2b (x : ℝ) : x * (x + 2) = x ^ 2 + 2 * x ∧ x * (x - 2) = x ^ 2 - 2 * x ∧
    (x + 2) * (x - 2) = x ^ 2 - 4 ∧
    2 * (x * (x + 2) + x * (x - 2) + (x + 2) * (x - 2)) = 6 * x ^ 2 - 8 := by
  refine ⟨by ring, by ring, by ring, ?_⟩
  calc 2 * (x * (x + 2) + x * (x - 2) + (x + 2) * (x - 2))
      = 2 * ((x ^ 2 + 2 * x) + (x ^ 2 - 2 * x) + (x ^ 2 - 4)) := by ring
    _ = 2 * (3 * x ^ 2 - 4) := by ring
    _ = 6 * x ^ 2 - 8 := by ring

/-- Naloga 2 c), korak 5: (x + 1)³ = x³ + 3x²·1 + 3x·1² + 1³ = x³ + 3x² + 3x + 1.
trditev: MAT-SS-1/algebrski-izrazi#naloga2c-kub
besedilo: »c) Kub vsote: $(x + 1)^3 = x^3 + 3x^2 + 3x + 1$.« -/
theorem naloga2c_kub (x : ℝ) : (x + 1) ^ 3 = x ^ 3 + 3 * x ^ 2 * 1 + 3 * x * 1 ^ 2 + 1 ^ 3 ∧
    x ^ 3 + 3 * x ^ 2 * 1 + 3 * x * 1 ^ 2 + 1 ^ 3 = x ^ 3 + 3 * x ^ 2 + 3 * x + 1 :=
  ⟨kub_vsote x 1, by ring⟩

/-- Naloga 2 c), korak 6: kocka z robom x + 1 ima za (x³ + 3x² + 3x + 1) − (x³ − 4x) = x³ + 3x² + 3x + 1 − x³ + 4x
= 3x² + 7x + 1 večjo prostornino od kvadra (x > 2).
trditev: MAT-SS-1/algebrski-izrazi#naloga2c-razlika
besedilo: »c) Razlika prostornin: $(x^3 + 3x^2 + 3x + 1) - (x^3 - 4x) = x^3 + 3x^2 + 3x + 1 - x^3 + 4x = 3x^2 + 7x + 1$.« -/
theorem naloga2c_razlika (x : ℝ) (hx : 2 < x) :
    volume.real (kvader 0 (x + 1) 0 (x + 1) 0 (x + 1)) - volume.real (kvader 0 x 0 (x + 2) 0 (x - 2)) =
      (x ^ 3 + 3 * x ^ 2 + 3 * x + 1) - (x ^ 3 - 4 * x) ∧
    (x ^ 3 + 3 * x ^ 2 + 3 * x + 1) - (x ^ 3 - 4 * x) = x ^ 3 + 3 * x ^ 2 + 3 * x + 1 - x ^ 3 + 4 * x ∧
    x ^ 3 + 3 * x ^ 2 + 3 * x + 1 - x ^ 3 + 4 * x = 3 * x ^ 2 + 7 * x + 1 := by
  rw [prostornina (by linarith) (by linarith) (by linarith), prostornina (by linarith) (by linarith) (by linarith)]
  refine ⟨by ring, by ring, by ring⟩
/-- Predpostavka trditve `naloga2c_razlika` se da izpolniti (x = 5). -/
example := naloga2c_razlika 5 (by norm_num)

/-- Naloga 2 c): (x + 1)³ = x³ + 3x² + 3x + 1 in (x³ + 3x² + 3x + 1) − (x³ − 4x)
= x³ + 3x² + 3x + 1 − x³ + 4x = 3x² + 7x + 1.
trditev: MAT-SS-1/algebrski-izrazi#naloga2c
besedilo: »5. c) Kub vsote: $(x + 1)^3 = x^3 + 3x^2 + 3x + 1$. 6. c) Razlika prostornin: $(x^3 + 3x^2 + 3x + 1) - (x^3 - 4x) = x^3 + 3x^2 + 3x + 1 - x^3 + 4x = 3x^2 + 7x + 1$.« -/
theorem naloga2c (x : ℝ) : (x + 1) ^ 3 = x ^ 3 + 3 * x ^ 2 + 3 * x + 1 ∧
    (x + 1) ^ 3 - (x ^ 3 - 4 * x) = 3 * x ^ 2 + 7 * x + 1 := by
  refine ⟨by ring, ?_⟩
  calc (x + 1) ^ 3 - (x ^ 3 - 4 * x) = (x ^ 3 + 3 * x ^ 2 + 3 * x + 1) - (x ^ 3 - 4 * x) := by ring
    _ = x ^ 3 + 3 * x ^ 2 + 3 * x + 1 - x ^ 3 + 4 * x := by ring
    _ = 3 * x ^ 2 + 7 * x + 1 := by ring

/-- Naloga 2 c), preizkus pri x = 5: rob kocke 6, robovi kvadra 5, 7, 3; 216 − 105 = 111 in
3·25 + 7·5 + 1 = 111.
trditev: MAT-SS-1/algebrski-izrazi#naloga2c-preizkus
besedilo: »Preizkus pri $x = 5$: kocka ima rob $6$, kvader robove $5$, $7$ in $3$, zato je razlika $216 - 105 = 111$. Mnogočlenik da $3 \cdot 25 + 7 \cdot 5 + 1 = 111$.« -/
theorem naloga2c_preizkus : (5 + 1 : ℝ) = 6 ∧ (5 + 2 : ℝ) = 7 ∧ (5 - 2 : ℝ) = 3 ∧
    (6 : ℝ) ^ 3 - 5 * 7 * 3 = 216 - 105 ∧ (216 - 105 : ℝ) = 111 ∧ (3 * 5 ^ 2 + 7 * 5 + 1 : ℝ) = 3 * 25 + 7 * 5 + 1 ∧
    (3 * 25 + 7 * 5 + 1 : ℝ) = 111 := by
  norm_num

/-- Naloga 2, odgovor: za x > 2 je prostornina kvadra x³ − 4x, površina 6x² − 8, prostornina kocke z robom x + 1 je večja
za 3x² + 7x + 1, pri x = 5 za 111.
trditev: MAT-SS-1/algebrski-izrazi#naloga2-odgovor
besedilo: »Odgovor: prostornina kvadra je $(x^3 - 4x)\,\text{cm}^3$, površina $(6x^2 - 8)\,\text{cm}^2$, prostornina kocke je večja za $(3x^2 + 7x + 1)\,\text{cm}^3$, pri $x = 5$ za $111\,\text{cm}^3$.« -/
theorem naloga2_odgovor :
    (∀ x : ℝ, 2 < x → volume.real (kvader 0 x 0 (x + 2) 0 (x - 2)) = x ^ 3 - 4 * x ∧
      2 * (volume.real (pravokotnik 0 x 0 (x + 2)) + volume.real (pravokotnik 0 x 0 (x - 2)) +
        volume.real (pravokotnik 0 (x + 2) 0 (x - 2))) = 6 * x ^ 2 - 8 ∧
      volume.real (kvader 0 (x + 1) 0 (x + 1) 0 (x + 1)) - volume.real (kvader 0 x 0 (x + 2) 0 (x - 2)) =
        3 * x ^ 2 + 7 * x + 1) ∧
    volume.real (kvader 0 (5 + 1) 0 (5 + 1) 0 (5 + 1)) - volume.real (kvader 0 5 0 (5 + 2) 0 (5 - 2)) = 111 := by
  have key : ∀ x : ℝ, 2 < x →
      volume.real (kvader 0 (x + 1) 0 (x + 1) 0 (x + 1)) - volume.real (kvader 0 x 0 (x + 2) 0 (x - 2)) =
        3 * x ^ 2 + 7 * x + 1 := fun x hx => by
    obtain ⟨h1, h2, h3⟩ := naloga2c_razlika x hx
    rw [h1, h2, h3]
  refine ⟨fun x hx => ⟨?_, ?_, key x hx⟩, by rw [key 5 (by norm_num)]; norm_num⟩
  · obtain ⟨h1, h2, h3⟩ := naloga2a_kvader x hx
    rw [h1, h2, h3]
  · obtain ⟨h1, h2, h3⟩ := naloga2b_povrsina x hx
    rw [h1, h2, h3]
/-- Predpostavka trditve `naloga2_odgovor` se da izpolniti (x = 5). -/
example := naloga2_odgovor.1 5 (by norm_num)

/-! ## Ustna vprašanja -/

/-- Ustno vprašanje 1: kvadrat s stranico a + b (a, b ≥ 0) z enim navpičnim in enim vodoravnim rezom razpade na štiri
dele brez skupnih točk: kvadrata s ploščinama a² in b² ter dva pravokotnika s ploščino ab.
trditev: MAT-SS-1/algebrski-izrazi#ustno1-razrez
besedilo: »Geometrijsko kvadrat s stranico $a + b$ razpade na kvadrata s ploščinama $a^2$ in $b^2$ ter na dva pravokotnika s ploščino $ab$.« -/
theorem ustno1_razrez (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    (pravokotnik 0 (a + b) 0 (a + b) = pravokotnik 0 a 0 a ∪ pravokotnik a (a + b) 0 a ∪
      pravokotnik 0 a a (a + b) ∪ pravokotnik a (a + b) a (a + b) ∧
    [pravokotnik 0 a 0 a, pravokotnik a (a + b) 0 a, pravokotnik 0 a a (a + b),
      pravokotnik a (a + b) a (a + b)].Pairwise Disjoint) ∧
    volume.real (pravokotnik 0 a 0 a) = a ^ 2 ∧ volume.real (pravokotnik a (a + b) a (a + b)) = b ^ 2 ∧
    volume.real (pravokotnik a (a + b) 0 a) = a * b ∧ volume.real (pravokotnik 0 a a (a + b)) = a * b := by
  refine ⟨razrez a b ha hb, ?_⟩
  rw [ploscina ha ha, ploscina (by linarith) (by linarith), ploscina (by linarith) ha, ploscina ha (by linarith)]
  refine ⟨by ring, by ring, by ring, by ring⟩
/-- Predpostavki trditve `ustno1_razrez` se dasta izpolniti (pekač 20 + 5). -/
example := ustno1_razrez 20 5 (by norm_num) (by norm_num)

/-! ## Drugače -/

/-- Drugače, korak 1: (2x − 5)² je kvadrat razlike (a − b)² s členoma a = 2x in b = 5, zato je enak a² − 2ab + b².
trditev: MAT-SS-1/algebrski-izrazi#drugace-clena
besedilo: »Prepoznam kvadrat razlike $(a - b)^2$ in določim člena: $a = 2x$, $b = 5$.« -/
theorem drugace_clena (x a b : ℝ) (ha : a = 2 * x) (hb : b = 5) :
    (2 * x - 5) ^ 2 = (a - b) ^ 2 ∧ (2 * x - 5) ^ 2 = a ^ 2 - 2 * a * b + b ^ 2 := by
  subst ha hb
  constructor <;> ring
/-- Predpostavki trditve `drugace_clena` se dasta izpolniti (x = 3, a = 6, b = 5). -/
example := drugace_clena 3 6 5 (by norm_num) rfl

/-- Drugače, korak 2: (2x)² = 2²·x² = 4x² (ne 2x²).
trditev: MAT-SS-1/algebrski-izrazi#drugace-prvi-clen
besedilo: »Kvadriram prvi člen: $(2x)^2 = 4x^2$.« -/
theorem drugace_prvi_clen (x : ℝ) : (2 * x) ^ 2 = 2 ^ 2 * x ^ 2 ∧ (2 * x) ^ 2 = 4 * x ^ 2 := by
  constructor <;> ring

/-- Drugače, korak 3: dvakratni zmnožek −2·2x·5 je −20x; to je ravno razlika med (2x − 5)² in kvadratoma (2x)² + 5².
trditev: MAT-SS-1/algebrski-izrazi#drugace-srednji-clen
besedilo: »Dvakratni zmnožek obeh členov, predznak minus: $-2 \cdot 2x \cdot 5 = -20x$.« -/
theorem drugace_srednji_clen (x : ℝ) : -2 * (2 * x) * 5 = -20 * x ∧
    (2 * x - 5) ^ 2 - ((2 * x) ^ 2 + 5 ^ 2) = -20 * x := by
  constructor <;> ring

/-- Drugače, korak 4: kvadrat drugega člena je 5² = 25, enako (−5)²; kvadrat neničelnega člena je vedno pozitiven.
trditev: MAT-SS-1/algebrski-izrazi#drugace-drugi-clen
besedilo: »Kvadriram drugi člen (predznak je vedno plus): $5^2 = 25$.« -/
theorem drugace_drugi_clen : (5 : ℝ) ^ 2 = 25 ∧ (-5 : ℝ) ^ 2 = 25 ∧ ∀ b : ℝ, b ≠ 0 → 0 < b ^ 2 ∧ 0 < (-b) ^ 2 :=
  ⟨by norm_num, by norm_num, fun _ hb => ⟨by positivity, by rw [neg_sq]; positivity⟩⟩
/-- Predpostavka trditve `drugace_drugi_clen` se da izpolniti (b = 5). -/
example := drugace_drugi_clen.2.2 5 (by norm_num)

/-- Drugače (korak za korakom): (2x)² = 4x², −2·2x·5 = −20x, 5² = 25, (2x − 5)² = 4x² − 20x + 25.
trditev: MAT-SS-1/algebrski-izrazi#drugace-2x-5
besedilo: »2. Kvadriram prvi člen: $(2x)^2 = 4x^2$. 3. Dvakratni zmnožek obeh členov, predznak minus: $-2 \cdot 2x \cdot 5 = -20x$. 4. Kvadriram drugi člen (predznak je vedno plus): $5^2 = 25$. 5. Sestavim vse tri člene: $4x^2 - 20x + 25$.« -/
theorem drugace_2x_5 (x : ℝ) : (2 * x) ^ 2 = 4 * x ^ 2 ∧ -2 * (2 * x) * 5 = -20 * x ∧ (5 : ℝ) ^ 2 = 25 ∧
    (2 * x - 5) ^ 2 = 4 * x ^ 2 - 20 * x + 25 := by
  refine ⟨by ring, by ring, by norm_num, ?_⟩
  calc (2 * x - 5) ^ 2 = (2 * x) ^ 2 - 2 * (2 * x) * 5 + 5 ^ 2 := kvadrat_razlike (2 * x) 5
    _ = 4 * x ^ 2 - 20 * x + 25 := by ring

/-- Drugače, korak 6: preizkus pri x = 3: (6 − 5)² = 1 in 36 − 60 + 25 = 1.
trditev: MAT-SS-1/algebrski-izrazi#drugace-preizkus
besedilo: »Preizkus pri $x = 3$: $(6 - 5)^2 = 1$ in $36 - 60 + 25 = 1$.« -/
theorem drugace_preizkus : (2 * 3 - 5 : ℝ) ^ 2 = 1 ∧ (4 * 3 ^ 2 - 20 * 3 + 25 : ℝ) = 36 - 60 + 25 ∧
    (36 - 60 + 25 : ℝ) = 1 := by
  norm_num

/-- Drugače: (x − 1)³ = x³ − 3x² + 3x − 1 (1ᵏ = 1); preizkus pri x = 2: (2 − 1)³ = 1 in 8 − 12 + 6 − 1 = 1.
trditev: MAT-SS-1/algebrski-izrazi#drugace-kub
besedilo: »Dobimo $x^3 - 3x^2 + 3x - 1$. Preizkus pri $x = 2$: leva stran je $(2 - 1)^3 = 1$, desna pa $8 - 12 + 6 - 1 = 1$.« -/
theorem drugace_kub : (∀ x : ℝ, (x - 1) ^ 3 = x ^ 3 - 3 * x ^ 2 + 3 * x - 1) ∧ (∀ k : ℕ, (1 : ℝ) ^ k = 1) ∧
    (2 - 1 : ℝ) ^ 3 = 1 ∧ (8 - 12 + 6 - 1 : ℝ) = 1 ∧ (2 : ℝ) ^ 3 - 3 * 2 ^ 2 + 3 * 2 - 1 = 8 - 12 + 6 - 1 := by
  exact ⟨fun x => by ring, fun k => one_pow k, by norm_num, by norm_num, by norm_num⟩

/-- Drugače (zgodba): pekač 30 → 40 cm: 900 + 300 + 300 + 100 = 1600 = 40², povečanje 700 cm², ne 100;
splošno novo dno a² + 2ab + b².
trditev: MAT-SS-1/algebrski-izrazi#zgodba
besedilo: »Marko sešteje: $900 + 300 + 300 + 100 = 1600$. Dno se ni povečalo za $100\,\text{cm}^2$, ampak za $700\,\text{cm}^2$.« -/
theorem zgodba : (30 : ℝ) ^ 2 = 900 ∧ (30 * 10 : ℝ) = 300 ∧ (10 * 10 : ℝ) = 100 ∧
    (900 + 300 + 300 + 100 : ℝ) = 1600 ∧ (40 : ℝ) ^ 2 = 1600 ∧ (1600 : ℝ) - 900 = 700 ∧ (700 : ℝ) ≠ 100 := by
  norm_num

/-- Drugače (zgodba): novo dno s stranico a + b sestavljajo staro dno a², trakova 2ab in kotiček b²; brez trakov je
rezultat premajhen: za a, b > 0 je (a + b)² ≠ a² + b².
trditev: MAT-SS-1/algebrski-izrazi#zgodba-crke
besedilo: »Stari pekač ima stranico $a$, podaljšek je $b$. Novo dno je $a^2$ (staro dno), $2ab$ (oba trakova) in $b^2$ (kotiček). Trakova sta tista, ki ju Marko skoraj pozabi. Prav tako ju pozabi, kdor napačno napiše $(a + b)^2 = a^2 + b^2$« -/
theorem zgodba_crke (a b : ℝ) (ha : 0 < a) (hb : 0 < b) :
    volume.real (pravokotnik 0 (a + b) 0 (a + b)) = volume.real (pravokotnik 0 a 0 a) +
      (volume.real (pravokotnik a (a + b) 0 a) + volume.real (pravokotnik 0 a a (a + b))) +
      volume.real (pravokotnik a (a + b) a (a + b)) ∧
    volume.real (pravokotnik 0 a 0 a) = a ^ 2 ∧
    volume.real (pravokotnik a (a + b) 0 a) + volume.real (pravokotnik 0 a a (a + b)) = 2 * a * b ∧
    volume.real (pravokotnik a (a + b) a (a + b)) = b ^ 2 ∧ (a + b) ^ 2 ≠ a ^ 2 + b ^ 2 := by
  obtain ⟨-, h1, h2, h3, h4⟩ := ustno1_razrez a b ha.le hb.le
  rw [h1, h2, h3, h4, ploscina (by linarith) (by linarith)]
  refine ⟨by ring, rfl, by ring, rfl, ?_⟩
  nlinarith [mul_pos ha hb]
/-- Predpostavki trditve `zgodba_crke` se dasta izpolniti (a = 30, b = 10). -/
example := zgodba_crke 30 10 (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Preveri se 1: kos torte s stranico x + 3: deli x·x, x·3, 3·x, 3·3, skupaj x² + 6x + 9; napačni razrezi
x² + 9, x² + 3x + 9 in x² + 6 + 6 + 9 niso (x + 3)² (protiprimer x = 1).
trditev: MAT-SS-1/algebrski-izrazi#preveri1
besedilo: »Deli so kvadrat $x \cdot x$, dva pravokotnika $x \cdot 3$ in kvadratek $3 \cdot 3$. Skupaj $(x + 3)^2 = x^2 + 6x + 9$.« -/
theorem preveri1 (x : ℝ) : (x + 3) ^ 2 = x * x + x * 3 + 3 * x + 3 * 3 ∧ (x + 3) ^ 2 = x ^ 2 + 6 * x + 9 := by
  constructor <;> ring

/-- Preveri se 1, napačni odgovori: (x + 3)² ni x² + 9, ni x² + 3x + 9 in ni x² + 6 + 6 + 9 (pri x = 1).
pomozno – povratne informacije kviza 1 napake le opišejo, protiprimera (x = 1) ne navedejo -/
theorem preveri1_napacni : (¬ ∀ x : ℝ, (x + 3) ^ 2 = x ^ 2 + 9) ∧ (¬ ∀ x : ℝ, (x + 3) ^ 2 = x ^ 2 + 3 * x + 9) ∧
    (¬ ∀ x : ℝ, (x + 3) ^ 2 = x ^ 2 + 6 + 6 + 9) :=
  ⟨fun h => by have := h 1; norm_num at this, fun h => by have := h 1; norm_num at this,
    fun h => by have := h 1; norm_num at this⟩

/-- Preveri se 1, povratna informacija: x² + 9 ni (x + 3)²; ob dveh robovih kvadrata s stranico x + 3 ostaneta še
pravokotnika s ploščino 3x.
trditev: MAT-SS-1/algebrski-izrazi#preveri1-dva-manjkata
besedilo: »Zdi se, da je $(x + 3)^2 = x^2 + 9$, a ob dveh robovih ostaneta še dva pravokotnika.« -/
theorem preveri1_dva_manjkata (x : ℝ) (hx : 0 < x) : (x + 3) ^ 2 ≠ x ^ 2 + 9 ∧
    volume.real (pravokotnik x (x + 3) 0 x) = 3 * x ∧ volume.real (pravokotnik 0 x x (x + 3)) = 3 * x ∧
    (x + 3) ^ 2 = x ^ 2 + 9 + 3 * x + 3 * x := by
  rw [ploscina (by linarith) hx.le, ploscina hx.le (by linarith)]
  exact ⟨by nlinarith, by ring, by ring, by ring⟩
/-- Predpostavka trditve `preveri1_dva_manjkata` se da izpolniti (x = 1). -/
example := preveri1_dva_manjkata 1 (by norm_num)

/-- Preveri se 1, povratna informacija: pravokotnika 3x sta dva, zato je srednji člen 2·3x = 6x; z enim samim
(x² + 3x + 9) za x > 0 ne dobimo (x + 3)².
trditev: MAT-SS-1/algebrski-izrazi#preveri1-srednji-clen
besedilo: »Pravokotnika sta dva, eden ob desnem in eden ob spodnjem robu, zato je srednji člen $2 \cdot 3x = 6x$.« -/
theorem preveri1_srednji_clen (x : ℝ) (hx : 0 < x) :
    volume.real (pravokotnik x (x + 3) 0 x) + volume.real (pravokotnik 0 x x (x + 3)) = 2 * (3 * x) ∧
    2 * (3 * x) = 6 * x ∧ (x + 3) ^ 2 = x ^ 2 + 6 * x + 9 ∧ (x + 3) ^ 2 ≠ x ^ 2 + 3 * x + 9 := by
  obtain ⟨-, h1, h2, -⟩ := preveri1_dva_manjkata x hx
  rw [h1, h2]
  exact ⟨by ring, by ring, by ring, by nlinarith⟩
/-- Predpostavka trditve `preveri1_srednji_clen` se da izpolniti (x = 1). -/
example := preveri1_srednji_clen 1 (by norm_num)

/-- Preveri se 2: 98² = (100 − 2)² = 10000 − 400 + 4 = 9604; napačne 9996, 10004, 9600 niso 98²;
98² < 10000.
trditev: MAT-SS-1/algebrski-izrazi#preveri2
besedilo: »$(100 - 2)^2 = 10\,000 - 400 + 4 = 9604$.« -/
theorem preveri2 : (98 : ℝ) ^ 2 = 9604 ∧ (98 : ℝ) ^ 2 ≠ 9996 ∧ (98 : ℝ) ^ 2 ≠ 10004 ∧
    (98 : ℝ) ^ 2 ≠ 9600 ∧ (98 : ℝ) ^ 2 < 10000 := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num, by norm_num⟩
  calc (98 : ℝ) ^ 2 = (100 - 2) ^ 2 := by norm_num
    _ = 10000 - 400 + 4 := by norm_num
    _ = 9604 := by norm_num

/-- Preveri se 2, povratna informacija: 100² + 2² = 10004, a 98 < 100 da 98² < 100² = 10000, zato 10004 ni 98².
trditev: MAT-SS-1/algebrski-izrazi#preveri2-prevelik
besedilo: »To je $100^2 + 2^2$. Ker je $98 < 100$, mora biti $98^2$ manj kot $10\,000$.« -/
theorem preveri2_prevelik : (100 : ℝ) ^ 2 + 2 ^ 2 = 10004 ∧ (98 : ℝ) < 100 ∧ (98 : ℝ) ^ 2 < 100 ^ 2 ∧
    (100 : ℝ) ^ 2 = 10000 ∧ (98 : ℝ) ^ 2 ≠ 10004 := by
  norm_num

/-- Preveri se 2, povratna informacija: 100² − 400 = 9600 ni 98²; manjka še kvadrat drugega člena 2² = 4.
trditev: MAT-SS-1/algebrski-izrazi#preveri2-manjka-4
besedilo: »Pravilno si odštel $400$, pozabil pa si prišteti kvadrat drugega člena $2^2 = 4$.« -/
theorem preveri2_manjka_4 : (100 : ℝ) ^ 2 - 400 = 9600 ∧ (2 : ℝ) ^ 2 = 4 ∧ (98 : ℝ) ^ 2 = 100 ^ 2 - 400 + 2 ^ 2 ∧
    (98 : ℝ) ^ 2 ≠ 9600 := by
  norm_num

/-- Preveri se 3: (−4)² = (−4)·(−4) = 16, zato (x − 4)² = x² − 8x + 16 (ne x² − 8x − 16 ne (x + 4)²);
(x − 4)(x + 4) = x² − 16.
trditev: MAT-SS-1/algebrski-izrazi#preveri3
besedilo: »Zmnožek dveh negativnih števil je pozitiven, zato $(x - 4)^2 = x^2 - 8x + 16$.« -/
theorem preveri3 : (-4 : ℝ) ^ 2 = (-4) * (-4) ∧ (-4 : ℝ) * (-4) = 16 ∧
    (∀ x : ℝ, (x - 4) ^ 2 = x ^ 2 - 8 * x + 16) ∧ (¬ ∀ x : ℝ, (x - 4) ^ 2 = x ^ 2 - 8 * x - 16) ∧
    (¬ ∀ x : ℝ, (x - 4) ^ 2 = (x + 4) ^ 2) ∧ (∀ x : ℝ, (x - 4) * (x + 4) = x ^ 2 - 16) := by
  refine ⟨by norm_num, by norm_num, fun x => by ring, fun h => ?_, fun h => ?_, fun x => by ring⟩
  · have := h 0; norm_num at this
  · have := h 1; norm_num at this

/-- Preveri se 3, povratna informacija: (x − 4)(x + 4) = x² − 16 ima zadnji člen −16 < 0, (x − 4)² pa zadnji člen 16; izraza
se ujemata le pri x = 4.
trditev: MAT-SS-1/algebrski-izrazi#preveri3-zmnozek
besedilo: »Zmnožek vsote in razlike je $(x - 4)(x + 4) = x^2 - 16$, tam je zadnji člen negativen.« -/
theorem preveri3_zmnozek : (∀ x : ℝ, (x - 4) * (x + 4) = x ^ 2 - 16) ∧
    ((X - 4) * (X + 4) : ℝ[X]).coeff 0 = -16 ∧ (-16 : ℝ) < 0 ∧ ((X - 4) ^ 2 : ℝ[X]).coeff 0 = 16 ∧
    ∀ x : ℝ, (x - 4) ^ 2 = (x - 4) * (x + 4) ↔ x = 4 := by
  refine ⟨fun x => by ring, ?_, by norm_num, ?_, fun x => ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩⟩
  · rw [Polynomial.coeff_zero_eq_eval_zero]; norm_num
  · rw [Polynomial.coeff_zero_eq_eval_zero]; norm_num

/-- Preveri se 4: 9x² − 12x + 4 = (3x − 2)² = 9x² − 2·3x·2 + 4; ni (9x − 2)², (3x + 2)² ali (3x − 4)²
(slednji je 9x² − 24x + 16).
trditev: MAT-SS-1/algebrski-izrazi#preveri4
besedilo: »$(3x - 2)^2 = 9x^2 - 2 \cdot 3x \cdot 2 + 4 = 9x^2 - 12x + 4$.« -/
theorem preveri4 : (∀ x : ℝ, (3 * x - 2) ^ 2 = 9 * x ^ 2 - 2 * (3 * x) * 2 + 4) ∧
    (∀ x : ℝ, 9 * x ^ 2 - 2 * (3 * x) * 2 + 4 = 9 * x ^ 2 - 12 * x + 4) ∧
    (¬ ∀ x : ℝ, (9 * x - 2) ^ 2 = 9 * x ^ 2 - 12 * x + 4) ∧
    (¬ ∀ x : ℝ, (3 * x + 2) ^ 2 = 9 * x ^ 2 - 12 * x + 4) ∧
    (¬ ∀ x : ℝ, (3 * x - 4) ^ 2 = 9 * x ^ 2 - 12 * x + 4) ∧
    (∀ x : ℝ, (3 * x - 4) ^ 2 = 9 * x ^ 2 - 24 * x + 16) := by
  refine ⟨fun x => by ring, fun x => by ring, fun h => ?_, fun h => ?_, fun h => ?_, fun x => by ring⟩
  · have := h 1; norm_num at this
  · have := h 1; norm_num at this
  · have := h 0; norm_num at this

/-- Preveri se 5: (n + 1)³ − n³ = 3n² + 3n + 1 (ne 1, ne 3n² + 1); pri n = 2: 12 + 6 + 1 = 19 = 27 − 8.
trditev: MAT-SS-1/algebrski-izrazi#preveri5
besedilo: »Dodati moraš $(n + 1)^3 - n^3 = 3n^2 + 3n + 1$: tri plošče $n \cdot n$, tri palčke dolžine $n$ in eno kocko v kotu. Pri $n = 2$ je to $12 + 6 + 1 = 19$, res $27 - 8 = 19$.« -/
theorem preveri5 : (∀ n : ℝ, (n + 1) ^ 3 - n ^ 3 = 3 * n ^ 2 + 3 * n + 1) ∧
    (¬ ∀ n : ℝ, (n + 1) ^ 3 = n ^ 3 + 1) ∧ (¬ ∀ n : ℝ, (n + 1) ^ 3 - n ^ 3 = 3 * n ^ 2 + 1) ∧
    (3 * 2 ^ 2 + 3 * 2 + 1 : ℝ) = 12 + 6 + 1 ∧ (12 + 6 + 1 : ℝ) = 19 ∧ (27 - 8 : ℝ) = 19 ∧
    (2 + 1 : ℝ) ^ 3 - 2 ^ 3 = 27 - 8 := by
  refine ⟨fun n => by ring, fun h => ?_, fun h => ?_, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · have := h 1; norm_num at this
  · have := h 1; norm_num at this

/-- Preveri se 5, povratna informacija: odgovor 1 bi veljal, če bi bilo (n + 1)³ = n³ + 1, a kub vsote ima še srednja
člena 3n² in 3n; za n ≥ 1 kock na rob enakost ne velja.
trditev: MAT-SS-1/algebrski-izrazi#preveri5-ena
besedilo: »To bi veljalo, če bi bilo $(n + 1)^3 = n^3 + 1$. Kub vsote ima še dva srednja člena.« -/
theorem preveri5_ena (n : ℕ) (hn : 1 ≤ n) : ((n + 1) ^ 3 - n ^ 3 = 1 ↔ (n + 1) ^ 3 = n ^ 3 + 1) ∧
    (n + 1) ^ 3 = n ^ 3 + 3 * n ^ 2 + 3 * n + 1 ∧ (n + 1) ^ 3 ≠ n ^ 3 + 1 := by
  have h : (n + 1) ^ 3 = n ^ 3 + 3 * n ^ 2 + 3 * n + 1 := by ring
  refine ⟨by omega, h, ?_⟩
  have : 0 < 3 * n ^ 2 := by positivity
  omega
/-- Predpostavka trditve `preveri5_ena` se da izpolniti (n = 2). -/
example := preveri5_ena 2 (by norm_num)

/-- Preveri se 5, povratna informacija: 3n² + 1 šteje tri plošče in kocko, manjkajo tri palčke: člen 3ab² da pri a = n in
b = 1 še 3n; za n ≥ 1 zato 3n² + 1 ni prava razlika.
trditev: MAT-SS-1/algebrski-izrazi#preveri5-palcke
besedilo: »Dodal si tri plošče, pozabil pa tri palčke. Člen $3ab^2$ da pri $b = 1$ še $3n$.« -/
theorem preveri5_palcke (n : ℕ) (hn : 1 ≤ n) : 3 * n * 1 ^ 2 = 3 * n ∧
    (n + 1) ^ 3 - n ^ 3 = (3 * n ^ 2 + 1) + 3 * n ∧ (n + 1) ^ 3 - n ^ 3 ≠ 3 * n ^ 2 + 1 := by
  have h : (n + 1) ^ 3 = n ^ 3 + ((3 * n ^ 2 + 1) + 3 * n) := by ring
  rw [h, Nat.add_sub_cancel_left]
  exact ⟨by ring, rfl, by omega⟩
/-- Predpostavka trditve `preveri5_palcke` se da izpolniti (n = 2). -/
example := preveri5_palcke 2 (by norm_num)

/-- Preveri se 6: 103·97 = (100 + 3)(100 − 3) = 100² − 3² = 10000 − 9 = 9991; ni 10009 ne 9997.
trditev: MAT-SS-1/algebrski-izrazi#preveri6
besedilo: »$(100 + 3)(100 - 3) = 100^2 - 3^2 = 10\,000 - 9 = 9991$.« -/
theorem preveri6 : (103 * 97 : ℝ) = 9991 ∧ (103 * 97 : ℝ) ≠ 10009 ∧ (103 * 97 : ℝ) ≠ 9997 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  calc (103 * 97 : ℝ) = (100 + 3) * (100 - 3) := by norm_num
    _ = 100 ^ 2 - 3 ^ 2 := by ring
    _ = 10000 - 9 := by norm_num
    _ = 9991 := by norm_num

/-- Preveri se 6, povratna informacija: 100² − 3 = 9997 ni 103·97; drugi člen je treba kvadrirati, 3² = 9 in 100² − 9 = 9991.
trditev: MAT-SS-1/algebrski-izrazi#preveri6-brez-kvadrata
besedilo: »Odštel si $3$ namesto $3^2 = 9$. Drugi člen moraš kvadrirati.« -/
theorem preveri6_brez_kvadrata : (100 : ℝ) ^ 2 - 3 = 9997 ∧ (3 : ℝ) ^ 2 = 9 ∧ (103 * 97 : ℝ) = 100 ^ 2 - 3 ^ 2 ∧
    (100 : ℝ) ^ 2 - 3 ^ 2 = 9991 ∧ (103 * 97 : ℝ) ≠ 9997 := by
  norm_num

/-! ## RACUN -/

/-- Blok RACUN: vse vrstice enako in vrednost.
pomozno – zbirka vrednosti iz skritega bloka RACUN -/
theorem racun :
    (∀ x : ℝ, (2*x^2-3*x+5)-(x^2+4*x-7) = x^2-7*x+12) ∧ ((2:ℝ)^2-7*2+12 = 2) ∧
    (∀ x : ℝ, (3*x-2)*(2*x+5)-(x-4)*(x+4) = 5*x^2+11*x+6) ∧
    (∀ x : ℝ, x^3-(x-2)^3 = 6*x^2-12*x+8) ∧ ((6:ℝ)*10^2-12*10+8 = 488) ∧
    (∀ x : ℝ, (x+2)^3 = x^3+6*x^2+12*x+8) ∧ (∀ x : ℝ, x*(x+3)^2 = x^3+6*x^2+9*x) ∧
    (∀ x : ℝ, (x+2)^3-x*(x+3)^2 = 3*x+8) ∧ ((3:ℝ)^3-1*4^2 = 11) ∧
    (∀ x : ℝ, x*(x+2)*(x-2) = x^3-4*x) ∧
    (∀ x : ℝ, 2*(x*(x+2)+x*(x-2)+(x+2)*(x-2)) = 6*x^2-8) ∧
    (∀ x : ℝ, (x+1)^3-(x^3-4*x) = 3*x^2+7*x+1) ∧ ((6:ℝ)^3-5*7*3 = 111) ∧
    ((3:ℝ)*5^2+7*5+1 = 111) ∧ ((98:ℝ)^2 = 9604) ∧ ((103:ℝ)*97 = 9991) := by
  refine ⟨fun x => by ring, by norm_num, fun x => by ring, fun x => by ring, by norm_num,
    fun x => by ring, fun x => by ring, fun x => by ring, by norm_num, fun x => by ring,
    fun x => by ring, fun x => by ring, by norm_num, by norm_num, by norm_num, by norm_num⟩

end Evklid.Lekcije.MAT_SS_1.AlgebrskiIzrazi
