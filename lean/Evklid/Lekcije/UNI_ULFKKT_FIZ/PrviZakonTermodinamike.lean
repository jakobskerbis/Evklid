/-
vir: content/lessons/UNI-ULFKKT-FIZ/prvi-zakon-termodinamike.md
sha256: 6bdf59385823f6ad76b9e8bb0df22720e477b6d54f8d186578a7758c660fc451
Model: količine so realna števila v osnovnih enotah SI; `L` in `bar` sta faktorja, `R` = 8,314. `Plin p V n T` je plinska enačba pV = nRT.
Prvi zakon `Prvi Q A W₁ W₂` pravi W₂ − W₁ = Q + A (`prvi_zakon` ga izpelje iz ohranitve skupne energije sistema in okolice); Q in A sta prejeta toplota in prejeto delo.
`Delo p V₁ V₂` = −∫p dV je prejeto delo, p je tlak kot funkcija prostornine (izpeljano iz sile pS na bat v `delo_na_batu`). Notranja energija idealnega plina
je `Wn cV n T` = nC_VT (izpeljano do konstante iz stalne C_V v `energija_do_konstante`). Posebne spremembe so strukture `Izohora`, `Izobara`, `Izoterma`; adiabata je
strukture `Adiabata`: stanja p(s), V(s), T(s) za s ∈ [a, b] s plinsko enačbo in prvim zakonom nC_V T' = −p V' (δQ = 0), κ = (C_V + R)/C_V.
»≈« je dokazan z mejo na zapisana mesta (na polovici zadnjega mesta z ≤).
Ni v Leanu: da naravni zakoni držijo za resnične snovi; definicije pojmov (sistem, okolica, funkcija stanja, toplota); mikroskopski opis notranje energije;
da dogovor ΔU = q + w uporablja tudi IUPAC; Joule-Thomsonov pojav; izmerjena sežigna toplota 3230 kJ/mol; naloga »Zdaj ti« kot navodilo; graf, zgodbe,
primerjava z bančnim računom, besedila nalog in odgovori, ki samo ponovijo prejšnje korake.
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false

namespace Evklid.Lekcije.UNI_ULFKKT_FIZ.PrviZakonTermodinamike

open MeasureTheory

/-! ## Količine in zakoni -/

/-- Splošna plinska konstanta. -/
noncomputable def R : ℝ := 8.314
/-- Liter v kubičnih metrih. -/
noncomputable def L : ℝ := 1 / 1000
/-- Bar v paskalih. -/
noncomputable def bar : ℝ := 10 ^ 5
/-- Plinska enačba. -/
def Plin (p V n T : ℝ) : Prop := p * V = n * R * T
/-- Prvi zakon: sprememba notranje energije je prejeta toplota plus prejeto delo. -/
def Prvi (Q A W₁ W₂ : ℝ) : Prop := W₂ - W₁ = Q + A
/-- Delo, ki ga plin prejme, ko gre prostornina od V₁ do V₂ pri tlaku p(V). -/
noncomputable def Delo (p : ℝ → ℝ) (V₁ V₂ : ℝ) : ℝ := -∫ V in V₁..V₂, p V
/-- Notranja energija n molov idealnega plina s stalno C_V. -/
noncomputable def Wn (cV n T : ℝ) : ℝ := n * cV * T

/-- Izohorna sprememba (V stalna) z n moli plina. -/
structure Izohora (cV n V T₁ T₂ Q A : ℝ) : Prop where
  delo : ∃ p : ℝ → ℝ, A = Delo p V V
  prvi : Prvi Q A (Wn cV n T₁) (Wn cV n T₂)
/-- Izobarna sprememba (p stalen). -/
structure Izobara (cV n p V₁ V₂ T₁ T₂ Q A : ℝ) : Prop where
  z : Plin p V₁ n T₁
  k : Plin p V₂ n T₂
  delo : A = Delo (fun _ => p) V₁ V₂
  prvi : Prvi Q A (Wn cV n T₁) (Wn cV n T₂)
/-- Reverzibilna izotermna sprememba: tlak je ves čas nRT/V. -/
structure Izoterma (cV n T V₁ V₂ Q A : ℝ) : Prop where
  delo : A = Delo (fun V => n * R * T / V) V₁ V₂
  prvi : Prvi Q A (Wn cV n T) (Wn cV n T)
/-- pomozno -/
theorem R_poz : 0 < R := by norm_num [R]
/-- pomozno -/
theorem delo_stalen (p V₁ V₂ : ℝ) : Delo (fun _ => p) V₁ V₂ = -(p * (V₂ - V₁)) := by
  rw [Delo, intervalIntegral.integral_const, smul_eq_mul, mul_comm]
/-- pomozno -/
theorem delo_enaka (p : ℝ → ℝ) (V : ℝ) : Delo p V V = 0 := by simp [Delo]
/-- pomozno -/
theorem delo_ln (c V₁ V₂ : ℝ) (h1 : 0 < V₁) (h2 : 0 < V₂) : Delo (fun V => c / V) V₁ V₂ = -(c * Real.log (V₂ / V₁)) := by
  unfold Delo
  simp only [div_eq_mul_inv]
  rw [intervalIntegral.integral_const_mul, integral_inv_of_pos h1 h2, div_eq_mul_inv]
/-- pomozno -/
theorem izohora_e {cV n V T₁ T₂ Q A : ℝ} (h : Izohora cV n V T₁ T₂ Q A) : A = 0 ∧ Q = n * cV * (T₂ - T₁) := by
  obtain ⟨p, hp⟩ := h.delo
  rw [delo_enaka] at hp
  have := h.prvi
  unfold Prvi Wn at this
  exact ⟨hp, by rw [hp] at this; linarith⟩
/-- pomozno -/
theorem izobara_e {cV n p V₁ V₂ T₁ T₂ Q A : ℝ} (h : Izobara cV n p V₁ V₂ T₁ T₂ Q A) :
    A = -(p * (V₂ - V₁)) ∧ A = -(n * R * (T₂ - T₁)) ∧ Q = n * (cV + R) * (T₂ - T₁) := by
  have a := h.z
  have b := h.k
  have d := h.prvi
  unfold Plin at a b
  unfold Prvi Wn at d
  have e := h.delo
  rw [delo_stalen] at e
  have e' : A = -(n * R * (T₂ - T₁)) := by rw [e]; linear_combination a - b
  exact ⟨e, e', by rw [e'] at d; linear_combination -d⟩
/-- pomozno -/
theorem izoterma_e {cV n T V₁ V₂ Q A : ℝ} (h1 : 0 < V₁) (h2 : 0 < V₂) (h : Izoterma cV n T V₁ V₂ Q A) :
    A = -(n * R * T * Real.log (V₂ / V₁)) ∧ Q = -A := by
  have d := h.prvi
  unfold Prvi at d
  exact ⟨by rw [h.delo, delo_ln _ _ _ h1 h2], by linarith⟩
/-- pomozno -/
theorem izobara_p (cV n p V₁ V₂ T₁ T₂ Q A : ℝ) (a : p * V₁ = n * R * T₁) (b : p * V₂ = n * R * T₂) (hA : A = -(p * (V₂ - V₁)))
    (hQ : Q = n * (cV + R) * (T₂ - T₁)) : Izobara cV n p V₁ V₂ T₁ T₂ Q A :=
  ⟨a, b, by rw [delo_stalen, hA], by unfold Prvi Wn; rw [hQ, hA]; linear_combination b - a⟩
/-- pomozno -/
theorem izohora_p (cV n V T₁ T₂ : ℝ) : Izohora cV n V T₁ T₂ (n * cV * (T₂ - T₁)) 0 :=
  ⟨⟨fun _ => 1, by rw [delo_enaka]⟩, by unfold Prvi Wn; ring⟩
/-- pomozno -/
theorem izoterma_p (cV n T V₁ V₂ : ℝ) : Izoterma cV n T V₁ V₂ (-Delo (fun V => n * R * T / V) V₁ V₂) (Delo (fun V => n * R * T / V) V₁ V₂) :=
  ⟨rfl, by unfold Prvi; ring⟩

/-! ## Razlaga -/

/-- Tabela: iz ene same bilance energije (telo dobi delo A in toploto Q): v mehaniki (W_n stalna, Q = 0) je A = ΔW_k + ΔW_p, v termodinamiki (telo kot
celota miruje na isti višini) je ΔW_n = Q + A.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#zakon-tabela
besedilo: »| zakon | $A = \Delta W_k + \Delta W_p$ | $\Delta W_n = Q + A$ |« -/
theorem zakon_tabela (Wk₁ Wk₂ Wp₁ Wp₂ W₁ W₂ Q A : ℝ) (h : (Wk₂ + Wp₂ + W₂) - (Wk₁ + Wp₁ + W₁) = Q + A) :
    (W₂ = W₁ ∧ Q = 0 → A = (Wk₂ - Wk₁) + (Wp₂ - Wp₁)) ∧ (Wk₂ = Wk₁ ∧ Wp₂ = Wp₁ → W₂ - W₁ = Q + A) :=
  ⟨fun ⟨a, b⟩ => by linarith, fun ⟨a, b⟩ => by linarith⟩
example := zakon_tabela 0 3 0 2 7 7 0 5 (by norm_num)
example := (zakon_tabela 0 3 0 2 7 7 0 5 (by norm_num)).1 ⟨rfl, rfl⟩
example := (zakon_tabela 1 1 2 2 7 12 2 3 (by norm_num)).2 ⟨rfl, rfl⟩
/-- pomozno -/
theorem energija_konst (U : ℝ → ℝ) (n cV : ℝ) (h : ∀ T, 0 < T → HasDerivAt U (n * cV) T) (T₁ T₂ : ℝ) (h1 : 0 < T₁) (h2 : 0 < T₂) :
    U T₂ - U T₁ = n * cV * (T₂ - T₁) := by
  rw [← intervalIntegral.integral_eq_sub_of_hasDerivAt (f := U) (f' := fun _ => n * cV)
    (fun T hT => h T (lt_of_lt_of_le (lt_min h1 h2) hT.1)) intervalIntegrable_const, intervalIntegral.integral_const, smul_eq_mul, mul_comm]
/-- Razlaga 2: če je C_V = (1/n)dW/dT stalna, je W(T) = nC_VT + konstanta (T > 0).
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#energija-do-konstante
besedilo: »Naj ima idealni plin stalno $C_V$; potem je $W_n = nC_VT$ (do konstante)« -/
theorem energija_do_konstante (U : ℝ → ℝ) (n cV : ℝ) (h : ∀ T, 0 < T → HasDerivAt U (n * cV) T) : ∃ c, ∀ T, 0 < T → U T = Wn cV n T + c :=
  ⟨U 1 - n * cV, fun T hT => by have := energija_konst U n cV h 1 T one_pos hT; unfold Wn; linarith⟩
/-- pomozno -/
theorem U_prica (n cV c : ℝ) (T : ℝ) : HasDerivAt (fun T => n * cV * T + c) (n * cV) T := by
  simpa using ((hasDerivAt_id' T).const_mul (n * cV)).add_const c
example := energija_do_konstante (fun T => 2 * R * T + 5) 2 R (fun T _ => U_prica 2 R 5 T)
/-- Razlaga 2: za vsaki stanji (p₁, V₁, T₁), (p₂, V₂, T₂) iste množine plina, tudi z različnima prostorninama.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#sprememba-energije
besedilo: »$$\Delta W_n = nC_V\Delta T \quad\text{za vsako spremembo idealnega plina,}$$« -/
theorem sprememba_energije (U : ℝ → ℝ) (n cV p₁ V₁ T₁ p₂ V₂ T₂ : ℝ) (hn : 0 < n) (h : ∀ T, 0 < T → HasDerivAt U (n * cV) T)
    (hp1 : 0 < p₁) (hV1 : 0 < V₁) (hp2 : 0 < p₂) (hV2 : 0 < V₂) (a : Plin p₁ V₁ n T₁) (b : Plin p₂ V₂ n T₂) :
    U T₂ - U T₁ = n * cV * (T₂ - T₁) := by
  have hR := R_poz
  have t : ∀ p V T : ℝ, 0 < p → 0 < V → Plin p V n T → 0 < T := fun p V T hp hV h => by
    have : 0 < n * R * T := by rw [← h]; positivity
    exact pos_of_mul_pos_right this (by positivity)
  exact energija_konst U n cV h T₁ T₂ (t _ _ _ hp1 hV1 a) (t _ _ _ hp2 hV2 b)
example := sprememba_energije (fun T => 1 * R * T + 5) 1 R R 1 1 R 2 2 one_pos (fun T _ => U_prica 1 R 5 T) R_poz one_pos R_poz two_pos
  (by unfold Plin; ring) (by unfold Plin; ring)
/-- Razlaga 3: bat s ploščino S pri legi x (V = V₀ + Sx): delo sile p(V)·S na poti od x₁ do x₂ je integral p po prostornini.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#delo-na-batu
besedilo: »Plin v valju z batom s ploščino $S$ deluje na bat s silo $pS$. Ko se bat premakne za $\mathrm{d}x$, plin opravi delo $pS\,\mathrm{d}x = p\,\mathrm{d}V$.« -/
theorem delo_na_batu (p : ℝ → ℝ) (V₀ S x₁ x₂ : ℝ) :
    ∫ x in x₁..x₂, p (V₀ + S * x) * S = ∫ V in (V₀ + S * x₁)..(V₀ + S * x₂), p V := by
  rw [intervalIntegral.integral_mul_const, mul_comm, intervalIntegral.mul_integral_comp_add_mul]
/-- Razlaga 3: prejeto delo je nasprotno delu, ki ga sila pS opravi na batu.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#prejeto-delo
besedilo: »$$A = -\int_{V_1}^{V_2} p\,\mathrm{d}V.$$« -/
theorem prejeto_delo (p : ℝ → ℝ) (V₀ S x₁ x₂ V₁ V₂ A : ℝ) (h1 : V₁ = V₀ + S * x₁) (h2 : V₂ = V₀ + S * x₂)
    (hA : A = -∫ x in x₁..x₂, p (V₀ + S * x) * S) : A = -∫ V in V₁..V₂, p V := by
  rw [hA, delo_na_batu, h1, h2]
example := prejeto_delo (fun _ => 1) 1 2 0 3 1 7 _ (by norm_num) (by norm_num) rfl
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
/-- Razlaga 3: za zvezen tlak p > 0 je delo pri stiskanju (od b do a < b) pozitivno, pri razširjanju negativno; delo plina A' = −A je
ploščina pod krivuljo; pri stalnem tlaku je A = −pΔV.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#predznak-ploscina
besedilo: »Pri stiskanju ($\mathrm{d}V < 0$) plin delo prejme ($A > 0$), pri razširjanju ga odda ($A < 0$). Delo, ki ga plin opravi, je $A' = -A = \int p\,\mathrm{d}V$, in je enako **ploščini pod krivuljo** v diagramu $p(V)$. Pri stalnem tlaku je $A = -p\,\Delta V$.« -/
theorem predznak_ploscina : (∀ (p : ℝ → ℝ) (a b : ℝ), a < b → ContinuousOn p (Set.Icc a b) → (∀ V ∈ Set.Icc a b, 0 < p V) →
      0 < Delo p b a ∧ Delo p a b < 0 ∧ -Delo p a b = ∫ V in a..b, p V ∧
        -Delo p a b = (volume (regionBetween 0 p (Set.Ioc a b))).toReal) ∧
    ∀ p V₁ V₂ : ℝ, Delo (fun _ => p) V₁ V₂ = -(p * (V₂ - V₁)) := by
  refine ⟨fun p a b hab hc hp => ?_, delo_stalen⟩
  have e := med hab.le (f := 0) (g := p) continuousOn_const hc fun x hx => (hp x hx).le
  have hpos : 0 < ∫ x in a..b, p x := intervalIntegral.intervalIntegral_pos_of_pos_on
    (ContinuousOn.intervalIntegrable (by rwa [Set.uIcc_of_le hab.le])) (fun x hx => hp x (Set.Ioo_subset_Icc_self hx)) hab
  simp only [Pi.zero_apply, intervalIntegral.integral_zero, sub_zero] at e
  refine ⟨?_, ?_, by rw [Delo, neg_neg], by rw [e, Delo, neg_neg]⟩
  · rw [Delo, intervalIntegral.integral_symm, neg_neg]; exact hpos
  · rw [Delo]; linarith
example := predznak_ploscina.1 (fun _ => 1) 0 1 one_pos continuousOn_const (fun _ _ => one_pos)

/-- Tlak, ki med razširjanjem z 1 L na 3 L enakomerno pade z 2 bar na 1 bar. -/
noncomputable def pada (V : ℝ) : ℝ := 2 * bar - (V - 1 * L) / (2 * L) * bar
/-- Premisli: pri stalnih 2 bar plin opravi 400 J, pri enakomernem padanju na 1 bar pa 300 J med istima prostorninama.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#stalni-ali-padajoci
besedilo: »Pri stalnem tlaku: ploščina pod krivuljo v diagramu $p(V)$ je večja, ker tlak ves čas ostane pri najvišji vrednosti. Delo torej ni odvisno le od začetne in končne prostornine, temveč od poti, zato delo ni funkcija stanja.« -/
theorem stalni_ali_padajoci : pada (1 * L) = 2 * bar ∧ pada (3 * L) = 1 * bar ∧ -Delo pada (1 * L) (3 * L) = 300 ∧
    -Delo (fun _ => 2 * bar) (1 * L) (3 * L) = 400 ∧ -Delo pada (1 * L) (3 * L) < -Delo (fun _ => 2 * bar) (1 * L) (3 * L) := by
  have e : -Delo pada (1 * L) (3 * L) = 300 := by
    have h : ∀ V ∈ Set.uIcc (1 * L) (3 * L), HasDerivAt (fun V : ℝ => 2 * bar * V - (V - 1 * L) ^ 2 / (2 * (2 * L)) * bar) (pada V) V := by
      intro V _
      have a := ((hasDerivAt_id' V).const_mul (2 * bar)).sub (((((hasDerivAt_id' V).sub_const (1 * L)).pow 2).div_const (2 * (2 * L))).mul_const bar)
      refine a.congr_deriv ?_
      unfold pada L; norm_num; ring_nf; simp
    rw [Delo, neg_neg, intervalIntegral.integral_eq_sub_of_hasDerivAt h (Continuous.intervalIntegrable (by unfold pada; fun_prop) _ _)]
    norm_num [L, bar]
  refine ⟨by norm_num [pada], by norm_num [pada, L, bar], e, ?_, ?_⟩
  · rw [delo_stalen]; norm_num [L, bar]
  · rw [e, delo_stalen]; norm_num [L, bar]
/-- Razlaga 5: skupna energija sistema (W) in okolice (E) se ohrani, okolica odda toploto Q in delo A.
besedilo-kratko: samostojen obrazec v lekciji
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#prvi-zakon
besedilo: »$$\Delta W_n = Q + A,$$« -/
theorem prvi_zakon (W₁ W₂ E₁ E₂ Q A : ℝ) (h : W₁ + E₁ = W₂ + E₂) (hE : E₂ = E₁ - Q - A) : W₂ - W₁ = Q + A := by linarith
example := prvi_zakon 1 6 10 5 2 3 (by norm_num) (by norm_num)
/-- Razlaga 5: pri krožni spremembi (W₂ = W₁) je Q + A = 0, zato krog, ki odda delo (A < 0), prejme toploto Q > 0.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#krozna-perpetuum
besedilo: »pri krožni spremembi je $Q + A = 0$, zato stroj, ki bi v ciklu oddajal delo brez prejete toplote (perpetuum mobile prve vrste), ni mogoč.« -/
theorem krozna_perpetuum (W Q A : ℝ) (h : Prvi Q A W W) : Q + A = 0 ∧ ¬(A < 0 ∧ Q ≤ 0) := by
  unfold Prvi at h
  exact ⟨by linarith, fun ⟨a, b⟩ => by linarith⟩
example := krozna_perpetuum 7 3 (-3) (by norm_num [Prvi])
/-- Razlaga 5: W = −A je delo, ki ga sistem opravi; zapisa ΔU = Q + A in ΔU = Q − W povesta isto.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#dogovor-predznaka
besedilo: »V strojništvu pogosto pišejo $\Delta U = Q - W$, kjer je $W$ delo, ki ga **opravi** sistem; fizika je enaka, le predznak dela je obrnjen.« -/
theorem dogovor_predznaka (U₁ U₂ Q A W : ℝ) (hW : W = -A) : U₂ - U₁ = Q - W ↔ Prvi Q A U₁ U₂ := by
  rw [hW, Prvi, sub_neg_eq_add]
example := dogovor_predznaka 1 6 2 3 (-3) rfl

/-! ## Posebne spremembe -/
/-- Razlaga 6: izohorna sprememba.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#izohorna
besedilo: »**Izohorna** ($V$ stalna): $A = 0$, $Q = \Delta W_n = nC_V\Delta T$.« -/
theorem izohorna (cV n V T₁ T₂ Q A : ℝ) (h : Izohora cV n V T₁ T₂ Q A) :
    A = 0 ∧ Q = Wn cV n T₂ - Wn cV n T₁ ∧ Q = n * cV * (T₂ - T₁) := by
  obtain ⟨a, b⟩ := izohora_e h
  exact ⟨a, by rw [b]; unfold Wn; ring, b⟩
example := izohorna 20 1 1 300 400 _ _ (izohora_p 20 1 1 300 400)
/-- pomozno -/
theorem izobara_z : Izobara R 1 R 1 2 1 2 (2 * R) (-R) := izobara_p _ _ _ _ _ _ _ _ _ (by ring) (by ring) (by ring) (by ring)
/-- Razlaga 6: izobarna sprememba; C_p je določen s Q = nC_pΔT (n ≠ 0, ΔT ≠ 0).
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#izobarna
besedilo: »**Izobarna** ($p$ stalen): $A = -p\Delta V = -nR\Delta T$, $Q = nC_p\Delta T$, $\Delta W_n = nC_V\Delta T$. Iz prvega zakona je $Q = \Delta W_n - A = nC_V\Delta T + nR\Delta T$; primerjava s $Q = nC_p\Delta T$ da **Mayerjevo zvezo** $C_p = C_V + R$.« -/
theorem izobarna (cV cp n p V₁ V₂ T₁ T₂ Q A : ℝ) (hn : n ≠ 0) (hT : T₂ - T₁ ≠ 0) (h : Izobara cV n p V₁ V₂ T₁ T₂ Q A)
    (hc : Q = n * cp * (T₂ - T₁)) : A = -(p * (V₂ - V₁)) ∧ A = -(n * R * (T₂ - T₁)) ∧ Wn cV n T₂ - Wn cV n T₁ = n * cV * (T₂ - T₁) ∧
      Q = (Wn cV n T₂ - Wn cV n T₁) - A ∧ Q = n * cV * (T₂ - T₁) + n * R * (T₂ - T₁) ∧ cp = cV + R := by
  obtain ⟨a, b, c⟩ := izobara_e h
  have d := h.prvi
  unfold Prvi at d
  refine ⟨a, b, by unfold Wn; ring, by linarith, by rw [c]; ring, ?_⟩
  exact mul_left_cancel₀ (mul_ne_zero hn hT) (by linear_combination c - hc)
example := izobarna R (2 * R) 1 R 1 2 1 2 _ _ one_ne_zero (by norm_num) izobara_z (by ring)
/-- Razlaga 6: izotermna sprememba, prejeto delo.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#izotermna
besedilo: »**Izotermna** ($T$ stalna): $\Delta W_n = 0$, zato $Q = -A$. Pri reverzibilni spremembi je $p = nRT/V$, zato« -/
theorem izotermna (cV n T V₁ V₂ Q A : ℝ) (h : Izoterma cV n T V₁ V₂ Q A) : Wn cV n T - Wn cV n T = 0 ∧ Q = -A ∧
    ∀ p V : ℝ, V ≠ 0 → (Plin p V n T ↔ p = n * R * T / V) := by
  have d := h.prvi
  unfold Prvi at d
  exact ⟨sub_self _, by linarith, fun p V hV => by rw [Plin, eq_div_iff hV]⟩
example := izotermna 20 1 300 1 2 _ _ (izoterma_p 20 1 300 1 2)
example := (izotermna 20 1 300 1 2 _ _ (izoterma_p 20 1 300 1 2)).2.2 1 1 one_ne_zero
/-- Razlaga 6: integral pri izotermni spremembi (V₁, V₂ > 0).
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#izotermno-delo
besedilo: »$$A = -\int_{V_1}^{V_2}\frac{nRT}{V}\,\mathrm{d}V = -nRT\ln\frac{V_2}{V_1}.$$« -/
theorem izotermno_delo (n T V₁ V₂ A : ℝ) (h1 : 0 < V₁) (h2 : 0 < V₂) (h : A = -∫ V in V₁..V₂, n * R * T / V) :
    A = -(n * R * T * Real.log (V₂ / V₁)) := by
  rw [h]; exact delo_ln _ _ _ h1 h2
example := izotermno_delo 1 300 1 2 _ one_pos two_pos rfl

/-- Reverzibilna adiabatna sprememba n molov idealnega plina s stalno C_V: stanja (p, V, T)(s), s ∈ [a, b]; plinska enačba velja ves čas,
prvi zakon brez toplote je nC_V dT = −p dV. -/
structure Adiabata (n cV : ℝ) (p V T : ℝ → ℝ) (a b : ℝ) : Prop where
  hn : 0 < n
  hc : 0 < cV
  hab : a ≤ b
  plin : ∀ s ∈ Set.Icc a b, Plin (p s) (V s) n (T s)
  hV : ∀ s ∈ Set.Icc a b, 0 < V s
  hT : ∀ s ∈ Set.Icc a b, 0 < T s
  dV : ∀ s ∈ Set.Icc a b, DifferentiableAt ℝ V s
  dT : ∀ s ∈ Set.Icc a b, DifferentiableAt ℝ T s
  prvi : ∀ s ∈ Set.Icc a b, n * cV * deriv T s = -(p s * deriv V s)

/-- Adiabatni eksponent κ = C_p/C_V, C_p = C_V + R. -/
noncomputable def kap (cV : ℝ) : ℝ := (cV + R) / cV
/-- pomozno -/
theorem kap_e {cV : ℝ} (hc : 0 < cV) : R / cV = kap cV - 1 := by unfold kap; field_simp; ring
/-- pomozno -/
theorem kap_1 {cV : ℝ} (hc : 0 < cV) : 1 < kap cV := by have := kap_e hc; have := div_pos R_poz hc; linarith
/-- ln T + (κ − 1) ln V je stalen, ker je dT/T = −(κ − 1)dV/V.
pomozno -/
theorem adi_ln {n cV : ℝ} {p V T : ℝ → ℝ} {a b : ℝ} (h : Adiabata n cV p V T a b) :
    (∀ s ∈ Set.Icc a b, deriv T s / T s = -((kap cV - 1) * (deriv V s / V s))) ∧
    ∀ s ∈ Set.Icc a b, Real.log (T s) + (kap cV - 1) * Real.log (V s) = Real.log (T a) + (kap cV - 1) * Real.log (V a) := by
  have hn := h.hn
  have hc := h.hc
  have hR := R_poz
  have d : ∀ s ∈ Set.Icc a b, deriv T s / T s = -((kap cV - 1) * (deriv V s / V s)) := by
    intro s hs
    have h1 := h.hV s hs
    have h2 := h.hT s hs
    have e := h.prvi s hs
    have g := h.plin s hs
    unfold Plin at g
    rw [← kap_e hc]
    have : p s = n * R * T s / V s := by rw [eq_div_iff h1.ne', g]
    rw [this] at e
    field_simp at e ⊢
    linear_combination e
  refine ⟨d, ?_⟩
  have g : ∀ s ∈ Set.Icc a b, HasDerivAt (fun s => Real.log (T s) + (kap cV - 1) * Real.log (V s)) 0 s := by
    intro s hs
    have := ((h.dT s hs).hasDerivAt.log (h.hT s hs).ne').add (((h.dV s hs).hasDerivAt.log (h.hV s hs).ne').const_mul (kap cV - 1))
    refine this.congr_deriv ?_
    rw [d s hs]; ring
  exact constant_of_has_deriv_right_zero (fun s hs => (g s hs).continuousAt.continuousWithinAt)
    fun s hs => (g s (Set.Ico_subset_Icc_self hs)).hasDerivWithinAt
/-- pomozno -/
theorem adi_T {n cV : ℝ} {p V T : ℝ → ℝ} {a b : ℝ} (h : Adiabata n cV p V T a b) (s : ℝ) (hs : s ∈ Set.Icc a b) :
    T s * V s ^ (kap cV - 1) = T a * V a ^ (kap cV - 1) := by
  have ha : a ∈ Set.Icc a b := ⟨le_rfl, h.hab⟩
  have e := (adi_ln h).2 s hs
  have r : ∀ s ∈ Set.Icc a b, T s * V s ^ (kap cV - 1) = Real.exp (Real.log (T s) + (kap cV - 1) * Real.log (V s)) := fun s hs => by
    rw [Real.exp_add, Real.exp_log (h.hT s hs), Real.rpow_def_of_pos (h.hV s hs), mul_comm (Real.log _)]
  rw [r s hs, r a ha, e]
/-- pomozno -/
theorem adi_p {n cV : ℝ} {p V T : ℝ → ℝ} {a b : ℝ} (h : Adiabata n cV p V T a b) (s : ℝ) (hs : s ∈ Set.Icc a b) :
    p s * V s ^ kap cV = p a * V a ^ kap cV := by
  have ha : a ∈ Set.Icc a b := ⟨le_rfl, h.hab⟩
  have r : ∀ s ∈ Set.Icc a b, p s * V s ^ kap cV = n * R * (T s * V s ^ (kap cV - 1)) := fun s hs => by
    have g := h.plin s hs
    unfold Plin at g
    have hv := h.hV s hs
    rw [← mul_assoc, ← g, Real.rpow_sub hv, Real.rpow_one]; field_simp
  rw [r s hs, r a ha, adi_T h s hs]

/-- Zgled adiabate: prostornina. -/
noncomputable def eV (V₁ c s : ℝ) : ℝ := V₁ * Real.exp (c * s)
/-- Zgled adiabate: temperatura. -/
noncomputable def eT (cV T₁ c s : ℝ) : ℝ := T₁ * Real.exp (-(R / cV) * c * s)
/-- Zgled adiabate: tlak. -/
noncomputable def ep (n cV V₁ T₁ c s : ℝ) : ℝ := n * R * eT cV T₁ c s / eV V₁ c s
/-- Adiabata, pri kateri se prostornina spreminja kot V₁·exp(cs).
pomozno -/
theorem adi_prica (n cV V₁ T₁ c b : ℝ) (hn : 0 < n) (hc : 0 < cV) (h1 : 0 < V₁) (h2 : 0 < T₁) (hb : 0 ≤ b) :
    Adiabata n cV (ep n cV V₁ T₁ c) (eV V₁ c) (eT cV T₁ c) 0 b := by
  have q : ∀ B k s : ℝ, HasDerivAt (fun s => B * Real.exp (k * s)) (B * (Real.exp (k * s) * k)) s := fun B k s => by
    simpa using (((hasDerivAt_id' s).const_mul k).exp).const_mul B
  refine ⟨hn, hc, hb, fun s _ => ?_, fun s _ => by unfold eV; positivity, fun s _ => by unfold eT; positivity, fun s _ => (q _ _ s).differentiableAt,
    fun s _ => (q _ _ s).differentiableAt, fun s _ => ?_⟩
  · unfold Plin ep eV; field_simp
  · unfold ep eV eT
    rw [(q _ _ s).deriv, (q _ _ s).deriv]
    have := Real.exp_pos (c * s)
    field_simp
/-- pomozno -/
theorem adi_z : Adiabata 1 R (ep 1 R 1 1 1) (eV 1 1) (eT R 1 1) 0 1 := adi_prica 1 R 1 1 1 1 one_pos R_poz one_pos one_pos zero_le_one

/-- Adiabatna sprememba: ΔW_n = A; pri stiskanju (V_b < V_a) se plin segreje, pri razširjanju ohladi.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#adiabatna
besedilo: »**Adiabatna** (brez izmenjave toplote, $Q = 0$): $\Delta W_n = A$. Pri stiskanju se plin segreje, pri razširjanju ohladi.« -/
theorem adiabatna (n cV : ℝ) (p V T : ℝ → ℝ) (a b A : ℝ) (h : Adiabata n cV p V T a b) (hA : Prvi 0 A (Wn cV n (T a)) (Wn cV n (T b))) :
    Wn cV n (T b) - Wn cV n (T a) = A ∧ (V b < V a → T a < T b) ∧ (V a < V b → T b < T a) := by
  have ha : a ∈ Set.Icc a b := ⟨le_rfl, h.hab⟩
  have hb : b ∈ Set.Icc a b := ⟨h.hab, le_rfl⟩
  have e := adi_T h b hb
  have k := sub_pos.2 (kap_1 h.hc)
  have ta := h.hT a ha
  have va := h.hV a ha
  have vb := h.hV b hb
  refine ⟨by unfold Prvi at hA; linarith, fun hv => ?_, fun hv => ?_⟩
  · have := Real.rpow_lt_rpow vb.le hv k
    have p1 := Real.rpow_pos_of_pos vb (kap cV - 1)
    by_contra hh; push Not at hh
    nlinarith [mul_le_mul_of_nonneg_right hh p1.le, mul_lt_mul_of_pos_left this ta]
  · have := Real.rpow_lt_rpow va.le hv k
    have p1 := Real.rpow_pos_of_pos vb (kap cV - 1)
    by_contra hh; push Not at hh
    nlinarith [mul_le_mul_of_nonneg_right hh p1.le, mul_lt_mul_of_pos_left this ta]
example := adiabatna 1 R _ _ _ 0 1 _ adi_z (show _ = _ from (zero_add _).symm)
example := (adiabatna 1 R _ _ _ 0 1 _ adi_z (show _ = _ from (zero_add _).symm)).2.2 (by simp [eV])
/-- Razlaga 6: enačbi adiabate; κ je C_p/C_V s C_p = C_V + R.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#enacbi-adiabate
besedilo: »$$pV^\kappa = \text{konst.}, \qquad TV^{\kappa - 1} = \text{konst.}, \qquad \kappa = \frac{C_p}{C_V}.$$« -/
theorem enacbi_adiabate (n cV cp κ : ℝ) (p V T : ℝ → ℝ) (a b : ℝ) (h : Adiabata n cV p V T a b) (hc : cp = cV + R) (hκ : κ = cp / cV) :
    ∀ s ∈ Set.Icc a b, p s * V s ^ κ = p a * V a ^ κ ∧ T s * V s ^ (κ - 1) = T a * V a ^ (κ - 1) := by
  rw [hκ, hc]
  exact fun s hs => ⟨adi_p h s hs, adi_T h s hs⟩
example := enacbi_adiabate 1 R _ _ _ _ _ 0 1 adi_z rfl rfl
example := enacbi_adiabate 1 R _ _ _ _ _ 0 1 adi_z rfl rfl 1 ⟨zero_le_one, le_rfl⟩

/-- Izpeljava: δQ = 0, plinska enačba, R/C_V = κ − 1, ločitev spremenljivk (odvod po parametru s) in integracija.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#izpeljava-adiabate
besedilo: »iz $\delta Q = 0$ sledi $nC_V\,\mathrm{d}T = -p\,\mathrm{d}V = -\frac{nRT}{V}\mathrm{d}V$. Ker je $R/C_V = (C_p - C_V)/C_V = \kappa - 1$, je $\frac{\mathrm{d}T}{T} = -(\kappa - 1)\frac{\mathrm{d}V}{V}$; integracija da $TV^{\kappa-1} = \text{konst.}$, s $T = pV/(nR)$ pa $pV^\kappa = \text{konst.}$« -/
theorem izpeljava_adiabate (n cV cp κ : ℝ) (p V T : ℝ → ℝ) (a b : ℝ) (h : Adiabata n cV p V T a b) (hc : cp = cV + R) (hκ : κ = cp / cV) :
    R / cV = (cp - cV) / cV ∧ (cp - cV) / cV = κ - 1 ∧ ∀ s ∈ Set.Icc a b, n * cV * deriv T s = -(p s * deriv V s) ∧
      -(p s * deriv V s) = -(n * R * T s / V s * deriv V s) ∧ deriv T s / T s = -((κ - 1) * (deriv V s / V s)) ∧
      T s * V s ^ (κ - 1) = T a * V a ^ (κ - 1) ∧ T s = p s * V s / (n * R) ∧ p s * V s ^ κ = p a * V a ^ κ := by
  have hc0 := h.hc
  have hn := h.hn
  have hR := R_poz
  rw [hκ, hc]
  refine ⟨by rw [add_sub_cancel_left], by field_simp, fun s hs => ⟨h.prvi s hs, ?_, (adi_ln h).1 s hs, adi_T h s hs, ?_, adi_p h s hs⟩⟩
  · rw [← h.plin s hs, mul_div_cancel_right₀ _ (h.hV s hs).ne']
  · rw [h.plin s hs]; field_simp
example := izpeljava_adiabate 1 R _ _ _ _ _ 0 1 adi_z rfl rfl
example := (izpeljava_adiabate 1 R _ _ _ _ _ 0 1 adi_z rfl rfl).2.2 1 ⟨zero_le_one, le_rfl⟩
/-- Razlaga 6: delo pri adiabatni spremembi (Q = 0) s temperaturama in s produktoma pV.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#adiabatno-delo
besedilo: »Delo je $A = \Delta W_n = nC_V(T_2 - T_1) = \dfrac{p_2V_2 - p_1V_1}{\kappa - 1}$, ker je $nC_VT = \frac{C_V}{R}pV = \frac{pV}{\kappa - 1}$.« -/
theorem adiabatno_delo (n cV p₁ V₁ T₁ p₂ V₂ T₂ A : ℝ) (hc : 0 < cV) (h1 : Plin p₁ V₁ n T₁) (h2 : Plin p₂ V₂ n T₂)
    (hA : Prvi 0 A (Wn cV n T₁) (Wn cV n T₂)) : A = Wn cV n T₂ - Wn cV n T₁ ∧ A = n * cV * (T₂ - T₁) ∧
      A = (p₂ * V₂ - p₁ * V₁) / (kap cV - 1) ∧ n * cV * T₁ = cV / R * (p₁ * V₁) ∧ cV / R * (p₁ * V₁) = p₁ * V₁ / (kap cV - 1) := by
  have hR := R_poz
  unfold Prvi at hA
  rw [← kap_e hc, h1, h2]
  have e : A = n * cV * (T₂ - T₁) := by unfold Wn at hA; linarith
  exact ⟨by linarith, e, by rw [e]; field_simp, by field_simp, by field_simp⟩
example := adiabatno_delo 1 R R 1 1 (4 * R) (1 / 2) 2 R R_poz (by unfold Plin; ring) (by unfold Plin; ring) (by unfold Prvi Wn; ring)
/-- Naklona v diagramu p(V): p = c·V^(−κ) (adiabata) in p = c'/V (izoterma) skozi isto točko (V₀, p₀).
pomozno -/
theorem naklona (κ V₀ p₀ : ℝ) (hV : 0 < V₀) : HasDerivAt (fun V => p₀ * V₀ ^ κ * V ^ (-κ)) (-(κ * (p₀ / V₀))) V₀ ∧
    HasDerivAt (fun V => p₀ * V₀ / V) (-(p₀ / V₀)) V₀ := by
  constructor
  · refine ((Real.hasDerivAt_rpow_const (p := -κ) (Or.inl hV.ne')).const_mul (p₀ * V₀ ^ κ)).congr_deriv ?_
    rw [Real.rpow_sub hV, Real.rpow_neg hV.le, Real.rpow_one]
    have := Real.rpow_pos_of_pos hV κ
    field_simp
  · refine ((hasDerivAt_id' V₀).fun_inv hV.ne' |>.const_mul (p₀ * V₀)).congr_deriv ?_ |>.congr_of_eventuallyEq ?_
    · field_simp
    · exact Filter.Eventually.of_forall fun V => by simp [div_eq_mul_inv]
/-- Razlaga 6: κ > 1, zato je adiabata skozi isto točko (p₀, V₀ > 0) bolj strma (naklona sta negativna, adiabatni je po velikosti večji).
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#strmejsa-adiabata
besedilo: »Ker je $\kappa > 1$, je adiabata v diagramu $p(V)$ bolj strma od izoterme skozi isto točko.« -/
theorem strmejsa (cV V₀ p₀ : ℝ) (hc : 0 < cV) (hV : 0 < V₀) (hp : 0 < p₀) : 1 < kap cV ∧
    |deriv (fun V => p₀ * V₀ / V) V₀| < |deriv (fun V => p₀ * V₀ ^ kap cV * V ^ (-kap cV)) V₀| := by
  have k := kap_1 hc
  obtain ⟨a, b⟩ := naklona (kap cV) V₀ p₀ hV
  have q : 0 < p₀ / V₀ := by positivity
  refine ⟨k, ?_⟩
  rw [a.deriv, b.deriv, abs_neg, abs_neg, abs_of_pos q, abs_of_pos (by positivity)]
  nlinarith
example := strmejsa R 1 1 R_poz one_pos one_pos
/-- Premisli: za isti ΔT potrebuje plin pri stalnem tlaku za nRΔT več toplote kot v trdni jeklenki.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#jeklenka-ali-bat
besedilo: »Pri stalnem tlaku se plin med segrevanjem razširja in opravlja delo na okolico ($nR\Delta T$). Toplota mora pokriti enako povečanje notranje energije $nC_V\Delta T$ in še to delo, zato je $C_p = C_V + R$.« -/
theorem jeklenka_ali_bat (cV cp n p V V₁ V₂ T₁ T₂ Q A Q' A' : ℝ) (hn : 0 < n) (hT : T₁ < T₂) (h : Izobara cV n p V₁ V₂ T₁ T₂ Q A)
    (h' : Izohora cV n V T₁ T₂ Q' A') (hc : Q = n * cp * (T₂ - T₁)) : -A = n * R * (T₂ - T₁) ∧ Q = n * cV * (T₂ - T₁) + -A ∧
      Q = Q' + n * R * (T₂ - T₁) ∧ Q' < Q ∧ cp = cV + R := by
  obtain ⟨a, b, c⟩ := izobara_e h
  have q := (izohora_e h').2
  have hR := R_poz
  have := sub_pos.2 hT
  have w : 0 < n * R * (T₂ - T₁) := by positivity
  have e : Q = Q' + n * R * (T₂ - T₁) := by rw [c, q]; ring
  exact ⟨by rw [b, neg_neg], by rw [c, b]; ring, e, by linarith, (izobarna cV cp n p V₁ V₂ T₁ T₂ Q A hn.ne' this.ne' h hc).2.2.2.2.2⟩
example := jeklenka_ali_bat R (2 * R) 1 R 1 1 2 1 2 _ _ _ _ one_pos (by norm_num) izobara_z (izohora_p R 1 1 1 2) (by ring)

/-! ## Entalpija in krožne spremembe -/

/-- Entalpija H = W_n + pV. -/
def H (W p V : ℝ) : ℝ := W + p * V
/-- Razlaga 7: pri stalnem tlaku (edino delo je prostorninsko) je ΔH = Q_p, z vsemi vmesnimi koraki.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#entalpija
besedilo: »**Trditev:** če zaprt sistem preide iz enega stanja v drugo pri stalnem tlaku $p$, ki je enak zunanjemu, in opravlja le prostorninsko delo, potem je $\Delta H = Q_p$. *Dokaz:* $A = -p\Delta V$, zato $Q_p = \Delta W_n - A = \Delta W_n + p\Delta V = \Delta(W_n + pV) = \Delta H$, ker je $p$ stalen.« -/
theorem entalpija (W₁ W₂ p V₁ V₂ Q A : ℝ) (hA : A = Delo (fun _ => p) V₁ V₂) (h : Prvi Q A W₁ W₂) :
    A = -(p * (V₂ - V₁)) ∧ Q = (W₂ - W₁) - A ∧ (W₂ - W₁) - A = (W₂ - W₁) + p * (V₂ - V₁) ∧
      (W₂ - W₁) + p * (V₂ - V₁) = (W₂ + p * V₂) - (W₁ + p * V₁) ∧ H W₂ p V₂ - H W₁ p V₁ = Q := by
  rw [delo_stalen] at hA
  unfold Prvi at h
  refine ⟨hA, by linarith, by rw [hA]; ring, by ring, ?_⟩
  unfold H; rw [hA] at h; linarith
example := entalpija 0 5 2 1 2 7 (-2) (by rw [delo_stalen]; norm_num) (by norm_num [Prvi])
/-- Razlaga 8: krog iz N korakov (stanja z energijami W₀, …, W_N = W₀) ima ΣQ = −ΣA; delo plina po zgornji krivulji g od a do b in nazaj po spodnji f
je ploščina med krivuljama.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#krozna-sprememba
besedilo: »Pri krožni spremembi se sistem vrne v začetno stanje, zato je $\Delta W_n = 0$ in $Q_{\text{cel}} = -A_{\text{cel}}$. Delo, ki ga plin opravi v enem ciklu, je ploščina, ki jo cikel obkroža v diagramu $p(V)$.« -/
theorem krozna_sprememba : (∀ (N : ℕ) (W Q A : ℕ → ℝ), (∀ i < N, Prvi (Q i) (A i) (W i) (W (i + 1))) → W N = W 0 →
      ∑ i ∈ Finset.range N, Q i = -∑ i ∈ Finset.range N, A i) ∧
    ∀ (f g : ℝ → ℝ) (a b : ℝ), a ≤ b → ContinuousOn f (Set.Icc a b) → ContinuousOn g (Set.Icc a b) → (∀ V ∈ Set.Icc a b, f V ≤ g V) →
      -(Delo g a b + Delo f b a) = (volume (regionBetween f g (Set.Ioc a b))).toReal := by
  refine ⟨fun N W Q A h hW => ?_, fun f g a b hab hf hg h => ?_⟩
  · have e := Finset.sum_range_sub W N
    rw [Finset.sum_congr rfl fun i hi => h i (Finset.mem_range.1 hi), Finset.sum_add_distrib, hW, sub_self] at e
    linarith
  · rw [med hab hf hg h, Delo, Delo, intervalIntegral.integral_symm a b]; ring
/-- pomozno -/
theorem krog_prica (i : ℕ) : Prvi ((-1) ^ i) ((-1) ^ i) ((-1) ^ (i + 1)) ((-1) ^ (i + 1 + 1)) := by unfold Prvi; ring
example := krozna_sprememba.1 2 (fun i => (-1) ^ (i + 1)) (fun i => (-1) ^ i) (fun i => (-1) ^ i) (fun i _ => krog_prica i) (by norm_num)
example := krozna_sprememba.2 (fun _ => 1) (fun _ => 2) 0 1 zero_le_one continuousOn_const continuousOn_const (fun _ _ => one_le_two)

/-! ## Rešeni primeri -/
/-- Primer 1, obrazca.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#valj-obrazca
besedilo: »$A = -p\,\Delta V$, $\Delta W_n = Q + A$« -/
theorem valj_obrazca (p V₁ V₂ Q A W₁ W₂ : ℝ) (hA : A = Delo (fun _ => p) V₁ V₂) (h : Prvi Q A W₁ W₂) :
    A = -(p * (V₂ - V₁)) ∧ W₂ - W₁ = Q + A := ⟨by rw [hA, delo_stalen], h⟩
example := valj_obrazca 2 1 2 7 (-2) 0 5 (by rw [delo_stalen]; norm_num) (by norm_num [Prvi])
/-- Primer 1: sprememba prostornine z 2,0 L na 5,0 L.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#valj-prostornina
besedilo: »$\Delta V = 3{,}0\,\mathrm{L} = 3{,}0 \cdot 10^{-3}\,\mathrm{m^3}$« -/
theorem valj_prostornina : 5.0 * L - 2.0 * L = 3.0 * L ∧ 3.0 * L = 3.0 / 10 ^ 3 := by norm_num [L]
/-- Primer 1: prejeto delo pri 1,0·10⁵ Pa od 2,0 L do 5,0 L; plin opravi nasprotno delo.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#valj-delo
besedilo: »$A = -1{,}0 \cdot 10^5\,\mathrm{Pa} \cdot 3{,}0 \cdot 10^{-3}\,\mathrm{m^3} = -300\,\mathrm{J}$; plin opravi $300\,\mathrm{J}$ dela na okolico.« -/
theorem valj_delo : Delo (fun _ => 1.0 * 10 ^ 5) (2.0 * L) (5.0 * L) = -(1.0 * 10 ^ 5 * (3.0 / 10 ^ 3)) ∧
    Delo (fun _ => 1.0 * 10 ^ 5) (2.0 * L) (5.0 * L) = -300 ∧ -Delo (fun _ => 1.0 * 10 ^ 5) (2.0 * L) (5.0 * L) = 300 := by
  rw [delo_stalen]; norm_num [L]
/-- Primer 1: sprememba notranje energije pri Q = +800 J.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#valj-energija
besedilo: »$\Delta W_n = 800\,\mathrm{J} - 300\,\mathrm{J} = 500\,\mathrm{J}$.« -/
theorem valj_energija (W₁ W₂ : ℝ) (h : Prvi 800 (Delo (fun _ => 1.0 * 10 ^ 5) (2.0 * L) (5.0 * L)) W₁ W₂) :
    W₂ - W₁ = 800 - 300 ∧ W₂ - W₁ = 500 := by
  rw [valj_delo.2.1] at h; unfold Prvi at h; constructor <;> linarith
example := valj_energija 0 500 (by rw [valj_delo.2.1]; norm_num [Prvi])
/-- Primer 2, obrazci.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#izoterma-obrazci
besedilo: »$A = -nRT\ln\dfrac{V_2}{V_1}$, $\Delta W_n = 0$, $Q = -A$, $p = \dfrac{nRT}{V}$« -/
theorem izoterma_obrazci (cV n T V₁ V₂ Q A p : ℝ) (h1 : 0 < V₁) (h2 : 0 < V₂) (h : Izoterma cV n T V₁ V₂ Q A) :
    A = -(n * R * T * Real.log (V₂ / V₁)) ∧ Wn cV n T - Wn cV n T = 0 ∧ Q = -A ∧ (Plin p V₂ n T ↔ p = n * R * T / V₂) := by
  obtain ⟨a, b⟩ := izoterma_e h1 h2 h
  exact ⟨a, sub_self _, b, (izotermna cV n T V₁ V₂ Q A h).2.2 p V₂ h2.ne'⟩
example := izoterma_obrazci 20 1 300 1 2 _ _ 1 one_pos two_pos (izoterma_p 20 1 300 1 2)
/-- Primer 2: produkt nRT.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#izoterma-nrt
besedilo: »$nRT = 0{,}50 \cdot 8{,}314 \cdot 300\,\mathrm{J} \approx 1247\,\mathrm{J}$« -/
theorem izoterma_nrt : 0.50 * R * 300 = 0.50 * 8.314 * 300 ∧ |0.50 * R * 300 - 1247| < 0.5 := by norm_num [R, abs_lt]
/-- pomozno -/
theorem ln3 : 1.0986122 < Real.log 3 ∧ Real.log 3 < 1.0986123 := by
  constructor <;> linarith [Real.log_three_gt_d9, Real.log_three_lt_d9]
/-- pomozno -/
theorem ln10 : 2.302585 < Real.log 10 ∧ Real.log 10 < 2.302586 := by
  rw [show (10 : ℝ) = 2 * 5 by norm_num, Real.log_mul (by norm_num) (by norm_num)]
  constructor <;> linarith [Real.log_two_gt_d9, Real.log_two_lt_d9, Real.log_five_gt_d9, Real.log_five_lt_d9]
/-- pomozno -/
theorem iz2 {cV Q A : ℝ} (h : Izoterma cV 0.50 300 (10 * L) (30 * L) Q A) : A = -(1247.1 * Real.log 3) ∧ Q = -A := by
  obtain ⟨a, b⟩ := izoterma_e (by norm_num [L]) (by norm_num [L]) h
  refine ⟨?_, b⟩
  rw [a, show 30 * L / (10 * L) = 3 by norm_num [L]]; norm_num [R]
/-- Primer 2: delo pri razširjanju z 10 L na 30 L (natančno in z zaokroženima vrednostma).
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#izoterma-delo
besedilo: »$A = -1247\,\mathrm{J} \cdot \ln 3 = -1247\,\mathrm{J} \cdot 1{,}099 \approx -1370\,\mathrm{J}$; plin opravi $A' \approx 1370\,\mathrm{J}$ dela.« -/
theorem izoterma_delo (cV Q A : ℝ) (h : Izoterma cV 0.50 300 (10 * L) (30 * L) Q A) :
    A = -(0.50 * R * 300 * Real.log 3) ∧ |Real.log 3 - 1.099| < 0.0005 ∧ |(-1247 * 1.099 : ℝ) - (-1370)| < 0.5 ∧ |A - (-1370)| < 0.5 ∧
      |-A - 1370| < 0.5 := by
  have e := (iz2 h).1
  have l := ln3
  refine ⟨by rw [e]; norm_num [R], ?_, by norm_num [abs_lt], ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith
example := izoterma_delo 20 _ _ (izoterma_p 20 0.50 300 (10 * L) (30 * L))
/-- Primer 2: prejeta toplota.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#izoterma-toplota
besedilo: »je $\Delta W_n = 0$ in $Q = -A \approx +1370\,\mathrm{J}$.« -/
theorem izoterma_toplota (cV Q A : ℝ) (h : Izoterma cV 0.50 300 (10 * L) (30 * L) Q A) :
    Wn cV 0.50 300 - Wn cV 0.50 300 = 0 ∧ Q = -A ∧ |Q - 1370| < 0.5 := by
  have a := izoterma_delo cV Q A h
  exact ⟨sub_self _, (iz2 h).2, by rw [(iz2 h).2]; exact a.2.2.2.2⟩
example := izoterma_toplota 20 _ _ (izoterma_p 20 0.50 300 (10 * L) (30 * L))
/-- Primer 2: končni tlak in njegovo razmerje z začetnim.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#izoterma-tlak
besedilo: »Končni tlak iz plinske enačbe: $p_2 = 1247\,\mathrm{J} / 0{,}030\,\mathrm{m^3} \approx 4{,}16 \cdot 10^4\,\mathrm{Pa}$ (tretjina začetnega $1{,}25 \cdot 10^5\,\mathrm{Pa}$).« -/
theorem izoterma_tlak (p₁ p₂ : ℝ) (h1 : Plin p₁ (10 * L) 0.50 300) (h2 : Plin p₂ (30 * L) 0.50 300) :
    |1247 / 0.030 - 4.16 * 10 ^ 4| < (0.005 * 10 ^ 4 : ℝ) ∧ |p₂ - 4.16 * 10 ^ 4| < 0.005 * 10 ^ 4 ∧ p₂ = p₁ / 3 ∧
      |p₁ - 1.25 * 10 ^ 5| < 0.005 * 10 ^ 5 := by
  have a : p₁ = 124710 := by unfold Plin R L at h1; norm_num at h1 ⊢; linarith
  have b : p₂ = 41570 := by unfold Plin R L at h2; norm_num at h2 ⊢; linarith
  rw [a, b]; norm_num [abs_lt]
example := izoterma_tlak 124710 41570 (by norm_num [Plin, R, L]) (by norm_num [Plin, R, L])
/-- pomozno -/
theorem kap5 : kap (5 / 2 * R) = 1.40 := by norm_num [kap, R]
/-- pomozno -/
theorem cv5 : 0 < 5 / 2 * R := by norm_num [R]
/-- Končni vrednosti pri adiabati med stanjema a in b.
pomozno -/
theorem adi_konec {n cV : ℝ} {p V T : ℝ → ℝ} {a b : ℝ} (h : Adiabata n cV p V T a b) :
    T b = T a * (V a / V b) ^ (kap cV - 1) ∧ p b = p a * (V a / V b) ^ kap cV := by
  have ha : a ∈ Set.Icc a b := ⟨le_rfl, h.hab⟩
  have hb : b ∈ Set.Icc a b := ⟨h.hab, le_rfl⟩
  have va := h.hV a ha
  have vb := h.hV b hb
  rw [Real.div_rpow va.le vb.le, Real.div_rpow va.le vb.le]
  have p1 := Real.rpow_pos_of_pos vb (kap cV - 1)
  have p2 := Real.rpow_pos_of_pos vb (kap cV)
  exact ⟨by rw [← mul_div_assoc, eq_div_iff p1.ne', adi_T h b hb], by rw [← mul_div_assoc, eq_div_iff p2.ne', adi_p h b hb]⟩
/-- Obratno: razmerje prostornin iz razmerja temperatur.
pomozno -/
theorem adi_razmerje {n cV : ℝ} {p V T : ℝ → ℝ} {a b : ℝ} (h : Adiabata n cV p V T a b) : V a / V b = (T b / T a) ^ (1 / (kap cV - 1)) := by
  have ha : a ∈ Set.Icc a b := ⟨le_rfl, h.hab⟩
  have hb : b ∈ Set.Icc a b := ⟨h.hab, le_rfl⟩
  have k := sub_pos.2 (kap_1 h.hc)
  have q : 0 < V a / V b := div_pos (h.hV a ha) (h.hV b hb)
  rw [(adi_konec h).1, mul_div_cancel_left₀ _ (h.hT a ha).ne', ← Real.rpow_mul q.le, mul_one_div_cancel k.ne', Real.rpow_one]
/-- Primer 3, obrazci (adiabatno, izotermno, obratno).
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#dizel-obrazci
besedilo: »$T_2 = T_1\left(\dfrac{V_1}{V_2}\right)^{\kappa - 1}$, $p_2 = p_1\left(\dfrac{V_1}{V_2}\right)^{\kappa}$, $A = \Delta W_n = \dfrac{p_2V_2 - p_1V_1}{\kappa - 1}$; izotermno $A = nRT\ln\dfrac{V_1}{V_2}$; obratno $\dfrac{V_1}{V_2} = \left(\dfrac{T_2'}{T_1}\right)^{1/(\kappa - 1)}$« -/
theorem dizel_obrazci (n cV : ℝ) (p V T : ℝ → ℝ) (a b A Q' A' : ℝ) (h : Adiabata n cV p V T a b)
    (hA : Prvi 0 A (Wn cV n (T a)) (Wn cV n (T b))) (h' : Izoterma cV n (T a) (V a) (V b) Q' A') :
    T b = T a * (V a / V b) ^ (kap cV - 1) ∧ p b = p a * (V a / V b) ^ kap cV ∧ A = Wn cV n (T b) - Wn cV n (T a) ∧
      A = (p b * V b - p a * V a) / (kap cV - 1) ∧ A' = n * R * T a * Real.log (V a / V b) ∧
      V a / V b = (T b / T a) ^ (1 / (kap cV - 1)) := by
  have ha : a ∈ Set.Icc a b := ⟨le_rfl, h.hab⟩
  have hb : b ∈ Set.Icc a b := ⟨h.hab, le_rfl⟩
  have d := adiabatno_delo n cV _ _ _ _ _ _ A h.hc (h.plin a ha) (h.plin b hb) hA
  refine ⟨(adi_konec h).1, (adi_konec h).2, d.1, d.2.2.1, ?_, adi_razmerje h⟩
  rw [(izoterma_e (h.hV a ha) (h.hV b hb) h').1, ← inv_div (V a) (V b), Real.log_inv]; ring
example := dizel_obrazci 1 R _ _ _ 0 1 _ _ _ adi_z (show _ = _ from (zero_add _).symm) (izoterma_p _ _ _ _ _)

/-- Podatki dizelskega motorja: dvoatomni zrak s C_V = 5R/2, od 1,0 L, 1,0·10⁵ Pa in 300 K adiabatno do 0,10 L. -/
structure Dizel (n : ℝ) (p V T : ℝ → ℝ) (a b : ℝ) : Prop where
  adi : Adiabata n (5 / 2 * R) p V T a b
  V₁ : V a = 1.0 * L
  p₁ : p a = 1.0 * 10 ^ 5
  T₁ : T a = 300
  V₂ : V b = 0.10 * L

/-- Množina zraka v valju dizelskega motorja. -/
noncomputable def nd : ℝ := 100 / (R * 300)
/-- pomozno -/
theorem dizel_prica : Dizel nd (ep nd (5 / 2 * R) (1.0 * L) 300 (-1)) (eV (1.0 * L) (-1)) (eT (5 / 2 * R) 300 (-1)) 0 (Real.log 10) := by
  have hR := R_poz
  refine ⟨adi_prica nd (5 / 2 * R) (1.0 * L) 300 (-1) (Real.log 10) (by unfold nd; positivity) cv5 (by norm_num [L]) (by norm_num)
    (Real.log_nonneg (by norm_num)), by simp [eV], ?_, by simp [eT], ?_⟩
  · simp only [ep, eV, eT, nd, mul_zero, Real.exp_zero, mul_one]; norm_num [L, R]
  · rw [eV, neg_one_mul, Real.exp_neg, Real.exp_log (by norm_num)]; norm_num [L]
/-- pomozno -/
theorem raz {n : ℝ} {p V T : ℝ → ℝ} {a b : ℝ} (h : Dizel n p V T a b) : V a / V b = 10 := by rw [h.V₁, h.V₂]; norm_num [L]
/-- pomozno -/
theorem p04 : 2.51188 < (10 : ℝ) ^ (0.40 : ℝ) ∧ (10 : ℝ) ^ (0.40 : ℝ) < 2.51189 := by
  have e : ((10 : ℝ) ^ (0.40 : ℝ)) ^ 5 = 100 := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]; norm_num
  have p : 0 < (10 : ℝ) ^ (0.40 : ℝ) := by positivity
  exact ⟨lt_of_pow_lt_pow_left₀ 5 p.le (by rw [e]; norm_num), lt_of_pow_lt_pow_left₀ 5 (by norm_num) (by rw [e]; norm_num)⟩
/-- pomozno -/
theorem p14 : (10 : ℝ) ^ (1.40 : ℝ) = 10 * 10 ^ (0.40 : ℝ) := by
  rw [show (1.40 : ℝ) = 1 + 0.40 by norm_num, Real.rpow_add (by norm_num), Real.rpow_one]
/-- pomozno -/
theorem dizel_e {n : ℝ} {p V T : ℝ → ℝ} {a b : ℝ} (h : Dizel n p V T a b) :
    T b = 300 * 10 ^ (0.40 : ℝ) ∧ p b = 1.0 * 10 ^ 5 * 10 ^ (1.40 : ℝ) := by
  have e := adi_konec h.adi
  rw [raz h, kap5, h.T₁, h.p₁] at e
  exact ⟨by rw [e.1]; norm_num, e.2⟩
/-- Primer 3: kompresijsko razmerje.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#dizel-razmerje
besedilo: »Kompresijsko razmerje je $V_1/V_2 = 10$; nastopa v obeh adiabatnih enačbah.« -/
theorem dizel_razmerje (n : ℝ) (p V T : ℝ → ℝ) (a b : ℝ) (h : Dizel n p V T a b) : V a / V b = 10 := raz h
example := dizel_razmerje _ _ _ _ _ _ dizel_prica
/-- Primer 3: končna temperatura (v kelvinih in v stopinjah Celzija na desetice).
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#dizel-temperatura
besedilo: »Iz $TV^{\kappa-1} = \text{konst.}$: $T_2 = 300\,\mathrm{K} \cdot 10^{0{,}40} \approx 300\,\mathrm{K} \cdot 2{,}512 \approx 754\,\mathrm{K}$ (okoli $480\,^\circ\mathrm{C}$).« -/
theorem dizel_temperatura (n : ℝ) (p V T : ℝ → ℝ) (a b : ℝ) (h : Dizel n p V T a b) :
    T b * V b ^ (1.40 - 1 : ℝ) = T a * V a ^ (1.40 - 1 : ℝ) ∧ T b = 300 * 10 ^ (0.40 : ℝ) ∧ |(10 : ℝ) ^ (0.40 : ℝ) - 2.512| < 0.0005 ∧
      |T b - 754| < 0.5 ∧ |T b - 273.15 - 480| < 5 := by
  have e := adi_T h.adi b ⟨h.adi.hab, le_rfl⟩
  rw [kap5] at e
  have q := p04
  refine ⟨e, (dizel_e h).1, ?_, ?_, ?_⟩ <;> (try rw [(dizel_e h).1]) <;> rw [abs_lt] <;> constructor <;> linarith
example := dizel_temperatura _ _ _ _ _ _ dizel_prica
/-- Primer 3: končni tlak.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#dizel-tlak
besedilo: »Iz $pV^\kappa = \text{konst.}$: $p_2 = 1{,}0 \cdot 10^5\,\mathrm{Pa} \cdot 10^{1{,}40} \approx 2{,}51 \cdot 10^6\,\mathrm{Pa}$ (okoli $25\,\mathrm{bar}$).« -/
theorem dizel_tlak (n : ℝ) (p V T : ℝ → ℝ) (a b : ℝ) (h : Dizel n p V T a b) :
    p b * V b ^ (1.40 : ℝ) = p a * V a ^ (1.40 : ℝ) ∧ p b = 1.0 * 10 ^ 5 * 10 ^ (1.40 : ℝ) ∧ |p b - 2.51 * 10 ^ 6| < 0.005 * 10 ^ 6 ∧
      |p b - 25 * bar| < 0.5 * bar := by
  have e := adi_p h.adi b ⟨h.adi.hab, le_rfl⟩
  rw [kap5] at e
  have q := p04
  refine ⟨e, (dizel_e h).2, ?_, ?_⟩ <;> rw [(dizel_e h).2, p14, abs_lt] <;> constructor <;> norm_num [bar] <;> linarith
example := dizel_tlak _ _ _ _ _ _ dizel_prica
/-- pomozno -/
theorem dizel_pv {n : ℝ} {p V T : ℝ → ℝ} {a b : ℝ} (h : Dizel n p V T a b) :
    p a * V a = 100 ∧ p b * V b = 100 * 10 ^ (0.40 : ℝ) ∧ n = nd := by
  have x : p a * V a = 100 := by rw [h.p₁, h.V₁]; norm_num [L]
  refine ⟨x, by rw [(dizel_e h).2, h.V₂, p14]; norm_num [L]; ring, ?_⟩
  have g := h.adi.plin a ⟨le_rfl, h.adi.hab⟩
  have hR := R_poz
  unfold Plin at g
  rw [x, h.T₁] at g
  rw [nd, eq_div_iff (by positivity)]; linarith
/-- pomozno -/
theorem dizel_A {n : ℝ} {p V T : ℝ → ℝ} {a b A : ℝ} (h : Dizel n p V T a b)
    (hA : Prvi 0 A (Wn (5 / 2 * R) n (T a)) (Wn (5 / 2 * R) n (T b))) : A = (100 * 10 ^ (0.40 : ℝ) - 100) / 0.40 := by
  have d := (adiabatno_delo n _ _ _ _ _ _ _ A cv5 (h.adi.plin a ⟨le_rfl, h.adi.hab⟩) (h.adi.plin b ⟨h.adi.hab, le_rfl⟩) hA).2.2.1
  rw [(dizel_pv h).1, (dizel_pv h).2.1, kap5] at d
  rw [d]; norm_num
/-- Primer 3: prejeto delo pri adiabatnem stiskanju (natančno in z zaokroženimi vrednostmi).
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#dizel-delo
besedilo: »$p_1V_1 = 100\,\mathrm{J}$, $p_2V_2 = 2{,}512 \cdot 10^6 \cdot 1{,}0 \cdot 10^{-4}\,\mathrm{J} \approx 251\,\mathrm{J}$, zato $A = (251 - 100)/0{,}40\,\mathrm{J} \approx 378\,\mathrm{J}$; ker je $Q = 0$, je vse to delo enako $\Delta W_n$.« -/
theorem dizel_delo (n : ℝ) (p V T : ℝ → ℝ) (a b A : ℝ) (h : Dizel n p V T a b)
    (hA : Prvi 0 A (Wn (5 / 2 * R) n (T a)) (Wn (5 / 2 * R) n (T b))) : p a * V a = 100 ∧ |p b * V b - 251| < 0.5 ∧
      |(2.512 * 10 ^ 6 * (1.0 / 10 ^ 4) : ℝ) - 251| < 0.5 ∧ |((251 - 100) / 0.40 : ℝ) - 378| ≤ 0.5 ∧ |A - 378| < 0.5 ∧
      Wn (5 / 2 * R) n (T b) - Wn (5 / 2 * R) n (T a) = A := by
  have q := p04
  refine ⟨(dizel_pv h).1, ?_, by norm_num [abs_lt], by norm_num [abs_le], ?_, by unfold Prvi at hA; linarith⟩
  · rw [(dizel_pv h).2.1, abs_lt]; constructor <;> linarith
  · rw [dizel_A h hA, abs_lt]; constructor <;> norm_num <;> linarith
example := dizel_delo _ _ _ _ _ _ _ dizel_prica (show _ = _ from (zero_add _).symm)
/-- Primer 3, preizkus z množino in razliko temperatur.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#dizel-preizkus
besedilo: »Preizkus: $n = p_1V_1/(RT_1) \approx 0{,}0401\,\mathrm{mol}$, $\Delta W_n = n\cdot\tfrac{5}{2}R\cdot(754 - 300)\,\mathrm{K} \approx 378\,\mathrm{J}$. ✓« -/
theorem dizel_preizkus (n : ℝ) (p V T : ℝ → ℝ) (a b : ℝ) (h : Dizel n p V T a b) : n = p a * V a / (R * T a) ∧ |n - 0.0401| < 0.00005 ∧
    |n * (5 / 2 * R) * (754 - 300) - 378| < 0.5 ∧ |n * (5 / 2 * R) * (T b - 300) - 378| < 0.5 := by
  have q := p04
  have e := (dizel_pv h).2.2
  refine ⟨by rw [e, (dizel_pv h).1, h.T₁, nd], ?_, ?_, ?_⟩ <;> rw [e, nd, abs_lt]
  · constructor <;> norm_num [R]
  · constructor <;> norm_num [R]
  · have k : 100 / (R * 300) * (5 / 2 * R) = 5 / 6 := by have := R_poz; field_simp; norm_num
    rw [k, (dizel_e h).1]; constructor <;> linarith
example := dizel_preizkus _ _ _ _ _ _ dizel_prica
/-- Primer 3: izotermno stiskanje iste množine z istega začetnega stanja na 0,10 L.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#dizel-izotermno
besedilo: »Izotermno: $p_2 = 10\,p_1 = 1{,}0 \cdot 10^6\,\mathrm{Pa}$, $A = p_1V_1\ln 10 = 100\,\mathrm{J} \cdot 2{,}303 \approx 230\,\mathrm{J}$« -/
theorem dizel_izotermno (n : ℝ) (p V T : ℝ → ℝ) (a b p₂ Q A : ℝ) (h : Dizel n p V T a b) (h2 : Plin p₂ (0.10 * L) n (T a))
    (hI : Izoterma (5 / 2 * R) n (T a) (V a) (0.10 * L) Q A) : p₂ = 10 * p a ∧ p₂ = 1.0 * 10 ^ 6 ∧ A = p a * V a * Real.log 10 ∧
      |Real.log 10 - 2.303| < 0.0005 ∧ |(100 * 2.303 : ℝ) - 230| < 0.5 ∧ |A - 230| < 0.5 ∧ Q = -A := by
  have g := h.adi.plin a ⟨le_rfl, h.adi.hab⟩
  obtain ⟨u, v⟩ := izoterma_e (by rw [h.V₁]; norm_num [L]) (by norm_num [L]) hI
  unfold Plin at g h2
  have e : p₂ = 10 * p a := by
    rw [← g, h.V₁] at h2; exact mul_right_cancel₀ (show (0.10 * L : ℝ) ≠ 0 by norm_num [L]) (by rw [h2]; norm_num [L]; ring)
  have w : A = p a * V a * Real.log 10 := by
    rw [u, ← g, h.V₁, show 0.10 * L / (1.0 * L) = (10 : ℝ)⁻¹ by norm_num [L], Real.log_inv, mul_neg, neg_neg]
  have q := ln10
  refine ⟨e, by rw [e, h.p₁]; norm_num, w, ?_, by norm_num [abs_lt], ?_, v⟩
  · rw [abs_lt]; constructor <;> linarith
  · rw [w, (dizel_pv h).1, abs_lt]; constructor <;> linarith
example := dizel_izotermno _ _ _ _ _ _ (1.0 * 10 ^ 6) _ _ dizel_prica
  (by rw [dizel_prica.T₁]; unfold Plin nd; norm_num [L, R]) (izoterma_p _ _ _ _ _)
/-- pomozno -/
theorem ena_pol (x lo hi : ℝ) (hx : 0 < x) (h1 : 0 < hi) (h2 : lo ^ 2 < x ^ 5) (h3 : x ^ 5 < hi ^ 2) :
    lo < x ^ (2.5 : ℝ) ∧ x ^ (2.5 : ℝ) < hi := by
  have e : (x ^ (2.5 : ℝ)) ^ 2 = x ^ 5 := by rw [← Real.rpow_natCast, ← Real.rpow_mul hx.le, ← Real.rpow_natCast]; norm_num
  have p : 0 < x ^ (2.5 : ℝ) := by positivity
  exact ⟨lt_of_pow_lt_pow_left₀ 2 p.le (by rw [e]; exact h2), lt_of_pow_lt_pow_left₀ 2 h1.le (by rw [e]; exact h3)⟩
/-- Primer 3, obratno: adiabata istega plina od 300 K do 800 K ima V₁/V₂ ≈ 11,6; za 46 K več kot prej je razmerje za 16 % večje od 10.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#dizel-obratno
besedilo: »Obratno vprašanje: enačbo $TV^{\kappa-1} = \text{konst.}$ rešimo za razmerje, $V_1/V_2 = (800/300)^{1/0{,}40} = 2{,}667^{2{,}5} \approx 11{,}6$. Temperatura raste s kompresijskim razmerjem le s potenco $0{,}40$, zato za $46\,\mathrm{K}$ višjo temperaturo potrebujemo za $16\,\%$ večje razmerje.« -/
theorem dizel_obratno (n n' : ℝ) (p V T p' V' T' : ℝ → ℝ) (a b a' b' : ℝ) (h : Dizel n p V T a b)
    (h' : Adiabata n' (5 / 2 * R) p' V' T' a' b') (ha : T' a' = 300) (hb : T' b' = 800) :
    T' b' * V' b' ^ (1.40 - 1 : ℝ) = T' a' * V' a' ^ (1.40 - 1 : ℝ) ∧ V' a' / V' b' = (800 / 300) ^ (1 / 0.40 : ℝ) ∧ (1 / 0.40 : ℝ) = 2.5 ∧
      |(800 / 300 : ℝ) - 2.667| < 0.0005 ∧ |(2.667 : ℝ) ^ (2.5 : ℝ) - 11.6| < 0.05 ∧ |V' a' / V' b' - 11.6| < 0.05 ∧
      |T' b' - T b - 46| < 0.5 ∧ |V' a' / V' b' / (V a / V b) - 1.16| < 0.005 := by
  have e := adi_T h' b' ⟨h'.hab, le_rfl⟩
  have r := adi_razmerje h'
  have q := p04
  have k : (1 / 0.40 : ℝ) = 2.5 := by norm_num
  rw [kap5] at e r
  rw [ha, hb, show (1.40 - 1 : ℝ) = 0.40 by norm_num] at r
  have m := ena_pol (800 / 300) 11.612 11.613 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have m' := ena_pol 2.667 11.61 11.62 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨e, r, k, by norm_num [abs_lt], ?_, ?_, ?_, ?_⟩
  · rw [abs_lt]; constructor <;> linarith [m'.1, m'.2]
  · rw [r, k, abs_lt]; constructor <;> linarith [m.1, m.2]
  · rw [hb, (dizel_e h).1, abs_lt]; constructor <;> linarith
  · rw [r, k, raz h, abs_lt]; constructor <;> linarith [m.1, m.2]
/-- Adiabata od 300 K do 800 K.
pomozno -/
theorem dizel_800 : Adiabata 1 (5 / 2 * R) (ep 1 (5 / 2 * R) 1 300 (-1)) (eV 1 (-1)) (eT (5 / 2 * R) 300 (-1)) 0 (5 / 2 * Real.log (800 / 300)) :=
  adi_prica 1 _ 1 300 (-1) _ one_pos cv5 one_pos (by norm_num) (by have := Real.log_nonneg (show (1 : ℝ) ≤ 800 / 300 by norm_num); positivity)
/-- pomozno -/
theorem dizel_800b : eT (5 / 2 * R) 300 (-1) (5 / 2 * Real.log (800 / 300)) = 800 := by
  have hR := R_poz
  rw [eT, show -(R / (5 / 2 * R)) * -1 * (5 / 2 * Real.log (800 / 300)) = Real.log (800 / 300) by field_simp, Real.exp_log (by norm_num)]; norm_num
example := dizel_obratno _ _ _ _ _ _ _ _ _ _ _ _ dizel_prica dizel_800 (by simp [eT]) dizel_800b
/-- Primer 4, obrazci.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#pec-obrazci
besedilo: »$Q = nC_p\Delta T$, $\Delta W_n = nC_V\Delta T$, $A = -p\Delta V = -nR\Delta T$« -/
theorem pec_obrazci (cV n p V₁ V₂ T₁ T₂ Q A : ℝ) (h : Izobara cV n p V₁ V₂ T₁ T₂ Q A) : Q = n * (cV + R) * (T₂ - T₁) ∧
    Wn cV n T₂ - Wn cV n T₁ = n * cV * (T₂ - T₁) ∧ A = -(p * (V₂ - V₁)) ∧ A = -(n * R * (T₂ - T₁)) :=
  ⟨(izobara_e h).2.2, by unfold Wn; ring, (izobara_e h).1, (izobara_e h).2.1⟩
example := pec_obrazci _ _ _ _ _ _ _ _ _ izobara_z
/-- Primer 4: molski toplotni kapaciteti dvoatomnega plina, C_V = 5R/2 in C_p = 7R/2.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#pec-kapaciteti
besedilo: »$C_p \approx 29{,}1\,\mathrm{J/(mol\,K)}$, $C_V \approx 20{,}8\,\mathrm{J/(mol\,K)}$.« -/
theorem pec_kapaciteti : 5 / 2 * R + R = 7 / 2 * R ∧ |7 / 2 * R - 29.1| < 0.05 ∧ |5 / 2 * R - 20.8| < 0.05 := by
  refine ⟨by ring, ?_, ?_⟩ <;> norm_num [R, abs_lt]
/-- pomozno -/
theorem pec {p V₁ V₂ T₁ T₂ Q A : ℝ} (hT : T₂ = T₁ + 50) (h : Izobara (5 / 2 * R) 0.40 p V₁ V₂ T₁ T₂ Q A) :
    Q = 581.98 ∧ A = -166.28 := by
  obtain ⟨-, b, c⟩ := izobara_e h
  rw [b, c, hT, add_sub_cancel_left]; norm_num [R]
/-- pomozno -/
theorem pec_prica : Izobara (5 / 2 * R) 0.40 (0.40 * R) 300 350 300 350 581.98 (-166.28) :=
  izobara_p _ _ _ _ _ _ _ _ _ (by ring) (by ring) (by norm_num [R]) (by norm_num [R])
/-- Primer 4: toplota pri stalnem tlaku (z zaokroženim C_p natančno 582).
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#pec-toplota
besedilo: »$Q = 0{,}40 \cdot 29{,}1 \cdot 50\,\mathrm{J} = 582\,\mathrm{J}$.« -/
theorem pec_toplota (p V₁ V₂ T₁ T₂ Q A : ℝ) (hT : T₂ = T₁ + 50) (h : Izobara (5 / 2 * R) 0.40 p V₁ V₂ T₁ T₂ Q A) :
    (0.40 * 29.1 * 50 : ℝ) = 582 ∧ |Q - 582| < 0.5 := by
  rw [(pec hT h).1]; norm_num [abs_lt]
example := pec_toplota _ _ _ _ _ _ _ (by norm_num) pec_prica
/-- Primer 4: sprememba notranje energije (z zaokroženim C_V natančno 416).
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#pec-energija
besedilo: »$\Delta W_n = 0{,}40 \cdot 20{,}8 \cdot 50\,\mathrm{J} = 416\,\mathrm{J}$.« -/
theorem pec_energija (p V₁ V₂ T₁ T₂ Q A : ℝ) (hT : T₂ = T₁ + 50) (h : Izobara (5 / 2 * R) 0.40 p V₁ V₂ T₁ T₂ Q A) :
    (0.40 * 20.8 * 50 : ℝ) = 416 ∧ |Wn (5 / 2 * R) 0.40 T₂ - Wn (5 / 2 * R) 0.40 T₁ - 416| < 0.5 := by
  have e := h.prvi
  unfold Prvi at e
  rw [e, (pec hT h).1, (pec hT h).2]; norm_num [abs_lt]
example := pec_energija _ _ _ _ _ _ _ (by norm_num) pec_prica
/-- Primer 4: prejeto delo, bilanca in delež toplote, ki gre v delo.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#pec-delo
besedilo: »$A = -nR\Delta T = -0{,}40 \cdot 8{,}314 \cdot 50\,\mathrm{J} \approx -166\,\mathrm{J}$: zrak opravi okoli $166\,\mathrm{J}$ dela na bat. Preizkus: $Q + A \approx 582\,\mathrm{J} - 166\,\mathrm{J} = 416\,\mathrm{J} = \Delta W_n$. ✓ Okoli $29\,\%$ prejete toplote gre v delo, ostanek ostane v zraku kot notranja energija.« -/
theorem pec_delo (p V₁ V₂ T₁ T₂ Q A : ℝ) (hT : T₂ = T₁ + 50) (h : Izobara (5 / 2 * R) 0.40 p V₁ V₂ T₁ T₂ Q A) :
    A = -(0.40 * R * (T₂ - T₁)) ∧ A = -(0.40 * 8.314 * 50) ∧ |A - (-166)| < 0.5 ∧ (582 - 166 : ℝ) = 416 ∧
      Q + A = Wn (5 / 2 * R) 0.40 T₂ - Wn (5 / 2 * R) 0.40 T₁ ∧ |-A / Q - 0.29| < 0.005 := by
  have e := h.prvi
  unfold Prvi at e
  refine ⟨(izobara_e h).2.1, ?_, ?_, by norm_num, e.symm, ?_⟩ <;> (try rw [(pec hT h).1]) <;> rw [(pec hT h).2] <;> norm_num [abs_lt]
example := pec_delo _ _ _ _ _ _ _ (by norm_num) pec_prica

/-! ## Pogoste napake -/
/-- Napaka: pri izobarni spremembi z ΔT ≠ 0 sta ΔW_n = nC_VΔT in Q = nC_pΔT različna.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#napaka-cp
besedilo: »Notranja energija idealnega plina se vedno spremeni za $nC_V\Delta T$. $nC_p\Delta T$ je toplota pri stalnem tlaku.« -/
theorem napaka_cp (cV n p V₁ V₂ T₁ T₂ Q A : ℝ) (hn : 0 < n) (hT : T₁ ≠ T₂) (h : Izobara cV n p V₁ V₂ T₁ T₂ Q A) :
    Wn cV n T₂ - Wn cV n T₁ = n * cV * (T₂ - T₁) ∧ Q = n * (cV + R) * (T₂ - T₁) ∧ Wn cV n T₂ - Wn cV n T₁ ≠ n * (cV + R) * (T₂ - T₁) := by
  have e := pec_obrazci cV n p V₁ V₂ T₁ T₂ Q A h
  refine ⟨e.2.1, e.1, fun q => ?_⟩
  rw [e.2.1] at q
  have : n * R * (T₂ - T₁) = 0 := by linear_combination -q
  exact mul_ne_zero (mul_ne_zero hn.ne' R_poz.ne') (sub_ne_zero.2 hT.symm) this
example := napaka_cp _ _ _ _ _ _ _ _ _ one_pos (by norm_num) izobara_z
/-- Napaka: z istega stanja (p₁, V₁) do V₂ ≠ V₁ dasta izoterma in adiabata različna tlaka.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#napaka-izoterma-adiabata
besedilo: »Pri izotermni velja $pV = \text{konst.}$, pri adiabatni $pV^\kappa = \text{konst.}$ Zamenjava da napačen tlak.« -/
theorem napaka_izo_adi (cV p₁ V₁ V₂ pi pa : ℝ) (hc : 0 < cV) (hp : 0 < p₁) (h1 : 0 < V₁) (h2 : 0 < V₂) (hV : V₁ ≠ V₂)
    (hi : pi * V₂ = p₁ * V₁) (ha : pa * V₂ ^ kap cV = p₁ * V₁ ^ kap cV) : pi ≠ pa := by
  rintro rfl
  have k := sub_pos.2 (kap_1 hc)
  have r : ∀ x : ℝ, 0 < x → x ^ kap cV = x * x ^ (kap cV - 1) := fun x hx => by
    rw [Real.rpow_sub hx, Real.rpow_one]; field_simp
  rw [r _ h1, r _ h2, ← mul_assoc, ← mul_assoc, hi] at ha
  have := mul_left_cancel₀ (by positivity) ha
  exact hV ((Real.rpow_left_inj h1.le h2.le k.ne').1 this.symm)
example := napaka_izo_adi R 1 1 2 (1 / 2) (1 / 2 ^ kap R) R_poz one_pos one_pos two_pos (by norm_num) (by norm_num)
  (by have : (0 : ℝ) < 2 ^ kap R := by positivity
      rw [Real.one_rpow]; field_simp)
/-- Napaka: litri: prostornina v litrih da 1000-krat preveliko število za delo.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#napaka-litri
besedilo: »$1\,\mathrm{L} = 10^{-3}\,\mathrm{m^3}$; $\mathrm{Pa} \cdot \mathrm{m^3} = \mathrm{J}$.« -/
theorem napaka_litri (p V₁ V₂ : ℝ) : 1 * L = 1 / 10 ^ 3 ∧ p * (V₂ - V₁) = 1000 * -Delo (fun _ => p) (V₁ * L) (V₂ * L) := by
  rw [delo_stalen]; constructor
  · norm_num [L]
  · unfold L; ring
/-- Napaka: delo pri izotermi (T, n > 0, V₂ ≠ V₁) je z naravnim logaritmom, desetiški da drugo vrednost.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#napaka-logaritem
besedilo: »V $nRT\ln(V_2/V_1)$ je naravni logaritem, ne desetiški.« -/
theorem napaka_logaritem (cV n T V₁ V₂ Q A : ℝ) (hn : 0 < n) (hT : 0 < T) (h1 : 0 < V₁) (h2 : 0 < V₂) (hV : V₁ ≠ V₂)
    (h : Izoterma cV n T V₁ V₂ Q A) : -A = n * R * T * Real.log (V₂ / V₁) ∧ -A ≠ n * R * T * Real.logb 10 (V₂ / V₁) := by
  have e := (izoterma_e h1 h2 h).1
  have hR := R_poz
  have q := ln10
  refine ⟨by rw [e, neg_neg], fun g => ?_⟩
  rw [e, neg_neg] at g
  have g := mul_left_cancel₀ (by positivity) g
  have l : Real.log (V₂ / V₁) ≠ 0 := by
    refine Real.log_ne_zero_of_pos_of_ne_one (by positivity) fun h => hV ?_
    rw [div_eq_one_iff_eq h1.ne'] at h; exact h.symm
  rw [Real.logb, eq_div_iff (by linarith)] at g
  have := mul_left_cancel₀ l (g.trans (mul_one _).symm)
  linarith
example := napaka_logaritem 20 1 300 1 2 _ _ one_pos (by norm_num) one_pos two_pos (by norm_num) (izoterma_p 20 1 300 1 2)

/-! ## Naloga 3: dve poti med istima stanjema (2,0 bar, 1,0 L) in (1,0 bar, 2,0 L) -/

/-- Pot (a): izobara pri 2,0 bar, nato izohora pri 2,0 L; pot (b): izohora pri 1,0 L, nato izobara pri 1,0 bar. Tₛ, T_e sta temperaturi začetnega in
končnega stanja, Tₐ in T_b vmesnih. -/
structure DvePoti (cV n Ts Te Ta Tb Qa₁ Aa₁ Qa₂ Aa₂ Qb₁ Ab₁ Qb₂ Ab₂ : ℝ) : Prop where
  hn : 0 < n
  a₁ : Izobara cV n (2.0 * bar) (1.0 * L) (2.0 * L) Ts Ta Qa₁ Aa₁
  a₂ : Izohora cV n (2.0 * L) Ta Te Qa₂ Aa₂
  b₁ : Izohora cV n (1.0 * L) Ts Tb Qb₁ Ab₁
  b₂ : Izobara cV n (1.0 * bar) (1.0 * L) (2.0 * L) Tb Te Qb₂ Ab₂
/-- pomozno -/
theorem poti_e {cV n Ts Te Ta Tb Qa₁ Aa₁ Qa₂ Aa₂ Qb₁ Ab₁ Qb₂ Ab₂ : ℝ} (h : DvePoti cV n Ts Te Ta Tb Qa₁ Aa₁ Qa₂ Aa₂ Qb₁ Ab₁ Qb₂ Ab₂) :
    Ts = Te ∧ Aa₁ = -200 ∧ Aa₂ = 0 ∧ Ab₁ = 0 ∧ Ab₂ = -100 ∧ Qa₁ + Qa₂ = 200 ∧ Qb₁ + Qb₂ = 100 := by
  have z := h.a₁.z
  have k := h.b₂.k
  unfold Plin at z k
  have t : Ts = Te := by
    have : n * R * Ts = n * R * Te := by rw [← z, ← k]; norm_num [bar, L]
    exact mul_left_cancel₀ (mul_ne_zero h.hn.ne' R_poz.ne') this
  have a := (izobara_e h.a₁).1
  have b := (izohora_e h.a₂).1
  have c := (izohora_e h.b₁).1
  have d := (izobara_e h.b₂).1
  have a : Aa₁ = -200 := by rw [a]; norm_num [bar, L]
  have d : Ab₂ = -100 := by rw [d]; norm_num [bar, L]
  have p1 := h.a₁.prvi
  have p2 := h.a₂.prvi
  have p3 := h.b₁.prvi
  have p4 := h.b₂.prvi
  unfold Prvi at p1 p2 p3 p4
  rw [t] at p1 p3
  exact ⟨t, a, b, c, d, by linarith, by linarith⟩
/-- pomozno -/
theorem poti_prica : DvePoti R 1 (200 / R) (200 / R) (400 / R) (100 / R) (2 * R * (200 / R)) (-200) (1 * R * (200 / R - 400 / R)) 0
    (1 * R * (100 / R - 200 / R)) 0 (2 * R * (100 / R)) (-100) := by
  have hR := R_poz
  have e : ∀ x : ℝ, 1 * R * (x / R) = x := fun x => by field_simp
  refine ⟨one_pos, izobara_p _ _ _ _ _ _ _ _ _ ?_ ?_ ?_ ?_, izohora_p _ _ _ _ _, izohora_p _ _ _ _ _, izobara_p _ _ _ _ _ _ _ _ _ ?_ ?_ ?_ ?_⟩
  · rw [e]; norm_num [bar, L]
  · rw [e]; norm_num [bar, L]
  · norm_num [bar, L]
  · ring
  · rw [e]; norm_num [bar, L]
  · rw [e]; norm_num [bar, L]
  · norm_num [bar, L]
  · ring

/-! ## Povzetek in za izpit -/
/-- Povzetek: vsota Q + A je po obeh poteh med istima stanjema ista (ΔW_n), Q in A posebej pa ne.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#povzetek-funkcija-stanja
besedilo: »$\Delta W_n = Q + A$; $Q$ in $A$ sta pozitivna, kadar ju sistem prejme. $W_n$ je funkcija stanja, $Q$ in $A$ nista.« -/
theorem povzetek_funkcija (cV n Ts Te Ta Tb Qa₁ Aa₁ Qa₂ Aa₂ Qb₁ Ab₁ Qb₂ Ab₂ : ℝ)
    (h : DvePoti cV n Ts Te Ta Tb Qa₁ Aa₁ Qa₂ Aa₂ Qb₁ Ab₁ Qb₂ Ab₂) : Wn cV n Te - Wn cV n Ts = (Qa₁ + Qa₂) + (Aa₁ + Aa₂) ∧
      Wn cV n Te - Wn cV n Ts = (Qb₁ + Qb₂) + (Ab₁ + Ab₂) ∧ Qa₁ + Qa₂ ≠ Qb₁ + Qb₂ ∧ Aa₁ + Aa₂ ≠ Ab₁ + Ab₂ := by
  obtain ⟨t, a, b, c, d, e, f⟩ := poti_e h
  rw [t, a, b, c, d, e, f]; norm_num
example := povzetek_funkcija _ _ _ _ _ _ _ _ _ _ _ _ _ _ poti_prica
/-- Povzetek: delo z integralom in ploščina pod krivuljo (razširjanje od a do b, p > 0 zvezen).
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#povzetek-delo
besedilo: »Delo plina: $A = -\int p\,\mathrm{d}V$; ploščina pod krivuljo v diagramu $p(V)$.« -/
theorem povzetek_delo (p : ℝ → ℝ) (a b A : ℝ) (hab : a < b) (hc : ContinuousOn p (Set.Icc a b)) (hp : ∀ V ∈ Set.Icc a b, 0 < p V)
    (hA : A = Delo p a b) : A = -∫ V in a..b, p V ∧ |A| = (volume (regionBetween 0 p (Set.Ioc a b))).toReal := by
  obtain ⟨-, x, -, y⟩ := predznak_ploscina.1 p a b hab hc hp
  rw [hA]; exact ⟨rfl, by rw [abs_of_neg x, y]⟩
example := povzetek_delo (fun _ => 1) 0 1 _ one_pos continuousOn_const (fun _ _ => one_pos) rfl
/-- Povzetek: ΔW_n = nC_VΔT pri izohorni, izobarni, izotermni in vsaki drugi spremembi (odvisno le od začetnega in končnega T).
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#povzetek-energija
besedilo: »Idealni plin: $\Delta W_n = nC_V\Delta T$ vedno.« -/
theorem povzetek_energija (cV n : ℝ) (Q A T₁ T₂ : ℝ) (h : Prvi Q A (Wn cV n T₁) (Wn cV n T₂)) :
    Q + A = n * cV * (T₂ - T₁) := by unfold Prvi Wn at h; linarith
example := povzetek_energija R 1 (2 * R) (-R) 1 2 izobara_z.prvi
/-- Povzetek posebnih sprememb.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#povzetek-spremembe
besedilo: »Izohorna: $A = 0$; izobarna: $A = -p\Delta V$, $Q = nC_p\Delta T$; izotermna: $\Delta W_n = 0$, $A = -nRT\ln(V_2/V_1)$; adiabatna: $Q = 0$, $pV^\kappa = \text{konst.}$, $TV^{\kappa-1} = \text{konst.}$« -/
theorem povzetek_spremembe (cV n : ℝ) : (∀ V T₁ T₂ Q A, Izohora cV n V T₁ T₂ Q A → A = 0) ∧
    (∀ p V₁ V₂ T₁ T₂ Q A, Izobara cV n p V₁ V₂ T₁ T₂ Q A → A = -(p * (V₂ - V₁)) ∧ Q = n * (cV + R) * (T₂ - T₁)) ∧
    (∀ T V₁ V₂ Q A, 0 < V₁ → 0 < V₂ → Izoterma cV n T V₁ V₂ Q A → Q + A = 0 ∧ A = -(n * R * T * Real.log (V₂ / V₁))) ∧
    ∀ p V T a b, Adiabata n cV p V T a b → ∀ s ∈ Set.Icc a b, p s * V s ^ kap cV = p a * V a ^ kap cV ∧
      T s * V s ^ (kap cV - 1) = T a * V a ^ (kap cV - 1) :=
  ⟨fun _ _ _ _ _ h => (izohora_e h).1, fun _ _ _ _ _ _ _ h => ⟨(izobara_e h).1, (izobara_e h).2.2⟩,
    fun _ _ _ _ _ h1 h2 h => ⟨by rw [(izoterma_e h1 h2 h).2]; ring, (izoterma_e h1 h2 h).1⟩,
    fun _ _ _ _ _ h s hs => ⟨adi_p h s hs, adi_T h s hs⟩⟩
example := (povzetek_spremembe R 1).1 1 1 2 _ _ (izohora_p R 1 1 1 2)
example := (povzetek_spremembe R 1).2.1 _ _ _ _ _ _ _ izobara_z
example := (povzetek_spremembe R 1).2.2.1 300 1 2 _ _ one_pos two_pos (izoterma_p _ _ _ _ _)
example := (povzetek_spremembe R 1).2.2.2 _ _ _ _ _ adi_z 1 ⟨zero_le_one, le_rfl⟩
/-- Povzetek: entalpija, pri stalnem tlaku.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#povzetek-entalpija
besedilo: »Entalpija $H = W_n + pV$, pri stalnem tlaku $\Delta H = Q_p$.« -/
theorem povzetek_entalpija (W₁ W₂ p V₁ V₂ Q A : ℝ) (hA : A = Delo (fun _ => p) V₁ V₂) (h : Prvi Q A W₁ W₂) :
    H W₁ p V₁ = W₁ + p * V₁ ∧ H W₂ p V₂ - H W₁ p V₁ = Q := ⟨rfl, (entalpija W₁ W₂ p V₁ V₂ Q A hA h).2.2.2.2⟩
example := povzetek_entalpija 0 5 2 1 2 7 (-2) (by rw [delo_stalen]; norm_num) (by norm_num [Prvi])
/-- Za izpit: izotermno delo iz integrala s plinsko enačbo v vsakem stanju.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#izpit-izoterma
besedilo: »izpeljavo $A = -nRT\ln(V_2/V_1)$ za izotermno spremembo;« -/
theorem izpit_izoterma (p : ℝ → ℝ) (n T V₁ V₂ : ℝ) (h1 : 0 < V₁) (h2 : 0 < V₂) (hp : ∀ V, 0 < V → Plin (p V) V n T) :
    -∫ V in V₁..V₂, p V = -(n * R * T * Real.log (V₂ / V₁)) := by
  rw [← delo_ln _ _ _ h1 h2, Delo, intervalIntegral.integral_congr fun V hV => ?_]
  have hV0 : 0 < V := lt_of_lt_of_le (lt_min h1 h2) hV.1
  exact (eq_div_iff hV0.ne').2 (hp V hV0)
example := izpit_izoterma (fun V => 1 * R * 300 / V) 1 300 1 2 one_pos two_pos (fun V hV => by unfold Plin; field_simp)
/-- Za izpit: Mayerjeva zveza iz prvega zakona pri stalnem tlaku.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#izpit-mayer
besedilo: »izpeljavo Mayerjeve zveze $C_p = C_V + R$;« -/
theorem izpit_mayer (cV cp n p V₁ V₂ T₁ T₂ Q A : ℝ) (hn : n ≠ 0) (hT : T₂ - T₁ ≠ 0) (h : Izobara cV n p V₁ V₂ T₁ T₂ Q A)
    (hc : Q = n * cp * (T₂ - T₁)) : cp = cV + R := (izobarna cV cp n p V₁ V₂ T₁ T₂ Q A hn hT h hc).2.2.2.2.2
example := izpit_mayer R (2 * R) 1 R 1 2 1 2 _ _ one_ne_zero (by norm_num) izobara_z (by ring)
/-- Za izpit: adiabata z vsemi pogoji (v strukturi `Adiabata`).
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#izpit-adiabata
besedilo: »izpeljavo adiabate $TV^{\kappa-1} = \text{konst.}$ in $pV^\kappa = \text{konst.}$ z vsemi pogoji (idealni plin, reverzibilno, $Q = 0$, stalna $C_V$);« -/
theorem izpit_adiabata (n cV : ℝ) (p V T : ℝ → ℝ) (a b : ℝ) (h : Adiabata n cV p V T a b) :
    ∀ s ∈ Set.Icc a b, T s * V s ^ (kap cV - 1) = T a * V a ^ (kap cV - 1) ∧ p s * V s ^ kap cV = p a * V a ^ kap cV :=
  fun s hs => ⟨adi_T h s hs, adi_p h s hs⟩
example := izpit_adiabata _ _ _ _ _ _ _ adi_z 1 ⟨zero_le_one, le_rfl⟩
/-- Za izpit: ΔH = Q_p za zaprt sistem pri stalnem tlaku.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#izpit-entalpija
besedilo: »dokaz $\Delta H = Q_p$ s pogoji.« -/
theorem izpit_entalpija (W₁ W₂ p V₁ V₂ Q A : ℝ) (hA : A = Delo (fun _ => p) V₁ V₂) (h : Prvi Q A W₁ W₂) :
    H W₂ p V₂ - H W₁ p V₁ = Q := (entalpija W₁ W₂ p V₁ V₂ Q A hA h).2.2.2.2
example := izpit_entalpija 0 5 2 1 2 7 (-2) (by rw [delo_stalen]; norm_num) (by norm_num [Prvi])

/-! ## Naloga 1: krožna sprememba -/

/-- Krog 0,10 mol dvoatomnega plina: izoterma pri 300 K od 3,0 L do 1,0 L, izobara nazaj do 3,0 L, izohora do 300 K. -/
structure Cikel (p₂ T₃ Q₁₂ A₁₂ Q₂₃ A₂₃ Q₃₁ A₃₁ : ℝ) : Prop where
  k₁ : Izoterma (5 / 2 * R) 0.10 300 (3.0 * L) (1.0 * L) Q₁₂ A₁₂
  k₂ : Izobara (5 / 2 * R) 0.10 p₂ (1.0 * L) (3.0 * L) 300 T₃ Q₂₃ A₂₃
  k₃ : Izohora (5 / 2 * R) 0.10 (3.0 * L) T₃ 300 Q₃₁ A₃₁
/-- pomozno -/
theorem cikel_e {p₂ T₃ Q₁₂ A₁₂ Q₂₃ A₂₃ Q₃₁ A₃₁ : ℝ} (h : Cikel p₂ T₃ Q₁₂ A₁₂ Q₂₃ A₂₃ Q₃₁ A₃₁) : p₂ = 249420 ∧ T₃ = 900 ∧
    A₁₂ = 249.42 * Real.log 3 ∧ Q₁₂ = -A₁₂ ∧ A₂₃ = -498.84 ∧ Q₂₃ = 1745.94 ∧ A₃₁ = 0 ∧ Q₃₁ = -1247.1 := by
  have z := h.k₂.z
  have k := h.k₂.k
  unfold Plin at z k
  have e : p₂ = 249420 := by norm_num [L, R] at z ⊢; linarith
  have t : T₃ = 900 := by rw [e] at k; norm_num [L, R] at k ⊢; linarith
  obtain ⟨a, b⟩ := izoterma_e (by norm_num [L]) (by norm_num [L]) h.k₁
  obtain ⟨-, c, d⟩ := izobara_e h.k₂
  obtain ⟨f, g⟩ := izohora_e h.k₃
  refine ⟨e, t, ?_, b, ?_, ?_, f, ?_⟩
  · rw [a, show 1.0 * L / (3.0 * L) = (3 : ℝ)⁻¹ by norm_num [L], Real.log_inv]; norm_num [R]
  · rw [c, t]; norm_num [R]
  · rw [d, t]; norm_num [R]
  · rw [g, t]; norm_num [R]
/-- pomozno -/
theorem cikel_p : Cikel 249420 900 (-Delo (fun V => 0.10 * R * 300 / V) (3.0 * L) (1.0 * L)) (Delo (fun V => 0.10 * R * 300 / V) (3.0 * L) (1.0 * L))
    1745.94 (-498.84) (0.10 * (5 / 2 * R) * (300 - 900)) 0 :=
  ⟨izoterma_p _ _ _ _ _, izobara_p _ _ _ _ _ _ _ _ _ (by norm_num [L, R]) (by norm_num [L, R]) (by norm_num [L]) (by norm_num [R]),
    izohora_p _ _ _ _ _⟩
/-- Naloga 1: produkt nRT₁.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#cikel-nrt
besedilo: »$nRT_1 = 0{,}10 \cdot 8{,}314 \cdot 300\,\mathrm{J} \approx 249{,}4\,\mathrm{J}$.« -/
theorem cikel_nrt : 0.10 * R * 300 = 0.10 * 8.314 * 300 ∧ |0.10 * R * 300 - 249.4| < 0.05 := by norm_num [R, abs_lt]
/-- Naloga 1, korak 1 → 2: izotermno stiskanje.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#cikel-izoterma
besedilo: »Izotermno $1 \to 2$: $A_{12} = -nRT_1\ln(V_2/V_1) = nRT_1\ln(V_1/V_2) = 249{,}4\,\mathrm{J} \cdot \ln 3 \approx 274{,}0\,\mathrm{J}$; $\Delta W_n = 0$, zato $Q_{12} = -274{,}0\,\mathrm{J}$ (plin toploto odda).« -/
theorem cikel_izoterma (p₂ T₃ Q₁₂ A₁₂ Q₂₃ A₂₃ Q₃₁ A₃₁ : ℝ) (h : Cikel p₂ T₃ Q₁₂ A₁₂ Q₂₃ A₂₃ Q₃₁ A₃₁) :
    A₁₂ = -(0.10 * R * 300 * Real.log (1.0 * L / (3.0 * L))) ∧ A₁₂ = 0.10 * R * 300 * Real.log (3.0 * L / (1.0 * L)) ∧
      |249.4 * Real.log 3 - 274.0| < 0.05 ∧ |A₁₂ - 274.0| < 0.05 ∧ Wn (5 / 2 * R) 0.10 300 - Wn (5 / 2 * R) 0.10 300 = 0 ∧
      Q₁₂ = -A₁₂ ∧ |Q₁₂ - (-274.0)| < 0.05 := by
  obtain ⟨-, -, a, b, -⟩ := cikel_e h
  have l := ln3
  have a0 := (izoterma_e (by norm_num [L]) (by norm_num [L]) h.k₁).1
  refine ⟨a0, ?_, ?_, ?_, sub_self _, b, ?_⟩
  · rw [a, show 3.0 * L / (1.0 * L) = (3 : ℝ) by norm_num [L]]; norm_num [R]
  · rw [abs_lt]; constructor <;> linarith
  · rw [a, abs_lt]; constructor <;> linarith
  · rw [b, a, abs_lt]; constructor <;> linarith
example := cikel_izoterma _ _ _ _ _ _ _ _ cikel_p
/-- Naloga 1: tlak v stanju 2.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#cikel-tlak
besedilo: »Tlak v stanju 2: $p_2 = nRT_1/V_2 = 249{,}4\,\mathrm{J}/1{,}0 \cdot 10^{-3}\,\mathrm{m^3} \approx 2{,}49 \cdot 10^5\,\mathrm{Pa}$.« -/
theorem cikel_tlak (p₂ T₃ Q₁₂ A₁₂ Q₂₃ A₂₃ Q₃₁ A₃₁ : ℝ) (h : Cikel p₂ T₃ Q₁₂ A₁₂ Q₂₃ A₂₃ Q₃₁ A₃₁) :
    p₂ = 0.10 * R * 300 / (1.0 * L) ∧ |249.4 / (1.0 / 10 ^ 3) - 2.49 * 10 ^ 5| < (0.005 * 10 ^ 5 : ℝ) ∧ |p₂ - 2.49 * 10 ^ 5| < 0.005 * 10 ^ 5 := by
  rw [(cikel_e h).1]; norm_num [R, L, abs_lt]
example := cikel_tlak _ _ _ _ _ _ _ _ cikel_p
/-- Naloga 1, korak 2 → 3: izobarno razširjanje na trikratno prostornino.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#cikel-izobara
besedilo: »$T_3 = 3T_1 = 900\,\mathrm{K}$ in $\Delta T = 600\,\mathrm{K}$. $A_{23} = -nR\Delta T = -0{,}10 \cdot 8{,}314 \cdot 600\,\mathrm{J} \approx -498{,}8\,\mathrm{J}$, $Q_{23} = nC_p\Delta T = 0{,}10 \cdot 3{,}5 \cdot 8{,}314 \cdot 600\,\mathrm{J} \approx 1745{,}9\,\mathrm{J}$.« -/
theorem cikel_izobara (p₂ T₃ Q₁₂ A₁₂ Q₂₃ A₂₃ Q₃₁ A₃₁ : ℝ) (h : Cikel p₂ T₃ Q₁₂ A₁₂ Q₂₃ A₂₃ Q₃₁ A₃₁) :
    T₃ = 3 * 300 ∧ T₃ = 900 ∧ T₃ - 300 = 600 ∧ A₂₃ = -(0.10 * 8.314 * 600) ∧ |A₂₃ - (-498.8)| < 0.05 ∧
      Q₂₃ = 0.10 * 3.5 * 8.314 * 600 ∧ |Q₂₃ - 1745.9| < 0.05 := by
  obtain ⟨-, t, -, -, a, q, -⟩ := cikel_e h
  rw [t, a, q]; norm_num [abs_lt]
example := cikel_izobara _ _ _ _ _ _ _ _ cikel_p
/-- Naloga 1, korak 3 → 1: izohorno ohlajanje.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#cikel-izohora
besedilo: »Izohorno $3 \to 1$: $A_{31} = 0$, $Q_{31} = nC_V(T_1 - T_3) = 0{,}10 \cdot 2{,}5 \cdot 8{,}314 \cdot (-600)\,\mathrm{J} \approx -1247{,}1\,\mathrm{J}$.« -/
theorem cikel_izohora (p₂ T₃ Q₁₂ A₁₂ Q₂₃ A₂₃ Q₃₁ A₃₁ : ℝ) (h : Cikel p₂ T₃ Q₁₂ A₁₂ Q₂₃ A₂₃ Q₃₁ A₃₁) :
    A₃₁ = 0 ∧ Q₃₁ = 0.10 * (5 / 2 * R) * (300 - T₃) ∧ Q₃₁ = 0.10 * 2.5 * 8.314 * (-600) ∧ |Q₃₁ - (-1247.1)| < 0.05 := by
  obtain ⟨-, t, -, -, -, -, a, q⟩ := cikel_e h
  rw [t, a, q]; norm_num [abs_lt, R]
example := cikel_izohora _ _ _ _ _ _ _ _ cikel_p
/-- Naloga 1: celotno delo in preizkus s prvim zakonom za krog.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#cikel-celota
besedilo: »Cikel: $A_\text{cel} = 274{,}0\,\mathrm{J} - 498{,}8\,\mathrm{J} \approx -224{,}8\,\mathrm{J}$, torej plin opravi $A'_\text{cel} \approx 224{,}8\,\mathrm{J}$. Preizkus s prvim zakonom ($\Delta W_n = 0$): $Q_\text{cel} = -274{,}0 + 1745{,}9 - 1247{,}1 \approx 224{,}8\,\mathrm{J} = -A_\text{cel}$. ✓« -/
theorem cikel_celota (p₂ T₃ Q₁₂ A₁₂ Q₂₃ A₂₃ Q₃₁ A₃₁ : ℝ) (h : Cikel p₂ T₃ Q₁₂ A₁₂ Q₂₃ A₂₃ Q₃₁ A₃₁) :
    (274.0 - 498.8 : ℝ) = -224.8 ∧ |A₁₂ + A₂₃ + A₃₁ - (-224.8)| < 0.05 ∧ |-(A₁₂ + A₂₃ + A₃₁) - 224.8| < 0.05 ∧
      (-274.0 + 1745.9 - 1247.1 : ℝ) = 224.8 ∧ Q₁₂ + Q₂₃ + Q₃₁ = -(A₁₂ + A₂₃ + A₃₁) := by
  obtain ⟨-, -, a, b, c, d, e, f⟩ := cikel_e h
  have l := ln3
  refine ⟨by norm_num, ?_, ?_, by norm_num, by rw [b, c, d, e, f]; ring⟩ <;> rw [a, c, e, abs_lt] <;> constructor <;> linarith
example := cikel_celota _ _ _ _ _ _ _ _ cikel_p
/-- Naloga 1: izkoristek; pozitivna je le toplota Q₂₃.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#cikel-izkoristek
besedilo: »Toplota je pozitivna le v koraku $2 \to 3$: $\eta = 224{,}8/1745{,}9 \approx 0{,}129$.« -/
theorem cikel_izkoristek (p₂ T₃ Q₁₂ A₁₂ Q₂₃ A₂₃ Q₃₁ A₃₁ : ℝ) (h : Cikel p₂ T₃ Q₁₂ A₁₂ Q₂₃ A₂₃ Q₃₁ A₃₁) :
    0 < Q₂₃ ∧ Q₁₂ < 0 ∧ Q₃₁ < 0 ∧ |(224.8 / 1745.9 : ℝ) - 0.129| < 0.0005 ∧ |-(A₁₂ + A₂₃ + A₃₁) / Q₂₃ - 0.129| < 0.0005 := by
  obtain ⟨-, -, a, b, c, d, e, f⟩ := cikel_e h
  have l := ln3
  refine ⟨by rw [d]; norm_num, by rw [b, a]; linarith, by rw [f]; norm_num, by norm_num [abs_lt], ?_⟩
  rw [a, c, d, e, abs_lt, lt_sub_iff_add_lt, lt_div_iff₀ (by norm_num), sub_lt_iff_lt_add, div_lt_iff₀ (by norm_num)]
  constructor <;> linarith
example := cikel_izkoristek _ _ _ _ _ _ _ _ cikel_p

/-! ## Naloga 2: izpeljava adiabate -/
/-- Naloga 2: energija sistema W(s) in okolice E(s) med procesom; okolica oddaja toploto s hitrostjo q in delo s hitrostjo w. Potem je dW = q + w in ΔW_n = Q + A.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#prvi-zakon-diferencialno
besedilo: »Če zaprt sistem preide iz stanja 1 v stanje 2 in prejme toploto $Q$ in delo $A$, je $\Delta W_n = Q + A$; za majhno spremembo $\mathrm{d}W_n = \delta Q + \delta A$.« -/
theorem prvi_diferencialno (W E q w : ℝ → ℝ) (a b C : ℝ) (h : ∀ s, W s + E s = C) (hE : ∀ s, HasDerivAt E (-(q s + w s)) s)
    (hq : Continuous q) (hw : Continuous w) : (∀ s, HasDerivAt W (q s + w s) s) ∧
      W b - W a = (∫ s in a..b, q s) + ∫ s in a..b, w s := by
  have d : ∀ s, HasDerivAt W (q s + w s) s := fun s => by
    have e : W = fun s => C - E s := funext fun s => by linarith [h s]
    rw [e]; simpa [add_comm] using (hE s).const_sub C
  refine ⟨d, ?_⟩
  rw [← intervalIntegral.integral_add (hq.intervalIntegrable _ _) (hw.intervalIntegrable _ _),
    intervalIntegral.integral_eq_sub_of_hasDerivAt (fun s _ => d s) ((hq.add hw).intervalIntegrable _ _)]
/-- pomozno -/
theorem prvi_dif_p (s : ℝ) : HasDerivAt (fun s : ℝ => -(3 * s)) (-((fun _ => 1) s + (fun _ => 2) s)) s := by
  refine ((hasDerivAt_id' s).const_mul (3 : ℝ)).fun_neg.congr_deriv ?_
  norm_num
example := prvi_diferencialno (fun s => 3 * s) (fun s => -(3 * s)) (fun _ => 1) (fun _ => 2) 0 1 0 (fun s => by ring) prvi_dif_p
  continuous_const continuous_const
/-- Naloga 2: diferencial energije nC_VT(s) in prejetega dela A(s) = −∫p dV od V₀ do V(s).
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#diferenciala
besedilo: »je $\mathrm{d}W_n = nC_V\,\mathrm{d}T$; pri reverzibilni spremembi je $\delta A = -p\,\mathrm{d}V$« -/
theorem diferenciala (n cV V₀ s T' V' : ℝ) (p T V : ℝ → ℝ) (hp : Continuous p) (hT : HasDerivAt T T' s) (hV : HasDerivAt V V' s) :
    HasDerivAt (fun s => Wn cV n (T s)) (n * cV * T') s ∧ HasDerivAt (fun s => Delo p V₀ (V s)) (-(p (V s) * V')) s :=
  ⟨hT.const_mul _, ((intervalIntegral.integral_hasDerivAt_right (hp.intervalIntegrable _ _)
    (hp.stronglyMeasurableAtFilter _ _) hp.continuousAt).comp s hV).fun_neg⟩
example := diferenciala 1 R 1 0 1 1 (fun _ => 1) (fun s => s) (fun s => s) continuous_const (hasDerivAt_id' 0) (hasDerivAt_id' 0)

/-- Stanje na adiabati v eni točki: odvodi p', V', T' po parametru, plinska enačba v okolici in prvi zakon brez toplote. -/
structure Tocka (n cV p' V' T' s : ℝ) (p V T : ℝ → ℝ) : Prop where
  hn : 0 < n
  hc : 0 < cV
  hp0 : 0 < p s
  hV0 : 0 < V s
  hp : HasDerivAt p p' s
  hV : HasDerivAt V V' s
  hT : HasDerivAt T T' s
  plin : ∀ᶠ t in nhds s, Plin (p t) (V t) n (T t)
  prvi : n * cV * T' = -(p s * V')
/-- pomozno -/
theorem tocka_e {n cV p' V' T' s : ℝ} {p V T : ℝ → ℝ} (h : Tocka n cV p' V' T' s p V T) :
    p s * V' + V s * p' = n * R * T' ∧ cV * (p s * V' + V s * p') = -(R * (p s * V')) ∧ (cV + R) * (p s * V') + cV * (V s * p') = 0 ∧
      kap cV * (V' / V s) + p' / p s = 0 := by
  have d := (h.hp.mul h.hV).unique ((h.hT.const_mul (n * R)).congr_of_eventuallyEq h.plin)
  have e := h.prvi
  have hn := h.hn
  have hc := h.hc
  have h1 := h.hp0
  have h2 := h.hV0
  have a : p s * V' + V s * p' = n * R * T' := by linarith
  have b : cV * (p s * V' + V s * p') = -(R * (p s * V')) := by rw [a]; linear_combination R * e
  have c : (cV + R) * (p s * V') + cV * (V s * p') = 0 := by linear_combination b
  refine ⟨a, b, c, ?_⟩
  unfold kap; field_simp; linear_combination c
/-- pomozno -/
theorem tocka_p : Tocka 1 R (-2) 1 (-(1 / R)) 1 (fun s => 1 / s ^ 2) (fun s => s) (fun s => 1 / (R * s)) := by
  have hR := R_poz
  refine ⟨one_pos, hR, by norm_num, one_pos, ?_, hasDerivAt_id' 1, ?_, ?_, by field_simp⟩
  · have := ((hasDerivAt_id' (1 : ℝ)).fun_pow 2).fun_inv (by norm_num)
    simpa [one_div] using this
  · have := ((hasDerivAt_id' (1 : ℝ)).const_mul R).fun_inv (by simpa using hR.ne')
    refine (this.congr_deriv ?_).congr_of_eventuallyEq (Filter.Eventually.of_forall fun s => by simp)
    field_simp
  · filter_upwards [lt_mem_nhds one_pos] with t ht
    unfold Plin; field_simp
/-- Naloga 2: diferencirana plinska enačba in izločitev dT.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#izlocitev
besedilo: »Torej $nC_V\,\mathrm{d}T = -p\,\mathrm{d}V$. Iz $pV = nRT$ diferenciramo $p\,\mathrm{d}V + V\,\mathrm{d}p = nR\,\mathrm{d}T$ in izločimo $\mathrm{d}T$: $C_V(p\,\mathrm{d}V + V\,\mathrm{d}p) = -Rp\,\mathrm{d}V$.« -/
theorem izlocitev (n cV p' V' T' s : ℝ) (p V T : ℝ → ℝ) (h : Tocka n cV p' V' T' s p V T) : n * cV * T' = -(p s * V') ∧
    p s * V' + V s * p' = n * R * T' ∧ cV * (p s * V' + V s * p') = -(R * (p s * V')) :=
  ⟨h.prvi, (tocka_e h).1, (tocka_e h).2.1⟩
example := izlocitev _ _ _ _ _ _ _ _ _ tocka_p
/-- Naloga 2: s C_p = C_V + R in deljenjem s C_V·pV.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#locitev
besedilo: »S $C_V + R = C_p$ dobimo $C_pp\,\mathrm{d}V + C_VV\,\mathrm{d}p = 0$, torej $\kappa\frac{\mathrm{d}V}{V} + \frac{\mathrm{d}p}{p} = 0$.« -/
theorem locitev (n cV cp p' V' T' s : ℝ) (p V T : ℝ → ℝ) (h : Tocka n cV p' V' T' s p V T) (hc : cV + R = cp) :
    cp * (p s * V') + cV * (V s * p') = 0 ∧ cp / cV * (V' / V s) + p' / p s = 0 := by
  rw [← hc]; exact ⟨(tocka_e h).2.2.1, (tocka_e h).2.2.2⟩
example := locitev _ _ _ _ _ _ _ _ _ _ tocka_p rfl
/-- pomozno -/
theorem adi_lnp {n cV : ℝ} {p V T : ℝ → ℝ} {a b : ℝ} (h : Adiabata n cV p V T a b) (s : ℝ) (hs : s ∈ Set.Icc a b) :
    kap cV * Real.log (V s) + Real.log (p s) = kap cV * Real.log (V a) + Real.log (p a) := by
  have ha : a ∈ Set.Icc a b := ⟨le_rfl, h.hab⟩
  have hR := R_poz
  have r : ∀ s ∈ Set.Icc a b, 0 < p s := fun s hs => by
    have := h.plin s hs
    unfold Plin at this
    have h1 := h.hV s hs
    have h2 := h.hT s hs
    have h3 := h.hn
    exact pos_of_mul_pos_left (by rw [this]; positivity) h1.le
  have l : ∀ s ∈ Set.Icc a b, kap cV * Real.log (V s) + Real.log (p s) = Real.log (p s * V s ^ kap cV) := fun s hs => by
    rw [Real.log_mul (r s hs).ne' (Real.rpow_pos_of_pos (h.hV s hs) _).ne', Real.log_rpow (h.hV s hs), add_comm]
  rw [l s hs, l a ha, adi_p h s hs]
/-- Naloga 2: integracija.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#integracija
besedilo: »Integracija: $\kappa\ln V + \ln p = \text{konst.}$, torej $pV^\kappa = \text{konst.}$« -/
theorem integracija (n cV : ℝ) (p V T : ℝ → ℝ) (a b : ℝ) (h : Adiabata n cV p V T a b) : ∀ s ∈ Set.Icc a b,
    kap cV * Real.log (V s) + Real.log (p s) = kap cV * Real.log (V a) + Real.log (p a) ∧ p s * V s ^ kap cV = p a * V a ^ kap cV :=
  fun s hs => ⟨adi_lnp h s hs, adi_p h s hs⟩
example := integracija _ _ _ _ _ _ _ adi_z 1 ⟨zero_le_one, le_rfl⟩
/-- Naloga 2: naklon dp/dV = p'/V' na adiabati (V' ≠ 0) in na izotermi skozi isto točko; razmerje je κ > 1.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#naklon
besedilo: »iz 4. koraka je za adiabato $\frac{\mathrm{d}p}{\mathrm{d}V} = -\kappa\frac{p}{V}$, iz $pV = \text{konst.}$ za izotermo $-\frac{p}{V}$. Ker je $\kappa = C_p/C_V > 1$, je adiabata v isti točki $\kappa$-krat bolj strma.« -/
theorem naklon (n cV p' V' T' s : ℝ) (p V T : ℝ → ℝ) (h : Tocka n cV p' V' T' s p V T) (hV' : V' ≠ 0) :
    p' / V' = -(kap cV * (p s / V s)) ∧ deriv (fun v => p s * V s / v) (V s) = -(p s / V s) ∧
      p' / V' = kap cV * deriv (fun v => p s * V s / v) (V s) ∧ 1 < kap cV := by
  have e := (tocka_e h).2.2.2
  have h1 := h.hp0
  have h2 := h.hV0
  have a : p' / V' = -(kap cV * (p s / V s)) := by
    field_simp at e ⊢; linear_combination e
  have b := (naklona 1 (V s) (p s) h2).2.deriv
  exact ⟨a, b, by rw [a, b]; ring, kap_1 h.hc⟩
example := naklon _ _ _ _ _ _ _ _ _ tocka_p one_ne_zero

/-! ## Naloga 3 -/
/-- Naloga 3: začetno in končno stanje imata isto temperaturo.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#poti-stanji
besedilo: »Začetno in končno stanje imata enak produkt $pV = 200\,\mathrm{J}$, torej enako temperaturo; za idealni plin je zato po obeh poteh $\Delta W_n = 0$.« -/
theorem poti_stanji (cV n Ts Te Ta Tb Qa₁ Aa₁ Qa₂ Aa₂ Qb₁ Ab₁ Qb₂ Ab₂ : ℝ) (h : DvePoti cV n Ts Te Ta Tb Qa₁ Aa₁ Qa₂ Aa₂ Qb₁ Ab₁ Qb₂ Ab₂) :
    2.0 * bar * (1.0 * L) = 200 ∧ 1.0 * bar * (2.0 * L) = 200 ∧ Ts = Te ∧ Wn cV n Te - Wn cV n Ts = 0 := by
  refine ⟨by norm_num [bar, L], by norm_num [bar, L], (poti_e h).1, by rw [(poti_e h).1, sub_self]⟩
example := poti_stanji _ _ _ _ _ _ _ _ _ _ _ _ _ _ poti_prica
/-- Naloga 3, pot (a).
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#pot-a
besedilo: »Pot (a): plin opravi delo le na izobari, $A' = 2{,}0 \cdot 10^5\,\mathrm{Pa} \cdot 1{,}0 \cdot 10^{-3}\,\mathrm{m^3} = 200\,\mathrm{J}$, torej $A = -200\,\mathrm{J}$ in $Q_a = \Delta W_n - A = 200\,\mathrm{J}$.« -/
theorem pot_a (cV n Ts Te Ta Tb Qa₁ Aa₁ Qa₂ Aa₂ Qb₁ Ab₁ Qb₂ Ab₂ : ℝ) (h : DvePoti cV n Ts Te Ta Tb Qa₁ Aa₁ Qa₂ Aa₂ Qb₁ Ab₁ Qb₂ Ab₂) :
    Aa₂ = 0 ∧ -Aa₁ = 2.0 * 10 ^ 5 * (1.0 / 10 ^ 3) ∧ -Aa₁ = 200 ∧ Aa₁ + Aa₂ = -200 ∧
      Qa₁ + Qa₂ = (Wn cV n Te - Wn cV n Ts) - (Aa₁ + Aa₂) ∧ Qa₁ + Qa₂ = 200 := by
  obtain ⟨t, a, b, -, -, q, -⟩ := poti_e h
  rw [t, a, b, q]; norm_num
example := pot_a _ _ _ _ _ _ _ _ _ _ _ _ _ _ poti_prica
/-- Naloga 3, pot (b).
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#pot-b
besedilo: »Pot (b): $A' = 1{,}0 \cdot 10^5\,\mathrm{Pa} \cdot 1{,}0 \cdot 10^{-3}\,\mathrm{m^3} = 100\,\mathrm{J}$, zato $Q_b = 100\,\mathrm{J}$.« -/
theorem pot_b (cV n Ts Te Ta Tb Qa₁ Aa₁ Qa₂ Aa₂ Qb₁ Ab₁ Qb₂ Ab₂ : ℝ) (h : DvePoti cV n Ts Te Ta Tb Qa₁ Aa₁ Qa₂ Aa₂ Qb₁ Ab₁ Qb₂ Ab₂) :
    -(Ab₁ + Ab₂) = 1.0 * 10 ^ 5 * (1.0 / 10 ^ 3) ∧ -(Ab₁ + Ab₂) = 100 ∧ Qb₁ + Qb₂ = 100 := by
  obtain ⟨-, -, -, c, d, -, q⟩ := poti_e h
  rw [c, d, q]; norm_num
example := pot_b _ _ _ _ _ _ _ _ _ _ _ _ _ _ poti_prica
/-- Naloga 3: toplota in delo sta po poteh različna, vsota Q + A = ΔW_n pa je obakrat 0; funkcija dveh stanj F(začetek, konec), ki bi dala prejeto toploto za
vsako pot, zato ne obstaja.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#toplota-ni-funkcija
besedilo: »Med istima stanjema je plin prejel različno toploto, zato toplota ni funkcija stanja (in prav tako ne delo). Funkcija stanja je le njuna vsota $Q + A = \Delta W_n$, ki je po obeh poteh $0$.« -/
theorem toplota_ni_funkcija (cV n Ts Te Ta Tb Qa₁ Aa₁ Qa₂ Aa₂ Qb₁ Ab₁ Qb₂ Ab₂ : ℝ)
    (h : DvePoti cV n Ts Te Ta Tb Qa₁ Aa₁ Qa₂ Aa₂ Qb₁ Ab₁ Qb₂ Ab₂) :
    (¬∃ F : ℝ × ℝ → ℝ × ℝ → ℝ, Qa₁ + Qa₂ = F (2.0 * bar, 1.0 * L) (1.0 * bar, 2.0 * L) ∧ Qb₁ + Qb₂ = F (2.0 * bar, 1.0 * L) (1.0 * bar, 2.0 * L)) ∧
    (¬∃ F : ℝ × ℝ → ℝ × ℝ → ℝ, Aa₁ + Aa₂ = F (2.0 * bar, 1.0 * L) (1.0 * bar, 2.0 * L) ∧ Ab₁ + Ab₂ = F (2.0 * bar, 1.0 * L) (1.0 * bar, 2.0 * L)) ∧
    (Qa₁ + Qa₂) + (Aa₁ + Aa₂) = 0 ∧ (Qb₁ + Qb₂) + (Ab₁ + Ab₂) = 0 := by
  obtain ⟨t, a, b, c, d, e, f⟩ := poti_e h
  rw [a, b, c, d, e, f]
  refine ⟨?_, ?_, by norm_num, by norm_num⟩ <;> rintro ⟨F, x, y⟩ <;> rw [← x] at y <;> norm_num at y
example := toplota_ni_funkcija _ _ _ _ _ _ _ _ _ _ _ _ _ _ poti_prica

/-! ## Drugače -/
/-- Na sliki: pri razširjanju (V > V₁) z istega stanja je tlak na adiabati p₁(V₁/V)^κ manjši od tlaka na izotermi p₁V₁/V.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#adiabata-pod-izotermo
besedilo: »Pri razširjanju adiabata pade hitreje kot izoterma« -/
theorem adiabata_pod (cV p₁ V₁ V : ℝ) (hc : 0 < cV) (hp : 0 < p₁) (h1 : 0 < V₁) (hV : V₁ < V) :
    p₁ * (V₁ / V) ^ kap cV < p₁ * V₁ / V := by
  have h0 := h1.trans hV
  rw [mul_div_assoc]
  refine mul_lt_mul_of_pos_left ?_ hp
  nth_rw 2 [← Real.rpow_one (V₁ / V)]
  exact Real.rpow_lt_rpow_of_exponent_gt (by positivity) ((div_lt_one h0).2 hV) (kap_1 hc)
example := adiabata_pod R 1 1 2 R_poz one_pos one_pos (by norm_num)
/-- Uporaba, kalorimeter: A = 0 da Q_V = ΔW_n; za plinske zmesi pred in po sežigu pri isti T je Δ(pV) = Δn·RT; pri benzojski kislini se 7,5 mol O₂ porabi in
nastane 7 mol CO₂ (voda je tekoča), pri 298,15 K je razlika okoli 1,24 kJ na mol.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#kalorimeter
besedilo: »izmerimo $Q_V = \Delta W_n$ sežiga, v tabelah pa potrebujemo $\Delta H = \Delta W_n + \Delta(pV) \approx \Delta W_n + \Delta n_{\text{plin}}RT$. Pri sežigu benzojske kisline, s katero kalorimetre umerjamo, je $\Delta n_{\text{plin}} = 7 - 7{,}5 = -0{,}5$ na mol, zato se $\Delta H$ in $\Delta W_n$ pri $25\,^\circ\mathrm{C}$ razlikujeta le za okoli $1{,}24\,\mathrm{kJ/mol}$« -/
theorem kalorimeter (W₁ W₂ Q p₁ p₂ V n₁ n₂ T : ℝ) (p : ℝ → ℝ) (h : Prvi Q (Delo p V V) W₁ W₂) (a : Plin p₁ V n₁ T) (b : Plin p₂ V n₂ T) :
    Q = W₂ - W₁ ∧ H W₂ p₂ V - H W₁ p₁ V = (W₂ - W₁) + (p₂ * V - p₁ * V) ∧ H W₂ p₂ V - H W₁ p₁ V = (W₂ - W₁) + (n₂ - n₁) * R * T ∧
      (7 - 7.5 : ℝ) = -0.5 ∧ |(7 - 7.5) * R * 298.15 - (-1.24 * 1000)| < 0.005 * 1000 := by
  rw [delo_enaka] at h
  unfold Prvi at h
  unfold Plin at a b
  refine ⟨by linarith, by unfold H; ring, by unfold H; rw [a, b]; ring, by norm_num, by norm_num [R, abs_lt]⟩
example := kalorimeter 10 3 (-7) (7.5 * R) (7 * R) 1 7.5 7 1 (fun _ => 1) (by rw [delo_enaka]; norm_num [Prvi]) (by unfold Plin; ring) (by unfold Plin; ring)
/-- Zveza med temperaturo in tlakom na adiabati.
pomozno -/
theorem adi_Tp {n cV : ℝ} {p V T : ℝ → ℝ} {a b : ℝ} (h : Adiabata n cV p V T a b) (hp : 0 < p a) :
    T b = T a * (p b / p a) ^ ((kap cV - 1) / kap cV) := by
  have ha : a ∈ Set.Icc a b := ⟨le_rfl, h.hab⟩
  have hb : b ∈ Set.Icc a b := ⟨h.hab, le_rfl⟩
  have q : 0 < V a / V b := div_pos (h.hV a ha) (h.hV b hb)
  have k := kap_1 h.hc
  rw [(adi_konec h).1, (adi_konec h).2, mul_div_cancel_left₀ _ hp.ne', ← Real.rpow_mul q.le, mul_div_cancel₀ _ (by linarith)]
/-- pomozno -/
theorem koren7 : 1.3687 < (3 : ℝ) ^ (2 / 7 : ℝ) ∧ (3 : ℝ) ^ (2 / 7 : ℝ) < 1.3688 := by
  have e : ((3 : ℝ) ^ (2 / 7 : ℝ)) ^ 7 = 9 := by rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num)]; norm_num
  have p : 0 < (3 : ℝ) ^ (2 / 7 : ℝ) := by positivity
  exact ⟨lt_of_pow_lt_pow_left₀ 7 p.le (by rw [e]; norm_num), lt_of_pow_lt_pow_left₀ 7 (by norm_num) (by rw [e]; norm_num)⟩
/-- Uporaba, kompresorji: zrak (C_V = 5R/2) z 1 bar in 300 K v eni stopnji na 9 bar, ali v dveh stopnjah z razmerjem 3 in vmesnim ohlajanjem na 300 K;
delo na mol je v vsaki stopnji C_pΔT.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#kompresorja
besedilo: »Adiabatno stiskanje zraka z $1$ na $9\,\mathrm{bar}$ ga segreje s $300\,\mathrm{K}$ na okoli $562\,\mathrm{K}$. Če stiskamo v dveh stopnjah po razmerju $3$ in zrak med njima ohladimo nazaj na $300\,\mathrm{K}$, se v vsaki stopnji segreje le na okoli $411\,\mathrm{K}$; pot se približa izotermi in kompresor porabi okoli $16\,\%$ manj dela (pri pretočnem stroju je delo na mol $C_p\Delta T$)« -/
theorem kompresorja (n₁ n₂ n₃ : ℝ) (p V T p' V' T' p'' V'' T'' : ℝ → ℝ) (a b : ℝ) (h : Adiabata n₁ (5 / 2 * R) p V T a b)
    (h1 : Adiabata n₂ (5 / 2 * R) p' V' T' a b) (h2 : Adiabata n₃ (5 / 2 * R) p'' V'' T'' a b)
    (hT : T a = 300 ∧ T' a = 300 ∧ T'' a = 300) (hp : p a = 1 * bar ∧ p b = 9 * bar) (hp1 : p' a = 1 * bar ∧ p' b = 3 * bar)
    (hp2 : p'' a = 3 * bar ∧ p'' b = 9 * bar) : |T b - 562| < 0.5 ∧ |T' b - 411| < 0.5 ∧ |T'' b - 411| < 0.5 ∧
      |1 - (7 / 2 * R * (T' b - T' a) + 7 / 2 * R * (T'' b - T'' a)) / (7 / 2 * R * (T b - T a)) - 0.16| < 0.005 := by
  have hb : 0 < bar := by norm_num [bar]
  have k : (kap (5 / 2 * R) - 1) / kap (5 / 2 * R) = 2 / 7 := by rw [kap5]; norm_num
  have e := adi_Tp h (by rw [hp.1]; positivity)
  have e1 := adi_Tp h1 (by rw [hp1.1]; positivity)
  have e2 := adi_Tp h2 (by rw [hp2.1]; positivity)
  rw [k, hp.1, hp.2, hT.1, show 9 * bar / (1 * bar) = 3 * 3 by field_simp; norm_num, Real.mul_rpow (by norm_num) (by norm_num)] at e
  rw [k, hp1.1, hp1.2, hT.2.1, show 3 * bar / (1 * bar) = 3 by field_simp] at e1
  rw [k, hp2.1, hp2.2, hT.2.2, show 9 * bar / (3 * bar) = 3 by field_simp; norm_num] at e2
  obtain ⟨l, u⟩ := koren7
  have hR := R_poz
  rw [e, e1, e2, hT.1, hT.2.1, hT.2.2]
  generalize (3 : ℝ) ^ (2 / 7 : ℝ) = x at *
  have q : 1 - (7 / 2 * R * (300 * x - 300) + 7 / 2 * R * (300 * x - 300)) / (7 / 2 * R * (300 * (x * x) - 300)) = 1 - 2 / (x + 1) := by
    have h1 : x + 1 ≠ 0 := by linarith
    have h2 : x - 1 ≠ 0 := by linarith
    rw [show 7 / 2 * R * (300 * x - 300) + 7 / 2 * R * (300 * x - 300) = 7 / 2 * R * 300 * (x - 1) * 2 by ring,
      show 7 / 2 * R * (300 * (x * x) - 300) = 7 / 2 * R * 300 * (x - 1) * (x + 1) by ring, mul_div_mul_left _ _ (by positivity)]
  rw [q]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> rw [abs_lt]
  · constructor <;> nlinarith
  · constructor <;> linarith
  · constructor <;> linarith
  · have h1 : 0 < x + 1 := by linarith
    have a : 2 / (x + 1) < 0.845 := by rw [div_lt_iff₀ h1]; linarith
    have b : 0.835 < 2 / (x + 1) := by rw [lt_div_iff₀ h1]; linarith
    constructor <;> linarith
/-- Adiabata od tlaka P pri 300 K do tlaka P' = kP.
pomozno -/
theorem komp_p (P P' k : ℝ) (hP : 0 < P) (hk : 1 ≤ k) (h : P' = k * P) :
    Adiabata 1 (5 / 2 * R) (ep 1 (5 / 2 * R) (R * 300 / P) 300 (-(5 / 7 * Real.log k))) (eV (R * 300 / P) (-(5 / 7 * Real.log k)))
      (eT (5 / 2 * R) 300 (-(5 / 7 * Real.log k))) 0 1 ∧ eT (5 / 2 * R) 300 (-(5 / 7 * Real.log k)) 0 = 300 ∧
    ep 1 (5 / 2 * R) (R * 300 / P) 300 (-(5 / 7 * Real.log k)) 0 = P ∧ ep 1 (5 / 2 * R) (R * 300 / P) 300 (-(5 / 7 * Real.log k)) 1 = P' := by
  have hR := R_poz
  have hk0 : 0 < k := by linarith
  refine ⟨adi_prica _ _ _ _ _ _ one_pos cv5 (by positivity) (by norm_num) zero_le_one, by simp [eT], ?_, ?_⟩
  · unfold ep eT eV; simp only [mul_zero, Real.exp_zero]; field_simp
  · unfold ep eT eV
    rw [h, show -(R / (5 / 2 * R)) * -(5 / 7 * Real.log k) * 1 = Real.log k + -(5 / 7 * Real.log k) * 1 by field_simp; ring, Real.exp_add, Real.exp_log hk0]
    have := Real.exp_pos (-(5 / 7 * Real.log k) * 1)
    field_simp
/-- pomozno -/
theorem ena_stopnja : type_of% (komp_p (1 * bar) (9 * bar) 9 (by norm_num [bar]) (by norm_num) (by ring)) := komp_p (1 * bar) (9 * bar) 9 (by norm_num [bar]) (by norm_num) (by ring)
/-- pomozno -/
theorem prva_stopnja : type_of% (komp_p (1 * bar) (3 * bar) 3 (by norm_num [bar]) (by norm_num) (by ring)) := komp_p (1 * bar) (3 * bar) 3 (by norm_num [bar]) (by norm_num) (by ring)
/-- pomozno -/
theorem druga_stopnja : type_of% (komp_p (3 * bar) (9 * bar) 3 (by norm_num [bar]) (by norm_num) (by ring)) := komp_p (3 * bar) (9 * bar) 3 (by norm_num [bar]) (by norm_num) (by ring)
example := kompresorja 1 1 1 _ _ _ _ _ _ _ _ _ 0 1 ena_stopnja.1 prva_stopnja.1 druga_stopnja.1
  (And.intro ena_stopnja.2.1 (And.intro prva_stopnja.2.1 druga_stopnja.2.1)) ena_stopnja.2.2 prva_stopnja.2.2 druga_stopnja.2.2
/-- Korak 1: zgornja izobara, 3,0·10⁵ Pa, z 1,0 L na 4,0 L: delo plina.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#pravokotnik-razsirjanje
besedilo: »**Razširjanje pri $3{,}0 \cdot 10^5\,\mathrm{Pa}$:** plin opravi $3{,}0 \cdot 10^5 \cdot 3{,}0 \cdot 10^{-3}\,\mathrm{J} = 900\,\mathrm{J}$.« -/
theorem pravokotnik1 : -Delo (fun _ => 3.0 * 10 ^ 5) (1.0 * L) (4.0 * L) = 3.0 * 10 ^ 5 * (3.0 / 10 ^ 3) ∧
    -Delo (fun _ => 3.0 * 10 ^ 5) (1.0 * L) (4.0 * L) = 900 := by rw [delo_stalen]; norm_num [L]
/-- Korak 2: pri stalni prostornini ni dela, ne glede na tlak.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#pravokotnik-izohora
besedilo: »**Izohorno ohlajanje:** $\Delta V = 0$, ni dela.« -/
theorem pravokotnik2 (p : ℝ → ℝ) : 4.0 * L - 4.0 * L = 0 ∧ Delo p (4.0 * L) (4.0 * L) = 0 := ⟨sub_self _, delo_enaka p _⟩
/-- Korak 3: spodnja izobara, 1,0·10⁵ Pa, nazaj na 1,0 L: prejeto delo.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#pravokotnik-stiskanje
besedilo: »**Stiskanje pri $1{,}0 \cdot 10^5\,\mathrm{Pa}$:** plin prejme $1{,}0 \cdot 10^5 \cdot 3{,}0 \cdot 10^{-3}\,\mathrm{J} = 300\,\mathrm{J}$.« -/
theorem pravokotnik3 : Delo (fun _ => 1.0 * 10 ^ 5) (4.0 * L) (1.0 * L) = 1.0 * 10 ^ 5 * (3.0 / 10 ^ 3) ∧
    Delo (fun _ => 1.0 * 10 ^ 5) (4.0 * L) (1.0 * L) = 300 := by rw [delo_stalen]; norm_num [L]
/-- pomozno -/
theorem pravokotnik_A (p q : ℝ → ℝ) : -(Delo (fun _ => 3.0 * 10 ^ 5) (1.0 * L) (4.0 * L) + Delo p (4.0 * L) (4.0 * L) +
    Delo (fun _ => 1.0 * 10 ^ 5) (4.0 * L) (1.0 * L) + Delo q (1.0 * L) (1.0 * L)) = 600 := by
  rw [delo_enaka, delo_enaka, delo_stalen, delo_stalen]; norm_num [L]
/-- Korak 5: celotno delo plina v krogu je ploščina pravokotnika [1 L, 4 L] × [1, 3]·10⁵ Pa.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#pravokotnik-celota
besedilo: »**Celotno delo plina:** $900\,\mathrm{J} - 300\,\mathrm{J} = 600\,\mathrm{J}$, kar je ploščina pravokotnika: $2{,}0 \cdot 10^5\,\mathrm{Pa} \cdot 3{,}0 \cdot 10^{-3}\,\mathrm{m^3} = 600\,\mathrm{J}$.« -/
theorem pravokotnik5 (p q : ℝ → ℝ) : -(Delo (fun _ => 3.0 * 10 ^ 5) (1.0 * L) (4.0 * L) + Delo p (4.0 * L) (4.0 * L) +
    Delo (fun _ => 1.0 * 10 ^ 5) (4.0 * L) (1.0 * L) + Delo q (1.0 * L) (1.0 * L)) = 900 - 300 ∧ (900 - 300 : ℝ) = 600 ∧
    (volume (Set.Icc (1.0 * L) (4.0 * L) ×ˢ Set.Icc (1.0 * 10 ^ 5 : ℝ) (3.0 * 10 ^ 5))).toReal = 2.0 * 10 ^ 5 * (3.0 / 10 ^ 3) ∧
    (2.0 * 10 ^ 5 * (3.0 / 10 ^ 3) : ℝ) = 600 := by
  refine ⟨by rw [pravokotnik_A]; norm_num, by norm_num, ?_, by norm_num⟩
  rw [Measure.volume_eq_prod, Measure.prod_prod, Real.volume_Icc, Real.volume_Icc, ENNReal.toReal_mul,
    ENNReal.toReal_ofReal (by norm_num [L]), ENNReal.toReal_ofReal (by norm_num)]
  norm_num [L]
/-- Korak 6: prvi zakon za cel krog (energija W na koncu ista): neto prejeta toplota.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#pravokotnik-toplota
besedilo: »$\Delta W_n = 0$, zato je neto prejeta toplota $Q = 600\,\mathrm{J}$« -/
theorem pravokotnik6 (W Q : ℝ) (p q : ℝ → ℝ) (h : Prvi Q (Delo (fun _ => 3.0 * 10 ^ 5) (1.0 * L) (4.0 * L) + Delo p (4.0 * L) (4.0 * L) +
    Delo (fun _ => 1.0 * 10 ^ 5) (4.0 * L) (1.0 * L) + Delo q (1.0 * L) (1.0 * L)) W W) : W - W = 0 ∧ Q = 600 := by
  have e := pravokotnik_A p q
  unfold Prvi at h
  exact ⟨sub_self _, by linarith⟩
example := pravokotnik6 7 600 (fun _ => 1) (fun _ => 1) (by have := pravokotnik_A (fun _ => 1) (fun _ => 1); unfold Prvi; linarith)
/-- Bolj natančno: prejeto delo med stanjema (V₁, p₁) in (V₂, p₂) je po poti »najprej izobara« −p₁ΔV, po poti »najprej izohora« −p₂ΔV; to je isto le, če
je p₁ = p₂ ali ΔV = 0.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#delo-odvisno-od-poti
besedilo: »integral $\int\delta A = -\int p\,\mathrm{d}V$ je odvisen od poti v ravnini $(V, p)$« -/
theorem delo_od_poti (p₁ p₂ V₁ V₂ : ℝ) (q : ℝ → ℝ) : Delo (fun _ => p₁) V₁ V₂ + Delo q V₂ V₂ = -(p₁ * (V₂ - V₁)) ∧
    Delo q V₁ V₁ + Delo (fun _ => p₂) V₁ V₂ = -(p₂ * (V₂ - V₁)) ∧
    (Delo (fun _ => p₁) V₁ V₂ + Delo q V₂ V₂ = Delo q V₁ V₁ + Delo (fun _ => p₂) V₁ V₂ ↔ p₁ = p₂ ∨ V₂ = V₁) := by
  rw [delo_enaka, delo_enaka, delo_stalen, delo_stalen, add_zero, zero_add]
  refine ⟨rfl, rfl, ?_⟩
  rw [neg_inj, mul_eq_mul_right_iff, sub_eq_zero]
/-- Bolj natančno: ločitev spremenljivk pri adiabati.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#locitev-spremenljivk
besedilo: »Pri $\delta Q = 0$ je $nC_V\,\mathrm{d}T = -p\,\mathrm{d}V = -\frac{nRT}{V}\mathrm{d}V$. Ločimo spremenljivki: $\frac{C_V}{R}\frac{\mathrm{d}T}{T} = -\frac{\mathrm{d}V}{V}$. Integriramo in upoštevamo $R/C_V = (C_p - C_V)/C_V = \kappa - 1$« -/
theorem locitev_spremenljivk (n cV cp κ : ℝ) (p V T : ℝ → ℝ) (a b : ℝ) (h : Adiabata n cV p V T a b) (hc : cp = cV + R) (hκ : κ = cp / cV) :
    (∀ s ∈ Set.Icc a b, n * cV * deriv T s = -(p s * deriv V s) ∧ -(p s * deriv V s) = -(n * R * T s / V s * deriv V s) ∧
      cV / R * (deriv T s / T s) = -(deriv V s / V s)) ∧ R / cV = (cp - cV) / cV ∧ (cp - cV) / cV = κ - 1 := by
  obtain ⟨e1, e2, e3⟩ := izpeljava_adiabate n cV cp κ p V T a b h hc hκ
  have hR := R_poz
  have hc0 := h.hc
  refine ⟨fun s hs => ⟨(e3 s hs).1, (e3 s hs).2.1, ?_⟩, e1, e2⟩
  rw [(e3 s hs).2.2.1, ← e2, ← e1]; field_simp
example := locitev_spremenljivk 1 R _ _ _ _ _ 0 1 adi_z rfl rfl
example := (locitev_spremenljivk 1 R _ _ _ _ _ 0 1 adi_z rfl rfl).1 1 ⟨zero_le_one, le_rfl⟩
/-- Bolj natančno: ln T + (κ − 1) ln V je stalen, zato tudi TV^(κ−1).
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#logaritmi
besedilo: »$$\ln T + (\kappa - 1)\ln V = \text{konst.} \quad\Rightarrow\quad TV^{\kappa - 1} = \text{konst.}$$« -/
theorem logaritmi (n cV : ℝ) (p V T : ℝ → ℝ) (a b : ℝ) (h : Adiabata n cV p V T a b) : ∀ s ∈ Set.Icc a b,
    Real.log (T s) + (kap cV - 1) * Real.log (V s) = Real.log (T a) + (kap cV - 1) * Real.log (V a) ∧
      T s * V s ^ (kap cV - 1) = T a * V a ^ (kap cV - 1) := fun s hs => ⟨(adi_ln h).2 s hs, adi_T h s hs⟩
example := logaritmi _ _ _ _ _ _ _ adi_z 1 ⟨zero_le_one, le_rfl⟩
/-- Bolj natančno: pV^κ iz T = pV/(nR) in naklona krivulj p(V) skozi točko (V₀, p₀).
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#naklona-krivulj
besedilo: »S $T = pV/(nR)$ dobimo $pV^\kappa = \text{konst.}$ Naklon adiabate je $\frac{\mathrm{d}p}{\mathrm{d}V} = -\kappa\frac{p}{V}$, izoterme pa $-\frac{p}{V}$; adiabata je torej $\kappa$-krat bolj strma.« -/
theorem naklona_krivulj (n cV : ℝ) (p V T : ℝ → ℝ) (a b : ℝ) (h : Adiabata n cV p V T a b) :
    (∀ s ∈ Set.Icc a b, T s = p s * V s / (n * R) ∧ p s * V s ^ kap cV = p a * V a ^ kap cV) ∧
    ∀ V₀ p₀ : ℝ, 0 < V₀ → deriv (fun v => p₀ * V₀ ^ kap cV * v ^ (-kap cV)) V₀ = -(kap cV * (p₀ / V₀)) ∧
      deriv (fun v => p₀ * V₀ / v) V₀ = -(p₀ / V₀) ∧
      deriv (fun v => p₀ * V₀ ^ kap cV * v ^ (-kap cV)) V₀ = kap cV * deriv (fun v => p₀ * V₀ / v) V₀ := by
  refine ⟨fun s hs => ⟨((izpeljava_adiabate n cV _ _ p V T a b h rfl rfl).2.2 s hs).2.2.2.2.1, adi_p h s hs⟩, fun V₀ p₀ hV => ?_⟩
  obtain ⟨x, y⟩ := naklona (kap cV) V₀ p₀ hV
  exact ⟨x.deriv, y.deriv, by rw [x.deriv, y.deriv]; ring⟩
example := (naklona_krivulj _ _ _ _ _ _ _ adi_z).1 1 ⟨zero_le_one, le_rfl⟩
example := (naklona_krivulj _ _ _ _ _ _ _ adi_z).2 1 1 one_pos
/-- Bolj natančno: prosta ekspanzija (Q = 0, A = 0) idealnega plina (n, C_V > 0) ne spremeni temperature.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#prosta-ekspanzija
besedilo: »Pri nenadnem razširjanju v vakuum (prosta ekspanzija) plin ne opravi dela in ne izmenja toplote, zato se idealnemu plinu temperatura ne spremeni« -/
theorem prosta_ekspanzija (cV n T₁ T₂ : ℝ) (hn : 0 < n) (hc : 0 < cV) (h : Prvi 0 0 (Wn cV n T₁) (Wn cV n T₂)) : T₂ = T₁ := by
  unfold Prvi Wn at h
  exact mul_left_cancel₀ (mul_ne_zero hn.ne' hc.ne') (by linarith)
example := prosta_ekspanzija 20 1 300 300 one_pos (by norm_num) (by norm_num [Prvi])

/-! ## Preveri se -/
/-- Vprašanje 1, napačna odgovora: prejeta toplota in delo med istima stanjema nista določena (dve poti iz Naloge 3).
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#kviz1-toplota
besedilo: »Toplota je odvisna od poti: med istima stanjema plin prejme različno toploto, odvisno od tega, po kateri spremembi ga peljemo.« -/
theorem kviz1_toplota : ∃ Qa₁ Aa₁ Qa₂ Aa₂ Qb₁ Ab₁ Qb₂ Ab₂ : ℝ, ∃ cV n Ts Te Ta Tb : ℝ,
    DvePoti cV n Ts Te Ta Tb Qa₁ Aa₁ Qa₂ Aa₂ Qb₁ Ab₁ Qb₂ Ab₂ ∧ Qa₁ + Qa₂ ≠ Qb₁ + Qb₂ :=
  ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, poti_prica, (povzetek_funkcija _ _ _ _ _ _ _ _ _ _ _ _ _ _ poti_prica).2.2.1⟩
/-- Vprašanje 2, napačna pot: vsota 500 + 200 = 700; plin je delo opravil, zato je A = −200 in 700 ni prav.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#kviz2-vsota
besedilo: »Seštel si toploto in delo, kot da bi plin delo prejel. Delo, ki ga plin opravi, mu energijo odvzame.« -/
theorem kviz2_vsota (W₁ W₂ A : ℝ) (hA : -A = 200) (h : Prvi 500 A W₁ W₂) : (500 + 200 : ℝ) = 700 ∧ W₂ - W₁ ≠ 700 ∧ W₂ - W₁ = 500 - 200 := by
  unfold Prvi at h
  refine ⟨by norm_num, fun e => ?_, ?_⟩ <;> linarith
example := kviz2_vsota 0 300 (-200) (by norm_num) (by norm_num [Prvi])
/-- Vprašanje 2, napačna pot −300: energija se poveča, ker je prejeta toplota večja od oddanega dela.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#kviz2-predznak
besedilo: »Predznak je obrnjen: plin je prejel več energije ($500\,\mathrm{J}$), kot je je oddal ($200\,\mathrm{J}$), zato se mu notranja energija poveča.« -/
theorem kviz2_predznak (W₁ W₂ A : ℝ) (hA : -A = 200) (h : Prvi 500 A W₁ W₂) : (200 : ℝ) < 500 ∧ 0 < W₂ - W₁ ∧ W₂ - W₁ ≠ -300 := by
  unfold Prvi at h
  refine ⟨by norm_num, by linarith, fun e => by linarith⟩
example := kviz2_predznak 0 300 (-200) (by norm_num) (by norm_num [Prvi])
/-- Vprašanje 2.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#kviz2-izid
besedilo: »$\Delta W_n = Q + A = 500\,\mathrm{J} + (-200\,\mathrm{J}) = 300\,\mathrm{J}$. Delo, ki ga plin opravi, mu energijo zmanjša.« -/
theorem kviz2_izid (W₁ W₂ A : ℝ) (hA : -A = 200) (h : Prvi 500 A W₁ W₂) : W₂ - W₁ = 500 + -200 ∧ W₂ - W₁ = 300 ∧ W₂ - W₁ < 500 := by
  unfold Prvi at h
  refine ⟨?_, ?_, ?_⟩ <;> linarith
example := kviz2_izid 0 300 (-200) (by norm_num) (by norm_num [Prvi])
/-- Vprašanje 3, napačna pot: energija U idealnega plina je funkcija T, zato se pri stalni T ne spremeni.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#kviz3-energija
besedilo: »Notranja energija idealnega plina je odvisna le od temperature. Ta je stalna, zato je $\Delta W_n = 0$.« -/
theorem kviz3_energija (U : ℝ → ℝ) (n p₁ V₁ p₂ V₂ T₁ T₂ : ℝ) (hn : 0 < n) (a : Plin p₁ V₁ n T₁) (b : Plin p₂ V₂ n T₂) (h : p₁ * V₁ = p₂ * V₂) :
    T₁ = T₂ ∧ U T₂ - U T₁ = 0 := by
  have e : T₁ = T₂ := mul_left_cancel₀ (mul_ne_zero hn.ne' R_poz.ne') (by rw [← a, ← b, h])
  exact ⟨e, by rw [e, sub_self]⟩
example := kviz3_energija (fun T => T ^ 2) 1 R 1 (R / 2) 2 1 1 one_pos (by unfold Plin; ring) (by unfold Plin; ring) (by ring)
/-- Vprašanje 3: pri izotermnem razširjanju (V₁ < V₂, n, T > 0) je prejeta toplota enaka delu plina in pozitivna.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#kviz3-izid
besedilo: »Pri stalni temperaturi je $\Delta W_n = 0$, zato je $Q = -A$: vsa prejeta toplota se pretvori v delo plina.« -/
theorem kviz3_izid (cV n T V₁ V₂ Q A : ℝ) (hn : 0 < n) (hT : 0 < T) (h1 : 0 < V₁) (hV : V₁ < V₂) (h : Izoterma cV n T V₁ V₂ Q A) :
    Wn cV n T - Wn cV n T = 0 ∧ Q = -A ∧ 0 < Q := by
  obtain ⟨a, b⟩ := izoterma_e h1 (h1.trans hV) h
  have hR := R_poz
  have := Real.log_pos ((one_lt_div h1).2 hV)
  exact ⟨sub_self _, b, by rw [b, a, neg_neg]; positivity⟩
example := kviz3_izid 20 1 300 1 2 _ _ one_pos (by norm_num) one_pos (by norm_num) (izoterma_p _ _ _ _ _)
/-- Vprašanje 4: adiabatno stiskanje (V_b < V_a): prejeto delo je pozitivno, energija in temperatura narasteta.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#kviz4-izid
besedilo: »Pri $Q = 0$ je $\Delta W_n = A > 0$, ker plin pri stiskanju prejme delo. Notranja energija in s tem temperatura narasteta.« -/
theorem kviz4_izid (n cV : ℝ) (p V T : ℝ → ℝ) (a b A : ℝ) (h : Adiabata n cV p V T a b) (hA : Prvi 0 A (Wn cV n (T a)) (Wn cV n (T b)))
    (hV : V b < V a) : Wn cV n (T b) - Wn cV n (T a) = A ∧ 0 < A ∧ T a < T b := by
  have e := adiabatna n cV p V T a b A h hA
  have t := e.2.1 hV
  have := mul_pos (mul_pos h.hn h.hc) (sub_pos.2 t)
  refine ⟨e.1, ?_, t⟩
  rw [← e.1]; unfold Wn; linarith
example := kviz4_izid _ _ _ _ _ _ _ _ dizel_prica.adi (show _ = _ from (zero_add _).symm) (by rw [dizel_prica.V₁, dizel_prica.V₂]; norm_num [L])
/-- Vprašanje 5: podatki 2,0·10⁵ Pa in razširitev za 3,0 L (z V₁ na V₁ + 3,0 L).
pomozno -/
theorem k5 (V₁ : ℝ) : -Delo (fun _ => 2.0 * 10 ^ 5) V₁ (V₁ + 3.0 * L) = 600 := by
  rw [delo_stalen, add_sub_cancel_left]; norm_num [L]
/-- Vprašanje 5, napačna pot 6,0·10⁵ J: liter vzet kot kubični meter.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#kviz5-litri
besedilo: »Litrov nisi pretvoril v kubične metre: $1\,\mathrm{L} = 10^{-3}\,\mathrm{m^3}$.« -/
theorem kviz5_litri (V₁ : ℝ) : 1 * L = 1 / 10 ^ 3 ∧ (2.0 * 10 ^ 5 * 3.0 : ℝ) = 6.0 * 10 ^ 5 ∧
    -Delo (fun _ => 2.0 * 10 ^ 5) V₁ (V₁ + 3.0 * L) ≠ 6.0 * 10 ^ 5 := by rw [k5]; norm_num [L]
/-- Vprašanje 5, napačna pot 60 J: 3,0 L vzeto kot 3,0·10⁻⁴ m³, desetkrat premalo.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#kviz5-faktor
besedilo: »Pri pretvorbi si se zmotil za faktor 10: $3{,}0\,\mathrm{L} = 3{,}0 \cdot 10^{-3}\,\mathrm{m^3}$, ne $3{,}0 \cdot 10^{-4}\,\mathrm{m^3}$.« -/
theorem kviz5_faktor (V₁ : ℝ) : 3.0 * L = 3.0 / 10 ^ 3 ∧ 3.0 * L ≠ 3.0 / 10 ^ 4 ∧ (2.0 * 10 ^ 5 * (3.0 / 10 ^ 4) : ℝ) = 60 ∧
    -Delo (fun _ => 2.0 * 10 ^ 5) V₁ (V₁ + 3.0 * L) = 10 * 60 := by rw [k5]; norm_num [L]
/-- Vprašanje 5.
trditev: UNI-ULFKKT-FIZ/prvi-zakon-termodinamike#kviz5-izid
besedilo: »$A' = p\Delta V = 2{,}0 \cdot 10^5\,\mathrm{Pa} \cdot 3{,}0 \cdot 10^{-3}\,\mathrm{m^3} = 600\,\mathrm{J}$. $6{,}0 \cdot 10^5\,\mathrm{J}$ dobiš, če litrov ne pretvoriš v kubične metre.« -/
theorem kviz5_izid (V₁ : ℝ) : -Delo (fun _ => 2.0 * 10 ^ 5) V₁ (V₁ + 3.0 * L) = 2.0 * 10 ^ 5 * (3.0 / 10 ^ 3) ∧
    -Delo (fun _ => 2.0 * 10 ^ 5) V₁ (V₁ + 3.0 * L) = 600 ∧ (2.0 * 10 ^ 5 * 3.0 : ℝ) = 6.0 * 10 ^ 5 := by rw [k5]; norm_num

end Evklid.Lekcije.UNI_ULFKKT_FIZ.PrviZakonTermodinamike
