/-
vir: content/lessons/KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi.md
sha256: f76ff054addd5ec98e7c3c3881979831c8a99ec262e6078bbf4811f2d9cc5b7d
Model: formula snovi je preslikava elementov v število atomov; `Urejena L D` pomeni enako število atomov vsakega elementa na obeh
straneh enačbe s koeficienti; najmanjši celi koeficienti so dokazani tako, da je vsaka naravna rešitev njihov večkratnik.
Molska masa `M` (g/mol) je vsota relativnih atomskih mas iz lekcije (H 1, C 12, N 14, O 16, Al 27, P 31, Ca 40). Množine (mol) in
mase (g) so realna števila, `N_A = 6,02 · 10²³` na mol. `Ohranitev` je predpostavka, da porabljene in nastale množine
vsebujejo enako atomov vsakega elementa.
Ni v Leanu: zgodovina (Lavoisier), da reakcije res potečejo in da so H₂, O₂ … dvoatomni (izkustvo), da je H₂O₂ druga snov,
risbe, simulacije, zgodba o zemljevidu, vrstni red urejanja kot nasvet, sama vrednost N_A (merjena konstanta).
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_TEK_OS.UrejanjeEnacbInMnozinaSnovi

/-- Kemijski elementi, ki nastopajo v lekciji. -/
inductive El
  | H | C | N | O | Al | P | Ca

/-- Formula snovi: koliko atomov vsakega elementa je v enem delcu (molekuli ali formulski enoti). -/
abbrev Snov := El → ℕ

/-- Vsi elementi lekcije. -/
def vsi : List El := [.H, .C, .N, .O, .Al, .P, .Ca]

/-- Relativne atomske mase, zaokrožene kot v lekciji. -/
def Ar : El → ℕ
  | .H => 1
  | .C => 12
  | .N => 14
  | .O => 16
  | .Al => 27
  | .P => 31
  | .Ca => 40

/-- Molska masa (g/mol): vsota relativnih atomskih mas vseh atomov v formuli. -/
def M (f : Snov) : ℕ := (vsi.map fun e => Ar e * f e).sum

/-- Število atomov elementa `e` na eni strani enačbe s koeficienti. -/
def atomi (s : List (ℕ × Snov)) (e : El) : ℕ := (s.map fun p => p.1 * p.2 e).sum

/-- Enačba je urejena: vsak element ima na obeh straneh enako število atomov. -/
def Urejena (L D : List (ℕ × Snov)) : Prop := ∀ e, atomi L e = atomi D e

/-- Množina (mol) atomov elementa `e` v danih množinah snovi. -/
def molAtomov (s : List (ℝ × Snov)) (e : El) : ℝ := (s.map fun p => p.1 * (p.2 e : ℝ)).sum

/-- Porabljene množine `L` in nastale množine `D` ohranijo atome vsakega elementa. -/
def Ohranitev (L D : List (ℝ × Snov)) : Prop := ∀ e, molAtomov L e = molAtomov D e

/-- Skupna masa (g) danih množin snovi: vsota `n · M`. -/
def masa (s : List (ℝ × Snov)) : ℝ := (s.map fun p => p.1 * (M p.2 : ℝ)).sum

/-- Avogadrova konstanta iz lekcije (delcev na mol). -/
noncomputable def NA : ℝ := 6.02 * 10 ^ 23

/-- Vodik H₂. -/
def H2 : Snov | .H => 2 | _ => 0
/-- Kisik O₂. -/
def O2 : Snov | .O => 2 | _ => 0
/-- Voda H₂O. -/
def H2O : Snov | .H => 2 | .O => 1 | _ => 0
/-- Vodikov peroksid H₂O₂. -/
def H2O2 : Snov | .H => 2 | .O => 2 | _ => 0
/-- Aluminij Al. -/
def Al : Snov | .Al => 1 | _ => 0
/-- Aluminijev oksid Al₂O₃. -/
def Al2O3 : Snov | .Al => 2 | .O => 3 | _ => 0
/-- Butan C₄H₁₀. -/
def C4H10 : Snov | .C => 4 | .H => 10 | _ => 0
/-- Etan C₂H₆. -/
def C2H6 : Snov | .C => 2 | .H => 6 | _ => 0
/-- Propan C₃H₈. -/
def C3H8 : Snov | .C => 3 | .H => 8 | _ => 0
/-- Ogljikov dioksid CO₂. -/
def CO2 : Snov | .C => 1 | .O => 2 | _ => 0
/-- Dušik N₂. -/
def N2 : Snov | .N => 2 | _ => 0
/-- Amonijak NH₃. -/
def NH3 : Snov | .N => 1 | .H => 3 | _ => 0
/-- Skupina OH. -/
def OH : Snov | .O => 1 | .H => 1 | _ => 0
/-- Skupina PO₄. -/
def PO4 : Snov | .P => 1 | .O => 4 | _ => 0
/-- Kalcijev hidroksid Ca(OH)₂: en kalcij in dve skupini OH. -/
def CaOH2 : Snov := fun e => (if e matches .Ca then 1 else 0) + 2 * OH e
/-- Fosforjeva kislina H₃PO₄. -/
def H3PO4 : Snov := fun e => (if e matches .H then 3 else 0) + PO4 e
/-- Kalcijev fosfat Ca₃(PO₄)₂. -/
def Ca3PO42 : Snov := fun e => (if e matches .Ca then 3 else 0) + 2 * PO4 e

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mH2 : M H2 = 2 := rfl

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mO2 : M O2 = 32 := rfl

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mH2O : M H2O = 18 := rfl

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mC4H10 : M C4H10 = 58 := rfl

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mC2H6 : M C2H6 = 30 := rfl

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mCO2 : M CO2 = 44 := rfl

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mCaOH2 : M CaOH2 = 74 := rfl

/-- Ohranitev atomov (H, O) kot sistem linearnih enačb za množine.
pomozno -/
theorem oh_voda (a b c : ℝ) :
    Ohranitev [(a, H2), (b, O2)] [(c, H2O)] ↔ 2 * a = 2 * c ∧ 2 * b = c := by
  constructor
  · intro h
    have hH := h .H
    have hO := h .O
    simp [molAtomov, H2, O2, H2O] at hH hO
    refine ⟨?_, ?_⟩ <;> linarith
  · rintro ⟨h1, h2⟩ e
    cases e <;> simp [molAtomov, H2, O2, H2O] <;> linarith

/-- Ohranitev atomov (C, H, O) kot sistem linearnih enačb za množine.
pomozno -/
theorem oh_butan (a b c d : ℝ) :
    Ohranitev [(a, C4H10), (b, O2)] [(c, CO2), (d, H2O)] ↔ 4 * a = c ∧ 10 * a = 2 * d ∧ 2 * b = 2 * c + d := by
  constructor
  · intro h
    have hC := h .C
    have hH := h .H
    have hO := h .O
    simp [molAtomov, C4H10, O2, CO2, H2O] at hC hH hO
    refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨h1, h2, h3⟩ e
    cases e <;> simp [molAtomov, C4H10, O2, CO2, H2O] <;> linarith

/-- Ohranitev atomov (C, H, O) kot sistem linearnih enačb za množine.
pomozno -/
theorem oh_etan (a b c d : ℝ) :
    Ohranitev [(a, C2H6), (b, O2)] [(c, CO2), (d, H2O)] ↔ 2 * a = c ∧ 6 * a = 2 * d ∧ 2 * b = 2 * c + d := by
  constructor
  · intro h
    have hC := h .C
    have hH := h .H
    have hO := h .O
    simp [molAtomov, C2H6, O2, CO2, H2O] at hC hH hO
    refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨h1, h2, h3⟩ e
    cases e <;> simp [molAtomov, C2H6, O2, CO2, H2O] <;> linarith

/-- Koeficienti 1, 1, 1 enačbe ne uredijo.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#voda-neurejena
besedilo: »$\mathrm{H_2 + O_2 \rightarrow H_2O}$ (neurejeno)« -/
theorem voda_neurejena : ¬ Urejena [(1, H2), (1, O2)] [(1, H2O)] := by
  intro h; exact absurd (h .O) (by decide)

/-- Levo sta dva atoma kisika, desno eden; z drugim indeksom (H₂O₂) bi se štetje ujemalo, a to je druga formula.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#popravljena-formula
besedilo: »Levo sta dva atoma kisika, desno eden. Mamljivo je, da desno napišeš $\mathrm{H_2O_2}$, in kisika je na obeh straneh enako. A $\mathrm{H_2O_2}$ je vodikov peroksid, belilo za lase, ne voda.« -/
theorem popravljena_formula : atomi [(1, H2), (1, O2)] .O = 2 ∧ atomi [(1, H2O)] .O = 1 ∧
    Urejena [(1, H2), (1, O2)] [(1, H2O2)] ∧ H2O2 ≠ H2O := by
  refine ⟨rfl, rfl, by intro e; cases e <;> rfl, fun h => absurd (congrFun h .O) (by decide)⟩

/-- Koeficient pomnoži celo formulo: 2 H₂O so 4 atomi H in 2 atoma O.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#koeficient
besedilo: »Koeficient pomnoži celo formulo: $\mathrm{2\,H_2O}$ pomeni dve molekuli vode, torej $4$ atome H in $2$ atoma O.« -/
theorem koeficient : (∀ (k : ℕ) (f : Snov) (e : El), atomi [(k, f)] e = k * f e) ∧
    atomi [(2, H2O)] .H = 4 ∧ atomi [(2, H2O)] .O = 2 :=
  ⟨fun k f e => by simp [atomi], rfl, rfl⟩

/-- Urejena enačba 2 H₂ + O₂ → 2 H₂O; vse druge ureditve so njeni večkratniki.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#voda-urejena
besedilo: »$\mathrm{2\,H_2 + O_2 \rightarrow 2\,H_2O}$« -/
theorem voda_urejena : Urejena [(2, H2), (1, O2)] [(2, H2O)] ∧
    ∀ a b c : ℕ, Urejena [(a, H2), (b, O2)] [(c, H2O)] ↔
      ∃ k : ℕ, a = 2 * k ∧ b = 1 * k ∧ c = 2 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c => ⟨fun h => ?_, ?_⟩⟩
  · have hH := h .H
    have hO := h .O
    simp [atomi, H2, O2, H2O] at hH hO
    exact ⟨c / 2, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl⟩ e
    cases e <;> simp [atomi, H2, O2, H2O] <;> ring

/-- Tabela štetja, vodik: 2 · 2 = 4 levo in desno.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#tabela-vodik
besedilo: »| H | $2 \cdot 2 = 4$ | $2 \cdot 2 = 4$ |« -/
theorem tabela_vodik : atomi [(2, H2), (1, O2)] .H = 2 * 2 ∧ 2 * 2 = 4 ∧ atomi [(2, H2O)] .H = 2 * 2 := ⟨rfl, rfl, rfl⟩

/-- Tabela štetja, kisik: 1 · 2 = 2 levo in 2 · 1 = 2 desno.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#tabela-kisik
besedilo: »| O | $1 \cdot 2 = 2$ | $2 \cdot 1 = 2$ |« -/
theorem tabela_kisik : atomi [(2, H2), (1, O2)] .O = 1 * 2 ∧ 1 * 2 = 2 ∧ atomi [(2, H2O)] .O = 2 * 1 ∧ 2 * 1 = 2 :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- En mol vsake snovi nima enake mase (protiprimer sta že voda in kisik).
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#mol-ni-masa
besedilo: »da en mol vsake snovi tehta enako. Ni tako.« -/
theorem mol_ni_masa : ¬ ∀ f g : Snov, 1 * M f = 1 * M g := by
  intro h; exact absurd (h H2O O2) (by decide)

/-- Število delcev iz množine: `N = n · N_A` natanko tedaj, ko je `n = N / N_A`; v enem molu je `N_A` delcev.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#stevilo-delcev
besedilo: »$$N = n \cdot N_A$$« -/
theorem stevilo_delcev (N n : ℝ) : (N = n * NA ↔ n = N / NA) ∧ (n = 1 → n * NA = 6.02 * 10 ^ 23) := by
  have h : NA ≠ 0 := by norm_num [NA]
  exact ⟨by rw [eq_div_iff h, eq_comm], fun h => by rw [h, one_mul, NA]⟩

example := (stevilo_delcev (6.02 * 10 ^ 23) 1).2 rfl

/-- Molska masa vode iz relativnih atomskih mas.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#molska-voda
besedilo: »$$M(\mathrm{H_2O}) = 2 \cdot 1 + 16 = 18\,\mathrm{g/mol}$$« -/
theorem molska_voda : M H2O = 2 * 1 + 16 ∧ M H2O = 18 := ⟨rfl, rfl⟩

/-- Molska masa kisika iz relativnih atomskih mas.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#molska-kisik
besedilo: »$$M(\mathrm{O_2}) = 2 \cdot 16 = 32\,\mathrm{g/mol}$$« -/
theorem molska_kisik : M O2 = 2 * 16 ∧ M O2 = 32 := ⟨rfl, rfl⟩

/-- Množina iz mase: `m = n · M` natanko tedaj, ko je `n = m / M`.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#mnozina
besedilo: »$$n = \frac{m}{M}$$« -/
theorem mnozina (n m M : ℝ) (hM : 0 < M) : m = n * M ↔ n = m / M := by
  rw [eq_div_iff hM.ne', eq_comm]

example := mnozina 1 18 18 (by norm_num)

/-- Premisli: 32 g kisika in 18 g vode sta vsak 1 mol, torej 6,02 · 10²³ molekul; molekula kisika je težja.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#enako-molekul
besedilo: »Enako. V obeh je natanko $1\,\mathrm{mol}$ molekul, torej $6{,}02 \cdot 10^{23}$. Molekula kisika je težja« -/
theorem enako_molekul (a b : ℝ) (ha : a * M O2 = 32) (hb : b * M H2O = 18) :
    a = 1 ∧ b = 1 ∧ a * NA = b * NA ∧ a * NA = 6.02 * 10 ^ 23 ∧ M H2O < M O2 := by
  norm_num [mO2, mH2O] at ha hb
  have h1 : a = 1 := by linarith
  have h2 : b = 1 := by linarith
  exact ⟨h1, h2, by rw [h1, h2], by rw [h1, one_mul, NA], by decide⟩

example := enako_molekul 1 1 (by norm_num [mO2]) (by norm_num [mH2O])

/-- Iz 2 mol vodika (4 g) in 1 mol kisika (32 g) nastaneta 2 mol vode (36 g); masi vodika in kisika nista v razmerju 2 : 1.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#koeficienti-moli
besedilo: »$2\,\mathrm{mol}$ vodika in $1\,\mathrm{mol}$ kisika dasta $2\,\mathrm{mol}$ vode. Mase pa niso v razmerju $2 : 1 : 2$: $2\,\mathrm{mol}$ vodika tehtata $2 \cdot 2 = 4\,\mathrm{g}$, $1\,\mathrm{mol}$ kisika $32\,\mathrm{g}$, $2\,\mathrm{mol}$ vode pa $2 \cdot 18 = 36\,\mathrm{g}$. To je zakon o ohranitvi mase, ki ga je odkril Lavoisier: $4 + 32 = 36$« -/
theorem koeficienti_moli (a b c : ℝ) (h : Ohranitev [(a, H2), (b, O2)] [(c, H2O)]) (ha : a = 2) :
    b = 1 ∧ c = 2 ∧ a * M H2 = 2 * 2 ∧ a * M H2 = 4 ∧ b * M O2 = 32 ∧ c * M H2O = 2 * 18 ∧ c * M H2O = 36 ∧
      a * M H2 + b * M O2 = c * M H2O ∧ (4 + 32 : ℝ) = 36 ∧ (a * M H2) / (b * M O2) ≠ 2 / 1 ∧
      (b * M O2) / (c * M H2O) ≠ 1 / 2 := by
  obtain ⟨h1, h2⟩ := (oh_voda a b c).1 h
  have hc : c = 2 := by linarith
  have hb : b = 1 := by linarith
  rw [ha, hb, hc]; norm_num [mH2, mO2, mH2O]

example := koeficienti_moli 2 1 2 ((oh_voda _ _ _).2 (by norm_num)) rfl

/-- Primer 1, korak 1: levo 2 atoma kisika, desno 3; najmanjši skupni večkratnik je 6.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#primer1-kisik
besedilo: »Kisik: levo $2$ atoma, desno $3$. Najmanjši skupni večkratnik je $6$, ker se mora $6$ deliti z $2$ in s $3$.« -/
theorem primer1_kisik : O2 .O = 2 ∧ Al2O3 .O = 3 ∧ Nat.lcm 2 3 = 6 ∧ IsLeast {n : ℕ | 0 < n ∧ 2 ∣ n ∧ 3 ∣ n} 6 := by
  refine ⟨rfl, rfl, rfl, ⟨by decide, fun n hn => ?_⟩⟩
  obtain ⟨h0, h2, h3⟩ : 0 < n ∧ 2 ∣ n ∧ 3 ∣ n := hn
  omega

/-- Primer 1, korak 2: 3 O₂ in 2 Al₂O₃ imata po 6 atomov kisika.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#primer1-sest
besedilo: »Zato $3\,\mathrm{O_2}$ (6 atomov O) in $2\,\mathrm{Al_2O_3}$ (6 atomov O).« -/
theorem primer1_sest : atomi [(3, O2)] .O = 6 ∧ atomi [(2, Al2O3)] .O = 6 := ⟨rfl, rfl⟩

/-- Primer 1, korak 3: 2 Al₂O₃ vsebuje 4 atome Al, zato je levo koeficient 4.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#primer1-aluminij
besedilo: »Desno so zdaj $2 \cdot 2 = 4$ atomi Al, zato levo $4\,\mathrm{Al}$.« -/
theorem primer1_aluminij (x : ℕ) : atomi [(2, Al2O3)] .Al = 2 * 2 ∧ 2 * 2 = 4 ∧
    (atomi [(x, Al), (3, O2)] .Al = atomi [(2, Al2O3)] .Al ↔ x = 4) := by
  refine ⟨rfl, rfl, ?_⟩
  simp [atomi, Al, O2, Al2O3]

/-- Primer 1, korak 4: preverba Al 4 = 4, O 6 = 6.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#primer1-preverba
besedilo: »Preverba: Al $4 = 4$, O $6 = 6$.« -/
theorem primer1_preverba : atomi [(4, Al), (3, O2)] .Al = 4 ∧ atomi [(2, Al2O3)] .Al = 4 ∧
    atomi [(4, Al), (3, O2)] .O = 6 ∧ atomi [(2, Al2O3)] .O = 6 := ⟨rfl, rfl, rfl, rfl⟩

/-- Primer 1, odgovor: 4 Al + 3 O₂ → 2 Al₂O₃ so najmanjši celi koeficienti (vsaka ureditev je večkratnik).
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#primer1-odgovor
besedilo: »Odgovor: $\mathrm{4\,Al + 3\,O_2 \rightarrow 2\,Al_2O_3}$.« -/
theorem primer1_odgovor : Urejena [(4, Al), (3, O2)] [(2, Al2O3)] ∧
    ∀ a b c : ℕ, Urejena [(a, Al), (b, O2)] [(c, Al2O3)] ↔
      ∃ k : ℕ, a = 4 * k ∧ b = 3 * k ∧ c = 2 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c => ⟨fun h => ?_, ?_⟩⟩
  · have hAl := h .Al
    have hO := h .O
    simp [atomi, Al, O2, Al2O3] at hAl hO
    exact ⟨c / 2, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl⟩ e
    cases e <;> simp [atomi, Al, O2, Al2O3] <;> ring

/-- Primer 2, obrazec: iz `m = n · M` in `N = n · N_A` sledi `n = m / M` in `N = (m / M) · N_A`.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#primer2-obrazec
besedilo: »$n = \dfrac{m}{M}$, nato $N = n \cdot N_A$« -/
theorem primer2_obrazec (n m M N : ℝ) (hM : 0 < M) (hm : m = n * M) (hN : N / NA = n) :
    n = m / M ∧ N = n * NA ∧ N = m / M * NA := by
  have h1 := (mnozina n m M hM).1 hm
  have h2 := (stevilo_delcev N n).1.2 hN.symm
  exact ⟨h1, h2, by rw [← h1, ← h2]⟩

example := primer2_obrazec 1 58 58 NA (by norm_num) (by norm_num) (div_self (by norm_num [NA]))

/-- Primer 2, korak 1: molska masa butana je 58 g/mol.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#primer2-molska
besedilo: »Molska masa, ker brez nje mase ne pretvorimo v množino: $M = 4 \cdot 12 + 10 \cdot 1 = 58\,\mathrm{g/mol}$.« -/
theorem primer2_molska : M C4H10 = 4 * 12 + 10 * 1 ∧ M C4H10 = 58 := ⟨rfl, rfl⟩

/-- Primer 2, korak 2: 230 g butana je približno 3,97 mol.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#primer2-mnozina
besedilo: »Množina: $n = \dfrac{230\,\mathrm{g}}{58\,\mathrm{g/mol}} \approx 3{,}97\,\mathrm{mol}$.« -/
theorem primer2_mnozina (n : ℝ) (h : n * M C4H10 = 230) : n = 230 / 58 ∧ |n - 3.97| < 0.005 := by
  norm_num [mC4H10] at h
  have h1 : n = 230 / 58 := by linarith
  refine ⟨h1, by rw [h1, abs_lt]; constructor <;> norm_num⟩

example := primer2_mnozina (230 / 58) (by norm_num [mC4H10])

/-- Primer 2, korak 3: število molekul, izračunano iz zaokrožene množine, je približno 2,39 · 10²⁴.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#primer2-molekule
besedilo: »Število molekul: $N = 3{,}97\,\mathrm{mol} \cdot 6{,}02 \cdot 10^{23}\,\mathrm{mol^{-1}} \approx 2{,}39 \cdot 10^{24}$.« -/
theorem primer2_molekule : |3.97 * NA - 2.39 * 10 ^ 24| < 0.005 * 10 ^ 24 := by
  rw [abs_lt, NA]; constructor <;> norm_num

/-- Primer 2, odgovor: tudi z nezaokroženo množino je v kartuši približno 3,97 mol in 2,39 · 10²⁴ molekul.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#primer2-odgovor
besedilo: »Odgovor: v kartuši je približno $3{,}97\,\mathrm{mol}$ butana, to je $2{,}39 \cdot 10^{24}$ molekul.« -/
theorem primer2_odgovor (n : ℝ) (h : n * M C4H10 = 230) :
    |n - 3.97| < 0.005 ∧ |n * NA - 2.39 * 10 ^ 24| < 0.005 * 10 ^ 24 := by
  obtain ⟨h1, h2⟩ := primer2_mnozina n h
  refine ⟨h2, by rw [h1, abs_lt, NA]; constructor <;> norm_num⟩

example := primer2_odgovor (230 / 58) (by norm_num [mC4H10])

/-- Primer 3, obrazec: razmerje množin CO₂ in butana je razmerje koeficientov (za vsako urejeno enačbo s koeficienti a, b, c, d).
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#primer3-obrazec
besedilo: »Razmerje množin je enako razmerju koeficientov: $\dfrac{n(\mathrm{CO_2})}{n(\mathrm{C_4H_{10}})} = \dfrac{\text{koeficient } \mathrm{CO_2}}{\text{koeficient } \mathrm{C_4H_{10}}}$« -/
theorem primer3_obrazec (a b c d : ℕ) (x y z w : ℝ) (ha : a ≠ 0) (hx : 0 < x)
    (hu : Urejena [(a, C4H10), (b, O2)] [(c, CO2), (d, H2O)])
    (h : Ohranitev [(x, C4H10), (y, O2)] [(z, CO2), (w, H2O)]) : z / x = c / a := by
  have h1 := ((oh_butan x y z w).1 h).1
  have h2 := hu .C
  simp [atomi, C4H10, O2, CO2, H2O] at h2
  have h3 : (a : ℝ) * 4 = c := by exact_mod_cast h2
  have ha' : (a : ℝ) ≠ 0 := by exact_mod_cast ha
  rw [← h1, ← h3]; field_simp

example := primer3_obrazec 2 13 8 10 0.5 3.25 2 2.5 (by norm_num) (by norm_num) (by intro e; cases e <;> rfl)
  ((oh_butan _ _ _ _).2 (by norm_num))

/-- Primer 3, korak 1: en butan ima 4 atome C, zato 4 CO₂.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#primer3-ogljik
besedilo: »Ogljik: $4$ atomi C v butanu, zato $4\,\mathrm{CO_2}$.« -/
theorem primer3_ogljik (x : ℕ) : C4H10 .C = 4 ∧ (atomi [(1, C4H10)] .C = atomi [(x, CO2), (5, H2O)] .C ↔ x = 4) := by
  refine ⟨rfl, ?_⟩
  simp [atomi, C4H10, CO2, H2O, eq_comm]

/-- Primer 3, korak 2: en butan ima 10 atomov H, zato 5 H₂O.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#primer3-vodik
besedilo: »Vodik: $10$ atomov H, zato $5\,\mathrm{H_2O}$.« -/
theorem primer3_vodik (x : ℕ) : C4H10 .H = 10 ∧ (atomi [(1, C4H10)] .H = atomi [(4, CO2), (x, H2O)] .H ↔ x = 5) := by
  refine ⟨rfl, ?_⟩
  simp [atomi, C4H10, CO2, H2O]; omega

/-- Primer 3, korak 3: desno je 13 atomov kisika; levo bi potrebovali 13/2 molekule O₂, kar ni celo število.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#primer3-kisik
besedilo: »Kisik desno: $4 \cdot 2 + 5 \cdot 1 = 13$ atomov. To bi dalo $\tfrac{13}{2}\,\mathrm{O_2}$, kar ni celo število.« -/
theorem primer3_kisik : atomi [(4, CO2), (5, H2O)] .O = 4 * 2 + 5 * 1 ∧ 4 * 2 + 5 * 1 = 13 ∧ (13 / 2 : ℝ) * O2 .O = 13 ∧
    ¬ ∃ x : ℕ, (x : ℝ) = 13 / 2 := by
  refine ⟨rfl, rfl, by norm_num [O2], ?_⟩
  rintro ⟨x, hx⟩
  have : 2 * x = 13 := by exact_mod_cast (by linarith : (2 : ℝ) * x = 13)
  omega

/-- Primer 3, korak 4: 2 C₄H₁₀ + 13 O₂ → 8 CO₂ + 10 H₂O; preverba C 8 = 8, H 20 = 20, O 26 = 16 + 10.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#primer3-enacba
besedilo: »Vse koeficiente pomnožimo z $2$: $\mathrm{2\,C_4H_{10} + 13\,O_2 \rightarrow 8\,CO_2 + 10\,H_2O}$. Preverba: C $8 = 8$, H $20 = 20$, O $26 = 16 + 10$.« -/
theorem primer3_enacba : Urejena [(2, C4H10), (13, O2)] [(8, CO2), (10, H2O)] ∧
    atomi [(2, C4H10), (13, O2)] .C = 8 ∧ atomi [(8, CO2), (10, H2O)] .C = 8 ∧
    atomi [(2, C4H10), (13, O2)] .H = 20 ∧ atomi [(8, CO2), (10, H2O)] .H = 20 ∧
    atomi [(2, C4H10), (13, O2)] .O = 26 ∧ atomi [(8, CO2)] .O = 16 ∧ atomi [(10, H2O)] .O = 10 ∧ 26 = 16 + 10 :=
  ⟨by intro e; cases e <;> rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- Koeficienti gorenja butana so najmanjši celi: vsaka ureditev je njihov večkratnik.
pomozno -/
theorem butan_najmanjsi : Urejena [(2, C4H10), (13, O2)] [(8, CO2), (10, H2O)] ∧
    ∀ a b c d : ℕ, Urejena [(a, C4H10), (b, O2)] [(c, CO2), (d, H2O)] ↔
      ∃ k : ℕ, a = 2 * k ∧ b = 13 * k ∧ c = 8 * k ∧ d = 10 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c d => ⟨fun h => ?_, ?_⟩⟩
  · have hC := h .C
    have hH := h .H
    have hO := h .O
    simp [atomi, C4H10, O2, CO2, H2O] at hC hH hO
    exact ⟨d / 10, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl, rfl⟩ e
    cases e <;> simp [atomi, C4H10, O2, CO2, H2O] <;> ring

/-- Primer 3, korak 5: CO₂ nastane štirikrat toliko, kot zgori butana; iz 0,50 mol nastane 2,0 mol.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#primer3-co2
besedilo: »$\mathrm{CO_2}$: koeficienta sta $8$ in $2$, zato na $2\,\mathrm{mol}$ butana nastane $8\,\mathrm{mol}$, torej štirikrat več: $n(\mathrm{CO_2}) = 0{,}50 \cdot 4 = 2{,}0\,\mathrm{mol}$.« -/
theorem primer3_co2 (a b c d : ℝ) (h : Ohranitev [(a, C4H10), (b, O2)] [(c, CO2), (d, H2O)]) :
    c = a * 4 ∧ (a = 2 → c = 8) ∧ (a = 0.50 → c = 0.50 * 4 ∧ c = 2.0) := by
  obtain ⟨h1, h2, h3⟩ := (oh_butan a b c d).1 h
  refine ⟨by linarith, fun ha => by linarith, fun ha => ?_⟩
  constructor <;> linarith

example := (primer3_co2 0.5 3.25 2 2.5 ((oh_butan _ _ _ _).2 (by norm_num))).2.2 (by norm_num)

/-- Primer 3, korak 6: kisika se porabi 0,50 · 13/2 = 3,25 mol.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#primer3-o2
besedilo: »$\mathrm{O_2}$: koeficienta sta $13$ in $2$, zato $n(\mathrm{O_2}) = 0{,}50 \cdot \dfrac{13}{2} = 3{,}25\,\mathrm{mol}$.« -/
theorem primer3_o2 (a b c d : ℝ) (h : Ohranitev [(a, C4H10), (b, O2)] [(c, CO2), (d, H2O)]) :
    b = a * (13 / 2) ∧ (a = 0.50 → b = 0.50 * (13 / 2) ∧ b = 3.25) := by
  obtain ⟨h1, h2, h3⟩ := (oh_butan a b c d).1 h
  refine ⟨by linarith, fun ha => ?_⟩
  constructor <;> linarith

example := (primer3_o2 0.5 3.25 2 2.5 ((oh_butan _ _ _ _).2 (by norm_num))).2 (by norm_num)

/-- Primer 4, korak 1: v Ca₃(PO₄)₂ so 3 atomi Ca, zato 3 Ca(OH)₂.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#primer4-kalcij
besedilo: »Kalcij: desno $3$ atomi, zato $3\,\mathrm{Ca(OH)_2}$.« -/
theorem primer4_kalcij (x : ℕ) : Ca3PO42 .Ca = 3 ∧ (atomi [(x, CaOH2)] .Ca = atomi [(1, Ca3PO42)] .Ca ↔ x = 3) := by
  refine ⟨rfl, ?_⟩
  simp [atomi, CaOH2, OH, Ca3PO42, PO4]

/-- Primer 4, korak 2: v Ca₃(PO₄)₂ sta 2 skupini PO₄ (vsaka z enim P), zato 2 H₃PO₄.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#primer4-fosfat
besedilo: »Fosfat: desno $2$ skupini $\mathrm{PO_4}$, zato $2\,\mathrm{H_3PO_4}$.« -/
theorem primer4_fosfat (x : ℕ) : (∀ e, Ca3PO42 e = (if e matches .Ca then 3 else 0) + 2 * PO4 e) ∧
    (atomi [(x, H3PO4)] .P = atomi [(1, Ca3PO42)] .P ↔ x = 2) := by
  refine ⟨fun e => rfl, ?_⟩
  simp [atomi, H3PO4, Ca3PO42, PO4]

/-- Primer 4, korak 3: levo je 3 · 2 + 2 · 3 = 12 atomov H.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#primer4-vodik
besedilo: »Vodik levo: $3 \cdot 2 + 2 \cdot 3 = 12$ atomov.« -/
theorem primer4_vodik : atomi [(3, CaOH2), (2, H3PO4)] .H = 3 * 2 + 2 * 3 ∧ 3 * 2 + 2 * 3 = 12 := ⟨rfl, rfl⟩

/-- Primer 4, odgovor: urejena enačba; 12 atomov H je v 6 molekulah vode; kisik zunaj fosfata je 3 · 2 = 6 levo in 6 desno.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#primer4-odgovor
besedilo: »$\mathrm{3\,Ca(OH)_2 + 2\,H_3PO_4 \rightarrow Ca_3(PO_4)_2 + 6\,H_2O}$. Iz $12$ atomov H nastane $6$ molekul vode. Kisik zunaj fosfata: levo $3 \cdot 2 = 6$ v skupinah OH, desno $6$ v vodi.« -/
theorem primer4_odgovor : Urejena [(3, CaOH2), (2, H3PO4)] [(1, Ca3PO42), (6, H2O)] ∧
    (∀ x : ℕ, atomi [(x, H2O)] .H = 12 ↔ x = 6) ∧ atomi [(3, fun e => 2 * OH e)] .O = 3 * 2 ∧ 3 * 2 = 6 ∧
    atomi [(6, H2O)] .O = 6 := by
  refine ⟨by intro e; cases e <;> rfl, fun x => ?_, rfl, rfl, rfl⟩
  simp [atomi, H2O]; omega

/-- Napaka »koeficient velja samo za prvi atom«: 3 CO₂ so 3 atomi C in 6 atomov O (ne 2).
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#napaka-koeficient
besedilo: »**Koeficient velja samo za prvi atom.** V $\mathrm{3\,CO_2}$ učenec našteje $3$ atome C in samo $2$ atoma O. Koeficient pomnoži celo formulo: $3$ atomi C in $6$ atomov O.« -/
theorem napaka_koeficient : atomi [(3, CO2)] .C = 3 ∧ atomi [(3, CO2)] .O = 6 ∧ atomi [(3, CO2)] .O ≠ 2 :=
  ⟨rfl, rfl, by decide⟩

/-- Napaka z oklepajem: 40 + 16 + 2 = 58 ni molska masa Ca(OH)₂; prav je 40 + 2 · (16 + 1) = 74.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#napaka-oklepaj
besedilo: »**Oklepaj pri molski masi.** $M(\mathrm{Ca(OH)_2}) = 40 + 16 + 2 = 58$ je napačno, ker indeks $2$ velja za cel $\mathrm{OH}$. Prav je $40 + 2 \cdot (16 + 1) = 74\,\mathrm{g/mol}$.« -/
theorem napaka_oklepaj : 40 + 16 + 2 = 58 ∧ M CaOH2 ≠ 58 ∧ M CaOH2 = 40 + 2 * (16 + 1) ∧ M CaOH2 = 74 :=
  ⟨rfl, by decide, rfl, rfl⟩

/-- 1 mol vode ima maso 18 g, 1 mol kisika 32 g, torej ne enako.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#napaka-enaka-masa
besedilo: »**En mol vsake snovi tehta enako.** Mol je enota za množino snovi (določeno število delcev), ne za maso. $1\,\mathrm{mol}$ vode tehta $18\,\mathrm{g}$, $1\,\mathrm{mol}$ kisika $32\,\mathrm{g}$.« -/
theorem napaka_enaka_masa : 1 * M H2O = 18 ∧ 1 * M O2 = 32 ∧ 1 * M H2O ≠ 1 * M O2 := ⟨rfl, rfl, by decide⟩

/-- Koeficienta 2 in 1 nista razmerje mas: 2 g vodika ne reagira z 1 g kisika, ampak s 16 g.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#napaka-razmerje-mas
besedilo: »**Koeficienti so razmerje mas.** Iz $\mathrm{2\,H_2 + O_2}$ ne sledi, da $2\,\mathrm{g}$ vodika reagirata z $1\,\mathrm{g}$ kisika. Koeficienti štejejo delce oziroma mole; maso dobiš šele z molsko maso.« -/
theorem napaka_razmerje_mas (a b c : ℝ) (h : Ohranitev [(a, H2), (b, O2)] [(c, H2O)]) (ha : a * M H2 = 2) :
    b * M O2 = 16 ∧ b * M O2 ≠ 1 := by
  obtain ⟨h1, h2⟩ := (oh_voda a b c).1 h
  norm_num [mH2, mO2] at ha ⊢
  have h3 : b * 32 = 16 := by linarith
  exact ⟨h3, by rw [h3]; norm_num⟩

example := napaka_razmerje_mas 1 0.5 1 ((oh_voda _ _ _).2 (by norm_num)) (by norm_num [mH2])

/-- Povzetek: v vsaki urejeni enačbi je na obeh straneh enako atomov vsakega elementa, zato je enaka tudi skupna masa.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#ohranitev-mase
besedilo: »Pri reakciji se atomi le preuredijo, zato ima urejena enačba na obeh straneh enako atomov vsakega elementa (Lavoisier: masa se ohranja).« -/
theorem ohranitev_mase (L D : List (ℕ × Snov)) (h : Urejena L D) :
    (L.map fun p => p.1 * M p.2).sum = (D.map fun p => p.1 * M p.2).sum := by
  have k : ∀ s : List (ℕ × Snov), (s.map fun p => p.1 * M p.2).sum = (vsi.map fun e => Ar e * atomi s e).sum := by
    intro s
    induction s with
    | nil => simp [atomi, vsi]
    | cons p s ih =>
      have h2 : ∀ e, atomi (p :: s) e = p.1 * p.2 e + atomi s e := by intro e; simp [atomi]
      rw [List.map_cons, List.sum_cons, ih]
      simp only [h2, M, vsi, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
      ring
  rw [k, k]
  exact congrArg _ (List.map_congr_left fun e _ => by rw [h e])

example := ohranitev_mase [(2, H2), (1, O2)] [(2, H2O)] voda_urejena.1

/-- Povzetek: en mol je 6,02 · 10²³ delcev in `N = n · N_A`; enaki množini imata enako število delcev in obratno.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#povzetek-mol
besedilo: »Mol je $6{,}02 \cdot 10^{23}$ delcev ($N_A$); $N = n \cdot N_A$.« -/
theorem povzetek_mol (n N : ℝ) (hN : n = N / NA) : 1 * NA = 6.02 * 10 ^ 23 ∧ N = n * NA ∧
    ∀ n₁ n₂ : ℝ, n₁ * NA = n₂ * NA ↔ n₁ = n₂ := by
  have h : NA ≠ 0 := by norm_num [NA]
  exact ⟨by rw [one_mul, NA], (stevilo_delcev N n).1.2 hN, fun n₁ n₂ => mul_left_inj' h⟩

example := povzetek_mol 1 NA (div_self (by norm_num [NA])).symm

/-- Povzetek: molska masa je vsota relativnih atomskih mas vseh atomov (sešteva se po delih formule), `n = m / M`.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#povzetek-molska
besedilo: »Molska masa $M$ v $\mathrm{g/mol}$ je vsota $A_r$ atomov v formuli; $n = \dfrac{m}{M}$.« -/
theorem povzetek_molska (f g : Snov) (n m : ℝ) (hf : 0 < M f) (hm : m = n * M f) :
    M (fun e => f e + g e) = M f + M g ∧ n = m / M f := by
  refine ⟨?_, (mnozina n m (M f) (by exact_mod_cast hf)).1 hm⟩
  simp only [M, vsi, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  ring

example := povzetek_molska C4H10 O2 2 116 (by decide) (by norm_num [mC4H10])

/-- 58 g butana je en mol molekul.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#butan-en-mol
besedilo: »$58\,\mathrm{g}$ butana je en mol molekul« -/
theorem butan_en_mol (n : ℝ) (h : n * M C4H10 = 58) : n = 1 ∧ n * NA = 6.02 * 10 ^ 23 := by
  norm_num [mC4H10] at h
  have h1 : n = 1 := by linarith
  exact ⟨h1, by rw [h1, one_mul, NA]⟩

example := butan_en_mol 1 (by norm_num [mC4H10])

/-- Za vsaki 2 molekuli butana potrebuješ 13 molekul kisika.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#butan-kisik
besedilo: »za vsaki $2$ molekuli butana potrebuješ $13$ molekul kisika« -/
theorem butan_kisik (x : ℕ) (c d : ℕ) (h : Urejena [(2, C4H10), (x, O2)] [(c, CO2), (d, H2O)]) : x = 13 := by
  obtain ⟨k, h1, h2, h3, h4⟩ := (butan_najmanjsi.2 _ _ _ _).1 h
  omega

example := butan_kisik 13 8 10 butan_najmanjsi.1

/-- Etan, korak 1: 2 atoma C levo, zato 2 CO₂.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#etan-ogljik
besedilo: »Ogljik: $2$ atoma C levo, zato $2\,\mathrm{CO_2}$.« -/
theorem etan_ogljik (x : ℕ) : C2H6 .C = 2 ∧ (atomi [(1, C2H6)] .C = atomi [(x, CO2)] .C ↔ x = 2) := by
  refine ⟨rfl, ?_⟩
  simp [atomi, C2H6, CO2, eq_comm]

/-- Etan, korak 2: 6 atomov H levo, zato 3 H₂O.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#etan-vodik
besedilo: »Vodik: $6$ atomov H levo, zato $3\,\mathrm{H_2O}$.« -/
theorem etan_vodik (x : ℕ) : C2H6 .H = 6 ∧ (atomi [(1, C2H6)] .H = atomi [(x, H2O)] .H ↔ x = 3) := by
  refine ⟨rfl, ?_⟩
  simp [atomi, C2H6, H2O]; omega

/-- Etan, korak 3: desno je 7 atomov kisika, zato levo 7/2 O₂.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#etan-kisik
besedilo: »Kisik desno: $2 \cdot 2 + 3 \cdot 1 = 7$ atomov, zato levo $\tfrac{7}{2}\,\mathrm{O_2}$.« -/
theorem etan_kisik (x : ℝ) : atomi [(2, CO2), (3, H2O)] .O = 2 * 2 + 3 * 1 ∧ 2 * 2 + 3 * 1 = 7 ∧
    (x * O2 .O = 7 ↔ x = 7 / 2) := by
  refine ⟨rfl, rfl, ?_⟩
  norm_num [O2]
  constructor <;> intro h <;> linarith

/-- Etan, korak 4: 2 C₂H₆ + 7 O₂ → 4 CO₂ + 6 H₂O (najmanjši celi koeficienti).
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#etan-enacba
besedilo: »Polovico odpravimo z množenjem z $2$: $\mathrm{2\,C_2H_6 + 7\,O_2 \rightarrow 4\,CO_2 + 6\,H_2O}$.« -/
theorem etan_enacba : Urejena [(2, C2H6), (7, O2)] [(4, CO2), (6, H2O)] ∧
    ∀ a b c d : ℕ, Urejena [(a, C2H6), (b, O2)] [(c, CO2), (d, H2O)] ↔
      ∃ k : ℕ, a = 2 * k ∧ b = 7 * k ∧ c = 4 * k ∧ d = 6 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c d => ⟨fun h => ?_, ?_⟩⟩
  · have hC := h .C
    have hH := h .H
    have hO := h .O
    simp [atomi, C2H6, O2, CO2, H2O] at hC hH hO
    exact ⟨d / 6, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl, rfl⟩ e
    cases e <;> simp [atomi, C2H6, O2, CO2, H2O] <;> ring

/-- Etan, korak 5: preverba C 4 = 4, H 12 = 12, O 14 = 8 + 6.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#etan-preverba
besedilo: »Preverba: C $4 = 4$, H $12 = 12$, O $14 = 8 + 6$.« -/
theorem etan_preverba : atomi [(2, C2H6), (7, O2)] .C = 4 ∧ atomi [(4, CO2), (6, H2O)] .C = 4 ∧
    atomi [(2, C2H6), (7, O2)] .H = 12 ∧ atomi [(4, CO2), (6, H2O)] .H = 12 ∧ atomi [(2, C2H6), (7, O2)] .O = 14 ∧
    atomi [(4, CO2)] .O = 8 ∧ atomi [(6, H2O)] .O = 6 ∧ 14 = 8 + 6 := ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- Etan, korak 6: molska masa etana je 30 g/mol.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#etan-molska
besedilo: »Molska masa: $M(\mathrm{C_2H_6}) = 2 \cdot 12 + 6 \cdot 1 = 30\,\mathrm{g/mol}$.« -/
theorem etan_molska : M C2H6 = 2 * 12 + 6 * 1 ∧ M C2H6 = 30 := ⟨rfl, rfl⟩

/-- Etan, korak 7: 60 g etana je 2 mol in porabi 7 mol kisika.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#etan-poraba
besedilo: »Torej $60\,\mathrm{g}$ etana je $2\,\mathrm{mol}$ in porabi $7\,\mathrm{mol}$ kisika.« -/
theorem etan_poraba (a b c d : ℝ) (h : Ohranitev [(a, C2H6), (b, O2)] [(c, CO2), (d, H2O)]) (hm : a * M C2H6 = 60) :
    a = 2 ∧ b = 7 := by
  obtain ⟨h1, h2, h3⟩ := (oh_etan a b c d).1 h
  norm_num [mC2H6] at hm
  constructor <;> linarith

example := etan_poraba 2 7 4 6 ((oh_etan _ _ _ _).2 (by norm_num)) (by norm_num [mC2H6])

/-- Kviz 1: en mol različnih snovi ima različno maso (voda 18 g, kisik 32 g), število delcev pa je isto.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#kviz1-masa
besedilo: »Ta trditev drži, čeprav imata različno maso: mol je število delcev.« -/
theorem kviz1_masa (a b : ℝ) (ha : a = 1) (hb : b = 1) :
    a * NA = b * NA ∧ a * M H2O = 18 ∧ b * M O2 = 32 ∧ a * M H2O ≠ b * M O2 := by
  subst ha hb; rw [mH2O, mO2]; norm_num

example := kviz1_masa 1 1 rfl rfl

/-- Kviz 2, napačni razlog: skupno število atomov (8 = 2 · 4) se ujema, a to ne zadošča: 4 N₂ → 2 NH₃ ima prav tako na obeh
straneh 8 atomov, pa ni urejena.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#kviz2-vsota
besedilo: »Skupno število atomov se res ujema, a to ni razlog. Ohraniti se mora vsak element posebej, ne le vsota.« -/
theorem kviz2_vsota : (vsi.map (atomi [(1, N2), (3, H2)])).sum = 8 ∧ (vsi.map NH3).sum = 4 ∧
    (vsi.map (atomi [(2, NH3)])).sum = 8 ∧ (vsi.map (atomi [(4, N2)])).sum = (vsi.map (atomi [(2, NH3)])).sum ∧
    ¬ Urejena [(4, N2)] [(2, NH3)] :=
  ⟨rfl, rfl, rfl, rfl, fun h => absurd (h .N) (by decide)⟩

/-- Kviz 2: 2 atoma N dasta dve molekuli NH₃, ki porabita 6 atomov H, to so tri molekule H₂.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#kviz2
besedilo: »Atomi se ohranijo: $2$ atoma N dasta dve molekuli $\mathrm{NH_3}$, ki porabita $2 \cdot 3 = 6$ atomov H, to so tri molekule $\mathrm{H_2}$.« -/
theorem kviz2 (x y : ℕ) : (Urejena [(1, N2), (y, H2)] [(x, NH3)] ↔ x = 2 ∧ y = 3) ∧ N2 .N = 2 ∧
    atomi [(2, NH3)] .H = 2 * 3 ∧ 2 * 3 = 6 ∧ atomi [(3, H2)] .H = 6 := by
  refine ⟨⟨fun h => ?_, ?_⟩, rfl, rfl, rfl, rfl⟩
  · have hN := h .N
    have hH := h .H
    simp [atomi, N2, H2, NH3] at hN hH
    omega
  · rintro ⟨rfl, rfl⟩ e
    cases e <;> rfl

/-- Kviz 3: množina je masa, deljena z molsko maso.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#kviz3-zveza
besedilo: »Zveza $n = \dfrac{m}{M}$ je pravilna; masa se deli z molsko maso.« -/
theorem kviz3_zveza (n m M : ℝ) (hM : 0 < M) (hm : m = n * M) : n = m / M := (mnozina n m M hM).1 hm

example := kviz3_zveza 0.5 37 74 (by norm_num) (by norm_num)

/-- Kviz 3: korak 3 je pravilno izračunan (37/58 je približno 0,64), a z napačno molsko maso.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#kviz3-deljenje
besedilo: »Deljenje je pravilno izračunano, a z napačno molsko maso iz prejšnjega koraka.« -/
theorem kviz3_deljenje : |37 / 58 - (0.64 : ℝ)| < 0.005 ∧ M CaOH2 ≠ 58 := by
  refine ⟨by rw [abs_lt]; constructor <;> norm_num, by decide⟩

/-- Kviz 3: indeks 2 velja za kisik in vodik v skupini OH; 58 je premalo.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#kviz3-indeks
besedilo: »Rezultat ni pravilen: indeks $2$ za oklepajem velja za kisik in za vodik, zato je $58\,\mathrm{g/mol}$ premalo.« -/
theorem kviz3_indeks : CaOH2 .O = 2 * OH .O ∧ CaOH2 .H = 2 * OH .H ∧ 58 < M CaOH2 := ⟨rfl, rfl, by decide⟩

/-- Kviz 3: M = 40 + 2 · (16 + 1) = 74, zato je 37 g Ca(OH)₂ natanko 0,5 mol.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#kviz3
besedilo: »Indeks za oklepajem pomnoži cel $\mathrm{OH}$: $M = 40 + 2 \cdot (16 + 1) = 74\,\mathrm{g/mol}$, zato $n = \dfrac{37}{74} = 0{,}5\,\mathrm{mol}$.« -/
theorem kviz3 (n : ℝ) (h : n * M CaOH2 = 37) : M CaOH2 = 40 + 2 * (16 + 1) ∧ M CaOH2 = 74 ∧ n = 37 / 74 ∧ n = 0.5 := by
  norm_num [mCaOH2] at h
  refine ⟨rfl, rfl, by linarith, by linarith⟩

example := kviz3 0.5 (by norm_num [mCaOH2])

/-- Kviz 4: 4,4 kg je 4400 g; kdor ne pretvori, dobi 4,4/44 = 0,1.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#kviz4-kilogram
besedilo: »Kilogramov nisi pretvoril v grame: $4{,}4\,\mathrm{kg} = 4400\,\mathrm{g}$.« -/
theorem kviz4_kilogram (g kg : ℝ) (hkg : kg = 1000 * g) : 4.4 * kg = 4400 * g ∧ (4.4 : ℝ) / M CO2 = 0.1 ∧
    (4400 : ℝ) / M CO2 ≠ 0.1 := by
  refine ⟨by rw [hkg]; ring, by norm_num [mCO2], by norm_num [mCO2]⟩

example := kviz4_kilogram 1 1000 (by norm_num)

/-- Kviz 4: z napačno molsko maso 12 + 16 = 28 dobiš okoli 157; prava je 44.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#kviz4-indeks
besedilo: »Za $M(\mathrm{CO_2})$ si vzel $12 + 16 = 28$. Indeks $2$ pomeni dva atoma kisika: $M = 44\,\mathrm{g/mol}$.« -/
theorem kviz4_indeks : 12 + 16 = 28 ∧ |4400 / 28 - (157 : ℝ)| < 0.5 ∧ CO2 .O = 2 ∧ M CO2 = 44 ∧ M CO2 ≠ 28 := by
  refine ⟨rfl, by rw [abs_lt]; constructor <;> norm_num, rfl, rfl, by decide⟩

/-- Kviz 4: množenje namesto deljenja da 193600; prava množina je `n = m / M`.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#kviz4-mnozenje
besedilo: »Maso si pomnožil z molsko maso. Množina je $n = \dfrac{m}{M}$.« -/
theorem kviz4_mnozenje (n : ℝ) (h : 4400 = n * M CO2) : 4400 * M CO2 = 193600 ∧ n = 4400 / M CO2 ∧ n ≠ 193600 := by
  have h1 := (mnozina n 4400 (M CO2) (by norm_num [mCO2])).1 h
  exact ⟨rfl, h1, by rw [h1]; norm_num [mCO2]⟩

example := kviz4_mnozenje 100 (by norm_num [mCO2])

/-- Kviz 4: 4400 g CO₂ je 100 mol.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#kviz4
besedilo: »$M(\mathrm{CO_2}) = 12 + 2 \cdot 16 = 44\,\mathrm{g/mol}$, $n = \dfrac{4400\,\mathrm{g}}{44\,\mathrm{g/mol}} = 100\,\mathrm{mol}$.« -/
theorem kviz4 (n : ℝ) (h : n * M CO2 = 4400) : M CO2 = 12 + 2 * 16 ∧ M CO2 = 44 ∧ n = 4400 / 44 ∧ n = 100 := by
  norm_num [mCO2] at h
  refine ⟨rfl, rfl, by linarith, by linarith⟩

example := kviz4 100 (by norm_num [mCO2])

/-- Kviz 5: urejena enačba gorenja propana z najmanjšimi celimi koeficienti.
trditev: KEM-TEK-OS/urejanje-enacb-in-mnozina-snovi#kviz5
besedilo: »$\mathrm{C_3H_8 + 5\,O_2 \rightarrow 3\,CO_2 + 4\,H_2O}$« -/
theorem kviz5 : Urejena [(1, C3H8), (5, O2)] [(3, CO2), (4, H2O)] ∧
    ∀ a b c d : ℕ, Urejena [(a, C3H8), (b, O2)] [(c, CO2), (d, H2O)] ↔
      ∃ k : ℕ, a = 1 * k ∧ b = 5 * k ∧ c = 3 * k ∧ d = 4 * k := by
  refine ⟨by intro e; cases e <;> rfl, fun a b c d => ⟨fun h => ?_, ?_⟩⟩
  · have hC := h .C
    have hH := h .H
    have hO := h .O
    simp [atomi, C3H8, O2, CO2, H2O] at hC hH hO
    exact ⟨d / 4, by omega⟩
  · rintro ⟨k, rfl, rfl, rfl, rfl⟩ e
    cases e <;> simp [atomi, C3H8, O2, CO2, H2O] <;> ring

end Evklid.Lekcije.KEM_TEK_OS.UrejanjeEnacbInMnozinaSnovi
