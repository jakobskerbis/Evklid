/-
vir: content/lessons/KEM-SS-1/mnozina-snovi.md
sha256: 025a9f18e9cb03be7fff39ef51985552c92418bac596ee2b8ffbd9c8b7feaee4
Model: količine so realna števila v enotah lekcije (n v mol, m v g, M v g/mol, N kot število delcev); enote so izpuščene, le
dimenzijski preizkus je dokazan za poljubni enoti kot elementa komutativne grupe. `NA` = 6,022 · 10²³. Formula snovi je seznam parov
(indeks, element), `Mr` je vsota indeks · A_r z zaokroženimi A_r iz lekcije, `atomi` je seznam vseh atomov v enem delcu. Masa atoma
je A_r · u, kjer je u ena dvanajstina mase atoma ¹²C; predpostavka N_A · u = 1 (g) je izbira mola, ki jo opiše »Bolj natančno«.
Ni v Leanu: definiciji množine in mola ter vrednost Avogadrove konstante (merjena oziroma dogovorjena); od kod so vrednosti A_r;
simulacija (dokazan je le račun 36/18,02); slika z vrečkami, ducat in riž kot prispodobi; besedila nalog; dogovor, ob kateri količini
pišemo enoto (dokazano je, da razmerje mas ni odvisno od enote mase); natančna vrednost N_A iz leta 2019.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.KEM_SS_1.MnozinaSnovi

/-- Elementi iz lekcije. -/
inductive El | H | C | O | S | Fe
  deriving DecidableEq

/-- Zaokrožene relativne atomske mase iz lekcije. -/
noncomputable def Ar : El → ℝ
  | .H => 1
  | .C => 12
  | .O => 16
  | .S => 32
  | .Fe => 56

/-- Formula: seznam parov (indeks, element). -/
abbrev Formula := List (ℕ × El)

/-- Vsi atomi v enem delcu snovi. -/
def atomi (f : Formula) : List El := f.flatMap fun p => List.replicate p.1 p.2

/-- Relativna molekulska masa: vsota indeks · A_r. -/
noncomputable def Mr (f : Formula) : ℝ := (f.map fun p => (p.1 : ℝ) * Ar p.2).sum

/-- Voda H₂O. -/
def voda : Formula := [(2, .H), (1, .O)]
/-- Ogljikov dioksid CO₂. -/
def co2 : Formula := [(1, .C), (2, .O)]
/-- Glukoza C₆H₁₂O₆. -/
def glukoza : Formula := [(6, .C), (12, .H), (6, .O)]
/-- Žveplova kislina H₂SO₄. -/
def zveplova : Formula := [(2, .H), (1, .S), (4, .O)]

/-- Avogadrova konstanta (v 1/mol), kot v lekciji. -/
noncomputable def NA : ℝ := 6.022 * 10 ^ 23

/-- Avogadrova konstanta je pozitivna.
pomozno -/
theorem NA_poz : 0 < NA := by norm_num [NA]

/-- Vsota po vseh posameznih atomih je vsota indeks · vrednost.
pomozno -/
theorem vsota_atomov (g : El → ℝ) (f : Formula) :
    ((atomi f).map g).sum = (f.map fun p => (p.1 : ℝ) * g p.2).sum := by
  induction f with
  | nil => simp [atomi]
  | cons a f ih =>
    simp only [atomi, List.flatMap_cons, List.map_append, List.sum_append, List.map_replicate, List.sum_replicate,
      nsmul_eq_mul, List.map_cons, List.sum_cons] at ih ⊢
    rw [ih]

/-- Masa delca z atomi mase A_r · u je M_r · u.
pomozno -/
theorem masa_delca (u : ℝ) (f : Formula) : ((atomi f).map fun e => Ar e * u).sum = Mr f * u := by
  rw [vsota_atomov, Mr]
  induction f with
  | nil => simp
  | cons a f ih =>
    simp only [List.map_cons, List.sum_cons] at ih ⊢
    rw [ih]
    ring

/-! ## Razlaga: delci in množina -/

/-- Razlaga 4: N = n·N_A natanko tedaj, ko je n = N/N_A.
trditev: KEM-SS-1/mnozina-snovi#delci-mnozina
besedilo: »$$N = n \cdot N_A \qquad\Longleftrightarrow\qquad n = \frac{N}{N_A}$$« -/
theorem delci_mnozina (N n : ℝ) : N = n * NA ↔ n = N / NA := by
  rw [eq_div_iff NA_poz.ne', eq_comm]

/-- Razlaga 4: 3 mol katere koli snovi ima enako število delcev, 3·N_A, ne glede na maso delca (μ₁, μ₂).
trditev: KEM-SS-1/mnozina-snovi#enako-stevilo
besedilo: »Nikjer, število molekul je enako: $N = 3\,\mathrm{mol} \cdot N_A$. Množina snovi šteje delce, ne glede na to, kako veliki ali težki so.« -/
theorem enako_stevilo (N₁ N₂ m₁ m₂ μ₁ μ₂ : ℝ) (h₁ : 3 = N₁ / NA) (h₂ : 3 = N₂ / NA) (_ : m₁ = N₁ * μ₁)
    (_ : m₂ = N₂ * μ₂) : N₁ = N₂ ∧ N₁ = 3 * NA :=
  ⟨by rw [(delci_mnozina N₁ 3).2 h₁, (delci_mnozina N₂ 3).2 h₂], (delci_mnozina N₁ 3).2 h₁⟩

example := enako_stevilo (3 * NA) (3 * NA) (3 * NA * 2) (3 * NA * 5) 2 5 (by rw [mul_div_cancel_right₀ _ NA_poz.ne'])
  (by rw [mul_div_cancel_right₀ _ NA_poz.ne']) rfl rfl

/-- Razlaga 5: masa enega mola (N_A delcev z maso μ) je količnik mase in množine vsakega nepraznega vzorca z N delci.
trditev: KEM-SS-1/mnozina-snovi#molska-masa
besedilo: »$$M = \frac{m}{n}« -/
theorem molska_masa (N m n μ : ℝ) (hN : 0 < N) (hm : m = N * μ) (hn : n = N / NA) : NA * μ = m / n := by
  have := NA_poz
  subst hm hn
  field_simp

example := molska_masa (2 * NA) (2 * NA * 3) 2 3 (by have := NA_poz; positivity) rfl
  (by rw [mul_div_cancel_right₀ _ NA_poz.ne'])

/-! ## Razlaga: relativna molekulska in molska masa -/

/-- Razlaga 5: M_r je vsota A_r vseh atomov (atom za atomom); za vodo 2·1 + 16 = 18.
trditev: KEM-SS-1/mnozina-snovi#relativna-masa
besedilo: »Je vsota $A_r$ vseh atomov v formuli, na primer $M_r(\mathrm{H_2O}) = 2 \cdot 1 + 16 = 18$« -/
theorem relativna_masa : (∀ f : Formula, Mr f = ((atomi f).map Ar).sum) ∧ atomi voda = [.H, .H, .O] ∧
    Mr voda = 2 * 1 + 16 ∧ Mr voda = 18 := by
  refine ⟨fun f => (vsota_atomov Ar f).symm, rfl, ?_, ?_⟩ <;> norm_num [Mr, voda, Ar]

/-- Razlaga 5: razmerje mas ostane enako, če obe masi izrazimo v drugi enoti (faktor c ≠ 0), zato nima enote; masa mola vode
(N_A molekul, N_A·u = 1 g) pa je 18 g.
trditev: KEM-SS-1/mnozina-snovi#brez-enote
besedilo: »$A_r$ in $M_r$ sta razmerji mas, zato **nimata enote**. Molska masa $M$ je masa enega mola in ima enoto $\mathrm{g/mol}$: $M(\mathrm{H_2O}) = 18\,\mathrm{g/mol}$.« -/
theorem brez_enote (u : ℝ) (hu : NA * u = 1) :
    (∀ f : Formula, ∀ c : ℝ, c ≠ 0 → c * ((atomi f).map fun e => Ar e * u).sum / (c * u) = Mr f) ∧
      NA * ((atomi voda).map fun e => Ar e * u).sum = 18 := by
  have hu0 : u ≠ 0 := by
    rintro rfl
    norm_num at hu
  constructor
  · intro f c hc
    rw [masa_delca]
    field_simp
  · rw [masa_delca, mul_left_comm, hu, relativna_masa.2.2.2, mul_one]

example := brez_enote (1 / NA) (mul_one_div_cancel NA_poz.ne')

/-- Razlaga 5: ena molekula vode ima maso 18 u, en mol, torej 6,022·10²³ molekul, pa 18 g.
trditev: KEM-SS-1/mnozina-snovi#molekula-in-mol
besedilo: »$M_r = 18$ opisuje eno molekulo vode, $M = 18\,\mathrm{g/mol}$ pa en mol, torej $6{,}022 \cdot 10^{23}$ molekul.« -/
theorem molekula_in_mol (u : ℝ) (hu : NA * u = 1) :
    ((atomi voda).map fun e => Ar e * u).sum = 18 * u ∧
      6.022 * 10 ^ 23 * ((atomi voda).map fun e => Ar e * u).sum = 18 := by
  have h := masa_delca u voda
  rw [relativna_masa.2.2.2] at h
  refine ⟨h, ?_⟩
  rw [h]
  change NA * (18 * u) = 18
  linear_combination 18 * hu

example := molekula_in_mol (1 / NA) (mul_one_div_cancel NA_poz.ne')

/-- Razlaga 6: masa mola spojine (N_A delcev) je vsota mas molov vseh njenih atomov, za poljubne mase atomov μ.
trditev: KEM-SS-1/mnozina-snovi#vsota-molskih
besedilo: »Seštejemo molske mase vseh atomov v formulski enoti« -/
theorem vsota_molskih (f : Formula) (μ : El → ℝ) :
    NA * ((atomi f).map μ).sum = ((atomi f).map fun e => NA * μ e).sum := by
  rw [List.sum_map_mul_left]

/-- Razlaga 6: molska masa vode.
trditev: KEM-SS-1/mnozina-snovi#molska-voda
besedilo: »$$M(\mathrm{H_2O}) = 2 \cdot 1 + 16 = 18\,\mathrm{g/mol}$$« -/
theorem molska_voda (u : ℝ) (hu : NA * u = 1) :
    NA * ((atomi voda).map fun e => Ar e * u).sum = 2 * 1 + 16 ∧ (2 : ℝ) * 1 + 16 = 18 := by
  rw [(brez_enote u hu).2]
  norm_num

example := molska_voda (1 / NA) (mul_one_div_cancel NA_poz.ne')

/-- Razlaga 7: M = m/n je (pri n, M > 0) enakovredno n = m/M in enakovredno m = n·M.
trditev: KEM-SS-1/mnozina-snovi#masa-mnozina
besedilo: »$$n = \frac{m}{M} \qquad m = n \cdot M$$« -/
theorem masa_mnozina (m n M : ℝ) (hn : 0 < n) (hM : 0 < M) : (M = m / n ↔ n = m / M) ∧ (M = m / n ↔ m = n * M) := by
  constructor
  · rw [eq_div_iff hn.ne', eq_div_iff hM.ne', mul_comm]
  · rw [eq_div_iff hn.ne', mul_comm, eq_comm]

example := masa_mnozina 36 2 18 (by norm_num) (by norm_num)

/-- Razlaga 7: 10 g H₂ (M = 2) je 5 mol, 10 g O₂ (M = 32) le 0,3125 ≈ 0,31 mol; splošno ima pri isti masi snov z manjšo molsko
maso več delcev.
trditev: KEM-SS-1/mnozina-snovi#vodik-kisik
besedilo: »V vodiku. Vodika je $\dfrac{10}{2} = 5\,\mathrm{mol}$, kisika le $\dfrac{10}{32} \approx 0{,}31\,\mathrm{mol}$. Molekule vodika so lažje, zato jih je v isti masi več. Enaka masa ne pomeni enakega števila delcev.« -/
theorem vodik_kisik : (10 : ℝ) / 2 = 5 ∧ |(10 : ℝ) / 32 - 0.31| < 0.005 ∧ (10 : ℝ) / 32 * NA < 10 / 2 * NA ∧
    ∀ m M₁ M₂ : ℝ, 0 < m → 0 < M₁ → M₁ < M₂ → m / M₂ * NA < m / M₁ * NA := by
  have h : ∀ m M₁ M₂ : ℝ, 0 < m → 0 < M₁ → M₁ < M₂ → m / M₂ * NA < m / M₁ * NA := fun m M₁ M₂ hm h1 h2 =>
    mul_lt_mul_of_pos_right (div_lt_div_of_pos_left hm h1 h2) NA_poz
  exact ⟨by norm_num, by rw [abs_lt]; norm_num, h 10 2 32 (by norm_num) (by norm_num) (by norm_num), h⟩

example := vodik_kisik.2.2.2 10 2 32 (by norm_num) (by norm_num) (by norm_num)

/-! ## Primera 1 in 2 -/

/-- Primer 1, formula: M(H₂O) = 2·A_r(H) + A_r(O) in n = m/M je edina množina z maso m.
trditev: KEM-SS-1/mnozina-snovi#formula-voda
besedilo: »$M(\mathrm{H_2O}) = 2 \cdot A_r(\mathrm{H}) + A_r(\mathrm{O})$ v $\mathrm{g/mol}$, nato $n = \dfrac{m}{M}$« -/
theorem formula_voda (m n : ℝ) : Mr voda = 2 * Ar .H + Ar .O ∧ (m = n * Mr voda ↔ n = m / (2 * Ar .H + Ar .O)) := by
  have e : Mr voda = 2 * Ar .H + Ar .O := by norm_num [Mr, voda]
  refine ⟨e, ?_⟩
  have : 2 * Ar .H + Ar .O ≠ 0 := by norm_num [Ar]
  rw [e, eq_div_iff this, eq_comm]

/-- Primer 1, 1. korak: M(H₂O) = 2·1 + 16 = 18.
trditev: KEM-SS-1/mnozina-snovi#voda-18
besedilo: »$M(\mathrm{H_2O}) = 2 \cdot 1 + 16 = 18\,\mathrm{g/mol}$.« -/
theorem voda_18 : Mr voda = 2 * 1 + 16 ∧ Mr voda = 18 := relativna_masa.2.2

/-- Primer 1, 2. korak: iz m = n·M z M > 0 sledi n = m/M in obratno.
trditev: KEM-SS-1/mnozina-snovi#mnozina-iz-mase
besedilo: »Iščemo množino, zato uporabimo $n = \dfrac{m}{M}$.« -/
theorem mnozina_iz_mase (m n M : ℝ) (hM : 0 < M) : m = n * M ↔ n = m / M := by
  rw [eq_div_iff hM.ne', eq_comm]

example := mnozina_iz_mase 36 2 18 (by norm_num)

/-- Primer 1, 3. korak: 36 g vode je natanko 36/18 = 2 mol.
trditev: KEM-SS-1/mnozina-snovi#voda-2-mol
besedilo: »Vstavimo: $n = \dfrac{36\,\mathrm{g}}{18\,\mathrm{g/mol}} = 2\,\mathrm{mol}$.« -/
theorem voda_2_mol (n : ℝ) : 36 = n * Mr voda ↔ n = 36 / 18 ∧ n = 2 := by
  rw [voda_18.2]
  constructor
  · intro h
    constructor <;> linarith
  · rintro ⟨-, rfl⟩
    norm_num

/-- Primer 1: z M = 18,02 je 36 g vode približno 1,998 mol.
trditev: KEM-SS-1/mnozina-snovi#voda-simulacija
besedilo: »Dobiš približno $1{,}998\,\mathrm{mol}$, ker simulacija računa z $M = 18{,}02\,\mathrm{g/mol}$.« -/
theorem voda_simulacija (n : ℝ) (h : 36 = n * 18.02) : |n - 1.998| < 0.0005 := by
  have : n = 36 / 18.02 := (mnozina_iz_mase 36 n 18.02 (by norm_num)).1 h
  rw [this, abs_lt]
  norm_num

example := voda_simulacija (36 / 18.02) (by norm_num)

/-- Primer 2, formula: M(CO₂) = A_r(C) + 2·A_r(O); masa n molov je m = n·M (iz n = m/M).
trditev: KEM-SS-1/mnozina-snovi#formula-co2
besedilo: »$M(\mathrm{CO_2}) = A_r(\mathrm{C}) + 2 \cdot A_r(\mathrm{O})$ v $\mathrm{g/mol}$, nato $m = n \cdot M$« -/
theorem formula_co2 (m n : ℝ) : Mr co2 = Ar .C + 2 * Ar .O ∧ (n = m / Mr co2 ↔ m = n * (Ar .C + 2 * Ar .O)) := by
  have e : Mr co2 = Ar .C + 2 * Ar .O := by norm_num [Mr, co2]
  refine ⟨e, ?_⟩
  have : 0 < Ar .C + 2 * Ar .O := by norm_num [Ar]
  rw [e, mnozina_iz_mase m n _ this]

/-- Primer 2, 1. korak: v CO₂ sta dva atoma kisika, M = 12 + 2·16 = 44.
trditev: KEM-SS-1/mnozina-snovi#co2-44
besedilo: »Molska masa: $M(\mathrm{CO_2}) = 12 + 2 \cdot 16 = 44\,\mathrm{g/mol}$. Pri kisiku množimo z 2, ker sta v formuli dva atoma.« -/
theorem co2_44 : (atomi co2).count .O = 2 ∧ Mr co2 = 12 + 2 * 16 ∧ Mr co2 = 44 := by
  refine ⟨by decide, ?_, ?_⟩ <;> norm_num [Mr, co2, Ar]

/-- Primer 2, 2. korak: iz n = m/M z M > 0 sledi m = n·M in obratno.
trditev: KEM-SS-1/mnozina-snovi#masa-iz-mnozine
besedilo: »Iščemo maso, zato $m = n \cdot M$.« -/
theorem masa_iz_mnozine (m n M : ℝ) (hM : 0 < M) : n = m / M ↔ m = n * M := (mnozina_iz_mase m n M hM).symm

example := masa_iz_mnozine 22 0.5 44 (by norm_num)

/-- Primer 2, 3. korak: 0,5 mol CO₂ ima maso 0,5·44 = 22 g.
trditev: KEM-SS-1/mnozina-snovi#co2-22
besedilo: »Vstavimo: $m = 0{,}5\,\mathrm{mol} \cdot 44\,\mathrm{g/mol} = 22\,\mathrm{g}$.« -/
theorem co2_22 (m : ℝ) : 0.5 = m / Mr co2 ↔ m = 0.5 * 44 ∧ m = 22 := by
  rw [co2_44.2.2]
  constructor
  · intro h
    constructor <;> linarith
  · rintro ⟨-, rfl⟩
    norm_num

/-- Primer 2, 4. korak: pol mola tehta polovico molske mase (za vsako snov), pri CO₂ polovico od 44.
trditev: KEM-SS-1/mnozina-snovi#pol-mola
besedilo: »pol mola tehta polovico molske mase, torej polovico od $44\,\mathrm{g}$« -/
theorem pol_mola : (∀ M : ℝ, 0.5 * M = M / 2) ∧ 0.5 * Mr co2 = 44 / 2 := by
  refine ⟨fun M => by ring, ?_⟩
  rw [co2_44.2.2]
  norm_num

/-! ## Primera 3 in 4 -/

/-- Primer 3, formula: vzorec z N delci mase μ ima m = N·μ in molsko maso M = N_A·μ; potem je N = n·N_A za n = m/M.
trditev: KEM-SS-1/mnozina-snovi#formula-mnozina
besedilo: »$n = \dfrac{m}{M}$« -/
theorem formula_N (N m M n μ : ℝ) (hμ : 0 < μ) (hm : m = N * μ) (hM : M = NA * μ) (hn : N = n * NA) : n = m / M := by
  have := NA_poz
  subst hm hM hn
  field_simp

example := formula_N (2 * NA) (2 * NA * 3) (NA * 3) 2 3 (by norm_num) rfl rfl rfl

/-- Primer 3, formula: vzorec mase m = N·μ iz delcev mase μ > 0 z molsko maso M = N_A·μ in množino n = m/M ima N = n·N_A delcev.
besedilo-kratko: cela vrstica je en obrazec
trditev: KEM-SS-1/mnozina-snovi#formula-delci
besedilo: »$N = n \cdot N_A$« -/
theorem formula_delci (N m M n μ : ℝ) (hμ : 0 < μ) (hm : m = N * μ) (hM : M = NA * μ) (hn : n = m / M) : N = n * NA := by
  have := NA_poz
  subst hm hM hn
  field_simp

example := formula_delci (2 * NA) (2 * NA * 3) (NA * 3) _ 3 (by norm_num) rfl rfl rfl

/-- Primer 3, formula: v N molekulah vode je 2·N atomov vodika (prešteto po molekulah).
trditev: KEM-SS-1/mnozina-snovi#vodik-dvakrat
besedilo: »$N(\mathrm{H}) = 2 \cdot N(\mathrm{H_2O})$« -/
theorem vodik_dvakrat (N : ℕ) : ((List.replicate N (atomi voda)).flatten).count .H = 2 * N := by
  rw [List.count_flatten, List.map_replicate, List.sum_replicate, smul_eq_mul, mul_comm]
  congr 1

/-- Primer 3, 1. korak: 9 g vode (M = 18) je 9/18 = 0,5 mol.
trditev: KEM-SS-1/mnozina-snovi#primer3-mnozina
besedilo: »do števila delcev pridemo le prek množine, zato najprej $n = \dfrac{m}{M} = \dfrac{9\,\mathrm{g}}{18\,\mathrm{g/mol}} = 0{,}5\,\mathrm{mol}$.« -/
theorem primer3_mnozina (n : ℝ) : 9 = n * 18 ↔ n = 9 / 18 ∧ n = 0.5 := by
  constructor
  · intro h
    constructor <;> linarith
  · rintro ⟨-, h⟩
    linarith

/-- Primer 3, 2. korak: N = (9/18)·N_A = 3,011·10²³.
trditev: KEM-SS-1/mnozina-snovi#primer3-molekule
besedilo: »$N = n \cdot N_A = 0{,}5\,\mathrm{mol} \cdot 6{,}022 \cdot 10^{23}\,\mathrm{mol^{-1}} = 3{,}011 \cdot 10^{23}$ molekul.« -/
theorem primer3_molekule (N n : ℝ) (hn : 9 = n * 18) (hN : n = N / NA) :
    N = 0.5 * (6.022 * 10 ^ 23) ∧ N = 3.011 * 10 ^ 23 := by
  have e := (delci_mnozina N n).2 hN
  rw [((primer3_mnozina n).1 hn).2, NA] at e
  exact ⟨e, by rw [e]; norm_num⟩

example := primer3_molekule (3.011 * 10 ^ 23) 0.5 (by norm_num) (by norm_num [NA])

/-- Primer 3, 3. korak: v molekuli vode sta 2 atoma H, zato je v 3,011·10²³ molekulah 6,022·10²³ atomov vodika.
trditev: KEM-SS-1/mnozina-snovi#primer3-atomi
besedilo: »**Atomi vodika:** vsaka molekula $\mathrm{H_2O}$ vsebuje 2 atoma vodika, zato je atomov dvakrat toliko: $2 \cdot 3{,}011 \cdot 10^{23} = 6{,}022 \cdot 10^{23}$ atomov vodika.« -/
theorem primer3_atomi : (atomi voda).count .H = 2 ∧
    ((atomi voda).count .H : ℝ) * (3.011 * 10 ^ 23) = 6.022 * 10 ^ 23 := by
  have h : (atomi voda).count .H = 2 := by decide
  refine ⟨h, ?_⟩
  rw [h]
  norm_num

/-- Primer 4, formula: iz N = n·N_A in M = m/n (n > 0) sledita n = N/N_A in m = n·M.
trditev: KEM-SS-1/mnozina-snovi#formula-obratno
besedilo: »$n = \dfrac{N}{N_A}$, nato $m = n \cdot M$« -/
theorem formula_obratno (N n m M : ℝ) (hn : 0 < n) (hN : N = n * NA) (hM : M = m / n) :
    n = N / NA ∧ m = n * M ∧ m = N / NA * M := by
  have e := (delci_mnozina N n).1 hN
  have e2 : m = n * M := by rw [hM, mul_div_cancel₀ _ hn.ne']
  exact ⟨e, e2, by rw [← e]; exact e2⟩

example := formula_obratno (0.5 * NA) 0.5 28 56 (by norm_num) rfl (by norm_num)

/-- Primer 4, 2. korak: 3,011·10²³ atomov je 0,5 mol; potenca se pokrajša.
trditev: KEM-SS-1/mnozina-snovi#zelezo-mnozina
besedilo: »Množina: $n = \dfrac{3{,}011 \cdot 10^{23}}{6{,}022 \cdot 10^{23}\,\mathrm{mol^{-1}}} = 0{,}5\,\mathrm{mol}$. Potenci $10^{23}$ se pokrajšata.« -/
theorem zelezo_mnozina (n : ℝ) : (3.011 * 10 ^ 23 = n * NA ↔ n = 3.011 * 10 ^ 23 / (6.022 * 10 ^ 23)) ∧
    (3.011 * 10 ^ 23 : ℝ) / (6.022 * 10 ^ 23) = 3.011 / 6.022 ∧ (3.011 * 10 ^ 23 : ℝ) / (6.022 * 10 ^ 23) = 0.5 :=
  ⟨delci_mnozina _ n, by norm_num, by norm_num⟩

/-- Primer 4: masa vzorca s 3,011·10²³ atomi železa (M = 56) je 0,5·56 = 28 g.
trditev: KEM-SS-1/mnozina-snovi#zelezo-masa
besedilo: »$m = n \cdot M = 0{,}5\,\mathrm{mol} \cdot 56\,\mathrm{g/mol} = 28\,\mathrm{g}$. Vzorec ima maso $28\,\mathrm{g}$.« -/
theorem zelezo_masa (n m : ℝ) (hN : 3.011 * 10 ^ 23 = n * NA) (hm : n = m / Ar .Fe) : m = 0.5 * 56 ∧ m = 28 := by
  have h1 : n = 0.5 := by rw [(delci_mnozina _ n).1 hN]; exact (zelezo_mnozina n).2.2
  subst h1
  norm_num [Ar] at hm ⊢
  linarith

example := zelezo_masa 0.5 28 (by norm_num [NA]) (by norm_num [Ar])

/-! ## Pogoste napake in povzetek -/

/-- Pogosta napaka: 36 g vode ni 36 mol; 1 mol vode in 1 mol železa imata masi 18 g in 56 g, a enako delcev (N_A).
trditev: KEM-SS-1/mnozina-snovi#masa-ni-mnozina
besedilo: »$36\,\mathrm{g}$ vode ni $36\,\mathrm{mol}$ vode. Prav tako $1\,\mathrm{mol}$ vode in $1\,\mathrm{mol}$ železa nimata enake mase ($18\,\mathrm{g}$ in $56\,\mathrm{g}$), imata pa enako število delcev.« -/
theorem masa_ni_mnozina (N₁ N₂ : ℝ) (h₁ : 1 = N₁ / NA) (h₂ : 1 = N₂ / NA) :
    (36 : ℝ) / Mr voda ≠ 36 ∧ 1 * Mr voda = 18 ∧ 1 * Ar .Fe = 56 ∧ 1 * Mr voda ≠ 1 * Ar .Fe ∧ N₁ = N₂ := by
  rw [voda_18.2]
  refine ⟨by norm_num, by norm_num, by norm_num [Ar], by norm_num [Ar], ?_⟩
  rw [(delci_mnozina N₁ 1).2 h₁, (delci_mnozina N₂ 1).2 h₂]

example := masa_ni_mnozina (1 * NA) (1 * NA) (by norm_num [NA]) (by norm_num [NA])

/-- Pogosta napaka: pri CO₂ je M = 44, ne 28 (pozabljen indeks) in ne 56 (indeks za oba atoma).
trditev: KEM-SS-1/mnozina-snovi#indeksi
besedilo: »Pri $\mathrm{CO_2}$ je $M = 12 + 2 \cdot 16 = 44\,\mathrm{g/mol}$, ne $12 + 16 = 28$ (pozabljen indeks) in ne $2 \cdot (12 + 16) = 56$« -/
theorem indeksi : Mr co2 = 12 + 2 * 16 ∧ Mr co2 = 44 ∧ (12 : ℝ) + 16 = 28 ∧ Mr co2 ≠ 28 ∧
    (2 : ℝ) * (12 + 16) = 56 ∧ Mr co2 ≠ 56 := by
  rw [co2_44.2.2]
  norm_num

/-- Pogosta napaka: pravilno je n = m/M; M/m je pravilno le pri m = M in m·M le pri m = 0 ali M = 1.
trditev: KEM-SS-1/mnozina-snovi#obrnjena-formula
besedilo: »Kdor si zapomni le, da »nastopata $m$ in $M$«, izračuna $M/m$ ali $m \cdot M$. Pravilno je $n = m/M$« -/
theorem obrnjena_formula (m M : ℝ) (hm : 0 < m) (hM : 0 < M) :
    (∀ n : ℝ, m = n * M ↔ n = m / M) ∧ (M / m = m / M ↔ m = M) ∧ (m * M = m / M ↔ M = 1) := by
  refine ⟨fun n => mnozina_iz_mase m n M hM, ?_, ?_⟩
  · rw [div_eq_div_iff hm.ne' hM.ne']
    constructor
    · intro h
      nlinarith
    · rintro rfl
      rfl
  · rw [eq_div_iff hM.ne', mul_assoc]
    constructor
    · intro h
      have : M * M = 1 := by
        have h2 : m * (M * M) = m * 1 := by rw [h, mul_one]
        exact mul_left_cancel₀ hm.ne' h2
      nlinarith
    · rintro rfl
      norm_num

example := obrnjena_formula 36 18 (by norm_num) (by norm_num)

/-- Pogosta napaka: N_A molekul vode vsebuje 2 N_A atomov vodika in N_A atomov kisika (za vsako število molekul K); 1,5 mol vode ima
zato 3 mol atomov vodika, ne 1,5 mol.
trditev: KEM-SS-1/mnozina-snovi#mol-molekul
besedilo: »Napačno: »$1{,}5\,\mathrm{mol}$ vode ima $1{,}5\,\mathrm{mol}$ atomov vodika.« En mol molekul $\mathrm{H_2O}$ vsebuje $1\,\mathrm{mol}$ molekul, a $2\,\mathrm{mol}$ atomov vodika in $1\,\mathrm{mol}$ atomov kisika.« -/
theorem mol_molekul (K : ℕ) : ((List.replicate K (atomi voda)).flatten).count .H = 2 * K ∧
    ((List.replicate K (atomi voda)).flatten).count .O = 1 * K ∧ (2 : ℝ) * 1.5 = 3 ∧ (3 : ℝ) ≠ 1.5 := by
  refine ⟨vodik_dvakrat K, ?_, by norm_num, by norm_num⟩
  rw [List.count_flatten, List.map_replicate, List.sum_replicate, smul_eq_mul, mul_comm]
  congr 1

/-- Povzetek: množina je 1 mol natanko tedaj, ko je delcev 6,022·10²³.
trditev: KEM-SS-1/mnozina-snovi#en-mol
besedilo: »En mol vsebuje $N_A = 6{,}022 \cdot 10^{23}$ delcev.« -/
theorem en_mol (N n : ℝ) (h : n = N / NA) : n = 1 ↔ N = 6.022 * 10 ^ 23 := by
  rw [h, div_eq_one_iff_eq NA_poz.ne', NA]

example := en_mol NA 1 (div_self NA_poz.ne').symm

/-- Povzetek: vzorec n > 0 molov snovi s formulo f (N = n·N_A delcev, N_A·u = 1 g) ima m/n številsko enako M_r.
trditev: KEM-SS-1/mnozina-snovi#molska-je-relativna
besedilo: »Molska masa $M = m/n$ ima enoto $\mathrm{g/mol}$ in je številsko enaka relativni atomski ali molekulski masi.« -/
theorem molska_je_relativna (f : Formula) (u n m : ℝ) (hu : NA * u = 1) (hn : 0 < n)
    (hm : m = n * NA * ((atomi f).map fun e => Ar e * u).sum) : m / n = Mr f := by
  rw [hm, masa_delca, div_eq_iff hn.ne']
  linear_combination n * Mr f * hu

example := molska_je_relativna voda (1 / NA) 2 _ (mul_one_div_cancel NA_poz.ne') (by norm_num) rfl

/-- Povzetek: vzorec z N delci mase μ > 0 in molsko maso M = N_A·μ ima m/M = N/N_A, torej obe poti dasta isto množino.
trditev: KEM-SS-1/mnozina-snovi#obe-poti
besedilo: »$n = \dfrac{m}{M}$ povezuje maso z množino, $n = \dfrac{N}{N_A}$ pa število delcev z množino.« -/
theorem obe_poti (N m M μ : ℝ) (hμ : 0 < μ) (hm : m = N * μ) (hM : M = NA * μ) : m / M = N / NA := by
  rw [hm, hM, mul_div_mul_right _ _ hμ.ne']

example := obe_poti (2 * NA) (2 * NA * 3) (NA * 3) 3 (by norm_num) rfl rfl

/-- Na sliki: m → n → N in nazaj: deljenje z M in množenje z M ter množenje z N_A in deljenje z N_A sta obratna para.
trditev: KEM-SS-1/mnozina-snovi#puscice
besedilo: »Od mase do množine greš z deljenjem z $M$, od množine do števila delcev z množenjem z $N_A$. Nazaj greš z obratnimi operacijami: $n$ pomnožiš z $M$ (dobiš $m$), $N$ pa deliš z $N_A$ (dobiš $n$).« -/
theorem puscice (m n N M : ℝ) (hM : 0 < M) : (n = m / M ↔ m = n * M) ∧ (N = n * NA ↔ n = N / NA) :=
  ⟨masa_iz_mnozine m n M hM, delci_mnozina N n⟩

example := puscice 36 2 (2 * NA) 18 (by norm_num)

/-- Iz vsakdanjega življenja: 6 g soli pri M ≈ 58,5 je približno 0,1 mol.
trditev: KEM-SS-1/mnozina-snovi#sol
besedilo: »vsebuje približno $0{,}1\,\mathrm{mol}$ formulskih enot, saj je $M(\mathrm{NaCl}) \approx 58{,}5\,\mathrm{g/mol}$ in $6/58{,}5 \approx 0{,}1$« -/
theorem sol (n : ℝ) (h : 6 = n * 58.5) : n = 6 / 58.5 ∧ |n - 0.1| < 0.05 := by
  have e : n = 6 / 58.5 := (mnozina_iz_mase 6 n 58.5 (by norm_num)).1 h
  refine ⟨e, ?_⟩
  rw [e, abs_lt]
  norm_num

example := sol (6 / 58.5) (by norm_num)

/-! ## Korak za korakom: 12 g ogljika -/

/-- Tabela, 2. korak: masa mola ogljikovih atomov (N_A·u = 1 g) je 12 g.
trditev: KEM-SS-1/mnozina-snovi#ogljik-molska
besedilo: »| 2 | Molska masa | $M(\mathrm{C}) = 12\,\mathrm{g/mol}$ |« -/
theorem ogljik_molska (u : ℝ) (hu : NA * u = 1) : NA * (Ar .C * u) = 12 := by
  change NA * (12 * u) = 12
  linear_combination 12 * hu

example := ogljik_molska (1 / NA) (mul_one_div_cancel NA_poz.ne')

/-- Tabela, 3. korak: 12 g ogljika je natanko 1 mol.
trditev: KEM-SS-1/mnozina-snovi#ogljik-mnozina
besedilo: »| 3 | Množina | $n = \dfrac{12\,\mathrm{g}}{12\,\mathrm{g/mol}} = 1\,\mathrm{mol}$ |« -/
theorem ogljik_mnozina (n : ℝ) : 12 = n * Ar .C ↔ n = 12 / 12 ∧ n = 1 := by
  constructor
  · intro h
    norm_num [Ar] at h ⊢
    linarith
  · rintro ⟨-, rfl⟩
    norm_num [Ar]

/-- Tabela, 4. korak: 12 g ogljika ima N = 1 · 6,022·10²³ atomov.
trditev: KEM-SS-1/mnozina-snovi#ogljik-delci
besedilo: »| 4 | Število delcev | $N = 1\,\mathrm{mol} \cdot 6{,}022 \cdot 10^{23}\,\mathrm{mol^{-1}}$ |« -/
theorem ogljik_delci (N n : ℝ) (hm : 12 = n * Ar .C) (hn : n = N / NA) : N = 1 * (6.022 * 10 ^ 23) := by
  rw [(delci_mnozina N n).2 hn, ((ogljik_mnozina n).1 hm).2, NA]

example := ogljik_delci NA 1 (by norm_num [Ar]) (div_self NA_poz.ne').symm

/-- Tabela, 5. korak: rezultat 6,022·10²³ atomov.
trditev: KEM-SS-1/mnozina-snovi#ogljik-rezultat
besedilo: »| 5 | Rezultat | $N = 6{,}022 \cdot 10^{23}$ atomov |« -/
theorem ogljik_rezultat (N n : ℝ) (hm : 12 = n * Ar .C) (hn : n = N / NA) : N = 6.022 * 10 ^ 23 := by
  rw [ogljik_delci N n hm hn, one_mul]

example := ogljik_rezultat NA 1 (by norm_num [Ar]) (div_self NA_poz.ne').symm

/-- Tabela, primerjava: 24 g ogljika je 2 mol, torej 1,2044·10²⁴ atomov.
trditev: KEM-SS-1/mnozina-snovi#ogljik-24
besedilo: »$24\,\mathrm{g}$ ogljika je $2\,\mathrm{mol}$, torej $1{,}2044 \cdot 10^{24}$ atomov.« -/
theorem ogljik_24 (N n : ℝ) (hm : 24 = n * Ar .C) (hn : n = N / NA) : n = 2 ∧ N = 1.2044 * 10 ^ 24 := by
  have e : n = 2 := by
    norm_num [Ar] at hm
    linarith
  refine ⟨e, ?_⟩
  rw [(delci_mnozina N n).2 hn, e, NA]
  norm_num

example := ogljik_24 (2 * NA) 2 (by norm_num [Ar]) (by rw [mul_div_cancel_right₀ _ NA_poz.ne'])

/-! ## Bolj natančno -/

/-- Bolj natančno: če je množitelj N_A izbran tako, da je N_A·u = 1 g, je masa N_A atomov elementa z A_r enaka A_r gramov (ogljik
12); obratno je tak množitelj edini, ki to da že za ogljik.
trditev: KEM-SS-1/mnozina-snovi#mnozitelj
besedilo: »Ker mol vsebuje $N_A$ delcev, je masa enega mola enaka masi enega atoma, pomnoženi z $N_A$. Ta množitelj je izbran tako, da dobimo vrednost v gramih, ki je enaka relativni atomski masi. Zato npr. za ogljik ($A_r = 12$) velja $M = 12\,\mathrm{g/mol}$« -/
theorem mnozitelj (u : ℝ) : (NA * u = 1 → ∀ e, NA * (Ar e * u) = Ar e) ∧ (NA * (Ar .C * u) = 12 ↔ NA * u = 1) := by
  constructor
  · intro hu e
    linear_combination Ar e * hu
  · change NA * (12 * u) = 12 ↔ _
    constructor <;> intro h <;> linarith

example := (mnozitelj (1 / NA)).1 (mul_one_div_cancel NA_poz.ne') .C

/-- Bolj natančno: dimenzijski preizkus z enotama g in mol kot elementoma komutativne grupe.
trditev: KEM-SS-1/mnozina-snovi#dimenzije
besedilo: »$$n = \frac{m}{M}: \quad \frac{\mathrm{g}}{\mathrm{g/mol}} = \mathrm{mol}, \qquad N = n \cdot N_A: \quad \mathrm{mol} \cdot \mathrm{mol^{-1}} = 1$$« -/
theorem dimenzije {G : Type*} [CommGroup G] (g mol : G) : g / (g / mol) = mol ∧ mol * mol⁻¹ = 1 :=
  ⟨div_div_cancel g mol, mul_inv_cancel mol⟩

/-! ## Preveri se -/

/-- Kviz 2, napačen odgovor 28: sešteješ le en atom kisika.
trditev: KEM-SS-1/mnozina-snovi#kviz-co2-28
besedilo: »Tako dobiš, če pozabiš indeks 2: sešteješ le en atom kisika ($12 + 16$).« -/
theorem kviz_co2_28 : Mr [(1, .C), (1, .O)] = 12 + 16 ∧ (12 : ℝ) + 16 = 28 ∧ Mr co2 ≠ 28 := by
  rw [co2_44.2.2]
  norm_num [Mr, Ar]

/-- Kviz 2, napačen odgovor 60: tri atomi kisika; v CO₂ sta dva.
trditev: KEM-SS-1/mnozina-snovi#kviz-co2-60
besedilo: »To bi bila molska masa skupine s tremi atomi kisika ($12 + 3 \cdot 16$). V $\mathrm{CO_2}$ sta le dva.« -/
theorem kviz_co2_60 : Mr [(1, .C), (3, .O)] = 12 + 3 * 16 ∧ (12 : ℝ) + 3 * 16 = 60 ∧ (atomi co2).count .O = 2 := by
  refine ⟨?_, ?_, by decide⟩ <;> norm_num [Mr, Ar]

/-- Kviz 2, napačen odgovor 56 = 2·(12 + 16): to so dva atoma ogljika in dva kisika.
trditev: KEM-SS-1/mnozina-snovi#kviz-co2-56
besedilo: »To je $2 \cdot (12 + 16)$: indeks 2 velja le za kisik, ne za ogljik.« -/
theorem kviz_co2_56 : (2 : ℝ) * (12 + 16) = 56 ∧ Mr [(2, .C), (2, .O)] = 2 * (12 + 16) ∧ (atomi co2).count .O = 2 ∧
    (atomi co2).count .C = 1 := by
  refine ⟨by norm_num, by norm_num [Mr, Ar], by decide, by decide⟩

/-- Kviz 2: M(CO₂) = 12 + 2·16 = 44; atom kisika sta dva, ogljik je en.
trditev: KEM-SS-1/mnozina-snovi#kviz-co2
besedilo: »$M(\mathrm{CO_2}) = 12 + 2 \cdot 16 = 44\,\mathrm{g/mol}$. Indeks 2 se nanaša le na atom kisika pred njim.« -/
theorem kviz_co2 : Mr co2 = 12 + 2 * 16 ∧ Mr co2 = 44 ∧ (atomi co2).count .O = 2 ∧ (atomi co2).count .C = 1 :=
  ⟨co2_44.2.1, co2_44.2.2, by decide, by decide⟩

/-- Kviz 3, napačen odgovor 2: obrnjen ulomek 40/20; pravi je 20/40.
trditev: KEM-SS-1/mnozina-snovi#kviz-naoh-obrnjen
besedilo: »To je $\dfrac{M}{m} = \dfrac{40}{20}$, obrnjen ulomek« -/
theorem kviz_naoh_obrnjen : (40 : ℝ) / 20 = 2 ∧ (20 : ℝ) / 40 ≠ 2 := by norm_num

/-- Kviz 3, napačen odgovor 800: produkt 20·40 namesto količnika.
trditev: KEM-SS-1/mnozina-snovi#kviz-naoh-produkt
besedilo: »To je $m \cdot M = 20 \cdot 40$. Maso z molsko maso delimo, ne množimo« -/
theorem kviz_naoh_produkt : (20 : ℝ) * 40 = 800 ∧ (20 : ℝ) / 40 ≠ 800 := by norm_num

/-- Kviz 3: 20 g NaOH (M = 40) je natanko 20/40 = 0,5 mol.
trditev: KEM-SS-1/mnozina-snovi#kviz-naoh
besedilo: »$n = \dfrac{m}{M} = \dfrac{20\,\mathrm{g}}{40\,\mathrm{g/mol}} = 0{,}5\,\mathrm{mol}$.« -/
theorem kviz_naoh (n : ℝ) : 20 = n * 40 ↔ n = 20 / 40 ∧ n = 0.5 := by
  constructor
  · intro h
    constructor <;> linarith
  · rintro ⟨-, h⟩
    linarith

/-- Kviz 4: v vsaki molekuli vode sta 2 atoma H, zato ima 1,5 mol molekul 2·1,5 = 3 mol atomov vodika.
trditev: KEM-SS-1/mnozina-snovi#kviz-vodik
besedilo: »V vsaki molekuli $\mathrm{H_2O}$ sta 2 atoma vodika, zato $n(\mathrm{H}) = 2 \cdot 1{,}5\,\mathrm{mol} = 3\,\mathrm{mol}$.« -/
theorem kviz_vodik (K : ℕ) (hK : 1.5 = (K : ℝ) / 6.022e23) : (atomi voda).count .H = 2 ∧
    (((List.replicate K (atomi voda)).flatten).count .H : ℝ) / 6.022e23 = 2 * 1.5 ∧ (2 : ℝ) * 1.5 = 3 := by
  refine ⟨by decide, ?_, by norm_num⟩
  rw [vodik_dvakrat, hK]
  push_cast
  ring

example := kviz_vodik (9033 * 10 ^ 20) (by norm_num)

/-- Kviz 5, napačen odgovor 3,011·10²³: to je število v 0,5 mol (N_A deljeno z 2).
trditev: KEM-SS-1/mnozina-snovi#kviz-delci-pol
besedilo: »To je število molekul v $0{,}5\,\mathrm{mol}$: delil si z 2, namesto da bi množil.« -/
theorem kviz_delci_pol (n : ℝ) : (3.011 * 10 ^ 23 = n * NA ↔ n = 0.5) ∧ NA / 2 = 3.011 * 10 ^ 23 := by
  constructor
  · rw [(zelezo_mnozina n).1, (zelezo_mnozina n).2.2]
  · norm_num [NA]

/-- Kviz 5, napačen odgovor 6,022·10²³: to je število v 1 mol, pri 2 mol pa je dvakrat večje.
trditev: KEM-SS-1/mnozina-snovi#kviz-delci-en
besedilo: »To je število molekul v $1\,\mathrm{mol}$. Pozabil si pomnožiti z množino $n = 2\,\mathrm{mol}$.« -/
theorem kviz_delci_en (n : ℝ) : (6.022 * 10 ^ 23 = n * NA ↔ n = 1) ∧ 2 * NA ≠ 6.022 * 10 ^ 23 := by
  constructor
  · change NA = n * NA ↔ n = 1
    rw [eq_comm, mul_eq_right₀ NA_poz.ne']
  · norm_num [NA]

/-- Kviz 5: v 2 mol je 2·6,022·10²³ = 1,2044·10²⁴ delcev.
trditev: KEM-SS-1/mnozina-snovi#kviz-delci
besedilo: »$N = n \cdot N_A = 2 \cdot 6{,}022 \cdot 10^{23} = 12{,}044 \cdot 10^{23} = 1{,}2044 \cdot 10^{24}$.« -/
theorem kviz_delci (N : ℝ) (h : 2 = N / NA) : N = 2 * (6.022 * 10 ^ 23) ∧ N = 12.044 * 10 ^ 23 ∧
    N = 1.2044 * 10 ^ 24 := by
  have e := (delci_mnozina N 2).2 h
  rw [NA] at e
  refine ⟨e, ?_, ?_⟩ <;> rw [e] <;> norm_num

example := kviz_delci (2 * NA) (by rw [mul_div_cancel_right₀ _ NA_poz.ne'])

/-- Molska masa glukoze.
pomozno -/
theorem glukoza_180 : Mr glukoza = 6 * 12 + 12 * 1 + 6 * 16 ∧ Mr glukoza = 180 := by
  constructor <;> norm_num [Mr, glukoza, Ar]

/-- Kviz 6, napačen odgovor 720 je M/n = 180/0,25; velja m = n·M.
trditev: KEM-SS-1/mnozina-snovi#kviz-glukoza-deljeno
besedilo: »Molsko maso si delil z množino. Velja $m = n \cdot M$.« -/
theorem kviz_glukoza_deljeno : Mr glukoza / 0.25 = 720 ∧ 0.25 * Mr glukoza ≠ 720 ∧
    ∀ m : ℝ, 0.25 = m / Mr glukoza ↔ m = 0.25 * Mr glukoza := by
  rw [glukoza_180.2]
  exact ⟨by norm_num, by norm_num, fun m => masa_iz_mnozine m 0.25 180 (by norm_num)⟩

/-- Kviz 6, napačen odgovor 7,25: brez indeksov dobiš 12 + 1 + 16 = 29 in 0,25·29 = 7,25; prava molska masa je 180.
trditev: KEM-SS-1/mnozina-snovi#kviz-glukoza-indeksi
besedilo: »Molsko maso si izračunal brez indeksov ($12 + 1 + 16 = 29\,\mathrm{g/mol}$). Upoštevaj vse atome: $M = 180\,\mathrm{g/mol}$.« -/
theorem kviz_glukoza_indeksi : Mr [(1, .C), (1, .H), (1, .O)] = 12 + 1 + 16 ∧ (12 : ℝ) + 1 + 16 = 29 ∧
    (0.25 : ℝ) * 29 = 7.25 ∧ Mr glukoza = 180 := by
  refine ⟨?_, by norm_num, by norm_num, glukoza_180.2⟩
  norm_num [Mr, Ar]

/-- Kviz 6: M(C₆H₁₂O₆) = 180, 0,25 mol ima maso 45 g.
trditev: KEM-SS-1/mnozina-snovi#kviz-glukoza
besedilo: »$M(\mathrm{C_6H_{12}O_6}) = 6 \cdot 12 + 12 \cdot 1 + 6 \cdot 16 = 180\,\mathrm{g/mol}$, $m = n \cdot M = 0{,}25\,\mathrm{mol} \cdot 180\,\mathrm{g/mol} = 45\,\mathrm{g}$.« -/
theorem kviz_glukoza (m : ℝ) (h : 0.25 = m / Mr glukoza) : Mr glukoza = 6 * 12 + 12 * 1 + 6 * 16 ∧ Mr glukoza = 180 ∧
    m = 0.25 * 180 ∧ m = 45 := by
  have e := (masa_iz_mnozine m 0.25 (Mr glukoza) (by rw [glukoza_180.2]; norm_num)).1 h
  rw [glukoza_180.2] at e
  exact ⟨glukoza_180.1, glukoza_180.2, e, by rw [e]; norm_num⟩

example := kviz_glukoza 45 (by rw [glukoza_180.2]; norm_num)

/-- Kviz 7: v 0,10 mol CO₂ je 2·0,10 = 0,20 mol atomov kisika, to je 0,20·6,022·10²³ ≈ 1,20·10²³.
trditev: KEM-SS-1/mnozina-snovi#kviz-kisik
besedilo: »$n(\mathrm{O}) = 2 \cdot 0{,}10\,\mathrm{mol} = 0{,}20\,\mathrm{mol}$, $N(\mathrm{O}) = 0{,}20\,\mathrm{mol} \cdot 6{,}022 \cdot 10^{23}\,\mathrm{mol^{-1}} \approx 1{,}20 \cdot 10^{23}$.« -/
theorem kviz_kisik : ((atomi co2).count .O : ℝ) * 0.10 = 2 * 0.10 ∧ (2 : ℝ) * 0.10 = 0.20 ∧
    |0.20 * NA - 1.20 * 10 ^ 23| < 0.005 * 10 ^ 23 := by
  have h : (atomi co2).count .O = 2 := by decide
  refine ⟨by rw [h]; norm_num, by norm_num, ?_⟩
  rw [NA, abs_lt]
  norm_num

/-- Kviz 8, napačen odgovor: od celega atoma ¹²C (12 u) je molekula H₂SO₄ težja približno 8-krat.
trditev: KEM-SS-1/mnozina-snovi#kviz-osemkrat
besedilo: »Od celega atoma $^{12}\mathrm{C}$ je molekula težja le približno $8$-krat.« -/
theorem kviz_osemkrat (u : ℝ) (hu : 0 < u) : |Mr zveplova * u / (12 * u) - 8| < 0.5 := by
  have e : Mr zveplova = 98 := by norm_num [Mr, zveplova, Ar]
  rw [e, mul_div_mul_right _ _ hu.ne', abs_lt]
  norm_num

example := kviz_osemkrat 1 (by norm_num)

/-- Kviz 8: M_r(H₂SO₄) = 2·1 + 32 + 4·16 = 98, 6,022·10²³ molekul pa ima (pri N_A·u = 1 g) maso 98 g.
trditev: KEM-SS-1/mnozina-snovi#kviz-kislina
besedilo: »$M_r = 2 \cdot 1 + 32 + 4 \cdot 16 = 98$ je razmerje mas brez enote. Molska masa je $M = 98\,\mathrm{g/mol}$: toliko tehta $6{,}022 \cdot 10^{23}$ molekul.« -/
theorem kviz_kislina (u : ℝ) (hu : NA * u = 1) : Mr zveplova = 2 * 1 + 32 + 4 * 16 ∧ Mr zveplova = 98 ∧
    Mr zveplova * u / u = 98 ∧ 6.022 * 10 ^ 23 * ((atomi zveplova).map fun e => Ar e * u).sum = 98 := by
  have e : Mr zveplova = 98 := by norm_num [Mr, zveplova, Ar]
  have hu0 : u ≠ 0 := by
    rintro rfl
    norm_num at hu
  refine ⟨by norm_num [Mr, zveplova, Ar], e, by rw [e, mul_div_cancel_right₀ _ hu0], ?_⟩
  rw [masa_delca, e]
  change NA * (98 * u) = 98
  linear_combination 98 * hu

example := kviz_kislina (1 / NA) (mul_one_div_cancel NA_poz.ne')

end Evklid.Lekcije.KEM_SS_1.MnozinaSnovi
