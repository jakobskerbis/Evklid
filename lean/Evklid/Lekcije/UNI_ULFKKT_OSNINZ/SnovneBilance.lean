/-
vir: content/lessons/UNI-ULFKKT-OSNINZ/snovne-bilance.md
sha256: 910a5baff46dca9f3d9aebcd528a949969469bdf57e4d8584fc500a5a6163899
Model: količine so realna števila; masni tokovi v kg/s ali kg/h, množinski v mol/s ali kmol/h, deleži brez enote, čas v urah, kjer nastopajo ure. Naravna zakona sta predpostavki: ohranitev mase
sestavine v integralni obliki (`Bilanca`: sprememba mase v sistemu je pretečeno in z reakcijami nastalo v istem času) in ohranitev atomov (urejena enačba, `Urejena`; molska masa je vsota
atomskih mas). Naprave so sistemi bilanc za vsako mejo posebej: `Mesanje`, `Recikel`, `Obtok` (Primer 2), `Zanka` (Primer 3), `Kristalizacija` (Naloga 1), `Soba`; lekcijine enačbe in številke so
izpeljane iz njih. Pri destilaciji in v `Kristalizacija` bilanci sestavine in skupne mase veljata za vsako mejo. »≈« je meja pol enote zadnjega zapisanega mesta (račun z nezaokroženimi vmesnimi vrednostmi;
kjer lekcija zapiše račun z zaokroženimi vmesnimi vrednostmi, izrek pove tudi tega, če da isto).
Ni v Leanu: definicije sistema, meje, stacionarnega, kontinuirnega in šaržnega procesa, topnost kot merjen podatek, vzroki izgub pri filtraciji, krčenje zmesi etanola in vode, idealnost plinov, tehnološki
sklepi (velikost naprav, kompresor, ravnotežna pretvorba), potek argona po obhodih v interaktivni skici, analogije, rang atomskih bilanc, usklajevanje podatkov, risbe, besedila nalog, navodila.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

namespace Evklid.Lekcije.UNI_ULFKKT_OSNINZ.SnovneBilance

open Real Set

/-! ## Orodje -/

/-- Funkcija z odvodom 0 je stalna.
pomozno -/
theorem stalna {f : ℝ → ℝ} (h : ∀ t, HasDerivAt f 0 t) (t u : ℝ) : f t = f u :=
  is_const_of_deriv_eq_zero (fun s => (h s).differentiableAt) (fun s => (h s).deriv) t u

/-- Rešitev enačbe y' = a − b y.
pomozno -/
theorem linearna {a b : ℝ} (hb : b ≠ 0) (y : ℝ → ℝ) : (∀ t, HasDerivAt y (a - b * y t) t) ↔ ∀ t, y t = a / b + (y 0 - a / b) * exp (-(b * t)) := by
  constructor
  · intro h t
    have e : ∀ s, HasDerivAt (fun s => exp (b * s)) (exp (b * s) * b) s := fun s => by simpa using ((hasDerivAt_id' s).const_mul b).exp
    have k := stalna (f := fun s => (y s - a / b) * exp (b * s)) (fun s => (((h s).sub_const (a / b)).mul (e s)).congr_deriv (by field_simp; ring)) t 0
    simp only [mul_zero, exp_zero, mul_one] at k
    rw [← k, mul_assoc, ← exp_add, add_neg_cancel, exp_zero]; ring
  · intro h t
    have e : HasDerivAt (fun s => exp (-(b * s))) (exp (-(b * t)) * -b) t := by simpa using ((hasDerivAt_id' t).const_mul b).neg.exp
    have k : y = fun s => a / b + (y 0 - a / b) * exp (-(b * s)) := funext h
    rw [h t]
    refine HasDerivAt.congr_deriv (by rw [k]; simpa using (e.const_mul (y 0 - a / b)).const_add (a / b)) ?_
    field_simp; ring

/-- Snovna bilanca sestavin i v sistemu z vstopnimi tokovi a in izstopnimi tokovi b: v vsakem časovnem intervalu je sprememba mase enaka pretečenemu in nastalemu (ohranitev mase). -/
def Bilanca {ι α β : Type} [Fintype α] [Fintype β] (m : ι → ℝ → ℝ) (vst : α → ι → ℝ → ℝ) (izst : β → ι → ℝ → ℝ) (r : ι → ℝ → ℝ) : Prop :=
  ∀ i s t, m i t - m i s = ∫ u in s..t, (∑ a, vst a i u - ∑ b, izst b i u + r i u)

/-- pomozno -/
theorem bil_odvod {F G : ℝ → ℝ} (hG : Continuous G) : (∀ s t, F t - F s = ∫ u in s..t, G u) ↔ ∀ t, HasDerivAt F (G t) t := by
  constructor
  · intro h t
    have e : F = fun t => F 0 + ∫ u in 0..t, G u := funext fun t => by linarith [h 0 t]
    rw [e]
    exact (intervalIntegral.integral_hasDerivAt_right (hG.intervalIntegrable 0 t) hG.stronglyMeasurable.stronglyMeasurableAtFilter hG.continuousAt).const_add _
  · intro h s t
    exact (intervalIntegral.integral_eq_sub_of_hasDerivAt (fun u _ => h u) (hG.intervalIntegrable s t)).symm

/-- Mešanje dveh tokov (ali raztopin) z deležema w₁ in w₂ v zmes z deležem w: skupna bilanca in bilanca sestavine. -/
structure Mesanje (m₁ w₁ m₂ w₂ m w : ℝ) : Prop where
  skupna : m₁ + m₂ = m
  sestavina : m₁ * w₁ + m₂ * w₂ = m * w

/-- Recikel v stacionarnem stanju: v reaktor vstopa n₁ reaktanta A, iz njega ga izstopi (1 − X)n₁, delež φ tega se vrne v točko mešanja s svežim tokom n₀. -/
def Recikel (n₀ n₁ φ X : ℝ) : Prop := n₁ = n₀ + φ * ((1 - X) * n₁)

/-- pomozno -/
theorem imen {φ X : ℝ} (hX : 0 < X) (hX1 : X ≤ 1) (h1 : φ ≤ 1) : 0 < 1 - φ * (1 - X) := by nlinarith

/-- pomozno -/
theorem recikel_n1 {n₀ n₁ φ X : ℝ} (hX : 0 < X) (hX1 : X ≤ 1) (h1 : φ ≤ 1) : Recikel n₀ n₁ φ X ↔ n₁ = n₀ / (1 - φ * (1 - X)) := by
  rw [eq_div_iff (imen hX hX1 h1).ne', Recikel]; constructor <;> intro h <;> linarith

/-! ### Snovi in reakcije -/

/-- Snovi, ki nastopajo v reakcijah lekcije. -/
inductive Sn | N2 | H2 | NH3 | CO | H2O | CO2 | SO2 | O2 | SO3 | CH4 | glukoza | etanol
  deriving DecidableEq
instance : Fintype Sn := ⟨{.N2, .H2, .NH3, .CO, .H2O, .CO2, .SO2, .O2, .SO3, .CH4, .glukoza, .etanol}, by intro x; cases x <;> decide⟩
/-- Število atomov C, H, O, N, S v molekuli. -/
def atomi : Sn → Fin 5 → ℤ
  | .N2 => ![0, 0, 0, 2, 0] | .H2 => ![0, 2, 0, 0, 0] | .NH3 => ![0, 3, 0, 1, 0] | .CO => ![1, 0, 1, 0, 0] | .H2O => ![0, 2, 1, 0, 0] | .CO2 => ![1, 0, 2, 0, 0]
  | .SO2 => ![0, 0, 2, 0, 1] | .O2 => ![0, 0, 2, 0, 0] | .SO3 => ![0, 0, 3, 0, 1] | .CH4 => ![1, 4, 0, 0, 0] | .glukoza => ![6, 12, 6, 0, 0] | .etanol => ![2, 6, 1, 0, 0]
/-- N₂ + 3 H₂ → 2 NH₃ (reaktanti negativni, produkti pozitivni). -/
def amonijak : Sn → ℤ | .N2 => -1 | .H2 => -3 | .NH3 => 2 | _ => 0
/-- CO + H₂O → CO₂ + H₂. -/
def vodniPlin : Sn → ℤ | .CO => -1 | .H2O => -1 | .CO2 => 1 | .H2 => 1 | _ => 0
/-- 2 SO₂ + O₂ → 2 SO₃. -/
def zveplo : Sn → ℤ | .SO2 => -2 | .O2 => -1 | .SO3 => 2 | _ => 0
/-- C₆H₁₂O₆ → 2 C₂H₅OH + 2 CO₂. -/
def vrenje : Sn → ℤ | .glukoza => -1 | .etanol => 2 | .CO2 => 2 | _ => 0
/-- CH₄ + 2 O₂ → CO₂ + 2 H₂O. -/
def sezig : Sn → ℤ | .CH4 => -1 | .O2 => -2 | .CO2 => 1 | .H2O => 2 | _ => 0
/-- Število atomov vsakega elementa se pri reakciji ne spremeni. -/
def Urejena (ν : Sn → ℤ) : Prop := ∀ e, ∑ s, ν s * atomi s e = 0
instance (ν : Sn → ℤ) : Decidable (Urejena ν) := inferInstanceAs (Decidable (∀ _, _))
/-- Molska masa iz atomskih mas A. -/
def molska (A : Fin 5 → ℝ) (s : Sn) : ℝ := ∑ e, (atomi s e : ℝ) * A e
/-- Izstopni množinski tok sestavine pri dosegu ξ. -/
def izstop {ι : Type} (n : ι → ℝ) (ν : ι → ℤ) (ξ : ℝ) (i : ι) : ℝ := n i + ν i * ξ

/-- pomozno -/
theorem urejene : Urejena amonijak ∧ Urejena vodniPlin ∧ Urejena zveplo ∧ Urejena vrenje ∧ Urejena sezig := by decide +kernel

/-- Urejena enačba ohranja maso pri vseh atomskih masah.
pomozno -/
theorem masa_ohr {ν : Sn → ℤ} (h : Urejena ν) (A : Fin 5 → ℝ) : ∑ s, molska A s * ν s = 0 := by
  simp only [molska, Finset.sum_mul]
  rw [Finset.sum_comm]
  refine Finset.sum_eq_zero fun e _ => ?_
  have k : ∑ s, (ν s : ℝ) * atomi s e = 0 := by exact_mod_cast h e
  calc ∑ s, (atomi s e : ℝ) * A e * ν s = A e * ∑ s, (ν s : ℝ) * atomi s e := by rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun s _ => by ring
    _ = 0 := by rw [k, mul_zero]

/-! ## Razlaga: prekristalizacija in splošna bilanca -/

/-- Možne mase zbranih kristalov K: lužnica ob ravnotežju zadrži 31,6 g soli na 100 g vode, dodatna izguba je nenegativna; največja je 138,1 g. Pri stehtanih 121 g je izguba 104 g, od tega nepojasnjena razlika 17,1 g.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#prekristalizacija
besedilo: »Vsa voda konča v lužnici in s seboj zadrži $275 \cdot 0{,}316 \approx 86{,}9\,\mathrm{g}$ soli. Kristalov je zato lahko največ $225 - 86{,}9 = 138{,}1\,\mathrm{g}$. Od »izgubljenih« $104\,\mathrm{g}$ jih je $86{,}9$ pričakovano v lužnici, pojasniti je treba le še razliko $17{,}1\,\mathrm{g}$« -/
theorem prekristalizacija : |275 * 0.316 - (86.9 : ℝ)| ≤ 0.05 ∧ IsGreatest {K : ℝ | ∃ izguba, 0 ≤ izguba ∧ K + izguba + 275 * (31.6 / 100) = 0.45 * 500} (225 - 275 * 0.316) ∧
    225 - 86.9 = (138.1 : ℝ) ∧ (0.45 * 500 - 121 = (104 : ℝ)) ∧ 104 - 86.9 = (17.1 : ℝ) := by
  refine ⟨by norm_num [abs_le], ⟨⟨0, le_rfl, by norm_num⟩, ?_⟩, by norm_num, by norm_num, by norm_num⟩
  rintro K ⟨z, hz, e⟩
  norm_num at e ⊢; linarith

/-- Tok s tokovi sestavin mᵢ in skupnim (neničelnim) tokom m = Σ mᵢ; enako velja za množinske deleže.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#delezi
besedilo: »**Masni delež** sestavine $i$ v toku je $w_i = \dot m_i/\dot m$, **množinski delež** pa $y_i = \dot n_i/\dot n$. V vsakem toku je vsota vseh deležev enaka $1$.« -/
theorem delezi {ι : Type} [Fintype ι] (m n w y : ι → ℝ) (hm : ∑ i, m i ≠ 0) (hn : ∑ i, n i ≠ 0) (hw : ∀ i, w i = m i / ∑ j, m j) (hy : ∀ i, y i = n i / ∑ j, n j) :
    ∑ i, w i = 1 ∧ ∑ i, y i = 1 := by
  simp only [hw, hy, ← Finset.sum_div]; exact ⟨div_self hm, div_self hn⟩

example := delezi (![275, 225]) (![2, 6]) (![275 / 500, 225 / 500]) (![1 / 4, 3 / 4]) (by norm_num [Fin.sum_univ_succ]) (by norm_num [Fin.sum_univ_succ])
  (by intro i; fin_cases i <;> norm_num [Fin.sum_univ_succ]) (by intro i; fin_cases i <;> norm_num [Fin.sum_univ_succ])

/-- Diferencialna bilanca sledi iz ohranitve mase v vsakem časovnem intervalu (zvezni tokovi).
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#splosna-bilanca
besedilo: »$$\frac{\mathrm{d}m_i}{\mathrm{d}t} = \sum_\mathrm{vst}\dot m_i - \sum_\mathrm{izst}\dot m_i + r_i.$$« -/
theorem splosna_bilanca {ι α β : Type} [Fintype α] [Fintype β] {m : ι → ℝ → ℝ} {vst : α → ι → ℝ → ℝ} {izst : β → ι → ℝ → ℝ} {r : ι → ℝ → ℝ}
    (hv : ∀ a i, Continuous (vst a i)) (hi : ∀ b i, Continuous (izst b i)) (hr : ∀ i, Continuous (r i)) (h : Bilanca m vst izst r) (i : ι) (t : ℝ) :
    HasDerivAt (m i) (∑ a, vst a i t - ∑ b, izst b i t + r i t) t :=
  (bil_odvod (((continuous_finsetSum _ fun a _ => hv a i).sub (continuous_finsetSum _ fun b _ => hi b i)).add (hr i))).1 (h i) t

/-- Zgled: posoda z vtokom 5, iztokom 2 in porabo 1.
pomozno -/
theorem bilanca_zgled : Bilanca (ι := Unit) (α := Unit) (β := Unit) (fun _ t => 7 + 2 * t) (fun _ _ _ => 5) (fun _ _ _ => 2) (fun _ _ => -1) := by
  intro i s t; norm_num; ring

example := splosna_bilanca (fun _ _ => continuous_const) (fun _ _ => continuous_const) (fun _ => continuous_const) bilanca_zgled () 3

/-- Tok a ima skupni masni tok M a in deleže w a i z vsoto 1; reakcije k z dosegi ξ k so urejene (Σ Mᵢ νₖᵢ = 0), zato je vsota členov reakcije 0 in vsota bilanc sestavin je bilanca skupne mase.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#skupna-dokaz
besedilo: »V vsakem toku je $\sum_i \dot m_i = \dot m\sum_i w_i = \dot m$. Reakcije maso samo prerazporejajo med snovmi, zato je $\sum_i r_i = 0$« -/
theorem skupna_dokaz {ι κ : Type} [Fintype ι] [Fintype κ] (M : ℝ) (w : ι → ℝ) (hw : ∑ i, w i = 1) (mol : ι → ℝ) (ν : κ → ι → ℝ) (ξ : κ → ℝ)
    (hν : ∀ k, ∑ i, mol i * ν k i = 0) : ∑ i, M * w i = M * ∑ i, w i ∧ M * ∑ i, w i = M ∧ ∑ i, ∑ k, mol i * ν k i * ξ k = 0 := by
  refine ⟨by rw [Finset.mul_sum], by rw [hw, mul_one], ?_⟩
  rw [Finset.sum_comm]
  exact Finset.sum_eq_zero fun k _ => by rw [← Finset.sum_mul, hν k, zero_mul]

example := skupna_dokaz (κ := Unit) 500 (![0.55, 0.45]) (by norm_num [Fin.sum_univ_succ]) (![3, 6]) (fun _ => ![-2, 1]) (fun _ => 4) (by intro _; norm_num [Fin.sum_univ_succ])

/-- Masa celotnega sistema je vsota mas sestavin; tokovi a in b imajo deleže z vsoto 1, členi reakcije se izničijo.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#skupna-bilanca
besedilo: »$$\frac{\mathrm{d}m}{\mathrm{d}t} = \sum_\mathrm{vst}\dot m - \sum_\mathrm{izst}\dot m,$$« -/
theorem skupna_bilanca {ι α β : Type} [Fintype ι] [Fintype α] [Fintype β] {m : ι → ℝ → ℝ} (V : α → ℝ → ℝ) (I : β → ℝ → ℝ) (wV : α → ι → ℝ → ℝ) (wI : β → ι → ℝ → ℝ) {r : ι → ℝ → ℝ} (t : ℝ)
    (hV : ∀ a, ∑ i, wV a i t = 1) (hI : ∀ b, ∑ i, wI b i t = 1) (hr : ∑ i, r i t = 0)
    (h : ∀ i, HasDerivAt (m i) (∑ a, V a t * wV a i t - ∑ b, I b t * wI b i t + r i t) t) :
    HasDerivAt (fun s => ∑ i, m i s) (∑ a, V a t - ∑ b, I b t) t := by
  refine (HasDerivAt.fun_sum fun i _ => h i).congr_deriv ?_
  rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, hr, add_zero, Finset.sum_comm, Finset.sum_comm (γ := ι) (s := Finset.univ (α := ι)) (t := Finset.univ (α := β))]
  simp only [← Finset.mul_sum, hV, hI, mul_one]

example := skupna_bilanca (ι := Fin 2) (α := Unit) (β := Unit) (m := ![fun t => 2 * t, fun t => 4 * t]) (fun _ _ => 10) (fun _ _ => 4) (fun _ => ![fun _ => 0.4, fun _ => 0.6])
  (fun _ => ![fun _ => 0.5, fun _ => 0.5]) (r := ![fun _ => 0, fun _ => 0]) 1 (by intro _; norm_num [Fin.sum_univ_succ]) (by intro _; norm_num [Fin.sum_univ_succ]) (by norm_num [Fin.sum_univ_succ])
  (by intro i; fin_cases i <;> norm_num <;> simpa using (hasDerivAt_id' (1 : ℝ)).const_mul _)

/-- Stacionarne bilance kot linearne funkcije tokov sestavin x (a, i) (vstop) in x (b, i) (izstop). -/
def vrstica {ι α β : Type} [Fintype α] [Fintype β] (i : ι) : ((α ⊕ β) × ι → ℝ) →ₗ[ℝ] ℝ :=
  ∑ a : α, LinearMap.proj (R := ℝ) (φ := fun _ => ℝ) (Sum.inl a, i) - ∑ b : β, LinearMap.proj (R := ℝ) (φ := fun _ => ℝ) (Sum.inr b, i)
/-- Bilanca skupne mase: vsota vseh tokov sestavin na vstopu minus na izstopu. -/
def skupna {ι α β : Type} [Fintype ι] [Fintype α] [Fintype β] : ((α ⊕ β) × ι → ℝ) →ₗ[ℝ] ℝ :=
  ∑ a : α, ∑ i : ι, LinearMap.proj (R := ℝ) (φ := fun _ => ℝ) (Sum.inl a, i) - ∑ b : β, ∑ i : ι, LinearMap.proj (R := ℝ) (φ := fun _ => ℝ) (Sum.inr b, i)

/-- N + 1 bilanc razpenja prostor razsežnosti največ N; bilanca skupne mase je vsota drugih.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#stevilo-neodvisnih
besedilo: »**Izrek.** V sistemu z $N$ sestavinami je bilanca skupne mase vsota $N$ bilanc sestavin. Od teh $N + 1$ enačb jih je zato neodvisnih največ $N$.« -/
theorem stevilo_neodvisnih (ι α β : Type) [Fintype ι] [Fintype α] [Fintype β] : skupna (ι := ι) (α := α) (β := β) = ∑ i, vrstica i ∧
    Module.finrank ℝ (Submodule.span ℝ (insert (skupna (ι := ι) (α := α) (β := β)) (range (vrstica (ι := ι) (α := α) (β := β))))) ≤ Fintype.card ι := by
  have e : skupna (ι := ι) (α := α) (β := β) = ∑ i, vrstica i := by
    unfold skupna vrstica
    rw [Finset.sum_sub_distrib, Finset.sum_comm, Finset.sum_comm (s := Finset.univ (α := β))]
  refine ⟨e, ?_⟩
  rw [Submodule.span_insert_eq_span (by rw [e]; exact Submodule.sum_mem _ fun i _ => Submodule.subset_span ⟨i, rfl⟩)]
  exact finrank_range_le_card _

/-! ## Razlaga: mešanje in pravilo vzvoda -/

/-- pomozno -/
theorem mes_zgled : Mesanje 1 0.1 3 0.5 4 0.4 := by constructor <;> norm_num

/-- Ob skupni bilanci je bilanca sestavine enakovredna pravilu vzvoda.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#vzvod-izpeljava
besedilo: »Skupna bilanca je $\dot m = \dot m_1 + \dot m_2$, bilanca sestavine pa $\dot m_1w_1 + \dot m_2w_2 = \dot mw$. Vstavimo prvo v drugo in uredimo:« -/
theorem vzvod_izpeljava (m₁ w₁ m₂ w₂ m w : ℝ) (h : m = m₁ + m₂) : m₁ * w₁ + m₂ * w₂ = m * w ↔ m₁ * (w - w₁) = m₂ * (w₂ - w) := by
  rw [h]; constructor <;> intro k <;> linarith

example := vzvod_izpeljava 1 0.1 3 0.5 4 0.4 (by norm_num)

/-- Pravilo vzvoda iz obeh bilanc mešalnika.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#vzvod
besedilo: »$$\dot m_1\,(w - w_1) = \dot m_2\,(w_2 - w).$$« -/
theorem vzvod {m₁ w₁ m₂ w₂ m w : ℝ} (h : Mesanje m₁ w₁ m₂ w₂ m w) : m₁ * (w - w₁) = m₂ * (w₂ - w) :=
  (vzvod_izpeljava m₁ w₁ m₂ w₂ m w h.skupna.symm).1 h.sestavina

example := vzvod mes_zgled

/-- Pozitivna tokova z w₁ < w₂.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#vzvod-posledice
besedilo: »tokova sta v obratnem razmerju z razdaljama njunih deležev do deleža zmesi. Ker sta oba tokova pozitivna, je $w_1 < w < w_2$; z mešanjem dveh raztopin ne dobiš bolj koncentrirane od močnejše« -/
theorem vzvod_posledice {m₁ w₁ m₂ w₂ m w : ℝ} (h : Mesanje m₁ w₁ m₂ w₂ m w) (h1 : 0 < m₁) (h2 : 0 < m₂) (hw : w₁ < w₂) :
    m₁ / m₂ = (w₂ - w) / (w - w₁) ∧ w₁ < w ∧ w < w₂ := by
  have k := vzvod h
  have a : w₁ < w := by by_contra c; nlinarith
  have b : w < w₂ := by by_contra c; nlinarith
  exact ⟨by rw [div_eq_div_iff h2.ne' (sub_pos.2 a).ne', k]; ring, a, b⟩

example := vzvod_posledice mes_zgled (by norm_num) (by norm_num) (by norm_num)

/-! ## Razlaga: doseg in pretvorba -/

/-- Stacionarna bilanca vsake sestavine reaktorja, v katerem ena reakcija poteka z dosegom ξ na časovno enoto (sestavina i nastaja s hitrostjo νᵢξ). Vse spremembe množin opiše isti ξ.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#doseg
besedilo: »$$\dot n_{i,\mathrm{izst}} = \dot n_{i,\mathrm{vst}} + \nu_i\,\dot\xi.$$« -/
theorem doseg {ι : Type} (n : ι → ℝ → ℝ) (vst izst : ι → ℝ) (ν : ι → ℤ) (ξ : ℝ) (h : ∀ i t, HasDerivAt (n i) (vst i - izst i + ν i * ξ) t) (stac : ∀ i t, n i t = n i 0) (i : ι) :
    izst i = vst i + ν i * ξ ∧ (ν i ≠ 0 → (izst i - vst i) / ν i = ξ) := by
  have k := (h i 0).unique (by rw [show n i = fun _ => n i 0 from funext (stac i)]; exact hasDerivAt_const _ _)
  have e : izst i = vst i + ν i * ξ := by linarith
  exact ⟨e, fun h0 => by rw [e, add_sub_cancel_left, mul_div_cancel_left₀ _ (by exact_mod_cast h0)]⟩

example := (doseg (fun _ _ => 5) (![100, 0]) (![60, 80]) (![-1, 2]) 40 (by intro i t; fin_cases i <;> norm_num <;> exact hasDerivAt_const _ _) (fun _ _ => rfl) 1).2 (by norm_num)

/-- Pretvorba reaktanta s koeficientom ν < 0: izstopi delež 1 − X, reagira X nA = −νξ in X je med 0 in 1.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#pretvorba
besedilo: »$$X = \frac{\dot n_{A,\mathrm{vst}} - \dot n_{A,\mathrm{izst}}}{\dot n_{A,\mathrm{vst}}}.$$« -/
theorem pretvorba (nv ni ξ X : ℝ) (ν : ℤ) (h0 : 0 < nv) (hi : 0 ≤ ni) (hν : ν < 0) (hξ : 0 ≤ ξ) (h : ni = nv + ν * ξ) :
    (X = (nv - ni) / nv ↔ X * nv = nv - ni) ∧ (X = (nv - ni) / nv → ni = (1 - X) * nv ∧ X = -ν * ξ / nv ∧ 0 ≤ X ∧ X ≤ 1) := by
  refine ⟨eq_div_iff h0.ne', fun e => ⟨by rw [e]; field_simp; ring, by rw [e, h]; ring_nf, ?_, ?_⟩⟩
  · rw [e, h]; have : (ν : ℝ) < 0 := by exact_mod_cast hν
    exact div_nonneg (by nlinarith) h0.le
  · rw [e, div_le_one h0]; linarith

example := (pretvorba 100 60 40 0.4 (-1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 (by norm_num)

/-! ## Razlaga: recikel in izpust -/

/-- Skupna pretvorba X_sk = X n₁/n₀ (v reaktorju reagira X n₁, svežega je n₀).
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#recikel
besedilo: »$$X_\mathrm{sk} = \frac{X}{1 - \varphi\,(1 - X)}.$$« -/
theorem recikel {n₀ n₁ φ X : ℝ} (h0 : 0 < n₀) (hX : 0 < X) (hX1 : X ≤ 1) (h1 : φ ≤ 1) (h : Recikel n₀ n₁ φ X) : X * n₁ / n₀ = X / (1 - φ * (1 - X)) := by
  have := (imen hX hX1 h1).ne'; have := h0.ne'
  rw [(recikel_n1 hX hX1 h1).1 h]; field_simp

/-- pomozno -/
theorem rec_zgled : Recikel 30 40 (1 / 2) (1 / 2) := by norm_num [Recikel]

example := recikel (by norm_num) (by norm_num) (by norm_num) (by norm_num) rec_zgled

/-- Bilanca A v točki mešanja in njena edina rešitev n₁; pogoji 0 < X ≤ 1 in φ ≤ 1 zagotovijo pozitiven imenovalec.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#recikel-dokaz
besedilo: »Naj v reaktor vstopa $\dot n_1$ reaktanta A. Iz njega ga izstopi $(1 - X)\dot n_1$, vrne se ga $\varphi(1 - X)\dot n_1$. Bilanca A v točki mešanja je $\dot n_1 = \dot n_0 + \varphi(1 - X)\dot n_1$, torej $\dot n_1 = \dot n_0/[1 - \varphi(1 - X)]$. V reaktorju na časovno enoto reagira $X\dot n_1$. To delimo z $\dot n_0$ in dobimo trditev« -/
theorem recikel_dokaz {n₀ n₁ φ X : ℝ} (h0 : 0 < n₀) (hX : 0 < X) (hX1 : X ≤ 1) (h1 : φ ≤ 1) :
    n₁ - X * n₁ = (1 - X) * n₁ ∧ (n₁ = n₀ + φ * (1 - X) * n₁ ↔ n₁ = n₀ / (1 - φ * (1 - X))) ∧ (n₁ = n₀ + φ * (1 - X) * n₁ → X * n₁ / n₀ = X / (1 - φ * (1 - X))) := by
  have e : n₁ = n₀ + φ * (1 - X) * n₁ ↔ Recikel n₀ n₁ φ X := by rw [Recikel, mul_assoc]
  exact ⟨by ring, e.trans (recikel_n1 hX hX1 h1), fun h => recikel h0 hX hX1 h1 (e.1 h)⟩

example := (recikel_dokaz (n₀ := 30) (n₁ := 40) (φ := 1 / 2) (X := 1 / 2) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.2 (by norm_num)

/-- Popoln recikel pri X = 0,05.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#popoln-recikel
besedilo: »Pri $X = 0{,}05$ in popolnem reciklu ($\varphi = 1$, zato $\dot n_1 = \dot n_0/X$) skozi reaktor teče dvajsetkrat toliko reaktanta A, kot ga je v svežem toku.« -/
theorem popoln_recikel {n₀ n₁ : ℝ} : (∀ X, 0 < X → X ≤ 1 → (Recikel n₀ n₁ 1 X ↔ n₁ = n₀ / X)) ∧ (Recikel n₀ n₁ 1 0.05 ↔ n₁ = 20 * n₀) := by
  have k : ∀ X, 0 < X → X ≤ 1 → (Recikel n₀ n₁ 1 X ↔ n₁ = n₀ / X) := fun X h h1 => by
    rw [recikel_n1 h h1 le_rfl]; ring_nf
  refine ⟨k, (k 0.05 (by norm_num) (by norm_num)).trans ?_⟩
  rw [div_eq_mul_inv]; norm_num [mul_comm]

example := (popoln_recikel (n₀ := 10) (n₁ := 40)).1 (1 / 4) (by norm_num) (by norm_num)

/-- Inert vstopa le s svežim tokom in izstopa le z izpustom (ne reagira): njegova množina n v procesu je stalna natanko tedaj, ko se tokova inerta ujemata.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#izpust
besedilo: »$$\dot n_0\,y_0 = \dot n_{\mathrm{izp}}\,y_\mathrm{izp},$$« -/
theorem izpust (n : ℝ → ℝ) (n₀ y₀ nizp yizp : ℝ) (h : ∀ t, HasDerivAt n (n₀ * y₀ - nizp * yizp) t) : (∀ t, n t = n 0) ↔ n₀ * y₀ = nizp * yizp := by
  constructor
  · intro c
    have := (h 0).unique (by rw [show n = fun _ => n 0 from funext c]; exact hasDerivAt_const _ _)
    linarith
  · intro e t; exact stalna (fun s => by have := h s; rwa [e, sub_self] at this) t 0

example := izpust (fun _ => 3) 100 0.01 8 0.125 (fun t => by norm_num; exact hasDerivAt_const _ _)

/-- Priteka 1 kmol/h argona, odteka 4 y: argon v zanki narašča, dokler je delež y pod 1/4, se ne spreminja natanko pri 1/4 in nad njim pada.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#izpust-4
besedilo: »Pri izpustu $4\,\mathrm{kmol/h}$ se delež ustali pri $1/4 = 25\,\%$: šele tedaj z izpustom odteče toliko argona, kot ga priteče.« -/
theorem izpust_4 (n : ℝ → ℝ) (y t : ℝ) (h : HasDerivAt n (100 * 0.01 - 4 * y) t) :
    (deriv n t = 0 ↔ y = 1 / 4) ∧ (deriv n t = 0 ↔ 4 * y = 1) ∧ (0 < deriv n t ↔ y < 1 / 4) ∧ (deriv n t < 0 ↔ 1 / 4 < y) ∧ (1 / 4 : ℝ) = 25 / 100 := by
  rw [h.deriv]
  refine ⟨?_, ?_, ?_, ?_, by norm_num⟩ <;> constructor <;> intro k <;> norm_num at k ⊢ <;> linarith

example := izpust_4 (fun t => 0.5 * t) 0.125 2 (by have := (hasDerivAt_id' (2 : ℝ)).const_mul 0.5; norm_num at this ⊢; exact this)

/-! ## Primer 1 -/

/-- Redčenje s čisto vodo (w₁ = 0): bilanci določita obe masi.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#primer-1-obrazec
besedilo: »$m_1w_1 + m_2w_2 = mw$, $m_1 + m_2 = m$« -/
theorem primer_1_obrazec (m₁ m₂ m w₂ w : ℝ) (h : w₂ ≠ 0) : (m₁ * 0 + m₂ * w₂ = m * w ∧ m₁ + m₂ = m) ↔ m₂ = m * w / w₂ ∧ m₁ = m - m * w / w₂ := by
  rw [eq_div_iff h]
  constructor
  · rintro ⟨a, b⟩
    have : m₂ = m * w / w₂ := by rw [eq_div_iff h]; linarith
    exact ⟨by linarith, by linarith⟩
  · rintro ⟨a, b⟩
    have : m₂ = m * w / w₂ := by rw [eq_div_iff h]; linarith
    exact ⟨by linarith, by linarith⟩

example := primer_1_obrazec 0.669 1.331 2 0.938 0.624 (by norm_num)

/-- pomozno -/
theorem p1 {m₁ m₂ : ℝ} (h : Mesanje m₁ 0 m₂ 0.938 2 0.624) : m₂ = 2 * 0.624 / 0.938 ∧ m₁ = 2 - 2 * 0.624 / 0.938 :=
  (primer_1_obrazec m₁ m₂ 2 0.938 0.624 (by norm_num)).1 ⟨h.sestavina, h.skupna⟩
/-- pomozno -/
theorem p1_zgled : Mesanje (2 - 2 * 0.624 / 0.938) 0 (2 * 0.624 / 0.938) 0.938 2 0.624 := by constructor <;> norm_num

/-- Masa etanola.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#primer-1-etanol
besedilo: »$$m_2 = \frac{2{,}00 \cdot 0{,}624}{0{,}938}\,\mathrm{kg} \approx 1{,}33\,\mathrm{kg}$$« -/
theorem primer_1_etanol {m₁ m₂ : ℝ} (h : Mesanje m₁ 0 m₂ 0.938 2 0.624) : m₂ = 2 * 0.624 / 0.938 ∧ |m₂ - 1.33| < 0.005 := by
  rw [(p1 h).1]; norm_num [abs_lt]

example := primer_1_etanol p1_zgled

/-- Masa vode (tudi z zaokroženo maso etanola).
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#primer-1-voda
besedilo: »Skupna bilanca: $m_1 = 2{,}00\,\mathrm{kg} - 1{,}33\,\mathrm{kg} = 0{,}67\,\mathrm{kg}$.« -/
theorem primer_1_voda {m₁ m₂ : ℝ} (h : Mesanje m₁ 0 m₂ 0.938 2 0.624) : m₁ = 2 - m₂ ∧ (2 - 1.33 = (0.67 : ℝ)) ∧ |m₁ - 0.67| < 0.005 := by
  rw [(p1 h).1, (p1 h).2]; norm_num [abs_lt]

example := primer_1_voda p1_zgled

/-- Kontrola z razdaljama na premici.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#primer-1-kontrola
besedilo: »Kontrola s pravilom vzvoda: $62{,}4/31{,}4 \approx 1{,}99$, kar se ujema z $1{,}33/0{,}67 \approx 1{,}99$.« -/
theorem primer_1_kontrola {m₁ m₂ : ℝ} (h : Mesanje m₁ 0 m₂ 0.938 2 0.624) : m₂ / m₁ = 62.4 / 31.4 ∧ |62.4 / 31.4 - (1.99 : ℝ)| < 0.005 ∧ |1.33 / 0.67 - (1.99 : ℝ)| < 0.005 := by
  rw [(p1 h).1, (p1 h).2]; norm_num [abs_lt]

example := primer_1_kontrola p1_zgled

/-! ## Primer 2: obtok -/

/-- Zgoščevanje z obtokom: surovina F se razdeli na tok v uparjalnik E in obtok O (ista sestava), iz uparjalnika izteka koncentrat K in para V brez suhe snovi, koncentrat in obtok se zmešata v produkt P. -/
structure Obtok (F E O K V P wF wK wP : ℝ) : Prop where
  razdelitev : F = E + O
  uparjalnik : E = K + V
  suha : E * wF = K * wK
  mesanje : Mesanje K wK O wF P wP

/-- pomozno -/
theorem obtok_enacbe {F E O K V P wF wK wP : ℝ} (h : Obtok F E O K V P wF wK wP) (hK : wK ≠ 0) :
    F * wF = P * wP ∧ F = P + V ∧ V = E * (1 - wF / wK) ∧ K = E * wF / wK := by
  have a := h.razdelitev; have b := h.uparjalnik; have c := h.suha; have d := h.mesanje.skupna; have e := h.mesanje.sestavina
  have k : K = E * wF / wK := by rw [eq_div_iff hK, c]
  exact ⟨by rw [a]; linarith, by linarith, by rw [mul_sub, mul_one, ← mul_div_assoc, ← k]; linarith, k⟩

/-- pomozno -/
theorem p2 {E O K V P : ℝ} (h : Obtok 1000 E O K V P 0.12 0.58 0.42) : P = 2000 / 7 ∧ V = 5000 / 7 ∧ E = 145000 / 161 ∧ O = 16000 / 161 ∧ K = 30000 / 161 := by
  obtain ⟨a, b, c, d⟩ := obtok_enacbe h (by norm_num)
  have e := h.razdelitev
  norm_num at a c d
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> linarith
/-- pomozno -/
theorem p2_zgled : Obtok 1000 (145000 / 161) (16000 / 161) (30000 / 161) (5000 / 7) (2000 / 7) 0.12 0.58 0.42 := by
  constructor
  · norm_num
  · norm_num
  · norm_num
  · constructor <;> norm_num

/-- Lekcijine enačbe iz bilanc delitve, uparjalnika in točke mešanja.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#primer-2-obrazec
besedilo: »$\dot m_Fw_F = \dot m_Pw_P$, $\dot m_F = \dot m_P + \dot m_V$, $\dot m_V = \dot m_E\left(1 - \dfrac{w_F}{w_K}\right)$« -/
theorem primer_2_obrazec {F E O K V P wF wK wP : ℝ} (h : Obtok F E O K V P wF wK wP) (hK : wK ≠ 0) : F * wF = P * wP ∧ F = P + V ∧ V = E * (1 - wF / wK) :=
  ⟨(obtok_enacbe h hK).1, (obtok_enacbe h hK).2.1, (obtok_enacbe h hK).2.2.1⟩

example := primer_2_obrazec p2_zgled (by norm_num)

/-- Produkt.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#primer-2-produkt
besedilo: »$$\dot m_P = \frac{1000 \cdot 0{,}12}{0{,}42}\,\mathrm{kg/h} \approx 285{,}7\,\mathrm{kg/h}$$« -/
theorem primer_2_produkt {E O K V P : ℝ} (h : Obtok 1000 E O K V P 0.12 0.58 0.42) : P = 1000 * 0.12 / 0.42 ∧ |P - 285.7| < 0.05 := by
  rw [(p2 h).1]; norm_num [abs_lt]

example := primer_2_produkt p2_zgled

/-- Izparjena voda.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#primer-2-para
besedilo: »Izparjena voda: $\dot m_V = 1000 - 285{,}7 = 714{,}3\,\mathrm{kg/h}$.« -/
theorem primer_2_para {E O K V P : ℝ} (h : Obtok 1000 E O K V P 0.12 0.58 0.42) : V = 1000 - P ∧ (1000 - 285.7 = (714.3 : ℝ)) ∧ |V - 714.3| < 0.05 := by
  rw [(p2 h).1, (p2 h).2.1]; norm_num [abs_lt]

example := primer_2_para p2_zgled

/-- Iz uparjalnika izteče E·w_F/w_K koncentrata, ostalo je para.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#primer-2-uparjalnik-opis
besedilo: »z vstopom $\dot m_E$ iz njega izteče $\dot m_Ew_F/w_K$ koncentrata, razlika je para« -/
theorem primer_2_uparjalnik_opis {F E O K V P wF wK wP : ℝ} (h : Obtok F E O K V P wF wK wP) (hK : wK ≠ 0) : K = E * wF / wK ∧ V = E - E * wF / wK := by
  have k := (obtok_enacbe h hK).2.2.2
  exact ⟨k, by rw [← k]; linarith [h.uparjalnik]⟩

example := primer_2_uparjalnik_opis p2_zgled (by norm_num)

/-- Vstop v uparjalnik (natančno in z zaokroženo paro).
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#primer-2-vstop
besedilo: »$$\dot m_E = \frac{714{,}3}{1 - 0{,}12/0{,}58}\,\mathrm{kg/h} \approx 900{,}6\,\mathrm{kg/h}$$« -/
theorem primer_2_vstop {E O K V P : ℝ} (h : Obtok 1000 E O K V P 0.12 0.58 0.42) : E = V / (1 - 0.12 / 0.58) ∧ |E - 900.6| < 0.05 ∧ |714.3 / (1 - 0.12 / 0.58) - (900.6 : ℝ)| < 0.05 := by
  rw [(p2 h).2.1, (p2 h).2.2.1]; norm_num [abs_lt]

example := primer_2_vstop p2_zgled

/-- Obtok.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#primer-2-obtok
besedilo: »Obtok: $\dot m_O = 1000 - 900{,}6 = 99{,}4\,\mathrm{kg/h}$.« -/
theorem primer_2_obtok {E O K V P : ℝ} (h : Obtok 1000 E O K V P 0.12 0.58 0.42) : O = 1000 - E ∧ (1000 - 900.6 = (99.4 : ℝ)) ∧ |O - 99.4| < 0.05 := by
  rw [(p2 h).2.2.1, (p2 h).2.2.2.1]; norm_num [abs_lt]

example := primer_2_obtok p2_zgled

/-- Kontrola v točki mešanja.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#primer-2-kontrola
besedilo: »Kontrola v točki mešanja: koncentrata je $900{,}6 \cdot 0{,}12/0{,}58 \approx 186{,}3\,\mathrm{kg/h}$, skupaj z obtokom $186{,}3 + 99{,}4 = 285{,}7\,\mathrm{kg/h}$.« -/
theorem primer_2_kontrola {E O K V P : ℝ} (h : Obtok 1000 E O K V P 0.12 0.58 0.42) :
    K = E * 0.12 / 0.58 ∧ |K - 186.3| < 0.05 ∧ |900.6 * 0.12 / 0.58 - (186.3 : ℝ)| < 0.05 ∧ (186.3 + 99.4 = (285.7 : ℝ)) ∧ K + O = P ∧ |P - 285.7| < 0.05 := by
  refine ⟨(obtok_enacbe h (by norm_num)).2.2.2, ?_, by norm_num [abs_lt], by norm_num, h.mesanje.skupna, (primer_2_produkt h).2⟩
  rw [(p2 h).2.2.2.2]; norm_num [abs_lt]

example := primer_2_kontrola p2_zgled

/-- Količino izparjene vode določata le deleža surovine in produkta: V = F(1 − w_F/w_P) za vsak obtok in vsak delež za uparjalnikom.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#primer-2-odgovor
besedilo: »izpariti je treba približno $714\,\mathrm{kg/h}$ vode, mimo uparjalnika teče približno $99\,\mathrm{kg/h}$ soka. Pri danem dotoku soka določata količino izparjene vode začetni in končni delež suhe snovi, obtok nanjo ne vpliva.« -/
theorem primer_2_odgovor : (∀ F E O K V P wF wK wP : ℝ, Obtok F E O K V P wF wK wP → wK ≠ 0 → wP ≠ 0 → V = F * (1 - wF / wP)) ∧
    ∀ E O K V P : ℝ, Obtok 1000 E O K V P 0.12 0.58 0.42 → |V - 714| < 0.5 ∧ |O - 99| < 0.5 := by
  refine ⟨fun F E O K V P wF wK wP h hK hP => ?_, fun E O K V P h => ?_⟩
  · obtain ⟨a, b, -, -⟩ := obtok_enacbe h hK
    have : P = F * wF / wP := by rw [eq_div_iff hP, a]
    rw [mul_sub, mul_one, ← mul_div_assoc, ← this]; linarith
  · rw [(p2 h).2.1, (p2 h).2.2.2.1]; norm_num [abs_lt]

example := And.intro (primer_2_odgovor.1 _ _ _ _ _ _ _ _ _ p2_zgled (by norm_num) (by norm_num)) (primer_2_odgovor.2 _ _ _ _ _ p2_zgled)

/-! ## Primer 3: zanka za amonijak -/

/-- Zanka za N₂ + 3 H₂ → 2 NH₃ v stacionarnem stanju. Svež tok sN, sH, sA (dušik, vodik, argon), vstop v reaktor nN, nH, nA, doseg ξ; amonijak se v celoti izloči. Preostali plin (nN − ξ, nH − 3ξ, nA) se
razdeli brez spremembe sestave: delež β odide kot izpust, delež 1 − β se vrne v točko mešanja. X je pretvorba dušika v reaktorju, y delež argona v izpustu. -/
structure Zanka (sN sH sA X y nN nH nA ξ β : ℝ) : Prop where
  delez : 0 < β
  delez1 : β ≤ 1
  dusik : nN = sN + (1 - β) * (nN + (amonijak .N2 : ℝ) * ξ)
  vodik : nH = sH + (1 - β) * (nH + (amonijak .H2 : ℝ) * ξ)
  argon : nA = sA + (1 - β) * nA
  reaktor : ξ = X * nN
  sestava : β * nA = y * (β * (nN + (amonijak .N2 : ℝ) * ξ) + β * (nH + (amonijak .H2 : ℝ) * ξ) + β * nA)

/-- Skupni izpust. -/
noncomputable def izp (nN nH nA ξ β : ℝ) : ℝ := β * (nN - ξ) + β * (nH - 3 * ξ) + β * nA
/-- Skupni recikel. -/
noncomputable def rec (nN nH nA ξ β : ℝ) : ℝ := (1 - β) * (nN - ξ) + (1 - β) * (nH - 3 * ξ) + (1 - β) * nA

/-- pomozno -/
theorem zanka_enacbe {sN sH sA X y nN nH nA ξ β : ℝ} (h : Zanka sN sH sA X y nN nH nA ξ β) :
    β * (nN - ξ) = sN - ξ ∧ β * (nH - 3 * ξ) = sH - 3 * ξ ∧ β * nA = sA ∧ sA = y * izp nN nH nA ξ β := by
  have a := h.dusik; have b := h.vodik; have c := h.argon; have d := h.sestava
  simp only [amonijak] at a b d; push_cast at a b d
  have e : β * nA = sA := by linarith
  exact ⟨by linarith, by linarith, e, by rw [izp, ← e]; linarith⟩

/-- pomozno -/
theorem p3 {nN nH nA ξ β : ℝ} (h : Zanka 24.75 74.25 1 0.25 0.125 nN nH nA ξ β) :
    izp nN nH nA ξ β = 8 ∧ ξ = 23 ∧ nN = 92 ∧ nH = 276 ∧ β = 7 / 276 ∧ nA = 276 / 7 := by
  obtain ⟨a, b, c, d⟩ := zanka_enacbe h
  have e := h.reaktor
  have i : izp nN nH nA ξ β = 8 := by norm_num at d; linarith
  have x : ξ = 23 := by have := i; rw [izp, a, b, c] at this; norm_num at this; linarith
  have n : nN = 92 := by norm_num at e; linarith
  have bb : β = 7 / 276 := by rw [n, x] at a; norm_num at a; linarith
  exact ⟨i, x, n, by rw [bb, x] at b; norm_num at b; linarith, bb, by rw [bb] at c; norm_num at c; linarith⟩
/-- pomozno -/
theorem p3_zgled : Zanka 24.75 74.25 1 0.25 0.125 92 276 (276 / 7) 23 (7 / 276) := by constructor <;> norm_num [amonijak]

/-- Bilanca argona, izstop iz reaktorja in pretvorba dušika v zanki.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#primer-3-obrazec
besedilo: »$\dot n_0y_0 = \dot n_{\mathrm{izp}}y_\mathrm{izp}$, $\dot n_{i,\mathrm{izst}} = \dot n_{i,\mathrm{vst}} + \nu_i\dot\xi$, $X = \dfrac{\dot\xi}{\dot n_1(\mathrm{N_2})}$« -/
theorem primer_3_obrazec {n₀ y₀ sN sH X y nN nH nA ξ β : ℝ} (h : Zanka sN sH (n₀ * y₀) X y nN nH nA ξ β) (hN : nN ≠ 0) (nv ni : Sn → ℝ)
    (n : Sn → ℝ → ℝ) (hr : ∀ i t, HasDerivAt (n i) (nv i - ni i + amonijak i * ξ) t) (stac : ∀ i t, n i t = n i 0) :
    n₀ * y₀ = izp nN nH nA ξ β * y ∧ (∀ i, ni i = nv i + amonijak i * ξ) ∧ X = ξ / nN :=
  ⟨by rw [(zanka_enacbe h).2.2.2]; ring, fun i => (doseg n nv ni amonijak ξ hr stac i).1, by rw [h.reaktor, mul_div_cancel_right₀ _ hN]⟩

example := primer_3_obrazec (n₀ := 100) (y₀ := 0.01) (by have := p3_zgled; norm_num at this ⊢; exact this) (by norm_num) (fun s => match s with | .N2 => 92 | .H2 => 276 | _ => 0)
  (fun s => match s with | .N2 => 69 | .H2 => 207 | .NH3 => 46 | _ => 0) (fun _ _ => 5) (by intro i t; cases i <;> norm_num [amonijak] <;> exact hasDerivAt_const _ _) (fun _ _ => rfl)

/-- Izpust.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#primer-3-izpust
besedilo: »$$\dot n_{\mathrm{izp}} = \frac{100 \cdot 0{,}0100}{0{,}125}\,\mathrm{kmol/h} = 8{,}00\,\mathrm{kmol/h}$$« -/
theorem primer_3_izpust {nN nH nA ξ β : ℝ} (h : Zanka 24.75 74.25 1 0.25 0.125 nN nH nA ξ β) : izp nN nH nA ξ β = 100 * 0.01 / 0.125 ∧ (100 * 0.01 / 0.125 = (8 : ℝ)) := by
  rw [(p3 h).1]; norm_num

example := primer_3_izpust p3_zgled

/-- Razmerje 1 : 3 pred reaktorjem, za njim, v izpustu in v reciklu (za vsak svež tok z razmerjem 1 : 3) ter sestava izpusta.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#primer-3-razmerje
besedilo: »Sveža $\mathrm{N_2}$ in $\mathrm{H_2}$ sta v razmerju $1 : 3$, v istem razmerju reagirata, zato je razmerje $1 : 3$ tudi povsod v zanki. V izpustu je $8{,}00 - 1{,}00 = 7{,}00\,\mathrm{kmol/h}$ reaktantov, od tega četrtina dušika: $7{,}00/4 = 1{,}75\,\mathrm{kmol/h}$.« -/
theorem primer_3_razmerje : (∀ sN sA X y nN nH nA ξ β : ℝ, Zanka sN (3 * sN) sA X y nN nH nA ξ β → nH = 3 * nN ∧ nH - 3 * ξ = 3 * (nN - ξ) ∧ β * (nH - 3 * ξ) = 3 * (β * (nN - ξ)) ∧
      (1 - β) * (nH - 3 * ξ) = 3 * ((1 - β) * (nN - ξ))) ∧
    (74.25 = 3 * (24.75 : ℝ)) ∧ ∀ nN nH nA ξ β : ℝ, Zanka 24.75 74.25 1 0.25 0.125 nN nH nA ξ β →
      izp nN nH nA ξ β - β * nA = 8 - 1 ∧ (8 - 1 = (7 : ℝ)) ∧ β * (nN - ξ) = (izp nN nH nA ξ β - β * nA) / 4 ∧ β * (nN - ξ) = 7 / 4 ∧ (7 / 4 = (1.75 : ℝ)) := by
  refine ⟨fun sN sA X y nN nH nA ξ β h => ?_, by norm_num, fun nN nH nA ξ β h => ?_⟩
  · obtain ⟨a, b, -, -⟩ := zanka_enacbe h
    have k : nH - 3 * ξ = 3 * (nN - ξ) := mul_left_cancel₀ h.delez.ne' (by linarith)
    exact ⟨by linarith, k, by rw [k]; ring, by rw [k]; ring⟩
  · obtain ⟨a, b, c, d, e, f⟩ := p3 h
    rw [a, b, c, e, f]; norm_num

example := And.intro (primer_3_razmerje.1 24.75 1 0.25 0.125 92 276 (276 / 7) 23 (7 / 276) (by have := p3_zgled; norm_num at this ⊢; exact this)) (primer_3_razmerje.2.2 _ _ _ _ _ p3_zgled)

/-- Doseg za celoten proces (sveži minus izpuščeni dušik) in amonijak 2ξ.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#primer-3-doseg
besedilo: »Dušik, ki reagira v celotnem procesu: $\dot\xi = 24{,}75 - 1{,}75 = 23{,}00\,\mathrm{kmol/h}$. Amonijaka nastane $2 \cdot 23{,}00 = 46{,}0\,\mathrm{kmol/h}$.« -/
theorem primer_3_doseg {nN nH nA ξ β : ℝ} (h : Zanka 24.75 74.25 1 0.25 0.125 nN nH nA ξ β) :
    ξ = 24.75 - β * (nN - ξ) ∧ (24.75 - 1.75 = (23 : ℝ)) ∧ ξ = 23 ∧ (amonijak .NH3 : ℝ) * ξ = 2 * 23 ∧ (2 * 23 = (46 : ℝ)) := by
  refine ⟨by linarith [(zanka_enacbe h).1], by norm_num, (p3 h).2.1, by rw [(p3 h).2.1]; norm_num [amonijak], by norm_num⟩

example := primer_3_doseg p3_zgled

/-- Skupna pretvorba dušika.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#primer-3-skupna
besedilo: »Skupna pretvorba: $X_\mathrm{sk} = 23{,}00/24{,}75 \approx 0{,}929$.« -/
theorem primer_3_skupna {nN nH nA ξ β : ℝ} (h : Zanka 24.75 74.25 1 0.25 0.125 nN nH nA ξ β) : ξ / 24.75 = 23 / 24.75 ∧ |ξ / 24.75 - 0.929| < 0.0005 := by
  rw [(p3 h).2.1]; norm_num [abs_lt]

example := primer_3_skupna p3_zgled

/-- Vstop dušika v reaktor.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#primer-3-vstop
besedilo: »V reaktor mora vstopati toliko dušika, da ga četrtina znaša $23{,}00\,\mathrm{kmol/h}$: $\dot n_1(\mathrm{N_2}) = 23{,}00/0{,}25 = 92{,}0\,\mathrm{kmol/h}$.« -/
theorem primer_3_vstop {nN nH nA ξ β : ℝ} (h : Zanka 24.75 74.25 1 0.25 0.125 nN nH nA ξ β) : nN / 4 = 23 ∧ nN = 23 / 0.25 ∧ (23 / 0.25 = (92 : ℝ)) := by
  rw [(p3 h).2.2.1]; norm_num

example := primer_3_vstop p3_zgled

/-- Dušik za reaktorjem in vrnjeni dušik.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#primer-3-vrnjeni
besedilo: »Iz reaktorja izstopi $92{,}0 - 23{,}0 = 69{,}0\,\mathrm{kmol/h}$ dušika. Po odcepu izpusta se ga vrne $69{,}0 - 1{,}75 = 67{,}25\,\mathrm{kmol/h}$.« -/
theorem primer_3_vrnjeni {nN nH nA ξ β : ℝ} (h : Zanka 24.75 74.25 1 0.25 0.125 nN nH nA ξ β) :
    nN - ξ = 69 ∧ (92 - 23 = (69 : ℝ)) ∧ (1 - β) * (nN - ξ) = (nN - ξ) - β * (nN - ξ) ∧ (1 - β) * (nN - ξ) = 67.25 ∧ (69 - 1.75 = (67.25 : ℝ)) := by
  refine ⟨?_, by norm_num, by ring, ?_, by norm_num⟩
  · rw [(p3 h).2.1, (p3 h).2.2.1]; norm_num
  · rw [(p3 h).2.1, (p3 h).2.2.1, (p3 h).2.2.2.2.1]; norm_num

example := primer_3_vrnjeni p3_zgled

/-- Delež dušika v reciklu in izpustu.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#primer-3-delez
besedilo: »Delež dušika v reciklu je enak kot v izpustu, $0{,}875/4 = 0{,}21875$« -/
theorem primer_3_delez {nN nH nA ξ β : ℝ} (h : Zanka 24.75 74.25 1 0.25 0.125 nN nH nA ξ β) :
    (1 - β) * (nN - ξ) / rec nN nH nA ξ β = β * (nN - ξ) / izp nN nH nA ξ β ∧ (1 - β) * (nN - ξ) / rec nN nH nA ξ β = 0.875 / 4 ∧ (0.875 / 4 = (0.21875 : ℝ)) := by
  rw [rec, izp, (p3 h).2.1, (p3 h).2.2.1, (p3 h).2.2.2.1, (p3 h).2.2.2.2.1, (p3 h).2.2.2.2.2]; norm_num

example := primer_3_delez p3_zgled

/-- Tok recikla.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#primer-3-recikel
besedilo: »$$\dot n_R = \frac{67{,}25}{0{,}21875}\,\mathrm{kmol/h} \approx 307\,\mathrm{kmol/h}$$« -/
theorem primer_3_recikel {nN nH nA ξ β : ℝ} (h : Zanka 24.75 74.25 1 0.25 0.125 nN nH nA ξ β) : rec nN nH nA ξ β = 67.25 / 0.21875 ∧ |rec nN nH nA ξ β - 307| < 0.5 := by
  rw [rec, (p3 h).2.1, (p3 h).2.2.1, (p3 h).2.2.2.1, (p3 h).2.2.2.2.1, (p3 h).2.2.2.2.2]; norm_num [abs_lt]

example := primer_3_recikel p3_zgled

/-- Vrnjeni delež nezreagiranega dušika; zanka izpolnjuje predpostavke izreka o reciklu.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#primer-3-fi
besedilo: »vrne se delež $\varphi = 67{,}25/69{,}0 \approx 0{,}9746$ nezreagiranega dušika« -/
theorem primer_3_fi {nN nH nA ξ β : ℝ} (h : Zanka 24.75 74.25 1 0.25 0.125 nN nH nA ξ β) :
    (1 - β) * (nN - ξ) / (nN - ξ) = 67.25 / 69 ∧ |67.25 / 69 - (0.9746 : ℝ)| < 0.00005 ∧ Recikel 24.75 nN (67.25 / 69) 0.25 := by
  rw [Recikel, (p3 h).2.1, (p3 h).2.2.1, (p3 h).2.2.2.2.1]; norm_num [abs_lt]

example := primer_3_fi p3_zgled

/-- Izrek o reciklu da isto skupno pretvorbo kot bilanca celotnega procesa (natančno in z zaokroženim φ).
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#primer-3-kontrola
besedilo: »$$X_\mathrm{sk} = \frac{0{,}25}{1 - 0{,}9746 \cdot 0{,}75} \approx 0{,}929$$« -/
theorem primer_3_kontrola {nN nH nA ξ β : ℝ} (h : Zanka 24.75 74.25 1 0.25 0.125 nN nH nA ξ β) :
    ξ / 24.75 = 0.25 / (1 - 67.25 / 69 * (1 - 0.25)) ∧ |0.25 / (1 - 0.9746 * 0.75) - (0.929 : ℝ)| < 0.0005 := by
  refine ⟨?_, by norm_num [abs_lt]⟩
  rw [← recikel (by norm_num) (by norm_num) (by norm_num) (by norm_num) (primer_3_fi h).2.2, h.reaktor]

example := primer_3_kontrola p3_zgled

/-- Proizvodnja amonijaka z M = 17,03 g/mol ter velikost recikla glede na svež tok.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#primer-3-odgovor
besedilo: »izpust je $8{,}00\,\mathrm{kmol/h}$, amonijaka nastane $46{,}0\,\mathrm{kmol/h}$ (približno $783\,\mathrm{kg/h}$), skupna pretvorba dušika je $92{,}9\,\%$ pri samo $25\,\%$ v enem prehodu, recikel pa je približno trikrat večji od svežega toka.« -/
theorem primer_3_odgovor {nN nH nA ξ β : ℝ} (h : Zanka 24.75 74.25 1 0.25 0.125 nN nH nA ξ β) :
    izp nN nH nA ξ β = 8 ∧ 2 * ξ = 46 ∧ |2 * ξ * 17.03 - 783| < 0.5 ∧ |ξ / 24.75 - 92.9 / 100| < 0.0005 ∧ ξ / nN = 25 / 100 ∧ |rec nN nH nA ξ β / 100 - 3| < 0.1 := by
  have r := (primer_3_recikel h).1
  rw [r, (p3 h).1, (p3 h).2.1, (p3 h).2.2.1]; norm_num [abs_lt]

example := primer_3_odgovor p3_zgled

/-- Pri dovoljenih 25 % argona (X in svež tok ostaneta enaka).
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#primer-3-premislek
besedilo: »Če bi v zanki dovolili $25\,\%$ argona, bi bil izpust pol manjši in skupna pretvorba približno $97\,\%$« -/
theorem primer_3_premislek {nN nH nA ξ β : ℝ} (h : Zanka 24.75 74.25 1 0.25 0.25 nN nH nA ξ β) : izp nN nH nA ξ β = 8 / 2 ∧ |ξ / 24.75 - 97 / 100| < 0.005 := by
  obtain ⟨a, b, c, d⟩ := zanka_enacbe h
  have i : izp nN nH nA ξ β = 4 := by norm_num at d; linarith
  have x : ξ = 24 := by have := i; rw [izp, a, b, c] at this; norm_num at this; linarith
  rw [i, x]; norm_num [abs_lt]

example := primer_3_premislek (nN := 96) (nH := 288) (nA := 96) (ξ := 24) (β := 1 / 96) (by constructor <;> norm_num [amonijak])

/-! ## Primer 4: fermentor -/

/-- Fermentor: surovina F z deležem glukoze w, pretvorba X, molski masi glukoze in produktov; glukoza G, etanol e, ogljikov dioksid c na izstopu, tekočina L je vse, kar ni plin (voda, preostala glukoza, etanol). -/
structure Fermentor (F w X Mg Me Mc ξ G e c L : ℝ) : Prop where
  doseg : Mg * ξ = X * (F * w)
  glukoza : G = F * w + Mg * ((vrenje .glukoza : ℝ) * ξ)
  etanol : e = Me * ((vrenje .etanol : ℝ) * ξ)
  plin : c = Mc * ((vrenje .CO2 : ℝ) * ξ)
  tekocina : L = (F - F * w) + G + e

/-- pomozno -/
theorem p4 {ξ G e c L : ℝ} (h : Fermentor 1000 0.15 0.9 180.16 46.07 44.01 ξ G e c L) :
    ξ = 135 / 180.16 ∧ e = 2 * (135 / 180.16) * 46.07 ∧ c = 2 * (135 / 180.16) * 44.01 ∧ L = 1000 - 2 * (135 / 180.16) * 44.01 := by
  have a := h.doseg; have b := h.glukoza; have g := h.etanol; have d := h.plin; have t := h.tekocina
  have x : ξ = 135 / 180.16 := by norm_num at a ⊢; linarith
  rw [x] at b g d
  simp only [vrenje] at b g d; norm_num at b g d t ⊢
  exact ⟨by linarith, by linarith, by linarith, by linarith⟩
/-- pomozno -/
theorem p4_zgled : Fermentor 1000 0.15 0.9 180.16 46.07 44.01 (135 / 180.16) 15 (2 * (135 / 180.16) * 46.07) (2 * (135 / 180.16) * 44.01) (1000 - 2 * (135 / 180.16) * 44.01) := by
  constructor <;> norm_num [vrenje]

/-- Doseg iz pretvorbe in delež etanola v tekočini; da je tekočine F − c, sledi iz ohranitve mase pri reakciji (Mg = 2Me + 2Mc).
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#primer-4-obrazec
besedilo: »$\dot\xi = \dfrac{X\,\dot m_Fw_F}{M(\text{glukoza})}$, $w_e = \dfrac{\dot m_e}{\dot m_F - \dot m(\mathrm{CO_2})}$« -/
theorem primer_4_obrazec {F w X Mg Me Mc ξ G e c L : ℝ} (h : Fermentor F w X Mg Me Mc ξ G e c L) (hM : Mg ≠ 0) (ohr : Mg = 2 * Me + 2 * Mc) :
    ξ = X * F * w / Mg ∧ L = F - c ∧ e / L = e / (F - c) := by
  have b := h.glukoza; have g := h.etanol; have d := h.plin; have t := h.tekocina
  simp only [vrenje] at b g d; push_cast at b g d
  have l : L = F - c := by rw [t, b, g, d, ohr]; ring
  exact ⟨by rw [eq_div_iff hM]; linarith [h.doseg], l, by rw [l]⟩

example := primer_4_obrazec p4_zgled (by norm_num) (by norm_num)

/-- Reagirana glukoza.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#primer-4-glukoza
besedilo: »Reagira $0{,}90 \cdot 150 = 135\,\mathrm{kg/h}$ glukoze.« -/
theorem primer_4_glukoza {ξ G e c L : ℝ} (h : Fermentor 1000 0.15 0.9 180.16 46.07 44.01 ξ G e c L) : 180.16 * ξ = 0.9 * 150 ∧ (0.9 * 150 = (135 : ℝ)) ∧ G = 150 - 135 := by
  have b := h.glukoza
  rw [(p4 h).1] at b ⊢; simp only [vrenje] at b; norm_num at b ⊢; exact b

example := primer_4_glukoza p4_zgled

/-- Doseg reakcije.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#primer-4-doseg
besedilo: »Doseg reakcije: $\dot\xi = 135/180{,}16\,\mathrm{kmol/h} \approx 0{,}7493\,\mathrm{kmol/h}$.« -/
theorem primer_4_doseg {ξ G e c L : ℝ} (h : Fermentor 1000 0.15 0.9 180.16 46.07 44.01 ξ G e c L) : ξ = 135 / 180.16 ∧ |ξ - 0.7493| < 0.00005 := by
  rw [(p4 h).1]; norm_num [abs_lt]

example := primer_4_doseg p4_zgled

/-- Etanol (natančno in z zaokroženim dosegom).
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#primer-4-etanol
besedilo: »Etanola nastane $2 \cdot 0{,}7493 \cdot 46{,}07 \approx 69{,}0\,\mathrm{kg/h}$.« -/
theorem primer_4_etanol {ξ G e c L : ℝ} (h : Fermentor 1000 0.15 0.9 180.16 46.07 44.01 ξ G e c L) : e = 2 * ξ * 46.07 ∧ |e - 69| < 0.05 ∧ |2 * 0.7493 * 46.07 - (69 : ℝ)| < 0.05 := by
  rw [(p4 h).1, (p4 h).2.1]; norm_num [abs_lt]

example := primer_4_etanol p4_zgled

/-- Plin, tekočina in delež etanola; delitev s 1000 da drugo število. Vrednosti 66,0, 934,0 in 0,0739 so zaokrožene.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#primer-4-delez
besedilo: »$\mathrm{CO_2}$: $2 \cdot 0{,}7493 \cdot 44{,}01 \approx 66{,}0\,\mathrm{kg/h}$. Tekočine odteka $1000 - 66{,}0 = 934{,}0\,\mathrm{kg/h}$, zato je $w_e = 69{,}0/934{,}0 \approx 0{,}0739 = 7{,}4\,\%$. Skupna masa se ohranja, a del mase odide kot plin; tekočine je manj, kot je priteče.« -/
theorem primer_4_delez {ξ G e c L : ℝ} (h : Fermentor 1000 0.15 0.9 180.16 46.07 44.01 ξ G e c L) :
    (c = 2 * ξ * 44.01 ∧ |c - 66| < 0.05 ∧ |2 * 0.7493 * 44.01 - (66 : ℝ)| < 0.05) ∧ (L = 1000 - c ∧ |L - 934| < 0.05 ∧ L < 1000) ∧
      (|e / L - 0.0739| < 0.00005 ∧ |69 / 934 - (0.0739 : ℝ)| < 0.00005 ∧ |e / L - 7.4 / 100| < 0.0005) ∧ e / 1000 ≠ e / L := by
  rw [(p4 h).1, (p4 h).2.1, (p4 h).2.2.1, (p4 h).2.2.2]; norm_num [abs_lt]

example := primer_4_delez p4_zgled

/-! ## Pogoste napake in povzetek -/

/-- Delež zmesi 1 kg z 10 % in 3 kg s 50 %; navadno povprečje velja pri različnih deležih natanko tedaj, ko sta masi enaki.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#povprecenje
besedilo: »Zmes $1\,\mathrm{kg}$ z deležem $10\,\%$ in $3\,\mathrm{kg}$ z deležem $50\,\%$ nima deleža $30\,\%$, temveč $(0{,}1 + 1{,}5)/4 = 40\,\%$. Navadno povprečje velja le pri enakih masah; sešteješ mase sestavine« -/
theorem povprecenje : (∀ w : ℝ, Mesanje 1 0.1 3 0.5 4 w ↔ w = (0.1 + 1.5) / 4) ∧ ((0.1 + 1.5) / 4 = (40 / 100 : ℝ)) ∧ ((0.1 + 0.5) / 2 = (30 / 100 : ℝ)) ∧
    ∀ m₁ w₁ m₂ w₂ m w : ℝ, 0 < m₁ → 0 < m₂ → w₁ ≠ w₂ → Mesanje m₁ w₁ m₂ w₂ m w → (w = (w₁ + w₂) / 2 ↔ m₁ = m₂) := by
  refine ⟨fun w => ⟨fun h => by have := h.sestavina; norm_num at this ⊢; linarith, fun h => by rw [h]; constructor <;> norm_num⟩, by norm_num, by norm_num, ?_⟩
  intro m₁ w₁ m₂ w₂ m w h1 h2 hw h
  have k := vzvod h
  constructor
  · rintro rfl
    exact mul_right_cancel₀ (sub_ne_zero.2 hw.symm) (by linarith)
  · rintro rfl
    have := mul_left_cancel₀ h1.ne' k; linarith

example := povprecenje.2.2.2 2 0.1 2 0.5 4 0.3 (by norm_num) (by norm_num) (by norm_num) (by constructor <;> norm_num)

/-- Tri bilance zmesi dveh sestavin (deleža w in 1 − w) s tremi neznankami m₁, m₂, m: tretja je vsota prvih dveh; z vsako rešitvijo je rešitev tudi vsak njen večkratnik; šele dan m da pri w₁ ≠ w₂ eno rešitev.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#tri-bilance
besedilo: »Kdor za dve sestavini zapiše tri bilance in računa s tremi neznankami, dobi $0 = 0$. Tretja je vsota prvih dveh; tretjo neznanko določi šele dodaten podatek.« -/
theorem tri_bilance (w₁ w₂ w : ℝ) (hw : w₁ ≠ w₂) :
    (∀ m₁ m₂ m : ℝ, (m₁ * w₁ + m₂ * w₂ - m * w) + (m₁ * (1 - w₁) + m₂ * (1 - w₂) - m * (1 - w)) - (m₁ + m₂ - m) = 0) ∧
      (∀ m₁ m₂ m k : ℝ, Mesanje m₁ w₁ m₂ w₂ m w → Mesanje (k * m₁) w₁ (k * m₂) w₂ (k * m) w) ∧ ∀ m : ℝ, ∃! p : ℝ × ℝ, Mesanje p.1 w₁ p.2 w₂ m w := by
  have d : w₂ - w₁ ≠ 0 := sub_ne_zero.2 hw.symm
  refine ⟨fun _ _ _ => by ring, fun m₁ m₂ m k h => ⟨by rw [← h.skupna]; ring, by linear_combination k * h.sestavina⟩, fun m => ⟨(m * (w₂ - w) / (w₂ - w₁), m * (w - w₁) / (w₂ - w₁)), ⟨by field_simp; ring, by field_simp; ring⟩, ?_⟩⟩
  rintro ⟨a, b⟩ ⟨h1, h2⟩
  simp only at h1 h2
  ext
  · rw [eq_div_iff d]; rw [← h1] at h2 ⊢; linarith
  · rw [eq_div_iff d]; rw [← h1] at h2 ⊢; linarith

example := (tri_bilance 0.1 0.5 0.4 (by norm_num)).2.1 1 3 4 2 mes_zgled

/-- Diferencialna in integralna bilanca sta enakovredni; iz nje sledi šaržna bilanca (končno = začetno + pretečeno + nastalo), brez tokov ostane le reakcija.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#bilanca-povzetek
besedilo: »$$\frac{\mathrm{d}m_i}{\mathrm{d}t} = \sum_\mathrm{vst}\dot m_i - \sum_\mathrm{izst}\dot m_i + r_i$$« -/
theorem bilanca_povzetek {ι α β : Type} [Fintype α] [Fintype β] {m : ι → ℝ → ℝ} {vst : α → ι → ℝ → ℝ} {izst : β → ι → ℝ → ℝ} {r : ι → ℝ → ℝ}
    (hv : ∀ a i, Continuous (vst a i)) (hi : ∀ b i, Continuous (izst b i)) (hr : ∀ i, Continuous (r i)) :
    (Bilanca m vst izst r ↔ ∀ i t, HasDerivAt (m i) (∑ a, vst a i t - ∑ b, izst b i t + r i t) t) ∧
      (Bilanca m vst izst r → (∀ a i t, vst a i t = 0) → (∀ b i t, izst b i t = 0) → ∀ i T, m i T = m i 0 + ∫ u in 0..T, r i u) := by
  refine ⟨⟨fun h i t => splosna_bilanca hv hi hr h i t, fun h i => (bil_odvod (((continuous_finsetSum _ fun a _ => hv a i).sub (continuous_finsetSum _ fun b _ => hi b i)).add (hr i))).2 (h i)⟩, fun h a b i T => ?_⟩
  have := h i 0 T
  simp only [a, b, Finset.sum_const_zero, sub_zero, zero_add] at this
  linarith

example := (bilanca_povzetek (ι := Unit) (α := Unit) (β := Unit) (m := fun _ t => 7 - t) (vst := fun _ _ _ => 0) (izst := fun _ _ _ => 0) (r := fun _ _ => -1) (fun _ _ => continuous_const)
  (fun _ _ => continuous_const) (fun _ => continuous_const)).2 (by intro i s t; norm_num) (fun _ _ _ => rfl) (fun _ _ _ => rfl)

/-- Pravilo vzvoda določi delež zmesi pozitivnih tokov: tehtano povprečje.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#vzvod-povzetek
besedilo: »$$\dot m_1(w - w_1) = \dot m_2(w_2 - w)$$« -/
theorem vzvod_povzetek {m₁ w₁ m₂ w₂ w : ℝ} (h : 0 < m₁ + m₂) :
    (m₁ * (w - w₁) = m₂ * (w₂ - w) ↔ w = (m₁ * w₁ + m₂ * w₂) / (m₁ + m₂)) ∧ (m₁ * (w - w₁) = m₂ * (w₂ - w) ↔ Mesanje m₁ w₁ m₂ w₂ (m₁ + m₂) w) := by
  constructor
  · rw [eq_div_iff h.ne']; constructor <;> intro k <;> linarith
  · exact ⟨fun k => ⟨rfl, by linarith⟩, vzvod⟩

example := vzvod_povzetek (m₁ := 1) (w₁ := 0.1) (m₂ := 3) (w₂ := 0.5) (w := 0.4) (by norm_num)

/-- Recikel poveča skupno pretvorbo: pri 0 < X < 1 narašča z vrnjenim deležem φ, brez recikla je X, pri popolnem je 1.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#recikel-povzetek
besedilo: »$$X_\mathrm{sk} = \frac{X}{1 - \varphi(1 - X)}$$« -/
theorem recikel_povzetek {X : ℝ} (hX : 0 < X) (hX1 : X < 1) :
    (∀ n₀ n₁ φ : ℝ, 0 < n₀ → φ ≤ 1 → Recikel n₀ n₁ φ X → X * n₁ / n₀ = X / (1 - φ * (1 - X))) ∧ StrictMonoOn (fun φ => X / (1 - φ * (1 - X))) (Icc 0 1) ∧
      X / (1 - 0 * (1 - X)) = X ∧ X / (1 - 1 * (1 - X)) = 1 := by
  refine ⟨fun n₀ n₁ φ h0 h1 h => recikel h0 hX hX1.le h1 h, fun a ha b hb l => ?_, by simp, by rw [one_mul, sub_sub_cancel, div_self hX.ne']⟩
  exact div_lt_div_of_pos_left hX (imen hX hX1.le hb.2) (by nlinarith)

example := recikel_povzetek (X := 0.25) (by norm_num) (by norm_num)

/-- Zmes z deležem w se da dobiti iz raztopin w₁ < w₂ v pozitivnih količinah natanko tedaj, ko je w med njima.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#pogoj-vzvoda
besedilo: »izpeljavo pravila vzvoda in pogoj $w_1 < w < w_2$;« -/
theorem pogoj_vzvoda {w₁ w₂ w : ℝ} (hw : w₁ < w₂) : (∃ m₁ m₂ m : ℝ, 0 < m₁ ∧ 0 < m₂ ∧ Mesanje m₁ w₁ m₂ w₂ m w) ↔ w₁ < w ∧ w < w₂ := by
  constructor
  · rintro ⟨m₁, m₂, m, h1, h2, h⟩; exact (vzvod_posledice h h1 h2 hw).2
  · rintro ⟨a, b⟩; exact ⟨w₂ - w, w - w₁, w₂ - w₁, by linarith, by linarith, by ring, by ring⟩

example := pogoj_vzvoda (w₁ := 0.1) (w₂ := 0.5) (w := 0.4) (by norm_num)

/-! ## Naloga 1: kristalizacija z reciklom -/

/-- Kristalizacija z reciklom: surovina F (delež f) in recikel R (delež g) se zmešata v U (delež u), uparjalnik odda čisto vodo V in vročo raztopino C (delež c), ta se v kristalizatorju razdeli na vlažne kristale K (delež k) in lužnico R. -/
structure Kristalizacija (F f R g U u V C c K k : ℝ) : Prop where
  mesanje : Mesanje F f R g U u
  uparjalnik : U = V + C
  sol : U * u = C * c
  kristalizator : Mesanje K k R g C c

/-- pomozno -/
theorem n1 {R U u V C K : ℝ} (h : Kristalizacija 6000 0.18 R 0.24 U u V C 0.55 K 0.96) :
    K = 1125 ∧ V = 4875 ∧ R = 46125 / 31 ∧ U = 232125 / 31 ∧ U * u = 1080 + 0.24 * R ∧ C = 1125 + R := by
  have a := h.mesanje.skupna; have b := h.mesanje.sestavina; have c := h.uparjalnik; have d := h.sol; have e := h.kristalizator.skupna; have f := h.kristalizator.sestavina
  norm_num at a b c d e f ⊢
  have k : K = 1125 := by linarith
  have r : R = 46125 / 31 := by rw [← e, k] at f; linarith
  exact ⟨k, by linarith, r, by linarith, by linarith, by linarith⟩
/-- pomozno -/
theorem n1_zgled : Kristalizacija 6000 0.18 (46125 / 31) 0.24 (232125 / 31) (1080 / (232125 / 31) + 0.24 * (46125 / 31) / (232125 / 31)) 4875 (81000 / 31) 0.55 1125 0.96 := by
  constructor
  · constructor <;> norm_num
  · norm_num
  · norm_num
  · constructor <;> norm_num

/-- Bilanca KNO₃ celotnega procesa.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#naloga-1-kristali
besedilo: »Celoten proces, $\mathrm{KNO_3}$: vstopi $6000 \cdot 0{,}180 = 1080\,\mathrm{kg/h}$, izstopi samo s kristali, ki ga vsebujejo $96{,}0\,\%$. Zato je $\dot m_K = 1080/0{,}960 = 1125\,\mathrm{kg/h}$.« -/
theorem naloga_1_kristali {R U u V C K : ℝ} (h : Kristalizacija 6000 0.18 R 0.24 U u V C 0.55 K 0.96) :
    6000 * 0.18 = K * 0.96 ∧ (6000 * 0.18 = (1080 : ℝ)) ∧ K = 1080 / 0.96 ∧ (1080 / 0.96 = (1125 : ℝ)) := by
  rw [(n1 h).1]; norm_num

example := naloga_1_kristali n1_zgled

/-- Izparjena voda.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#naloga-1-voda
besedilo: »Celoten proces, skupna masa: $\dot m_V = 6000 - 1125 = 4875\,\mathrm{kg/h}$ izparjene vode.« -/
theorem naloga_1_voda {R U u V C K : ℝ} (h : Kristalizacija 6000 0.18 R 0.24 U u V C 0.55 K 0.96) : V = 6000 - K ∧ (6000 - 1125 = (4875 : ℝ)) ∧ V = 4875 := by
  rw [(n1 h).1, (n1 h).2.1]; norm_num

example := naloga_1_voda n1_zgled

/-- Bilanca KNO₃ kristalizatorja.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#naloga-1-kristalizator
besedilo: »Kristalizator: vstopa $\dot m_K + \dot m_R$, bilanca $\mathrm{KNO_3}$ je $0{,}550(\dot m_K + \dot m_R) = 0{,}960\,\dot m_K + 0{,}240\,\dot m_R$. Od tod« -/
theorem naloga_1_kristalizator {R U u V C K : ℝ} (h : Kristalizacija 6000 0.18 R 0.24 U u V C 0.55 K 0.96) :
    C = K + R ∧ 0.55 * (K + R) = 0.96 * K + 0.24 * R ∧ R = (0.96 - 0.55) / (0.55 - 0.24) * K := by
  have e := h.kristalizator.skupna; have f := h.kristalizator.sestavina
  refine ⟨e.symm, by rw [e]; linarith, ?_⟩
  rw [(n1 h).1, (n1 h).2.2.1]; norm_num

example := naloga_1_kristalizator n1_zgled

/-- Recikel.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#naloga-1-recikel
besedilo: »$$\dot m_R = \frac{0{,}960 - 0{,}550}{0{,}550 - 0{,}240} \cdot 1125\,\mathrm{kg/h} \approx 1488\,\mathrm{kg/h}$$« -/
theorem naloga_1_recikel {R U u V C K : ℝ} (h : Kristalizacija 6000 0.18 R 0.24 U u V C 0.55 K 0.96) : R = (0.96 - 0.55) / (0.55 - 0.24) * 1125 ∧ |R - 1488| < 0.5 := by
  rw [(n1 h).2.2.1]; norm_num [abs_lt]

example := naloga_1_recikel n1_zgled

/-- Vstop v uparjalnik.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#naloga-1-vstop
besedilo: »V uparjalnik vstopa $6000 + 1488 = 7488\,\mathrm{kg/h}$« -/
theorem naloga_1_vstop {R U u V C K : ℝ} (h : Kristalizacija 6000 0.18 R 0.24 U u V C 0.55 K 0.96) : U = 6000 + R ∧ (6000 + 1488 = (7488 : ℝ)) ∧ |U - 7488| < 0.5 := by
  rw [(n1 h).2.2.2.1, (n1 h).2.2.1]; norm_num [abs_lt]

example := naloga_1_vstop n1_zgled

/-- Delež na vstopu v uparjalnik.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#naloga-1-delez
besedilo: »$$w = \frac{1080 + 0{,}240 \cdot 1488}{7488} \approx 0{,}192$$« -/
theorem naloga_1_delez {R U u V C K : ℝ} (h : Kristalizacija 6000 0.18 R 0.24 U u V C 0.55 K 0.96) :
    u = (1080 + 0.24 * R) / U ∧ |u - 0.192| < 0.0005 ∧ |(1080 + 0.24 * 1488) / 7488 - (0.192 : ℝ)| < 0.0005 := by
  have hU : U ≠ 0 := by rw [(n1 h).2.2.2.1]; norm_num
  have e : u = (1080 + 0.24 * R) / U := by rw [eq_div_iff hU, ← (n1 h).2.2.2.2.1]; ring
  refine ⟨e, ?_, by norm_num [abs_lt]⟩
  rw [e, (n1 h).2.2.1, (n1 h).2.2.2.1]; norm_num [abs_lt]

example := naloga_1_delez n1_zgled

/-- Kontrola skupne mase med uparjalnikom in kristalizatorjem.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#naloga-1-kontrola
besedilo: »Kontrola: iz uparjalnika izteka $7488 - 4875 = 2613\,\mathrm{kg/h}$, v kristalizator vstopa $1125 + 1488 = 2613\,\mathrm{kg/h}$.« -/
theorem naloga_1_kontrola {R U u V C K : ℝ} (h : Kristalizacija 6000 0.18 R 0.24 U u V C 0.55 K 0.96) :
    C = U - V ∧ C = K + R ∧ |C - 2613| < 0.5 ∧ (7488 - 4875 = (2613 : ℝ)) ∧ (1125 + 1488 = (2613 : ℝ)) := by
  refine ⟨by linarith [h.uparjalnik], h.kristalizator.skupna.symm, ?_, by norm_num, by norm_num⟩
  rw [(n1 h).2.2.2.2.2, (n1 h).2.2.1]; norm_num [abs_lt]

example := naloga_1_kontrola n1_zgled

/-- pomozno -/
theorem n1b {C K L : ℝ} (hC : C * 0.55 = 6000 * 0.18) (h : Mesanje K 0.96 L 0.24 C 0.55) : C = 21600 / 11 ∧ K = 9300 / 11 := by
  have a := h.skupna; have b := h.sestavina
  norm_num at a b hC
  have c : C = 21600 / 11 := by linarith
  exact ⟨c, by linarith⟩

/-- Vroča raztopina brez recikla.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#naloga-1-brez-recikla
besedilo: »Brez recikla v kristalizator teče $1080/0{,}550 \approx 1963{,}6\,\mathrm{kg/h}$« -/
theorem naloga_1_brez_recikla {C : ℝ} (hC : C * 0.55 = 6000 * 0.18) : C = 1080 / 0.55 ∧ |C - 1963.6| < 0.05 := by
  have c : C = 21600 / 11 := by norm_num at hC; linarith
  rw [c]; norm_num [abs_lt]

example := naloga_1_brez_recikla (C := 21600 / 11) (by norm_num)

/-- Kristali brez recikla po pravilu vzvoda; meja velja za račun z nezaokroženim 1080/0,55.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#naloga-1-kristali-brez
besedilo: »$$\dot m_{K,0} = 1963{,}6 \cdot \frac{0{,}550 - 0{,}240}{0{,}960 - 0{,}240}\,\mathrm{kg/h} \approx 845{,}5\,\mathrm{kg/h}$$« -/
theorem naloga_1_kristali_brez {C K L : ℝ} (hC : C * 0.55 = 6000 * 0.18) (h : Mesanje K 0.96 L 0.24 C 0.55) :
    K = C * ((0.55 - 0.24) / (0.96 - 0.24)) ∧ |K - 845.5| < 0.05 := by
  rw [(n1b hC h).1, (n1b hC h).2]; norm_num [abs_lt]

example := naloga_1_kristali_brez (C := 21600 / 11) (K := 9300 / 11) (L := 12300 / 11) (by norm_num) (by constructor <;> norm_num)

/-- Primerjava obeh proizvodenj: razmerje 1,33, torej za približno 33 % več.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#naloga-1-razmerje
besedilo: »Razmerje: $1125/845{,}5 \approx 1{,}33$.« -/
theorem naloga_1_razmerje {R U u V C K C' K' L : ℝ} (h : Kristalizacija 6000 0.18 R 0.24 U u V C 0.55 K 0.96) (hC : C' * 0.55 = 6000 * 0.18) (h' : Mesanje K' 0.96 L 0.24 C' 0.55) :
    |K / K' - 1.33| < 0.005 ∧ |1125 / 845.5 - (1.33 : ℝ)| < 0.005 ∧ |(K - K') / K' - 33 / 100| < 0.005 := by
  rw [(n1 h).1, (n1b hC h').2]; norm_num [abs_lt]

example := naloga_1_razmerje n1_zgled (C' := 21600 / 11) (K' := 9300 / 11) (L := 12300 / 11) (by norm_num) (by constructor <;> norm_num)

/-! ## Naloga 2 -/

/-- Vsota bilanc vseh sestavin je bilanca skupne mase; pri reakcijah z ohranitvijo mase se členi rᵢ izničijo.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#naloga-2-a
besedilo: »Seštejemo $\mathrm{d}m_i/\mathrm{d}t = \sum_\mathrm{vst}\dot m_i - \sum_\mathrm{izst}\dot m_i + r_i$ po vseh $i$. Vsota mas sestavin je skupna masa, v vsakem toku in v sistemu. Ker reakcije maso ohranjajo, je $\sum_i r_i = 0$. Dobimo bilanco skupne mase, ki je torej linearna kombinacija drugih.« -/
theorem naloga_2_a {ι α β κ : Type} [Fintype ι] [Fintype α] [Fintype β] [Fintype κ] (m : ι → ℝ → ℝ) (vst : α → ι → ℝ) (izst : β → ι → ℝ) (mol : ι → ℝ) (ν : κ → ι → ℝ) (ξ : κ → ℝ)
    (hν : ∀ k, ∑ i, mol i * ν k i = 0) (t : ℝ) (h : ∀ i, HasDerivAt (m i) (∑ a, vst a i - ∑ b, izst b i + ∑ k, mol i * ν k i * ξ k) t) :
    ∑ i, ∑ k, mol i * ν k i * ξ k = 0 ∧ HasDerivAt (fun s => ∑ i, m i s) (∑ a, ∑ i, vst a i - ∑ b, ∑ i, izst b i) t := by
  have z : ∑ i, ∑ k, mol i * ν k i * ξ k = 0 := by
    rw [Finset.sum_comm]; exact Finset.sum_eq_zero fun k _ => by rw [← Finset.sum_mul, hν k, zero_mul]
  refine ⟨z, (HasDerivAt.fun_sum fun i _ => h i).congr_deriv ?_⟩
  rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, z, add_zero, Finset.sum_comm, Finset.sum_comm (γ := ι) (s := Finset.univ (α := ι)) (t := Finset.univ (α := β))]

example := naloga_2_a (ι := Fin 2) (α := Unit) (β := Unit) (κ := Unit) (fun _ _ => 5) (fun _ => ![24, 0]) (fun _ => ![0, 24]) (![3, 6]) (fun _ => ![-2, 1]) (fun _ => 4)
  (by intro _; norm_num [Fin.sum_univ_succ]) 1 (by intro i; fin_cases i <;> norm_num <;> exact hasDerivAt_const _ _)

/-- Vsota zvez za posamezne sestavine.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#naloga-2-b-vsota
besedilo: »$$\dot n_{\mathrm{izst}} = \dot n_{\mathrm{vst}} + \dot\xi\sum_i\nu_i.$$« -/
theorem naloga_2_b_vsota {ι : Type} [Fintype ι] (n ni : ι → ℝ) (ν : ι → ℤ) (ξ : ℝ) (h : ∀ i, ni i = n i + ν i * ξ) : ∑ i, ni i = ∑ i, n i + ξ * ∑ i, (ν i : ℝ) := by
  simp only [h, Finset.sum_add_distrib, Finset.sum_mul, mul_comm ξ]

example := naloga_2_b_vsota (![100, 0]) (![60, 80]) (![-1, 2]) 40 (by intro i; fin_cases i <;> norm_num)

/-- Trditev o enakih skupnih tokovih v splošnem ne drži: protiprimer je sinteza amonijaka; iz zvez za sestavine sledi zveza za skupna tokova.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#naloga-2-b
besedilo: »V splošnem ne drži. Vsota zvez $\dot n_{i,\mathrm{izst}} = \dot n_{i,\mathrm{vst}} + \nu_i\dot\xi$ da« -/
theorem naloga_2_b : (∀ (n : Sn → ℝ) (ν : Sn → ℤ) (ξ : ℝ), ∑ i, izstop n ν ξ i = ∑ i, n i + ξ * ∑ i, (ν i : ℝ)) ∧
    ¬ ∀ (n : Sn → ℝ) (ν : Sn → ℤ) (ξ : ℝ), Urejena ν → (∀ i, 0 ≤ n i ∧ 0 ≤ izstop n ν ξ i) → ∑ i, izstop n ν ξ i = ∑ i, n i := by
  have k : ∀ (n : Sn → ℝ) (ν : Sn → ℤ) (ξ : ℝ), ∑ i, izstop n ν ξ i = ∑ i, n i + ξ * ∑ i, (ν i : ℝ) := fun n ν ξ => naloga_2_b_vsota n _ ν ξ fun _ => rfl
  refine ⟨k, fun h => ?_⟩
  have := h (fun _ => 3) amonijak 1 urejene.1 fun i => ⟨by norm_num, by cases i <;> norm_num [izstop, amonijak]⟩
  rw [k, show ∑ i, (amonijak i : ℝ) = -2 by exact_mod_cast (by decide +kernel : ∑ i, amonijak i = -2)] at this
  norm_num at this

/-- Enakost skupnih tokov natanko pri Σν = 0; reakcija CO z vodo jo izpolni, sinteza amonijaka ima Σν = −2 in pri ξ > 0 tok zmanjša.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#naloga-2-b-pogoj
besedilo: »Pri eni reakciji z $\dot\xi \neq 0$ sta tokova enaka natanko tedaj, ko je $\sum\nu_i = 0$, na primer pri $\mathrm{CO} + \mathrm{H_2O} \to \mathrm{CO_2} + \mathrm{H_2}$. Pri sintezi amonijaka je $\sum\nu_i = -2$, zato se množinski tok zmanjša« -/
theorem naloga_2_b_pogoj : (∀ (n : Sn → ℝ) (ν : Sn → ℤ) (ξ : ℝ), ξ ≠ 0 → (∑ i, izstop n ν ξ i = ∑ i, n i ↔ ∑ i, ν i = 0)) ∧ ∑ i, vodniPlin i = 0 ∧ Urejena vodniPlin ∧ ∑ i, amonijak i = -2 ∧
    ∀ (n : Sn → ℝ) (ξ : ℝ), 0 < ξ → ∑ i, izstop n amonijak ξ i < ∑ i, n i := by
  have k := naloga_2_b.1
  have a : ∑ i, amonijak i = -2 := by decide +kernel
  refine ⟨fun n ν ξ hξ => ?_, by decide +kernel, urejene.2.1, a, fun n ξ hξ => ?_⟩
  · rw [k, add_eq_left, mul_eq_zero, or_iff_right hξ]; exact_mod_cast Iff.rfl
  · rw [k, show ∑ i, (amonijak i : ℝ) = -2 by exact_mod_cast a]; linarith

example := And.intro (naloga_2_b_pogoj.1 (fun _ => 3) amonijak 1 (by norm_num)) (naloga_2_b_pogoj.2.2.2.2 (fun _ => 3) 1 (by norm_num))

/-- Izpeljava skupne pretvorbe in poseben primer popolnega recikla.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#naloga-2-c
besedilo: »Bilanca reaktanta v točki mešanja: $\dot n_1 = \dot n_0 + \varphi(1 - X)\dot n_1$. Zato je $\dot n_1 = \dot n_0/[1 - \varphi(1 - X)]$ in $X_\mathrm{sk} = X\dot n_1/\dot n_0 = X/[1 - \varphi(1 - X)]$. Pri $\varphi = 1$ in $X > 0$ je $X_\mathrm{sk} = 1$.« -/
theorem naloga_2_c {n₀ n₁ φ X : ℝ} (h0 : 0 < n₀) (hX : 0 < X) (hX1 : X ≤ 1) (h1 : φ ≤ 1) (h : n₁ = n₀ + φ * (1 - X) * n₁) :
    n₁ = n₀ / (1 - φ * (1 - X)) ∧ X * n₁ / n₀ = X / (1 - φ * (1 - X)) ∧ (φ = 1 → X * n₁ / n₀ = 1) := by
  have a := (recikel_dokaz (n₁ := n₁) h0 hX hX1 h1).2
  refine ⟨a.1.1 h, a.2 h, fun e => ?_⟩
  rw [a.2 h, e, one_mul, sub_sub_cancel, div_self hX.ne']

example := naloga_2_c (n₀ := 10) (n₁ := 40) (φ := 1) (X := 1 / 4) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Inert brez iztoka narašča enakomerno, zato ni stacionaren; z izpustom je φ < 1 in pri nepopolni pretvorbi v enem prehodu (X < 1, pogoj, ki ga lekcija ne zapiše) skupna pretvorba pod 1.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#naloga-2-inert
besedilo: »Za inert pri popolnem reciklu brez drugega iztoka ostane $\mathrm{d}n_I/\mathrm{d}t = \dot n_0y_0 > 0$. Množina inerta v zanki enakomerno narašča, stacionarnega stanja ni. Potreben je izpust, zato je $\varphi < 1$ in skupna pretvorba manjša od $1$.« -/
theorem naloga_2_inert (n : ℝ → ℝ) (n₀ y₀ : ℝ) (h0 : 0 < n₀) (hy : 0 < y₀) (h : ∀ t, HasDerivAt n (n₀ * y₀) t) :
    0 < n₀ * y₀ ∧ (∀ t, n t = n 0 + n₀ * y₀ * t) ∧ StrictMono n ∧ (¬ ∀ t, n t = n 0) ∧ ∀ φ X : ℝ, 0 < X → X < 1 → φ < 1 → X / (1 - φ * (1 - X)) < 1 := by
  have p := mul_pos h0 hy
  have e : ∀ t, n t = n 0 + n₀ * y₀ * t := fun t => by
    have := stalna (f := fun s => n s - n₀ * y₀ * s) (fun s => ((h s).sub ((hasDerivAt_id' s).const_mul (n₀ * y₀))).congr_deriv (by ring)) t 0
    linarith
  refine ⟨p, e, fun a b l => by rw [e a, e b]; nlinarith, fun c => ?_, fun φ X hX hX1 hφ => ?_⟩
  · have := c 1; rw [e 1] at this; linarith
  · rw [div_lt_one (imen hX hX1.le hφ.le)]; nlinarith

example := (naloga_2_inert (fun t => 1 * t) 100 0.01 (by norm_num) (by norm_num) (fun t => by have := (hasDerivAt_id' t).const_mul 1; norm_num at this ⊢; exact this)).2.2.2.2 0.9 0.25 (by norm_num) (by norm_num) (by norm_num)

/-! ## Naloga 3: dimni plini -/

/-- Dimni plini pri popolnem sežigu 1 mol metana z a mol kisika iz zraka (21 % O₂, 79 % N₂). -/
noncomputable def dim (a : ℝ) : Sn → ℝ := izstop (fun s => match s with | .CH4 => 1 | .O2 => a | .N2 => 79 / 21 * a | _ => 0) sezig 1
/-- Suhi plini: brez vode. -/
noncomputable def suhi (a : ℝ) : ℝ := dim a .CO2 + dim a .O2 + dim a .N2 + dim a .CH4

/-- pomozno -/
theorem dim_v (a : ℝ) : dim a .CO2 = 1 ∧ dim a .O2 = a - 2 ∧ dim a .N2 = 79 / 21 * a ∧ dim a .H2O = 2 ∧ dim a .CH4 = 0 := by
  norm_num [dim, izstop, sezig]; ring
/-- pomozno -/
theorem suhi_v (a : ℝ) : suhi a = 100 / 21 * a - 1 := by
  obtain ⟨h1, h2, h3, -, h5⟩ := dim_v a; rw [suhi, h1, h2, h3, h5]; ring
/-- pomozno -/
theorem analizator (a : ℝ) : dim a .O2 = 0.05 * suhi a ↔ a = 1.95 / (1 - 5 / 21) := by
  rw [suhi_v, (dim_v a).2.1]; norm_num; constructor <;> intro h <;> linarith
/-- pomozno -/
theorem a_v : (1.95 / (1 - 5 / 21) : ℝ) = 4095 / 1600 := by norm_num

/-- Množine v suhih plinih.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#naloga-3-suhi
besedilo: »Suhi plini: $1$ mol $\mathrm{CO_2}$, $a - 2$ mol $\mathrm{O_2}$ in $\frac{79}{21}a$ mol $\mathrm{N_2}$. Skupaj $\frac{100}{21}a - 1$ mol« -/
theorem naloga_3_suhi (a : ℝ) : Urejena sezig ∧ dim a .CH4 = 0 ∧ dim a .CO2 = 1 ∧ dim a .O2 = a - 2 ∧ dim a .N2 = 79 / 21 * a ∧ suhi a = 100 / 21 * a - 1 :=
  ⟨urejene.2.2.2.2, (dim_v a).2.2.2.2, (dim_v a).1, (dim_v a).2.1, (dim_v a).2.2.1, suhi_v a⟩

/-- Pogoj analizatorja ima eno rešitev.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#naloga-3-kisik
besedilo: »Pogoj analizatorja: enačba $a - 2 = 0{,}050\left(\frac{100}{21}a - 1\right)$ da $a = 1{,}95/(1 - 5/21) \approx 2{,}559$.« -/
theorem naloga_3_kisik (a : ℝ) : (a - 2 = 0.05 * (100 / 21 * a - 1) ↔ a = 1.95 / (1 - 5 / 21)) ∧ |1.95 / (1 - 5 / 21) - (2.559 : ℝ)| < 0.0005 := by
  refine ⟨?_, by norm_num [abs_lt]⟩
  rw [← analizator, suhi_v, (dim_v a).2.1]

/-- Presežek glede na stehiometrično potrebna 2 mol kisika.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#naloga-3-presezek
besedilo: »Presežek zraka: $(2{,}559 - 2)/2 \approx 0{,}28$.« -/
theorem naloga_3_presezek {a : ℝ} (h : dim a .O2 = 0.05 * suhi a) : |(a - 2) / 2 - 0.28| < 0.005 ∧ |(2.559 - 2) / 2 - (0.28 : ℝ)| < 0.005 := by
  rw [(analizator a).1 h]; norm_num [abs_lt]

/-- pomozno -/
theorem n3_zgled : dim (1.95 / (1 - 5 / 21)) .O2 = 0.05 * suhi (1.95 / (1 - 5 / 21)) := (analizator _).2 rfl
example := naloga_3_presezek n3_zgled

/-- Suhi plini, dušik in deleža.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#naloga-3-delezi
besedilo: »Suhih plinov je $\frac{100}{21}a - 1 = 12{,}1875 - 1 = 11{,}1875\,\mathrm{mol}$, od tega dušika $\frac{79}{21}a \approx 9{,}628\,\mathrm{mol}$. Delež $\mathrm{CO_2}$: $1/11{,}1875 \approx 0{,}0894$; delež $\mathrm{N_2}$: $9{,}628/11{,}1875 \approx 0{,}861$.« -/
theorem naloga_3_delezi {a : ℝ} (h : dim a .O2 = 0.05 * suhi a) : (100 / 21 * a = 12.1875 ∧ suhi a = 12.1875 - 1 ∧ (12.1875 - 1 = (11.1875 : ℝ))) ∧ |dim a .N2 - 9.628| < 0.0005 ∧
    (dim a .CO2 / suhi a = 1 / 11.1875 ∧ |1 / 11.1875 - (0.0894 : ℝ)| < 0.00005) ∧ |dim a .N2 / suhi a - 0.861| < 0.0005 ∧ |9.628 / 11.1875 - (0.861 : ℝ)| < 0.0005 := by
  rw [suhi_v, (dim_v a).1, (dim_v a).2.2.1, (analizator a).1 h]; norm_num [abs_lt]

example := naloga_3_delezi n3_zgled

/-- Deleži treh suhih plinov, zaokroženi na 0,01 %, imajo vsoto 100 %; natančni tudi.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#naloga-3-kontrola
besedilo: »Kontrola: $8{,}94\,\% + 5{,}00\,\% + 86{,}06\,\% = 100\,\%$.« -/
theorem naloga_3_kontrola {a : ℝ} (h : dim a .O2 = 0.05 * suhi a) : |dim a .CO2 / suhi a - 8.94 / 100| < 0.00005 ∧ dim a .O2 / suhi a = 5 / 100 ∧ |dim a .N2 / suhi a - 86.06 / 100| < 0.00005 ∧
    (8.94 + 5 + 86.06 = (100 : ℝ)) ∧ dim a .CO2 / suhi a + dim a .O2 / suhi a + dim a .N2 / suhi a = 1 := by
  rw [suhi_v, (dim_v a).1, (dim_v a).2.1, (dim_v a).2.2.1, (analizator a).1 h]; norm_num [abs_lt]

example := naloga_3_kontrola n3_zgled

/-- Vlažni plini so suhi in vodna para.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#naloga-3-vlazni
besedilo: »Vlažnih plinov je $11{,}1875 + 2 = 13{,}1875\,\mathrm{mol}$, vodne pare $2/13{,}1875 \approx 0{,}152$.« -/
theorem naloga_3_vlazni {a : ℝ} (h : dim a .O2 = 0.05 * suhi a) : suhi a + dim a .H2O = 11.1875 + 2 ∧ (11.1875 + 2 = (13.1875 : ℝ)) ∧ dim a .H2O / (suhi a + dim a .H2O) = 2 / 13.1875 ∧
    |2 / 13.1875 - (0.152 : ℝ)| < 0.0005 := by
  rw [suhi_v, (dim_v a).2.2.2.1, (analizator a).1 h]; norm_num [abs_lt]

example := naloga_3_vlazni n3_zgled

/-! ## Uporaba in nestacionarna bilanca -/

/-- Dobro premešan prostor s prostornino V: v njem je V·c hlapov, doteka mg topila in čist zrak, odteka Q zraka s koncentracijo c (ohranitev mase hlapov v vsakem časovnem intervalu). -/
def Soba (V Q mg : ℝ) (c : ℝ → ℝ) : Prop := Continuous c ∧ ∀ s t, V * c t - V * c s = ∫ u in s..t, (mg - Q * c u)

/-- pomozno -/
theorem soba_odvod {V Q mg : ℝ} {c : ℝ → ℝ} (hV : V ≠ 0) : Soba V Q mg c ↔ ∀ t, HasDerivAt c (mg / V - Q / V * c t) t := by
  have k : ∀ t, HasDerivAt c (mg / V - Q / V * c t) t ↔ HasDerivAt (fun s => V * c s) (mg - Q * c t) t := fun t => by
    constructor
    · intro h; exact (h.const_mul V).congr_deriv (by field_simp)
    · intro h
      have := (h.const_mul V⁻¹).congr_deriv (g' := mg / V - Q / V * c t) (by field_simp)
      simpa [← mul_assoc, inv_mul_cancel₀ hV] using this
  constructor
  · rintro ⟨hc, h⟩ t; exact (k t).2 ((bil_odvod (F := fun s => V * c s) (by fun_prop)).1 h t)
  · intro h
    have hc : Continuous c := continuous_iff_continuousAt.2 fun t => (h t).continuousAt
    exact ⟨hc, (bil_odvod (F := fun s => V * c s) (by fun_prop)).2 fun t => (k t).1 (h t)⟩

/-- pomozno -/
theorem soba_resitev {V Q mg : ℝ} {c : ℝ → ℝ} (hV : V ≠ 0) (hQ : Q ≠ 0) : Soba V Q mg c ↔ ∀ t, c t = mg / Q + (c 0 - mg / Q) * exp (-(Q * t / V)) := by
  rw [soba_odvod hV, linearna (div_ne_zero hQ hV)]
  refine forall_congr' fun t => ?_
  rw [div_div_div_cancel_right₀ hV, div_mul_eq_mul_div]

/-- Stacionarna koncentracija mg/Q je za vsako prostornino V enaka, od V je odvisen le eksponentni prehod do nje.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#prezracevanje
besedilo: »v stacionarnem stanju koncentracija hlapov $c = \dot m_g/\dot V$. Prostornina prostora vanjo ne vstopa; vpliva le na to, kako hitro se to stanje vzpostavi« -/
theorem prezracevanje {V Q mg : ℝ} (hV : 0 < V) (hQ : 0 < Q) :
    (∀ k : ℝ, Soba V Q mg (fun _ => k) ↔ k = mg / Q) ∧ ∀ c, Soba V Q mg c → (∀ t, c t = mg / Q + (c 0 - mg / Q) * exp (-(Q * t / V))) ∧ Filter.Tendsto c Filter.atTop (nhds (mg / Q)) := by
  refine ⟨fun k => ?_, fun c h => ?_⟩
  · rw [soba_resitev hV.ne' hQ.ne']
    constructor
    · intro h
      have := h (V / Q)
      rw [mul_div_cancel₀ _ hQ.ne', div_self hV.ne'] at this
      have e : exp (-1) < 1 := by rw [exp_lt_one_iff]; norm_num
      have : (k - mg / Q) * (1 - exp (-1)) = 0 := by linarith
      rcases mul_eq_zero.1 this with a | a <;> linarith
    · rintro rfl t; simp
  · have e := (soba_resitev hV.ne' hQ.ne').1 h
    refine ⟨e, ?_⟩
    rw [show c = fun t => mg / Q + (c 0 - mg / Q) * exp (-(Q * t / V)) from funext e]
    have l : Filter.Tendsto (fun t : ℝ => Q * t / V) Filter.atTop Filter.atTop := (Filter.tendsto_id.const_mul_atTop hQ).atTop_div_const hV
    simpa using ((tendsto_exp_neg_atTop_nhds_zero.comp l).const_mul (c 0 - mg / Q)).const_add (mg / Q)

/-- pomozno -/
theorem soba_zgled : Soba 75 300 90 (fun _ => 0.3) := by
  constructor
  · fun_prop
  · intro s t; norm_num

example := (prezracevanje (V := 75) (Q := 300) (mg := 90) (by norm_num) (by norm_num)).2 _ soba_zgled

/-- Kemostat: biomasa se spreminja z rastjo μcV in iztokom Qc. V stacionarnem stanju s celicami (c ≠ 0) je μ = Q/V. Če specifična hitrost rasti ne preseže μm in je Q/V večji od nje, koncentracija celic pade proti 0.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#kemostat
besedilo: »je bilanca biomase s koncentracijo $c_X$ v stacionarnem stanju $0 = -\dot Vc_X + \mu c_XV$. Od tod $\mu = \dot V/V$: hitrost rasti celic nastavimo kar s črpalko. Če razmerje $\dot V/V$ preseže največjo specifično hitrost rasti, se celice izperejo« -/
theorem kemostat {V Q : ℝ} (hV : 0 < V) :
    (∀ μ c : ℝ, c ≠ 0 → (0 = -Q * c + μ * c * V ↔ μ = Q / V)) ∧
      ∀ (μ c : ℝ → ℝ) (μm : ℝ), μm < Q / V → (∀ t, μ t ≤ μm) → (∀ t, 0 ≤ c t) → (∀ t, HasDerivAt (fun s => V * c s) (-Q * c t + μ t * c t * V) t) → Filter.Tendsto c Filter.atTop (nhds 0) := by
  refine ⟨fun μ c hc => ?_, fun μ c μm hm hμ hc h => ?_⟩
  · rw [eq_div_iff hV.ne']
    constructor
    · intro h; exact mul_right_cancel₀ hc (by linarith)
    · intro h; rw [← h]; ring
  · set d := Q / V - μm with hd
    have dp : 0 < d := sub_pos.2 hm
    have hQ : Q = V * (d + μm) := by rw [hd]; field_simp; ring
    have e : ∀ s, HasDerivAt (fun s => exp (d * s)) (exp (d * s) * d) s := fun s => by simpa using ((hasDerivAt_id' s).const_mul d).exp
    have g : ∀ s, HasDerivAt (fun s => V * c s * exp (d * s)) ((μ s - μm) * (V * c s * exp (d * s))) s := fun s => ((h s).mul (e s)).congr_deriv (by rw [hQ]; ring)
    have an : Antitone fun s => V * c s * exp (d * s) := antitone_of_deriv_nonpos (fun s => (g s).differentiableAt) fun s => by
      rw [(g s).deriv]; exact mul_nonpos_of_nonpos_of_nonneg (by linarith [hμ s]) (mul_nonneg (mul_nonneg hV.le (hc s)) (exp_pos _).le)
    have b : ∀ t, 0 ≤ t → c t ≤ c 0 * exp (-(d * t)) := fun t ht => by
      have := an ht
      simp only [mul_zero, exp_zero, mul_one] at this
      have k : c t * exp (d * t) ≤ c 0 := le_of_mul_le_mul_left (by linarith) hV
      rw [exp_neg, ← div_eq_mul_inv, le_div_iff₀ (exp_pos _)]; exact k
    have l : Filter.Tendsto (fun t : ℝ => c 0 * exp (-(d * t))) Filter.atTop (nhds 0) := by
      simpa using (tendsto_exp_neg_atTop_nhds_zero.comp (Filter.tendsto_id.const_mul_atTop dp)).const_mul (c 0)
    exact tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds l (Filter.Eventually.of_forall hc) (Filter.eventually_atTop.2 ⟨0, b⟩)

/-- Zgled: V = 1, Q = 2, μ = 1.
pomozno -/
theorem kem_zgled (t : ℝ) : HasDerivAt (fun s => 1 * exp (-s)) (-2 * exp (-t) + 1 * exp (-t) * 1) t := by
  have : HasDerivAt (fun s => exp (-s)) (exp (-t) * -1) t := (hasDerivAt_neg t).exp
  exact (this.const_mul 1).congr_deriv (by ring)
example := (kemostat (V := 1) (Q := 2) (by norm_num)).2 (fun _ => 1) (fun t => exp (-t)) 1 (by norm_num) (fun _ => le_rfl) (fun t => (exp_pos _).le) kem_zgled

/-- Diferencialna enačba iz ohranitve mase hlapov.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#soba-enacba
besedilo: »$$V\frac{\mathrm{d}c}{\mathrm{d}t} = \dot m_g - \dot Vc.$$« -/
theorem soba_enacba {V Q mg : ℝ} {c : ℝ → ℝ} (hV : V ≠ 0) (h : Soba V Q mg c) (t : ℝ) : V * deriv c t = mg - Q * c t := by
  rw [((soba_odvod hV).1 h t).deriv]; field_simp

example := soba_enacba (by norm_num) soba_zgled 2

/-- Začetna naloga za laboratorij (V = 75, Q = 300, mg = 90) ima natanko eno rešitev.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#soba-enolicna
besedilo: »Z začetnim pogojem $c(0) = 0$ je rešitev« -/
theorem soba_enolicna : ∃! c : ℝ → ℝ, Soba 75 300 90 c ∧ c 0 = 0 := by
  refine ⟨fun t => 90 / 300 * (1 - exp (-(300 * t / 75))), ⟨(soba_resitev (by norm_num) (by norm_num)).2 fun t => by simp; ring, by simp⟩, ?_⟩
  rintro c ⟨h, h0⟩
  funext t
  rw [(soba_resitev (by norm_num) (by norm_num)).1 h t, h0]; ring

/-- Rešitev z začetno koncentracijo 0.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#soba-resitev
besedilo: »$$c(t) = \frac{\dot m_g}{\dot V}\left(1 - \mathrm{e}^{-\dot Vt/V}\right).$$« -/
theorem soba_resitev_0 {V Q mg : ℝ} {c : ℝ → ℝ} (hV : V ≠ 0) (hQ : Q ≠ 0) (h0 : c 0 = 0) : Soba V Q mg c ↔ ∀ t, c t = mg / Q * (1 - exp (-Q * t / V)) := by
  rw [soba_resitev hV hQ, h0]
  refine forall_congr' fun t => ?_
  rw [show -(Q * t / V) = -Q * t / V by ring]; constructor <;> intro h <;> rw [h] <;> ring

example := soba_resitev_0 (V := 75) (Q := 300) (mg := 90) (c := fun t => 90 / 300 * (1 - exp (-300 * t / 75))) (by norm_num) (by norm_num) (by simp)

/-- Časovna konstanta 0,25 h = 15 min; po 45 min je dosežen delež 1 − e⁻³ ≈ 0,95 končne koncentracije 0,30 g/m³.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#casovna-konstanta
besedilo: »Časovna konstanta je $V/\dot V = 75/300 = 0{,}25\,\mathrm{h}$, torej $15$ minut. Po treh časovnih konstantah ($45$ minut) je doseženih približno $95\,\%$ končne koncentracije $0{,}30\,\mathrm{g/m^3}$.« -/
theorem casovna_konstanta {c : ℝ → ℝ} (h : Soba 75 300 90 c) (h0 : c 0 = 0) : (75 / 300 = (0.25 : ℝ)) ∧ 0.25 * 60 = (15 : ℝ) ∧ 3 * 15 = (45 : ℝ) ∧ (90 / 300 = (0.3 : ℝ)) ∧
    c (45 / 60) = 0.3 * (1 - exp (-3)) ∧ |c (45 / 60) / 0.3 - 0.95| < 0.005 := by
  have e : c (45 / 60) = 0.3 * (1 - exp (-3)) := by rw [(soba_resitev_0 (by norm_num) (by norm_num) h0).1 h]; norm_num
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, e, ?_⟩
  have a : exp (-3) = (exp 1 ^ 3)⁻¹ := by rw [← exp_nat_mul, exp_neg]; norm_num
  have l := exp_one_gt_d9; have u := exp_one_lt_d9
  have l3 : (20 : ℝ) < exp 1 ^ 3 := by calc (20 : ℝ) < 2.7182818283 ^ 3 := by norm_num
      _ < _ := by gcongr
  have u3 : exp 1 ^ 3 < (21 : ℝ) := by calc exp 1 ^ 3 < 2.7182818286 ^ 3 := by gcongr
      _ < 21 := by norm_num
  have x : exp (-3) < 1 / 20 := by rw [a, ← one_div]; exact one_div_lt_one_div_of_lt (by norm_num) l3
  have y : 1 / 21 < exp (-3) := by rw [a, ← one_div]; exact one_div_lt_one_div_of_lt (by linarith) u3
  rw [e, mul_div_cancel_left₀ _ (by norm_num), abs_lt]
  constructor <;> linarith

example := casovna_konstanta ((soba_resitev_0 (V := 75) (Q := 300) (mg := 90) (c := fun t => 90 / 300 * (1 - exp (-300 * t / 75))) (by norm_num) (by norm_num) (by simp)).2 fun _ => rfl) (by simp)

/-! ## Preveri se -/

/-- 2 SO₂ + O₂ → 2 SO₃: vsota koeficientov je −1, skupni tok se pri ξ > 0 zmanjša; masa (za vse atomske mase) in atomi vsakega elementa se ohranjajo.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#kviz-zveplo
besedilo: »Iz treh molov plina nastaneta dva, $\sum\nu_i = -1$, zato se skupni množinski tok zmanjša. Ohranjajo se masa in atomi vsakega elementa.« -/
theorem kviz_zveplo : ∑ i, zveplo i = -1 ∧ (∀ (n : Sn → ℝ) (ξ : ℝ), 0 < ξ → ∑ i, izstop n zveplo ξ i < ∑ i, n i) ∧
    (∀ (A : Fin 5 → ℝ) (n : Sn → ℝ) (ξ : ℝ), ∑ i, molska A i * izstop n zveplo ξ i = ∑ i, molska A i * n i) ∧
      ∀ (n : Sn → ℝ) (ξ : ℝ) (e : Fin 5), ∑ i, (atomi i e : ℝ) * izstop n zveplo ξ i = ∑ i, (atomi i e : ℝ) * n i := by
  have a : ∑ i, zveplo i = -1 := by decide +kernel
  refine ⟨a, fun n ξ hξ => ?_, fun A n ξ => ?_, fun n ξ e => ?_⟩
  · rw [naloga_2_b.1, show ∑ i, (zveplo i : ℝ) = -1 by exact_mod_cast a]; linarith
  · have := masa_ohr urejene.2.2.1 A
    simp only [izstop, mul_add, Finset.sum_add_distrib, ← mul_assoc, ← Finset.sum_mul, this, zero_mul, add_zero]
  · have k : ∑ i, (atomi i e : ℝ) * zveplo i = 0 := by have := urejene.2.2.1 e; simp only [mul_comm (zveplo _)] at this; exact_mod_cast this
    simp only [izstop, mul_add, Finset.sum_add_distrib, ← mul_assoc, ← Finset.sum_mul, k, zero_mul, add_zero]

example := kviz_zveplo.2.1 (fun _ => 3) 1 (by norm_num)

/-- pomozno -/
theorem dest {D B : ℝ} (h : Mesanje D 0.9 B 0.1 1000 0.4) : D = 375 ∧ B = 625 := by
  have a := h.skupna; have b := h.sestavina; norm_num at a b; constructor <;> linarith
/-- pomozno -/
theorem dest_zgled : Mesanje 375 0.9 625 0.1 1000 0.4 := by constructor <;> norm_num

/-- Napačna pot: ves etanol v destilat da 444, a ostanek ga odnese 62,5 kg/h.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#kviz-destilat-444
besedilo: »Predpostavil si, da gre ves etanol v destilat ($400/0{,}90$). Nekaj ga odteče z ostankom, kjer je $w = 0{,}10$.« -/
theorem kviz_destilat_444 {D B : ℝ} (h : Mesanje D 0.9 B 0.1 1000 0.4) : |400 / 0.9 - (444 : ℝ)| < 0.5 ∧ D ≠ 400 / 0.9 ∧ B * 0.1 = 62.5 := by
  rw [(dest h).1, (dest h).2]; norm_num [abs_lt]

example := kviz_destilat_444 dest_zgled

/-- 625 je tok ostanka; po pravilu vzvoda destilatu pripada razdalja 0,40 − 0,10.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#kviz-destilat-625
besedilo: »To je tok ostanka. Pri pravilu vzvoda pripada destilatu razdalja od vstopa do ostanka: $0{,}40 - 0{,}10$.« -/
theorem kviz_destilat_625 {D B : ℝ} (h : Mesanje D 0.9 B 0.1 1000 0.4) : B = 625 ∧ D ≠ 625 ∧ D / 1000 = (0.4 - 0.1) / (0.9 - 0.1) := by
  rw [(dest h).1, (dest h).2]; norm_num

example := kviz_destilat_625 dest_zgled

/-- Tokova nista enaka, ostanka je več.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#kviz-destilat-500
besedilo: »vstopni delež $0{,}40$ je bliže ostanku ($0{,}10$) kot destilatu ($0{,}90$), zato je ostanka več.« -/
theorem kviz_destilat_500 {D B : ℝ} (h : Mesanje D 0.9 B 0.1 1000 0.4) : 0.4 - 0.1 < 0.9 - (0.4 : ℝ) ∧ D < B ∧ D ≠ 500 := by
  rw [(dest h).1, (dest h).2]; norm_num

example := kviz_destilat_500 dest_zgled

/-- Bilanca etanola.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#kviz-destilat
besedilo: »Bilanca etanola: $400 = 0{,}90\,\dot m_D + 0{,}10(1000 - \dot m_D)$, torej $\dot m_D = 300/0{,}80 = 375\,\mathrm{kg/h}$.« -/
theorem kviz_destilat (D : ℝ) : (400 = 0.9 * D + 0.1 * (1000 - D) ↔ D = 300 / 0.8) ∧ (300 / 0.8 = (375 : ℝ)) ∧ ((∃ B, Mesanje D 0.9 B 0.1 1000 0.4) ↔ D = 375) := by
  refine ⟨by norm_num; constructor <;> intro h <;> linarith, by norm_num, fun ⟨B, h⟩ => (dest h).1, ?_⟩
  rintro rfl; exact ⟨625, dest_zgled⟩

/-- Množina argona n brez iztoka narašča in z njo njegov delež n/(n + c) ob nespremenjeni množini drugih plinov c.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#kviz-argon
besedilo: »Bilanca argona brez iztoka je $\mathrm{d}n/\mathrm{d}t = \dot n_0y_0 > 0$. Delež inerta raste« -/
theorem kviz_argon (n : ℝ → ℝ) (n₀ y₀ c : ℝ) (h0 : 0 < n₀) (hy : 0 < y₀) (hc : 0 < c) (hn : 0 ≤ n 0) (h : ∀ t, HasDerivAt n (n₀ * y₀) t) :
    (∀ t, 0 < deriv n t) ∧ StrictMonoOn (fun t => n t / (n t + c)) (Ici 0) := by
  obtain ⟨p, e, m, -⟩ := naloga_2_inert n n₀ y₀ h0 hy h
  refine ⟨fun t => by rw [(h t).deriv]; exact p, fun a ha b hb l => ?_⟩
  have h1 : 0 ≤ n a := hn.trans (m.monotone ha)
  have h2 := m l
  rw [div_lt_div_iff₀ (by linarith) (by linarith)]; nlinarith

example := kviz_argon (fun t => 1 * t) 100 0.01 297 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (fun t => by have := (hasDerivAt_id' t).const_mul 1; norm_num at this ⊢; exact this)

/-- Reaktor iz zadnjega vprašanja: sestavine A, B in dušik z vstopom 100, 0, 20 mol/s, reakcija A → 2 B. -/
def nuAB : Fin 3 → ℤ := ![-1, 2, 0]
/-- Vstop v reaktor (mol/s). -/
noncomputable def vstAB : Fin 3 → ℝ := ![100, 0, 20]
/-- Pretvorba A je 40 %. -/
def PretvorbaAB (ξ : ℝ) : Prop := (vstAB 0 - izstop vstAB nuAB ξ 0) / vstAB 0 = 0.4

/-- pomozno -/
theorem ab {ξ : ℝ} (h : PretvorbaAB ξ) : ξ = 40 := by
  norm_num [PretvorbaAB, izstop, vstAB, nuAB] at h; linarith
/-- pomozno -/
theorem ab_zgled : PretvorbaAB 40 := by norm_num [PretvorbaAB, izstop, vstAB, nuAB]

/-- Reagira 40 mol/s A.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#kviz-reagira
besedilo: »Pretvorba je delež vstopnega A: $0{,}40 \cdot 100 = 40\,\mathrm{mol/s}$. Dušika v osnovo pravilno ni vključil.« -/
theorem kviz_reagira {ξ : ℝ} (h : PretvorbaAB ξ) : vstAB 0 - izstop vstAB nuAB ξ 0 = 0.4 * 100 ∧ (0.4 * 100 = (40 : ℝ)) := by
  rw [ab h]; norm_num [izstop, vstAB, nuAB]

example := kviz_reagira ab_zgled

/-- Izstopi 60 mol/s A.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#kviz-izstopa
besedilo: »To drži: $100 - 40 = 60\,\mathrm{mol/s}$ A ne reagira.« -/
theorem kviz_izstopa {ξ : ℝ} (h : PretvorbaAB ξ) : izstop vstAB nuAB ξ 0 = 100 - 40 ∧ (100 - 40 = (60 : ℝ)) := by
  rw [ab h]; norm_num [izstop, vstAB, nuAB]

example := kviz_izstopa ab_zgled

/-- Nastane 80 mol/s B.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#kviz-nastane
besedilo: »Iz vsakega mola A nastaneta dva mola B, zato je $2 \cdot 40 = 80\,\mathrm{mol/s}$ pravilno.« -/
theorem kviz_nastane {ξ : ℝ} (h : PretvorbaAB ξ) : izstop vstAB nuAB ξ 1 = 2 * (vstAB 0 - izstop vstAB nuAB ξ 0) ∧ izstop vstAB nuAB ξ 1 = 2 * 40 ∧ (2 * 40 = (80 : ℝ)) := by
  rw [ab h]; norm_num [izstop, vstAB, nuAB]

example := kviz_nastane ab_zgled

/-- Skupni iztok; ne 120 mol/s.
trditev: UNI-ULFKKT-OSNINZ/snovne-bilance#kviz-iztok
besedilo: »Iztok je $60 + 80 + 20 = 160\,\mathrm{mol/s}$. Pri reakciji je $\sum\nu_i = +1$, zato se množinski tok poveča za $\dot\xi = 40\,\mathrm{mol/s}$. Stacionarnost ne pomeni ohranjanja molov.« -/
theorem kviz_iztok {ξ : ℝ} (h : PretvorbaAB ξ) : ∑ i, izstop vstAB nuAB ξ i = 60 + 80 + 20 ∧ (60 + 80 + 20 = (160 : ℝ)) ∧ ∑ i, nuAB i = 1 ∧ ∑ i, izstop vstAB nuAB ξ i - ∑ i, vstAB i = ξ ∧ ξ = 40 ∧
    ∑ i, izstop vstAB nuAB ξ i ≠ 120 := by
  rw [ab h]; norm_num [izstop, vstAB, nuAB, Fin.sum_univ_succ]

example := kviz_iztok ab_zgled

end Evklid.Lekcije.UNI_ULFKKT_OSNINZ.SnovneBilance
