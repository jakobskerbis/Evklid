/-
vir: content/lessons/KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti.md
sha256: 3435eb0b056226a88c8164e76d9d6238b237a5391fd7534869df612f2caa2354
Model: stanje elektrona v lupini n je četverica kvantnih števil: `orb n` je množica parov (l, m_l) z 0 ≤ l ≤ n − 1 in −l ≤ m_l ≤ l (orbitale),
`stanja n` pa množica trojic (l, m_l, m_s) z m_s = ±1/2. Paulijevo načelo je predpostavka, da je preslikava elektronov v stanja injektivna;
»največ N elektronov« pomeni, da je N največje število, za katero taka preslikava obstaja. Konfiguracija osnovnega stanja `osnovno Z`
nastane po pravilu polnjenja podlupin v vrstnem redu 1s, 2s, 2p, 3s, 3p, 4s, 3d, 4p (izjemi Cr in Cu nista zajeti, na izreke ne vplivata); notranji elektroni so tisti, ki niso v zunanji lupini,
Z_ef = Z − (število notranjih). Paulingova lestvica: D_AB = (D_AA + D_BB)/2 + 96,5·(χ_A − χ_B)² (empirični zakon v predpostavki). Energije
so v kJ/mol, pri fotonu v J; konstante N_A, h, c so iz lekcije, osnovni naboj 1,602·10⁻¹⁹ C ni v lekciji. »≈« so meje na zapisana mesta.
Ni v Leanu: izmerjene ionizacijske energije, energije vezi in elektronegativnosti (podatki), smer trendov po periodi in skupini, zarezi pri
boru in kisiku ter odboj elektronov (izkustvo), da skok ionizacijske energije pomeni notranjo lupino, valovna slika elektrona in struna,
poimenovanje podlupin s črkami, vloga posameznega kvantnega števila, ultravijolična svetloba, zgodba o Nejcu in Ani razen števil.
-/
module

public import Mathlib

@[expose] public section

namespace Evklid.Lekcije.KEM_TEK_SS.ZgradbaAtomaInPeriodneLastnosti

/-- Orbitale lupine n: pari (l, m_l). -/
def orb (n : ℕ) : Finset (Σ _ : ℕ, ℤ) := (Finset.range n).sigma fun l => Finset.Icc (-(l : ℤ)) l

/-- Vrednosti spinskega kvantnega števila. -/
def spin : Finset ℚ := {1 / 2, -1 / 2}

/-- Stanja elektrona v lupini n: (l, m_l) in m_s. -/
def stanja (n : ℕ) : Finset ((Σ _ : ℕ, ℤ) × ℚ) := orb n ×ˢ spin

/-- N je največje število elektronov, ki jih lahko razporedimo v stanja iz S, ne da bi bila dva v istem stanju. -/
def Najvec {α : Type} (S : Finset α) (N : ℕ) : Prop :=
  IsGreatest {k | ∃ f : Fin k → α, Function.Injective f ∧ ∀ i, f i ∈ S} N

/-- Vrste podlupin. -/
inductive Pod | s | p | d
  deriving DecidableEq

/-- Stransko kvantno število podlupine. -/
def Pod.l : Pod → ℕ | .s => 0 | .p => 1 | .d => 2

/-- Vrstni red polnjenja. -/
def vrstniRed : List (ℕ × Pod) := [(1, .s), (2, .s), (2, .p), (3, .s), (3, .p), (4, .s), (3, .d), (4, .p)]

/-- Polnjenje: vsaka podlupina po vrsti dobi največ 2(2l + 1) elektronov. -/
def polni : List (ℕ × Pod) → ℕ → List (ℕ × Pod × ℕ)
  | [], _ => []
  | x :: l, k => if k = 0 then [] else (x.1, x.2, min k (2 * (2 * x.2.l + 1))) :: polni l (k - 2 * (2 * x.2.l + 1))

/-- Osnovno stanje s k elektroni (do 36) po pravilu polnjenja; izjemi Cr in Cu nista zajeti (na izreke ne vplivata). -/
def osnovno (k : ℕ) : List (ℕ × Pod × ℕ) := polni vrstniRed k

/-- Število elektronov v lupini n. -/
def vLupini (n k : ℕ) : ℕ := (((osnovno k).filter fun x => x.1 = n).map fun x => x.2.2).sum

/-- Zunanja lupina. -/
def zunanja (k : ℕ) : ℕ := ((osnovno k).map fun x => x.1).foldr max 0

/-- Valenčni elektroni: elektroni v zunanji lupini. -/
def valencni (k : ℕ) : ℕ := vLupini (zunanja k) k

/-- Notranji elektroni. -/
def notranji (k : ℕ) : ℕ := k - valencni k

/-- Skupina elementa iz prvih treh period iz števila valenčnih elektronov. -/
def skupina (Z : ℕ) : ℕ := if Z = 2 then 18 else if valencni Z ≤ 2 then valencni Z else valencni Z + 10

/-- pomozno -/
theorem kart_ml (l : ℕ) : (Finset.Icc (-(l : ℤ)) l).card = 2 * l + 1 := by rw [Int.card_Icc]; omega

/-- pomozno -/
theorem kart_orb (n : ℕ) : (orb n).card = n ^ 2 := by
  rw [orb, Finset.card_sigma]
  simp only [kart_ml]
  induction n with
  | zero => rfl
  | succ n ih => rw [Finset.sum_range_succ, ih]; ring

/-- pomozno -/
theorem kart_spin : spin.card = 2 := Finset.card_pair (by norm_num)

/-- pomozno -/
theorem kart_stanja (n : ℕ) : (stanja n).card = 2 * n ^ 2 := by
  rw [stanja, Finset.card_product, kart_orb, kart_spin, mul_comm]

/-- pomozno -/
theorem najvec {α : Type} (S : Finset α) : Najvec S S.card := by
  refine ⟨⟨fun i => (S.equivFin.symm i : α), Subtype.val_injective.comp (Equiv.injective _), fun i => Subtype.coe_prop _⟩, ?_⟩
  rintro N ⟨f, hf, h⟩
  simpa using Finset.card_le_card_of_injOn (s := Finset.univ) f (fun i _ => h i) hf.injOn

/-- pomozno -/
theorem vOrbitali {n : ℕ} {o : Σ _ : ℕ, ℤ} (h : o ∈ orb n) : ((stanja n).filter fun s => s.1 = o).card = 2 := by
  have : (stanja n).filter (fun s => s.1 = o) = {o} ×ˢ spin := by
    ext ⟨a, b⟩
    simp only [stanja, Finset.mem_filter, Finset.mem_product, Finset.mem_singleton]
    constructor
    · rintro ⟨⟨-, q⟩, rfl⟩; exact ⟨rfl, q⟩
    · rintro ⟨rfl, q⟩; exact ⟨⟨h, q⟩, rfl⟩
  rw [this, Finset.card_product, kart_spin, Finset.card_singleton]

/-- pomozno -/
theorem vStanjih {n l : ℕ} {m : ℤ} {s : ℚ} : ((⟨l, m⟩, s) : (Σ _ : ℕ, ℤ) × ℚ) ∈ stanja n ↔
    l < n ∧ -(l : ℤ) ≤ m ∧ m ≤ l ∧ (s = 1 / 2 ∨ s = -1 / 2) := by
  simp [stanja, orb, spin, and_assoc]

/-! ## Razlaga 1: kvantna števila -/

/-- Med −l in l je 2l + 1 celih števil; za l = 0, 1, 2, 3 torej 1, 3, 5, 7.
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#orbitale-podlupin
besedilo: »Ker ima $m_l$ natanko $2l + 1$ vrednosti, ima podlupina $s$ eno orbitalo, $p$ tri, $d$ pet in $f$ sedem.« -/
theorem orbitale_podlupin (l : ℕ) : (Finset.Icc (-(l : ℤ)) l).card = 2 * l + 1 ∧ (Finset.Icc (-0 : ℤ) 0).card = 1 ∧
    (Finset.Icc (-1 : ℤ) 1).card = 3 ∧ (Finset.Icc (-2 : ℤ) 2).card = 5 ∧ (Finset.Icc (-3 : ℤ) 3).card = 7 :=
  ⟨kart_ml l, by decide, by decide, by decide, by decide⟩
/-- Iz Paulijevega načela: v vsaki orbitali sta največ dva elektrona; če sta dva, imata različna (nasprotna) spina.
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#pauli
besedilo: »V eni orbitali sta torej največ dva elektrona, z nasprotnima spinoma.« -/
theorem pauli {n : ℕ} {o : Σ _ : ℕ, ℤ} (h : o ∈ orb n) : Najvec ((stanja n).filter fun s => s.1 = o) 2 ∧
    ∀ f : Fin 2 → (Σ _ : ℕ, ℤ) × ℚ, Function.Injective f → (∀ i, f i ∈ (stanja n).filter fun s => s.1 = o) → (f 0).2 = -(f 1).2 := by
  refine ⟨by have := najvec ((stanja n).filter fun s => s.1 = o); rwa [vOrbitali h] at this, fun f hf hm => ?_⟩
  have a := Finset.mem_filter.1 (hm 0)
  have b := Finset.mem_filter.1 (hm 1)
  have a2 := (Finset.mem_product.1 a.1).2
  have b2 := (Finset.mem_product.1 b.1).2
  have ne : (f 0).2 ≠ (f 1).2 := fun e => absurd (hf (Prod.ext (a.2.trans b.2.symm) e)) (by decide)
  simp only [spin, Finset.mem_insert, Finset.mem_singleton] at a2 b2
  rcases a2 with p | p <;> rcases b2 with q | q <;> rw [p, q] at ne ⊢ <;> first | exact absurd rfl ne | norm_num
example := (pauli (n := 1) (o := ⟨0, 0⟩) (by decide)).2 (![(⟨0, 0⟩, 1 / 2), (⟨0, 0⟩, -1 / 2)])
  (by intro i j; fin_cases i <;> fin_cases j <;> norm_num) (by intro i; fin_cases i <;> simp [stanja, orb, spin])
/-- Število orbital v lupini n.
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#orbitale-lupine
besedilo: »$$N_\mathrm{orb} = n^2$$« -/
theorem orbitale_lupine (n : ℕ) : (orb n).card = n ^ 2 := kart_orb n
/-- V lupini n je največ 2n² elektronov (in toliko jih res gre vanjo).
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#kapaciteta-lupine
besedilo: »orbital in zato največ $2n^2$ elektronov.« -/
theorem kapaciteta_lupine (n : ℕ) : Najvec (stanja n) (2 * n ^ 2) := by have := najvec (stanja n); rwa [kart_stanja] at this
/-- Efektivni naboj natrija in klora; po 2. in 3. periodi (Li–Ne, Na–Ar) naraste z vsakim elementom za 1, zunanja lupina ostane ista.
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#efektivni-naboj
besedilo: »Pri natriju je $Z_\mathrm{ef} \approx 11 - 10 = 1$, pri kloru $Z_\mathrm{ef} \approx 17 - 10 = 7$. Po periodi $Z_\mathrm{ef}$ raste, lupina pa ostane ista.« -/
theorem efektivni_naboj : (notranji 11 = 10 ∧ 11 - notranji 11 = 1) ∧ (notranji 17 = 10 ∧ 17 - notranji 17 = 7) ∧
    ∀ Z ∈ Finset.Ico 3 10 ∪ Finset.Ico 11 18, Z + 1 - notranji (Z + 1) = Z - notranji Z + 1 ∧ zunanja (Z + 1) = zunanja Z := by decide
example := efektivni_naboj.2.2 11 (by decide)
/-- Število samskih elektronov v podlupini p; `f i` je število elektronov v orbitali i. -/
def samski (f : Fin 3 → Fin 3) : ℕ := (Finset.univ.filter fun i => f i = 1).card
/-- Hundovo pravilo (največ samskih elektronov): pri treh elektronih v p je v vsaki orbitali eden, pri štirih je natanko ena orbitala z
dvema; dušik in kisik imata v osnovnem stanju 2p³ in 2p⁴.
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#dusik-kisik
besedilo: »Dušik ima $2p^3$: po Hundovem pravilu je v vsaki od treh orbital $2p$ en elektron. Kisik ima $2p^4$, zato sta v eni orbitali dva elektrona.« -/
theorem dusik_kisik : (∀ f : Fin 3 → Fin 3, ∑ i, (f i : ℕ) = 3 → (∀ g : Fin 3 → Fin 3, ∑ i, (g i : ℕ) = 3 → samski g ≤ samski f) → ∀ i, f i = 1) ∧
    (∀ f : Fin 3 → Fin 3, ∑ i, (f i : ℕ) = 4 → (Finset.univ.filter fun i => f i = 2).Nonempty ∧
      ((∀ g : Fin 3 → Fin 3, ∑ i, (g i : ℕ) = 4 → samski g ≤ samski f) → (Finset.univ.filter fun i => f i = 2).card = 1)) ∧
    osnovno 7 = [(1, .s, 2), (2, .s, 2), (2, .p, 3)] ∧ osnovno 8 = [(1, .s, 2), (2, .s, 2), (2, .p, 4)] := by
  have k3 : ∀ f : Fin 3 → Fin 3, ∑ i, (f i : ℕ) = 3 → samski f = 3 → ∀ i, f i = 1 := by decide
  have k4 : ∀ f : Fin 3 → Fin 3, ∑ i, (f i : ℕ) = 4 → (Finset.univ.filter fun i => f i = 2).Nonempty ∧
      (2 ≤ samski f → (Finset.univ.filter fun i => f i = 2).card = 1) := by decide
  have m3 : ∀ f : Fin 3 → Fin 3, samski f ≤ 3 := by decide
  refine ⟨fun f h hm => k3 f h (le_antisymm (m3 f) ?_), fun f h => ⟨(k4 f h).1, fun hm => (k4 f h).2 ?_⟩, by decide, by decide⟩
  · exact le_trans (by decide) (hm (![1, 1, 1]) (by decide))
  · exact le_trans (by decide) (hm (![2, 1, 1]) (by decide))
example := dusik_kisik.1 (![1, 1, 1]) (by decide) (by decide)
example := (dusik_kisik.2.1 (![2, 1, 1]) (by decide)).2 (by decide)

/-! ## Razlaga 3: elektronegativnost -/

/-- Presežek energije vezi iz Paulingovega zakona: Δ = D_AB − povprečje je 96,5·(χ_A − χ_B)², torej nenegativen in 0 natanko pri enakih χ.
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#presezek
besedilo: »$$\Delta = D_\mathrm{AB} - \frac{D_\mathrm{AA} + D_\mathrm{BB}}{2}$$« -/
theorem presezek {DAB DAA DBB x y D : ℝ} (zakon : DAB = (DAA + DBB) / 2 + 96.5 * (x - y) ^ 2) (hD : D = 96.5 * (x - y) ^ 2) :
    D = DAB - (DAA + DBB) / 2 ∧ 0 ≤ D ∧ (D = 0 ↔ x = y) := by
  refine ⟨by linarith, by rw [hD]; positivity, ?_⟩
  rw [hD, mul_eq_zero, pow_eq_zero_iff two_ne_zero, sub_eq_zero]
  exact ⟨fun h => h.resolve_left (by norm_num), Or.inr⟩
example := presezek (DAB := 96.5) (DAA := 0) (DBB := 0) (x := 1) (y := 0) (D := 96.5) (by norm_num) (by norm_num)
/-- Razlika elektronegativnosti je koren iz presežka, deljenega s 96,5.
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#razlika-koren
besedilo: »$$|\chi_\mathrm{A} - \chi_\mathrm{B}| = \sqrt{\frac{\Delta}{96{,}5\,\mathrm{kJ/mol}}}\qquad (\Delta \ge 0)$$« -/
theorem razlika_koren {x y D : ℝ} (hD : D = 96.5 * (x - y) ^ 2) : |x - y| = √(D / 96.5) := by
  rw [hD, mul_div_cancel_left₀ _ (by norm_num), Real.sqrt_sq_eq_abs]
example := razlika_koren (x := 1) (y := 0) (D := 96.5) (by norm_num)
/-- 1 eV = 1,602·10⁻¹⁹ J na delec je 96,5 kJ na mol (na desetinko).
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#elektronvolt
besedilo: »Število $96{,}5\,\mathrm{kJ/mol}$ je $1\,\mathrm{eV}$ na delec, preračunano na mol.« -/
theorem elektronvolt : |1.602 * 10 ^ (-19 : ℤ) * (6.022 * 10 ^ 23) / 1000 - (96.5 : ℝ)| < 0.05 := by rw [abs_lt]; norm_num
/-- Premislek: fluor in klor imata Z_ef = 7, valenčne elektrone v lupinah 2 in 3.
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#fluor-klor
besedilo: »Oba imata $Z_\mathrm{ef} \approx 7$, ker notranji elektroni zasenčijo vse ostale protone. Fluorovi valenčni elektroni so v lupini $n = 2$, klorovi v $n = 3$.« -/
theorem fluor_klor : 9 - notranji 9 = 7 ∧ 17 - notranji 17 = 7 ∧ zunanja 9 = 2 ∧ zunanja 17 = 3 ∧ valencni 9 = 7 ∧ valencni 17 = 7 := by decide

/-! ## Primer 1: kapaciteta lupine -/

/-- Dovoljene vrednosti l, število orbital v podlupini l in največ elektronov v orbitali.
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#kapaciteta-obrazci
besedilo: »$l = 0, 1, \ldots, n - 1$; vsaka podlupina ima $2l + 1$ orbital; v orbitali sta največ 2 elektrona.« -/
theorem kapaciteta_obrazci (n : ℕ) : (orb n).image (fun o => o.1) = Finset.range n ∧ (∀ l < n, ((orb n).filter fun o => o.1 = l).card = 2 * l + 1) ∧
    ∀ o ∈ orb n, Najvec ((stanja n).filter fun s => s.1 = o) 2 := by
  refine ⟨?_, fun l hl => ?_, fun o ho => (pauli ho).1⟩
  · ext l
    simp only [orb, Finset.mem_image, Finset.mem_sigma]
    constructor
    · rintro ⟨o, ho, rfl⟩; exact ho.1
    · intro h; exact ⟨⟨l, 0⟩, ⟨h, by simp⟩, rfl⟩
  · rw [← kart_ml l, ← Finset.card_map ⟨fun m : ℤ => (⟨l, m⟩ : Σ _ : ℕ, ℤ), fun a b h => by simpa using h⟩]
    congr 1
    ext ⟨a, b⟩
    simp only [orb, Finset.mem_filter, Finset.mem_sigma, Finset.mem_range, Finset.mem_map]
    constructor
    · rintro ⟨⟨-, h⟩, rfl⟩; exact ⟨b, h, rfl⟩
    · rintro ⟨m, h, e⟩; cases e; exact ⟨⟨hl, h⟩, rfl⟩
example := (kapaciteta_obrazci 2).2.1 1 (by decide)
example := (kapaciteta_obrazci 2).2.2 ⟨1, 0⟩ (by decide)
/-- Primer 1: vrednosti l pri n = 4, štiri podlupine.
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#lupina4-podlupine
besedilo: »Za $n = 4$ je $l = 0, 1, 2, 3$, torej štiri podlupine: $4s$, $4p$, $4d$, $4f$.« -/
theorem lupina4_podlupine : (orb 4).image (fun o => o.1) = {0, 1, 2, 3} ∧ ((orb 4).image fun o => o.1).card = 4 := by decide
/-- Primer 1: število orbital po podlupinah.
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#lupina4-po-podlupinah
besedilo: »Število orbital po podlupinah je $1, 3, 5, 7$, ker ima $m_l$ po $2l + 1$ vrednosti.« -/
theorem lupina4_po_podlupinah : ((List.range 4).map fun l => ((orb 4).filter fun o => o.1 = l).card) = [1, 3, 5, 7] ∧
    ∀ l : ℕ, (Finset.Icc (-(l : ℤ)) l).card = 2 * l + 1 := ⟨by decide, kart_ml⟩
/-- Primer 1: skupno število orbital.
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#lupina4-orbitale
besedilo: »Skupaj: $1 + 3 + 5 + 7 = 16$, kar se ujema z $n^2 = 16$.« -/
theorem lupina4_orbitale : (orb 4).card = 1 + 3 + 5 + 7 ∧ (orb 4).card = 16 ∧ 4 ^ 2 = 16 := ⟨kart_orb 4, kart_orb 4, rfl⟩
/-- Primer 1: največje število elektronov.
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#lupina4-elektroni
besedilo: »Elektronov je največ $2 \cdot 16 = 32$, ker sta v vsaki orbitali največ dva.« -/
theorem lupina4_elektroni : Najvec (stanja 4) (2 * 16) ∧ 2 * 16 = 32 ∧ ∀ o ∈ orb 4, Najvec ((stanja 4).filter fun s => s.1 = o) 2 :=
  ⟨kapaciteta_lupine 4, rfl, fun _ h => (pauli h).1⟩
example := lupina4_elektroni.2.2 ⟨0, 0⟩ (by decide)
/-- Primer 1, odgovor.
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#lupina4-odgovor
besedilo: »lupina $n = 4$ ima 4 podlupine, 16 orbital in prostor za največ 32 elektronov.« -/
theorem lupina4_odgovor : ((orb 4).image fun o => o.1).card = 4 ∧ (orb 4).card = 16 ∧ Najvec (stanja 4) 32 :=
  ⟨by decide, kart_orb 4, kapaciteta_lupine 4⟩

/-! ## Primer 2: element X -/

/-- Primer 2: prvi količnik.
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#skok-1
besedilo: »$\dfrac{E_{\mathrm{i},2}}{E_{\mathrm{i},1}} = \dfrac{1817}{578} \approx 3{,}14$« -/
theorem skok_1 : |1817 / 578 - (3.14 : ℝ)| < 0.005 := by rw [abs_lt]; norm_num
/-- Primer 2: drugi količnik.
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#skok-2
besedilo: »$\dfrac{E_{\mathrm{i},3}}{E_{\mathrm{i},2}} = \dfrac{2745}{1817} \approx 1{,}51$« -/
theorem skok_2 : |2745 / 1817 - (1.51 : ℝ)| < 0.005 := by rw [abs_lt]; norm_num
/-- Primer 2: tretji količnik je največji.
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#skok-3
besedilo: »$\dfrac{E_{\mathrm{i},4}}{E_{\mathrm{i},3}} = \dfrac{11577}{2745} \approx 4{,}22$, največji skok.« -/
theorem skok_3 : |11577 / 2745 - (4.22 : ℝ)| < 0.005 ∧ (1817 / 578 : ℝ) < 11577 / 2745 ∧ (2745 / 1817 : ℝ) < 11577 / 2745 := by
  rw [abs_lt]; norm_num
/-- Primer 2: element 3. periode s tremi valenčnimi elektroni (toliko jih je pred skokom) ima konfiguracijo …3s²3p¹, prvi odtrgani
elektron je iz 3p, naslednja dva iz 3s v isti lupini.
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#trije-valencni
besedilo: »Pred skokom so trije elektroni, torej ima X tri valenčne elektrone. Prvi količnik je sicer tudi velik, a gre le za prehod s $3p$ na $3s$ v isti lupini.« -/
theorem trije_valencni : ∀ Z ∈ Finset.Icc 1 36, zunanja Z = 3 ∧ valencni Z = 3 →
    osnovno Z = [(1, .s, 2), (2, .s, 2), (2, .p, 6), (3, .s, 2), (3, .p, 1)] := by decide
example := trije_valencni 13 (by decide) (by decide)
/-- Primer 2, odgovor: v 3. periodi ima tri valenčne elektrone natanko element z Z = 13 (13. skupina).
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#aluminij
besedilo: »X je v 13. skupini in 3. periodi, to je aluminij, $\mathrm{Al}$.« -/
theorem aluminij : (∀ Z ∈ Finset.Icc 1 36, (zunanja Z = 3 ∧ valencni Z = 3 ↔ Z = 13)) ∧ skupina 13 = 13 := by decide
example := aluminij.1 13 (by decide)

/-! ## Primer 3: svetloba in natrij -/

/-- Primer 3: energija na atom iz energije na mol, energija fotona iz c = λf.
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#foton-obrazci
besedilo: »Energija na atom $E = \dfrac{E_{\mathrm{i},1}}{N_\mathrm{A}}$; energija fotona $E = hf = \dfrac{hc}{\lambda}$« -/
theorem foton_obrazci {Em N E h f c l : ℝ} (hN : N ≠ 0) (hl : l ≠ 0) (e : Em = N * E) (val : c = l * f) :
    E = Em / N ∧ h * f = h * c / l := by
  constructor
  · rw [e]; field_simp
  · rw [val]; field_simp
example := foton_obrazci (Em := 1) (N := 1) (E := 1) (h := 1) (f := 1) (c := 1) (l := 1) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Energija enega atoma natrija. -/
noncomputable def Ena : ℝ := 496000 / (6.022 * 10 ^ 23)
/-- Planckova konstanta. -/
noncomputable def hP : ℝ := 6.626 * 10 ^ (-34 : ℤ)
/-- Hitrost svetlobe. -/
noncomputable def cS : ℝ := 2.998 * 10 ^ 8
/-- pomozno -/
theorem poz : 0 < Ena ∧ 0 < hP ∧ 0 < cS := by unfold Ena hP cS; refine ⟨by positivity, by positivity, by positivity⟩
/-- Primer 3: energija na atom.
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#natrij-energija
besedilo: »Ionizacijska energija je podana za mol, en foton pa ionizira en atom: $E = \dfrac{496\,000\,\mathrm{J/mol}}{6{,}022 \cdot 10^{23}\,\mathrm{mol^{-1}}} \approx 8{,}24 \cdot 10^{-19}\,\mathrm{J}$.« -/
theorem natrij_energija {E : ℝ} (h : 496000 = 6.022 * 10 ^ 23 * E) : E = 496000 / (6.022 * 10 ^ 23) ∧ |E - 8.24 * 10 ^ (-19 : ℤ)| < 0.005 * 10 ^ (-19 : ℤ) := by
  have : E = 496000 / (6.022 * 10 ^ 23) := by rw [h]; field_simp
  exact ⟨this, by rw [this, abs_lt]; norm_num⟩
example := natrij_energija (E := 496000 / (6.022 * 10 ^ 23)) (by norm_num)
/-- Primer 3: večja valovna dolžina pomeni manjšo energijo; foton z energijo E ima λ = hc/E = 2,41·10⁻⁷ m = 241 nm.
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#natrij-valovna
besedilo: »Daljša valovna dolžina pomeni manjšo energijo, zato mejni foton nosi natanko $E$: $\lambda = \dfrac{hc}{E} \approx 2{,}41 \cdot 10^{-7}\,\mathrm{m} = 241\,\mathrm{nm}$.« -/
theorem natrij_valovna : (∀ l l' : ℝ, 0 < l → l < l' → hP * cS / l' < hP * cS / l) ∧ (∀ l : ℝ, 0 < l → (hP * cS / l = Ena ↔ l = hP * cS / Ena)) ∧
    |hP * cS / Ena - 2.41 * 10 ^ (-7 : ℤ)| < 0.005 * 10 ^ (-7 : ℤ) ∧ (2.41 * 10 ^ (-7 : ℤ) : ℝ) = 241 * 10 ^ (-9 : ℤ) := by
  obtain ⟨a, b, c⟩ := poz
  refine ⟨fun l l' h0 h => div_lt_div_of_pos_left (mul_pos b c) h0 h, fun l h => ?_, ?_, (by norm_num)⟩
  · rw [div_eq_iff h.ne', eq_div_iff a.ne', mul_comm l, eq_comm]
  · unfold hP cS Ena; rw [abs_lt]; norm_num
example := natrij_valovna.1 1 2 (by norm_num) (by norm_num)
example := natrij_valovna.2.1 1 (by norm_num)
/-- Primer 3: frekvenca f = E/h in primerjava s 440 Hz.
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#natrij-frekvenca
besedilo: »Frekvenca: $f = \dfrac{E}{h} \approx 1{,}24 \cdot 10^{15}\,\mathrm{Hz}$, kar je približno $2{,}8 \cdot 10^{12}$-krat več od $440\,\mathrm{Hz}$.« -/
theorem natrij_frekvenca {f : ℝ} (h : Ena = hP * f) : f = Ena / hP ∧ |f - 1.24 * 10 ^ 15| < 0.005 * 10 ^ 15 ∧ |f / 440 - 2.8 * 10 ^ 12| < 0.05 * 10 ^ 12 := by
  have : f = Ena / hP := by rw [h, mul_div_cancel_left₀ _ poz.2.1.ne']
  refine ⟨this, ?_, ?_⟩ <;> rw [this, abs_lt] <;> unfold Ena hP <;> norm_num
example := natrij_frekvenca (f := Ena / hP) (mul_div_cancel₀ _ poz.2.1.ne').symm
/-- Primer 3: foton rumene svetlobe ima manj energije od mejne.
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#rumena
besedilo: »Rumena svetloba ima $589\,\mathrm{nm} > 241\,\mathrm{nm}$, torej manj energije na foton.« -/
theorem rumena : (589 : ℝ) > 241 ∧ hP * cS / (589 * 10 ^ (-9 : ℤ)) < hP * cS / (241 * 10 ^ (-9 : ℤ)) ∧ hP * cS / (589 * 10 ^ (-9 : ℤ)) < Ena := by
  unfold hP cS Ena; norm_num
/-- Primer 3, odgovor: foton ima dovolj energije natanko pri λ ≤ λ_m oziroma f ≥ f_m, λ_m = 241 nm (na nm), f_m = 1,24·10¹⁵ Hz; rumena
svetloba je ne doseže.
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#natrij-odgovor
besedilo: »natrij ionizira svetloba z valovno dolžino do $241\,\mathrm{nm}$ (frekvenca vsaj $1{,}24 \cdot 10^{15}\,\mathrm{Hz}$); lastna rumena svetloba ga ne ionizira.« -/
theorem natrij_odgovor {l f : ℝ} (hl : 0 < l) (hf : cS = l * f) : (Ena ≤ hP * f ↔ l ≤ hP * cS / Ena) ∧ (Ena ≤ hP * f ↔ Ena / hP ≤ f) ∧
    |hP * cS / Ena - 241 * 10 ^ (-9 : ℤ)| < 0.5 * 10 ^ (-9 : ℤ) ∧ |Ena / hP - 1.24 * 10 ^ 15| < 0.005 * 10 ^ 15 ∧
    hP * cS / (589 * 10 ^ (-9 : ℤ)) < Ena := by
  obtain ⟨a, b, c⟩ := poz
  refine ⟨?_, by rw [div_le_iff₀ b, mul_comm f], ?_, ?_, rumena.2.2⟩
  · rw [le_div_iff₀ a, hf, show hP * (l * f) = l * (hP * f) by ring]
    exact (mul_le_mul_iff_of_pos_left hl).symm
  · unfold hP cS Ena; rw [abs_lt]; norm_num
  · unfold hP Ena; rw [abs_lt]; norm_num
example := natrij_odgovor (l := 1) (f := cS) (by norm_num) (one_mul _).symm

/-! ## Primer 4: klor -/

/-- Primer 4, obrazca iz Paulingovega zakona.
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#klor-obrazca
besedilo: »$\Delta = D_\mathrm{AB} - \dfrac{D_\mathrm{AA} + D_\mathrm{BB}}{2}$, $|\chi_\mathrm{A} - \chi_\mathrm{B}| = \sqrt{\dfrac{\Delta}{96{,}5\,\mathrm{kJ/mol}}}$« -/
theorem klor_obrazca {DAB DAA DBB x y D : ℝ} (zakon : DAB = (DAA + DBB) / 2 + 96.5 * (x - y) ^ 2) (hD : D = 96.5 * (x - y) ^ 2) :
    D = DAB - (DAA + DBB) / 2 ∧ |x - y| = √(D / 96.5) := ⟨(presezek zakon hD).1, razlika_koren hD⟩
example := klor_obrazca (DAB := 96.5) (DAA := 0) (DBB := 0) (x := 1) (y := 0) (D := 96.5) (by norm_num) (by norm_num)
/-- Primer 4: povprečje energij vezi H–H in Cl–Cl.
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#klor-povprecje
besedilo: »Povprečje nepolarnih vezi: $\dfrac{436 + 242}{2} = 339$, v $\mathrm{kJ/mol}$.« -/
theorem klor_povprecje : ((436 + 242) / 2 : ℝ) = 339 := (by norm_num)
/-- Primer 4: presežek iz podatkov.
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#klor-presezek
besedilo: »Presežek: $\Delta = 431 - 339 = 92$, v $\mathrm{kJ/mol}$.« -/
theorem klor_presezek {x D : ℝ} (zakon : 431 = (436 + 242) / 2 + 96.5 * (x - 2.20) ^ 2) (hD : D = 96.5 * (x - 2.20) ^ 2) : D = 431 - 339 ∧ D = 92 := by
  constructor <;> linarith
/-- Večja od obeh rešitev Paulingove enačbe.
pomozno -/
theorem resi {x D : ℝ} (hD : D = 96.5 * (x - 2.20) ^ 2) (hx : 2.20 < x) : x = 2.20 + √(D / 96.5) := by
  have := razlika_koren hD
  rw [abs_of_pos (by linarith)] at this; linarith
/-- pomozno -/
theorem prica {D : ℝ} (h : 0 < D) : D = 96.5 * ((2.20 + √(D / 96.5)) - 2.20) ^ 2 := by
  rw [add_sub_cancel_left, Real.sq_sqrt (by positivity)]; field_simp
example := klor_presezek (x := 2.20 + √(92 / 96.5)) (D := 92) (by rw [← prica (by norm_num)]; norm_num) (prica (by norm_num))
/-- pomozno -/
theorem koren92 : 0.976 < √(92 / 96.5 : ℝ) ∧ √(92 / 96.5 : ℝ) < 0.977 :=
  ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).2 (by norm_num)⟩
/-- pomozno -/
theorem koren51 : 0.7305 < √(51.5 / 96.5 : ℝ) ∧ √(51.5 / 96.5 : ℝ) < 0.7306 :=
  ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).2 (by norm_num)⟩
/-- Primer 4: razlika 0,98, elektronegativnost klora 3,18, od tabelne 3,16 oddaljena manj kot 0,03.
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#klor-odgovor
besedilo: »$|\chi_\mathrm{Cl} - \chi_\mathrm{H}| = \sqrt{\dfrac{92}{96{,}5}} \approx 0{,}98$, zato je $\chi(\mathrm{Cl}) \approx 2{,}20 + 0{,}98 = 3{,}18$. V tabelah piše $3{,}16$: metoda je dobra na nekaj stotink.« -/
theorem klor_odgovor {x : ℝ} (zakon : 431 = (436 + 242) / 2 + 96.5 * (x - 2.20) ^ 2) (hx : 2.20 < x) : |x - 2.20| = √(92 / 96.5) ∧
    |√(92 / 96.5) - (0.98 : ℝ)| < 0.005 ∧ (2.20 + 0.98 : ℝ) = 3.18 ∧ |x - 3.18| < 0.005 ∧ |x - 3.16| < 0.03 := by
  have hD : (92 : ℝ) = 96.5 * (x - 2.20) ^ 2 := by linarith
  obtain ⟨a, b⟩ := koren92
  have e := resi hD hx
  exact ⟨razlika_koren hD, by rw [abs_lt]; constructor <;> linarith, (by norm_num), by rw [abs_lt]; constructor <;> linarith,
    by rw [abs_lt]; constructor <;> linarith⟩
example := klor_odgovor (x := 2.20 + √(92 / 96.5)) (by rw [← prica (by norm_num)]; norm_num) (by linarith [koren92.1])

/-! ## Pogoste napake in povzetek -/

/-- Pogosta napaka: v lupini 2 ni stanja z l = 2; l ≤ n − 1; m_l gre od −l do l, zato ima p tri orbitale, od 0 do l bi bili dve.
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#napaka-2d
besedilo: »Orbitala $2d$ ne obstaja, ker je $l \le n - 1$. Vrednosti $m_l$ gredo od $-l$ do $+l$, ne od $0$ do $l$, zato ima $p$ tri orbitale, ne dve.« -/
theorem napaka_2d : (∀ o ∈ orb 2, o.1 ≠ 2) ∧ (∀ n, ∀ o ∈ orb n, o.1 ≤ n - 1 ∧ -(o.1 : ℤ) ≤ o.2 ∧ o.2 ≤ o.1) ∧
    ((orb 2).filter fun o => o.1 = 1).card = 3 ∧ (Finset.Icc (0 : ℤ) 1).card = 2 := by
  refine ⟨by decide, fun n o ho => ?_, by decide, by decide⟩
  simp only [orb, Finset.mem_sigma, Finset.mem_range, Finset.mem_Icc] at ho
  exact ⟨by omega, ho.2⟩
example := napaka_2d.1 ⟨1, 0⟩ (by decide)
example := napaka_2d.2.1 2 ⟨1, 0⟩ (by decide)
/-- Povzetek: dovoljene četverice kvantnih števil; stanje obstaja le pri n ≥ 1.
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#povzetek-stevila
besedilo: »Stanje elektrona opišejo štiri kvantna števila: $n \ge 1$, $0 \le l \le n - 1$, $-l \le m_l \le l$, $m_s = \pm\frac{1}{2}$.« -/
theorem povzetek_stevila (n l : ℕ) (m : ℤ) (s : ℚ) : ((⟨l, m⟩, s) : (Σ _ : ℕ, ℤ) × ℚ) ∈ stanja n ↔
    1 ≤ n ∧ (0 ≤ l ∧ l ≤ n - 1) ∧ (-(l : ℤ) ≤ m ∧ m ≤ l) ∧ (s = 1 / 2 ∨ s = -1 / 2) := by
  rw [vStanjih]
  constructor
  · rintro ⟨a, b, c, d⟩; exact ⟨by omega, ⟨by omega, by omega⟩, ⟨b, c⟩, d⟩
  · rintro ⟨a, ⟨-, b⟩, ⟨c, d⟩, e⟩; exact ⟨by omega, c, d, e⟩
/-- Povzetek: orbitale podlupine in lupine, največje število elektronov.
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#povzetek-lupina
besedilo: »Podlupina ima $2l + 1$ orbital, lupina $n^2$ orbital in največ $2n^2$ elektronov (Paulijevo načelo).« -/
theorem povzetek_lupina (n : ℕ) : (∀ l < n, ((orb n).filter fun o => o.1 = l).card = 2 * l + 1) ∧ (orb n).card = n ^ 2 ∧ Najvec (stanja n) (2 * n ^ 2) :=
  ⟨(kapaciteta_obrazci n).2.1, kart_orb n, kapaciteta_lupine n⟩
example := (povzetek_lupina 2).1 1 (by decide)
/-- Povzetek: Paulingova razlika.
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#povzetek-pauling
besedilo: »Paulingova razlika je $\sqrt{\Delta / 96{,}5\,\mathrm{kJ/mol}}$, kjer je $\Delta$ presežek energije vezi.« -/
theorem povzetek_pauling {DAB DAA DBB x y : ℝ} (zakon : DAB = (DAA + DBB) / 2 + 96.5 * (x - y) ^ 2) :
    |x - y| = √((DAB - (DAA + DBB) / 2) / 96.5) := razlika_koren (by linarith)
example := povzetek_pauling (DAB := 96.5) (DAA := 0) (DBB := 0) (x := 1) (y := 0) (by norm_num)

/-! ## Zgodba in korak za korakom -/

/-- Natrij: elektron v 3s, pod njim deset elektronov v lupinah 1 in 2, čuti naboj 11 − 10 = 1.
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#zgodba-natrij
besedilo: »Pod njim je deset elektronov v lupinah $n = 1$ in $n = 2$. Ko pogleda proti jedru, enajstih protonov skoraj ne vidi: deset jih zakrijejo spodnji sosedje. Čuti le privlak enega naboja.« -/
theorem zgodba_natrij : (3, Pod.s, 1) ∈ osnovno 11 ∧ vLupini 1 11 + vLupini 2 11 = 10 ∧ 11 - (vLupini 1 11 + vLupini 2 11) = 1 := by decide
/-- Natrijev elektron v 2p: v lupini 1 sta dva elektrona, 11 − 2 = 9; druga ionizacijska energija je več kot devetkrat prva.
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#zgodba-natrij-2p
besedilo: »Zasenčita jo le dva elektrona v lupini $n = 1$, zato čuti skoraj devet protonov. Da bi odšla, rabi več kot devetkrat več energije: $4562\,\mathrm{kJ/mol}$.« -/
theorem zgodba_natrij_2p : vLupini 1 11 = 2 ∧ 11 - vLupini 1 11 = 9 ∧ (4562 : ℝ) > 9 * 496 := ⟨by decide, by decide, (by norm_num)⟩
/-- Klor: elektron v 3p, pod njim deset elektronov, čuti 17 − 10 = 7 nabojev.
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#zgodba-klor
besedilo: »Pod njim je prav tako deset elektronov, a v jedru je 17 protonov, zato čuti sedem nabojev.« -/
theorem zgodba_klor : (3, Pod.p, 5) ∈ osnovno 17 ∧ vLupini 1 17 + vLupini 2 17 = 10 ∧ 17 - (vLupini 1 17 + vLupini 2 17) = 7 := by decide
/-- Korak 1: dovoljeni l pri n = 4.
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#korak-1
besedilo: »Zapiši dovoljene $l$ za dani $n$: $l = 0, 1, 2, 3$.« -/
theorem korak_1 : (orb 4).image (fun o => o.1) = {0, 1, 2, 3} := by decide
/-- Korak 2: m_l = 0 dovolijo vsi štirje l (in sploh vsak l).
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#korak-2
besedilo: »Vrednost $m_l = 0$ dovolijo vsi štirje.« -/
theorem korak_2 : ((orb 4).filter fun o => o.2 = 0).image (fun o => o.1) = {0, 1, 2, 3} ∧ ∀ l : ℕ, (0 : ℤ) ∈ Finset.Icc (-(l : ℤ)) l :=
  ⟨by decide, fun l => by simp⟩
/-- Korak 3: orbitale z n = 4 in m_l = 0.
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#korak-3
besedilo: »Vsak dovoljen par $(l, m_l)$ je ena orbitala: 4 orbitale.« -/
theorem korak_3 : (orb 4).filter (fun o => o.2 = 0) = {⟨0, 0⟩, ⟨1, 0⟩, ⟨2, 0⟩, ⟨3, 0⟩} ∧ ((orb 4).filter fun o => o.2 = 0).card = 4 := by decide
/-- pomozno -/
theorem filter_ml (n : ℕ) (m : ℤ) : (stanja n).filter (fun s => s.1.2 = m) = (orb n).filter (fun o => o.2 = m) ×ˢ spin := by
  ext ⟨a, b⟩; simp only [stanja, Finset.mem_filter, Finset.mem_product]; tauto
/-- pomozno -/
theorem filter_ms (n : ℕ) : (stanja n).filter (fun s => s.2 = 1 / 2) = orb n ×ˢ {1 / 2} := by
  ext ⟨a, b⟩
  simp only [stanja, spin, Finset.mem_filter, Finset.mem_product, Finset.mem_insert, Finset.mem_singleton]; tauto
/-- Korak 4: največ 8 elektronov z n = 4 in m_l = 0.
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#korak-4
besedilo: »Pomnoži z 2 zaradi spina: $4 \cdot 2 = 8$ elektronov.« -/
theorem korak_4 : Najvec ((stanja 4).filter fun s => s.1.2 = 0) (4 * 2) ∧ 4 * 2 = 8 := by
  have := najvec ((stanja 4).filter fun s => s.1.2 = 0)
  rw [filter_ml, Finset.card_product, kart_spin, korak_3.2] at this
  rw [filter_ml]; exact ⟨this, rfl⟩
/-- Drugi zgled istega postopka: n = 3 in m_s = +1/2 da 9 orbital in 9 elektronov.
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#korak-spin
besedilo: »Lupina ima $3^2 = 9$ orbital, v vsaki je en elektron z $m_s = +\frac{1}{2}$. Odgovor je 9.« -/
theorem korak_spin : (orb 3).card = 3 ^ 2 ∧ 3 ^ 2 = 9 ∧ (∀ o ∈ orb 3, ((orb 3 ×ˢ {(1 / 2 : ℚ)}).filter fun s => s.1 = o).card = 1) ∧
    Najvec ((stanja 3).filter fun s => s.2 = 1 / 2) 9 := by
  refine ⟨kart_orb 3, rfl, fun o ho => ?_, ?_⟩
  · have : (orb 3 ×ˢ {(1 / 2 : ℚ)}).filter (fun s => s.1 = o) = {(o, 1 / 2)} := by
      ext ⟨a, b⟩
      simp only [Finset.mem_filter, Finset.mem_product, Finset.mem_singleton, Prod.mk.injEq]
      constructor
      · rintro ⟨⟨-, q⟩, r⟩; exact ⟨r, q⟩
      · rintro ⟨rfl, q⟩; exact ⟨⟨ho, q⟩, rfl⟩
    rw [this, Finset.card_singleton]
  · have := najvec ((stanja 3).filter fun s => s.2 = 1 / 2)
    rw [filter_ms, Finset.card_product, kart_orb, Finset.card_singleton] at this
    rw [filter_ms]; exact this
example := korak_spin.2.2.1 ⟨0, 0⟩ (by decide)

/-! ## Preveri se -/

/-- Kviz: v lupini 3 so l = 0, 1, 2 (s, p, d).
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#kviz-lupina-3
besedilo: »V lupini $n = 3$ so orbitale $s$, $p$ in $d$.« -/
theorem kviz_lupina_3 : (orb 3).image (fun o => o.1) = {Pod.s.l, Pod.p.l, Pod.d.l} := by decide
/-- Kviz: v vsaki orbitali sta stanji z m_s = 1/2 in m_s = −1/2, ki sta različni.
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#kviz-spin
besedilo: »v isti orbitali sta lahko dva elektrona z različnima $m_s$.« -/
theorem kviz_spin {n : ℕ} {o : Σ _ : ℕ, ℤ} (h : o ∈ orb n) : (o, (1 / 2 : ℚ)) ∈ stanja n ∧ (o, (-1 / 2 : ℚ)) ∈ stanja n ∧ (1 / 2 : ℚ) ≠ -1 / 2 := by
  refine ⟨Finset.mem_product.2 ⟨h, by simp [spin]⟩, Finset.mem_product.2 ⟨h, by simp [spin]⟩, (by norm_num)⟩
example := kviz_spin (n := 1) (o := ⟨0, 0⟩) (by decide)
/-- Kviz: vrstni red po prvi ionizacijski energiji (podatki lekcije); zadnji elektron magnezija je v 3s, aluminija v 3p.
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#kviz-vrstni-red
besedilo: »$\mathrm{Na}$ $496$, $\mathrm{Al}$ $578$, $\mathrm{Mg}$ $738$, $\mathrm{Si}$ $786\,\mathrm{kJ/mol}$. Aluminij je pod magnezijem, ker je njegov zadnji elektron v novi podlupini $3p$.« -/
theorem kviz_vrstni_red : [496, 578, 738, 786].Pairwise (· < ·) ∧ (osnovno 12).getLast? = some (3, .s, 2) ∧
    (osnovno 13).getLast? = some (3, .p, 1) := by decide
/-- Kviz: kisik ima isto zunanjo lupino kot dušik.
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#kviz-kisik
besedilo: »Kisik nove lupine ne začne.« -/
theorem kviz_kisik : zunanja 8 = zunanja 7 ∧ zunanja 8 = 2 := by decide
/-- Kviz: druga energija je približno dvakratnik prve, skok med drugo in tretjo je za faktor približno 5.
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#kviz-obicajna-rast
besedilo: »Druga energija je sicer dvakrat večja od prve, a to je običajna rast. Pravi skok je med drugo in tretjo, za faktor približno 5.« -/
theorem kviz_obicajna_rast : |1451 / 738 - (2 : ℝ)| < 0.05 ∧ |7733 / 1451 - (5 : ℝ)| < 0.5 ∧ (1451 / 738 : ℝ) < 7733 / 1451 := by
  refine ⟨?_, ?_, (by norm_num)⟩ <;> rw [abs_lt] <;> norm_num
/-- Kviz: skok za faktor 5,3 je največji; v 3. periodi ima dva valenčna elektrona natanko magnezij (Z = 12).
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#kviz-magnezij
besedilo: »Med 2. in 3. energijo je skok za faktor $7733 / 1451 \approx 5{,}3$. X ima dva valenčna elektrona: to je magnezij.« -/
theorem kviz_magnezij : |7733 / 1451 - (5.3 : ℝ)| < 0.05 ∧ (1451 / 738 : ℝ) < 7733 / 1451 ∧ (10543 / 7733 : ℝ) < 7733 / 1451 ∧
    ∀ Z ∈ Finset.Icc 1 36, (zunanja Z = 3 ∧ valencni Z = 2 ↔ Z = 12) :=
  ⟨by rw [abs_lt]; norm_num, (by norm_num), (by norm_num), by decide⟩
example := kviz_magnezij.2.2.2 12 (by decide)
/-- Kviz: brez korena bi dobil 2,73; 0,53 je kvadrat razlike.
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#kviz-brez-korena
besedilo: »Pozabil si koren: $\frac{51{,}5}{96{,}5} \approx 0{,}53$ je kvadrat razlike, ne razlika.« -/
theorem kviz_brez_korena {x : ℝ} (zakon : 366 = (436 + 193) / 2 + 96.5 * (x - 2.20) ^ 2) (hx : 2.20 < x) : (x - 2.20) ^ 2 = 51.5 / 96.5 ∧
    |51.5 / 96.5 - (0.53 : ℝ)| < 0.005 ∧ |2.20 + 51.5 / 96.5 - (2.73 : ℝ)| < 0.005 ∧ x ≠ 2.20 + 51.5 / 96.5 := by
  have hD : (51.5 : ℝ) = 96.5 * (x - 2.20) ^ 2 := by linarith
  refine ⟨by rw [eq_div_iff (by norm_num)]; linarith, by rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num, ?_⟩
  rw [resi hD hx]; intro h
  have a := koren51.1; have b : (51.5 / 96.5 : ℝ) < 0.6 := (by norm_num)
  linarith
/-- pomozno -/
theorem brom : (366 : ℝ) = (436 + 193) / 2 + 96.5 * ((2.20 + √(51.5 / 96.5)) - 2.20) ^ 2 ∧ (2.20 : ℝ) < 2.20 + √(51.5 / 96.5) :=
  ⟨by rw [← prica (by norm_num)]; norm_num, by linarith [koren51.1]⟩
example := kviz_brez_korena (brom.1) (brom.2)
/-- Kviz: brez deljenja s 96,5 bi dobil 9,38.
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#kviz-brez-deljenja
besedilo: »Pozabil si deliti s $96{,}5\,\mathrm{kJ/mol}$, zato je razlika nesmiselno velika.« -/
theorem kviz_brez_deljenja {x : ℝ} (zakon : 366 = (436 + 193) / 2 + 96.5 * (x - 2.20) ^ 2) (hx : 2.20 < x) :
    |2.20 + √51.5 - (9.38 : ℝ)| < 0.005 ∧ x < 3 ∧ 3 < 2.20 + √51.5 := by
  have hD : (51.5 : ℝ) = 96.5 * (x - 2.20) ^ 2 := by linarith
  have a : (7.176 : ℝ) < √51.5 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have b : √51.5 < (7.177 : ℝ) := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  have e := resi hD hx
  exact ⟨by rw [abs_lt]; constructor <;> linarith, by linarith [koren51.2], by linarith⟩
example := kviz_brez_deljenja (brom.1) (brom.2)
/-- Kviz: z odšteto razliko bi dobil 1,47; večja od obeh rešitev je tista s prišteto razliko.
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#kviz-odstel
besedilo: »Razliko si odštel. Brom je bolj elektronegativen od vodika, zato jo prišteješ.« -/
theorem kviz_odstel {x : ℝ} (zakon : 366 = (436 + 193) / 2 + 96.5 * (x - 2.20) ^ 2) (hx : 2.20 < x) :
    |2.20 - √(51.5 / 96.5) - (1.47 : ℝ)| < 0.005 ∧ x = 2.20 + √(51.5 / 96.5) := by
  have hD : (51.5 : ℝ) = 96.5 * (x - 2.20) ^ 2 := by linarith
  obtain ⟨a, b⟩ := koren51
  exact ⟨by rw [abs_lt]; constructor <;> linarith, resi hD hx⟩
example := kviz_odstel (brom.1) (brom.2)
/-- Kviz: presežek 51,5, razlika 0,73, elektronegativnost broma 2,93.
trditev: KEM-TEK-SS/zgradba-atoma-in-periodne-lastnosti#kviz-brom
besedilo: »$\Delta = 366 - \frac{436 + 193}{2} = 51{,}5\,\mathrm{kJ/mol}$, $\sqrt{51{,}5 / 96{,}5} \approx 0{,}73$, $\chi(\mathrm{Br}) \approx 2{,}93$« -/
theorem kviz_brom {x : ℝ} (zakon : 366 = (436 + 193) / 2 + 96.5 * (x - 2.20) ^ 2) (hx : 2.20 < x) :
    (366 - (436 + 193) / 2 : ℝ) = 51.5 ∧ 96.5 * (x - 2.20) ^ 2 = 51.5 ∧ |√(51.5 / 96.5) - (0.73 : ℝ)| < 0.005 ∧ |x - 2.93| < 0.005 := by
  obtain ⟨a, b⟩ := koren51
  have e := (kviz_odstel zakon hx).2
  exact ⟨(by norm_num), by linarith, by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; constructor <;> linarith⟩
example := kviz_brom (brom.1) (brom.2)

end Evklid.Lekcije.KEM_TEK_SS.ZgradbaAtomaInPeriodneLastnosti
