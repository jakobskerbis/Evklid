/-
vir: content/lessons/KEM-OS-9/racunanje-z-mnozino-snovi.md
sha256: d4458d337a75540e5edf94a64ade71e7691bc2bd7860af21c390a1d4a9b58c76
Model: mase so realna števila v gramih, množine `n` v mol, molske mase v g/mol, število delcev `N` je realno število. Formula snovi
je število atomov vsakega elementa, molska masa je vsota atomskih mas iz lekcije (v mol je `N_A = 6,02 · 10²³` delcev). Predpostavki
nalog sta pomena molske mase in Avogadrove konstante: `m = n · M` in `N = n · N_A`. Kilogram je 1000 g. Približki so dokazani z mejami, ki
ustrezajo zapisanim mestom.
Ni v Leanu: molske mase v razdelku 5 (podatki), preverjanje z enotami, navodila za reševanje, shema poti `m → n → N`, zgodbi in
smiselnost rezultata pri zlatu, vrednosti `N_A` in atomskih mas (izmerjeni).
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_OS_9.RacunanjeZMnozinoSnovi

/-- Kemijski elementi, ki nastopajo v lekciji. -/
inductive El
  | H | C | O | Na | Al | Cl | Fe | Cu | Au

/-- Formula snovi: koliko atomov vsakega elementa je v enem delcu (molekuli ali formulski enoti). -/
abbrev Snov := El → ℕ

/-- Vsi elementi lekcije. -/
def vsi : List El := [.H, .C, .O, .Na, .Al, .Cl, .Fe, .Cu, .Au]

/-- Relativne atomske mase, zaokrožene kot v lekciji. -/
noncomputable def Ar : El → ℝ
  | .H => 1
  | .C => 12
  | .O => 16
  | .Na => 23
  | .Al => 27
  | .Cl => 35.5
  | .Fe => 56
  | .Cu => 63.5
  | .Au => 197

/-- Molska masa (g/mol): vsota relativnih atomskih mas vseh atomov v formuli. -/
noncomputable def M (f : Snov) : ℝ := (vsi.map fun e => Ar e * f e).sum

/-- Število atomov elementa `e` na eni strani enačbe s koeficienti. -/
def atomi (s : List (ℕ × Snov)) (e : El) : ℕ := (s.map fun p => p.1 * p.2 e).sum

/-- Enačba je urejena: vsak element ima na obeh straneh enako število atomov. -/
def Urejena (L D : List (ℕ × Snov)) : Prop := ∀ e, atomi L e = atomi D e

/-- Množina (mol) atomov elementa `e` v danih množinah snovi. -/
def molAtomov (s : List (ℝ × Snov)) (e : El) : ℝ := (s.map fun p => p.1 * (p.2 e : ℝ)).sum

/-- Porabljene množine `L` in nastale množine `D` ohranijo atome vsakega elementa. -/
def Ohranitev (L D : List (ℝ × Snov)) : Prop := ∀ e, molAtomov L e = molAtomov D e

/-- Avogadrova konstanta (1/mol), vrednost iz lekcije. -/
noncomputable def NA : ℝ := 6.02 * 10 ^ 23

/-- Aluminij Al. -/
def Al : Snov | .Al => 1 | _ => 0
/-- Zlato Au. -/
def Au : Snov | .Au => 1 | _ => 0
/-- Železo Fe. -/
def Fe : Snov | .Fe => 1 | _ => 0
/-- Baker Cu. -/
def Cu : Snov | .Cu => 1 | _ => 0
/-- Voda H₂O. -/
def H2O : Snov | .H => 2 | .O => 1 | _ => 0
/-- Ogljikov dioksid CO₂. -/
def CO2 : Snov | .C => 1 | .O => 2 | _ => 0
/-- Natrijev klorid NaCl. -/
def NaCl : Snov | .Na => 1 | .Cl => 1 | _ => 0
/-- Natrijev hidroksid NaOH. -/
def NaOH : Snov | .Na => 1 | .O => 1 | .H => 1 | _ => 0

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mAl : M Al = 27 := by norm_num [M, vsi, Ar, Al]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mAu : M Au = 197 := by norm_num [M, vsi, Ar, Au]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mFe : M Fe = 56 := by norm_num [M, vsi, Ar, Fe]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mCu : M Cu = 63.5 := by norm_num [M, vsi, Ar, Cu]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mH2O : M H2O = 18 := by norm_num [M, vsi, Ar, H2O]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mCO2 : M CO2 = 44 := by norm_num [M, vsi, Ar, CO2]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mNaCl : M NaCl = 58.5 := by norm_num [M, vsi, Ar, NaCl]

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mNaOH : M NaOH = 40 := by norm_num [M, vsi, Ar, NaOH]

/-- Avogadrova konstanta je pozitivna.
pomozno -/
theorem NA_poz : 0 < NA := by norm_num [NA]

/-- V 10 g aluminija je več kot sedemkrat toliko atomov kot v 10 g zlata.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#vec-kot-sedemkrat
besedilo: »Pa vendar je v aluminiju več kot sedemkrat več atomov kot v zlatu.« -/
theorem vec_kot_sedemkrat (a z : ℝ) (ha : 10 = a * M Al) (hz : 10 = z * M Au) : 7 * (z * NA) < a * NA := by
  rw [mAl] at ha; rw [mAu] at hz
  have := NA_poz
  have h : 7 * z < a := by linarith
  nlinarith

example := vec_kot_sedemkrat (10 / 27) (10 / 197) (by rw [mAl]; norm_num) (by rw [mAu]; norm_num)

/-- Množina 10 g aluminija.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#mnozina-al
besedilo: »$$n(\mathrm{Al}) = \frac{10\,\mathrm{g}}{27\,\mathrm{g/mol}} \approx 0{,}370\,\mathrm{mol}$$« -/
theorem mnozina_al (n : ℝ) (h : 10 = n * M Al) : n = 10 / 27 ∧ |n - 0.370| < 0.0005 := by
  rw [mAl] at h
  have : n = 10 / 27 := by linarith
  subst this
  exact ⟨rfl, by rw [abs_lt]; constructor <;> norm_num⟩

example := mnozina_al (10 / 27) (by rw [mAl]; norm_num)

/-- Množina 10 g zlata.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#mnozina-au
besedilo: »$$n(\mathrm{Au}) = \frac{10\,\mathrm{g}}{197\,\mathrm{g/mol}} \approx 0{,}0508\,\mathrm{mol}$$« -/
theorem mnozina_au (n : ℝ) (h : 10 = n * M Au) : n = 10 / 197 ∧ |n - 0.0508| < 0.00005 := by
  rw [mAu] at h
  have : n = 10 / 197 := by linarith
  subst this
  exact ⟨rfl, by rw [abs_lt]; constructor <;> norm_num⟩

example := mnozina_au (10 / 197) (by rw [mAu]; norm_num)

/-- Razmerje mas enega atoma zlata in aluminija je 197/27 ≈ 7,3; pri vsaki masi `m > 0` je tolikokrat manj atomov zlata.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#razmerje-atomov
besedilo: »Atom zlata je približno $7{,}3$-krat težji od atoma aluminija. Zato je v enaki masi zlata $7{,}3$-krat manj atomov.« -/
theorem razmerje_atomov : |M Au / NA / (M Al / NA) - 7.3| < 0.05 ∧
    ∀ m a z : ℝ, 0 < m → m = a * M Al → m = z * M Au → a * NA / (z * NA) = M Au / NA / (M Al / NA) := by
  have hN := NA_poz.ne'
  have e : M Au / NA / (M Al / NA) = 197 / 27 := by rw [mAu, mAl]; field_simp
  rw [e]
  refine ⟨by rw [abs_lt]; constructor <;> norm_num, fun m a z hm ha hz => ?_⟩
  rw [mAl] at ha; rw [mAu] at hz
  have hz0 : z ≠ 0 := by rintro rfl; linarith
  rw [mul_div_mul_right _ _ hN, div_eq_div_iff hz0 (by norm_num)]
  linarith

example := razmerje_atomov.2 (27 * 197) 197 27 (by norm_num) (by rw [mAl]; norm_num) (by rw [mAu])

/-- V 27 g aluminija in 197 g zlata je enako atomov: po en mol.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#en-mol-obeh
besedilo: »Enako. Oba vzorca imata maso, enako svoji molski masi, zato je v vsakem $1\,\mathrm{mol}$ atomov, to je $6{,}02 \cdot 10^{23}$. Zlato je več kot sedemkrat težje, atomov pa ni več.« -/
theorem en_mol_obeh (a z : ℝ) (ha : 27 = a * M Al) (hz : 197 = z * M Au) :
    a = 1 ∧ z = 1 ∧ a * NA = 6.02 * 10 ^ 23 ∧ z * NA = a * NA ∧ M Al * 7 < M Au := by
  rw [mAl] at ha; rw [mAu] at hz
  have h1 : a = 1 := by linarith
  have h2 : z = 1 := by linarith
  subst h1; subst h2
  rw [mAl, mAu]
  norm_num [NA]

example := en_mol_obeh 1 1 (by rw [mAl]; norm_num) (by rw [mAu]; norm_num)

/-- Zmnožek `m · N_A` da pravo število delcev samo pri molski masi 1 g/mol.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#masa-krat-avogadro
besedilo: »Nekateri pomnožijo maso z Avogadrovo konstanto, $m \cdot N_A$ (napačno)« -/
theorem masa_krat_avogadro (m n Mm : ℝ) (hm : 0 < m) (h : m = n * Mm) : m * NA = n * NA ↔ Mm = 1 := by
  have hn : n ≠ 0 := by rintro rfl; linarith
  rw [mul_left_inj' NA_poz.ne', h]
  constructor
  · intro h'; exact mul_left_cancel₀ hn (by linarith)
  · rintro rfl; ring

example := masa_krat_avogadro 54 2 27 (by norm_num) (by norm_num)

/-- Masa, množina in molska masa: obrazca sta enakovredna.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#obrazca-masa
besedilo: »$$n = \frac{m}{M} \qquad m = n \cdot M$$« -/
theorem obrazca_masa (n m Mm : ℝ) (hM : 0 < Mm) : n = m / Mm ↔ m = n * Mm := by
  rw [eq_div_iff hM.ne', eq_comm]

example := obrazca_masa 2 54 27 (by norm_num)

/-- Število delcev in množina: obrazca sta enakovredna.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#obrazca-stevilo
besedilo: »$$N = n \cdot N_A \qquad n = \frac{N}{N_A}$$« -/
theorem obrazca_stevilo (n N : ℝ) : N = n * NA ↔ n = N / NA := by
  rw [eq_div_iff NA_poz.ne', eq_comm]

/-- V enem molu vode sta 2 mol atomov vodika in 1 mol atomov kisika.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#atomi-v-vodi
besedilo: »Vsaka molekula ima dva atoma vodika, zato je atomov vodika $2\,\mathrm{mol}$, atomov kisika pa $1\,\mathrm{mol}$« -/
theorem atomi_v_vodi : H2O .H = 2 ∧ molAtomov [(1, H2O)] .H = 2 ∧ molAtomov [(1, H2O)] .O = 1 := by
  refine ⟨rfl, ?_, ?_⟩ <;> norm_num [molAtomov, H2O]

/-- Molekula CO₂ ima tri atome, zato je v enem molu molekul 3 mol atomov.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#atomi-v-co2
besedilo: »Več, trikrat. Vsaka molekula ima $3$ atome ($1$ C in $2$ O), zato so v $1\,\mathrm{mol}$ molekul $3\,\mathrm{mol}$ atomov: $3 \cdot 6{,}02 \cdot 10^{23} = 1{,}806 \cdot 10^{24}$ atomov.« -/
theorem atomi_v_co2 : CO2 .C = 1 ∧ CO2 .O = 2 ∧ (vsi.map CO2).sum = 3 ∧
    molAtomov [(1, CO2)] .C + molAtomov [(1, CO2)] .O = 3 ∧ 3 * NA = 3 * 6.02 * 10 ^ 23 ∧ 3 * NA = 1.806 * 10 ^ 24 := by
  refine ⟨rfl, rfl, rfl, ?_, ?_, ?_⟩ <;> norm_num [molAtomov, CO2, NA]

/-- Množenje z `N_A` spremeni samo število pred potenco; premik vejice za eno mesto poveča eksponent za 1.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#potence
besedilo: »Ko množiš z $N_A$, množiš samo število pred potenco, potenca ostane: $0{,}5 \cdot 6{,}02 \cdot 10^{23} = 3{,}01 \cdot 10^{23}$. Če je število pred potenco $10$ ali več, rezultat zapišeš drugače: $12{,}04 \cdot 10^{23} = 1{,}204 \cdot 10^{24}$. Vejica se premakne za eno mesto v levo, eksponent se poveča za $1$.« -/
theorem potence : (∀ a : ℝ, a * (6.02 * 10 ^ 23) = a * 6.02 * 10 ^ 23) ∧ (0.5 * 6.02 * 10 ^ 23 : ℝ) = 3.01 * 10 ^ 23 ∧
    (12.04 * 10 ^ 23 : ℝ) = 1.204 * 10 ^ 24 ∧ ∀ (x : ℝ) (k : ℕ), x * 10 ^ k = x / 10 * 10 ^ (k + 1) :=
  ⟨fun a => by ring, by norm_num, by norm_num, fun x k => by rw [pow_succ]; ring⟩

/-- Struna, obrazec: najprej množina, nato število atomov.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#struna-obrazec
besedilo: »$n = \dfrac{m}{M}$, nato $N = n \cdot N_A$« -/
theorem struna_obrazec (m n N Mm : ℝ) (hM : 0 < Mm) (h : m = n * Mm) (hN : N = n * NA) :
    n = m / Mm ∧ N = m / Mm * NA := by
  have := (obrazca_masa n m Mm hM).2 h
  exact ⟨this, by rw [hN, this]⟩

example := struna_obrazec 54 2 (2 * NA) 27 (by norm_num) (by norm_num) rfl

/-- Struna, množina železa.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#struna-mnozina
besedilo: »$$n = \frac{0{,}56\,\mathrm{g}}{56\,\mathrm{g/mol}} = 0{,}01\,\mathrm{mol}$$« -/
theorem struna_mnozina (n : ℝ) (h : 0.56 = n * M Fe) : n = 0.56 / 56 ∧ n = 0.01 := by
  rw [mFe] at h
  constructor <;> linarith

example := struna_mnozina 0.01 (by rw [mFe]; norm_num)

/-- Struna, število atomov železa.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#struna-atomi
besedilo: »$$N = 0{,}01 \cdot 6{,}02 \cdot 10^{23} = 6{,}02 \cdot 10^{21}$$« -/
theorem struna_atomi (n N : ℝ) (h : 0.56 = n * M Fe) (hN : N = n * NA) :
    N = 0.01 * 6.02 * 10 ^ 23 ∧ N = 6.02 * 10 ^ 21 := by
  rw [hN, (struna_mnozina n h).2]
  norm_num [NA]

example := struna_atomi 0.01 (0.01 * NA) (by rw [mFe]; norm_num) rfl

/-- Struna je stotina mola, zato ima stotino od `N_A` atomov.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#struna-smiselnost
besedilo: »struna je stotina mola, zato ima stotino od $6{,}02 \cdot 10^{23}$ atomov.« -/
theorem struna_smiselnost (n : ℝ) (h : 0.56 = n * M Fe) : n = 1 / 100 ∧ n * NA = 6.02 * 10 ^ 23 / 100 := by
  rw [(struna_mnozina n h).2]
  norm_num [NA]

example := struna_smiselnost 0.01 (by rw [mFe]; norm_num)

/-- Voda, obrazec: molekul je `m / M · N_A`, atomov vodika dvakrat toliko.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#voda-obrazec
besedilo: »$n = \dfrac{m}{M}$, nato $N = n \cdot N_A$; atomov vodika je $2$-krat več kot molekul vode.« -/
theorem voda_obrazec (m n N Hn : ℝ) (h : m = n * M H2O) (hN : N = n * NA) (hH : Hn = molAtomov [(n, H2O)] .H * NA) :
    n = m / M H2O ∧ N = m / M H2O * NA ∧ Hn = 2 * N := by
  have hM : 0 < M H2O := by rw [mH2O]; norm_num
  have h1 := struna_obrazec m n N _ hM h hN
  refine ⟨h1.1, h1.2, ?_⟩
  rw [hH, hN]
  simp [molAtomov, H2O]
  ring

example := voda_obrazec 9 0.5 (0.5 * NA) _ (by rw [mH2O]; norm_num) rfl rfl

/-- Voda, množina.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#voda-mnozina
besedilo: »**Množina:** $n = \dfrac{9\,\mathrm{g}}{18\,\mathrm{g/mol}} = 0{,}5\,\mathrm{mol}$.« -/
theorem voda_mnozina (n : ℝ) (h : 9 = n * M H2O) : n = 9 / 18 ∧ n = 0.5 := by
  rw [mH2O] at h
  constructor <;> linarith

example := voda_mnozina 0.5 (by rw [mH2O]; norm_num)

/-- Voda, število molekul.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#voda-molekule
besedilo: »**Število molekul:** $N = n \cdot N_A = 0{,}5 \cdot 6{,}02 \cdot 10^{23} = 3{,}01 \cdot 10^{23}$ molekul.« -/
theorem voda_molekule (n N : ℝ) (h : 9 = n * M H2O) (hN : N = n * NA) :
    N = 0.5 * 6.02 * 10 ^ 23 ∧ N = 3.01 * 10 ^ 23 := by
  rw [hN, (voda_mnozina n h).2]
  norm_num [NA]

example := voda_molekule 0.5 (0.5 * NA) (by rw [mH2O]; norm_num) rfl

/-- Voda, atomi vodika.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#voda-vodik
besedilo: »**Atomi vodika:** vsaka molekula $\mathrm{H_2O}$ ima 2 atoma vodika, zato $2 \cdot 3{,}01 \cdot 10^{23} = 6{,}02 \cdot 10^{23}$ atomov vodika.« -/
theorem voda_vodik (n : ℝ) (h : 9 = n * M H2O) : H2O .H = 2 ∧ molAtomov [(n, H2O)] .H * NA = 2 * (3.01 * 10 ^ 23) ∧
    molAtomov [(n, H2O)] .H * NA = 6.02 * 10 ^ 23 := by
  rw [(voda_mnozina n h).2]
  refine ⟨rfl, ?_, ?_⟩ <;> norm_num [molAtomov, H2O, NA]

example := voda_vodik 0.5 (by rw [mH2O]; norm_num)

/-- Voda, preizkus: 0,5 mol vode vsebuje 1 mol atomov vodika.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#voda-preizkus
besedilo: »$0{,}5\,\mathrm{mol}$ vode vsebuje $1\,\mathrm{mol}$ atomov vodika, to je ravno $6{,}02 \cdot 10^{23}$ atomov.« -/
theorem voda_preizkus : molAtomov [(0.5, H2O)] .H = 1 ∧ molAtomov [(0.5, H2O)] .H * NA = 6.02 * 10 ^ 23 := by
  constructor <;> norm_num [molAtomov, H2O, NA]

/-- Voda, odgovor.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#voda-odgovor
besedilo: »Odgovor: v požirku je $3{,}01 \cdot 10^{23}$ molekul vode in $6{,}02 \cdot 10^{23}$ atomov vodika.« -/
theorem voda_odgovor (n : ℝ) (h : 9 = n * M H2O) :
    n * NA = 3.01 * 10 ^ 23 ∧ molAtomov [(n, H2O)] .H * NA = 6.02 * 10 ^ 23 :=
  ⟨(voda_molekule n _ h rfl).2, (voda_vodik n h).2.2⟩

example := voda_odgovor 0.5 (by rw [mH2O]; norm_num)

/-- Zlato, obrazec za obratno pot.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#zlato-obrazec
besedilo: »$n = \dfrac{N}{N_A}$, nato $m = n \cdot M$« -/
theorem zlato_obrazec (m n N Mm : ℝ) (h : m = n * Mm) (hN : N = n * NA) : n = N / NA ∧ m = N / NA * Mm := by
  have := (obrazca_stevilo n N).1 hN
  exact ⟨this, by rw [h, ← this]⟩

example := zlato_obrazec 54 2 (2 * NA) 27 (by norm_num) rfl

/-- Zlato: 3,01 je polovica od 6,02, 10²⁰ je tisočina od 10²³, polovica tisočine je 0,0005.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#zlato-razclenitev
besedilo: »$3{,}01$ je polovica od $6{,}02$; $10^{20}$ pa je tisočina od $10^{23}$. Polovica tisočine je $0{,}0005$« -/
theorem zlato_razclenitev : (3.01 : ℝ) = 6.02 / 2 ∧ (10 ^ 20 : ℝ) = 10 ^ 23 / 1000 ∧ (1 / 1000 / 2 : ℝ) = 0.0005 := by
  norm_num

/-- Zlato, množina.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#zlato-mnozina
besedilo: »$$n = \frac{3{,}01 \cdot 10^{20}}{6{,}02 \cdot 10^{23}\,\mathrm{mol^{-1}}} = 0{,}0005\,\mathrm{mol}$$« -/
theorem zlato_mnozina (n : ℝ) (h : 3.01 * 10 ^ 20 = n * NA) :
    n = 3.01 * 10 ^ 20 / (6.02 * 10 ^ 23) ∧ n = 0.0005 := by
  have : n = 3.01 * 10 ^ 20 / (6.02 * 10 ^ 23) := (obrazca_stevilo n _).1 h
  exact ⟨this, by rw [this]; norm_num⟩

example := zlato_mnozina 0.0005 (by norm_num [NA])

/-- Zlato, masa.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#zlato-masa
besedilo: »$$m = 0{,}0005\,\mathrm{mol} \cdot 197\,\mathrm{g/mol} = 0{,}0985\,\mathrm{g}$$« -/
theorem zlato_masa (n m : ℝ) (h : 3.01 * 10 ^ 20 = n * NA) (hm : m = n * M Au) :
    m = 0.0005 * 197 ∧ m = 0.0985 := by
  rw [hm, (zlato_mnozina n h).2, mAu]
  norm_num

example := zlato_masa 0.0005 0.0985 (by norm_num [NA]) (by rw [mAu]; norm_num)

/-- Zlato, odgovor: masa je na eno decimalko 0,1 g.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#zlato-odgovor
besedilo: »Odgovor: na ustniku je približno $0{,}1\,\mathrm{g}$ zlata.« -/
theorem zlato_odgovor (n m : ℝ) (h : 3.01 * 10 ^ 20 = n * NA) (hm : m = n * M Au) : |m - 0.1| < 0.05 := by
  rw [(zlato_masa n m h hm).2, abs_lt]
  constructor <;> norm_num

example := zlato_odgovor 0.0005 0.0985 (by norm_num [NA]) (by rw [mAu]; norm_num)

/-- Suhi led, obrazec z maso v kilogramih: `m = 1000 · k` gramov.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#led-obrazec
besedilo: »$n = \dfrac{m}{M}$, nato $N = n \cdot N_A$« -/
theorem led_obrazec (k n N : ℝ) (h : 1000 * k = n * M CO2) (hN : N = n * NA) :
    n = 1000 * k / M CO2 ∧ N = 1000 * k / M CO2 * NA :=
  struna_obrazec _ n N _ (by rw [mCO2]; norm_num) h hN

example := led_obrazec 4.4 100 (100 * NA) (by rw [mCO2]; norm_num) rfl

/-- Kilogram je 1000 g, zato je 4,4 kg toliko kot 4400 g.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#led-grami
besedilo: »zato maso pretvorimo v grame: $4{,}4\,\mathrm{kg} = 4400\,\mathrm{g}$.« -/
theorem led_grami (g kg : ℝ) (h : kg = 1000 * g) : 4.4 * kg = 4400 * g := by rw [h]; ring

example := led_grami 1 1000 (by norm_num)

/-- Suhi led, množina.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#led-mnozina
besedilo: »$$n = \frac{4400\,\mathrm{g}}{44\,\mathrm{g/mol}} = 100\,\mathrm{mol}$$« -/
theorem led_mnozina (n : ℝ) (h : 1000 * 4.4 = n * M CO2) : n = 4400 / 44 ∧ n = 100 := by
  rw [mCO2] at h
  constructor <;> linarith

example := led_mnozina 100 (by rw [mCO2]; norm_num)

/-- Suhi led, število molekul; množenje s 100 = 10² poveča eksponent za 2.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#led-molekule
besedilo: »$N = 6{,}02 \cdot 10^{25}$ molekul. Množenje s $100 = 10^2$ poveča eksponent za $2$.« -/
theorem led_molekule (n : ℝ) (h : 1000 * 4.4 = n * M CO2) : n * NA = 6.02 * 10 ^ 25 ∧ (100 : ℝ) = 10 ^ 2 ∧
    ∀ (x : ℝ) (k : ℕ), 100 * (x * 10 ^ k) = x * 10 ^ (k + 2) := by
  rw [(led_mnozina n h).2]
  exact ⟨by norm_num [NA], by norm_num, fun x k => by rw [pow_add]; ring⟩

example := led_molekule 100 (by rw [mCO2]; norm_num)

/-- Masi enega atoma zlata in aluminija sta različni; števili atomov dveh vzorcev sta enaki natanko tedaj, ko sta enaki množini.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#primerjaj-mnozine
besedilo: »Atomi različnih elementov so različno težki. Popravek: za vsako snov posebej izračunaj $n = \dfrac{m}{M}$ in primerjaj množine.« -/
theorem primerjaj_mnozine : M Al / NA ≠ M Au / NA ∧ ∀ m₁ m₂ M₁ M₂ n₁ n₂ : ℝ, 0 < M₁ → 0 < M₂ → m₁ = n₁ * M₁ → m₂ = n₂ * M₂ →
    (n₁ * NA = n₂ * NA ↔ m₁ / M₁ = m₂ / M₂) := by
  constructor
  · rw [Ne, div_left_inj₀ NA_poz.ne', mAl, mAu]; norm_num
  · intro m₁ m₂ M₁ M₂ n₁ n₂ h₁ h₂ e₁ e₂
    rw [← (obrazca_masa n₁ m₁ M₁ h₁).2 e₁, ← (obrazca_masa n₂ m₂ M₂ h₂).2 e₂, mul_left_inj' NA_poz.ne']

example := primerjaj_mnozine.2 27 197 27 197 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Preskok množine: `m · N_A` je `M`-krat preveč, pravi račun gre prek `n = m / M`.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#preskok-mnozine
besedilo: »Učenec računa $m \cdot N_A$ (napačno), ker sta obe števili na voljo. $N_A$ velja za en mol, ne za en gram. Popravek: najprej $n = \dfrac{m}{M}$, šele nato $N = n \cdot N_A$.« -/
theorem preskok_mnozine (m n N Mm : ℝ) (hM : 0 < Mm) (h : m = n * Mm) (hN : N = n * NA) :
    n = m / Mm ∧ N = m / Mm * NA ∧ m * NA = Mm * N ∧ (0 < m → Mm ≠ 1 → m * NA ≠ N) := by
  have h1 := struna_obrazec m n N Mm hM h hN
  refine ⟨h1.1, h1.2, by rw [h, hN]; ring, fun hm h2 h3 => h2 ?_⟩
  exact (masa_krat_avogadro m n Mm hm h).1 (by rw [h3, hN])

example := (preskok_mnozine 54 2 (2 * NA) 27 (by norm_num) (by norm_num) rfl).2.2.2 (by norm_num) (by norm_num)

/-- Obrnjena formula `M / m` da obratno vrednost množine; s pravo se ujema samo pri `m = M`.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#obrnjena-formula
besedilo: »Pravilno je $n = \dfrac{m}{M}$.« -/
theorem obrnjena_formula (m n Mm : ℝ) (hM : 0 < Mm) (hm : 0 < m) (h : m = n * Mm) :
    n = m / Mm ∧ Mm / m = 1 / n ∧ (Mm / m = n ↔ m = Mm) := by
  have h1 := (obrazca_masa n m Mm hM).2 h
  refine ⟨h1, by rw [h1, one_div_div], ?_⟩
  rw [h1, div_eq_div_iff hm.ne' hM.ne']
  constructor
  · intro h2; nlinarith
  · rintro rfl; rfl

example := obrnjena_formula 80 2 40 (by norm_num) (by norm_num) (by norm_num)

/-- Mol molekul vode: atomi vodika in kisika, število atomov vodika ni enako številu molekul.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#mesanje-delcev
besedilo: »Mol molekul $\mathrm{H_2O}$ vsebuje dva mola atomov vodika in en mol atomov kisika.« -/
theorem mesanje_delcev : molAtomov [(1, H2O)] .H = 2 * 1 ∧ molAtomov [(1, H2O)] .O = 1 ∧
    molAtomov [(1, H2O)] .H * NA ≠ 1 * NA := by
  refine ⟨?_, ?_, ?_⟩ <;> norm_num [molAtomov, H2O, NA]

/-- Napake pri potencah: kdaj eksponent ostane in kdaj se poveča.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#napake-pri-potencah
besedilo: »$0{,}5 \cdot 6{,}02 \cdot 10^{23} = 3{,}01 \cdot 10^{23}$: potenca ostane enaka, rezultat ni $3{,}01 \cdot 10^{22}$. Pri $12{,}04 \cdot 10^{23}$ pa se eksponent poveča: $1{,}204 \cdot 10^{24}$.« -/
theorem napake_pri_potencah : (0.5 * 6.02 * 10 ^ 23 : ℝ) = 3.01 * 10 ^ 23 ∧ (0.5 * 6.02 * 10 ^ 23 : ℝ) ≠ 3.01 * 10 ^ 22 ∧
    (12.04 * 10 ^ 23 : ℝ) = 1.204 * 10 ^ 24 := by norm_num

/-- En mol vsebuje `N_A` delcev.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#en-mol
besedilo: »En mol vsebuje $N_A = 6{,}02 \cdot 10^{23}$ delcev.« -/
theorem en_mol (n N : ℝ) (hN : N = n * NA) : N = 6.02 * 10 ^ 23 ↔ n = 1 := by
  rw [hN]
  have : (6.02 * 10 ^ 23 : ℝ) = 1 * NA := by rw [NA, one_mul]
  rw [this, mul_left_inj' NA_poz.ne']

example := en_mol 1 (1 * NA) rfl

/-- Enaki masi snovi z različnima molskima masama imata različni števili delcev.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#enaka-masa
besedilo: »Enaka masa različnih snovi ne pomeni enakega števila delcev; o tem odloča $n = \dfrac{m}{M}$.« -/
theorem enaka_masa (m M₁ M₂ n₁ n₂ : ℝ) (hm : 0 < m) (h₁ : 0 < M₁) (h₂ : 0 < M₂) (e₁ : m = n₁ * M₁) (e₂ : m = n₂ * M₂) :
    n₁ = m / M₁ ∧ n₂ = m / M₂ ∧ (n₁ * NA = n₂ * NA ↔ M₁ = M₂) := by
  have a := (obrazca_masa n₁ m M₁ h₁).2 e₁
  have b := (obrazca_masa n₂ m M₂ h₂).2 e₂
  refine ⟨a, b, ?_⟩
  rw [mul_left_inj' NA_poz.ne', a, b, div_eq_div_iff h₁.ne' h₂.ne']
  constructor
  · intro h; exact (mul_left_cancel₀ hm.ne' h).symm
  · rintro rfl; rfl

example := enaka_masa 10 5 2 2 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Vsi štirje obrazci povezujejo iste količine.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#povzetek-obrazci
besedilo: »$n = \dfrac{m}{M}$, $m = n \cdot M$, $N = n \cdot N_A$, $n = \dfrac{N}{N_A}$.« -/
theorem povzetek_obrazci (n m N Mm : ℝ) (hM : 0 < Mm) :
    (n = m / Mm ↔ m = n * Mm) ∧ (N = n * NA ↔ n = N / NA) ∧ (n = m / Mm → n = N / NA → N = m / Mm * NA) := by
  refine ⟨obrazca_masa n m Mm hM, obrazca_stevilo n N, fun h1 h2 => ?_⟩
  rw [← h1]; exact (obrazca_stevilo n N).2 h2

example := (povzetek_obrazci 2 54 (2 * NA) 27 (by norm_num)).2.2 (by norm_num) (by field_simp [NA_poz.ne'])

/-- Število atomov elementa je število molekul, pomnoženo z indeksom v formuli.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#indeks
besedilo: »za število atomov ene vrste pomnoži število molekul z indeksom.« -/
theorem indeks (n : ℝ) (f : Snov) (e : El) : molAtomov [(n, f)] e * NA = n * NA * (f e : ℝ) := by
  simp [molAtomov]; ring

/-- Triangel: 27 g aluminija je en mol, 54 g sta dva mola.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#triangel-mnozina
besedilo: »V periodnem sistemu najde aluminij: relativna atomska masa $27$, torej $M = 27\,\mathrm{g/mol}$. Vsakih $27\,\mathrm{g}$ je en mol, en »paket« atomov. V $54\,\mathrm{g}$ sta dva paketa: $n = 2\,\mathrm{mol}$.« -/
theorem triangel_mnozina (a n : ℝ) (ha : 27 = a * M Al) (h : 54 = n * M Al) : M Al = 27 ∧ a = 1 ∧ n = 2 := by
  rw [mAl] at ha h
  exact ⟨mAl, by linarith, by linarith⟩

example := triangel_mnozina 1 2 (by rw [mAl]; norm_num) (by rw [mAl]; norm_num)

/-- Triangel: število atomov aluminija.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#triangel-atomi
besedilo: »Nato se spomni, da je v vsakem paketu $6{,}02 \cdot 10^{23}$ atomov. Dva paketa: $2 \cdot 6{,}02 \cdot 10^{23} = 12{,}04 \cdot 10^{23}$, lepše zapisano $1{,}204 \cdot 10^{24}$ atomov.« -/
theorem triangel_atomi (n : ℝ) (h : 54 = n * M Al) : 1 * NA = 6.02 * 10 ^ 23 ∧ n * NA = 2 * 6.02 * 10 ^ 23 ∧
    n * NA = 12.04 * 10 ^ 23 ∧ n * NA = 1.204 * 10 ^ 24 := by
  rw [mAl] at h
  have : n = 2 := by linarith
  subst this
  norm_num [NA]

example := triangel_atomi 2 (by rw [mAl]; norm_num)

/-- V 54 g železa je manj atomov kot v 54 g aluminija, ker je atom železa težji.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#triangel-jeklo
besedilo: »Potem bi bilo atomov manj, ker je atom železa težji.« -/
theorem triangel_jeklo (a f : ℝ) (ha : 54 = a * M Al) (hf : 54 = f * M Fe) : M Al / NA < M Fe / NA ∧ f * NA < a * NA := by
  have hN := NA_poz
  constructor
  · rw [mAl, mFe]; exact div_lt_div_of_pos_right (by norm_num) hN
  · rw [mAl] at ha; rw [mFe] at hf
    exact mul_lt_mul_of_pos_right (by linarith) hN

example := triangel_jeklo 2 (54 / 56) (by rw [mAl]; norm_num) (by rw [mFe]; norm_num)

/-- Sol, molska masa NaCl.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#sol-molska-masa
besedilo: »$M = 23 + 35{,}5 = 58{,}5\,\dfrac{\mathrm{g}}{\mathrm{mol}}$ |« -/
theorem sol_molska_masa : M NaCl = 23 + 35.5 ∧ M NaCl = 58.5 := by rw [mNaCl]; norm_num

/-- Sol, množina.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#sol-mnozina
besedilo: »$n = \dfrac{117}{58{,}5} = 2\,\mathrm{mol}$ |« -/
theorem sol_mnozina (n : ℝ) (h : 117 = n * M NaCl) : n = 117 / 58.5 ∧ n = 2 := by
  rw [mNaCl] at h
  have : n = 2 := by linarith
  subst this; norm_num

example := sol_mnozina 2 (by rw [mNaCl]; norm_num)

/-- Sol, število formulskih enot.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#sol-stevilo
besedilo: »$N = 2 \cdot 6{,}02 \cdot 10^{23} = 12{,}04 \cdot 10^{23}$ |« -/
theorem sol_stevilo (n : ℝ) (h : 117 = n * M NaCl) : n * NA = 2 * 6.02 * 10 ^ 23 ∧ n * NA = 12.04 * 10 ^ 23 := by
  rw [(sol_mnozina n h).2]; norm_num [NA]

example := sol_stevilo 2 (by rw [mNaCl]; norm_num)

/-- Sol, znanstveni zapis s številom pred potenco med 1 in 10.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#sol-zapis
besedilo: »Zapišem v znanstvenem zapisu (število pred potenco med 1 in 10) | $N = 1{,}204 \cdot 10^{24}$ formulskih enot |« -/
theorem sol_zapis (n : ℝ) (h : 117 = n * M NaCl) : n * NA = 1.204 * 10 ^ 24 ∧ (1 : ℝ) ≤ 1.204 ∧ (1.204 : ℝ) < 10 := by
  rw [(sol_mnozina n h).2]; norm_num [NA]

example := sol_zapis 2 (by rw [mNaCl]; norm_num)

/-- Sol, preverjanje.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#sol-preverjanje
besedilo: »$117$ je dvakrat $58{,}5$, zato sta dva mola, delcev pa dvakrat $N_A$« -/
theorem sol_preverjanje (n N : ℝ) (h : 117 = n * M NaCl) (hN : N = n * NA) : 117 = 2 * M NaCl ∧ n = 2 ∧ N = 2 * NA := by
  have h2 := (sol_mnozina n h).2
  exact ⟨by rw [mNaCl]; norm_num, h2, by rw [hN, h2]⟩

example := sol_preverjanje 2 (2 * NA) (by rw [mNaCl]; norm_num) rfl

/-- Struna z 0,01 mol železa: njena masa je 0,56 g (ne 0,01 g).
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#struna-masa
besedilo: »Masa bi bila $0{,}01\,\mathrm{mol} \cdot 56\,\mathrm{g/mol} = 0{,}56\,\mathrm{g}$.« -/
theorem struna_masa (m : ℝ) (h : m = 0.01 * M Fe) : m = 0.01 * 56 ∧ m = 0.56 ∧ m ≠ 0.01 := by
  rw [h, mFe]; norm_num

example := struna_masa 0.56 (by rw [mFe]; norm_num)

/-- 0,01 mol je stotina paketa delcev, ne stotina atoma.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#stotina-paketa
besedilo: »$0{,}01\,\mathrm{mol}$ je stotina tega paketa, ne stotina atoma.« -/
theorem stotina_paketa : 0.01 * NA = NA / 100 ∧ 0.01 * NA ≠ 1 / 100 := by
  constructor
  · ring
  · norm_num [NA]

/-- Število atomov v 0,01 mol.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#struna-delci
besedilo: »Množina pove število delcev: $N = 0{,}01 \cdot 6{,}02 \cdot 10^{23} = 6{,}02 \cdot 10^{21}$.« -/
theorem struna_delci (N : ℝ) (h : N = 0.01 * NA) : N = 0.01 * 6.02 * 10 ^ 23 ∧ N = 6.02 * 10 ^ 21 := by
  rw [h]; norm_num [NA]

example := struna_delci (0.01 * NA) rfl

/-- Zlata (98,5 g) je po masi več kot aluminija (27 g), atomov pa manj, ker so atomi zlata težji.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#vec-mase
besedilo: »Več mase ne pomeni več atomov, če so atomi težji.« -/
theorem vec_mase (a c : ℝ) (ha : 27 = a * M Al) (hc : 98.5 = c * M Au) :
    (27 : ℝ) < 98.5 ∧ M Al < M Au ∧ c * NA < a * NA := by
  rw [mAl] at ha; rw [mAu] at hc
  exact ⟨by norm_num, by rw [mAl, mAu]; norm_num, mul_lt_mul_of_pos_right (by linarith) NA_poz⟩

example := vec_mase 1 0.5 (by rw [mAl]; norm_num) (by rw [mAu]; norm_num)

/-- Množine vzorcev A, B in C; število atomov je sorazmerno z množino, zato je vrstni red B, A, C.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#vrstni-red
besedilo: »$n(\mathrm{A}) = 1\,\mathrm{mol}$, $n(\mathrm{B}) = 2\,\mathrm{mol}$, $n(\mathrm{C}) = 0{,}5\,\mathrm{mol}$. Število atomov je sorazmerno z množino.« -/
theorem vrstni_red (a b c : ℝ) (ha : 27 = a * M Al) (hb : 127 = b * M Cu) (hc : 98.5 = c * M Au) :
    a = 1 ∧ b = 2 ∧ c = 0.5 ∧ (∀ k n : ℝ, k * n * NA = k * (n * NA)) ∧ c * NA < a * NA ∧ a * NA < b * NA := by
  rw [mAl] at ha; rw [mCu] at hb; rw [mAu] at hc
  have h := NA_poz
  exact ⟨by linarith, by linarith, by linarith, fun k n => by ring, mul_lt_mul_of_pos_right (by linarith) h,
    mul_lt_mul_of_pos_right (by linarith) h⟩

example := vrstni_red 1 2 0.5 (by rw [mAl]; norm_num) (by rw [mCu]; norm_num) (by rw [mAu]; norm_num)

/-- Z obrnjeno formulo bi se rezultat pri dvakrat večji masi razpolovil.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#razpolovitev
besedilo: »Tako bi bilo, če bi bila masa v imenovalcu ($n = \dfrac{M}{m}$), kar je obrnjena formula.« -/
theorem razpolovitev (m Mm : ℝ) : Mm / (2 * m) = Mm / m / 2 := by
  rw [mul_comm, div_mul_eq_div_div]

/-- Pri isti molski masi dvakrat večja masa da dvakrat večjo množino in dvakrat več atomov.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#podvojitev
besedilo: »$n = \dfrac{m}{M}$: pri isti $M$ dvakrat večja masa da dvakrat večjo množino, s tem pa dvakrat več atomov.« -/
theorem podvojitev (m n₁ n₂ Mm : ℝ) (hM : 0 < Mm) (h₁ : m = n₁ * Mm) (h₂ : 2 * m = n₂ * Mm) :
    n₁ = m / Mm ∧ n₂ = 2 * n₁ ∧ n₂ * NA = 2 * (n₁ * NA) := by
  have : n₂ = 2 * n₁ := mul_right_cancel₀ hM.ne' (by linarith)
  exact ⟨(obrazca_masa n₁ m Mm hM).2 h₁, this, by rw [this]; ring⟩

example := podvojitev 0.56 0.01 0.02 56 (by norm_num) (by norm_num) (by norm_num)

/-- NaOH: obrnjena formula da 0,5 namesto 2.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#naoh-obrnjeno
besedilo: »To je $\dfrac{M}{m} = \dfrac{40}{80}$, obrnjena formula. Masa vzorca je v števcu.« -/
theorem naoh_obrnjeno (n : ℝ) (h : 80 = n * M NaOH) : M NaOH / 80 = 40 / 80 ∧ (40 / 80 : ℝ) = 0.5 ∧ n ≠ M NaOH / 80 := by
  rw [mNaOH] at *
  have : n = 2 := by linarith
  subst this; norm_num

example := naoh_obrnjeno 2 (by rw [mNaOH]; norm_num)

/-- NaOH: zmnožek `m · M` da 3200, z deljenjem dobimo množino.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#naoh-zmnozek
besedilo: »To je $m \cdot M$. Množino dobiš z deljenjem.« -/
theorem naoh_zmnozek (n : ℝ) (h : 80 = n * M NaOH) : 80 * M NaOH = 3200 ∧ n = 80 / M NaOH ∧ n ≠ 3200 := by
  rw [mNaOH] at *
  have : n = 2 := by linarith
  subst this; norm_num

example := naoh_zmnozek 2 (by rw [mNaOH]; norm_num)

/-- NaOH: molska masa in množina.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#naoh-mnozina
besedilo: »$M(\mathrm{NaOH}) = 23 + 16 + 1 = 40\,\mathrm{g/mol}$, zato $n = \dfrac{80}{40} = 2\,\mathrm{mol}$.« -/
theorem naoh_mnozina (n : ℝ) (h : 80 = n * M NaOH) :
    M NaOH = 23 + 16 + 1 ∧ M NaOH = 40 ∧ n = 80 / 40 ∧ n = 2 := by
  rw [mNaOH] at *
  have : n = 2 := by linarith
  subst this; norm_num

example := naoh_mnozina 2 (by rw [mNaOH]; norm_num)

/-- Aluminij, 5,4 g: preskok množine `m · N_A` da približno 3,25 · 10²⁴, kar ni pravo število atomov.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#al-preskok
besedilo: »To je $m \cdot N_A$, preskok množine. $N_A$ velja za en mol, ne za en gram.« -/
theorem al_preskok (n : ℝ) (h : 5.4 = n * M Al) : |5.4 * NA - 3.25 * 10 ^ 24| < 0.005 * 10 ^ 24 ∧ 5.4 * NA ≠ n * NA := by
  rw [mAl] at h
  have : n = 0.2 := by linarith
  subst this
  refine ⟨by rw [abs_lt]; constructor <;> norm_num [NA], by norm_num [NA]⟩

example := al_preskok 0.2 (by rw [mAl]; norm_num)

/-- Aluminij, 5,4 g: eksponent 22 je napačen.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#al-eksponent
besedilo: »Množina je prava, eksponent pa ne: $0{,}2 \cdot 6{,}02 \cdot 10^{23} = 1{,}204 \cdot 10^{23}$.« -/
theorem al_eksponent (n : ℝ) (h : 5.4 = n * M Al) : n * NA = 0.2 * 6.02 * 10 ^ 23 ∧ n * NA = 1.204 * 10 ^ 23 ∧
    n * NA ≠ 1.204 * 10 ^ 22 := by
  rw [mAl] at h
  have : n = 0.2 := by linarith
  subst this; norm_num [NA]

example := al_eksponent 0.2 (by rw [mAl]; norm_num)

/-- Aluminij, 5,4 g: množina in število atomov.
trditev: KEM-OS-9/racunanje-z-mnozino-snovi#al-atomi
besedilo: »$n = \dfrac{5{,}4\,\mathrm{g}}{27\,\mathrm{g/mol}} = 0{,}2\,\mathrm{mol}$, $N = 0{,}2 \cdot 6{,}02 \cdot 10^{23} = 1{,}204 \cdot 10^{23}$.« -/
theorem al_atomi (n N : ℝ) (h : 5.4 = n * M Al) (hN : N = n * NA) :
    n = 5.4 / 27 ∧ n = 0.2 ∧ N = 0.2 * 6.02 * 10 ^ 23 ∧ N = 1.204 * 10 ^ 23 := by
  rw [mAl] at h
  have : n = 0.2 := by linarith
  subst this; rw [hN]; norm_num [NA]

example := al_atomi 0.2 (0.2 * NA) (by rw [mAl]; norm_num) rfl

end Evklid.Lekcije.KEM_OS_9.RacunanjeZMnozinoSnovi
