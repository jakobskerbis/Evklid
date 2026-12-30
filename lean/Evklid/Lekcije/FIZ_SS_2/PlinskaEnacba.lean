/-
vir: content/lessons/FIZ-SS-2/plinska-enacba.md
sha256: 2bdc65de790d79a1bb7c024c56fd6647d495c414f9450f27906c6662342f4068
Model: količine so realna števila v osnovnih enotah SI (Pa, m³, K, mol), enote so izpuščene; `kPa`, `bar`, `L` so faktorji
pretvorbe, `K t` = t + 273 je absolutna temperatura. Zakon v predpostavkah je plinska enačba `Plin`: pV = nRT za vsako
stanje; ista količina plina pomeni isti n. Posebni zakoni (Boyle-Mariottov, Gay-Lussacov, Amontonsov) so izpeljani iz nje;
obratno pot lekcije (združeni zakon iz prvih dveh, pV = nRT iz enega mola) dokazujeta `zdruzitev` in `mnozina`.
R = 8,31 (`Rm`, na mol) oziroma 8310 (`Rk`, na kmol). »≈« je dokazan z mejami na zapisana mesta.
Ni v Leanu: da resnični plini ubogajo te zakone in kdaj odstopajo (izkustvo), izmerjene vrednosti (raztezek zraka, konstante
R, N_A, k_B), razlage z gibanjem in trki molekul, enakosti enot (1 Pa·m³ = 1 J), zgodovina, simulacija, risbe, kaj
se zgodi s trdo plastenko, lastnosti idealnega plina in analogija z žogicami (razen sorazmerij).
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false

namespace Evklid.Lekcije.FIZ_SS_2.PlinskaEnacba

/-- Plinska enačba pV = nRT za eno stanje plina. -/
def Plin (p V n R T : ℝ) : Prop := p * V = n * R * T
/-- Absolutna temperatura za t stopinj Celzija. -/
def K (t : ℝ) : ℝ := t + 273
/-- Kilopaskal v paskalih. -/
def kPa : ℝ := 1000
/-- Bar v paskalih. -/
def bar : ℝ := 100000
/-- Liter v kubičnih metrih. -/
noncomputable def L : ℝ := 1 / 1000
/-- Splošna plinska konstanta na mol. -/
noncomputable def Rm : ℝ := 8.31
/-- Splošna plinska konstanta na kilomol. -/
noncomputable def Rk : ℝ := 8.31 * 10 ^ 3

/-- Prostornina v stanju 2 iz združenega zakona.
pomozno -/
theorem v2 {p₁ p₂ V₁ V₂ n R T₁ T₂ : ℝ} (h₁ : Plin p₁ V₁ n R T₁) (h₂ : Plin p₂ V₂ n R T₂) (hp : p₂ ≠ 0)
    (hT : T₁ ≠ 0) : V₂ = V₁ * (p₁ / p₂) * (T₂ / T₁) := by
  unfold Plin at h₁ h₂
  field_simp
  linear_combination T₁ * h₂ - T₂ * h₁

/-- Tlak v stanju 2 pri stalni prostornini.
pomozno -/
theorem p2 {p₁ p₂ V n R T₁ T₂ : ℝ} (h₁ : Plin p₁ V n R T₁) (h₂ : Plin p₂ V n R T₂) (hV : V ≠ 0)
    (hT : T₁ ≠ 0) : p₂ = p₁ * (T₂ / T₁) := by
  unfold Plin at h₁ h₂
  have : V * (p₂ * T₁ - p₁ * T₂) = 0 := by linear_combination T₁ * h₂ - T₂ * h₁
  field_simp
  linarith [(mul_eq_zero.1 this).resolve_left hV]

/-- Temperatura v stanju 2 pri stalni prostornini.
pomozno -/
theorem t2 {p₁ p₂ V n R T₁ T₂ : ℝ} (h₁ : Plin p₁ V n R T₁) (h₂ : Plin p₂ V n R T₂) (hV : V ≠ 0) (hp : p₁ ≠ 0)
    (hT : T₁ ≠ 0) : T₂ = T₁ * (p₂ / p₁) := by
  rw [p2 h₁ h₂ hV hT]; field_simp

/-- Množina iz plinske enačbe.
pomozno -/
theorem mno {p V n R T : ℝ} (hR : R ≠ 0) (hT : T ≠ 0) : Plin p V n R T ↔ n = p * V / (R * T) := by
  unfold Plin; rw [eq_div_iff (mul_ne_zero hR hT), ← mul_assoc]; exact eq_comm

/-! ## Razlaga 1 in 2 -/

/-- 1. Tlačni enoti: 10⁵ Pa = 100 · 10³ Pa.
trditev: FIZ-SS-2/plinska-enacba#bar
besedilo: »$1\,\mathrm{bar} = 100\,\mathrm{kPa}$« -/
theorem bar_kPa : 1 * bar = 100 * kPa := by norm_num [bar, kPa]

/-- 1. Pretvorba temperature; razlike temperatur so v obeh lestvicah enake.
trditev: FIZ-SS-2/plinska-enacba#kelvin
besedilo: »številsko $T = t + 273$, torej je $0\,^\circ\mathrm{C}$ enako $273\,\mathrm{K}$« -/
theorem kelvin : (∀ t, K t = t + 273) ∧ K 0 = 273 ∧ ∀ s t, K t - K s = t - s :=
  ⟨fun _ => rfl, by norm_num [K], fun _ _ => by unfold K; ring⟩

/-- 2. Z 2 L pri 100 kPa stisnemo na 1 L pri isti temperaturi.
trditev: FIZ-SS-2/plinska-enacba#stiskanje
besedilo: »Tlak se podvoji na $200\,\mathrm{kPa}$.« -/
theorem stiskanje (n R T p : ℝ) (h₁ : Plin (100 * kPa) (2 * L) n R T) (h₂ : Plin p (1 * L) n R T) :
    p = 2 * (100 * kPa) ∧ p = 200 * kPa := by
  norm_num [Plin, kPa, L] at *; linarith

example := stiskanje 1 200 1 (200 * kPa) (by norm_num [Plin, kPa, L]) (by norm_num [Plin, kPa, L])

/-- 2. Obratna sorazmernost pri stalni temperaturi: p = C/V z istim C za vsa stanja.
trditev: FIZ-SS-2/plinska-enacba#obratno-sorazmerna
besedilo: »Tlak in prostornina sta obratno sorazmerna, njun produkt je stalen.« -/
theorem obratno_sorazmerna (n R T : ℝ) : ∃ C, ∀ p V : ℝ, V ≠ 0 → Plin p V n R T → p * V = C ∧ p = C / V :=
  ⟨n * R * T, fun _ _ hV h => ⟨h, by rw [eq_div_iff hV]; exact h⟩⟩

example := (obratno_sorazmerna 1 2 3).choose_spec 3 2 (by norm_num) (by norm_num [Plin])

/-- 2. Boyle-Mariottov zakon: ista količina plina, ista temperatura.
trditev: FIZ-SS-2/plinska-enacba#boyle-mariotte
besedilo: »$$p_1 V_1 = p_2 V_2$$« -/
theorem boyle (p₁ V₁ p₂ V₂ n R T : ℝ) (h₁ : Plin p₁ V₁ n R T) (h₂ : Plin p₂ V₂ n R T) : p₁ * V₁ = p₂ * V₂ :=
  h₁.trans h₂.symm

example := boyle 2 3 6 1 1 6 1 (by norm_num [Plin]) (by norm_num [Plin])

/-- 2. Plastenka s Kredarice pri enaki temperaturi.
trditev: FIZ-SS-2/plinska-enacba#plastenka
besedilo: »Za plastenko s Kredarice (če je temperatura enaka): $V_2 = 0{,}5\,\mathrm{L} \cdot \dfrac{75\,\mathrm{kPa}}{98\,\mathrm{kPa}} \approx 0{,}38\,\mathrm{L}$. Zrak v njej se stisne za približno $0{,}12\,\mathrm{L}$.« -/
theorem plastenka (n R T V₂ : ℝ) (h₁ : Plin (75 * kPa) (0.5 * L) n R T) (h₂ : Plin (98 * kPa) V₂ n R T) :
    V₂ = 0.5 * L * (75 * kPa / (98 * kPa)) ∧ |V₂ / L - 0.38| < 0.005 ∧ |(0.5 * L - V₂) / L - 0.12| < 0.005 := by
  have e : V₂ = 0.5 * L * (75 * kPa / (98 * kPa)) := by
    norm_num [Plin, kPa, L] at *; linarith
  refine ⟨e, ?_, ?_⟩ <;> rw [e] <;> norm_num [kPa, L, abs_lt]

example := plastenka 37.5 1 1 (0.5 * L * (75 / 98)) (by norm_num [Plin, kPa, L]) (by norm_num [Plin, kPa, L])

/-- 2. Graf za 1 mol pri 300 K: 25 L.
trditev: FIZ-SS-2/plinska-enacba#graf-izoterma
besedilo: »Pri $V = 25\,\mathrm{L}$ je tlak $99{,}72\,\mathrm{kPa}$. Osenčeni pravokotnik pod točko ima ploščino $pV = 2493\,\mathrm{kPa\,L}$.« -/
theorem graf (p : ℝ) (h : Plin p (25 * L) 1 Rm 300) : p = 99.72 * kPa ∧ p * (25 * L) = 2493 * (kPa * L) := by
  norm_num [Plin, kPa, L, Rm] at *; constructor <;> linarith

example := graf (99.72 * kPa) (by norm_num [Plin, kPa, L, Rm])

/-- 2. Isti graf pri 10 L.
trditev: FIZ-SS-2/plinska-enacba#graf-deset-litrov
besedilo: »Pri $10\,\mathrm{L}$ je pravokotnik ožji in višji ($249{,}3\,\mathrm{kPa}$), ploščina pa ostane $2493$.« -/
theorem graf_deset (p : ℝ) (h : Plin p (10 * L) 1 Rm 300) :
    p = 249.3 * kPa ∧ p * (10 * L) = 2493 * (kPa * L) ∧ 10 * L < 25 * L ∧ 99.72 * kPa < p := by
  norm_num [Plin, kPa, L, Rm] at *; refine ⟨?_, ?_, ?_⟩ <;> linarith

example := graf_deset (249.3 * kPa) (by norm_num [Plin, kPa, L, Rm])

/-- 2. Pri 600 K je pri vsaki prostornini V > 0 tlak višji, produkt pV pa dvakraten.
trditev: FIZ-SS-2/plinska-enacba#graf-dvojna-temperatura
besedilo: »cela krivulja se dvigne, ploščina se podvoji.« -/
theorem graf_dvojna (p q V : ℝ) (hV : 0 < V) (h₁ : Plin p V 1 Rm 300) (h₂ : Plin q V 1 Rm 600) :
    p < q ∧ q * V = 2 * (p * V) := by
  norm_num [Plin, Rm] at *
  exact ⟨lt_of_mul_lt_mul_right (by linarith) hV.le, by linarith⟩

example := graf_dvojna 2493 4986 1 (by norm_num) (by norm_num [Plin, Rm]) (by norm_num [Plin, Rm])

/-! ## Razlaga 3 in 4 -/

/-- 3. En mol pri 100 kPa: prostornini pri 0 °C in 100 °C; razmerje je raztezek za 36,6 % (na desetinko odstotka).
trditev: FIZ-SS-2/plinska-enacba#raztezek-mola
besedilo: »Preračunano na $1\,\mathrm{mol}$ pri $100\,\mathrm{kPa}$ je to rast z $22{,}7\,\mathrm{L}$ na $31{,}0\,\mathrm{L}$.« -/
theorem raztezek_mola (V₀ V₁ : ℝ) (h₀ : Plin (100 * kPa) V₀ 1 Rm (K 0)) (h₁ : Plin (100 * kPa) V₁ 1 Rm (K 100)) :
    |V₀ / L - 22.7| < 0.05 ∧ |V₁ / L - 31.0| < 0.05 ∧ |V₁ / V₀ - 1.366| < 0.0005 := by
  have e₀ : V₀ = 0.0226863 := by norm_num [Plin, K, kPa, Rm] at *; linarith
  have e₁ : V₁ = 0.0309963 := by norm_num [Plin, K, kPa, Rm] at *; linarith
  subst e₀ e₁; norm_num [L, abs_lt]

example := raztezek_mola 0.0226863 0.0309963 (by norm_num [Plin, K, kPa, Rm]) (by norm_num [Plin, K, kPa, Rm])

/-- 3. Podaljšana premica: prostornina se do 100 °C linearno poveča za delež 0,366, zato doseže nič pri t = −100/0,366.
trditev: FIZ-SS-2/plinska-enacba#absolutna-nicla
besedilo: »Prostornina bi dosegla nič $\dfrac{100}{0{,}366} \approx 273$ stopinj pod lediščem, pri $-273\,^\circ\mathrm{C}$.« -/
theorem absolutna_nicla (V₀ a : ℝ) (hV : V₀ ≠ 0) (h : V₀ + a * 100 = V₀ * (1 + 0.366)) :
    (∀ t, V₀ + a * t = 0 ↔ t = -(100 / 0.366)) ∧ |100 / 0.366 - (273 : ℝ)| < 0.5 := by
  refine ⟨fun t => ?_, by norm_num [abs_lt]⟩
  have ha : a = V₀ * (0.366 / 100) := by linarith
  subst ha
  have e : V₀ + V₀ * (0.366 / 100) * t = V₀ * (1 + 0.366 / 100 * t) := by ring
  rw [e, mul_eq_zero, or_iff_right hV]
  norm_num; constructor <;> intro h <;> linarith

example := absolutna_nicla 1 0.00366 (by norm_num) (by norm_num)

/-- 3. Tabela za 1 mol pri 100 kPa: za vsako vrstico T = t + 273, V na desetinko litra in V/T na tisočinko.
trditev: FIZ-SS-2/plinska-enacba#tabela
besedilo: »| $0$ | $273$ | $22{,}7$ | $0{,}083$ | | $50$ | $323$ | $26{,}8$ | $0{,}083$ | | $100$ | $373$ | $31{,}0$ | $0{,}083$ | | $-100$ (podaljšek) | $173$ | $14{,}4$ | $0{,}083$ |« -/
theorem tabela (V : ℝ → ℝ) (h : ∀ t, Plin (100 * kPa) (V t) 1 Rm (K t)) :
    (K 0 = 273 ∧ |V 0 / L - 22.7| < 0.05 ∧ |V 0 / L / K 0 - 0.083| < 0.0005) ∧
    (K 50 = 323 ∧ |V 50 / L - 26.8| < 0.05 ∧ |V 50 / L / K 50 - 0.083| < 0.0005) ∧
    (K 100 = 373 ∧ |V 100 / L - 31.0| < 0.05 ∧ |V 100 / L / K 100 - 0.083| < 0.0005) ∧
    (K (-100) = 173 ∧ |V (-100) / L - 14.4| < 0.05 ∧ |V (-100) / L / K (-100) - 0.083| < 0.0005) := by
  have e : ∀ t, V t = 0.0000831 * (t + 273) := fun t => by
    have := h t; norm_num [Plin, K, kPa, Rm] at *; linarith
  simp only [e]; norm_num [K, L, abs_lt]

example := tabela (fun t => 0.0000831 * (t + 273)) (fun t => by norm_num [Plin, K, kPa, Rm]; ring)

/-- 3. Premica V = a + bt, ki zadene os pri −273 °C (b ≠ 0), je sorazmerna s t + 273, s t pa ni.
trditev: FIZ-SS-2/plinska-enacba#sorazmernost-v-kelvinih
besedilo: »Sorazmernost velja le v kelvinih, ne v stopinjah Celzija.« -/
theorem v_kelvinih (a b : ℝ) (hb : b ≠ 0) (h : a + b * (-273) = 0) :
    (∀ t, a + b * t = b * K t) ∧ ¬ ∃ k, ∀ t, a + b * t = k * t := by
  refine ⟨fun t => by unfold K; linarith, fun ⟨k, hk⟩ => hb ?_⟩
  have := hk 0; norm_num at this; linarith

example := v_kelvinih 273 1 (by norm_num) (by norm_num)

/-- 3. Gay-Lussacov zakon: stalen tlak.
trditev: FIZ-SS-2/plinska-enacba#gay-lussac
besedilo: »$$\frac{V_1}{T_1} = \frac{V_2}{T_2}$$« -/
theorem gay_lussac (p V₁ V₂ n R T₁ T₂ : ℝ) (hp : p ≠ 0) (hT₁ : T₁ ≠ 0) (hT₂ : T₂ ≠ 0)
    (h₁ : Plin p V₁ n R T₁) (h₂ : Plin p V₂ n R T₂) : V₁ / T₁ = V₂ / T₂ := by
  rw [v2 h₁ h₂ hp hT₁]; field_simp

example := gay_lussac 1 2 4 1 1 2 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num [Plin]) (by norm_num [Plin])

/-- 3. Drugi graf: prostornini pri 0 °C in 100 °C pri 100 kPa.
trditev: FIZ-SS-2/plinska-enacba#graf-premica
besedilo: »Pod sliko sta prostornini pri $0\,^\circ\mathrm{C}$ in $100\,^\circ\mathrm{C}$: $22{,}69\,\mathrm{L}$ in $31{,}00\,\mathrm{L}$.« -/
theorem graf_premica (V₀ V₁ : ℝ) (h₀ : Plin (100 * kPa) V₀ 1 Rm (K 0)) (h₁ : Plin (100 * kPa) V₁ 1 Rm (K 100)) :
    |V₀ / L - 22.69| < 0.005 ∧ |V₁ / L - 31.00| < 0.005 := by
  have e₀ : V₀ = 0.0226863 := by norm_num [Plin, K, kPa, Rm] at *; linarith
  have e₁ : V₁ = 0.0309963 := by norm_num [Plin, K, kPa, Rm] at *; linarith
  subst e₀ e₁; norm_num [L, abs_lt]

example := graf_premica 0.0226863 0.0309963 (by norm_num [Plin, K, kPa, Rm]) (by norm_num [Plin, K, kPa, Rm])

/-- 3. Drugi tlaki: V je na premici s strmino R/p; pri 50 kPa je strmina dvakratna, pri 200 kPa polovična.
trditev: FIZ-SS-2/plinska-enacba#graf-drug-tlak
besedilo: »pri $50\,\mathrm{kPa}$ je premica dvakrat strmejša (pri $0\,^\circ\mathrm{C}$ je $45{,}37\,\mathrm{L}$), pri $200\,\mathrm{kPa}$ položnejša ($11{,}34\,\mathrm{L}$).« -/
theorem graf_tlak (V W U : ℝ → ℝ) (hV : ∀ t, Plin (100 * kPa) (V t) 1 Rm (K t))
    (hW : ∀ t, Plin (50 * kPa) (W t) 1 Rm (K t)) (hU : ∀ t, Plin (200 * kPa) (U t) 1 Rm (K t)) :
    (∀ s t, W t - W s = 2 * (V t - V s) ∧ U t - U s = (V t - V s) / 2) ∧
      |W 0 / L - 45.37| < 0.005 ∧ |U 0 / L - 11.34| < 0.005 := by
  have e₁ : ∀ t, V t = 0.0000831 * (t + 273) := fun t => by
    have := hV t; norm_num [Plin, K, kPa, Rm] at *; linarith
  have e₂ : ∀ t, W t = 0.0001662 * (t + 273) := fun t => by
    have := hW t; norm_num [Plin, K, kPa, Rm] at *; linarith
  have e₃ : ∀ t, U t = 0.00004155 * (t + 273) := fun t => by
    have := hU t; norm_num [Plin, K, kPa, Rm] at *; linarith
  simp only [e₁, e₂, e₃]
  exact ⟨fun s t => by constructor <;> linarith, by norm_num [L, abs_lt], by norm_num [L, abs_lt]⟩

example := graf_tlak (fun t => 0.0000831 * (t + 273)) (fun t => 0.0001662 * (t + 273))
  (fun t => 0.00004155 * (t + 273)) (fun t => by norm_num [Plin, K, kPa, Rm]; ring)
  (fun t => by norm_num [Plin, K, kPa, Rm]; ring) (fun t => by norm_num [Plin, K, kPa, Rm]; ring)

/-- 3. Razmerje prostornin pri 100 °C in 0 °C je pri vsakem tlaku in množini isto; prostornina 0 ustreza le −273 °C.
trditev: FIZ-SS-2/plinska-enacba#razmerje-prostornin
besedilo: »Razmerje obeh prostornin pod sliko (deli ju sam) ostane približno $1{,}37$, natančno $373 : 273$, premica pa vedno zadene vodoravno os pri $-273\,^\circ\mathrm{C}$.« -/
theorem razmerje (p n R : ℝ) (V : ℝ → ℝ) (hp : p ≠ 0) (hn : n ≠ 0) (hR : R ≠ 0) (h : ∀ t, Plin p (V t) n R (K t)) :
    V 100 / V 0 = 373 / 273 ∧ |(373 / 273 : ℝ) - 1.37| < 0.005 ∧ ∀ t, V t = 0 ↔ t = -273 := by
  have e : ∀ t, V t = n * R / p * K t := fun t => by
    have := h t; unfold Plin at this; field_simp; linarith
  have hc : n * R / p ≠ 0 := div_ne_zero (mul_ne_zero hn hR) hp
  refine ⟨?_, by norm_num [abs_lt], fun t => ?_⟩
  · rw [e, e, mul_div_mul_left _ _ hc]; norm_num [K]
  · rw [e, mul_eq_zero, or_iff_right hc]; unfold K; constructor <;> intro h <;> linarith

example := razmerje 1 1 1 K (by norm_num) (by norm_num) (by norm_num) (fun t => by simp [Plin])

/-- Premisli: segrevanje z 10 °C na 20 °C pri stalnem tlaku.
trditev: FIZ-SS-2/plinska-enacba#ne-podvoji-se
besedilo: »Le za približno $3{,}5\,\%$: absolutna temperatura zraste z $283\,\mathrm{K}$ na $293\,\mathrm{K}$.« -/
theorem ne_podvoji (p V₁ V₂ n R : ℝ) (hp : p ≠ 0) (hV : 0 < V₁) (h₁ : Plin p V₁ n R (K 10)) (h₂ : Plin p V₂ n R (K 20)) :
    K 10 = 283 ∧ K 20 = 293 ∧ |(V₂ - V₁) / V₁ - 0.035| < 0.0005 ∧ V₂ ≠ 2 * V₁ := by
  have e : V₂ = V₁ * (293 / 283) := by
    rw [v2 h₁ h₂ hp (by norm_num [K])]; norm_num [K, div_self hp]
  have e' : (V₂ - V₁) / V₁ = 10 / 283 := by rw [e]; field_simp; norm_num
  exact ⟨by norm_num [K], by norm_num [K], by rw [e']; norm_num [abs_lt], by rw [e]; intro h; linarith⟩

example := ne_podvoji 1 283 293 1 1 (by norm_num) (by norm_num) (by norm_num [Plin, K]) (by norm_num [Plin, K])

/-- 4. Toga bučka: tlak pri 100 °C, razmerje p/T.
trditev: FIZ-SS-2/plinska-enacba#toga-bucka
besedilo: »Zrak v togi bučki, ki ima pri $0\,^\circ\mathrm{C}$ tlak $100\,\mathrm{kPa}$, ima pri $100\,^\circ\mathrm{C}$ približno $136{,}6\,\mathrm{kPa}$: tlak zraste za enak delež kot prej prostornina. Razmerje $p/T$ je obakrat $0{,}366\,\mathrm{kPa/K}$« -/
theorem bucka (p V V₁ V₂ n R : ℝ) (hV : V ≠ 0) (hV₁ : V₁ ≠ 0) (h₁ : Plin (100 * kPa) V n R (K 0)) (h₂ : Plin p V n R (K 100))
    (g₁ : Plin (100 * kPa) V₁ n R (K 0)) (g₂ : Plin (100 * kPa) V₂ n R (K 100)) :
    |p / kPa - 136.6| < 0.05 ∧ p / (100 * kPa) = V₂ / V₁ ∧ |100 * kPa / K 0 / kPa - 0.366| < 0.0005 ∧
      p / K 100 = 100 * kPa / K 0 := by
  have e := p2 h₁ h₂ hV (by norm_num [K])
  have e' := v2 g₁ g₂ (by norm_num [kPa]) (by norm_num [K])
  subst e e'
  refine ⟨by norm_num [K, kPa, abs_lt], ?_, by norm_num [K, kPa, abs_lt], by norm_num [K, kPa]⟩
  norm_num [K, kPa]; field_simp

example := bucka (100 * kPa * (373 / 273)) 273 273 373 (100 * kPa) 1 (by norm_num) (by norm_num) (by norm_num [Plin, kPa, K])
  (by norm_num [Plin, kPa, K]) (by norm_num [Plin, kPa, K]) (by norm_num [Plin, kPa, K])

/-- 4. Amontonsov zakon: stalna prostornina.
trditev: FIZ-SS-2/plinska-enacba#amontons
besedilo: »$$\frac{p_1}{T_1} = \frac{p_2}{T_2}$$« -/
theorem amontons (p₁ p₂ V n R T₁ T₂ : ℝ) (hV : V ≠ 0) (hT₁ : T₁ ≠ 0) (hT₂ : T₂ ≠ 0)
    (h₁ : Plin p₁ V n R T₁) (h₂ : Plin p₂ V n R T₂) : p₁ / T₁ = p₂ / T₂ := by
  rw [p2 h₁ h₂ hV hT₁]; field_simp

example := amontons 2 4 1 1 1 2 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num [Plin]) (by norm_num [Plin])

/-- 4. En mol v 25 L pri 300 K in 600 K.
trditev: FIZ-SS-2/plinska-enacba#graf-tlak-raste
besedilo: »v aplikaciji pusti $V = 25\,\mathrm{L}$ in premakni temperaturo s $300\,\mathrm{K}$ na $600\,\mathrm{K}$. Tlak zraste z $99{,}72\,\mathrm{kPa}$ na $199{,}44\,\mathrm{kPa}$.« -/
theorem graf_raste (p q : ℝ) (h₁ : Plin p (25 * L) 1 Rm 300) (h₂ : Plin q (25 * L) 1 Rm 600) :
    p = 99.72 * kPa ∧ q = 199.44 * kPa := by
  norm_num [Plin, kPa, L, Rm] at *; constructor <;> linarith

example := graf_raste (99.72 * kPa) (199.44 * kPa) (by norm_num [Plin, kPa, L, Rm]) (by norm_num [Plin, kPa, L, Rm])

/-! ## Razlaga 5: združeni zakon in plinska enačba -/

/-- 5. Prvi korak pri stalni temperaturi (Boyle-Mariottov zakon) do vmesne prostornine.
trditev: FIZ-SS-2/plinska-enacba#prvi-korak
besedilo: »$$V' = \frac{p_1 V_1}{p_2}$$« -/
theorem prvi_korak (p₁ V₁ p₂ V' n R T₁ : ℝ) (hp : p₂ ≠ 0) (h₁ : Plin p₁ V₁ n R T₁) (h' : Plin p₂ V' n R T₁) :
    V' = p₁ * V₁ / p₂ := by
  rw [eq_div_iff hp]; linarith [boyle _ _ _ _ _ _ _ h₁ h']

example := prvi_korak 2 3 6 1 1 6 1 (by norm_num) (by norm_num [Plin]) (by norm_num [Plin])

/-- 5. Drugi korak pri stalnem tlaku p₂ od T₁ do T₂ (Gay-Lussacov zakon).
trditev: FIZ-SS-2/plinska-enacba#drugi-korak
besedilo: »$$\frac{V'}{T_1} = \frac{V_2}{T_2}$$« -/
theorem drugi_korak (p₂ V' V₂ n R T₁ T₂ : ℝ) (hp : p₂ ≠ 0) (hT₁ : T₁ ≠ 0) (hT₂ : T₂ ≠ 0) (h' : Plin p₂ V' n R T₁)
    (h₂ : Plin p₂ V₂ n R T₂) : V' / T₁ = V₂ / T₂ := gay_lussac p₂ V' V₂ n R T₁ T₂ hp hT₁ hT₂ h' h₂

example := drugi_korak 1 2 4 1 1 2 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num [Plin]) (by norm_num [Plin])

/-- 5. Izpeljava lekcije: samo iz Boyle-Mariottovega (prvi korak) in Gay-Lussacovega zakona (drugi korak), brez pV = nRT.
trditev: FIZ-SS-2/plinska-enacba#zdruzitev
besedilo: »$$\frac{p_1 V_1}{T_1} = \frac{p_2 V_2}{T_2}$$« -/
theorem zdruzitev (p₁ V₁ p₂ V₂ V' T₁ T₂ : ℝ) (hp : p₂ ≠ 0) (hb : p₁ * V₁ = p₂ * V')
    (hg : V' / T₁ = V₂ / T₂) : p₁ * V₁ / T₁ = p₂ * V₂ / T₂ := by
  have e : V' = p₁ * V₁ / p₂ := by rw [hb]; field_simp
  rw [e] at hg
  calc p₁ * V₁ / T₁ = p₂ * (p₁ * V₁ / p₂ / T₁) := by field_simp
    _ = p₂ * V₂ / T₂ := by rw [hg]; ring

example := zdruzitev 2 3 6 2 1 1 2 (by norm_num) (by norm_num) (by norm_num)

/-- 5. Stalnica za en mol je R; točka z drugega grafa.
trditev: FIZ-SS-2/plinska-enacba#stalnica
besedilo: »Preveri s točko z drugega grafa, ki je narisan s to vrednostjo: $\dfrac{100\,000\,\mathrm{Pa} \cdot 0{,}02269\,\mathrm{m^3}}{273\,\mathrm{K}} \approx 8{,}31\,\mathrm{J/K}$.« -/
theorem stalnica : (∀ p V T, T ≠ 0 → (Plin p V 1 Rm T ↔ p * V / T = 8.31)) ∧
    |(100000 : ℝ) * 0.02269 / 273 - 8.31| < 0.005 := by
  refine ⟨fun p V T hT => ?_, by norm_num [abs_lt]⟩
  rw [div_eq_iff hT, Plin, Rm, one_mul]

example := stalnica.1 8.31 1 1 (by norm_num)

/-- 5. Prostornina n enakih posod po en mol je pri istih p in T vsota prostornin (V(a + b) = V(a) + V(b)). Če je za en mol
pV = RT, je za n molov pV = nRT; za dva mola se prostornina podvoji.
trditev: FIZ-SS-2/plinska-enacba#mnozina
besedilo: »$p$ in $T$ ostaneta, prostornina se podvoji. Stalnica je torej sorazmerna z množino snovi $n$.« -/
theorem mnozina (p R T : ℝ) (V : ℕ → ℝ) (hV : ∀ a b, V (a + b) = V a + V b) (h : p * V 1 = R * T) :
    V 2 = 2 * V 1 ∧ ∀ n : ℕ, Plin p (V n) n R T := by
  refine ⟨by rw [hV 1 1]; ring, fun n => ?_⟩
  unfold Plin
  induction n with
  | zero => have := hV 0 0; simp at this; simp [this]
  | succ n ih => rw [hV, mul_add, ih, h]; push_cast; ring

example := mnozina 1 2 3 (fun n => 6 * n) (fun a b => by push_cast; ring) (by norm_num)

/-- 5. pV raste s T, s stalnim količnikom nR; dvojna temperatura pomeni dvojni pV.
trditev: FIZ-SS-2/plinska-enacba#sorazmerno-s-t
besedilo: »Zato se je ploščina pravokotnika na prvem grafu pri $600\,\mathrm{K}$ podvojila: $pV$ raste premo sorazmerno s $T$.« -/
theorem s_temperaturo (p V q W n R T : ℝ) (h₁ : Plin p V n R T) (h₂ : Plin q W n R (2 * T)) :
    p * V = (n * R) * T ∧ q * W = 2 * (p * V) := by
  unfold Plin at *; exact ⟨h₁, by linarith⟩

example := s_temperaturo 1 6 3 4 1 2 3 (by norm_num [Plin]) (by norm_num [Plin])

/-- 5. Masa n molov je m = nM, zato je n = m/M (M ≠ 0).
trditev: FIZ-SS-2/plinska-enacba#mnozina-iz-mase
besedilo: »$n = \dfrac{m}{M}$, kjer je $M$ molska masa« -/
theorem iz_mase (m n M : ℝ) (hM : M ≠ 0) : m = n * M ↔ n = m / M := by
  rw [eq_div_iff hM]; exact eq_comm

example := iz_mase 8 2 4 (by norm_num)

/-- Kilomoli: N molekul z maso m₀ tehta m = N·m₀, molska masa je M = N_A·m₀.
trditev: FIZ-SS-2/plinska-enacba#mnozina-iz-stevila
besedilo: »količina plina pa je $n = \dfrac{m}{M} = \dfrac{N}{N_A}$, kjer je $N$ število molekul« -/
theorem iz_stevila (m M N NA m₀ : ℝ) (h₀ : m₀ ≠ 0) (hm : m = N * m₀) (hM : M = NA * m₀) : m / M = N / NA := by
  rw [hm, hM, mul_div_mul_right _ _ h₀]

example := iz_stevila 6 4 3 2 2 (by norm_num) (by norm_num) (by norm_num)

/-- Kilomoli: n molov je n/1000 kilomolov, R na kilomol je 1000-kratnik.
trditev: FIZ-SS-2/plinska-enacba#kilomoli
besedilo: »V kilomolih je $n$ tisočkrat manjši, $R$ tisočkrat večji, zato je $nRT$ enak.« -/
theorem kilomoli : Rk = 1000 * Rm ∧ ∀ n T : ℝ, n / 1000 * Rk * T = n * Rm * T := by
  refine ⟨by norm_num [Rk, Rm], fun n T => ?_⟩
  rw [show Rk = 1000 * Rm by norm_num [Rk, Rm]]; ring

/-- En mol pri 300 K v molih.
trditev: FIZ-SS-2/plinska-enacba#en-mol
besedilo: »$$nRT = 1 \cdot 8{,}31 \cdot 300 = 2493\,\mathrm{J}$$« -/
theorem en_mol (p V : ℝ) (h : Plin p V 1 Rm 300) : p * V = 1 * 8.31 * 300 ∧ (1 : ℝ) * 8.31 * 300 = 2493 :=
  ⟨h, by norm_num⟩

example := en_mol 2493 1 (by norm_num [Plin, Rm])

/-- Isti plin v kilomolih.
trditev: FIZ-SS-2/plinska-enacba#en-mol-v-kilomolih
besedilo: »$$nRT = 0{,}001 \cdot 8310 \cdot 300 = 2493\,\mathrm{J}$$« -/
theorem en_mol_k (p V : ℝ) (h : Plin p V 0.001 Rk 300) : p * V = 0.001 * 8310 * 300 ∧ (0.001 : ℝ) * 8310 * 300 = 2493 := by
  norm_num [Plin, Rk] at *; exact h

example := en_mol_k 2493 1 (by norm_num [Plin, Rk])

/-- Premisli: plina z različnima molskima masama, enako molov (m₁/M₁ = m₂/M₂), isti p in T; helij 4 g in kisik 32 g.
trditev: FIZ-SS-2/plinska-enacba#enaki-prostornini
besedilo: »Prostornini sta enaki. V enačbi $pV = nRT$ ni molske mase: šteje le število molekul, ne njihova masa.« -/
theorem enaki_prostornini (p V₁ V₂ m₁ M₁ m₂ M₂ R T : ℝ) (hp : p ≠ 0) (hn : m₁ / M₁ = m₂ / M₂)
    (h₁ : Plin p V₁ (m₁ / M₁) R T) (h₂ : Plin p V₂ (m₂ / M₂) R T) : V₁ = V₂ ∧ (4 / 4 : ℝ) = 32 / 32 := by
  rw [hn] at h₁
  exact ⟨mul_left_cancel₀ hp (h₁.trans h₂.symm), by norm_num⟩

example := enaki_prostornini 1 1 1 4 4 32 32 1 1 (by norm_num) (by norm_num) (by norm_num [Plin]) (by norm_num [Plin])

/-! ## Rešeni primeri -/

/-- Primer 1, korak 1.
trditev: FIZ-SS-2/plinska-enacba#mehurcek-izrazimo
besedilo: »Izrazimo $V_2 = V_1 \dfrac{p_1}{p_2}$.« -/
theorem mehurcek_izrazimo (p₁ V₁ p₂ V₂ : ℝ) (hp : p₂ ≠ 0) : p₁ * V₁ = p₂ * V₂ ↔ V₂ = V₁ * (p₁ / p₂) := by
  field_simp; constructor <;> intro h <;> linarith

example := mehurcek_izrazimo 3 2 1 6 (by norm_num)

/-- Primer 1, korak 3 (prostornina v cm³ = 10⁻⁶ m³).
trditev: FIZ-SS-2/plinska-enacba#mehurcek
besedilo: »$V_2 = 2\,\mathrm{cm^3} \cdot \dfrac{300\,\mathrm{kPa}}{100\,\mathrm{kPa}} = 6\,\mathrm{cm^3}$.« -/
theorem mehurcek (V₂ n R T : ℝ) (h₁ : Plin (300 * kPa) (2 / 10 ^ 6) n R T) (h₂ : Plin (100 * kPa) V₂ n R T) :
    V₂ = 2 / 10 ^ 6 * (300 * kPa / (100 * kPa)) ∧ V₂ = 6 / 10 ^ 6 := by
  norm_num [Plin, kPa] at *; linarith

example := mehurcek (6 / 10 ^ 6) 0.6 1 1 (by norm_num [Plin, kPa]) (by norm_num [Plin, kPa])

/-- Primer 1, odgovor.
trditev: FIZ-SS-2/plinska-enacba#mehurcek-trikrat
besedilo: »se med dviganjem napihne na $6\,\mathrm{cm^3}$, torej na trikratno prostornino.« -/
theorem mehurcek_trikrat (V₁ V₂ n R T : ℝ) (h₁ : Plin (300 * kPa) V₁ n R T) (h₂ : Plin (100 * kPa) V₂ n R T) :
    V₂ = 3 * V₁ ∧ (V₁ = 2 / 10 ^ 6 → V₂ = 6 / 10 ^ 6) := by
  norm_num [Plin, kPa] at *
  have : V₂ = 3 * V₁ := by linarith
  exact ⟨this, fun h => by rw [this, h]; norm_num⟩

example := (mehurcek_trikrat (2 / 10 ^ 6) (6 / 10 ^ 6) 0.6 1 1 (by norm_num [Plin, kPa]) (by norm_num [Plin, kPa])).2 rfl

/-- Primer 2, korak 1: nadtlak je razlika do zunanjega tlaka 1,0 bar.
trditev: FIZ-SS-2/plinska-enacba#guma-tlaka
besedilo: »nadtlaku prištejemo zunanji tlak: $p_1 = 3{,}2\,\mathrm{bar}$, $p_2 = 3{,}5\,\mathrm{bar}$.« -/
theorem guma_tlaka (p₁ p₂ : ℝ) (h₁ : p₁ - 1.0 * bar = 2.2 * bar) (h₂ : p₂ - 1.0 * bar = 2.5 * bar) :
    p₁ = 3.2 * bar ∧ p₂ = 3.5 * bar := by
  norm_num at *; constructor <;> linarith

example := guma_tlaka (3.2 * bar) (3.5 * bar) (by norm_num [bar]) (by norm_num [bar])

/-- Primer 2, korak 2.
trditev: FIZ-SS-2/plinska-enacba#guma-temperatura
besedilo: »Temperatura v kelvinih, ker sorazmernost velja le zanje: $T_1 = 283\,\mathrm{K}$.« -/
theorem guma_temperatura : K 10 = 283 := by norm_num [K]

/-- Primer 2, korak 3: stalna prostornina.
trditev: FIZ-SS-2/plinska-enacba#guma-racun
besedilo: »Izrazimo $T_2 = T_1 \dfrac{p_2}{p_1} = 283\,\mathrm{K} \cdot \dfrac{3{,}5\,\mathrm{bar}}{3{,}2\,\mathrm{bar}} \approx 309{,}5\,\mathrm{K}$. Tlaka smeta ostati v barih, ker nastopata kot razmerje.« -/
theorem guma (T₂ V n R : ℝ) (hV : V ≠ 0) (h₁ : Plin (3.2 * bar) V n R 283) (h₂ : Plin (3.5 * bar) V n R T₂) :
    T₂ = 283 * (3.5 * bar / (3.2 * bar)) ∧ |T₂ - 309.5| < 0.05 := by
  have e := t2 h₁ h₂ hV (by norm_num [bar]) (by norm_num)
  exact ⟨e, by rw [e]; norm_num [bar, abs_lt]⟩

example := guma (283 * (3.5 / 3.2)) 283 (3.2 * bar) 1 (by norm_num) (by norm_num [Plin, bar]) (by norm_num [Plin, bar])

/-- Primer 2, korak 4.
trditev: FIZ-SS-2/plinska-enacba#guma-v-celzije
besedilo: »Nazaj v stopinje Celzija: $309{,}5\,\mathrm{K}$ je $36{,}5\,^\circ\mathrm{C}$, torej približno $37\,^\circ\mathrm{C}$.« -/
theorem guma_celzij : (∀ t, K t = 309.5 ↔ t = 36.5) ∧ |(36.5 : ℝ) - 37| ≤ 0.5 := by
  refine ⟨fun t => ?_, by norm_num [abs_le]⟩
  unfold K; constructor <;> intro h <;> linarith

/-- Primer 2, odgovor: točna temperatura zaokroži na 37 °C; napaka 0,1 bar pri končnem tlaku spremeni T₂ za 9 K (na 1 K).
trditev: FIZ-SS-2/plinska-enacba#guma-odgovor
besedilo: »zrak v gumi se je segrel na približno $37\,^\circ\mathrm{C}$. Odčitek na $0{,}1\,\mathrm{bar}$ natančno pomeni približno $\pm 9\,^\circ\mathrm{C}$« -/
theorem guma_odgovor (t₂ t₃ V n R : ℝ) (hV : V ≠ 0) (h₁ : Plin (3.2 * bar) V n R (K 10)) (h₂ : Plin (3.5 * bar) V n R (K t₂))
    (h₃ : Plin (3.6 * bar) V n R (K t₃)) : |t₂ - 37| < 0.5 ∧ |t₃ - t₂ - 9| < 0.5 := by
  have e := t2 h₁ h₂ hV (by norm_num [bar]) (by norm_num [K])
  have e' := t2 h₁ h₃ hV (by norm_num [bar]) (by norm_num [K])
  norm_num [K, bar] at e e'
  rw [abs_lt, abs_lt]; refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith

example := guma_odgovor (283 * (3.5 / 3.2) - 273) (283 * (3.6 / 3.2) - 273) 283 (3.2 * bar) 1 (by norm_num)
  (by norm_num [Plin, bar, K]) (by norm_num [Plin, bar, K]) (by norm_num [Plin, bar, K])

/-- Primer 3, korak 1.
trditev: FIZ-SS-2/plinska-enacba#balon-temperaturi
besedilo: »Temperaturi v kelvinih: $T_1 = 288\,\mathrm{K}$, $T_2 = 223\,\mathrm{K}$.« -/
theorem balon_temperaturi : K 15 = 288 ∧ K (-50) = 223 := by norm_num [K]

/-- Primer 3, korak 2.
trditev: FIZ-SS-2/plinska-enacba#balon-mnozina
besedilo: »Iz plinske enačbe izrazimo $n = \dfrac{p_1 V_1}{R T_1}$. Vstavimo osnovne enote, tlak v paskalih: $n = \dfrac{100\,000 \cdot 2}{8{,}31 \cdot 288}\,\mathrm{mol} \approx 83{,}6\,\mathrm{mol}$. Ocena na pamet: mol plina pri sobnih pogojih zavzame okoli $24\,\mathrm{L}$, $2000 : 24 \approx 83$.« -/
theorem balon_mnozina : (∀ p₁ V₁ n R T₁ : ℝ, R ≠ 0 → T₁ ≠ 0 → (Plin p₁ V₁ n R T₁ ↔ n = p₁ * V₁ / (R * T₁))) ∧
    (∀ n, Plin (100 * kPa) 2 n Rm (K 15) → n = 100000 * 2 / (8.31 * 288) ∧ |n - 83.6| < 0.05) ∧
      |(2000 / 24 : ℝ) - 83| < 0.5 := by
  refine ⟨fun _ _ _ _ _ hR hT => mno hR hT, fun n h => ?_, by norm_num [abs_lt]⟩
  have e := (mno (by norm_num [Rm]) (by norm_num [K])).1 h
  norm_num [kPa, Rm, K] at e ⊢
  rw [e]; norm_num [abs_lt]

example := balon_mnozina.1 1 1 1 1 1 (by norm_num) (by norm_num)
example := balon_mnozina.2.1 (100000 * 2 / (8.31 * 288)) (by norm_num [Plin, kPa, Rm, K])

/-- Primer 3, korak 3: masa z zaokroženo in s točno množino.
trditev: FIZ-SS-2/plinska-enacba#balon-masa
besedilo: »$m = 83{,}6\,\mathrm{mol} \cdot 0{,}004\,\mathrm{kg/mol} \approx 0{,}33\,\mathrm{kg}$« -/
theorem balon_masa (n : ℝ) (h : Plin (100 * kPa) 2 n Rm (K 15)) :
    |(83.6 : ℝ) * 0.004 - 0.33| < 0.005 ∧ |n * 0.004 - 0.33| < 0.005 := by
  rw [(balon_mnozina.2.1 n h).1]; norm_num [abs_lt]

example := balon_masa (100000 * 2 / (8.31 * 288)) (by norm_num [Plin, kPa, Rm, K])

/-- Primer 3, korak 4: isto v kilomolih.
trditev: FIZ-SS-2/plinska-enacba#balon-kilomoli
besedilo: »Isto s prilogo v kilomolih: $R = 8{,}31 \cdot 10^3\,\mathrm{J/(kmol\,K)}$ da $n \approx 0{,}0836\,\mathrm{kmol}$ (spet $83{,}6\,\mathrm{mol}$), z $M = 4\,\mathrm{kg/kmol}$ pa $m = nM \approx 0{,}33\,\mathrm{kg}$.« -/
theorem balon_kilomoli (n : ℝ) (h : Plin (100 * kPa) 2 n Rk (K 15)) :
    |n - 0.0836| < 0.00005 ∧ |1000 * n - 83.6| < 0.05 ∧ |n * 4 - 0.33| < 0.005 := by
  have e := (mno (by norm_num [Rk]) (by norm_num [K])).1 h
  rw [e]; norm_num [kPa, Rk, K, abs_lt]

example := balon_kilomoli (100000 * 2 / (8310 * 288)) (by norm_num [Plin, kPa, Rk, K])

/-- Primer 3, korak 5.
trditev: FIZ-SS-2/plinska-enacba#balon-prostornina
besedilo: »vzamemo združeni zakon in izrazimo $V_2 = V_1 \dfrac{p_1}{p_2} \dfrac{T_2}{T_1}$. Vstavimo: $V_2 = 2\,\mathrm{m^3} \cdot \dfrac{100}{26} \cdot \dfrac{223}{288} \approx 5{,}96\,\mathrm{m^3}$.« -/
theorem balon_prostornina : (∀ p₁ V₁ p₂ V₂ T₁ T₂ : ℝ, p₂ ≠ 0 → T₁ ≠ 0 → T₂ ≠ 0 →
      (p₁ * V₁ / T₁ = p₂ * V₂ / T₂ ↔ V₂ = V₁ * (p₁ / p₂) * (T₂ / T₁))) ∧
    ∀ V₂ n R, Plin (100 * kPa) 2 n R (K 15) → Plin (26 * kPa) V₂ n R (K (-50)) →
      V₂ = 2 * (100 / 26) * (223 / 288) ∧ |V₂ - 5.96| < 0.005 := by
  refine ⟨fun p₁ V₁ p₂ V₂ T₁ T₂ hp h₁ h₂ => ?_, fun V₂ n R h₁ h₂ => ?_⟩
  · field_simp; constructor <;> intro h <;> linarith
  · have e := v2 h₁ h₂ (by norm_num [kPa]) (by norm_num [K])
    norm_num [kPa, K] at e ⊢
    rw [e]; norm_num [abs_lt]

example := balon_prostornina.1 1 1 1 1 1 1 (by norm_num) (by norm_num) (by norm_num)
example := balon_prostornina.2 (2 * (100 / 26) * (223 / 288)) (200000 / 288) 1 (by norm_num [Plin, kPa, K])
  (by norm_num [Plin, kPa, K])

/-- Primer 3, korak 6: 26/100 je malo več kot četrtina; razmerje temperatur je pod 1.
trditev: FIZ-SS-2/plinska-enacba#balon-smiselnost
besedilo: »Preverimo smiselnost: tlak pade skoraj na četrtino (balon se napihne), mraz ga nekoliko skrči, zato je rezultat manjši od štirikratne prostornine.« -/
theorem balon_smiselnost (V₁ V₂ n R : ℝ) (hV : 0 < V₁) (h₁ : Plin (100 * kPa) V₁ n R (K 15))
    (h₂ : Plin (26 * kPa) V₂ n R (K (-50))) : 1 / 4 < 26 * kPa / (100 * kPa) ∧ 26 * kPa / (100 * kPa) < 0.27 ∧
      K (-50) / K 15 < 1 ∧ V₁ < V₂ ∧ V₂ < 4 * V₁ := by
  have e := v2 h₁ h₂ (by norm_num [kPa]) (by norm_num [K])
  norm_num [kPa, K] at e ⊢
  constructor <;> linarith

example := balon_smiselnost 2 (2 * (100 / 26) * (223 / 288)) (200000 / 288) 1 (by norm_num) (by norm_num [Plin, kPa, K])
  (by norm_num [Plin, kPa, K])

/-- Primer 3, odgovor.
trditev: FIZ-SS-2/plinska-enacba#balon-odgovor
besedilo: »v balonu je približno $84\,\mathrm{mol}$ oziroma $0{,}33\,\mathrm{kg}$ helija; na višini $10\,\mathrm{km}$ ima prostornino približno $6\,\mathrm{m^3}$.« -/
theorem balon_odgovor (n V₂ : ℝ) (h₁ : Plin (100 * kPa) 2 n Rm (K 15)) (h₂ : Plin (26 * kPa) V₂ n Rm (K (-50))) :
    |n - 84| < 0.5 ∧ |n * 0.004 - 0.33| < 0.005 ∧ |V₂ - 6| < 0.5 := by
  rw [(balon_mnozina.2.1 n h₁).1, (balon_prostornina.2 V₂ n Rm h₁ h₂).1]; norm_num [abs_lt]

example := balon_odgovor (100000 * 2 / (8.31 * 288)) (2 * (100 / 26) * (223 / 288)) (by norm_num [Plin, kPa, Rm, K])
  (by norm_num [Plin, kPa, Rm, K])

/-- Premera krogel s prostornino 2 m³ in 6 m³ (V = πd³/6).
trditev: FIZ-SS-2/plinska-enacba#balon-premera
besedilo: »prostornina se potroji, premer zraste le z $1{,}56\,\mathrm{m}$ na $2{,}25\,\mathrm{m}$.« -/
theorem balon_premera (d D : ℝ) (h₁ : Real.pi * d ^ 3 / 6 = 2) (h₂ : Real.pi * D ^ 3 / 6 = 6) :
    (6 : ℝ) = 3 * 2 ∧ |d - 1.56| < 0.005 ∧ |D - 2.25| < 0.005 := by
  have hp := Real.pi_gt_d4
  have hq := Real.pi_lt_d4
  have h0 := Real.pi_pos
  have mj : ∀ x a : ℝ, 0 ≤ a → a ^ 3 < x ^ 3 → a < x := fun x a ha h => by
    by_contra hc
    exact absurd h (not_lt.2 (Odd.pow_le_pow (by decide : Odd 3) |>.2 (not_lt.1 hc)))
  have mv : ∀ x a : ℝ, x ^ 3 < a ^ 3 → x < a := fun x a h => by
    by_contra hc
    exact absurd h (not_lt.2 (Odd.pow_le_pow (by decide : Odd 3) |>.2 (not_lt.1 hc)))
  refine ⟨by norm_num, abs_lt.2 ⟨?_, ?_⟩, abs_lt.2 ⟨?_, ?_⟩⟩
  · have := mj d 1.555 (by norm_num) (by norm_num at *; nlinarith); linarith
  · have := mv d 1.565 (by norm_num at *; nlinarith); linarith
  · have := mj D 2.245 (by norm_num) (by norm_num at *; nlinarith); linarith
  · have := mv D 2.255 (by norm_num at *; nlinarith); linarith

/-- Kocka in tretji koren: priča za krogli.
pomozno -/
theorem krogla (V : ℝ) (hV : 0 ≤ V) : Real.pi * ((6 * V / Real.pi) ^ (1 / 3 : ℝ)) ^ 3 / 6 = V := by
  have h : 0 ≤ 6 * V / Real.pi := by positivity
  rw [← Real.rpow_natCast, ← Real.rpow_mul h]
  have := Real.pi_pos.ne'
  norm_num; field_simp

example := balon_premera _ _ (krogla 2 (by norm_num)) (krogla 6 (by norm_num))

/-- Primer 4, korak 1.
trditev: FIZ-SS-2/plinska-enacba#zdaj-ti-temperaturi
besedilo: »Temperaturi v kelvinih: $T_1 = 275\,\mathrm{K}$, $T_2 = 295\,\mathrm{K}$.« -/
theorem zdaj_ti_temperaturi : K 2 = 275 ∧ K 22 = 295 := by norm_num [K]

/-- Primer 4, korak 2: za vsaki stanji iste količine plina.
trditev: FIZ-SS-2/plinska-enacba#zdaj-ti-izrazimo
besedilo: »Izrazimo $V_2 = V_1 \dfrac{p_1}{p_2} \dfrac{T_2}{T_1}$.« -/
theorem zdaj_ti_izrazimo (p₁ V₁ p₂ V₂ n R T₁ T₂ : ℝ) (hp : p₂ ≠ 0) (hT : T₁ ≠ 0) (h₁ : Plin p₁ V₁ n R T₁)
    (h₂ : Plin p₂ V₂ n R T₂) : V₂ = V₁ * (p₁ / p₂) * (T₂ / T₁) := v2 h₁ h₂ hp hT

example := zdaj_ti_izrazimo 1 1 1 1 1 1 1 1 (by norm_num) (by norm_num) (by norm_num [Plin]) (by norm_num [Plin])

/-- Primer 4, izid in primerjava z računom brez spremembe temperature.
trditev: FIZ-SS-2/plinska-enacba#zdaj-ti-izid
besedilo: »$V_2 = 0{,}5\,\mathrm{L} \cdot \dfrac{75}{98} \cdot \dfrac{295}{275} \approx 0{,}41\,\mathrm{L}$. Večja je« -/
theorem zdaj_ti (V₂ n R : ℝ) (h₁ : Plin (75 * kPa) (0.5 * L) n R (K 2)) (h₂ : Plin (98 * kPa) V₂ n R (K 22)) :
    V₂ = 0.5 * L * (75 / 98) * (295 / 275) ∧ |V₂ / L - 0.41| < 0.005 ∧ 0.5 * L * (75 / 98) < V₂ := by
  have e := v2 h₁ h₂ (by norm_num [kPa]) (by norm_num [K])
  norm_num [kPa, K, L] at e ⊢
  rw [e]; norm_num [abs_lt]

example := zdaj_ti (0.5 * L * (75 / 98) * (295 / 275)) (37.5 / 275) 1 (by norm_num [Plin, kPa, K, L])
  (by norm_num [Plin, kPa, K, L])

/-! ## Pogoste napake -/

/-- Napaka: 20 namesto 293; pri 0 °C je Celzijeva vrednost nič, absolutna pa ne.
trditev: FIZ-SS-2/plinska-enacba#napaka-celzij
besedilo: »Dijak vstavi $t = 20$ namesto $T = 293\,\mathrm{K}$. Plinski zakoni pa veljajo za absolutno temperaturo; pri $0\,^\circ\mathrm{C}$ bi s Celzijem delil z nič.« -/
theorem napaka_celzij : K 20 = 293 ∧ (20 : ℝ) ≠ 293 ∧ (∀ t, t = 0 → K t = 273 ∧ K t ≠ 0) := by
  refine ⟨by norm_num [K], by norm_num, ?_⟩
  rintro t rfl; norm_num [K]

example := napaka_celzij.2.2 0 rfl

/-- Napaka: samo kPa da n/1000, samo litri 1000n, oboje skupaj pravo množino; 1 kPa · 1 L = 1 Pa·m³ (v SI).
trditev: FIZ-SS-2/plinska-enacba#napaka-enote
besedilo: »Kdor vstavi samo kPa ali samo litre, dobi $1000$-krat napačen rezultat. Par kPa in L skupaj se izide, ker je $1\,\mathrm{kPa \cdot L} = 1\,\mathrm{J}$« -/
theorem napaka_enote (p V n R T : ℝ) (hR : R ≠ 0) (hT : T ≠ 0) (h : Plin p V n R T) :
    p / kPa * V / (R * T) = n / 1000 ∧ p * (V / L) / (R * T) = 1000 * n ∧ p / kPa * (V / L) / (R * T) = n ∧
      1 * kPa * (1 * L) = 1 := by
  unfold Plin at h
  refine ⟨?_, ?_, ?_, by norm_num [kPa, L]⟩ <;> simp only [kPa, L] <;> field_simp <;> linarith

example := napaka_enote 6 1 1 2 3 (by norm_num) (by norm_num) (by norm_num [Plin])

/-- V razmerjih smeta tlak in prostornina ostati v poljubnih enotah a, b ≠ 0.
trditev: FIZ-SS-2/plinska-enacba#enote-se-krajsajo
besedilo: »V razmerjih ($p_1 V_1 = p_2 V_2$) enote smeš obdržati, ker se pokrajšajo.« -/
theorem enote_krajsajo (a b p₁ V₁ p₂ V₂ : ℝ) (ha : a ≠ 0) (hb : b ≠ 0) :
    (a * p₁) * (b * V₁) = (a * p₂) * (b * V₂) ↔ p₁ * V₁ = p₂ * V₂ := by
  have e : ∀ x y, (a * x) * (b * y) = (a * b) * (x * y) := fun x y => by ring
  rw [e, e, mul_right_inj' (mul_ne_zero ha hb)]

example := enote_krajsajo 1000 2 1 6 2 3 (by norm_num) (by norm_num)

/-- Napaka: masa m = (pV/(RT))·M z R za mol in M na kilomol je 1000-krat prevelika.
trditev: FIZ-SS-2/plinska-enacba#napaka-kilomoli
besedilo: »$M$ v kg/kmol skupaj z $R = 8{,}31\,\mathrm{J/(mol\,K)}$ da $1000$-krat napačen rezultat.« -/
theorem napaka_kilomoli (p V M T : ℝ) : p * V / (Rm * T) * M = 1000 * (p * V / (Rk * T) * M) := by
  rw [show Rk = 1000 * Rm by norm_num [Rk, Rm], show 1000 * Rm * T = 1000 * (Rm * T) by ring, ← div_div (p * V) 1000,
    div_right_comm]
  ring

/-- Napaka »večji tlak, večja prostornina«: pri isti temperaturi polovični tlak da dvojno prostornino.
trditev: FIZ-SS-2/plinska-enacba#polovicni-tlak
besedilo: »Pri stalni temperaturi sta obratno sorazmerna: če tlak pade na polovico, se prostornina podvoji.« -/
theorem polovicni_tlak (p V W n R T : ℝ) (hp : p ≠ 0) (h₁ : Plin p V n R T) (h₂ : Plin (p / 2) W n R T) :
    p * V = p / 2 * W ∧ W = 2 * V := by
  have h : p * V = p / 2 * W := h₁.trans h₂.symm
  exact ⟨h, mul_left_cancel₀ hp (by linarith)⟩

example := polovicni_tlak 2 3 6 1 1 6 (by norm_num) (by norm_num [Plin]) (by norm_num [Plin])

/-- Napaka: Primer 2 z nadtlakoma 2,2 in 2,5 bar.
trditev: FIZ-SS-2/plinska-enacba#napaka-nadtlak
besedilo: »v Primeru 2 bi z nadtlakoma dobil $49\,^\circ\mathrm{C}$ namesto $37\,^\circ\mathrm{C}$.« -/
theorem napaka_nadtlak : |K 10 * (2.5 / 2.2) - 273 - 49| < 0.5 ∧ |K 10 * (3.5 / 3.2) - 273 - 37| < 0.5 := by
  norm_num [K, abs_lt]

/-! ## Povzetek in dodatek -/

/-- Povzetek: plinska enačba z n = m/M je enakovredna m = pVM/(RT).
trditev: FIZ-SS-2/plinska-enacba#povzetek-enacba
besedilo: »Plinska enačba: $pV = nRT$, $R = 8{,}31\,\mathrm{J/(mol\,K)}$, $n = \dfrac{m}{M}$« -/
theorem povzetek_enacba (p V m M T : ℝ) (hM : M ≠ 0) (hT : T ≠ 0) :
    Plin p V (m / M) Rm T ↔ m = p * V * M / (Rm * T) := by
  have hR : Rm ≠ 0 := by norm_num [Rm]
  rw [mno hR hT, div_eq_iff hM, div_mul_eq_mul_div]

example := povzetek_enacba 8.31 1 1 1 1 (by norm_num) (by norm_num)

/-- Povzetek: vrednosti konstant na kilomol so 1000-kratniki vrednosti na mol.
trditev: FIZ-SS-2/plinska-enacba#povzetek-kilomol
besedilo: »$R = 8{,}31 \cdot 10^3\,\mathrm{J/(kmol\,K)}$, $N_A = 6{,}02 \cdot 10^{26}\,\mathrm{kmol^{-1}}$« -/
theorem povzetek_kilomol : Rk = 8.31 * 10 ^ 3 ∧ Rk = 1000 * 8.31 ∧ (6.02 * 10 ^ 26 : ℝ) = 1000 * (6.02 * 10 ^ 23) := by
  norm_num [Rk]

/-- Povzetek: združeni zakon iz pV = nRT; stalnica je nR.
trditev: FIZ-SS-2/plinska-enacba#povzetek-zdruzeni
besedilo: »Za dano količino plina je $\dfrac{pV}{T}$ stalen: $\dfrac{p_1 V_1}{T_1} = \dfrac{p_2 V_2}{T_2}$.« -/
theorem povzetek_zdruzeni (p₁ V₁ p₂ V₂ n R T₁ T₂ : ℝ) (hT₁ : T₁ ≠ 0) (hT₂ : T₂ ≠ 0) (h₁ : Plin p₁ V₁ n R T₁)
    (h₂ : Plin p₂ V₂ n R T₂) : p₁ * V₁ / T₁ = n * R ∧ p₁ * V₁ / T₁ = p₂ * V₂ / T₂ := by
  have e₁ : p₁ * V₁ / T₁ = n * R := by rw [div_eq_iff hT₁]; exact h₁
  have e₂ : p₂ * V₂ / T₂ = n * R := by rw [div_eq_iff hT₂]; exact h₂
  exact ⟨e₁, e₁.trans e₂.symm⟩

example := povzetek_zdruzeni 1 6 2 6 1 2 3 6 (by norm_num) (by norm_num) (by norm_num [Plin]) (by norm_num [Plin])

/-- Povzetek: posebni primeri združenega zakona pri T₁ = T₂, p₁ = p₂ in V₁ = V₂.
trditev: FIZ-SS-2/plinska-enacba#posebni-primeri
besedilo: »Posebni primeri: izotermna ($pV$ stalen, Boyle-Mariottov zakon), izobarna ($V/T$ stalen, Gay-Lussacov zakon), izohorna ($p/T$ stalen, Amontonsov zakon).« -/
theorem posebni (p V q W T S : ℝ) (hT : T ≠ 0) (hp : p ≠ 0) (hV : V ≠ 0) :
    (p * V / T = q * W / T → p * V = q * W) ∧ (p * V / T = p * W / S → V / T = W / S) ∧
      (p * V / T = q * V / S → p / T = q / S) := by
  refine ⟨fun h => (div_left_inj₀ hT).1 h, fun h => ?_, fun h => ?_⟩
  · rw [mul_div_assoc, mul_div_assoc] at h; exact mul_left_cancel₀ hp h
  · rw [mul_div_right_comm, mul_div_right_comm] at h; exact mul_right_cancel₀ hV h

example := (posebni 2 3 6 1 1 1 (by norm_num) (by norm_num) (by norm_num)).1 (by norm_num)
example := (posebni 2 3 6 6 1 2 (by norm_num) (by norm_num) (by norm_num)).2.1 (by norm_num)
example := (posebni 2 3 4 6 1 2 (by norm_num) (by norm_num) (by norm_num)).2.2 (by norm_num)

/-- Analogija: polovična prostornina, dvojni tlak.
trditev: FIZ-SS-2/plinska-enacba#analogija-polovica
besedilo: »prostornina na polovico, tlak dvakrat večji.« -/
theorem analogija_polovica (p q V n R T : ℝ) (hV : V ≠ 0) (h₁ : Plin p V n R T) (h₂ : Plin q (V / 2) n R T) :
    q = 2 * p := by
  have h : p * V = q * (V / 2) := h₁.trans h₂.symm
  exact mul_right_cancel₀ hV (by linarith)

example := analogija_polovica 1 2 2 1 1 2 (by norm_num) (by norm_num [Plin]) (by norm_num [Plin])

/-- Analogija: 40 namesto 20 delcev pomeni dvojni n in v isti posodi pri isti T dvojni tlak.
trditev: FIZ-SS-2/plinska-enacba#analogija-vec-zogic
besedilo: »S $40$ žogicami je udarcev dvakrat več. To je $n$ v enačbi $pV = nRT$.« -/
theorem analogija_vec (p q V c R T : ℝ) (hV : V ≠ 0) (h₁ : Plin p V (20 * c) R T) (h₂ : Plin q V (40 * c) R T) :
    q = 2 * p := by
  unfold Plin at *; exact mul_right_cancel₀ hV (by linarith)

example := analogija_vec 20 40 1 1 1 1 (by norm_num) (by norm_num [Plin]) (by norm_num [Plin])

/-- Zapis s številom molekul N = nN_A: pV = Nk_BT pri vseh n in T velja natanko tedaj, ko je R = N_A k_B; zapisane
vrednosti se ujemajo na 0,005.
trditev: FIZ-SS-2/plinska-enacba#boltzmann
besedilo: »Plinsko enačbo lahko zapišemo s številom molekul $N$: $pV = N k_B T$, kjer je $k_B = 1{,}38 \cdot 10^{-23}\,\mathrm{J/K}$ Boltzmannova konstanta. Ker je v molu $N_A = 6{,}02 \cdot 10^{23}$ molekul (na prilogi $6{,}02 \cdot 10^{26}\,\mathrm{kmol^{-1}}$), velja $R = N_A k_B$.« -/
theorem boltzmann (R NA k : ℝ) : ((∀ p V n T : ℝ, Plin p V n R T ↔ p * V = (n * NA) * k * T) ↔ R = NA * k) ∧
    |(6.02 * 10 ^ 23 * (1.38 * 10 ^ (-23 : ℤ)) : ℝ) - 8.31| < 0.005 := by
  refine ⟨⟨fun h => ?_, ?_⟩, by norm_num [abs_lt]⟩
  · have := (h R 1 1 1).1 (by simp [Plin]); linarith
  · rintro rfl p V n T; unfold Plin; rw [show n * (NA * k) * T = n * NA * k * T by ring]

/-! ## Preveri se -/

/-- Kviz 1, točka A.
trditev: FIZ-SS-2/plinska-enacba#kviz-a
besedilo: »Produkt je $1 \cdot 400 = 400\,\mathrm{kPa\,L}$, enako kot pri dveh drugih.« -/
theorem kviz_a : (1 : ℝ) * 400 = 400 ∧ (4 : ℝ) * 100 = 1 * 400 ∧ (8 : ℝ) * 50 = 1 * 400 := by norm_num

/-- Kviz 1, točka C v primerjavi z A.
trditev: FIZ-SS-2/plinska-enacba#kviz-c
besedilo: »Prostornina je štirikrat večja kot pri A, tlak pa štirikrat manjši. Tako mora biti: $4 \cdot 100 = 400\,\mathrm{kPa\,L}$.« -/
theorem kviz_c : (4 : ℝ) = 4 * 1 ∧ (100 : ℝ) = 400 / 4 ∧ (4 : ℝ) * 100 = 400 := by norm_num

/-- Kviz 1, točka D.
trditev: FIZ-SS-2/plinska-enacba#kviz-d
besedilo: »$8 \cdot 50 = 400\,\mathrm{kPa\,L}$.« -/
theorem kviz_d : (8 : ℝ) * 50 = 400 := by norm_num

/-- Kviz 1: izoterma skozi A (1 L, 400 kPa) vsebuje C in D, B pa ne.
trditev: FIZ-SS-2/plinska-enacba#kviz-izoterma
besedilo: »Pri stalni temperaturi je $pV$ stalen. Točke A, C in D dajo $400\,\mathrm{kPa\,L}$, točka B pa $2 \cdot 300 = 600\,\mathrm{kPa\,L}$. Ni dovolj, da tlak pada, ko prostornina raste.« -/
theorem kviz_izoterma (n R T : ℝ) (hA : Plin (400 * kPa) (1 * L) n R T) :
    (∀ p V, Plin (p * kPa) (V * L) n R T ↔ p * V = 400) ∧ Plin (100 * kPa) (4 * L) n R T ∧ Plin (50 * kPa) (8 * L) n R T ∧
      ¬ Plin (300 * kPa) (2 * L) n R T ∧ (2 : ℝ) * 300 = 600 := by
  norm_num [Plin, kPa, L] at *
  refine ⟨fun p V => ?_, hA, by rw [← hA]; norm_num⟩
  rw [← hA]; constructor <;> intro h <;> linarith

example := kviz_izoterma 400 1 1 (by norm_num [Plin, kPa, L])

/-- Kviz 2, napaka z litri.
trditev: FIZ-SS-2/plinska-enacba#kviz-litri
besedilo: »Prostornino si vstavil v litrih. Ob tlaku v Pa mora biti v $\mathrm{m^3}$: $20\,\mathrm{L} = 0{,}020\,\mathrm{m^3}$.« -/
theorem kviz_litri : 20 * L = 0.020 ∧ |(100000 * 20 / (8.31 * 300) : ℝ) - 802| < 0.5 ∧
    |(100000 * 0.020 / (8.31 * 300) : ℝ) - 0.80| < 0.005 := by norm_num [L, abs_lt]

/-- Kviz 2, napaka s kPa: dobi 0,0008 namesto 0,80.
trditev: FIZ-SS-2/plinska-enacba#kviz-kpa
besedilo: »Tlak si vstavil v kPa, prostornino pa v $\mathrm{m^3}$. Z $R = 8{,}31\,\mathrm{J/(mol\,K)}$ mora biti tlak v Pa.« -/
theorem kviz_kpa : |(100 * 0.020 / (8.31 * 300) : ℝ) - 0.0008| < 0.00005 ∧
    |(100 * kPa * 0.020 / (8.31 * 300) : ℝ) - 0.80| < 0.005 := by norm_num [kPa, abs_lt]

/-- Kviz 2, obratna vrednost.
trditev: FIZ-SS-2/plinska-enacba#kviz-obratno
besedilo: »Izračunal si $\dfrac{RT}{pV}$, obratno vrednost. Iz $pV = nRT$ sledi $n = \dfrac{pV}{RT}$.« -/
theorem kviz_obratno : |(8.31 * 300 / (100000 * 0.020) : ℝ) - 1.25| < 0.005 ∧ (∀ p V R T : ℝ, R * T / (p * V) =
    (p * V / (R * T))⁻¹) ∧ ∀ p V n R T : ℝ, R ≠ 0 → T ≠ 0 → Plin p V n R T → n = p * V / (R * T) :=
  ⟨by norm_num [abs_lt], fun _ _ _ _ => (inv_div _ _).symm, fun _ _ _ _ _ hR hT h => (mno hR hT).1 h⟩

example := kviz_obratno.2.2 6 1 1 2 3 (by norm_num) (by norm_num) (by norm_num [Plin])

/-- Kviz 2: premica V = T/15 (v litrih); vsaka njena točka s T > 0 da isto množino.
trditev: FIZ-SS-2/plinska-enacba#kviz-mnozina
besedilo: »Premica gre skozi točko $300\,\mathrm{K}$, $20\,\mathrm{L}$ (tudi $600\,\mathrm{K}$, $40\,\mathrm{L}$). $n = \dfrac{pV}{RT} = \dfrac{100\,000 \cdot 0{,}020}{8{,}31 \cdot 300} \approx 0{,}80\,\mathrm{mol}$. Ker je $\dfrac{V}{T}$ stalen, da vsaka točka premice isto.« -/
theorem kviz_mnozina (n T : ℝ) (hT : 0 < T) (h : Plin (100 * kPa) (T / 15 * L) n Rm T) :
    (300 / 15 : ℝ) = 20 ∧ (600 / 15 : ℝ) = 40 ∧ n = 100000 * 0.020 / (8.31 * 300) ∧ |n - 0.80| < 0.005 := by
  have e : n = 100000 * 0.020 / (8.31 * 300) := by
    rw [(mno (by norm_num [Rm]) hT.ne').1 h]; norm_num [kPa, L, Rm]; field_simp; norm_num
  exact ⟨by norm_num, by norm_num, e, by rw [e]; norm_num [abs_lt]⟩

example := kviz_mnozina (100000 * 0.020 / (8.31 * 300)) 600 (by norm_num) (by norm_num [Plin, kPa, L, Rm])

/-- Kviz 3: pri enaki prostornini nižja temperatura pomeni nižji tlak.
trditev: FIZ-SS-2/plinska-enacba#kviz-guma
besedilo: »Pri izohorni spremembi je $\dfrac{p}{T}$ stalen. Nižja temperatura ponoči pomeni nižji tlak« -/
theorem kviz_guma (p₁ p₂ V n R T₁ T₂ : ℝ) (hV : 0 < V) (hn : 0 < n) (hR : 0 < R) (hT : 0 < T₂)
    (h₁ : Plin p₁ V n R T₁) (h₂ : Plin p₂ V n R T₂) (h : T₂ < T₁) : p₁ / T₁ = p₂ / T₂ ∧ p₂ < p₁ := by
  refine ⟨amontons _ _ _ _ _ _ _ hV.ne' (hT.trans h).ne' hT.ne' h₁ h₂, lt_of_mul_lt_mul_right ?_ hV.le⟩
  rw [h₁, h₂]; exact mul_lt_mul_of_pos_left h (mul_pos hn hR)

example := kviz_guma 2 1 1 1 1 2 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num [Plin])
  (by norm_num [Plin]) (by norm_num)

/-- Kviz 4, napaka: razmerje 327/27 je približno 12.
trditev: FIZ-SS-2/plinska-enacba#kviz-dvanajstkrat
besedilo: »Tlak bi zrasel dvanajstkrat, ker je vstavila stopinje Celzija. Sorazmernost velja le za absolutno temperaturo.« -/
theorem kviz_dvanajstkrat : |(327 / 27 : ℝ) - 12| < 0.5 ∧ |(200 * (327 / 27) : ℝ) - 2400| < 50 ∧ K 327 / K 27 = 2 := by
  norm_num [K, abs_lt]

/-- Kviz 4: jeklenka pri 27 °C in 327 °C.
trditev: FIZ-SS-2/plinska-enacba#kviz-jeklenka
besedilo: »V 3. koraku morata biti temperaturi v kelvinih: $T_1 = 300\,\mathrm{K}$, $T_2 = 600\,\mathrm{K}$. Tlak se podvoji na $400\,\mathrm{kPa}$.« -/
theorem kviz_jeklenka (p V n R : ℝ) (hV : V ≠ 0) (h₁ : Plin (200 * kPa) V n R (K 27)) (h₂ : Plin p V n R (K 327)) :
    K 27 = 300 ∧ K 327 = 600 ∧ p = 2 * (200 * kPa) ∧ p = 400 * kPa := by
  have e := p2 h₁ h₂ hV (by norm_num [K])
  subst e; norm_num [K, kPa]

example := kviz_jeklenka (400 * kPa) 300 (200 * kPa) 1 (by norm_num) (by norm_num [Plin, kPa, K]) (by norm_num [Plin, kPa, K])

/-- Kviz 5, napaka z nadtlakom.
trditev: FIZ-SS-2/plinska-enacba#kviz-zoga-nadtlak
besedilo: »V zakon si vstavil nadtlak: $0{,}80 \cdot \tfrac{275}{295}$. S temperaturo je sorazmeren pravi tlak, $1{,}80\,\mathrm{bar}$.« -/
theorem kviz_zoga_nadtlak : |(0.80 * (275 / 295) : ℝ) - 0.75| < 0.005 ∧ (0.80 + 1.00 : ℝ) = 1.80 := by norm_num [abs_lt]

/-- Kviz 5, dve napaki.
trditev: FIZ-SS-2/plinska-enacba#kviz-zoga-dve-napaki
besedilo: »Dve napaki: vstavil si nadtlak in temperaturi v stopinjah ($0{,}80 \cdot \tfrac{2}{22}$). V zakon sodita pravi tlak in kelvini.« -/
theorem kviz_zoga_dve : |(0.80 * (2 / 22) : ℝ) - 0.07| < 0.005 := by norm_num [abs_lt]

/-- Kviz 5: žoga pri 22 °C in 2 °C.
trditev: FIZ-SS-2/plinska-enacba#kviz-zoga
besedilo: »Pravi tlak: $p_1 = 1{,}80\,\mathrm{bar}$. Pri stalni prostornini je $p_2 = 1{,}80\,\mathrm{bar} \cdot \dfrac{275}{295} \approx 1{,}68\,\mathrm{bar}$, merilnik pa pokaže $0{,}68\,\mathrm{bar}$.« -/
theorem kviz_zoga (p₁ p₂ V n R : ℝ) (hV : V ≠ 0) (h : p₁ - 1.00 * bar = 0.80 * bar) (h₁ : Plin p₁ V n R (K 22))
    (h₂ : Plin p₂ V n R (K 2)) : p₁ = 1.80 * bar ∧ p₂ = 1.80 * bar * (275 / 295) ∧ |p₂ / bar - 1.68| < 0.005 ∧
      |(p₂ - 1.00 * bar) / bar - 0.68| < 0.005 := by
  have e₁ : p₁ = 1.80 * bar := by norm_num [bar] at *; linarith
  have e := p2 h₁ h₂ hV (by norm_num [K])
  subst e₁ e; norm_num [K, bar, abs_lt]

example := kviz_zoga (1.80 * bar) (1.80 * bar * (275 / 295)) 295 (1.80 * bar) 1 (by norm_num) (by norm_num [bar])
  (by norm_num [Plin, bar, K]) (by norm_num [Plin, bar, K])

/-- Kviz 6, napaka z R za mol: dobi 7967, 1000-krat preveč.
trditev: FIZ-SS-2/plinska-enacba#kviz-kisik-mol
besedilo: »Vzel si $R$ za mol, $M$ pa v kg/kmol. Računaj dosledno v kilomolih.« -/
theorem kviz_kisik_mol : |(15 * 10 ^ 6 * 0.040 / (Rm * 290) * 32 : ℝ) - 7967| < 0.5 ∧
    15 * 10 ^ 6 * 0.040 / (Rm * 290) * 32 = 1000 * (15 * 10 ^ 6 * 0.040 / (Rk * 290) * 32) := by
  norm_num [Rm, Rk, abs_lt]

/-- Kviz 6, napaka z M na mol.
trditev: FIZ-SS-2/plinska-enacba#kviz-kisik-m
besedilo: »$M = 0{,}032\,\mathrm{kg/mol}$ ne sodi k $R$ za kilomol; vzemi $32\,\mathrm{kg/kmol}$.« -/
theorem kviz_kisik_m : |(15 * 10 ^ 6 * 0.040 / (Rk * 290) * 0.032 : ℝ) - 0.00797| < 0.000005 := by
  norm_num [Rk, abs_lt]

/-- Kviz 6, napaka s Celzijem.
trditev: FIZ-SS-2/plinska-enacba#kviz-kisik-celzij
besedilo: »Vstavil si stopinje Celzija namesto $T = 290\,\mathrm{K}$.« -/
theorem kviz_kisik_celzij : |(15 * 10 ^ 6 * 0.040 / (Rk * 17) * 32 : ℝ) - 136| < 0.5 ∧ K 17 = 290 := by
  norm_num [Rk, K, abs_lt]

/-- Kviz 6: jeklenka s kisikom.
trditev: FIZ-SS-2/plinska-enacba#kviz-kisik
besedilo: »$n = \dfrac{pV}{RT} = \dfrac{15 \cdot 10^6 \cdot 0{,}040}{8{,}31 \cdot 10^3 \cdot 290}\,\mathrm{kmol} \approx 0{,}249\,\mathrm{kmol}$, $m = nM \approx 0{,}249\,\mathrm{kmol} \cdot 32\,\mathrm{kg/kmol} \approx 7{,}97\,\mathrm{kg}$, $N = n N_A \approx 1{,}5 \cdot 10^{26}$ molekul.« -/
theorem kviz_kisik (n : ℝ) (h : Plin (15 * 10 ^ 6) 0.040 n Rk (K 17)) :
    n = 15 * 10 ^ 6 * 0.040 / (8.31 * 10 ^ 3 * 290) ∧ |n - 0.249| < 0.0005 ∧ |0.249 * 32 - (7.97 : ℝ)| < 0.005 ∧
      |n * 32 - 7.97| < 0.005 ∧ |n * (6.02 * 10 ^ 26) - 1.5 * 10 ^ 26| < 0.05 * 10 ^ 26 := by
  have e := (mno (by norm_num [Rk]) (by norm_num [K])).1 h
  norm_num [Rk, K] at e ⊢
  rw [e]; norm_num [abs_lt]

example := kviz_kisik (15 * 10 ^ 6 * 0.040 / (8310 * 290)) (by norm_num [Plin, Rk, K])

/-- Kviz 7: za n, R > 0 je tlak sorazmeren s T/V, zato je vrstni red tlakov vrstni red količnikov 6, 12, 18, 30.
trditev: FIZ-SS-2/plinska-enacba#kviz-razvrsti
besedilo: »Pri enaki množini je tlak sorazmeren s $\dfrac{T}{V}$: $6$, $12$, $18$ in $30\,\mathrm{K/L}$. Manjša prostornina in višja temperatura obe povečata tlak.« -/
theorem kviz_razvrsti (p : Fin 4 → ℝ) (n R : ℝ) (hn : 0 < n) (hR : 0 < R) (h₁ : Plin (p 0) (50 * L) n R 300)
    (h₂ : Plin (p 1) (25 * L) n R 300) (h₃ : Plin (p 2) (25 * L) n R 450) (h₄ : Plin (p 3) (10 * L) n R 300) :
    p 0 < p 1 ∧ p 1 < p 2 ∧ p 2 < p 3 ∧ (300 / 50 : ℝ) = 6 ∧ (300 / 25 : ℝ) = 12 ∧ (450 / 25 : ℝ) = 18 ∧
      (300 / 10 : ℝ) = 30 ∧ (∀ q V T : ℝ, V ≠ 0 → Plin q V n R T → q = n * R * (T / V)) ∧
      ∀ T T' V V' : ℝ, 0 < V' → V' < V → 0 < T → T < T' → n * R * (T / V) < n * R * (T / V') ∧
        n * R * (T / V) < n * R * (T' / V) := by
  have hc := mul_pos hn hR
  norm_num [Plin, L] at h₁ h₂ h₃ h₄ ⊢
  refine ⟨by linarith, by linarith, by linarith, fun q V T hV h => ?_, fun T T' V V' h0 h hT h' => ⟨?_, ?_⟩⟩
  · field_simp; linarith
  · exact mul_lt_mul_of_pos_left (div_lt_div_of_pos_left hT h0 h) hc
  · exact mul_lt_mul_of_pos_left (div_lt_div_of_pos_right h' (h0.trans h)) hc

example := kviz_razvrsti (![6000, 12000, 18000, 30000]) 1 1 (by norm_num) (by norm_num) (by norm_num [Plin, L])
  (by norm_num [Plin, L]) (by norm_num [Plin, L]) (by norm_num [Plin, L])
example := (kviz_razvrsti (![6000, 12000, 18000, 30000]) 1 1 (by norm_num) (by norm_num) (by norm_num [Plin, L])
  (by norm_num [Plin, L]) (by norm_num [Plin, L]) (by norm_num [Plin, L])).2.2.2.2.2.2.2.1 2 1 2 (by norm_num) (by norm_num [Plin])
example := (kviz_razvrsti (![6000, 12000, 18000, 30000]) 1 1 (by norm_num) (by norm_num) (by norm_num [Plin, L])
  (by norm_num [Plin, L]) (by norm_num [Plin, L]) (by norm_num [Plin, L])).2.2.2.2.2.2.2.2 1 2 2 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

end Evklid.Lekcije.FIZ_SS_2.PlinskaEnacba
