/-
vir: content/lessons/MAT-SS-1/obdelava-podatkov.md
sha256: bf0fecb1b01f7c8ad3df9b6e03a614f9a3f8c31f20ccdb47bc189ba4fea2f1ae
Model: splošne trditve so za podatke x : Fin n → ℝ (`M x` je aritmetična sredina, `Var x` varianca z deljenjem z n);
računi iz lekcije so za sezname realnih števil: `sr l` = vsota/število, `var l` = povprečje kvadratov odklonov,
standardni odklon √(var l), `varVz l` deljenje z n − 1 (vzorčni odklon, ki ga lekcija omenja kot napačno izbiro).
`uredi l` podatke seznama uredi po velikosti (dokazano: to je edini urejeni seznam z istimi podatki), `mediana l`, `kv1 l`,
`kv3 l` so mediana in kvartila neurejenih podatkov, `razmah l` je razlika med največjim in najmanjšim podatkom, `Osamelec l x`
pa pravilo z 1,5-kratnikom medkvartilnega razmika. `med`, `Q1`, `Q3` so iste količine za že urejen seznam: `med` je srednji
podatek pri lihem n in sredina obeh srednjih pri sodem; Q₁ in Q₃ sta mediani spodnje (`take (n/2)`) in zgornje
(`drop ((n+1)/2)`) polovice (pri lihem n srednji podatek ni v nobeni, kot v lekciji). Frekvenčna tabela je seznam parov
(frekvenca, vrednost), `razpisi t` so podatki, razpisani iz nje. V starejših izrekih je urejenost preverjena z `decide` na
naravnih številih (`List.Perm`, `List.Pairwise (· ≤ ·)`). Modus: vsaka druga vrednost se pojavi redkeje.
»≈ a« na k decimalk je |vrednost − a| < ½·10⁻ᵏ; »= 2,2360…« pomeni 2,2360 ≤ vrednost < 2,2361. Enote so izpuščene;
»enaka enota« je dokazana kot obnašanje ob množenju vseh podatkov z istim faktorjem.
Ni v Leanu: zgodbe (utrinki, krožek, strelca, ISS), simulacija »Obdelava podatkov: sredine in razpršenost« in risbe;
definicije pojmov (populacija, vzorec, enota, spremenljivka, frekvenca), vrste podatkov (opisni, vrstni, številski),
izbira povzetka glede na vrsto (tabela, Primer 5, kvizi 6 in 7) in prikazi podatkov (diagrami, histogram, škatla z
brki kot risba) kot opis in dogovor; »mediana je odpornejša na osamelce« splošno (opis; dokazano na primerih žepnine,
plač, Naloge 2 d) in Ustnega vprašanja 3); »medkvartilni razmik zajame sredinsko polovico podatkov« (opis); »metod za kvartile je
več« in navodila za računalo (σₙ proti sₓ) kot opis; »razredna sredina je le približek« (opis); sklepanje o populaciji iz
pristranskega vzorca (kviz 7, opis); postopek v Ponovitvi, pravili Pazi na o mediani in frekvenčni tabeli, točkovanje obeh nalog.
Lean: x/0 = 0; splošne trditve za podatke x : Fin n → ℝ imajo zato n ≠ 0, izreki `tehtana_sredina`, `sredini_ponovitev` in
`formule_tabela` pa v Leanu veljajo tudi za prazno tabelo (0/0 = 0), kar za lekcijo nima pomena. Kvartila imata pomen za
n ≥ 2; pri n ≤ 1 da definicija 0.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_1.ObdelavaPodatkov

open Finset

/-! ## Splošne trditve (podatki x : Fin n → ℝ) -/

/-- Aritmetična sredina. -/
noncomputable def M {n : ℕ} (x : Fin n → ℝ) : ℝ := (∑ i, x i) / n

/-- Varianca (deljenje z n). -/
noncomputable def Var {n : ℕ} (x : Fin n → ℝ) : ℝ := (∑ i, (x i - M x) ^ 2) / n

/-- Primer 4 in Razlaga 3: vsota podatkov je n·x̄ (n ≠ 0).
trditev: MAT-SS-1/obdelava-podatkov#vsota-n-sredina
besedilo: »torej je vsota vseh podatkov $n \cdot \bar{x}$« -/
theorem vsota_n_sredina {n : ℕ} (hn : n ≠ 0) (x : Fin n → ℝ) : ∑ i, x i = n * M x := by
  unfold M; field_simp

/-- Pomožno: ∑ (xᵢ − c)² = ∑ xᵢ² − 2c∑ xᵢ + nc².
pomozno – algebrska pomožna lema ∑ (xᵢ − c)² = ∑ xᵢ² − 2c∑ xᵢ + nc² za druge dokaze -/
theorem vsota_kv {n : ℕ} (x : Fin n → ℝ) (c : ℝ) :
    ∑ i, (x i - c) ^ 2 = ∑ i, x i ^ 2 - 2 * c * ∑ i, x i + n * c ^ 2 := by
  simp only [sub_sq, Finset.sum_add_distrib, Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ,
    Fintype.card_fin, nsmul_eq_mul]
  rw [show ∑ i, 2 * x i * c = 2 * c * ∑ i, x i by rw [Finset.mul_sum]; congr 1; ext i; ring]

/-- Premisli 3, Pogoste napake, Bolj natančno: vsota odklonov je vedno 0: ∑ (xᵢ − x̄) = ∑ xᵢ − n x̄ = 0.
trditev: MAT-SS-1/obdelava-podatkov#vsota-odklonov
besedilo: »$\sum (x_i - \bar{x}) = 0$ za vsak nabor podatkov.« -/
theorem vsota_odklonov {n : ℕ} (hn : n ≠ 0) (x : Fin n → ℝ) : ∑ i, (x i - M x) = 0 := by
  rw [Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul,
    vsota_n_sredina hn x]
  ring

/-- Bolj natančno (drugi zapis variance): σ² = (∑ xᵢ²)/n − x̄².
trditev: MAT-SS-1/obdelava-podatkov#varianca-drugi-zapis
besedilo: »torej »povprečje kvadratov minus kvadrat povprečja«« -/
theorem varianca_drugi_zapis {n : ℕ} (hn : n ≠ 0) (x : Fin n → ℝ) : Var x = (∑ i, x i ^ 2) / n - M x ^ 2 := by
  unfold Var
  rw [vsota_kv, vsota_n_sredina hn x]
  have : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hn
  field_simp
  ring

/-- Bolj natančno: aritmetična sredina je število c, pri katerem je ∑ (xᵢ − c)² najmanjša:
∑ (xᵢ − c)² = ∑ (xᵢ − x̄)² + n(x̄ − c)² ≥ ∑ (xᵢ − x̄)², z enakostjo le pri c = x̄.
trditev: MAT-SS-1/obdelava-podatkov#sredina-minimum
besedilo: »Aritmetična sredina je prav tisto število $c$, pri katerem je vsota $\sum (x_i - c)^2$ najmanjša.« -/
theorem sredina_minimum {n : ℕ} (hn : n ≠ 0) (x : Fin n → ℝ) (c : ℝ) :
    ∑ i, (x i - c) ^ 2 = ∑ i, (x i - M x) ^ 2 + n * (M x - c) ^ 2 ∧
      ∑ i, (x i - M x) ^ 2 ≤ ∑ i, (x i - c) ^ 2 ∧
      (∑ i, (x i - c) ^ 2 = ∑ i, (x i - M x) ^ 2 ↔ c = M x) := by
  have e : ∑ i, (x i - c) ^ 2 = ∑ i, (x i - M x) ^ 2 + n * (M x - c) ^ 2 := by
    rw [vsota_kv, vsota_kv, vsota_n_sredina hn x]; ring
  have hn' : (0 : ℝ) < n := Nat.cast_pos.mpr (Nat.pos_of_ne_zero hn)
  refine ⟨e, by rw [e]; nlinarith [sq_nonneg (M x - c)], ?_⟩
  rw [e]
  constructor
  · intro h
    have : (n : ℝ) * (M x - c) ^ 2 = 0 := by linarith
    rcases mul_eq_zero.mp this with h0 | h0
    · linarith
    · have := pow_eq_zero_iff (n := 2) (by norm_num) |>.mp h0; linarith
  · rintro rfl; simp

/-- Predpostavka splošnih trditev se da izpolniti (n = 5). -/
example : (5 : ℕ) ≠ 0 := by norm_num

/-- Bolj natančno, kviz 5 (linearna sprememba): pri yᵢ = a·xᵢ + b je ȳ = a·x̄ + b, σ_y² = a²σ_x² in σ_y = |a|σ_x;
premik (a = 1) razpršenosti ne spremeni.
trditev: MAT-SS-1/obdelava-podatkov#linearna
besedilo: »Če vsak podatek pomnožimo z $a$ in prištejemo $b$, se sredina spremeni v $a\bar{x} + b$, standardni odklon pa v $|a|\,\sigma$.« -/
theorem linearna {n : ℕ} (hn : n ≠ 0) (x : Fin n → ℝ) (a b : ℝ) :
    M (fun i => a * x i + b) = a * M x + b ∧ Var (fun i => a * x i + b) = a ^ 2 * Var x ∧
      √(Var (fun i => a * x i + b)) = |a| * √(Var x) := by
  have hm : M (fun i => a * x i + b) = a * M x + b := by
    unfold M
    rw [Finset.sum_add_distrib, ← Finset.mul_sum, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
      nsmul_eq_mul]
    have : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hn
    field_simp
  have hv : Var (fun i => a * x i + b) = a ^ 2 * Var x := by
    unfold Var
    rw [hm]
    simp only [show ∀ i, a * x i + b - (a * M x + b) = a * (x i - M x) from fun i => by ring, mul_pow,
      ← Finset.mul_sum]
    ring
  refine ⟨hm, hv, ?_⟩
  rw [hv, Real.sqrt_mul (sq_nonneg a), Real.sqrt_sq_eq_abs]

/-- Izpolnljivost splošnih trditev: podatki prvega kraja iz uvoda, n = 5. -/
example := vsota_n_sredina (n := 5) (by norm_num) (![20, 22, 19, 21, 18])

example := vsota_odklonov (n := 5) (by norm_num) (![20, 22, 19, 21, 18])

example := varianca_drugi_zapis (n := 5) (by norm_num) (![20, 22, 19, 21, 18])

example := sredina_minimum (n := 5) (by norm_num) (![20, 22, 19, 21, 18]) 19

example := linearna (n := 5) (by norm_num) (![20, 22, 19, 21, 18]) (-2) 5

/-- Aritmetična sredina je število, ki bi pri n enakih podatkih dalo isto vsoto: c = (∑ xᵢ)/n natanko tedaj, ko je
c + c + ⋯ + c (n-krat) = x₁ + ⋯ + xₙ. Nobeno drugo število nima te lastnosti.
trditev: MAT-SS-1/obdelava-podatkov#sredina-obrazec
besedilo: »$$\bar{x} = \frac{x_1 + x_2 + \cdots + x_n}{n}$$« -/
theorem sredina_obrazec {n : ℕ} (hn : n ≠ 0) (x : Fin n → ℝ) (c : ℝ) :
    c = (∑ i, x i) / n ↔ ∑ _i : Fin n, c = ∑ i, x i := by
  have h : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hn
  rw [eq_div_iff h, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, mul_comm]

example := sredina_obrazec (n := 5) (by norm_num) (![20, 22, 19, 21, 18]) 20

/-- Povzetek: x̄ = (∑ xᵢ)/n je edino število c, pri katerem je vsota odklonov xᵢ − c enaka 0.
trditev: MAT-SS-1/obdelava-podatkov#sredina-povzetek
besedilo: »$$\bar{x} = \dfrac{\sum x_i}{n}$$« -/
theorem sredina_povzetek {n : ℕ} (hn : n ≠ 0) (x : Fin n → ℝ) (c : ℝ) :
    c = (∑ i, x i) / n ↔ ∑ i, (x i - c) = 0 := by
  rw [sredina_obrazec hn, Finset.sum_sub_distrib, sub_eq_zero, eq_comm]

example := sredina_povzetek (n := 5) (by norm_num) (![20, 22, 19, 21, 18]) 20

/-- Razlaga 4: varianca je povprečje kvadratov odklonov, ((x₁ − x̄)² + ⋯ + (xₙ − x̄)²)/n; ni negativna in je 0 le, če so
vsi podatki enaki x̄.
trditev: MAT-SS-1/obdelava-podatkov#varianca-obrazec
besedilo: »$$\sigma^2 = \frac{(x_1-\bar{x})^2 + \cdots + (x_n-\bar{x})^2}{n}$$« -/
theorem varianca_obrazec {n : ℕ} (hn : n ≠ 0) (x : Fin n → ℝ) :
    Var x = M (fun i => (x i - M x) ^ 2) ∧ Var x = (∑ i, (x i - (∑ j, x j) / n) ^ 2) / n ∧ 0 ≤ Var x ∧
      (Var x = 0 ↔ ∀ i, x i = M x) := by
  have h : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hn
  refine ⟨rfl, rfl, div_nonneg (Finset.sum_nonneg fun i _ => sq_nonneg _) (Nat.cast_nonneg n), ?_⟩
  unfold Var
  rw [div_eq_zero_iff, or_iff_left h, Finset.sum_eq_zero_iff_of_nonneg fun i _ => sq_nonneg _]
  simp [sub_eq_zero]

example := varianca_obrazec (n := 5) (by norm_num) (![20, 22, 19, 21, 18])

/-- Povzetek: σ² = ∑(xᵢ − x̄)²/n je najmanjša med vsemi vrednostmi ∑(xᵢ − c)²/n.
trditev: MAT-SS-1/obdelava-podatkov#varianca-povzetek
besedilo: »$$\sigma^2 = \dfrac{\sum (x_i - \bar{x})^2}{n}$$« -/
theorem varianca_povzetek {n : ℕ} (hn : n ≠ 0) (x : Fin n → ℝ) :
    Var x = (∑ i, (x i - M x) ^ 2) / n ∧ IsLeast (Set.range fun c : ℝ => (∑ i, (x i - c) ^ 2) / n) (Var x) := by
  refine ⟨rfl, ⟨M x, rfl⟩, ?_⟩
  rintro _ ⟨c, rfl⟩
  exact div_le_div_of_nonneg_right (sredina_minimum hn x c).2.1 (Nat.cast_nonneg n)

example := varianca_povzetek (n := 5) (by norm_num) (![20, 22, 19, 21, 18])

/-- Povzetek: standardni odklon σ = √σ² je edino nenegativno število, katerega kvadrat je varianca.
trditev: MAT-SS-1/obdelava-podatkov#odklon-koren
besedilo: »$$\sigma = \sqrt{\sigma^2}$$« -/
theorem odklon_koren {n : ℕ} (hn : n ≠ 0) (x : Fin n → ℝ) (s : ℝ) : s = √(Var x) ↔ 0 ≤ s ∧ s ^ 2 = Var x := by
  have hv := (varianca_obrazec hn x).2.2.1
  constructor
  · rintro rfl; exact ⟨Real.sqrt_nonneg _, Real.sq_sqrt hv⟩
  · rintro ⟨h0, h⟩; rw [← h, Real.sqrt_sq h0]

example := odklon_koren (n := 8) (by norm_num) (![2, 4, 4, 4, 5, 5, 7, 9]) 2

/-- Razlaga 4: σ je koren variance; ob spremembi enote (vsi podatki krat c) se pomnoži z |c| kot podatki sami; vsak
podatek je od sredine oddaljen največ √n·σ, zato majhen σ pomeni podatke blizu sredine.
trditev: MAT-SS-1/obdelava-podatkov#odklon-razlaga
besedilo: »je njen koren: $\sigma = \sqrt{\sigma^2}$. Ima enako enoto kot podatki, zato ga lahko neposredno primerjamo s sredino. Manjši kot je, bolj so podatki zbrani okoli sredine.« -/
theorem odklon_razlaga {n : ℕ} (hn : n ≠ 0) (x : Fin n → ℝ) :
    (0 ≤ √(Var x) ∧ √(Var x) ^ 2 = Var x) ∧
    (∀ c, M (fun i => c * x i) = c * M x ∧ √(Var fun i => c * x i) = |c| * √(Var x)) ∧
    ∀ i, |x i - M x| ≤ √n * √(Var x) := by
  have h : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hn
  refine ⟨(odklon_koren hn x _).mp rfl, fun c => ?_, fun i => ?_⟩
  · have := linearna hn x c 0
    simp only [add_zero] at this
    exact ⟨this.1, this.2.2⟩
  · rw [← Real.sqrt_mul (Nat.cast_nonneg n)]
    apply Real.abs_le_sqrt
    rw [Var, mul_div_cancel₀ _ h]
    exact Finset.single_le_sum (f := fun i => (x i - M x) ^ 2) (fun i _ => sq_nonneg _) (Finset.mem_univ i)

example := odklon_razlaga (n := 5) (by norm_num) (![20, 22, 19, 21, 18])

/-- Pogoste napake: ob spremembi enote s faktorjem c > 0 (npr. iz min v s, c = 60) se podatki, sredina in σ pomnožijo s
c, varianca pa s c²; enoto podatkov ima šele σ = √σ².
trditev: MAT-SS-1/obdelava-podatkov#varianca-enota
besedilo: »Varianca ima enoto na kvadrat (npr. $\text{min}^2$), zato je ni smiselno primerjati s podatki. Vedno dokončaj s $\sigma = \sqrt{\sigma^2}$.« -/
theorem varianca_enota {n : ℕ} (hn : n ≠ 0) (x : Fin n → ℝ) {c : ℝ} (hc : 0 < c) :
    M (fun i => c * x i) = c * M x ∧ Var (fun i => c * x i) = c ^ 2 * Var x ∧
      √(Var fun i => c * x i) = c * √(Var x) := by
  have := linearna hn x c 0
  simp only [add_zero, abs_of_pos hc] at this
  exact this

example := varianca_enota (n := 5) (c := 60) (by norm_num) (![20, 22, 19, 21, 18]) (by norm_num)

/-- Pazi na: vsota nekvadriranih odklonov je vedno 0, vsota kvadratov pa je pozitivna, čim kak podatek ni enak
sredini; σ je koren povprečja teh kvadratov.
trditev: MAT-SS-1/obdelava-podatkov#najprej-kvadriraj
besedilo: »Odklone kvadriraj, preden jih sešteješ, in na koncu koreni: $\sigma = \sqrt{\sigma^2}$.« -/
theorem najprej_kvadriraj {n : ℕ} (hn : n ≠ 0) (x : Fin n → ℝ) :
    ∑ i, (x i - M x) = 0 ∧ (0 < ∑ i, (x i - M x) ^ 2 ↔ ∃ i, x i ≠ M x) ∧
      √(Var x) = √((∑ i, (x i - M x) ^ 2) / n) := by
  refine ⟨vsota_odklonov hn x, ?_, rfl⟩
  rw [Finset.sum_pos_iff_of_nonneg fun i _ => sq_nonneg _]
  simp [sq_pos_iff, sub_eq_zero]

example := najprej_kvadriraj (n := 5) (by norm_num) (![20, 22, 19, 21, 18])

/-- Ponovitev: σ = √(∑(xᵢ − x̄)²/n) je edino nenegativno število z n·σ² = ∑(xᵢ − x̄)².
trditev: MAT-SS-1/obdelava-podatkov#odklon-ponovitev
besedilo: »$\sigma = \sqrt{\frac{\sum (x_i - \bar{x})^2}{n}}$« -/
theorem odklon_ponovitev {n : ℕ} (hn : n ≠ 0) (x : Fin n → ℝ) (s : ℝ) :
    s = √((∑ i, (x i - M x) ^ 2) / n) ↔ 0 ≤ s ∧ n * s ^ 2 = ∑ i, (x i - M x) ^ 2 := by
  have h : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hn
  have := odklon_koren hn x s
  unfold Var at this
  rw [this, eq_div_iff h, mul_comm]

example := odklon_ponovitev (n := 8) (by norm_num) (![2, 4, 4, 4, 5, 5, 7, 9]) 2

/-- Ustno vprašanje 2: brez kvadriranja se odkloni izničijo (vsota 0); σ² je povprečje kvadratov odklonov, σ pa
nenegativni koren iz σ².
trditev: MAT-SS-1/obdelava-podatkov#ustno2
besedilo: »Odklone kvadriramo, ker bi se v vsoti pozitivni in negativni odkloni izničili. Povprečje kvadratov odklonov je varianca $\sigma^2$, standardni odklon pa je njen kvadratni koren $\sigma = \sqrt{\sigma^2}$.« -/
theorem ustno2 {n : ℕ} (hn : n ≠ 0) (x : Fin n → ℝ) :
    ∑ i, (x i - M x) = 0 ∧ Var x = M (fun i => (x i - M x) ^ 2) ∧ 0 ≤ √(Var x) ∧ √(Var x) ^ 2 = Var x :=
  ⟨vsota_odklonov hn x, rfl, (odklon_koren hn x _).mp rfl⟩

example := ustno2 (n := 5) (by norm_num) (![20, 22, 19, 21, 18])

/-- Bolj natančno: s kvadratom dvočlenika je ∑(xᵢ − x̄)² = ∑xᵢ² − 2x̄∑xᵢ + n·x̄² = ∑xᵢ² − n·x̄², zato je
σ² = (∑xᵢ²)/n − x̄².
trditev: MAT-SS-1/obdelava-podatkov#varianca-dvoclenik
besedilo: »$$\sigma^2 = \frac{\sum x_i^2}{n} - \bar{x}^2,$$« -/
theorem varianca_dvoclenik {n : ℕ} (hn : n ≠ 0) (x : Fin n → ℝ) :
    ∑ i, (x i - M x) ^ 2 = ∑ i, x i ^ 2 - 2 * M x * ∑ i, x i + n * M x ^ 2 ∧
    ∑ i, (x i - M x) ^ 2 = ∑ i, x i ^ 2 - n * M x ^ 2 ∧ Var x = (∑ i, x i ^ 2) / n - M x ^ 2 := by
  refine ⟨vsota_kv x _, ?_, varianca_drugi_zapis hn x⟩
  rw [vsota_kv, vsota_n_sredina hn x]; ring

example := varianca_dvoclenik (n := 8) (by norm_num) (![2, 4, 4, 4, 5, 5, 7, 9])

/-! ## Računi na seznamih -/

/-- Aritmetična sredina seznama. -/
noncomputable def sr (l : List ℝ) : ℝ := l.sum / l.length

/-- Varianca seznama (deljenje z n). -/
noncomputable def var (l : List ℝ) : ℝ := (l.map (fun x => (x - sr l) ^ 2)).sum / l.length

/-- Vzorčna varianca (deljenje z n − 1), ki je na maturi napačna izbira. -/
noncomputable def varVz (l : List ℝ) : ℝ := (l.map (fun x => (x - sr l) ^ 2)).sum / (l.length - 1)

/-- Mediana urejenega seznama: srednji podatek (lih n) ali sredina obeh srednjih (sod n). -/
noncomputable def med (s : List ℝ) : ℝ :=
  if s.length % 2 = 1 then s.getD (s.length / 2) 0 else (s.getD (s.length / 2 - 1) 0 + s.getD (s.length / 2) 0) / 2

/-- Prvi kvartil: mediana spodnje polovice (brez srednjega podatka pri lihem n). -/
noncomputable def Q1 (s : List ℝ) : ℝ := med (s.take (s.length / 2))

/-- Tretji kvartil: mediana zgornje polovice (brez srednjega podatka pri lihem n). -/
noncomputable def Q3 (s : List ℝ) : ℝ := med (s.drop ((s.length + 1) / 2))

/-- Pomožno: vsota seznama ne odvisna od vrstnega reda (urejanje ne spremeni sredine).
pomozno – orodje: urejanje (permutacija) ne spremeni sredine -/
theorem sr_perm {l s : List ℕ} (h : l.Perm s) : sr (l.map (↑)) = sr (s.map (↑)) := by
  unfold sr
  rw [(h.map _).sum_eq, (h.map _).length_eq]
/-- Predpostavka trditve `sr_perm` se da izpolniti (Primer 1: podatki in urejeni podatki). -/
example : ([6, 9, 7, 10, 8, 9, 5, 12] : List ℕ).Perm [5, 6, 7, 8, 9, 9, 10, 12] := by decide

/-! ## Urejanje, mediana, kvartili, razmah in frekvenčna tabela za poljuben seznam podatkov -/

/-- s so urejeni podatki l: isti podatki (z isto pogostostjo) v naraščajočem vrstnem redu. -/
def Urejeni (l s : List ℝ) : Prop := l.Perm s ∧ s.Pairwise (· ≤ ·)

/-- Podatki, urejeni po velikosti. -/
noncomputable def uredi (l : List ℝ) : List ℝ := l.insertionSort (· ≤ ·)

/-- Mediana, prvi in tretji kvartil neurejenih podatkov: najprej uredimo. -/
noncomputable def mediana (l : List ℝ) : ℝ := med (uredi l)

/-- Prvi kvartil podatkov. -/
noncomputable def kv1 (l : List ℝ) : ℝ := Q1 (uredi l)

/-- Tretji kvartil podatkov. -/
noncomputable def kv3 (l : List ℝ) : ℝ := Q3 (uredi l)

/-- Razmah: razlika med največjim in najmanjšim podatkom. -/
noncomputable def razmah (l : List ℝ) : ℝ := sSup {x | x ∈ l} - sInf {x | x ∈ l}

/-- Osamelec: pod Q₁ − 1,5(Q₃ − Q₁) ali nad Q₃ + 1,5(Q₃ − Q₁). -/
def Osamelec (l : List ℝ) (x : ℝ) : Prop :=
  x < kv1 l - 3 / 2 * (kv3 l - kv1 l) ∨ kv3 l + 3 / 2 * (kv3 l - kv1 l) < x

/-- Podatki, razpisani iz frekvenčne tabele s pari (frekvenca, vrednost). -/
def razpisi (t : List (ℕ × ℝ)) : List ℝ := t.flatMap fun p => List.replicate p.1 p.2

/-- Urejeni podatki so enolični.
pomozno – orodje za računanje mediane in kvartilov iz neurejenih podatkov -/
theorem uredi_eq {l s : List ℝ} (h : Urejeni l s) : uredi l = s :=
  ((List.perm_insertionSort _ l).trans h.1).eq_of_pairwise (fun _ _ _ _ h1 h2 => le_antisymm h1 h2)
    (List.pairwise_insertionSort _ l) h.2

/-- Urejenost seznama naravnih števil se prenese na realna števila.
pomozno – orodje za preverjanje urejenosti -/
theorem urejeni_nat {l s : List ℕ} (h1 : l.Perm s) (h2 : s.Pairwise (· ≤ ·)) :
    Urejeni (l.map (↑)) (s.map (↑)) :=
  ⟨h1.map _, List.pairwise_map.mpr (h2.imp fun h => Nat.cast_le.mpr h)⟩

/-- Urejanje seznama naravnih števil, zapisanih kot realna.
pomozno – orodje za računanje mediane in kvartilov -/
theorem uredi_nat (l s : List ℕ) (h1 : l.Perm s) (h2 : s.Pairwise (· ≤ ·)) :
    uredi (l.map (↑)) = s.map (↑) := uredi_eq (urejeni_nat h1 h2)

/-- Vsota odklonov podatkov seznama od c.
pomozno – orodje: ∑ (xᵢ − c) = ∑ xᵢ − n·c -/
theorem vsota_odmikov (l : List ℝ) (c : ℝ) : (l.map fun x => x - c).sum = l.sum - l.length * c := by
  induction l with
  | nil => simp
  | cons a l ih => simp only [List.map_cons, List.sum_cons, ih, List.length_cons]; push_cast; ring

/-- Zaokrožitev korena: (a − e)² < v < (a + e)² da |√v − a| < e.
pomozno – orodje za zaokroževanje korenov -/
theorem koren_pribl {v a e : ℝ} (h0 : 0 ≤ a - e) (h1 : (a - e) ^ 2 < v) (h2 : v < (a + e) ^ 2) (he : 0 < e) :
    |√v - a| < e := by
  have l := Real.lt_sqrt_of_sq_lt h1
  have u : √v < a + e := (Real.sqrt_lt' (by linarith)).mpr h2
  rw [abs_lt]; constructor <;> linarith

/-- Razmah iz največjega in najmanjšega podatka.
pomozno – orodje za računanje razmaha -/
theorem razmah_eq {l : List ℝ} {a b : ℝ} (ha : a ∈ l) (hb : b ∈ l) (h : ∀ x ∈ l, b ≤ x ∧ x ≤ a) :
    razmah l = a - b := by
  have h1 : IsGreatest {x | x ∈ l} a := ⟨ha, fun x hx => (h x hx).2⟩
  have h2 : IsLeast {x | x ∈ l} b := ⟨hb, fun x hx => (h x hx).1⟩
  rw [razmah, h1.csSup_eq, h2.csInf_eq]

/-- Razlaga 3: pri n = 2k + 1 je mediana srednji od urejenih podatkov, pri n = 2k + 2 pa sredina obeh srednjih; v obeh
primerih je vsaj polovica podatkov ≤ M in vsaj polovica ≥ M.
trditev: MAT-SS-1/obdelava-podatkov#mediana
besedilo: »Podatke uredimo po velikosti. Pri lihem $n$ je mediana srednji podatek, pri sodem $n$ pa aritmetična sredina obeh srednjih.« -/
theorem mediana_polovica {l s : List ℝ} (h : Urejeni l s) (hl : l ≠ []) :
    (∀ k, l.length = 2 * k + 1 → mediana l = s.getD k 0) ∧
    (∀ k, l.length = 2 * k + 2 → mediana l = (s.getD k 0 + s.getD (k + 1) 0) / 2) ∧
    l.length ≤ 2 * l.countP (fun x => x ≤ mediana l) ∧ l.length ≤ 2 * l.countP (fun x => mediana l ≤ x) := by
  have hn := h.1.length_eq
  have h0 : 0 < s.length := by rw [← hn]; exact List.length_pos_iff.mpr hl
  have hm : mediana l = med s := by rw [mediana, uredi_eq h]
  have mono : ∀ i j (hj : j < s.length) (hij : i ≤ j), s[i] ≤ s[j] := by
    intro i j hj hij
    rcases hij.eq_or_lt with rfl | hij
    · exact le_rfl
    · exact List.pairwise_iff_getElem.mp h.2 i j _ hj hij
  have lih : ∀ k, s.length = 2 * k + 1 → med s = s.getD k 0 := by
    intro k hk
    rw [med, ite_eq_left (by omega), show s.length / 2 = k by omega]
  have sod : ∀ k, s.length = 2 * k + 2 → med s = (s.getD k 0 + s.getD (k + 1) 0) / 2 := by
    intro k hk
    rw [med, ite_eq_right (by omega), show s.length / 2 = k + 1 by omega, Nat.add_sub_cancel]
  have sp : ∀ (j : ℕ) (m : ℝ), j ≤ s.length → (∀ i (hi : i < s.length), i < j → s[i] ≤ m) →
      j ≤ s.countP (fun x => x ≤ m) := by
    intro j m hj hi
    calc j = (s.take j).length := by simp [hj]
      _ = (s.take j).countP (fun x => x ≤ m) := by
        rw [eq_comm, List.countP_eq_length]
        intro x hx
        obtain ⟨i, hi', rfl⟩ := List.mem_take_iff_getElem.mp hx
        simpa using hi i (by omega) (by omega)
      _ ≤ _ := (List.take_sublist j s).countP_le
  have zg : ∀ (j : ℕ) (m : ℝ), (∀ i (hi : i < s.length), j ≤ i → m ≤ s[i]) →
      s.length - j ≤ s.countP (fun x => m ≤ x) := by
    intro j m hi
    calc s.length - j = (s.drop j).length := by simp
      _ = (s.drop j).countP (fun x => m ≤ x) := by
        rw [eq_comm, List.countP_eq_length]
        intro x hx
        obtain ⟨i, hi', rfl⟩ := List.mem_drop_iff_getElem.mp hx
        simpa using hi (j + i) (by omega) (by omega)
      _ ≤ _ := (List.drop_sublist j s).countP_le
  rw [hm, h.1.countP_eq, h.1.countP_eq, hn]
  refine ⟨lih, sod, ?_⟩
  obtain ⟨k, hk | hk⟩ : ∃ k, s.length = 2 * k + 1 ∨ s.length = 2 * k + 2 := ⟨(s.length - 1) / 2, by omega⟩
  · rw [lih k hk, List.getD_eq_getElem _ _ (by omega)]
    have a := sp (k + 1) s[k] (by omega) fun i hi hij => mono i k (by omega) (by omega)
    have b := zg k s[k] fun i hi hij => mono k i hi hij
    constructor <;> omega
  · rw [sod k hk, List.getD_eq_getElem _ _ (by omega), List.getD_eq_getElem _ _ (by omega)]
    have c := mono k (k + 1) (by omega) (by omega)
    have a := sp (k + 1) ((s[k] + s[k + 1]) / 2) (by omega) fun i hi hij => by
      have := mono i k (by omega) (by omega); linarith
    have b := zg (k + 1) ((s[k] + s[k + 1]) / 2) fun i hi hij => by
      have := mono (k + 1) i hi hij; linarith
    constructor <;> omega

/-- Ocene 3, 1, 4, 3, 5 (n = 5, k = 2) in 4, 1, 3, 2 (n = 4, k = 1). -/
example := (mediana_polovica (l := [3, 1, 4, 3, 5]) (s := [1, 3, 3, 4, 5])
  (by simpa using urejeni_nat (l := [3, 1, 4, 3, 5]) (s := [1, 3, 3, 4, 5]) (by decide) (by decide)) (by simp)).1 2 rfl

example := (mediana_polovica (l := [4, 1, 3, 2]) (s := [1, 2, 3, 4])
  (by simpa using urejeni_nat (l := [4, 1, 3, 2]) (s := [1, 2, 3, 4]) (by decide) (by decide)) (by simp)).2.1 1 rfl

/-- Razlaga 4, Povzetek in Ponovitev: razmah je R = x_max − x_min; to je hkrati največja razdalja med dvema podatkoma.
trditev: MAT-SS-1/obdelava-podatkov#razmah
besedilo: »$R = x_{\max} - x_{\min}$« -/
theorem razmah_obrazec {l : List ℝ} {xmax xmin : ℝ} (h1 : IsGreatest {x | x ∈ l} xmax)
    (h2 : IsLeast {x | x ∈ l} xmin) :
    razmah l = xmax - xmin ∧ IsGreatest {d | ∃ u ∈ l, ∃ v ∈ l, d = |u - v|} (xmax - xmin) := by
  refine ⟨razmah_eq h1.1 h2.1 fun x hx => ⟨h2.2 hx, h1.2 hx⟩, ⟨xmax, h1.1, xmin, h2.1, ?_⟩, ?_⟩
  · rw [abs_of_nonneg (sub_nonneg.mpr (h2.2 h1.1))]
  · rintro _ ⟨u, hu, v, hv, rfl⟩
    have a1 := h1.2 hu; have a2 := h1.2 hv; have a3 := h2.2 hu; have a4 := h2.2 hv
    rw [abs_le]; constructor <;> linarith

/-- Drugi kraj iz uvoda: x_max = 38, x_min = 2. -/
example := razmah_obrazec (l := [2, 38, 35, 3, 22]) (xmax := 38) (xmin := 2)
  ⟨by simp, by intro x hx; simp at hx; rcases hx with rfl | rfl | rfl | rfl | rfl <;> norm_num⟩
  ⟨by simp, by intro x hx; simp at hx; rcases hx with rfl | rfl | rfl | rfl | rfl <;> norm_num⟩

/-- Vsota funkcije podatkov iz frekvenčne tabele je ∑ fᵢ·g(xᵢ).
pomozno – orodje za frekvenčne tabele -/
theorem vsota_tabele (t : List (ℕ × ℝ)) (g : ℝ → ℝ) :
    ((razpisi t).map g).sum = (t.map fun p => (p.1 : ℝ) * g p.2).sum := by
  induction t with
  | nil => simp [razpisi]
  | cons p t ih =>
    unfold razpisi at ih ⊢
    simp [List.flatMap_cons, List.map_append, ih]

/-- Število razpisanih podatkov je vsota frekvenc.
pomozno – orodje za frekvenčne tabele -/
theorem dolzina_tabele (t : List (ℕ × ℝ)) : ((razpisi t).length : ℝ) = (t.map fun p => (p.1 : ℝ)).sum := by
  have := vsota_tabele t fun _ => 1
  simpa using this

/-- Razlaga 3: sredina podatkov iz frekvenčne tabele (vrednost xᵢ zapisana fᵢ-krat) je ∑ fᵢxᵢ/∑ fᵢ; ∑ fᵢxᵢ je vsota,
∑ fᵢ pa število vseh podatkov.
trditev: MAT-SS-1/obdelava-podatkov#tehtana-sredina
besedilo: »Če so podatki v frekvenčni tabeli z vrednostmi $x_i$ in frekvencami $f_i$, računamo **tehtano sredino** $\bar{x} = \dfrac{\sum f_i x_i}{\sum f_i}$. Znak $\sum$ (sigma) pomeni vsoto vseh takih členov: $\sum f_i x_i = f_1 x_1 + f_2 x_2 + \cdots$, $\sum f_i$ pa je število vseh podatkov $n$.« -/
theorem tehtana_sredina (t : List (ℕ × ℝ)) :
    (razpisi t).sum = (t.map fun p => (p.1 : ℝ) * p.2).sum ∧
    ((razpisi t).length : ℝ) = (t.map fun p => (p.1 : ℝ)).sum ∧
    sr (razpisi t) = (t.map fun p => (p.1 : ℝ) * p.2).sum / (t.map fun p => (p.1 : ℝ)).sum := by
  have h : (razpisi t).sum = (t.map fun p => (p.1 : ℝ) * p.2).sum := by simpa using vsota_tabele t id
  exact ⟨h, dolzina_tabele t, by rw [sr, h, dolzina_tabele]⟩

/-- Povzetek: tehtana sredina ∑ fᵢxᵢ/∑ fᵢ je edino število c, pri katerem je tehtana vsota odklonov ∑ fᵢ(xᵢ − c)
enaka 0; to je sredina vseh razpisanih podatkov.
trditev: MAT-SS-1/obdelava-podatkov#tehtana-povzetek
besedilo: »$$\bar{x} = \dfrac{\sum f_i x_i}{\sum f_i}$$« -/
theorem tehtana_povzetek (t : List (ℕ × ℝ)) (h : razpisi t ≠ []) (c : ℝ) :
    (c = (t.map fun p => (p.1 : ℝ) * p.2).sum / (t.map fun p => (p.1 : ℝ)).sum ↔ c = sr (razpisi t)) ∧
    (c = (t.map fun p => (p.1 : ℝ) * p.2).sum / (t.map fun p => (p.1 : ℝ)).sum ↔
      (t.map fun p => (p.1 : ℝ) * (p.2 - c)).sum = 0) := by
  have h0 : ((razpisi t).length : ℝ) ≠ 0 := by simpa using h
  rw [← (tehtana_sredina t).2.2]
  refine ⟨Iff.rfl, ?_⟩
  rw [← vsota_tabele t fun x => x - c, vsota_odmikov, sr, eq_div_iff h0, sub_eq_zero, eq_comm, mul_comm]

example := tehtana_povzetek [(4, 0), (8, 1), (5, 2), (2, 3), (1, 4)] (by simp [razpisi, List.replicate]) (14 / 10)

/-- Ponovitev: x̄ = ∑xᵢ/n je edino število z vsoto odklonov 0 (za neprazen seznam); za podatke iz frekvenčne tabele je
ta količnik enak ∑fᵢxᵢ/∑fᵢ.
trditev: MAT-SS-1/obdelava-podatkov#sredini-ponovitev
besedilo: »$\bar{x} = \frac{\sum x_i}{n}$, s frekvencami $\bar{x} = \frac{\sum f_i x_i}{\sum f_i}$ (na pamet)« -/
theorem sredini_ponovitev (l : List ℝ) (hl : l ≠ []) (c : ℝ) (t : List (ℕ × ℝ)) :
    (c = l.sum / l.length ↔ (l.map fun x => x - c).sum = 0) ∧
    (razpisi t).sum / (razpisi t).length = (t.map fun p => (p.1 : ℝ) * p.2).sum / (t.map fun p => (p.1 : ℝ)).sum := by
  have h0 : (l.length : ℝ) ≠ 0 := by simpa using hl
  refine ⟨?_, (tehtana_sredina t).2.2⟩
  rw [vsota_odmikov, eq_div_iff h0, sub_eq_zero, eq_comm, mul_comm]

example := sredini_ponovitev [3, 5, 6, 8, 8] (by simp) 6 [(4, 0), (8, 1), (5, 2), (2, 3), (1, 4)]

/-- Formule v Primeru 3: za podatke iz frekvenčne tabele je x̄ = ∑fᵢxᵢ/n, σ² = ∑fᵢ(xᵢ − x̄)²/n z n = ∑fᵢ in σ
nenegativni koren iz σ².
trditev: MAT-SS-1/obdelava-podatkov#formule-tabela
besedilo: »$\bar{x} = \dfrac{\sum f_i x_i}{n}$, $\;\sigma^2 = \dfrac{\sum f_i (x_i - \bar{x})^2}{n}$, $\;\sigma = \sqrt{\sigma^2}$« -/
theorem formule_tabela (t : List (ℕ × ℝ)) (n : ℝ) (hn : n = (t.map fun p => (p.1 : ℝ)).sum) :
    sr (razpisi t) = (t.map fun p => (p.1 : ℝ) * p.2).sum / n ∧
    var (razpisi t) = (t.map fun p => (p.1 : ℝ) * (p.2 - sr (razpisi t)) ^ 2).sum / n ∧
    0 ≤ √(var (razpisi t)) ∧ √(var (razpisi t)) ^ 2 = var (razpisi t) := by
  refine ⟨by rw [hn]; exact (tehtana_sredina t).2.2, ?_, Real.sqrt_nonneg _, Real.sq_sqrt ?_⟩
  · rw [var, vsota_tabele t fun x => (x - sr (razpisi t)) ^ 2, dolzina_tabele, hn]
  · refine div_nonneg (List.sum_nonneg fun y hy => ?_) (Nat.cast_nonneg _)
    obtain ⟨x, -, rfl⟩ := List.mem_map.mp hy
    exact sq_nonneg _

example := formule_tabela [(4, 0), (8, 1), (5, 2), (2, 3), (1, 4)] 20 (by norm_num)

/-- Razlaga 4 (preveri): razmah na drugem kraju je 38 − 2 = 36, na prvem 22 − 18 = 4.
trditev: MAT-SS-1/obdelava-podatkov#razmah-uvod
besedilo: »$38 - 2 = 36$, na prvem pa le $22 - 18 = 4$« -/
theorem razmah_uvod : razmah [2, 38, 35, 3, 22] = 38 - 2 ∧ (38 : ℝ) - 2 = 36 ∧
    razmah [20, 22, 19, 21, 18] = 22 - 18 ∧ (22 : ℝ) - 18 = 4 :=
  ⟨razmah_eq (by simp) (by simp) (by norm_num), by norm_num, razmah_eq (by simp) (by simp) (by norm_num), by norm_num⟩

/-! ## Uvod in razlaga -/

/-- Uvod in Razlaga 4: oba kraja imata vsoto 100 in povprečje 20; razmah 22 − 18 = 4 in 38 − 2 = 36; odkloni prvega
kraja od 20 so 0, 2, −1, 1, −2 z vsoto 0.
trditev: MAT-SS-1/obdelava-podatkov#uvod
besedilo: »Vsak je v petih nočeh naštel $100$ utrinkov, torej v povprečju $20$ na uro.« -/
theorem uvod : ([20, 22, 19, 21, 18] : List ℝ).sum = 100 ∧ ([2, 38, 35, 3, 22] : List ℝ).sum = 100 ∧
    sr [20, 22, 19, 21, 18] = 20 ∧ sr [2, 38, 35, 3, 22] = 20 ∧ (22 : ℝ) - 18 = 4 ∧ (38 : ℝ) - 2 = 36 ∧
    (∀ x ∈ ([20, 22, 19, 21, 18] : List ℕ), 18 ≤ x ∧ x ≤ 22) ∧ (∀ x ∈ ([2, 38, 35, 3, 22] : List ℕ), 2 ≤ x ∧ x ≤ 38) ∧
    ([20, 22, 19, 21, 18] : List ℝ).map (· - 20) = [0, 2, -1, 1, -2] ∧ ([0, 2, -1, 1, -2] : List ℝ).sum = 0 := by
  refine ⟨by norm_num, by norm_num, by norm_num [sr], by norm_num [sr], by norm_num, by norm_num, by decide, by decide,
    by norm_num, by norm_num⟩

example := uvod.2.2.2.2.2.2.1 20 (by decide)

example := uvod.2.2.2.2.2.2.2.1 35 (by decide)

/-- Razlaga 1 (preveri): relativna frekvenca 10/40 = 0,25 = 25 %.
trditev: MAT-SS-1/obdelava-podatkov#rel-frekvenca
besedilo: »$\dfrac{10}{40} = 0{,}25$, torej $25\,\%$« -/
theorem rel_frekvenca : (10 : ℝ) / 40 = 25 / 100 := by norm_num

/-- Razlaga 3 (žepnina) in premisli 1: devet po 10 € in en 200 €: povprečje (9·10 + 200)/10 = 29, mediana 10; pri
2000 € povprečje (9·10 + 2000)/10 = 209, mediana ostane 10.
trditev: MAT-SS-1/obdelava-podatkov#zepnina
besedilo: »Povprečje skoči na $\dfrac{9 \cdot 10 + 2\,000}{10} = 209\,\text{€}$, mediana pa ostane $10\,\text{€}$.« -/
theorem zepnina : sr [10, 10, 10, 10, 10, 10, 10, 10, 10, 200] = 29 ∧ med [10, 10, 10, 10, 10, 10, 10, 10, 10, 200] = 10 ∧
    sr [10, 10, 10, 10, 10, 10, 10, 10, 10, 2000] = 209 ∧ med [10, 10, 10, 10, 10, 10, 10, 10, 10, 2000] = 10 ∧
    ((9 : ℝ) * 10 + 200) / 10 = 29 ∧ ((9 : ℝ) * 10 + 2000) / 10 = 209 := by
  refine ⟨by norm_num [sr], by norm_num [med], by norm_num [sr], by norm_num [med], by norm_num, by norm_num⟩

/-- Razlaga 3: mediana ocen 1, 3, 3, 4, 5 je 3.
trditev: MAT-SS-1/obdelava-podatkov#ocene
besedilo: »pri ocenah $1, 3, 3, 4, 5$ je mediana $3$« -/
theorem ocene : med [1, 3, 3, 4, 5] = 3 := by norm_num [med]

/-- Razlaga 5 (preveri): pri Q₁ = 10, Q₃ = 14 je zgornja meja 14 + 1,5·4 = 20 < 21, zato je 21 osamelec.
trditev: MAT-SS-1/obdelava-podatkov#osamelec21
besedilo: »Da, zgornja meja je $14 + 1{,}5 \cdot 4 = 20$.« -/
theorem osamelec21 : (14 : ℝ) + 3 / 2 * (14 - 10) = 20 ∧ (20 : ℝ) < 21 := by norm_num

/-- Razlaga 6: krožni diagram 0,25·360° = 90°; razredna sredina razreda 10–20 je (10 + 20)/2 = 15.
trditev: MAT-SS-1/obdelava-podatkov#razlaga6
besedilo: »$0{,}25 \cdot 360^\circ = 90^\circ$« -/
theorem razlaga6 : (25 / 100 : ℝ) * 360 = 90 ∧ ((10 : ℝ) + 20) / 2 = 15 := by norm_num

/-! ## Rešeni primeri -/

/-- Primer 1, 1. korak: vsota osmih podatkov je 66, sredina 66/8 = 8,25.
trditev: MAT-SS-1/obdelava-podatkov#primer1-sredina
besedilo: »Vsota: $6 + 9 + 7 + 10 + 8 + 9 + 5 + 12 = 66$. Torej $\bar{x} = \dfrac{66}{8} = 8{,}25$.« -/
theorem primer1_sredina : (6 : ℝ) + 9 + 7 + 10 + 8 + 9 + 5 + 12 = 66 ∧ sr [6, 9, 7, 10, 8, 9, 5, 12] = 66 / 8 ∧
    (66 : ℝ) / 8 = 825 / 100 := by
  refine ⟨by norm_num, by norm_num [sr], by norm_num⟩

/-- Primer 1, 2. korak: urejeni podatki so 5, 6, 7, 8, 9, 9, 10, 12; mediana je sredina četrtega in petega, 8,5.
trditev: MAT-SS-1/obdelava-podatkov#primer1-mediana
besedilo: »Urejeni podatki: $5, 6, 7, 8, 9, 9, 10, 12$. Ker je $n = 8$ sod, je mediana sredina četrtega in petega podatka: $M = \dfrac{8 + 9}{2} = 8{,}5$.« -/
theorem primer1_mediana : uredi [6, 9, 7, 10, 8, 9, 5, 12] = [5, 6, 7, 8, 9, 9, 10, 12] ∧
    ([5, 6, 7, 8, 9, 9, 10, 12] : List ℝ)[3] = 8 ∧ ([5, 6, 7, 8, 9, 9, 10, 12] : List ℝ)[4] = 9 ∧
    mediana [6, 9, 7, 10, 8, 9, 5, 12] = (8 + 9) / 2 ∧ ((8 : ℝ) + 9) / 2 = 85 / 10 := by
  have h : uredi [6, 9, 7, 10, 8, 9, 5, 12] = [5, 6, 7, 8, 9, 9, 10, 12] :=
    by
    simpa using uredi_nat [6, 9, 7, 10, 8, 9, 5, 12] [5, 6, 7, 8, 9, 9, 10, 12] (by decide) (by decide)
  exact ⟨h, rfl, rfl, by rw [mediana, h]; norm_num [med], by norm_num⟩

/-- Primer 1, 4. korak: razmah podatkov je 12 − 5 = 7.
trditev: MAT-SS-1/obdelava-podatkov#primer1-razmah
besedilo: »Razmah: $R = 12 - 5 = 7$.« -/
theorem primer1_razmah : razmah [6, 9, 7, 10, 8, 9, 5, 12] = 12 - 5 ∧ (12 : ℝ) - 5 = 7 :=
  ⟨razmah_eq (by simp) (by simp) (by norm_num), by norm_num⟩

/-- Primer 1: vsota 66, x̄ = 66/8 = 8,25; urejeni podatki 5, 6, 7, 8, 9, 9, 10, 12, M = (8 + 9)/2 = 8,5; modus 9
(dvakrat, druge vrednosti enkrat); razmah 12 − 5 = 7.
trditev: MAT-SS-1/obdelava-podatkov#primer1
besedilo: »Odgovor: aritmetična sredina je $8{,}25$ utrinka, mediana $8{,}5$, modus $9$ in razmah $7$ utrinkov.« -/
theorem primer1 : ([6, 9, 7, 10, 8, 9, 5, 12] : List ℝ).sum = 66 ∧ sr [6, 9, 7, 10, 8, 9, 5, 12] = 66 / 8 ∧
    (66 / 8 : ℝ) = 825 / 100 ∧
    (([6, 9, 7, 10, 8, 9, 5, 12] : List ℕ).Perm [5, 6, 7, 8, 9, 9, 10, 12] ∧
      ([5, 6, 7, 8, 9, 9, 10, 12] : List ℕ).Pairwise (· ≤ ·)) ∧
    med [5, 6, 7, 8, 9, 9, 10, 12] = (8 + 9) / 2 ∧ ((8 : ℝ) + 9) / 2 = 85 / 10 ∧
    (List.count 9 [6, 9, 7, 10, 8, 9, 5, 12] = 2 ∧
      ∀ v ∈ ([6, 9, 7, 10, 8, 9, 5, 12] : List ℕ), v ≠ 9 → List.count v [6, 9, 7, 10, 8, 9, 5, 12] = 1) ∧
    (12 : ℝ) - 5 = 7 := by
  refine ⟨by norm_num, by norm_num [sr], by norm_num, by decide, by norm_num [med], by norm_num, by decide,
    by norm_num⟩

example := primer1.2.2.2.2.2.2.1.2 5 (by decide) (by decide)

/-- Urejeni časi poti v šolo.
pomozno – orodje za mediano in kvartila -/
theorem uredi_casi : uredi [12, 15, 14, 18, 16, 13, 17, 15, 14, 16, 45] =
    [12, 13, 14, 14, 15, 15, 16, 16, 17, 18, 45] :=
  by
    simpa using uredi_nat [12, 15, 14, 18, 16, 13, 17, 15, 14, 16, 45] [12, 13, 14, 14, 15, 15, 16, 16, 17, 18, 45] (by decide) (by decide)

/-- Primer 2, 2. korak: mediana enajstih časov je šesti urejeni podatek, 15.
trditev: MAT-SS-1/obdelava-podatkov#primer2-mediana
besedilo: »Mediana je šesti podatek: $Q_2 = M = 15\,\text{min}$.« -/
theorem primer2_mediana : mediana [12, 15, 14, 18, 16, 13, 17, 15, 14, 16, 45] = 15 ∧
    (uredi [12, 15, 14, 18, 16, 13, 17, 15, 14, 16, 45])[5]? = some 15 := by
  rw [mediana, uredi_casi]; norm_num [med]

/-- Primer 2, 3. korak: spodnja polovica (prvih pet urejenih) 12, 13, 14, 14, 15 ima mediano Q₁ = 14, zgornja (zadnjih
pet) 16, 16, 17, 18, 45 pa Q₃ = 17.
trditev: MAT-SS-1/obdelava-podatkov#primer2-kvartila
besedilo: »Spodnja polovica (brez šestega podatka): $12, 13, 14, 14, 15$, zato je $Q_1 = 14\,\text{min}$. Zgornja polovica: $16, 16, 17, 18, 45$, zato je $Q_3 = 17\,\text{min}$.« -/
theorem primer2_kvartila :
    (uredi [12, 15, 14, 18, 16, 13, 17, 15, 14, 16, 45]).take 5 = [12, 13, 14, 14, 15] ∧
    med [12, 13, 14, 14, 15] = 14 ∧ kv1 [12, 15, 14, 18, 16, 13, 17, 15, 14, 16, 45] = 14 ∧
    (uredi [12, 15, 14, 18, 16, 13, 17, 15, 14, 16, 45]).drop 6 = [16, 16, 17, 18, 45] ∧
    med [16, 16, 17, 18, 45] = 17 ∧ kv3 [12, 15, 14, 18, 16, 13, 17, 15, 14, 16, 45] = 17 := by
  rw [kv1, kv3, uredi_casi]
  refine ⟨rfl, by norm_num [med], by norm_num [Q1, med], rfl, by norm_num [med], by norm_num [Q3, med]⟩

/-- Primer 2, 4. korak: medkvartilni razmik podatkov je Q₃ − Q₁ = 17 − 14 = 3.
trditev: MAT-SS-1/obdelava-podatkov#primer2-razmik
besedilo: »Medkvartilni razmik: $17 - 14 = 3\,\text{min}$.« -/
theorem primer2_razmik : kv3 [12, 15, 14, 18, 16, 13, 17, 15, 14, 16, 45] -
      kv1 [12, 15, 14, 18, 16, 13, 17, 15, 14, 16, 45] = 17 - 14 ∧ (17 : ℝ) - 14 = 3 := by
  rw [primer2_kvartila.2.2.1, primer2_kvartila.2.2.2.2.2]; norm_num

/-- Primer 2, 5. korak: meji sta 9,5 in 21,5; med podatki je osamelec natanko 45, vsi ostali so med mejama.
trditev: MAT-SS-1/obdelava-podatkov#primer2-osamelec
besedilo: »Meji: spodnja $14 - 1{,}5 \cdot 3 = 9{,}5$, zgornja $17 + 1{,}5 \cdot 3 = 21{,}5$. Podatek $45$ je nad zgornjo mejo, torej je osamelec. Vsi ostali podatki so znotraj mej.« -/
theorem primer2_osamelec : (14 : ℝ) - 3 / 2 * 3 = 95 / 10 ∧ (17 : ℝ) + 3 / 2 * 3 = 215 / 10 ∧
    ∀ x ∈ ([12, 15, 14, 18, 16, 13, 17, 15, 14, 16, 45] : List ℝ),
      (Osamelec [12, 15, 14, 18, 16, 13, 17, 15, 14, 16, 45] x ↔ x = 45) ∧ (x ≠ 45 → 95 / 10 ≤ x ∧ x ≤ 215 / 10) := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  intro x hx
  rw [Osamelec, primer2_kvartila.2.2.1, primer2_kvartila.2.2.2.2.2]
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
  rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> norm_num

example := (primer2_osamelec.2.2 12 (by simp)).2 (by norm_num)

/-- Primer 2, 6. korak: vsota 195, sredina 195/11 ≈ 17,7; brez osamelca sredina 150/10 = 15 in mediana 15.
trditev: MAT-SS-1/obdelava-podatkov#primer2-sredini
besedilo: »Vsota je $195$, zato je $\bar{x} = \dfrac{195}{11} \approx 17{,}7\,\text{min}$. Brez osamelca bi bila sredina $\dfrac{150}{10} = 15\,\text{min}$, mediana pa bi ostala $15\,\text{min}$.« -/
theorem primer2_sredini : ([12, 15, 14, 18, 16, 13, 17, 15, 14, 16, 45] : List ℝ).sum = 195 ∧
    sr [12, 15, 14, 18, 16, 13, 17, 15, 14, 16, 45] = 195 / 11 ∧ |(195 : ℝ) / 11 - 177 / 10| < 5 / 100 ∧
    sr [12, 15, 14, 18, 16, 13, 17, 15, 14, 16] = 150 / 10 ∧ (150 : ℝ) / 10 = 15 ∧
    mediana [12, 15, 14, 18, 16, 13, 17, 15, 14, 16] = 15 := by
  refine ⟨by norm_num, by norm_num [sr], by norm_num [abs_lt], by norm_num [sr], by norm_num, ?_⟩
  have h : uredi [12, 15, 14, 18, 16, 13, 17, 15, 14, 16] = [12, 13, 14, 14, 15, 15, 16, 16, 17, 18] :=
    by
    simpa using uredi_nat [12, 15, 14, 18, 16, 13, 17, 15, 14, 16] [12, 13, 14, 14, 15, 15, 16, 16, 17, 18] (by decide) (by decide)
  rw [mediana, h]; norm_num [med]

/-- Primer 2 in Na sliki: urejeni podatki 12, 13, 14, 14, 15, 15, 16, 16, 17, 18, 45; Q₂ = M = 15, Q₁ = 14, Q₃ = 17,
Q₃ − Q₁ = 3; meji 14 − 1,5·3 = 9,5 in 17 + 1,5·3 = 21,5; edini osamelec je 45; vsota 195, x̄ = 195/11 ≈ 17,7;
brez osamelca 150/10 = 15, mediana 15.
trditev: MAT-SS-1/obdelava-podatkov#primer2
besedilo: »Odgovor: $Q_1 = 14\,\text{min}$, $Q_2 = 15\,\text{min}$, $Q_3 = 17\,\text{min}$, medkvartilni razmik je $3\,\text{min}$, osamelec je $45\,\text{min}$.« -/
theorem primer2 :
    (([12, 15, 14, 18, 16, 13, 17, 15, 14, 16, 45] : List ℕ).Perm [12, 13, 14, 14, 15, 15, 16, 16, 17, 18, 45] ∧
      ([12, 13, 14, 14, 15, 15, 16, 16, 17, 18, 45] : List ℕ).Pairwise (· ≤ ·)) ∧
    med [12, 13, 14, 14, 15, 15, 16, 16, 17, 18, 45] = 15 ∧ Q1 [12, 13, 14, 14, 15, 15, 16, 16, 17, 18, 45] = 14 ∧
    Q3 [12, 13, 14, 14, 15, 15, 16, 16, 17, 18, 45] = 17 ∧ (17 : ℝ) - 14 = 3 ∧ (14 : ℝ) - 3 / 2 * 3 = 19 / 2 ∧
    (17 : ℝ) + 3 / 2 * 3 = 43 / 2 ∧ (43 / 2 : ℝ) < 45 ∧
    (∀ x ∈ ([12, 13, 14, 14, 15, 15, 16, 16, 17, 18] : List ℝ), 19 / 2 ≤ x ∧ x ≤ 43 / 2) ∧
    ([12, 15, 14, 18, 16, 13, 17, 15, 14, 16, 45] : List ℝ).sum = 195 ∧
    |sr [12, 15, 14, 18, 16, 13, 17, 15, 14, 16, 45] - 177 / 10| < 5 / 100 ∧
    sr [12, 15, 14, 18, 16, 13, 17, 15, 14, 16] = 150 / 10 ∧ (150 / 10 : ℝ) = 15 ∧
    med [12, 13, 14, 14, 15, 15, 16, 16, 17, 18] = 15 := by
  refine ⟨by decide, by norm_num [med], by norm_num [Q1, med], by norm_num [Q3, med], by norm_num, by norm_num,
    by norm_num, by norm_num, by norm_num, by norm_num, ?_, by norm_num [sr], by norm_num, by norm_num [med]⟩
  rw [abs_lt]; norm_num [sr]

example := primer2.2.2.2.2.2.2.2.2.1 18 (by simp)

/-- Frekvenčna tabela bratov in sester: (frekvenca, vrednost). -/
def bratje : List (ℕ × ℝ) := [(4, 0), (8, 1), (5, 2), (2, 3), (1, 4)]

/-- Razpisana tabela bratov in sester.
pomozno – orodje: 20 razpisanih podatkov -/
theorem razpisi_bratje : razpisi bratje = [0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 4] := by
  simp [razpisi, bratje, List.replicate]

/-- Sredina podatkov o bratih in sestrah.
pomozno – orodje: 28/20 -/
theorem sr_bratje : sr (razpisi bratje) = 28 / 20 := by
  rw [(tehtana_sredina bratje).2.2]; norm_num [bratje]

/-- Primer 3, 1. korak: tabela opisuje 20 podatkov, 4 + 8 + 5 + 2 + 1 = 20.
trditev: MAT-SS-1/obdelava-podatkov#primer3-stevilo
besedilo: »Preveri število podatkov: $4 + 8 + 5 + 2 + 1 = 20$.« -/
theorem primer3_stevilo : (razpisi bratje).length = 4 + 8 + 5 + 2 + 1 ∧ 4 + 8 + 5 + 2 + 1 = 20 := by
  rw [razpisi_bratje]; simp

/-- Primer 3, 2. korak: ∑ fᵢxᵢ = 0 + 8 + 10 + 6 + 4 = 28, sredina razpisanih podatkov je 28/20 = 1,4.
trditev: MAT-SS-1/obdelava-podatkov#primer3-sredina
besedilo: »Vsota vrednosti: $\sum f_i x_i = 0 + 8 + 10 + 6 + 4 = 28$, zato je $\bar{x} = \dfrac{28}{20} = 1{,}4$.« -/
theorem primer3_sredina : (bratje.map fun p => (p.1 : ℝ) * p.2) = [0, 8, 10, 6, 4] ∧
    (0 : ℝ) + 8 + 10 + 6 + 4 = 28 ∧ sr (razpisi bratje) = 28 / 20 ∧ (28 : ℝ) / 20 = 14 / 10 := by
  refine ⟨by norm_num [bratje], by norm_num, sr_bratje, by norm_num⟩

/-- Primer 3, 4. korak: produkti frekvence in kvadrata odklona so 7,84; 1,28; 1,8; 5,12; 6,76 z vsoto 22,8, kar je vsota
kvadratov odklonov vseh 20 podatkov.
trditev: MAT-SS-1/obdelava-podatkov#primer3-kvadrati
besedilo: »Kvadrati odklonov od $\bar{x} = 1{,}4$, pomnoženi s frekvenco (npr. $(0 - 1{,}4)^2 = 1{,}96$): $4 \cdot 1{,}96 = 7{,}84$; $8 \cdot 0{,}16 = 1{,}28$; $5 \cdot 0{,}36 = 1{,}8$; $2 \cdot 2{,}56 = 5{,}12$; $1 \cdot 6{,}76 = 6{,}76$. Vsota je $22{,}8$.« -/
theorem primer3_kvadrati : (0 - 14 / 10 : ℝ) ^ 2 = 196 / 100 ∧
    (bratje.map fun p => (p.1 : ℝ) * (p.2 - 14 / 10) ^ 2) =
      [4 * (196 / 100), 8 * (16 / 100), 5 * (36 / 100), 2 * (256 / 100), 1 * (676 / 100)] ∧
    (4 : ℝ) * (196 / 100) = 784 / 100 ∧ (8 : ℝ) * (16 / 100) = 128 / 100 ∧ (5 : ℝ) * (36 / 100) = 18 / 10 ∧
    (2 : ℝ) * (256 / 100) = 512 / 100 ∧ (1 : ℝ) * (676 / 100) = 676 / 100 ∧
    ((razpisi bratje).map fun x => (x - sr (razpisi bratje)) ^ 2).sum = 228 / 10 := by
  refine ⟨by norm_num, by norm_num [bratje], by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, ?_⟩
  rw [vsota_tabele bratje fun x => (x - sr (razpisi bratje)) ^ 2, sr_bratje]; norm_num [bratje]

/-- Primer 3, 6. korak: za razpisanih 20 podatkov je x̄ = 1,4, M = 1, modus 1 (vsaka druga vrednost je redkejša),
σ² = 1,14 in σ ≈ 1,07.
trditev: MAT-SS-1/obdelava-podatkov#primer3-odgovor
besedilo: »Odgovor: $\bar{x} = 1{,}4$, $M = 1$, modus $1$, $\sigma^2 = 1{,}14$ in $\sigma \approx 1{,}07$« -/
theorem primer3_odgovor : sr (razpisi bratje) = 14 / 10 ∧ mediana (razpisi bratje) = 1 ∧
    (∀ p ∈ bratje, p.2 ≠ 1 → p.1 < 8) ∧ (8, 1) ∈ bratje ∧ var (razpisi bratje) = 114 / 100 ∧
    |√(var (razpisi bratje)) - 107 / 100| < 5 / 1000 := by
  have hv : var (razpisi bratje) = 114 / 100 := by
    rw [(formule_tabela bratje 20 (by norm_num [bratje])).2.1, sr_bratje]; norm_num [bratje]
  have hu : uredi (razpisi bratje) = razpisi bratje := by
    refine uredi_eq ⟨List.Perm.refl _, ?_⟩
    rw [razpisi_bratje]; norm_num
  refine ⟨by rw [sr_bratje]; norm_num, ?_, by norm_num [bratje], by simp [bratje], hv, ?_⟩
  · rw [mediana, hu, razpisi_bratje]; norm_num [med]
  · rw [hv]; exact koren_pribl (by norm_num) (by norm_num) (by norm_num) (by norm_num)

example := primer3_odgovor.2.2.1 (4, 0) (by simp [bratje]) (by norm_num)

/-- Primer 3 (frekvenčna tabela 0, 1, 2, 3, 4 s frekvencami 4, 8, 5, 2, 1): n = 20, ∑ fᵢxᵢ = 28, x̄ = 1,4 (tudi kot
sredina razpisanih 20 podatkov); M = 1 (10. in 11. podatek), modus 1; ∑ fᵢ(xᵢ − 1,4)² = 7,84 + 1,28 + 1,8 + 5,12 +
6,76 = 22,8, σ² = 22,8/20 = 1,14, σ = √1,14 ≈ 1,07.
trditev: MAT-SS-1/obdelava-podatkov#primer3
besedilo: »Varianca: $\sigma^2 = \dfrac{22{,}8}{20} = 1{,}14$. Standardni odklon: $\sigma = \sqrt{1{,}14} \approx 1{,}07$.« -/
theorem primer3 :
    (4 : ℝ) + 8 + 5 + 2 + 1 = 20 ∧ (4 : ℝ) * 0 + 8 * 1 + 5 * 2 + 2 * 3 + 1 * 4 = 28 ∧ (28 : ℝ) / 20 = 14 / 10 ∧
    sr [0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 4] = 14 / 10 ∧
    med [0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 4] = 1 ∧
    (0 - 14 / 10 : ℝ) ^ 2 = 196 / 100 ∧
    (4 : ℝ) * (0 - 14 / 10) ^ 2 = 784 / 100 ∧ (8 : ℝ) * (1 - 14 / 10) ^ 2 = 128 / 100 ∧
    (5 : ℝ) * (2 - 14 / 10) ^ 2 = 18 / 10 ∧ (2 : ℝ) * (3 - 14 / 10) ^ 2 = 512 / 100 ∧
    (1 : ℝ) * (4 - 14 / 10) ^ 2 = 676 / 100 ∧
    (784 / 100 : ℝ) + 128 / 100 + 18 / 10 + 512 / 100 + 676 / 100 = 228 / 10 ∧ (228 / 10 : ℝ) / 20 = 114 / 100 ∧
    var [0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 4] = 114 / 100 ∧
    |√(114 / 100 : ℝ) - 107 / 100| < 5 / 1000 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num [sr], by norm_num [med], by norm_num, by norm_num,
    by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num [var, sr], ?_⟩
  have l : (1065 / 1000 : ℝ) < √(114 / 100) := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have u : √(114 / 100 : ℝ) < 1075 / 1000 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  rw [abs_lt]; constructor <;> linarith

/-- Primer 3: razpisani podatki so urejeni, modus je 1 (vrednost 1 se pojavi 8-krat, vsaka druga redkeje).
trditev: MAT-SS-1/obdelava-podatkov#primer3-modus
besedilo: »Modus je $1$ (največja frekvenca $8$).« -/
theorem primer3_modus :
    ([0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 4] : List ℕ).Pairwise (· ≤ ·) ∧
    List.count 1 [0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 4] = 8 ∧
    ∀ v ∈ ([0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 4] : List ℕ), v ≠ 1 →
      List.count v [0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 4] < 8 := by
  decide

example := primer3_modus.2.2 2 (by decide) (by decide)

/-- Primer 3 (Pogoste napake): napačni imenovalec 28/5 = 5,6 namesto 28/20 = 1,4.
trditev: MAT-SS-1/obdelava-podatkov#primer3-napaka
besedilo: »Pri frekvenčni tabeli učenci pogosto delijo s številom različnih vrednosti (v Primeru 3 s $5$), ne s številom podatkov ($20$).« -/
theorem primer3_napaka : (28 : ℝ) / 5 ≠ 28 / 20 := by norm_num

/-- Primer 4, 1. korak: pet podatkov ima povprečje 16 natanko tedaj, ko je njihova vsota 5·16 = 80.
trditev: MAT-SS-1/obdelava-podatkov#primer4-vsota
besedilo: »Vsota vseh petih noči mora biti $5 \cdot 16 = 80$, ker je vsota enaka številu podatkov krat povprečje.« -/
theorem primer4_vsota (a b c d e : ℝ) : (sr [a, b, c, d, e] = 16 ↔ [a, b, c, d, e].sum = 5 * 16) ∧
    (5 : ℝ) * 16 = 80 ∧ ∀ (l : List ℝ), l ≠ [] → l.sum = l.length * sr l := by
  refine ⟨?_, by norm_num, fun l hl => ?_⟩
  · unfold sr
    rw [div_eq_iff (by simp)]
    norm_num
  · have h0 : (l.length : ℝ) ≠ 0 := by simpa using hl
    rw [sr, mul_div_cancel₀ _ h0]

example := (primer4_vsota 14 18 11 20 17).2.2 [14, 18, 11, 20, 17] (by simp)

/-- Primer 4, 2. korak: prve štiri noči skupaj 63 utrinkov, zato mora biti peti podatek x z 63 + x = 80.
trditev: MAT-SS-1/obdelava-podatkov#primer4-stiri
besedilo: »Vsota prvih štirih noči: $14 + 18 + 11 + 20 = 63$.« -/
theorem primer4_stiri : (14 : ℝ) + 18 + 11 + 20 = 63 ∧ ∀ x : ℝ, [14, 18, 11, 20, x].sum = 63 + x := by
  refine ⟨by norm_num, fun x => ?_⟩
  simp only [List.sum_cons, List.sum_nil]; ring

/-- Primer 4 (premisli): (14 + 18 + 11 + 20 + x₅)/5 = 16 ⇔ x₅ = 80 − 63 = 17; 5·16 = 80, 14 + 18 + 11 + 20 = 63.
trditev: MAT-SS-1/obdelava-podatkov#primer4
besedilo: »$x_5 = 80 - 63 = 17$ utrinkov.« -/
theorem primer4 (x : ℝ) : sr [14, 18, 11, 20, x] = 16 ↔ x = 17 := by
  unfold sr
  simp
  constructor
  · intro h; linarith
  · rintro rfl; norm_num

/-- Primer 4: 5·16 = 80, 14 + 18 + 11 + 20 = 63, 80 − 63 = 17, (63 + 17)/5 = 16.
trditev: MAT-SS-1/obdelava-podatkov#primer4-racun
besedilo: »Preizkus: $\dfrac{63 + 17}{5} = 16$.« -/
theorem primer4_racun : (5 : ℝ) * 16 = 80 ∧ (14 : ℝ) + 18 + 11 + 20 = 63 ∧ (80 : ℝ) - 63 = 17 ∧
    ((63 : ℝ) + 17) / 5 = 16 := by norm_num

/-! ## Za maturo -/

/-- Urejeno število sklec.
pomozno – orodje za mediano in kvartila -/
theorem uredi_sklece : uredi [15, 8, 12, 20, 9, 14, 11] = [8, 9, 11, 12, 14, 15, 20] :=
  by
    simpa using uredi_nat [15, 8, 12, 20, 9, 14, 11] [8, 9, 11, 12, 14, 15, 20] (by decide) (by decide)

/-- Naloga 1, 2. korak: mediana sedmih podatkov je četrti urejeni podatek, 12.
trditev: MAT-SS-1/obdelava-podatkov#naloga1-mediana
besedilo: »Pri $n = 7$ je mediana četrti podatek: $M = 12$.« -/
theorem naloga1_mediana : mediana [15, 8, 12, 20, 9, 14, 11] = 12 ∧
    (uredi [15, 8, 12, 20, 9, 14, 11])[3]? = some 12 := by
  rw [mediana, uredi_sklece]; norm_num [med]

/-- Naloga 1, 3. korak: spodnja polovica 8, 9, 11 z mediano Q₁ = 9, zgornja 14, 15, 20 z mediano Q₃ = 15.
trditev: MAT-SS-1/obdelava-podatkov#naloga1-kvartila
besedilo: »Spodnja polovica brez mediane je $8, 9, 11$, zato je $Q_1 = 9$. Zgornja polovica je $14, 15, 20$, zato je $Q_3 = 15$.« -/
theorem naloga1_kvartila : (uredi [15, 8, 12, 20, 9, 14, 11]).take 3 = [8, 9, 11] ∧ med [8, 9, 11] = 9 ∧
    kv1 [15, 8, 12, 20, 9, 14, 11] = 9 ∧ (uredi [15, 8, 12, 20, 9, 14, 11]).drop 4 = [14, 15, 20] ∧
    med [14, 15, 20] = 15 ∧ kv3 [15, 8, 12, 20, 9, 14, 11] = 15 := by
  rw [kv1, kv3, uredi_sklece]
  refine ⟨rfl, by norm_num [med], by norm_num [Q1, med], rfl, by norm_num [med], by norm_num [Q3, med]⟩

/-- Naloga 1, 4. korak: medkvartilni razmik podatkov je 15 − 9 = 6.
trditev: MAT-SS-1/obdelava-podatkov#naloga1-razmik
besedilo: »Medkvartilni razmik: $Q_3 - Q_1 = 15 - 9 = 6$.« -/
theorem naloga1_razmik : kv3 [15, 8, 12, 20, 9, 14, 11] - kv1 [15, 8, 12, 20, 9, 14, 11] = 15 - 9 ∧
    (15 : ℝ) - 9 = 6 := by
  rw [naloga1_kvartila.2.2.1, naloga1_kvartila.2.2.2.2.2]; norm_num

/-- Naloga 1, 5. korak: meji sta 0 in 24; noben podatek ni osamelec, najmanjši je 8, največji 20.
trditev: MAT-SS-1/obdelava-podatkov#naloga1-osamelci
besedilo: »Meji za osamelce sta $9 - 1{,}5 \cdot 6 = 0$ in $15 + 1{,}5 \cdot 6 = 24$. Osamelcev ni, zato brka segata do $8$ in do $20$.« -/
theorem naloga1_osamelci : (9 : ℝ) - 3 / 2 * 6 = 0 ∧ (15 : ℝ) + 3 / 2 * 6 = 24 ∧
    (∀ x ∈ ([15, 8, 12, 20, 9, 14, 11] : List ℝ), ¬ Osamelec [15, 8, 12, 20, 9, 14, 11] x) ∧
    IsLeast {x | x ∈ ([15, 8, 12, 20, 9, 14, 11] : List ℝ)} 8 ∧
    IsGreatest {x | x ∈ ([15, 8, 12, 20, 9, 14, 11] : List ℝ)} 20 := by
  have h : ∀ x ∈ ([15, 8, 12, 20, 9, 14, 11] : List ℝ), 8 ≤ x ∧ x ≤ 20 := by norm_num
  refine ⟨by norm_num, by norm_num, fun x hx => ?_, ⟨by simp, fun x hx => (h x hx).1⟩,
    ⟨by simp, fun x hx => (h x hx).2⟩⟩
  rw [Osamelec, naloga1_kvartila.2.2.1, naloga1_kvartila.2.2.2.2.2]
  have := h x hx
  rintro (h1 | h1) <;> linarith

example := naloga1_osamelci.2.2.1 20 (by simp)

/-- Naloga 1 in `RACUN`: urejeni 8, 9, 11, 12, 14, 15, 20; M = 12, Q₁ = 9, Q₃ = 15, Q₃ − Q₁ = 6; meji 9 − 1,5·6 = 0
in 15 + 1,5·6 = 24, osamelcev ni; pet števil 8, 9, 12, 15, 20.
trditev: MAT-SS-1/obdelava-podatkov#naloga1
besedilo: »Odgovor: pet števil je $8$, $9$, $12$, $15$ in $20$; medkvartilni razmik je $6$ sklec.« -/
theorem naloga1 :
    (([15, 8, 12, 20, 9, 14, 11] : List ℕ).Perm [8, 9, 11, 12, 14, 15, 20] ∧
      ([8, 9, 11, 12, 14, 15, 20] : List ℕ).Pairwise (· ≤ ·)) ∧
    med [8, 9, 11, 12, 14, 15, 20] = 12 ∧ Q1 [8, 9, 11, 12, 14, 15, 20] = 9 ∧ Q3 [8, 9, 11, 12, 14, 15, 20] = 15 ∧
    (15 : ℝ) - 9 = 6 ∧ (9 : ℝ) - 3 / 2 * 6 = 0 ∧ (15 : ℝ) + 3 / 2 * 6 = 24 ∧
    (∀ x ∈ ([8, 9, 11, 12, 14, 15, 20] : List ℝ), 0 ≤ x ∧ x ≤ 24) := by
  refine ⟨by decide, by norm_num [med], by norm_num [Q1, med], by norm_num [Q3, med], by norm_num, by norm_num,
    by norm_num, by norm_num⟩

example := naloga1.2.2.2.2.2.2.2 20 (by simp)

/-- Pomožno: √5 in √(136/6) na štiri decimalke.
pomozno – meje za √5 in √(136/6) na štiri decimalke (orodje za zaokroževanje) -/
theorem meje : (22360 / 10000 : ℝ) < √5 ∧ √5 < 22361 / 10000 ∧ (47609 / 10000 : ℝ) < √(136 / 6) ∧
    √(136 / 6 : ℝ) < 47610 / 10000 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [Real.lt_sqrt (by norm_num)]; norm_num
  · rw [Real.sqrt_lt' (by norm_num)]; norm_num
  · rw [Real.lt_sqrt (by norm_num)]; norm_num
  · rw [Real.sqrt_lt' (by norm_num)]; norm_num

/-- Naloga 2 a), prva postaja: vsota 240, x̄ = 240/6 = 40, urejeni podatki 37, 38, 40, 40, 41, 44, M = (40 + 40)/2 = 40.
trditev: MAT-SS-1/obdelava-podatkov#naloga2-a1
besedilo: »a) Prva postaja: vsota je $38 + 41 + 40 + 44 + 37 + 40 = 240$, zato je $\bar{x} = \dfrac{240}{6} = 40\,\text{km/h}$. Urejeni podatki so $37, 38, 40, 40, 41, 44$, mediana je $M = \dfrac{40 + 40}{2} = 40\,\text{km/h}$.« -/
theorem naloga2_a1 : (38 : ℝ) + 41 + 40 + 44 + 37 + 40 = 240 ∧ sr [38, 41, 40, 44, 37, 40] = 240 / 6 ∧
    (240 : ℝ) / 6 = 40 ∧ uredi [38, 41, 40, 44, 37, 40] = [37, 38, 40, 40, 41, 44] ∧
    mediana [38, 41, 40, 44, 37, 40] = (40 + 40) / 2 ∧ ((40 : ℝ) + 40) / 2 = 40 := by
  have h : uredi [38, 41, 40, 44, 37, 40] = [37, 38, 40, 40, 41, 44] :=
    by
    simpa using uredi_nat [38, 41, 40, 44, 37, 40] [37, 38, 40, 40, 41, 44] (by decide) (by decide)
  refine ⟨by norm_num, by norm_num [sr], by norm_num, h, by rw [mediana, h]; norm_num [med], by norm_num⟩

/-- Naloga 2 a), druga postaja: vsota 240, x̄ = 40, urejeni podatki 33, 35, 39, 43, 44, 46, M = (39 + 43)/2 = 41.
trditev: MAT-SS-1/obdelava-podatkov#naloga2-a2
besedilo: »a) Druga postaja: vsota je $35 + 46 + 39 + 43 + 33 + 44 = 240$, zato je $\bar{x} = 40\,\text{km/h}$. Urejeni podatki so $33, 35, 39, 43, 44, 46$, mediana je $M = \dfrac{39 + 43}{2} = 41\,\text{km/h}$.« -/
theorem naloga2_a2 : (35 : ℝ) + 46 + 39 + 43 + 33 + 44 = 240 ∧ sr [35, 46, 39, 43, 33, 44] = 40 ∧
    uredi [35, 46, 39, 43, 33, 44] = [33, 35, 39, 43, 44, 46] ∧
    mediana [35, 46, 39, 43, 33, 44] = (39 + 43) / 2 ∧ ((39 : ℝ) + 43) / 2 = 41 := by
  have h : uredi [35, 46, 39, 43, 33, 44] = [33, 35, 39, 43, 44, 46] :=
    by
    simpa using uredi_nat [35, 46, 39, 43, 33, 44] [33, 35, 39, 43, 44, 46] (by decide) (by decide)
  refine ⟨by norm_num, by norm_num [sr], h, by rw [mediana, h]; norm_num [med], by norm_num⟩

/-- Naloga 2 b), prva postaja: odkloni −2, 1, 0, 4, −3, 0; vsota kvadratov 30; σ² = 30/6 = 5, σ = √5 = 2,2360… ≈ 2,24.
trditev: MAT-SS-1/obdelava-podatkov#naloga2-b1
besedilo: »b) Prva postaja: odkloni od $40$ so $-2, 1, 0, 4, -3, 0$, vsota kvadratov je $4 + 1 + 0 + 16 + 9 + 0 = 30$. Varianca je $\sigma^2 = \dfrac{30}{6} = 5$, standardni odklon $\sigma = \sqrt{5} = 2{,}2360\ldots \approx 2{,}24\,\text{km/h}$.« -/
theorem naloga2_b1 :
    ([38, 41, 40, 44, 37, 40] : List ℝ).map (· - sr [38, 41, 40, 44, 37, 40]) = [-2, 1, 0, 4, -3, 0] ∧
    ([-2, 1, 0, 4, -3, 0] : List ℝ).map (· ^ 2) = [4, 1, 0, 16, 9, 0] ∧ (4 : ℝ) + 1 + 0 + 16 + 9 + 0 = 30 ∧
    var [38, 41, 40, 44, 37, 40] = 30 / 6 ∧ (30 : ℝ) / 6 = 5 ∧
    (22360 / 10000 ≤ √(var [38, 41, 40, 44, 37, 40]) ∧ √(var [38, 41, 40, 44, 37, 40]) < 22361 / 10000) ∧
    |√(var [38, 41, 40, 44, 37, 40]) - 224 / 100| < 5 / 1000 := by
  have hv : var [38, 41, 40, 44, 37, 40] = 5 := by norm_num [var, sr]
  obtain ⟨l, u, -⟩ := meje
  rw [hv]
  refine ⟨by norm_num [sr], by norm_num, by norm_num, by norm_num, by norm_num, ⟨l.le, u⟩, ?_⟩
  exact koren_pribl (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Naloga 2 b), druga postaja: odkloni −5, 6, −1, 3, −7, 4; vsota kvadratov 136; σ² = 136/6 = 22,666…,
σ = 4,7609… ≈ 4,76.
trditev: MAT-SS-1/obdelava-podatkov#naloga2-b2
besedilo: »b) Druga postaja: odkloni od $40$ so $-5, 6, -1, 3, -7, 4$, vsota kvadratov je $25 + 36 + 1 + 9 + 49 + 16 = 136$. Varianca je $\sigma^2 = \dfrac{136}{6} = 22{,}666\ldots$, standardni odklon $\sigma = 4{,}7609\ldots \approx 4{,}76\,\text{km/h}$.« -/
theorem naloga2_b2 :
    ([35, 46, 39, 43, 33, 44] : List ℝ).map (· - sr [35, 46, 39, 43, 33, 44]) = [-5, 6, -1, 3, -7, 4] ∧
    ([-5, 6, -1, 3, -7, 4] : List ℝ).map (· ^ 2) = [25, 36, 1, 9, 49, 16] ∧
    (25 : ℝ) + 36 + 1 + 9 + 49 + 16 = 136 ∧ var [35, 46, 39, 43, 33, 44] = 136 / 6 ∧
    (22666 / 1000 ≤ (136 : ℝ) / 6 ∧ (136 : ℝ) / 6 < 22667 / 1000) ∧
    (47609 / 10000 ≤ √(var [35, 46, 39, 43, 33, 44]) ∧ √(var [35, 46, 39, 43, 33, 44]) < 47610 / 10000) ∧
    |√(var [35, 46, 39, 43, 33, 44]) - 476 / 100| < 5 / 1000 := by
  have hv : var [35, 46, 39, 43, 33, 44] = 136 / 6 := by norm_num [var, sr]
  obtain ⟨-, -, l, u⟩ := meje
  rw [hv]
  refine ⟨by norm_num [sr], by norm_num, by norm_num, rfl, by norm_num, ⟨l.le, u⟩, ?_⟩
  exact koren_pribl (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Naloga 2 d): s podatkom 54 je vsota 240 + 54 = 294, x̄ = 294/7 = 42, urejeni podatki 37, 38, 40, 40, 41, 44, 54, M
(četrti) = 40.
trditev: MAT-SS-1/obdelava-podatkov#naloga2-d
besedilo: »d) Nova vsota je $240 + 54 = 294$, zato je $\bar{x} = \dfrac{294}{7} = 42\,\text{km/h}$. Urejeni podatki so $37, 38, 40, 40, 41, 44, 54$, mediana je četrti podatek, $M = 40\,\text{km/h}$.« -/
theorem naloga2_d : ([38, 41, 40, 44, 37, 40, 54] : List ℝ).sum = 240 + 54 ∧ (240 : ℝ) + 54 = 294 ∧
    sr [38, 41, 40, 44, 37, 40, 54] = 294 / 7 ∧ (294 : ℝ) / 7 = 42 ∧
    uredi [38, 41, 40, 44, 37, 40, 54] = [37, 38, 40, 40, 41, 44, 54] ∧
    ([37, 38, 40, 40, 41, 44, 54] : List ℝ)[3] = 40 ∧ mediana [38, 41, 40, 44, 37, 40, 54] = 40 := by
  have h : uredi [38, 41, 40, 44, 37, 40, 54] = [37, 38, 40, 40, 41, 44, 54] :=
    by
    simpa using uredi_nat [38, 41, 40, 44, 37, 40, 54] [37, 38, 40, 40, 41, 44, 54] (by decide) (by decide)
  refine ⟨by norm_num, by norm_num, by norm_num [sr], by norm_num, h, rfl, by rw [mediana, h]; norm_num [med]⟩

/-- Naloga 2 in `RACUN`: obe vsoti 240, x̄ = 40; mediani (40 + 40)/2 = 40 in (39 + 43)/2 = 41; vsoti kvadratov
odklonov 30 in 136; σ² = 5 in 136/6 ≈ 22,67; σ = √5 ≈ 2,24 in √(136/6) ≈ 4,76 (2,24 < 4,76/2, prva postaja bolj
enakomerna); z n − 1: √(30/5) ≈ 2,45, √(136/5) ≈ 5,22; d) (240 + 54)/7 = 42, M = 40.
trditev: MAT-SS-1/obdelava-podatkov#naloga2
besedilo: »Odgovor: na obeh postajah je $\bar{x} = 40\,\text{km/h}$, mediani sta $40\,\text{km/h}$ in $41\,\text{km/h}$; standardna odklona sta približno $2{,}24\,\text{km/h}$ in $4{,}76\,\text{km/h}$, zato je bil veter bolj enakomeren na prvi postaji; po sedmi meritvi je na prvi postaji $\bar{x} = 42\,\text{km/h}$ in $M = 40\,\text{km/h}$.« -/
theorem naloga2 :
    ([38, 41, 40, 44, 37, 40] : List ℝ).sum = 240 ∧ sr [38, 41, 40, 44, 37, 40] = 40 ∧
    ([35, 46, 39, 43, 33, 44] : List ℝ).sum = 240 ∧ sr [35, 46, 39, 43, 33, 44] = 40 ∧
    (([38, 41, 40, 44, 37, 40] : List ℕ).Perm [37, 38, 40, 40, 41, 44] ∧
      ([37, 38, 40, 40, 41, 44] : List ℕ).Pairwise (· ≤ ·)) ∧ med [37, 38, 40, 40, 41, 44] = (40 + 40) / 2 ∧
    (([35, 46, 39, 43, 33, 44] : List ℕ).Perm [33, 35, 39, 43, 44, 46] ∧
      ([33, 35, 39, 43, 44, 46] : List ℕ).Pairwise (· ≤ ·)) ∧ med [33, 35, 39, 43, 44, 46] = (39 + 43) / 2 ∧
    ((39 : ℝ) + 43) / 2 = 41 ∧
    ([38, 41, 40, 44, 37, 40] : List ℝ).map (· - 40) = [-2, 1, 0, 4, -3, 0] ∧
    (-2 : ℝ) ^ 2 + 1 ^ 2 + 0 ^ 2 + 4 ^ 2 + (-3) ^ 2 + 0 ^ 2 = 30 ∧
    ([35, 46, 39, 43, 33, 44] : List ℝ).map (· - 40) = [-5, 6, -1, 3, -7, 4] ∧
    (-5 : ℝ) ^ 2 + 6 ^ 2 + (-1) ^ 2 + 3 ^ 2 + (-7) ^ 2 + 4 ^ 2 = 136 ∧
    var [38, 41, 40, 44, 37, 40] = 5 ∧ var [35, 46, 39, 43, 33, 44] = 136 / 6 ∧
    |(136 / 6 : ℝ) - 2267 / 100| < 5 / 1000 ∧ |√(5 : ℝ) - 224 / 100| < 5 / 1000 ∧
    |√(136 / 6 : ℝ) - 476 / 100| < 5 / 1000 ∧ √(5 : ℝ) < √(136 / 6) / 2 ∧
    varVz [38, 41, 40, 44, 37, 40] = 30 / 5 ∧ varVz [35, 46, 39, 43, 33, 44] = 136 / 5 ∧
    |√(30 / 5 : ℝ) - 245 / 100| < 5 / 1000 ∧ |√(136 / 5 : ℝ) - 522 / 100| < 5 / 1000 ∧
    sr [38, 41, 40, 44, 37, 40, 54] = 42 ∧ ((240 : ℝ) + 54) / 7 = 42 ∧
    (([38, 41, 40, 44, 37, 40, 54] : List ℕ).Perm [37, 38, 40, 40, 41, 44, 54] ∧
      ([37, 38, 40, 40, 41, 44, 54] : List ℕ).Pairwise (· ≤ ·)) ∧ med [37, 38, 40, 40, 41, 44, 54] = 40 := by
  obtain ⟨l5, u5, l1, u1⟩ := meje
  have l6 : (2449 / 1000 : ℝ) < √(30 / 5) := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have u6 : √(30 / 5 : ℝ) < 2450 / 1000 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  have l7 : (5215 / 1000 : ℝ) < √(136 / 5) := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have u7 : √(136 / 5 : ℝ) < 5216 / 1000 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  refine ⟨by norm_num, by norm_num [sr], by norm_num, by norm_num [sr], by decide, by norm_num [med], by decide,
    by norm_num [med], by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num [var, sr],
    by norm_num [var, sr], ?_, ?_, ?_, by linarith, by norm_num [varVz, sr], by norm_num [varVz, sr], ?_, ?_,
    by norm_num [sr], by norm_num, by decide, by norm_num [med]⟩
  all_goals rw [abs_lt]; constructor
  all_goals linarith

/-- Ustno vprašanje 3: pri 1, 2, 3, 4, 100 je mediana 3, aritmetična sredina 110/5 = 22.
trditev: MAT-SS-1/obdelava-podatkov#ustno3
besedilo: »Pri podatkih $1, 2, 3, 4, 100$ je mediana $3$, aritmetična sredina pa $22$.« -/
theorem ustno3 : med [1, 2, 3, 4, 100] = 3 ∧ sr [1, 2, 3, 4, 100] = 22 := by
  refine ⟨by norm_num [med], by norm_num [sr]⟩

/-! ## Drugače -/

/-- Iz vsakdanjega življenja: strelca imata povprečje 50; σ₁ = √(8/5) ≈ 1,3, σ₂ = √200 ≈ 14,1; plače: povprečje
(9·1000 + 11000)/10 = 2000, mediana 1000 (tudi kviz 2).
trditev: MAT-SS-1/obdelava-podatkov#vsakdan
besedilo: »prvi strelec ima $\sigma \approx 1{,}3$ točke, drugi pa $\sigma \approx 14{,}1$ točke« -/
theorem vsakdan : sr [48, 50, 50, 50, 52] = 50 ∧ sr [30, 40, 50, 60, 70] = 50 ∧ var [48, 50, 50, 50, 52] = 8 / 5 ∧
    var [30, 40, 50, 60, 70] = 200 ∧ |√(8 / 5 : ℝ) - 13 / 10| < 5 / 100 ∧ |√(200 : ℝ) - 141 / 10| < 5 / 100 ∧
    sr [1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 11000] = 2000 ∧
    med [1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 1000, 11000] = 1000 := by
  have l1 : (125 / 100 : ℝ) < √(8 / 5) := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have u1 : √(8 / 5 : ℝ) < 135 / 100 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  have l2 : (1410 / 100 : ℝ) < √200 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have u2 : √(200 : ℝ) < 1415 / 100 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  refine ⟨by norm_num [sr], by norm_num [sr], by norm_num [var, sr], by norm_num [var, sr], ?_, ?_, by norm_num [sr],
    by norm_num [med]⟩ <;> rw [abs_lt] <;> constructor <;> linarith

/-- Korak za korakom, 1: sredina podatkov 3, 5, 6, 8, 8 je 30/5 = 6.
trditev: MAT-SS-1/obdelava-podatkov#korak-sredina
besedilo: »Aritmetična sredina: $\bar{x} = \dfrac{3 + 5 + 6 + 8 + 8}{5} = \dfrac{30}{5} = 6$.« -/
theorem korak_sredina : sr [3, 5, 6, 8, 8] = (3 + 5 + 6 + 8 + 8) / 5 ∧ ((3 : ℝ) + 5 + 6 + 8 + 8) / 5 = 30 / 5 ∧
    (30 : ℝ) / 5 = 6 := by
  refine ⟨by norm_num [sr], by norm_num, by norm_num⟩

/-- Korak za korakom, 3: odkloni podatkov od sredine so −3, −1, 0, 2, 2 z vsoto 0, vsota njihovih kvadratov je 18.
trditev: MAT-SS-1/obdelava-podatkov#korak-odkloni
besedilo: »Preveri: vsota odklonov je $-3 - 1 + 0 + 2 + 2 = 0$, kot mora biti. Vsota kvadratov je $18$.« -/
theorem korak_odkloni : ([3, 5, 6, 8, 8] : List ℝ).map (· - sr [3, 5, 6, 8, 8]) = [-3, -1, 0, 2, 2] ∧
    (-3 : ℝ) - 1 + 0 + 2 + 2 = 0 ∧ (([3, 5, 6, 8, 8] : List ℝ).map fun x => (x - sr [3, 5, 6, 8, 8]) ^ 2).sum = 18 := by
  refine ⟨by norm_num [sr], by norm_num, by norm_num [sr]⟩

/-- Korak za korakom, 4: varianca je 18/5 = 3,6.
trditev: MAT-SS-1/obdelava-podatkov#korak-varianca
besedilo: »Varianca: $\sigma^2 = \dfrac{18}{5} = 3{,}6$.« -/
theorem korak_varianca : var [3, 5, 6, 8, 8] = 18 / 5 ∧ (18 : ℝ) / 5 = 36 / 10 := by
  refine ⟨by norm_num [var, sr], by norm_num⟩

/-- Korak za korakom: 3, 5, 6, 8, 8: x̄ = 30/5 = 6; odkloni −3, −1, 0, 2, 2 z vsoto 0; kvadrati 9, 1, 0, 4, 4 z vsoto
18; σ² = 18/5 = 3,6; σ = √3,6 ≈ 1,90.
trditev: MAT-SS-1/obdelava-podatkov#korak-za-korakom
besedilo: »Standardni odklon: $\sigma = \sqrt{3{,}6} \approx 1{,}90$.« -/
theorem korak_za_korakom : ([3, 5, 6, 8, 8] : List ℝ).sum = 30 ∧ sr [3, 5, 6, 8, 8] = 6 ∧
    ([3, 5, 6, 8, 8] : List ℝ).map (· - 6) = [-3, -1, 0, 2, 2] ∧ ([-3, -1, 0, 2, 2] : List ℝ).sum = 0 ∧
    ([-3, -1, 0, 2, 2] : List ℝ).map (· ^ 2) = [9, 1, 0, 4, 4] ∧ ([9, 1, 0, 4, 4] : List ℝ).sum = 18 ∧
    var [3, 5, 6, 8, 8] = 36 / 10 ∧ |√(36 / 10 : ℝ) - 190 / 100| < 5 / 1000 := by
  have l : (1897 / 1000 : ℝ) < √(36 / 10) := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have u : √(36 / 10 : ℝ) < 1898 / 1000 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  refine ⟨by norm_num, by norm_num [sr], by norm_num, by norm_num, by norm_num, by norm_num, by norm_num [var, sr], ?_⟩
  rw [abs_lt]; constructor <;> linarith

/-- Bolj natančno (preizkus): 2, 4, 4, 4, 5, 5, 7, 9: x̄ = 5, povprečje kvadratov 232/8 = 29, σ² = 29 − 25 = 4, σ = 2.
trditev: MAT-SS-1/obdelava-podatkov#bolj-natancno
besedilo: »povprečje kvadratov $\dfrac{232}{8} = 29$, zato je $\sigma^2 = 29 - 25 = 4$ in $\sigma = 2$« -/
theorem bolj_natancno : sr [2, 4, 4, 4, 5, 5, 7, 9] = 5 ∧ ([2, 4, 4, 4, 5, 5, 7, 9] : List ℝ).map (· ^ 2) =
    [4, 16, 16, 16, 25, 25, 49, 81] ∧ ([4, 16, 16, 16, 25, 25, 49, 81] : List ℝ).sum = 232 ∧ (232 : ℝ) / 8 = 29 ∧
    var [2, 4, 4, 4, 5, 5, 7, 9] = 29 - 25 ∧ √(var [2, 4, 4, 4, 5, 5, 7, 9]) = 2 := by
  have hv : var [2, 4, 4, 4, 5, 5, 7, 9] = 4 := by norm_num [var, sr]
  refine ⟨by norm_num [sr], by norm_num, by norm_num, by norm_num, by rw [hv]; norm_num, ?_⟩
  rw [hv, show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-! ## Preveri se -/

/-- Preveri se 1: kot Lune je 0,15·360° = 54° (ne 15°).
trditev: MAT-SS-1/obdelava-podatkov#kviz1
besedilo: »Središčni kot je $0{,}15 \cdot 360^\circ = 54^\circ$.« -/
theorem kviz1 : (15 / 100 : ℝ) * 360 = 54 ∧ (15 / 100 : ℝ) * 360 ≠ 15 := by norm_num

/-- Preveri se 3 in `RACUN`: ISS 5,8; 6,0; 6,1; 5,9; 6,2: x̄ = 6, σ² = 0,1/5 = 0,02, σ = √0,02 ≈ 0,14 (z n − 1:
√(0,1/4) ≈ 0,16; brez korena 0,02).
trditev: MAT-SS-1/obdelava-podatkov#kviz3
besedilo: »Natančno: $\sigma^2 = \dfrac{0{,}1}{5} = 0{,}02$ in $\sigma \approx 0{,}14\,\text{min}$.« -/
theorem kviz3 : sr [58 / 10, 6, 61 / 10, 59 / 10, 62 / 10] = 6 ∧ var [58 / 10, 6, 61 / 10, 59 / 10, 62 / 10] = 2 / 100 ∧
    ((-2 / 10 : ℝ) ^ 2 + 0 ^ 2 + (1 / 10) ^ 2 + (-1 / 10) ^ 2 + (2 / 10) ^ 2) = 1 / 10 ∧
    |√(2 / 100 : ℝ) - 14 / 100| < 5 / 1000 ∧ |√((1 / 10) / 4 : ℝ) - 16 / 100| < 5 / 1000 := by
  have l : (141 / 1000 : ℝ) < √(2 / 100) := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have u : √(2 / 100 : ℝ) < 142 / 1000 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  have l' : (158 / 1000 : ℝ) < √((1 / 10) / 4) := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have u' : √((1 / 10) / 4 : ℝ) < 159 / 1000 := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  refine ⟨by norm_num [sr], by norm_num [var, sr], by norm_num, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith

/-- Preveri se 3, napačna pot: z n − 1 = 4 dobimo √(0,1/4) ≈ 0,16, z n = 5 pa √(0,1/5) ≈ 0,14; 0,16 zato ni pravi
standardni odklon.
trditev: MAT-SS-1/obdelava-podatkov#kviz3-vzorcni
besedilo: »Delil si z $n - 1 = 4$ (tipka $s_x$). Na maturi deliš z $n = 5$ (tipka $\sigma_x$).« -/
theorem kviz3_vzorcni : varVz [58 / 10, 6, 61 / 10, 59 / 10, 62 / 10] = (1 / 10) / 4 ∧
    |√(varVz [58 / 10, 6, 61 / 10, 59 / 10, 62 / 10]) - 16 / 100| < 5 / 1000 ∧
    var [58 / 10, 6, 61 / 10, 59 / 10, 62 / 10] = (1 / 10) / 5 ∧
    |√(var [58 / 10, 6, 61 / 10, 59 / 10, 62 / 10]) - 14 / 100| < 5 / 1000 ∧
    √(var [58 / 10, 6, 61 / 10, 59 / 10, 62 / 10]) < 15 / 100 := by
  have h1 : varVz [58 / 10, 6, 61 / 10, 59 / 10, 62 / 10] = (1 / 10) / 4 := by norm_num [varVz, sr]
  have h2 : var [58 / 10, 6, 61 / 10, 59 / 10, 62 / 10] = (1 / 10) / 5 := by norm_num [var, sr]
  rw [h1, h2]
  refine ⟨rfl, koren_pribl (by norm_num) (by norm_num) (by norm_num) (by norm_num), rfl,
    koren_pribl (by norm_num) (by norm_num) (by norm_num) (by norm_num), ?_⟩
  rw [Real.sqrt_lt' (by norm_num)]; norm_num

/-- Preveri se 4 in `RACUN`: urejeni 3, 5, 6, 8, 9, 11, 15, M = 8; x̄ = 57/7 ≈ 8,14; (3 + 15)/2 = 9.
trditev: MAT-SS-1/obdelava-podatkov#kviz4
besedilo: »Urejeni podatki: $3, 5, 6, 8, 9, 11, 15$. Pri $n = 7$ je mediana četrti podatek, $M = 8\,\text{min}$.« -/
theorem kviz4 : (([8, 3, 11, 5, 15, 6, 9] : List ℕ).Perm [3, 5, 6, 8, 9, 11, 15] ∧
      ([3, 5, 6, 8, 9, 11, 15] : List ℕ).Pairwise (· ≤ ·)) ∧ med [3, 5, 6, 8, 9, 11, 15] = 8 ∧
    |sr [8, 3, 11, 5, 15, 6, 9] - 814 / 100| < 5 / 1000 ∧ ((3 : ℝ) + 15) / 2 = 9 := by
  refine ⟨by decide, by norm_num [med], ?_, by norm_num⟩
  rw [abs_lt]; norm_num [sr]

/-- Preveri se 5: prištevanje 5 točk poveča sredino za 5, standardni odklon ostane enak (`linearna` z a = 1).
trditev: MAT-SS-1/obdelava-podatkov#kviz5
besedilo: »Vsi podatki in sredina se premaknejo za $5$, odkloni $x_i - \bar{x}$ ostanejo enaki, zato se $\sigma$ ne spremeni.« -/
theorem kviz5 {n : ℕ} (hn : n ≠ 0) (x : Fin n → ℝ) :
    M (fun i => 1 * x i + 5) = M x + 5 ∧ √(Var (fun i => 1 * x i + 5)) = √(Var x) := by
  obtain ⟨h1, -, h3⟩ := linearna hn x 1 5
  exact ⟨by rw [h1]; ring, by rw [h3]; simp⟩

example := kviz5 (n := 5) (by norm_num) (![20, 22, 19, 21, 18])

end Evklid.Lekcije.MAT_SS_1.ObdelavaPodatkov
