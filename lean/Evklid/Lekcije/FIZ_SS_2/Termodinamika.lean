/-
vir: content/lessons/FIZ-SS-2/termodinamika.md
sha256: 65b115c823e5fcd6174243271a9e586043073e22883afbe733282c8deab1d34d
Model: količine so realna števila v osnovnih enotah SI (Pa, m³, J, W, K), enote so izpuščene; `L`, `MJ` sta faktorja,
`K t` = t + 273. `Delo p V₁ V₂` = −∫p dV je delo, ki ga plin prejme (p je tlak kot funkcija prostornine); dogovor o predznaku
je iz lekcije. Zakoni v predpostavkah: 1. zakon termodinamike `Prvi` (A + Q = ΔW_n; `prvi_zakon` ga izpelje iz ohranitve skupne
energije plina in okolice) in 2. zakon kot Clausiusova neenakost `Drugi`: krog, ki prejme Q₁ pri T₁ in odda Q₂ pri T₂, ima
Q₁/T₁ ≤ Q₂/T₂. Carnotova meja je njena algebrska preureditev, smer toplote je izpeljana v `smer`. `Stroj` je krog stroja z velikostmi Q₁, Q₂, A. Temperatura plina narašča
z notranjo energijo (izkustvo), zato so trditve o temperaturi dokazane kot trditve o W_n. »≈« je dokazan z mejami.
Ni v Leanu: 2. zakon kot naravni zakon, izkoristki resničnih motorjev in elektrarn, izotermi in opis Carnotovega kroga, trenje,
gibanje molekul, simulacija, risbe, cene kot zgodba, analogija z mlinom (razen Q₂ < Q₁ in odvisnosti η od temperatur).
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false

namespace Evklid.Lekcije.FIZ_SS_2.Termodinamika

open MeasureTheory

/-- Delo, ki ga plin prejme, ko gre prostornina od V₁ do V₂ pri tlaku p(V). -/
noncomputable def Delo (p : ℝ → ℝ) (V₁ V₂ : ℝ) : ℝ := -∫ V in V₁..V₂, p V
/-- Prvi zakon termodinamike: prejeto delo in prejeta toplota spremenita notranjo energijo za d. -/
def Prvi (A Q d : ℝ) : Prop := A + Q = d
/-- Absolutna temperatura za t stopinj Celzija. -/
def K (t : ℝ) : ℝ := t + 273
/-- Liter v kubičnih metrih. -/
noncomputable def L : ℝ := 1 / 1000
/-- Megajoule v joulih. -/
def MJ : ℝ := 1000000
/-- Izkoristek. -/
noncomputable def eta (A Q₁ : ℝ) : ℝ := A / Q₁
/-- Carnotova meja izkoristka. -/
noncomputable def etaM (T₁ T₂ : ℝ) : ℝ := 1 - T₂ / T₁

/-- En krog toplotnega stroja: prejme Q₁ > 0, odda Q₂ in opravi delo A; notranja energija je po krogu ista, zato je po prvem
zakonu (prejeto delo −A, prejeta toplota Q₁ − Q₂) njena sprememba 0. -/
structure Stroj (A Q₁ Q₂ : ℝ) : Prop where
  prejme : 0 < Q₁
  krog : Prvi (-A) (Q₁ - Q₂) 0

/-- Drugi zakon termodinamike (Clausiusova neenakost) za krog med telesoma s temperaturama T₁ in T₂. -/
def Drugi (Q₁ Q₂ T₁ T₂ : ℝ) : Prop := Q₁ / T₁ ≤ Q₂ / T₂

/-- Delo pri stalnem tlaku.
pomozno -/
theorem delo_stalen (p V₁ V₂ : ℝ) : Delo (fun _ => p) V₁ V₂ = -(p * (V₂ - V₁)) := by
  rw [Delo, intervalIntegral.integral_const, smul_eq_mul, mul_comm]

/-! ## Razlaga 1 in 2: delo in prvi zakon -/

/-- 1. Sila na bat F = pS, premik s, sprememba prostornine ΔV = Ss: plin opravi delo Fs = pΔV.
trditev: FIZ-SS-2/termodinamika#delo-bata
besedilo: »Sila plina na bat je $F = pS$, kjer je $S$ ploščina bata. Bat se premakne za $s$, zato plin opravi delo $F s = p S s$. Produkt $S s$ je ravno povečanje prostornine $\Delta V$, torej plin pri stalnem tlaku opravi delo $p\,\Delta V$.« -/
theorem delo_bata (p S s V₁ V₂ F : ℝ) (hF : F = p * S) (hV : V₂ - V₁ = S * s) :
    F * s = p * S * s ∧ F * s = p * (V₂ - V₁) := by
  rw [hV, hF]; exact ⟨rfl, by ring⟩

example := delo_bata 2 3 4 1 13 6 (by norm_num) (by norm_num)

/-- 1. Delo, ki ga plin prejme pri stalnem tlaku, je nasprotno delu Fs, ki ga opravi na batu.
trditev: FIZ-SS-2/termodinamika#prejeto-delo
besedilo: »$$A = -p\,\Delta V$$« -/
theorem prejeto_delo (p S s V₁ V₂ : ℝ) (hV : V₂ - V₁ = S * s) :
    Delo (fun _ => p) V₁ V₂ = -(p * (V₂ - V₁)) ∧ Delo (fun _ => p) V₁ V₂ = -(p * S * s) := by
  rw [delo_stalen]; exact ⟨rfl, by rw [hV]; ring⟩

example := prejeto_delo 2 3 4 1 13 (by norm_num)

/-- 1. Sprememba prostornine z 1,0 L na 2,0 L.
trditev: FIZ-SS-2/termodinamika#sprememba-prostornine
besedilo: »$\Delta V = 1{,}0\,\mathrm{L} = 1{,}0 \cdot 10^{-3}\,\mathrm{m^3}$, torej« -/
theorem sprememba_v : 2.0 * L - 1.0 * L = 1.0 * L ∧ 1.0 * L = 1.0 / 10 ^ 3 := by norm_num [L]

/-- 1. Delo v našem primeru.
trditev: FIZ-SS-2/termodinamika#delo-v-valju
besedilo: »$$A = -1{,}0 \cdot 10^5 \cdot 1{,}0 \cdot 10^{-3} = -100\,\mathrm{J}$$« -/
theorem delo_valj : Delo (fun _ => 1.0 * 10 ^ 5) (1.0 * L) (2.0 * L) = -(1.0 * 10 ^ 5 * (1.0 / 10 ^ 3)) ∧
    Delo (fun _ => 1.0 * 10 ^ 5) (1.0 * L) (2.0 * L) = -100 := by
  rw [delo_stalen]; norm_num [L]

/-- 1. Od 350 J toplote gre 100 J v delo na batu, 250 J v notranjo energijo (d).
trditev: FIZ-SS-2/termodinamika#razdelitev-toplote
besedilo: »Plin je batu oddal $100\,\mathrm{J}$ dela. Od $350\,\mathrm{J}$ dovedene toplote je torej šlo le $100\,\mathrm{J}$ v delo. Preostalih $250\,\mathrm{J}$ ni izginilo: ostalo je v plinu kot večja **notranja energija**« -/
theorem razdelitev (d : ℝ) (h : Prvi (Delo (fun _ => 1.0 * 10 ^ 5) (1.0 * L) (2.0 * L)) 350 d) :
    -Delo (fun _ => 1.0 * 10 ^ 5) (1.0 * L) (2.0 * L) = 100 ∧ d = 350 - 100 ∧ d = 250 := by
  rw [delo_valj.2] at *; norm_num [Prvi] at *; exact h.symm

example := razdelitev 250 (by rw [delo_valj.2]; norm_num [Prvi])

/-- 2. Ohranitev energije: skupna energija plina (W) in okolice (E) se ohrani; okolica odda delo A in toploto Q.
trditev: FIZ-SS-2/termodinamika#prvi-zakon
besedilo: »$$A + Q = \Delta W_n$$« -/
theorem prvi_zakon (W₁ W₂ E₁ E₂ A Q : ℝ) (h : W₁ + E₁ = W₂ + E₂) (hE : E₂ = E₁ - A - Q) : A + Q = W₂ - W₁ := by linarith

example := prvi_zakon 1 6 10 5 2 3 (by norm_num) (by norm_num)

/-- 2. Prvi zakon za naš valj.
trditev: FIZ-SS-2/termodinamika#prvi-zakon-valj
besedilo: »$$\Delta W_n = -100\,\mathrm{J} + 350\,\mathrm{J} = 250\,\mathrm{J}$$« -/
theorem prvi_valj (d : ℝ) (h : Prvi (Delo (fun _ => 1.0 * 10 ^ 5) (1.0 * L) (2.0 * L)) 350 d) :
    d = -100 + 350 ∧ d = 250 := by
  rw [delo_valj.2] at h; norm_num [Prvi] at *; exact h.symm

example := prvi_valj 250 (by rw [delo_valj.2]; norm_num [Prvi])

/-- 2. Predznak dela pri stalnem tlaku p > 0: pozitivno natanko pri stiskanju, negativno natanko pri razpenjanju.
trditev: FIZ-SS-2/termodinamika#predznak-dela
besedilo: »| $A$ | plin stisnemo | plin se razširi |« -/
theorem predznak_dela (p V₁ V₂ : ℝ) (hp : 0 < p) : (0 < Delo (fun _ => p) V₁ V₂ ↔ V₂ < V₁) ∧
    (Delo (fun _ => p) V₁ V₂ < 0 ↔ V₁ < V₂) := by
  rw [delo_stalen]
  constructor <;> constructor <;> intro h
  · by_contra hc; nlinarith [mul_nonneg hp.le (sub_nonneg.2 (not_lt.1 hc))]
  · nlinarith [mul_pos hp (sub_pos.2 h)]
  · by_contra hc; nlinarith [mul_nonneg hp.le (sub_nonneg.2 (not_lt.1 hc))]
  · nlinarith [mul_pos hp (sub_pos.2 h)]

example := predznak_dela 1 2 3 (by norm_num)

/-- Premisli: pritrjen bat (V₂ = V₁), ista toplota 350 J; notranja energija zraste bolj kot prej.
trditev: FIZ-SS-2/termodinamika#pritrjen-bat
besedilo: »Bolj. Plin se ne more razširiti, zato dela ne odda in ne prejme ($A = 0$). Vseh $350\,\mathrm{J}$ gre v notranjo energijo, prej le $250\,\mathrm{J}$.« -/
theorem pritrjen (p : ℝ → ℝ) (V d d' : ℝ) (h : Prvi (Delo p V V) 350 d)
    (h' : Prvi (Delo (fun _ => 1.0 * 10 ^ 5) (1.0 * L) (2.0 * L)) 350 d') : Delo p V V = 0 ∧ d = 350 ∧ d' = 250 ∧ d' < d := by
  have e : Delo p V V = 0 := by simp [Delo]
  have e' := (prvi_valj d' h').2
  rw [e] at h; unfold Prvi at h
  refine ⟨e, ?_, e', ?_⟩ <;> linarith

example := pritrjen (fun _ => 5) 1 350 250 (by simp [Prvi, Delo]) (by rw [delo_valj.2]; norm_num [Prvi])

/-- 2. Pri stalni prostornini je A = 0 in zato ΔW_n = Q.
trditev: FIZ-SS-2/termodinamika#stalna-prostornina
besedilo: »Iz lekcije o notranji energiji poznaš $\Delta W_n = Q$. To je ravno primer s pritrjenim batom: prostornina se ne spreminja in je $A = 0$.« -/
theorem stalna_prostornina (p : ℝ → ℝ) (V Q d : ℝ) (h : Prvi (Delo p V V) Q d) : Delo p V V = 0 ∧ d = Q := by
  have e : Delo p V V = 0 := by simp [Delo]
  rw [e] at h; exact ⟨e, by unfold Prvi at h; linarith⟩

example := stalna_prostornina (fun _ => 5) 1 3 3 (by simp [Prvi, Delo])

/-! ## Razlaga 3: diagram p–V -/

/-- 3. Pravokotnik pod vodoravno daljico: njegova ploščina (Lebesguova mera v ravnini) je delo, ki ga plin odda.
trditev: FIZ-SS-2/termodinamika#ploscina-pravokotnika
besedilo: »Ploščina pod njo je pravokotnik s stranicama $p$ in $\Delta V$, torej ravno delo, ki ga plin odda batu. Ker se plin razširi, je delo, ki ga prejme, $A = -100\,\mathrm{J}$.« -/
theorem ploscina_pravokotnika : (∀ p V₁ V₂ : ℝ, 0 ≤ p → V₁ ≤ V₂ → (volume (Set.Icc V₁ V₂ ×ˢ Set.Icc 0 p)).toReal =
      p * (V₂ - V₁) ∧ (volume (Set.Icc V₁ V₂ ×ˢ Set.Icc 0 p)).toReal = -Delo (fun _ => p) V₁ V₂) ∧
    Delo (fun _ => 1.0 * 10 ^ 5) (1.0 * L) (2.0 * L) = -100 := by
  refine ⟨fun p V₁ V₂ hp hV => ?_, delo_valj.2⟩
  have e : (volume (Set.Icc V₁ V₂ ×ˢ Set.Icc 0 p)).toReal = p * (V₂ - V₁) := by
    rw [Measure.volume_eq_prod, Measure.prod_prod, Real.volume_Icc, Real.volume_Icc, ENNReal.toReal_mul,
      ENNReal.toReal_ofReal (by linarith), ENNReal.toReal_ofReal (by linarith)]
    ring
  exact ⟨e, by rw [e, delo_stalen]; ring⟩

example := ploscina_pravokotnika.1 1 1 2 (by norm_num) (by norm_num)

/-- Ploščina med krivuljama f ≤ g nad (a, b] je integral razlike.
pomozno -/
theorem med {f g : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b) (hf : ContinuousOn f (Set.Icc a b)) (hg : ContinuousOn g (Set.Icc a b))
    (h : ∀ x ∈ Set.Icc a b, f x ≤ g x) :
    (volume (regionBetween f g (Set.Ioc a b))).toReal = (∫ x in a..b, g x) - ∫ x in a..b, f x := by
  have hi : ∀ {u : ℝ → ℝ}, ContinuousOn u (Set.Icc a b) → IntervalIntegrable u volume a b := fun hu =>
    ContinuousOn.intervalIntegrable (by rwa [Set.uIcc_of_le hab])
  have fi := (intervalIntegrable_iff_integrableOn_Ioc_of_le hab).1 (hi hf)
  have gi := (intervalIntegrable_iff_integrableOn_Ioc_of_le hab).1 (hi hg)
  have hs : ∀ x ∈ Set.Ioc a b, f x ≤ g x := fun x hx => h x (Set.Ioc_subset_Icc_self hx)
  rw [Measure.volume_eq_prod, volume_regionBetween_eq_integral fi gi measurableSet_Ioc hs, ENNReal.toReal_ofReal
    (setIntegral_nonneg measurableSet_Ioc fun x hx => by simpa using hs x hx), ← intervalIntegral.integral_of_le hab,
    ← intervalIntegral.integral_sub (hi hg) (hi hf)]
  rfl

/-- 3. Tlak p(V) > 0 je zvezna funkcija: velikost dela je ploščina pod krivuljo; pri razpenjanju od a do b (a < b) je delo
negativno, pri stiskanju od b do a pozitivno.
trditev: FIZ-SS-2/termodinamika#ploscina-pod-krivuljo
besedilo: »velikost dela je vedno ploščina pod črto v diagramu $p$–$V$; predznak $A$ je negativen pri razpenjanju in pozitiven pri stiskanju.« -/
theorem pod_krivuljo (p : ℝ → ℝ) (a b : ℝ) (hab : a < b) (hc : ContinuousOn p (Set.Icc a b))
    (hp : ∀ V ∈ Set.Icc a b, 0 < p V) :
    |Delo p a b| = (volume (regionBetween 0 p (Set.Ioc a b))).toReal ∧
      |Delo p b a| = (volume (regionBetween 0 p (Set.Ioc a b))).toReal ∧ Delo p a b < 0 ∧ 0 < Delo p b a := by
  have e := med hab.le (f := 0) (g := p) continuousOn_const hc fun x hx => (hp x hx).le
  have hpos : 0 < ∫ x in a..b, p x := intervalIntegral.intervalIntegral_pos_of_pos_on
    (ContinuousOn.intervalIntegrable (by rwa [Set.uIcc_of_le hab.le])) (fun x hx => hp x (Set.Ioo_subset_Icc_self hx)) hab
  have e' : Delo p b a = ∫ x in a..b, p x := by rw [Delo, intervalIntegral.integral_symm, neg_neg]
  simp only [Pi.zero_apply, intervalIntegral.integral_zero, sub_zero] at e
  rw [e, e', Delo, abs_neg, abs_of_pos hpos]
  exact ⟨rfl, rfl, by linarith, hpos⟩

example := pod_krivuljo (fun _ => 1) 0 1 (by norm_num) continuousOn_const (fun _ _ => by norm_num)

/-! ## Razlaga 4 do 6: toplotni stroj -/

/-- 4. Po krogu je notranja energija ista (W₂ = W₁), plin prejme delo −A ter toploto Q₁ − Q₂.
besedilo-kratko: samostojen obrazec v lekciji
trditev: FIZ-SS-2/termodinamika#energija-kroga
besedilo: »$$Q_1 = A + Q_2$$« -/
theorem energija_kroga (W₁ W₂ A Q₁ Q₂ : ℝ) (hk : W₂ = W₁) (h : Prvi (-A) (Q₁ - Q₂) (W₂ - W₁)) : Q₁ = A + Q₂ := by
  unfold Prvi at h; linarith

example := energija_kroga 7 7 2 5 3 rfl (by norm_num [Prvi])

/-- Prvi zakon za krog stroja.
pomozno -/
theorem Stroj.e {A Q₁ Q₂ : ℝ} (h : Stroj A Q₁ Q₂) : Q₁ = A + Q₂ := by have := h.krog; unfold Prvi at this; linarith

/-- 5. Izkoristek stroja: razmerje A/Q₁, izraženo tudi z oddano toploto.
trditev: FIZ-SS-2/termodinamika#izkoristek
besedilo: »$$\eta = \frac{A}{Q_1}$$« -/
theorem izkoristek (A Q₁ Q₂ : ℝ) (h : Stroj A Q₁ Q₂) : eta A Q₁ = A / Q₁ ∧ eta A Q₁ = 1 - Q₂ / Q₁ ∧ A = eta A Q₁ * Q₁ := by
  have h0 := h.prejme.ne'
  refine ⟨rfl, ?_, ?_⟩
  · rw [eta, eq_sub_iff_add_eq, ← add_div, ← h.e, div_self h0]
  · rw [eta]; field_simp

example := izkoristek 2 5 3 ⟨by norm_num, by norm_num [Prvi]⟩

/-- 5. Izkoristek nima enote (skupni faktor enote u ≠ 0 se krajša); 0,30 je 30 stotin.
trditev: FIZ-SS-2/termodinamika#izkoristek-odstotki
besedilo: »Izkoristek nima enote. Pogosto ga zapišemo v odstotkih: $\eta = 0{,}30$ pomeni $30\,\%$« -/
theorem odstotki (A Q₁ u : ℝ) (hu : u ≠ 0) : eta (u * A) (u * Q₁) = eta A Q₁ ∧ (0.30 : ℝ) = 30 / 100 :=
  ⟨mul_div_mul_left _ _ hu, by norm_num⟩

example := odstotki 2 5 1000 (by norm_num)

/-- 6. Iz drugega zakona: vsak stroj (T₁, T₂ > 0) odda Q₂ > 0, zato je A < Q₁.
trditev: FIZ-SS-2/termodinamika#oddana-toplota
besedilo: »Del toplote mora vedno oditi v hladnejše telo.« -/
theorem oddana (A Q₁ Q₂ T₁ T₂ : ℝ) (h₁ : 0 < T₁) (h₂ : 0 < T₂) (h : Stroj A Q₁ Q₂) (hd : Drugi Q₁ Q₂ T₁ T₂) :
    0 < Q₂ ∧ A < Q₁ := by
  have hp : 0 < Q₂ / T₂ := lt_of_lt_of_le (div_pos h.prejme h₁) hd
  have : 0 < Q₂ := by have := mul_pos hp h₂; rwa [div_mul_cancel₀ _ h₂.ne'] at this
  exact ⟨this, by linarith [h.e]⟩

example := oddana 1 4 3 400 300 (by norm_num) (by norm_num) ⟨by norm_num, by norm_num [Prvi]⟩ (by norm_num [Drugi])

/-- Carnotova meja iz drugega zakona.
pomozno -/
theorem carnot_meja {A Q₁ Q₂ T₁ T₂ : ℝ} (h₁ : 0 < T₁) (h₂ : 0 < T₂) (h : Stroj A Q₁ Q₂) (hd : Drugi Q₁ Q₂ T₁ T₂) :
    eta A Q₁ ≤ etaM T₁ T₂ := by
  rw [(izkoristek A Q₁ Q₂ h).2.1, etaM]
  have hd' := (div_le_div_iff₀ h₁ h₂).1 hd
  have : T₂ / T₁ ≤ Q₂ / Q₁ := by rw [div_le_div_iff₀ h₁ h.prejme]; linarith
  linarith

/-- 6. 1 − T₂/T₁ je natanko največji izkoristek med vsemi stroji, ki jih dovoli drugi zakon (T₁, T₂ > 0): je zgornja meja in
je dosežena (ko v drugem zakonu velja enačaj).
trditev: FIZ-SS-2/termodinamika#carnot
besedilo: »$$\eta_{\max} = 1 - \frac{T_2}{T_1}$$« -/
theorem carnot (T₁ T₂ : ℝ) (h₁ : 0 < T₁) (h₂ : 0 < T₂) :
    IsGreatest {e | ∃ A Q₁ Q₂, Stroj A Q₁ Q₂ ∧ Drugi Q₁ Q₂ T₁ T₂ ∧ e = eta A Q₁} (1 - T₂ / T₁) := by
  refine ⟨⟨T₁ - T₂, T₁, T₂, ⟨h₁, by unfold Prvi; ring⟩, ?_, ?_⟩, ?_⟩
  · rw [Drugi, div_self h₁.ne', div_self h₂.ne']
  · rw [eta, sub_div, div_self h₁.ne']
  · rintro _ ⟨A, Q₁, Q₂, h, hd, rfl⟩; exact carnot_meja h₁ h₂ h hd

example := carnot 400 300 (by norm_num) (by norm_num)

/-- Premisli: plošča pri 327 °C, soba 27 °C; meja je večja kot pri 127 °C. Pri istem T₂ (soba) večja T₁, torej večja razlika,
da večjo mejo; brez pogoja o istem T₂ to ne velja.
trditev: FIZ-SS-2/termodinamika#vroca-plosca
besedilo: »Poveča se: $T_1 = 600\,\mathrm{K}$, $T_2 = 300\,\mathrm{K}$, $\eta_{\max} = 1 - \dfrac{300}{600} = 0{,}50$. Pri isti spodnji temperaturi pomeni večja razlika temperatur večji največji izkoristek.« -/
theorem vroca : K 327 = 600 ∧ K 27 = 300 ∧ etaM (K 327) (K 27) = 0.50 ∧ etaM (K 127) (K 27) < etaM (K 327) (K 27) ∧
    ∀ T₁ T₁' T₂, 0 < T₂ → 0 < T₁ → T₁ < T₁' → etaM T₁ T₂ < etaM T₁' T₂ := by
  refine ⟨by norm_num [K], by norm_num [K], by norm_num [K, etaM], by norm_num [K, etaM], fun T₁ T₁' T₂ h2 h1 h => ?_⟩
  have := div_lt_div_of_pos_left h2 h1 h
  unfold etaM; linarith

example := vroca.2.2.2.2 400 600 300 (by norm_num) (by norm_num) (by norm_num)

/-! ## Rešeni primeri -/

/-- Primer 1, korak 1: delo je prejeto, toplota oddana.
trditev: FIZ-SS-2/termodinamika#tlacilka-predznaka
besedilo: »delo prejme, zato je $A = +60\,\mathrm{J}$. Toploto oddaja, zato $Q = -15\,\mathrm{J}$.« -/
theorem tlacilka_predznaka (A Q : ℝ) (hA : 0 < A) (hQ : Q < 0) (h : |A| = 60) (h' : |Q| = 15) : A = 60 ∧ Q = -15 := by
  rw [abs_of_pos hA] at h; rw [abs_of_neg hQ] at h'; exact ⟨h, by linarith⟩

example := tlacilka_predznaka 60 (-15) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 1, korak 2.
trditev: FIZ-SS-2/termodinamika#tlacilka
besedilo: »Vstavimo: $\Delta W_n = (60 - 15)\,\mathrm{J} = 45\,\mathrm{J}$.« -/
theorem tlacilka (d : ℝ) (h : Prvi 60 (-15) d) : d = 60 - 15 ∧ d = 45 := by
  unfold Prvi at h; constructor <;> linarith

example := tlacilka 45 (by norm_num [Prvi])

/-- Primer 1, odgovor.
trditev: FIZ-SS-2/termodinamika#tlacilka-odgovor
besedilo: »Odgovor: notranja energija zraka se poveča za $45\,\mathrm{J}$.« -/
theorem tlacilka_odgovor (W₁ W₂ : ℝ) (h : Prvi 60 (-15) (W₂ - W₁)) : W₂ = W₁ + 45 ∧ W₁ < W₂ := by
  unfold Prvi at h; constructor <;> linarith

example := tlacilka_odgovor 5 50 (by norm_num [Prvi])

/-- Primer 2, korak 1.
trditev: FIZ-SS-2/termodinamika#razpenjanje-prostornina
besedilo: »$\Delta V = 4{,}5\,\mathrm{L} - 3{,}0\,\mathrm{L} = 1{,}5\,\mathrm{L} = 1{,}5 \cdot 10^{-3}\,\mathrm{m^3}$« -/
theorem razp_v : 4.5 * L - 3.0 * L = 1.5 * L ∧ 1.5 * L = 1.5 / 10 ^ 3 := by norm_num [L]

/-- Primer 2, korak 2.
trditev: FIZ-SS-2/termodinamika#razpenjanje-delo
besedilo: »Delo: $A = -2{,}0 \cdot 10^5 \cdot 1{,}5 \cdot 10^{-3}\,\mathrm{J} = -300\,\mathrm{J}$. Plin se razširi in delo oddaja, zato je $A$ negativen.« -/
theorem razp_delo : Delo (fun _ => 2.0 * 10 ^ 5) (3.0 * L) (4.5 * L) = -(2.0 * 10 ^ 5) * (1.5 / 10 ^ 3) ∧
    Delo (fun _ => 2.0 * 10 ^ 5) (3.0 * L) (4.5 * L) = -300 ∧ 3.0 * L < 4.5 * L := by
  rw [delo_stalen]; norm_num [L]

/-- Primer 2, korak 3.
trditev: FIZ-SS-2/termodinamika#razpenjanje-energija
besedilo: »Prvi zakon: $\Delta W_n = (-300 + 750)\,\mathrm{J} = 450\,\mathrm{J}$.« -/
theorem razp_energija (d : ℝ) (h : Prvi (Delo (fun _ => 2.0 * 10 ^ 5) (3.0 * L) (4.5 * L)) 750 d) :
    d = -300 + 750 ∧ d = 450 := by
  rw [razp_delo.2.1] at h; unfold Prvi at h; constructor <;> linarith

example := razp_energija 450 (by rw [razp_delo.2.1]; norm_num [Prvi])

/-- Primer 2, odgovor.
trditev: FIZ-SS-2/termodinamika#razpenjanje-odgovor
besedilo: »Odgovor: plin prejme delo $A = -300\,\mathrm{J}$ (batu odda $300\,\mathrm{J}$ dela), notranja energija se mu poveča za $450\,\mathrm{J}$.« -/
theorem razp_odgovor (d : ℝ) (h : Prvi (Delo (fun _ => 2.0 * 10 ^ 5) (3.0 * L) (4.5 * L)) 750 d) :
    Delo (fun _ => 2.0 * 10 ^ 5) (3.0 * L) (4.5 * L) = -300 ∧ 2.0 * 10 ^ 5 * (4.5 * L - 3.0 * L) = 300 ∧ d = 450 :=
  ⟨razp_delo.2.1, by norm_num [L], (razp_energija d h).2⟩

example := razp_odgovor 450 (by rw [razp_delo.2.1]; norm_num [Prvi])

/-- Primer 3, obrazci: v času τ ≠ 0 stroj prejme Q₁ = P₁τ in odda A = Pτ; največja moč ustreza največjemu izkoristku.
trditev: FIZ-SS-2/termodinamika#moc-obrazci
besedilo: »$\eta = \dfrac{P}{P_1}$, $\eta_{\max} = 1 - \dfrac{T_2}{T_1}$, $P_{\max} = \eta_{\max} P_1$« -/
theorem moc_obrazci (P P₁ τ T₁ T₂ : ℝ) (hτ : 0 < τ) (hP : 0 < P₁) (h₁ : 0 < T₁) (h₂ : 0 < T₂) (Q₂ : ℝ)
    (h : Stroj (P * τ) (P₁ * τ) Q₂) (hd : Drugi (P₁ * τ) Q₂ T₁ T₂) :
    eta (P * τ) (P₁ * τ) = P / P₁ ∧ P / P₁ ≤ 1 - T₂ / T₁ ∧ P ≤ (1 - T₂ / T₁) * P₁ := by
  have e : eta (P * τ) (P₁ * τ) = P / P₁ := mul_div_mul_right _ _ hτ.ne'
  have m := carnot_meja h₁ h₂ h hd
  rw [e] at m
  exact ⟨e, m, (div_le_iff₀ hP).1 m⟩

example := moc_obrazci 100 500 1 400 300 (by norm_num) (by norm_num) (by norm_num) (by norm_num) 400
  ⟨by norm_num, by norm_num [Prvi]⟩ (by norm_num [Drugi])

/-- Primer 3, korak 1: izkoristek kot razmerje moči.
trditev: FIZ-SS-2/termodinamika#oglas-izkoristek
besedilo: »izkoristek tudi razmerje moči. Oglas obljublja $\eta = \dfrac{200}{500} = 0{,}40$, torej $40\,\%$.« -/
theorem oglas_izk (τ : ℝ) (hτ : τ ≠ 0) : (∀ P P₁ : ℝ, eta (P * τ) (P₁ * τ) = P / P₁) ∧ (200 / 500 : ℝ) = 0.40 ∧
    (0.40 : ℝ) = 40 / 100 := ⟨fun _ _ => mul_div_mul_right _ _ hτ, by norm_num, by norm_num⟩

example := oglas_izk 1 (by norm_num)

/-- Primer 3, korak 2.
trditev: FIZ-SS-2/termodinamika#oglas-kelvini
besedilo: »Temperaturi pretvorimo v kelvine: $T_1 = 127 + 273 = 400\,\mathrm{K}$, $T_2 = 27 + 273 = 300\,\mathrm{K}$.« -/
theorem oglas_k : K 127 = 127 + 273 ∧ K 127 = 400 ∧ K 27 = 27 + 273 ∧ K 27 = 300 := by norm_num [K]

/-- Primer 3, korak 3.
trditev: FIZ-SS-2/termodinamika#oglas-meja
besedilo: »Največji mogoči izkoristek: $\eta_{\max} = 1 - \dfrac{300}{400} = 0{,}25$, torej $25\,\%$.« -/
theorem oglas_meja : etaM (K 127) (K 27) = 1 - 300 / 400 ∧ etaM (K 127) (K 27) = 0.25 ∧ (0.25 : ℝ) = 25 / 100 := by
  norm_num [K, etaM]

/-- Primer 3, korak 4: 125 W je največja moč, ki jo dovoli drugi zakon.
trditev: FIZ-SS-2/termodinamika#oglas-moc
besedilo: »Največja moč: $P_{\max} = 0{,}25 \cdot 500\,\mathrm{W} = 125\,\mathrm{W}$.« -/
theorem oglas_moc : etaM (K 127) (K 27) * 500 = 0.25 * 500 ∧ etaM (K 127) (K 27) * 500 = 125 := by norm_num [K, etaM]

example : IsGreatest {P : ℝ | ∃ Q₂, Stroj P 500 Q₂ ∧ Drugi 500 Q₂ (K 127) (K 27)} 125 := by
  refine ⟨⟨375, ⟨by norm_num, by norm_num [Prvi]⟩, by norm_num [Drugi, K]⟩, ?_⟩
  rintro P ⟨Q₂, h, hd⟩
  have := carnot_meja (by norm_num [K]) (by norm_num [K]) h hd
  rw [oglas_meja.2.1, eta] at this; norm_num at this; linarith

/-- Primer 3, odgovor: stroja z močjo 200 W pri toku 500 W (v eni sekundi) drugi zakon ne dovoli; vsak ima največ 125 W.
trditev: FIZ-SS-2/termodinamika#oglas-odgovor
besedilo: »oglas obljublja $40\,\%$, drugi zakon pa dovoli največ $25\,\%$ oziroma $125\,\mathrm{W}$. Obljuba ni mogoča« -/
theorem oglas_odgovor : (¬ ∃ Q₂, Stroj 200 500 Q₂ ∧ Drugi 500 Q₂ (K 127) (K 27)) ∧ eta 200 500 = 0.40 ∧
    ∀ P Q₂, Stroj P 500 Q₂ → Drugi 500 Q₂ (K 127) (K 27) → eta P 500 ≤ 0.25 ∧ P ≤ 125 := by
  have m : ∀ P Q₂, Stroj P 500 Q₂ → Drugi 500 Q₂ (K 127) (K 27) → eta P 500 ≤ 0.25 ∧ P ≤ 125 := fun P Q₂ h hd => by
    have := carnot_meja (by norm_num [K]) (by norm_num [K]) h hd
    rw [oglas_meja.2.1] at this
    exact ⟨this, by rw [eta] at this; norm_num at this; linarith⟩
  refine ⟨fun ⟨Q₂, h, hd⟩ => ?_, by norm_num [eta], m⟩
  have := (m _ _ h hd).2; norm_num at this

example := oglas_odgovor.2.2 100 400 ⟨by norm_num, by norm_num [Prvi]⟩ (by norm_num [Drugi, K])

/-- Primer 4, korak 1.
trditev: FIZ-SS-2/termodinamika#avto-delo
besedilo: »Delo motorja: $A = 180\,\mathrm{MJ} - 126\,\mathrm{MJ} = 54\,\mathrm{MJ}$.« -/
theorem avto_delo (A : ℝ) (h : Stroj A (180 * MJ) (126 * MJ)) : A = 180 * MJ - 126 * MJ ∧ A = 54 * MJ := by
  have := h.e; constructor <;> linarith

example := avto_delo (54 * MJ) ⟨by norm_num [MJ], by norm_num [Prvi, MJ]⟩

/-- Primer 4, izid: izkoristek in razdelitev 9 €.
trditev: FIZ-SS-2/termodinamika#avto-izkoristek
besedilo: »$\eta = \dfrac{54\,\mathrm{MJ}}{180\,\mathrm{MJ}} = 0{,}30$, torej $30\,\%$. V delo gre $0{,}30 \cdot 9 = 2{,}70$ €, preostalih $6{,}30$ € odide kot toplota skozi izpuh in hladilnik.« -/
theorem avto (A : ℝ) (h : Stroj A (180 * MJ) (126 * MJ)) : eta A (180 * MJ) = 54 * MJ / (180 * MJ) ∧
    eta A (180 * MJ) = 0.30 ∧ (0.30 : ℝ) = 30 / 100 ∧ eta A (180 * MJ) * 9 = 2.70 ∧ 9 - eta A (180 * MJ) * 9 = 6.30 := by
  rw [(avto_delo A h).2]; norm_num [eta, MJ]

example := avto (54 * MJ) ⟨by norm_num [MJ], by norm_num [Prvi, MJ]⟩

/-! ## Pogoste napake, povzetek in dodatki -/

/-- Napaka: s Celzijem dobiš 0,79 ≥ 0,40, prava meja pa je 0,25 < 0,40.
trditev: FIZ-SS-2/termodinamika#napaka-celzij
besedilo: »Z $1 - \dfrac{27}{127}$ dobiš okoli $0{,}79$ in misliš, da je Anin oglas pošten.« -/
theorem napaka_celzij : |(1 - 27 / 127 : ℝ) - 0.79| < 0.005 ∧ eta 200 500 < 1 - 27 / 127 ∧
    etaM (K 127) (K 27) < eta 200 500 := by norm_num [eta, etaM, K, abs_lt]

/-- Napaka: pri razpenjanju (p > 0, V₁ < V₂) z napačnim predznakom dobiš za 2pΔV preveč; pri stiskanju notranja energija
naraste natanko tedaj, ko plin odda manj toplote (−q), kot prejme dela.
trditev: FIZ-SS-2/termodinamika#napaka-predznak
besedilo: »**Napačen predznak dela.** Kdor v $A + Q = \Delta W_n$ pri razpenjanju vstavi $A = +p\,\Delta V$, dobi preveč notranje energije. Ko plin potiska bat, energijo oddaja, zato je $A = -p\,\Delta V$ negativen. Pri stiskanju je $A$ pozitiven in notranja energija naraste, če plin odda manj toplote, kot prejme dela.« -/
theorem napaka_predznak (p V₁ V₂ Q d d' : ℝ) (hp : 0 < p) (hV : V₁ < V₂) (h : Prvi (Delo (fun _ => p) V₁ V₂) Q d)
    (h' : Prvi (p * (V₂ - V₁)) Q d') : d' = d + 2 * (p * (V₂ - V₁)) ∧ d < d' ∧ Delo (fun _ => p) V₁ V₂ < 0 ∧
      0 < Delo (fun _ => p) V₂ V₁ ∧ ∀ q e, Prvi (Delo (fun _ => p) V₂ V₁) q e → (-q < Delo (fun _ => p) V₂ V₁ ↔ 0 < e) := by
  have hs := mul_pos hp (sub_pos.2 hV)
  have h2 := (predznak_dela p V₂ V₁ hp).1.2 hV
  have h3 := (predznak_dela p V₁ V₂ hp).2.2 hV
  refine ⟨?_, ?_, h3, h2, fun q e he => ?_⟩
  · rw [delo_stalen] at h; unfold Prvi at h h'; linarith
  · unfold Prvi at h h'; linarith
  · unfold Prvi at he; constructor <;> intro _ <;> linarith

example := napaka_predznak 1 1 2 3 2 4 (by norm_num) (by norm_num) (by rw [delo_stalen]; norm_num [Prvi]) (by norm_num [Prvi])
example := (napaka_predznak 1 1 2 3 2 4 (by norm_num) (by norm_num) (by rw [delo_stalen]; norm_num [Prvi])
  (by norm_num [Prvi])).2.2.2.2 (-1 / 2) (1 / 2) (by rw [delo_stalen]; norm_num [Prvi])

/-- Napaka: A/Q₂ je pri A, Q₂ > 0 večji od izkoristka; Q₂/Q₁ je delež izgube, 1 − η.
trditev: FIZ-SS-2/termodinamika#napaka-odvedena
besedilo: »**Izkoristek glede na odvedeno toploto.** $\dfrac{A}{Q_2}$ ni izkoristek. Primerjaš s tem, kar plačaš, torej s prejeto toploto $Q_1$. Tudi $\dfrac{Q_2}{Q_1}$ ni izkoristek, ampak delež, ki gre v izgubo.« -/
theorem napaka_odvedena (A Q₁ Q₂ : ℝ) (h : Stroj A Q₁ Q₂) (hA : 0 < A) (hQ : 0 < Q₂) :
    eta A Q₁ < A / Q₂ ∧ Q₂ / Q₁ = 1 - eta A Q₁ := by
  have e := h.e
  exact ⟨div_lt_div_of_pos_left hA hQ (by linarith), by rw [(izkoristek A Q₁ Q₂ h).2.1]; ring⟩

example := napaka_odvedena 2 5 3 ⟨by norm_num, by norm_num [Prvi]⟩ (by norm_num) (by norm_num)

/-- Napaka »100 %«: vsak stroj po drugem zakonu ostane pod mejo in pod 1.
trditev: FIZ-SS-2/termodinamika#napaka-sto-odstotkov
besedilo: »Tudi brez trenja mora stroj del toplote oddati hladnejšemu telesu. Boljša tehnika se lahko le približa meji $1 - \dfrac{T_2}{T_1}$.« -/
theorem napaka_sto (A Q₁ Q₂ T₁ T₂ : ℝ) (h₁ : 0 < T₁) (h₂ : 0 < T₂) (h : Stroj A Q₁ Q₂) (hd : Drugi Q₁ Q₂ T₁ T₂) :
    0 < Q₂ ∧ eta A Q₁ ≤ 1 - T₂ / T₁ ∧ 1 - T₂ / T₁ < 1 :=
  ⟨(oddana A Q₁ Q₂ T₁ T₂ h₁ h₂ h hd).1, carnot_meja h₁ h₂ h hd, by linarith [div_pos h₂ h₁]⟩

example := napaka_sto 1 4 3 400 300 (by norm_num) (by norm_num) ⟨by norm_num, by norm_num [Prvi]⟩ (by norm_num [Drugi])

/-- Napaka »brez toplote«: hitro stiskanje brez toplote, tlak je poljubna zvezna funkcija p > 0.
trditev: FIZ-SS-2/termodinamika#napaka-brez-toplote
besedilo: »Pri hitrem stiskanju toplota ne uspe uiti ($Q = 0$), a delo, ki ga opravimo na plinu, mu poveča notranjo energijo.« -/
theorem brez_toplote (p : ℝ → ℝ) (a b d : ℝ) (hab : a < b) (hc : ContinuousOn p (Set.Icc a b))
    (hp : ∀ V ∈ Set.Icc a b, 0 < p V) (h : Prvi (Delo p b a) 0 d) : d = Delo p b a ∧ 0 < d := by
  have := (pod_krivuljo p a b hab hc hp).2.2.2
  unfold Prvi at h; constructor <;> linarith

example := brez_toplote (fun _ => 1) 0 1 1 (by norm_num) continuousOn_const (fun _ _ => by norm_num)
  (by rw [delo_stalen]; norm_num [Prvi])

/-- Povzetek: delo pri stalnem tlaku p > 0, predznak pri razpenjanju, velikost kot ploščina pravokotnika pod daljico.
trditev: FIZ-SS-2/termodinamika#povzetek-delo
besedilo: »$A$ je delo, ki ga plin prejme. Pri stalnem tlaku je $A = -p\,\Delta V$, pri razpenjanju je $A < 0$; velikost dela je ploščina pod črto v diagramu $p$–$V$.« -/
theorem povzetek_delo (p V₁ V₂ : ℝ) (hp : 0 < p) (hV : V₁ < V₂) : Delo (fun _ => p) V₁ V₂ = -(p * (V₂ - V₁)) ∧
    Delo (fun _ => p) V₁ V₂ < 0 ∧ |Delo (fun _ => p) V₁ V₂| = (volume (Set.Icc V₁ V₂ ×ˢ Set.Icc 0 p)).toReal := by
  have h := (predznak_dela p V₁ V₂ hp).2.2 hV
  exact ⟨delo_stalen p V₁ V₂, h, by rw [abs_of_neg h, (ploscina_pravokotnika.1 p V₁ V₂ hp.le hV.le).2]⟩

example := povzetek_delo 1 1 2 (by norm_num) (by norm_num)

/-- Povzetek: prvi zakon iz ohranitve energije; brez dela oziroma brez toplote se vidi predznak vsakega prispevka.
trditev: FIZ-SS-2/termodinamika#povzetek-prvi
besedilo: »$A + Q = \Delta W_n$ (na prilogi $A + Q = \Delta W$« -/
theorem povzetek_prvi (W₁ W₂ E₁ E₂ A Q : ℝ) (h : W₁ + E₁ = W₂ + E₂) (hE : E₂ = E₁ - A - Q) :
    A + Q = W₂ - W₁ ∧ (A = 0 → (0 < Q ↔ W₁ < W₂)) ∧ (Q = 0 → (0 < A ↔ W₁ < W₂)) := by
  have e := prvi_zakon _ _ _ _ _ _ h hE
  refine ⟨e, fun h => ?_, fun h => ?_⟩ <;> subst h <;> constructor <;> intro h <;> linarith

example := povzetek_prvi 1 6 10 5 2 3 (by norm_num) (by norm_num)
example := (povzetek_prvi 1 6 10 5 0 5 (by norm_num) (by norm_num)).2.1 rfl
example := (povzetek_prvi 1 6 10 5 5 0 (by norm_num) (by norm_num)).2.2 rfl

/-- Povzetek: ohranitev energije v krogu stroja in obratno.
trditev: FIZ-SS-2/termodinamika#povzetek-stroj
besedilo: »Toplotni stroj v krogu prejme $Q_1$ od toplejšega telesa, opravi delo $A$ in odda $Q_2$ hladnejšemu: $Q_1 = A + Q_2$.« -/
theorem povzetek_stroj (A Q₁ Q₂ : ℝ) (h : 0 < Q₁) : Stroj A Q₁ Q₂ ↔ Q₁ = A + Q₂ :=
  ⟨Stroj.e, fun e => ⟨h, by unfold Prvi; linarith⟩⟩

example := povzetek_stroj 2 5 3 (by norm_num)

/-- Povzetek: izkoristek je neodvisen od enote energije; v odstotkih je 100η.
trditev: FIZ-SS-2/termodinamika#povzetek-izkoristek
besedilo: »Izkoristek $\eta = \dfrac{A}{Q_1}$, brez enote, pogosto v odstotkih.« -/
theorem povzetek_izk (A Q₁ u : ℝ) (hu : u ≠ 0) : eta A Q₁ = A / Q₁ ∧ eta (u * A) (u * Q₁) = A / Q₁ ∧
    eta A Q₁ = 100 * eta A Q₁ / 100 := ⟨rfl, mul_div_mul_left _ _ hu, by ring⟩

example := povzetek_izk 2 5 1000 (by norm_num)

/-- Povzetek: Carnotova meja; izkoristka 1 noben stroj po drugem zakonu nima.
trditev: FIZ-SS-2/termodinamika#povzetek-carnot
besedilo: »Največji izkoristek (Carnot): $\eta_{\max} = 1 - \dfrac{T_2}{T_1}$, temperature v kelvinih. Izkoristek $100\,\%$ ni mogoč (drugi zakon termodinamike).« -/
theorem povzetek_carnot (t₁ t₂ : ℝ) (h₁ : 0 < K t₁) (h₂ : 0 < K t₂) :
    IsGreatest {e | ∃ A Q₁ Q₂, Stroj A Q₁ Q₂ ∧ Drugi Q₁ Q₂ (K t₁) (K t₂) ∧ e = eta A Q₁} (1 - K t₂ / K t₁) ∧
      ¬ ∃ A Q₁ Q₂, Stroj A Q₁ Q₂ ∧ Drugi Q₁ Q₂ (K t₁) (K t₂) ∧ eta A Q₁ = 1 := by
  refine ⟨carnot _ _ h₁ h₂, fun ⟨A, Q₁, Q₂, h, hd, e⟩ => ?_⟩
  have := napaka_sto A Q₁ Q₂ _ _ h₁ h₂ h hd
  linarith

example := povzetek_carnot 127 27 (by norm_num [K]) (by norm_num [K])

/-- Analogija: meja je razlika temperatur, deljena s T₁, zato raste s tem količnikom.
trditev: FIZ-SS-2/termodinamika#analogija-razlika
besedilo: »izkoristek tem večji, čim večja je razlika med $T_1$ in $T_2$ v primerjavi s $T_1$.« -/
theorem analogija_razlika (T₁ T₂ S₁ S₂ : ℝ) (h₁ : T₁ ≠ 0) (h₂ : S₁ ≠ 0) : etaM T₁ T₂ = (T₁ - T₂) / T₁ ∧
    (etaM T₁ T₂ < etaM S₁ S₂ ↔ (T₁ - T₂) / T₁ < (S₁ - S₂) / S₁) := by
  have e : ∀ x y : ℝ, x ≠ 0 → etaM x y = (x - y) / x := fun x y h => by rw [etaM, sub_div, div_self h]
  exact ⟨e _ _ h₁, by rw [e _ _ h₁, e _ _ h₂]⟩

example := analogija_razlika 400 300 600 300 (by norm_num) (by norm_num)

/-- Analogija ima mejo: ker stroj opravi delo A > 0, je oddana toplota manjša od prejete.
trditev: FIZ-SS-2/termodinamika#analogija-meja
besedilo: »pri toplotnem stroju pa se del energije res spremeni v delo, zato je $Q_2$ manjši od $Q_1$.« -/
theorem analogija_meja (A Q₁ Q₂ : ℝ) (h : Stroj A Q₁ Q₂) (hA : 0 < A) : Q₂ < Q₁ := by linarith [h.e]

example := analogija_meja 2 5 3 ⟨by norm_num, by norm_num [Prvi]⟩ (by norm_num)

/-- Drug dogovor o predznaku: A' = −A je delo, ki ga plin opravi.
trditev: FIZ-SS-2/termodinamika#drugi-predznaki
besedilo: »Ker je $A' = -A$, je to ista enačba kot $A + Q = \Delta W_n$: fizika je ista, zamenjan je le predznak dela.« -/
theorem drugi_predznaki (A A' Q d : ℝ) (h : A' = -A) : d = Q - A' ↔ Prvi A Q d := by
  rw [h, Prvi]; constructor <;> intro h <;> linarith

example := drugi_predznaki 2 (-2) 3 5 (by norm_num)

/-- Zanka: razpenjanje od a do b po zgornji krivulji z, stiskanje nazaj po spodnji s (s ≤ z, v notranjosti s < z; na krajiščih se
krivulji lahko stikata). Plin opravi več dela, kot
ga prejme; ploščina med krivuljama je delo, ki ga stroj odda v krogu.
trditev: FIZ-SS-2/termodinamika#zanka
besedilo: »Pri razpenjanju (zgornji del krivulje, večji tlak) plin opravi več dela, kot ga pri stiskanju (spodnji del, manjši tlak) prejme. Ploščina znotraj zanke je delo, ki ga stroj odda v enem krogu.« -/
theorem zanka (z s : ℝ → ℝ) (a b : ℝ) (hab : a < b) (hz : ContinuousOn z (Set.Icc a b)) (hs : ContinuousOn s (Set.Icc a b))
    (h : ∀ V ∈ Set.Icc a b, s V ≤ z V) (h' : ∀ V ∈ Set.Ioo a b, s V < z V) : Delo s b a < -Delo z a b ∧
      (volume (regionBetween s z (Set.Ioc a b))).toReal = -(Delo z a b + Delo s b a) := by
  have e := med hab.le hs hz h
  have hi : ∀ {u : ℝ → ℝ}, ContinuousOn u (Set.Icc a b) → IntervalIntegrable u volume a b := fun hu =>
    ContinuousOn.intervalIntegrable (by rwa [Set.uIcc_of_le hab.le])
  have e' : Delo s b a = ∫ x in a..b, s x := by rw [Delo, intervalIntegral.integral_symm, neg_neg]
  have hp := intervalIntegral.intervalIntegral_pos_of_pos_on ((hi hz).sub (hi hs))
    (fun x hx => sub_pos.2 (h' x hx)) hab
  rw [intervalIntegral.integral_sub (hi hz) (hi hs)] at hp
  rw [e, e', Delo]
  constructor <;> linarith

example := zanka (fun _ => 2) (fun _ => 1) 0 1 (by norm_num) continuousOn_const continuousOn_const (fun _ _ => by norm_num)
  (fun _ _ => by norm_num)

/-- Prenos toplote q brez dela: telo pri T₁ jo odda, telo pri T₂ < T₁ jo prejme. Drugi zakon dovoli q natanko tedaj, ko je
q ≥ 0, torej ne teče s hladnejšega na toplejše.
trditev: FIZ-SS-2/termodinamika#smer-toplote
besedilo: »Sama od sebe toplota vedno teče le s toplejšega na hladnejše telo« -/
theorem smer (q T₁ T₂ : ℝ) (h₂ : 0 < T₂) (h : T₂ < T₁) : Drugi q q T₁ T₂ ↔ 0 ≤ q := by
  rw [Drugi, div_le_div_iff₀ (h₂.trans h) h₂]
  constructor
  · intro e; by_contra hc; nlinarith [mul_pos (neg_pos.2 (not_le.1 hc)) (sub_pos.2 h)]
  · intro e; exact mul_le_mul_of_nonneg_left h.le e

example := smer 1 400 300 (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Kviz 1.
trditev: FIZ-SS-2/termodinamika#kviz-pod-ena
besedilo: »Noben stroj ne more vse toplote spremeniti v delo: del mora oditi v hladnejše telo, zato je $\eta < 1$.« -/
theorem kviz_pod_ena (A Q₁ Q₂ T₁ T₂ : ℝ) (h₁ : 0 < T₁) (h₂ : 0 < T₂) (h : Stroj A Q₁ Q₂) (hd : Drugi Q₁ Q₂ T₁ T₂) :
    A ≠ Q₁ ∧ 0 < Q₂ ∧ eta A Q₁ < 1 := by
  have o := oddana A Q₁ Q₂ T₁ T₂ h₁ h₂ h hd
  exact ⟨o.2.ne, o.1, (div_lt_one h.prejme).2 o.2⟩

example := kviz_pod_ena 1 4 3 400 300 (by norm_num) (by norm_num) ⟨by norm_num, by norm_num [Prvi]⟩ (by norm_num [Drugi])

/-- Kviz 2, napaka 0,70.
trditev: FIZ-SS-2/termodinamika#kviz-izguba
besedilo: »To je $\dfrac{Q_2}{Q_1}$, delež, ki gre v izgubo, ne v delo.« -/
theorem kviz_izguba : (1400 / 2000 : ℝ) = 0.70 ∧ (1400 / 2000 : ℝ) = 1 - eta 600 2000 := by norm_num [eta]

/-- Kviz 2, napaka 0,43.
trditev: FIZ-SS-2/termodinamika#kviz-odvedena
besedilo: »To je $\dfrac{A}{Q_2}$. Izkoristek primerjamo s prejeto toploto $Q_1$.« -/
theorem kviz_odvedena : |(600 / 1400 : ℝ) - 0.43| < 0.005 ∧ (600 / 1400 : ℝ) ≠ eta 600 2000 := by norm_num [eta, abs_lt]

/-- Kviz 2, napaka 1,43; izkoristek stroja z Q₂ ≥ 0 ni večji od 1.
trditev: FIZ-SS-2/termodinamika#kviz-obratno
besedilo: »To je $\dfrac{Q_1}{Q_2}$. Izkoristek ne more biti večji od $1$.« -/
theorem kviz_obratno : |(2000 / 1400 : ℝ) - 1.43| < 0.005 ∧ ∀ A Q₁ Q₂, Stroj A Q₁ Q₂ → 0 ≤ Q₂ → eta A Q₁ ≤ 1 :=
  ⟨by norm_num [abs_lt], fun A Q₁ Q₂ h h2 => (div_le_one h.prejme).2 (by linarith [h.e])⟩

example := kviz_obratno.2 600 2000 1400 ⟨by norm_num, by norm_num [Prvi]⟩ (by norm_num)

/-- Kviz 2.
trditev: FIZ-SS-2/termodinamika#kviz-motor
besedilo: »$A = 2000\,\mathrm{J} - 1400\,\mathrm{J} = 600\,\mathrm{J}$, $\eta = \dfrac{600\,\mathrm{J}}{2000\,\mathrm{J}} = 0{,}30$.« -/
theorem kviz_motor (A : ℝ) (h : Stroj A 2000 1400) : A = 2000 - 1400 ∧ A = 600 ∧ eta A 2000 = 600 / 2000 ∧
    eta A 2000 = 0.30 := by
  have e : A = 600 := by linarith [h.e]
  subst e; norm_num [eta]

example := kviz_motor 600 ⟨by norm_num, by norm_num [Prvi]⟩

/-- Kviz 3: brez toplote je sprememba enaka delu, zato je nič le pri A = 0.
trditev: FIZ-SS-2/termodinamika#kviz-tudi-delo
besedilo: »Notranja energija se spremeni tudi z delom. $Q = 0$ ne pomeni $\Delta W_n = 0$.« -/
theorem kviz_tudi_delo (A Q d : ℝ) (h : Prvi A Q d) (hQ : Q = 0) : d = A ∧ (d = 0 ↔ A = 0) := by
  have e : d = A := by unfold Prvi at h; linarith
  exact ⟨e, by rw [e]⟩

example := kviz_tudi_delo 5 0 5 (by norm_num [Prvi]) rfl

/-- Kviz 3: stiskanje pri stalnem tlaku p > 0 brez toplote.
trditev: FIZ-SS-2/termodinamika#kviz-stiskanje
besedilo: »Pri stiskanju je $A > 0$, zato $\Delta W_n = A > 0$.« -/
theorem kviz_stiskanje (p V₁ V₂ d : ℝ) (hp : 0 < p) (hV : V₂ < V₁) (h : Prvi (Delo (fun _ => p) V₁ V₂) 0 d) :
    0 < Delo (fun _ => p) V₁ V₂ ∧ d = Delo (fun _ => p) V₁ V₂ ∧ 0 < d := by
  have := (predznak_dela p V₁ V₂ hp).1.2 hV
  unfold Prvi at h; refine ⟨this, ?_, ?_⟩ <;> linarith

example := kviz_stiskanje 1 2 1 1 (by norm_num) (by norm_num) (by rw [delo_stalen]; norm_num [Prvi])

/-- Kviz 3: tlak je poljubna zvezna funkcija p > 0; W₁, W₂ sta notranji energiji.
trditev: FIZ-SS-2/termodinamika#kviz-hitro-stiskanje
besedilo: »Pri $Q = 0$ je $\Delta W_n = A$. Pri stiskanju zrak delo prejme, $A$ je pozitiven, zato notranja energija« -/
theorem kviz_hitro (p : ℝ → ℝ) (a b W₁ W₂ : ℝ) (hab : a < b) (hc : ContinuousOn p (Set.Icc a b))
    (hp : ∀ V ∈ Set.Icc a b, 0 < p V) (h : Prvi (Delo p b a) 0 (W₂ - W₁)) :
    W₂ - W₁ = Delo p b a ∧ 0 < Delo p b a ∧ W₁ < W₂ := by
  have := brez_toplote p a b _ hab hc hp h
  exact ⟨this.1, this.1 ▸ this.2, by linarith [this.2]⟩

example := kviz_hitro (fun _ => 1) 0 1 1 2 (by norm_num) continuousOn_const (fun _ _ => by norm_num)
  (by rw [delo_stalen]; norm_num [Prvi])

/-- Kviz 4: 88 % je več kot dvakratna prava meja 40 %.
trditev: FIZ-SS-2/termodinamika#kviz-previsoko
besedilo: »$88\,\%$ je za tak stroj veliko previsoko; temperatura mora biti v kelvinih.« -/
theorem kviz_previsoko : |(1 - 27 / 227 : ℝ) - 0.88| < 0.005 ∧ etaM (K 227) (K 27) < 1 - 27 / 227 ∧
    2 * etaM (K 227) (K 27) < 0.88 := by norm_num [etaM, K, abs_lt]

/-- Kviz 4.
trditev: FIZ-SS-2/termodinamika#kviz-kelvini
besedilo: »Temperature morajo biti v kelvinih: $\eta_{\max} = 1 - \dfrac{300}{500} = 0{,}40$, torej $40\,\%$.« -/
theorem kviz_kelvini : etaM (K 227) (K 27) = 1 - 300 / 500 ∧ etaM (K 227) (K 27) = 0.40 ∧ (0.40 : ℝ) = 40 / 100 := by
  norm_num [etaM, K]

/-- Kviz 5, izgubljeni del.
trditev: FIZ-SS-2/termodinamika#kviz-izgubljeni-del
besedilo: »To je del, ki odide kot toplota: $0{,}75 \cdot 50$ €.« -/
theorem kviz_izgubljeni : (0.75 * 50 : ℝ) = 37.50 ∧ (1 - 0.25 : ℝ) * 50 = 37.50 := by norm_num

/-- Kviz 5, 50 € od 50 € je izkoristek 1.
trditev: FIZ-SS-2/termodinamika#kviz-ves-bencin
besedilo: »To bi pomenilo izkoristek $100\,\%$« -/
theorem kviz_ves (η : ℝ) : η * 50 = 50 ↔ η = 1 := by constructor <;> intro h <;> linarith

/-- Kviz 5.
trditev: FIZ-SS-2/termodinamika#kviz-bencin
besedilo: »V delo gre $\eta \cdot 50$ € $= 0{,}25 \cdot 50$ € $= 12{,}50$ €, preostanek odide kot toplota.« -/
theorem kviz_bencin (η : ℝ) (h : η = 25 / 100) : η * 50 = 0.25 * 50 ∧ η * 50 = 12.50 ∧ 50 - η * 50 = 37.50 := by
  rw [h]; norm_num

example := kviz_bencin 0.25 (by norm_num)

/-- Kviz 6, napaka 1100.
trditev: FIZ-SS-2/termodinamika#kviz-napacen-predznak
besedilo: »Delo ima napačen predznak. Plin se razširi, zato je $A = -p\,\Delta V < 0$.« -/
theorem kviz_napacen : 1.0 * 10 ^ 5 * (5.0 * L - 2.0 * L) + 800 = 1100 ∧
    Delo (fun _ => 1.0 * 10 ^ 5) (2.0 * L) (5.0 * L) = -(1.0 * 10 ^ 5 * (5.0 * L - 2.0 * L)) ∧
      Delo (fun _ => 1.0 * 10 ^ 5) (2.0 * L) (5.0 * L) < 0 := by
  rw [delo_stalen]; norm_num [L]

/-- Kviz 6, napaka 300.
trditev: FIZ-SS-2/termodinamika#kviz-velikost-dela
besedilo: »To je velikost dela $p\,\Delta V$, ne sprememba notranje energije.« -/
theorem kviz_velikost : 1.0 * 10 ^ 5 * (5.0 * L - 2.0 * L) = 300 ∧ (300 : ℝ) ≠ 500 := by norm_num [L]

/-- Kviz 6, napaka −300.
trditev: FIZ-SS-2/termodinamika#kviz-delo-ne-energija
besedilo: »To je delo $A$, ki ga plin prejme, ne sprememba notranje energije.« -/
theorem kviz_delo : Delo (fun _ => 1.0 * 10 ^ 5) (2.0 * L) (5.0 * L) = -300 ∧
    ¬ Prvi (Delo (fun _ => 1.0 * 10 ^ 5) (2.0 * L) (5.0 * L)) 800 (-300) := by
  rw [delo_stalen]; norm_num [L, Prvi]

/-- Kviz 6.
trditev: FIZ-SS-2/termodinamika#kviz-razpenjanje
besedilo: »$A = -p\,\Delta V = -1{,}0 \cdot 10^5\,\mathrm{Pa} \cdot 3{,}0 \cdot 10^{-3}\,\mathrm{m^3} = -300\,\mathrm{J}$, $\Delta W_n = A + Q = -300\,\mathrm{J} + 800\,\mathrm{J} = 500\,\mathrm{J}$.« -/
theorem kviz_razpenjanje (d : ℝ) (h : Prvi (Delo (fun _ => 1.0 * 10 ^ 5) (2.0 * L) (5.0 * L)) 800 d) :
    Delo (fun _ => 1.0 * 10 ^ 5) (2.0 * L) (5.0 * L) = -(1.0 * 10 ^ 5) * (3.0 / 10 ^ 3) ∧
      Delo (fun _ => 1.0 * 10 ^ 5) (2.0 * L) (5.0 * L) = -300 ∧ d = -300 + 800 ∧ d = 500 := by
  have e := kviz_delo.1
  rw [e] at h ⊢; unfold Prvi at h
  refine ⟨by norm_num, rfl, ?_, ?_⟩ <;> linarith

example := kviz_razpenjanje 500 (by rw [kviz_delo.1]; norm_num [Prvi])

/-- Kviz 7: bat prejme 200 J, torej je delo −A, ki ga plin odda, 200 J.
trditev: FIZ-SS-2/termodinamika#kviz-oddano-delo
besedilo: »Plin delo oddaja, zato je delo, ki ga prejme, $A = -200\,\mathrm{J}$.« -/
theorem kviz_oddano (p S s V₁ V₂ : ℝ) (hV : V₂ - V₁ = S * s) (h : p * S * s = 200) : Delo (fun _ => p) V₁ V₂ = -200 := by
  rw [(prejeto_delo p S s V₁ V₂ hV).2, h]

example := kviz_oddano 200 1 1 1 2 (by norm_num) (by norm_num)

/-- Kviz 8, napaka s Celzijem 94,9 %.
trditev: FIZ-SS-2/termodinamika#kviz-turbina-celzij
besedilo: »Temperature morajo biti v kelvinih: $T_1 = 800\,\mathrm{K}$, $T_2 = 300\,\mathrm{K}$.« -/
theorem kviz_turbina_c : |(100 * (1 - 27 / 527) : ℝ) - 94.9| < 0.05 ∧ K 527 = 800 ∧ K 27 = 300 := by norm_num [K, abs_lt]

/-- Kviz 8, napaka 37,5 %; pri največjem izkoristku je Q₂/Q₁ = T₂/T₁.
trditev: FIZ-SS-2/termodinamika#kviz-turbina-delez
besedilo: »To je $\dfrac{T_2}{T_1}$, delež toplote, ki odide v hladnejše telo« -/
theorem kviz_turbina_d (A Q₁ Q₂ : ℝ) (h : Stroj A Q₁ Q₂) (he : eta A Q₁ = etaM (K 527) (K 27)) :
    100 * (K 27 / K 527) = 37.5 ∧ Q₂ / Q₁ = K 27 / K 527 := by
  refine ⟨by norm_num [K], ?_⟩
  rw [(izkoristek A Q₁ Q₂ h).2.1, etaM] at he; linarith

example := kviz_turbina_d 5 8 3 ⟨by norm_num, by norm_num [Prvi]⟩ (by norm_num [eta, etaM, K])

/-- Kviz 8.
trditev: FIZ-SS-2/termodinamika#kviz-turbina
besedilo: »$\eta_{\max} = 1 - \dfrac{T_2}{T_1} = 1 - \dfrac{300\,\mathrm{K}}{800\,\mathrm{K}} = 0{,}625 = 62{,}5\,\%$« -/
theorem kviz_turbina : etaM (K 527) (K 27) = 1 - 300 / 800 ∧ etaM (K 527) (K 27) = 0.625 ∧ (0.625 : ℝ) = 62.5 / 100 := by
  norm_num [etaM, K]

end Evklid.Lekcije.FIZ_SS_2.Termodinamika
