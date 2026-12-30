/-
vir: content/lessons/UNI-ULFKKT-OSNINZ/energijske-bilance.md
sha256: 4a68ccabf3d4cebdfee6410d371c981d2ce1a9aec7ba0e94cc581a3874f3d411
Model: količine so realna števila v med seboj skladnih enotah (SI; pri tabelah kJ, kW in kg, kjer so tokovi na uro, je faktor 3600 zapisan), temperature v kelvinih ali v °C, kadar nastopa le razlika.
Naravni zakon je predpostavka `Bil`: v vsakem časovnem intervalu je sprememba energije sistema enaka prejeti toploti, tehničnemu delu, energiji u + v²/2 + gz, ki jo prinesejo oziroma odnesejo tokovi
(`Tok`), in tlačnemu delu pV̂ na vstopih in izstopih. Entalpija v zakonu ne nastopa; bilanca z e_t = h + v²/2 + gz, stacionarne bilance in enačbe naprav so izpeljane. `Pretok g Q W m Δh` pomeni stacionaren
tok m skozi napravo (`Stac`) z enako hitrostjo in višino na vstopu in izstopu in spremembo entalpije Δh; izolirana prenosnik in mešalnik sta para tokov, v katerem en tok prejme toploto, ki jo drugi odda.
Vrednosti iz parnih tabel, c_p, tvorbene entalpije in talilna entalpija so podatki. »≈« je meja pol enote zadnjega zapisanega mesta (kjer je zapisano »približno«, meja v izreku).
Ni v Leanu: prvi zakon in enakomernost tokov kot fizikalni dejstvi, vrednosti v tabelah, definiciji odprtega in zaprtega sistema, zanemarjeni členi (biomasa, izhlapevanje, entalpija mešanja, izgube), vrstica s tlaki
2, 5 in 10 bar v celoti, segrevanje jeklenke s steno, Joule-Thomsonov pojav realnih plinov, odziv reaktorja ob odpovedi hlajenja, regeneracija pri pasterizaciji, risbe, interaktivna skica, besedila nalog, navodila.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

namespace Evklid.Lekcije.UNI_ULFKKT_OSNINZ.EnergijskeBilance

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

/-- pomozno -/
theorem bil_odvod {F G : ℝ → ℝ} (hG : Continuous G) : (∀ s t, F t - F s = ∫ u in s..t, G u) ↔ ∀ t, HasDerivAt F (G t) t := by
  constructor
  · intro h t
    have e : F = fun t => F 0 + ∫ u in 0..t, G u := funext fun t => by linarith [h 0 t]
    rw [e]
    exact (intervalIntegral.integral_hasDerivAt_right (hG.intervalIntegrable 0 t) hG.stronglyMeasurable.stronglyMeasurableAtFilter hG.continuousAt).const_add _
  · intro h s t
    exact (intervalIntegral.integral_eq_sub_of_hasDerivAt (fun u _ => h u) (hG.intervalIntegrable s t)).symm

/-- Tok snovi skozi mejo sistema: masni tok m, specifična notranja energija u, tlak p, specifična prostornina V, hitrost v, višina z. -/
@[ext] structure Tok where
  /-- masni tok -/
  m : ℝ
  /-- specifična notranja energija -/
  u : ℝ
  /-- tlak -/
  p : ℝ
  /-- specifična prostornina -/
  V : ℝ
  /-- hitrost -/
  v : ℝ
  /-- višina -/
  z : ℝ
/-- Specifična entalpija. -/
def Tok.h (k : Tok) : ℝ := k.u + k.p * k.V
/-- Specifična energija toka s tlačnim delom. -/
noncomputable def Tok.et (g : ℝ) (k : Tok) : ℝ := k.h + k.v ^ 2 / 2 + g * k.z
/-- Kar tok na časovno enoto prinese čez mejo: svojo energijo u + v²/2 + gz in tlačno delo pV̂ na kilogram. -/
noncomputable def vnos (g : ℝ) (k : Tok) : ℝ := k.m * (k.u + k.v ^ 2 / 2 + g * k.z) + k.m * (k.p * k.V)

/-- Prvi zakon za odprt sistem z energijo E, toplotnim tokom Q, tehnično močjo W ter vstopnimi in izstopnimi tokovi, v vsakem časovnem intervalu. -/
def Bil {α β : Type} [Fintype α] [Fintype β] (g : ℝ) (E Q W : ℝ → ℝ) (vst : α → ℝ → Tok) (izst : β → ℝ → Tok) : Prop :=
  ∀ s t, E t - E s = ∫ τ in s..t, (Q τ + W τ + ∑ a, vnos g (vst a τ) - ∑ b, vnos g (izst b τ))
/-- Stacionarna energijska bilanca: na časovno enoto priteče toliko energije, kot je odteče. -/
def Stac {α β : Type} [Fintype α] [Fintype β] (g Q W : ℝ) (vst : α → Tok) (izst : β → Tok) : Prop :=
  0 = Q + W + ∑ a, vnos g (vst a) - ∑ b, vnos g (izst b)

/-- pomozno -/
theorem vnos_et (g : ℝ) (k : Tok) : vnos g k = k.m * k.et g := by unfold vnos Tok.et Tok.h; ring

/-- Stalna energija ob nespremenljivih tokovih je stacionarna bilanca.
pomozno -/
theorem stac_iz {α β : Type} [Fintype α] [Fintype β] {g Q W : ℝ} {E : ℝ → ℝ} {vst : α → Tok} {izst : β → Tok} (h : Bil g E (fun _ => Q) (fun _ => W) (fun a _ => vst a) (fun b _ => izst b)) :
    (∀ t, E t = E 0) ↔ Stac g Q W vst izst := by
  have k := (bil_odvod (F := E) continuous_const).1 h
  constructor
  · intro c
    exact ((k 0).unique (by rw [show E = fun _ => E 0 from funext c]; exact hasDerivAt_const _ _)).symm
  · intro e t; exact stalna (fun s => by have := k s; rwa [← e] at this) t 0

/-- pomozno -/
theorem stac1 {g Q W : ℝ} {a b : Tok} (hm : a.m = b.m) : Stac g Q W (fun _ : Unit => a) (fun _ : Unit => b) ↔ Q + W = b.m * (b.h - a.h + (b.v ^ 2 - a.v ^ 2) / 2 + g * (b.z - a.z)) := by
  simp only [Stac, vnos_et, Tok.et, Finset.univ_unique, Finset.sum_singleton, hm]; constructor <;> intro h <;> linarith

/-- Stacionaren tok m skozi napravo brez spremembe hitrosti in višine; entalpija se spremeni za d. -/
def Pretok (g Q W m d : ℝ) : Prop := ∃ a b : Tok, a.m = m ∧ b.m = m ∧ a.v = b.v ∧ a.z = b.z ∧ b.h - a.h = d ∧ Stac g Q W (fun _ : Unit => a) (fun _ : Unit => b)

/-- pomozno -/
theorem pretok {g Q W m d : ℝ} : Pretok g Q W m d ↔ Q + W = m * d := by
  constructor
  · rintro ⟨a, b, ha, hb, hv, hz, hd, h⟩
    rw [stac1 (ha.trans hb.symm), hb, hd, hv, hz] at h; linarith
  · intro h
    refine ⟨⟨m, 0, 0, 0, 0, 0⟩, ⟨m, d, 0, 0, 0, 0⟩, rfl, rfl, rfl, rfl, by simp [Tok.h], ?_⟩
    refine (stac1 (a := ⟨m, 0, 0, 0, 0, 0⟩) (b := ⟨m, d, 0, 0, 0, 0⟩) rfl).2 ?_; simp [Tok.h]; linarith

/-- Zgled toka: 2 kg/s, stalna sila tlaka, segrevanje s 300 na 700.
pomozno -/
theorem bil_zgled : Bil (α := Unit) (β := Unit) 10 (fun t => 5 + 4 * t) (fun _ => 1000) (fun _ => 4) (fun _ _ => ⟨2, 300, 100, 1, 3, 0⟩) (fun _ _ => ⟨2, 700, 50, 4, 3, 0⟩) := by
  intro s t; norm_num [vnos]; ring
/-- pomozno -/
theorem stac_zgled : Stac 10 996 4 (fun _ : Unit => (⟨2, 300, 100, 1, 3, 0⟩ : Tok)) (fun _ : Unit => ⟨2, 700, 50, 4, 3, 0⟩) := by norm_num [Stac, vnos]

/-! ## Uvod in tlačno delo -/

/-- Kolegov račun: moč iz prvega zakona za zaprt sistem, m Δu z 100 kg/h.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#kolega
besedilo: »Iz parnih tabel vzame $\Delta u = 2476{,}8\,\mathrm{kJ/kg}$ in dobi $68{,}8\,\mathrm{kW}$« -/
theorem kolega (Q : ℝ → ℝ) (U : ℝ → ℝ) (h : Bil (α := Empty) (β := Empty) 9.81 U Q (fun _ => 0) (fun a _ => a.elim) (fun b _ => b.elim))
    (hU : U 3600 - U 0 = 100 * 2476.8) : |(∫ t in 0..3600, Q t) / 3600 - 68.8| ≤ 0.05 := by
  have := h 0 3600
  simp only [add_zero, Finset.univ_eq_empty, Finset.sum_empty, sub_zero, hU] at this
  rw [← this]; norm_num [abs_le]

example := kolega (fun _ => 68.8) (fun t => 68.8 * t) (by intro s t; norm_num; ring) (by norm_num)

/-- Zaprt sistem je sistem brez tokov: prejeta toplota in delo sta sprememba notranje energije.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#zaprt-sistem
besedilo: »Za zaprt sistem, ki miruje, je $Q + W = \Delta U$« -/
theorem zaprt_sistem {g : ℝ} {U Q W : ℝ → ℝ} (hQ : Continuous Q) (hW : Continuous W) (h : Bil (α := Empty) (β := Empty) g U Q W (fun a _ => a.elim) (fun b _ => b.elim)) (s t : ℝ) :
    (∫ τ in s..t, Q τ) + ∫ τ in s..t, W τ = U t - U s := by
  rw [h s t, ← intervalIntegral.integral_add (hQ.intervalIntegrable _ _) (hW.intervalIntegrable _ _)]; simp

example := zaprt_sistem (g := 10) (U := fun t => 5 * t) (Q := fun _ => 2) (W := fun _ => 3) continuous_const continuous_const (by intro s t; norm_num; ring) 1 4

/-- Delo sile pA na poti δl je integral; δV = A δl je prostornina delčka in V̂ = δV/δm njegova specifična prostornina.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#tlacno-delo
besedilo: »$$pA\,\delta l = p\,\delta V = p\hat V\,\delta m,$$« -/
theorem tlacno_delo (p A l V m Vs : ℝ) (hV : V = A * l) (hm : m ≠ 0) (hs : Vs = V / m) : (∫ _ in 0..l, p * A) = p * A * l ∧ p * A * l = p * V ∧ p * V = p * Vs * m := by
  refine ⟨by simp; ring, by rw [hV]; ring, by rw [hs]; field_simp⟩

example := tlacno_delo 5 2 3 6 4 1.5 (by norm_num) (by norm_num) (by norm_num)

/-- Entalpija u + pV̂ je edina količina x, s katero se vnos vsakega toka z danim stanjem (u, p, V̂) zapiše kot m (x + v²/2 + gz).
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#entalpija
besedilo: »$$h = u + p\hat V.$$« -/
theorem entalpija (g u p V x : ℝ) : (∀ m v z, vnos g ⟨m, u, p, V, v, z⟩ = m * (x + v ^ 2 / 2 + g * z)) ↔ x = u + p * V := by
  constructor
  · intro h; have := h 1 0 0; norm_num [vnos] at this; linarith
  · rintro rfl m v z; simp only [vnos]; ring

/-- Generator čiste pare: 100 kg/h, Δu = 2476,8 kJ/kg, para 500 kPa in 0,3748 m³/kg, voda 500 kPa in 0,001 m³/kg, dela gredi ni. Potrebna moč je 74,0 kW, od kolegovih 68,8 kW se razlikuje za tlačno delo.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#generator
besedilo: »je $\hat V = 0{,}3748\,\mathrm{m^3/kg}$ in $p\hat V = 500\,\mathrm{kPa} \cdot 0{,}3748\,\mathrm{m^3/kg} \approx 187{,}4\,\mathrm{kJ/kg}$; pri vodi je ta člen le okoli $0{,}5\,\mathrm{kJ/kg}$. Na $100\,\mathrm{kg/h}$ znese razlika približno $5{,}2\,\mathrm{kW}$« -/
theorem generator {Q : ℝ} {a b : Tok} (ha : a.m = 100 / 3600) (hb : b.m = 100 / 3600) (hv : a.v = b.v) (hz : a.z = b.z) (hu : b.u - a.u = 2476.8) (pa : a.p = 500) (pb : b.p = 500)
    (Va : a.V = 0.001) (Vb : b.V = 0.3748) (h : Stac 9.81 Q 0 (fun _ : Unit => a) (fun _ : Unit => b)) :
    500 * 0.3748 = (187.4 : ℝ) ∧ b.p * b.V = 187.4 ∧ a.p * a.V = 0.5 ∧ |100 / 3600 * (b.p * b.V - a.p * a.V) - 5.2| < 0.05 ∧ |Q - 74.0| < 0.05 ∧
      Q - 100 / 3600 * 2476.8 = 100 / 3600 * (b.p * b.V - a.p * a.V) := by
  rw [stac1 (ha.trans hb.symm), hb, hv, hz] at h
  have e : b.h - a.h = 2476.8 + 187.4 - 0.5 := by simp only [Tok.h, pa, pb, Va, Vb]; linarith
  rw [e] at h
  have q : Q = 100 / 3600 * 2663.7 := by linarith
  rw [q, pa, pb, Va, Vb]; norm_num [abs_lt]

example := generator (Q := 100 / 3600 * 2663.7) (a := ⟨100 / 3600, 83.9, 500, 0.001, 1, 0⟩) (b := ⟨100 / 3600, 2560.7, 500, 0.3748, 1, 0⟩) rfl rfl rfl rfl (by norm_num) rfl rfl rfl rfl
  (by norm_num [Stac, vnos])

/-- Manjkajoča moč je razlika izmerjene in kolegove.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#manjkajoci
besedilo: »Kolega je pravilo za **zaprto** posodo uporabil za napravo, skozi katero snov **teče**. Poiskali bomo manjkajočih $5{,}2\,\mathrm{kW}$« -/
theorem manjkajoci : |(74.0 - 100 / 3600 * 2476.8) - (5.2 : ℝ)| ≤ 0.05 ∧ 74.0 - 68.8 = (5.2 : ℝ) := by norm_num [abs_le]

/-! ## Energijska bilanca odprtega sistema -/

/-- Izrek: iz prvega zakona s tlačnim delom (v `Bil` ni entalpije) sledi bilanca z e_t; tokovi so lahko odvisni od časa, zvezni.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#energijska-bilanca
besedilo: »$$\frac{\mathrm{d}E}{\mathrm{d}t} = \dot Q + \dot W_t + \sum_\mathrm{vst}\dot m\,e_t - \sum_\mathrm{izst}\dot m\,e_t,$$« -/
theorem energijska_bilanca {α β : Type} [Fintype α] [Fintype β] {g : ℝ} {E Q W : ℝ → ℝ} {vst : α → ℝ → Tok} {izst : β → ℝ → Tok} (hQ : Continuous Q) (hW : Continuous W)
    (hv : ∀ a, Continuous fun t => vnos g (vst a t)) (hi : ∀ b, Continuous fun t => vnos g (izst b t)) (h : Bil g E Q W vst izst) (t : ℝ) :
    HasDerivAt E (Q t + W t + ∑ a, (vst a t).m * (vst a t).et g - ∑ b, (izst b t).m * (izst b t).et g) t := by
  have := (bil_odvod (((hQ.add hW).add (continuous_finsetSum _ fun a _ => hv a)).sub (continuous_finsetSum _ fun b _ => hi b))).1 h t
  simpa only [Pi.add_apply, Pi.sub_apply, vnos_et] using this

example := energijska_bilanca continuous_const continuous_const (fun _ => continuous_const) (fun _ => continuous_const) bil_zgled 3

/-- Energija na kilogram toka s tlačnim delom: vsak tok z m ≠ 0 čez mejo prenese e_t = h + v²/2 + gz na kilogram.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#energija-toka
besedilo: »$$e_t = h + \frac{v^2}{2} + gz.$$« -/
theorem energija_toka (g : ℝ) (k : Tok) (hm : k.m ≠ 0) : vnos g k / k.m = k.h + k.v ^ 2 / 2 + g * k.z ∧ k.et g = k.h + k.v ^ 2 / 2 + g * k.z := by
  rw [vnos_et, mul_div_cancel_left₀ _ hm]; exact ⟨rfl, rfl⟩

example := energija_toka 9.81 ⟨2, 300, 100, 1, 3, 0⟩ (by norm_num)

/-- Izpeljava za en vstop in en izstop: stalna masa M in energija E pomenita ničelna odvoda, zato sta masna tokova enaka in priteče toliko energije kot odteče.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#posledica-dokaz
besedilo: »Leva stran je $0$, snovna bilanca da $\dot m_1 = \dot m_2 = \dot m$, zato je« -/
theorem posledica_dokaz {g Q W : ℝ} {E M : ℝ → ℝ} {a b : Tok} (h : Bil g E (fun _ => Q) (fun _ => W) (fun (_ : Unit) _ => a) (fun (_ : Unit) _ => b)) (hM : ∀ t, HasDerivAt M (a.m - b.m) t)
    (cE : ∀ t, E t = E 0) (cM : ∀ t, M t = M 0) : deriv E 0 = 0 ∧ a.m = b.m ∧ Stac g Q W (fun _ : Unit => a) (fun _ : Unit => b) := by
  have e : E = fun _ => E 0 := funext cE
  have k := (hM 0).unique (by rw [show M = fun _ => M 0 from funext cM]; exact hasDerivAt_const _ _)
  exact ⟨by rw [e]; simp, by linarith, (stac_iz h).1 cE⟩

/-- pomozno -/
theorem bil_stac : Bil (α := Unit) (β := Unit) 10 (fun _ => 7) (fun _ => 996) (fun _ => 4) (fun _ _ => ⟨2, 300, 100, 1, 3, 0⟩) (fun _ _ => ⟨2, 700, 50, 4, 3, 0⟩) := by
  intro s t; norm_num [vnos]
example := posledica_dokaz (M := fun _ => 5) bil_stac (fun t => by norm_num; exact hasDerivAt_const _ _) (fun _ => rfl) (fun _ => rfl)

/-- Stacionarna bilanca z enim vstopom a in enim izstopom b.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#posledica
besedilo: »$$\dot Q + \dot W_t = \dot m\left[\Delta h + \frac{\Delta(v^2)}{2} + g\,\Delta z\right],$$« -/
theorem posledica {g Q W : ℝ} {E : ℝ → ℝ} {a b : Tok} (h : Bil g E (fun _ => Q) (fun _ => W) (fun (_ : Unit) _ => a) (fun (_ : Unit) _ => b)) (hm : a.m = b.m) :
    (∀ t, E t = E 0) ↔ Q + W = b.m * (b.h - a.h + (b.v ^ 2 - a.v ^ 2) / 2 + g * (b.z - a.z)) := (stac_iz h).trans (stac1 hm)

example := posledica bil_stac rfl

/-- Zaprt mirujoč sistem in stacionaren tok z zanemarljivima spremembama kinetične in potencialne energije.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#primerjava
besedilo: »Stolpec »Zaprt« velja za mirujoč sistem ($Q + W = \Delta U$), stolpec »Odprt« za stacionaren tok z zanemarljivima spremembama kinetične in potencialne energije ($\dot Q + \dot W_t = \dot m\,\Delta h$)« -/
theorem primerjava : (∀ (g : ℝ) (U Q W : ℝ → ℝ), Continuous Q → Continuous W → Bil (α := Empty) (β := Empty) g U Q W (fun a _ => a.elim) (fun b _ => b.elim) →
      ∀ s t, (∫ τ in s..t, Q τ) + ∫ τ in s..t, W τ = U t - U s) ∧ ∀ g Q W m d : ℝ, Pretok g Q W m d ↔ Q + W = m * d :=
  ⟨fun _ _ _ _ hQ hW h => zaprt_sistem hQ hW h, fun _ _ _ _ _ => pretok⟩

example := primerjava.1 10 (fun t => 5 * t) (fun _ => 2) (fun _ => 3) continuous_const continuous_const (by intro s t; norm_num; ring) 1 4

/-- Zaprt sistem pri stalnem tlaku p s prostorninskim delom W = −∫ p dV od V₁ do V₂; H = U + pV.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#stalni-tlak
besedilo: »pri stalnem tlaku in samo prostorninskem delu je $Q = \Delta H$« -/
theorem stalni_tlak (Q W U₁ U₂ p V₁ V₂ : ℝ) (h1 : Q + W = U₂ - U₁) (hW : W = -∫ _ in V₁..V₂, p) : Q = (U₂ + p * V₂) - (U₁ + p * V₁) := by
  rw [intervalIntegral.integral_const, smul_eq_mul] at hW; rw [hW] at h1; linarith

example := stalni_tlak 9 (-4) 1 6 2 3 5 (by norm_num) (by norm_num)

/-! ## Kdaj zanemarimo hitrost in višino -/

/-- Hitrost, pri kateri je kinetična energija kilograma iz mirovanja 4190 J.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#hitrost
besedilo: »$$v = \sqrt{2 \cdot 4190}\,\mathrm{m/s} \approx 92\,\mathrm{m/s}$$« -/
theorem hitrost (v : ℝ) (hv : 0 ≤ v) : (v ^ 2 / 2 = 4190 ↔ v = √(2 * 4190)) ∧ |√(2 * 4190) - 92| < 0.5 := by
  constructor
  · rw [eq_comm (a := v), Real.sqrt_eq_iff_eq_sq (by norm_num) hv]; constructor <;> intro h <;> linarith
  · rw [abs_lt]; constructor
    · linarith [Real.lt_sqrt_of_sq_lt (show (91.5 : ℝ) ^ 2 < 2 * 4190 by norm_num)]
    · linarith [(Real.sqrt_lt' (show (0 : ℝ) < 92.5 by norm_num)).2 (show (2 * 4190 : ℝ) < 92.5 ^ 2 by norm_num)]

example := hitrost 3 (by norm_num)

/-- Višina, pri kateri je potencialna energija kilograma 4190 J.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#visina
besedilo: »$$\Delta z = \frac{4190}{9{,}81}\,\mathrm{m} \approx 427\,\mathrm{m}.$$« -/
theorem visina (z : ℝ) : (9.81 * z = 4190 ↔ z = 4190 / 9.81) ∧ |4190 / 9.81 - (427 : ℝ)| < 0.5 := by
  refine ⟨?_, by norm_num [abs_lt]⟩
  rw [eq_div_iff (by norm_num), mul_comm]

/-! ## Naprave -/

/-- V grelniku in hladilniku ni tehničnega dela.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#grelnik
besedilo: »grelnik, hladilnik | $\dot Q = \dot m\,\Delta h$« -/
theorem grelnik (g Q m d : ℝ) : Pretok g Q 0 m d ↔ Q = m * d := by rw [pretok, add_zero]

/-- Kompresor in turbina sta toplotno izolirana.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#kompresor
besedilo: »kompresor, turbina | $\dot W_t = \dot m\,\Delta h$« -/
theorem kompresor (g W m d : ℝ) : Pretok g 0 W m d ↔ W = m * d := by rw [pretok, zero_add]

/-- Dušilni ventil: brez toplote in tehničnega dela, m ≠ 0.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#ventil
besedilo: »dušilni ventil | $h_2 = h_1$ |« -/
theorem ventil {g : ℝ} {a b : Tok} (hm : a.m = b.m) (h0 : b.m ≠ 0) (hv : a.v = b.v) (hz : a.z = b.z) (h : Stac g 0 0 (fun _ : Unit => a) (fun _ : Unit => b)) : b.h = a.h := by
  rw [stac1 hm, hv, hz] at h
  have : b.h - a.h = 0 := by refine (mul_eq_zero.1 (?_ : b.m * (b.h - a.h) = 0)).resolve_left h0; linarith
  linarith

/-- Zgled: tlak pade s 6 na 1, prostornina naraste s 1 na 6.
pomozno -/
theorem ventil_zgled : Stac 9.81 0 0 (fun _ : Unit => (⟨2, 5, 6, 1, 3, 0⟩ : Tok)) (fun _ : Unit => ⟨2, 5, 1, 6, 3, 0⟩) := by norm_num [Stac, vnos]
example := ventil (by norm_num) (by norm_num) (by norm_num) (by norm_num) ventil_zgled

/-- Izoliran mešalnik brez dela s poljubno mnogo tokovi; hitrost in višina povsod enaki, masa se ohranja.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#mesalnik
besedilo: »$$\sum_\mathrm{vst}\dot m\,h = \sum_\mathrm{izst}\dot m\,h.$$« -/
theorem mesalnik {α β : Type} [Fintype α] [Fintype β] {g v z : ℝ} {vst : α → Tok} {izst : β → Tok} (hv : ∀ a, (vst a).v = v ∧ (vst a).z = z) (hi : ∀ b, (izst b).v = v ∧ (izst b).z = z)
    (hm : ∑ a, (vst a).m = ∑ b, (izst b).m) (h : Stac g 0 0 vst izst) : ∑ a, (vst a).m * (vst a).h = ∑ b, (izst b).m * (izst b).h := by
  have e : ∀ k : Tok, k.v = v ∧ k.z = z → vnos g k = k.m * k.h + k.m * (v ^ 2 / 2 + g * z) := fun k hk => by rw [vnos_et, Tok.et, hk.1, hk.2]; ring
  rw [Stac, Finset.sum_congr rfl fun a _ => e _ (hv a), Finset.sum_congr rfl fun b _ => e _ (hi b), Finset.sum_add_distrib, Finset.sum_add_distrib, ← Finset.sum_mul, ← Finset.sum_mul, hm] at h
  linarith

example := mesalnik (g := 9.81) (v := 1) (z := 0) (vst := ![⟨2, 80, 0, 0, 1, 0⟩, ⟨3, 20, 0, 0, 1, 0⟩]) (izst := fun _ : Unit => ⟨5, 44, 0, 0, 1, 0⟩)
  (by intro a; fin_cases a <;> exact ⟨rfl, rfl⟩) (fun _ => ⟨rfl, rfl⟩) (by norm_num [Fin.sum_univ_succ]) (by norm_num [Stac, vnos, Fin.sum_univ_succ])

/-- Linearna interpolacija temperature med (2706, 120) in (2769, 150) pri 2 bar. -/
noncomputable def interp (h : ℝ) : ℝ := 120 + (h - 2706) / (2769 - 2706) * (150 - 120)

/-- Para po dušenju (izoliran ventil): entalpija je nad nasičeno, interpolacija da 140 °C, kar je nad vreliščem 120 °C in pod začetnimi 152 °C.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#redukcijski-ventil
besedilo: »Entalpija ostane $2748\,\mathrm{kJ/kg}$, kar je več kot pri nasičeni pari z $2\,\mathrm{bar}$. Za ventilom je zato para pregreta: z linearno interpolacijo dobiš približno $140\,^\circ\mathrm{C}$. Temperatura se zniža s $152$ na $140\,^\circ\mathrm{C}$, vendar je nad vreliščem pri novem tlaku.« -/
theorem redukcijski_ventil {g : ℝ} {a b : Tok} (hm : a.m = b.m) (h0 : b.m ≠ 0) (hv : a.v = b.v) (hz : a.z = b.z) (h : Stac g 0 0 (fun _ : Unit => a) (fun _ : Unit => b)) (h1 : a.h = 2748) :
    b.h = 2748 ∧ 2706 < b.h ∧ b.h < 2769 ∧ interp 2706 = 120 ∧ interp 2769 = 150 ∧ interp b.h = 140 ∧ 120 < interp b.h ∧ interp b.h < 152 := by
  rw [ventil hm h0 hv hz h, h1]; norm_num [interp]

example := redukcijski_ventil (g := 9.81) (a := ⟨1, 2560, 5, 37.6, 0, 0⟩) (b := ⟨1, 2560, 2, 94, 0, 0⟩) rfl (by norm_num) rfl rfl (by norm_num [Stac, vnos]) (by norm_num [Tok.h])

/-! ## Entalpija toka in referenca -/

/-- Funkcija z odvodom c_p, ki je pri referenčni temperaturi 0, je natanko c_p (T − T_ref).
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#entalpija-toka
besedilo: »$$h(T) = c_p\,(T - T_\mathrm{ref}).$$« -/
theorem entalpija_toka (h : ℝ → ℝ) (cp Tr : ℝ) : ((∀ T, HasDerivAt h cp T) ∧ h Tr = 0) ↔ ∀ T, h T = cp * (T - Tr) := by
  constructor
  · rintro ⟨d, h0⟩ T
    have := stalna (f := fun T => h T - cp * T) (fun s => ((d s).sub ((hasDerivAt_id' s).const_mul cp)).congr_deriv (by ring)) T Tr
    linarith
  · intro e
    refine ⟨fun T => ?_, by rw [e]; ring⟩
    rw [show h = fun T => cp * (T - Tr) from funext e]
    exact (((hasDerivAt_id' T).sub_const Tr).const_mul cp).congr_deriv (by ring)

/-- Mase vsake snovi i se ohranjajo; sprememba reference prišteje povsod isto konstanto c i, razlika izstop minus vstop se spremeni za Σ c i (Σ izst − Σ vst) = 0.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#referenca-dokaz
besedilo: »**Dokaz.** Sprememba reference sestavine $i$ prišteje njeni entalpiji povsod isto konstanto $a_i$. Razlika izstop minus vstop se spremeni za $\sum_i a_i(\sum_\mathrm{izst}\dot m_i - \sum_\mathrm{vst}\dot m_i)$. Snovna bilanca vsake sestavine pove, da je oklepaj enak nič. ∎« -/
theorem referenca_dokaz {ι α β : Type} [Fintype ι] [Fintype α] [Fintype β] (mv : α → ι → ℝ) (mi : β → ι → ℝ) (hv : α → ι → ℝ) (hi : β → ι → ℝ) (c : ι → ℝ) (hm : ∀ i, ∑ a, mv a i = ∑ b, mi b i) :
    (∑ b, ∑ i, mi b i * (hi b i + c i) - ∑ a, ∑ i, mv a i * (hv a i + c i)) - (∑ b, ∑ i, mi b i * hi b i - ∑ a, ∑ i, mv a i * hv a i) = ∑ i, c i * (∑ b, mi b i - ∑ a, mv a i) ∧
      (∀ i, ∑ b, mi b i - ∑ a, mv a i = 0) ∧ ∑ b, ∑ i, mi b i * (hi b i + c i) - ∑ a, ∑ i, mv a i * (hv a i + c i) = ∑ b, ∑ i, mi b i * hi b i - ∑ a, ∑ i, mv a i * hv a i := by
  have e : ∀ {γ : Type} [Fintype γ] (m : γ → ι → ℝ), ∑ b, ∑ i, m b i * c i = ∑ i, c i * ∑ b, m b i := fun m => by
    rw [Finset.sum_comm]; exact Finset.sum_congr rfl fun i _ => by rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun b _ => mul_comm _ _
  have k : (∑ b, ∑ i, mi b i * (hi b i + c i) - ∑ a, ∑ i, mv a i * (hv a i + c i)) - (∑ b, ∑ i, mi b i * hi b i - ∑ a, ∑ i, mv a i * hv a i) = ∑ i, c i * (∑ b, mi b i - ∑ a, mv a i) := by
    simp only [mul_add, Finset.sum_add_distrib, e, mul_sub, Finset.sum_sub_distrib]; ring
  have z : ∀ i, ∑ b, mi b i - ∑ a, mv a i = 0 := fun i => by rw [hm i, sub_self]
  refine ⟨k, z, ?_⟩
  simp only [z, mul_zero, Finset.sum_const_zero] at k
  linarith

example := referenca_dokaz (ι := Fin 2) (α := Fin 2) (β := Unit) (![![2, 0], ![1, 4]]) (fun _ => ![3, 4]) (![![80, 0], ![20, 30]]) (fun _ => ![50, 50]) (![5, 7])
  (by intro i; fin_cases i <;> norm_num [Fin.sum_univ_succ])

/-! ## Reakcija v toku -/

/-- Entalpijski tok množinskih tokov n z molskimi entalpijami h (glede na isto snov pri 25 °C) in tvorbenimi entalpijami tv. -/
def entTok {ι : Type} [Fintype ι] (n h tv : ι → ℝ) : ℝ := ∑ i, n i * (h i + tv i)

/-- pomozno -/
theorem reakcija_del {ι : Type} [Fintype ι] {nv ni hv hi tv : ι → ℝ} {ν : ι → ℤ} {ξ : ℝ} (hn : ∀ i, ni i - nv i = ν i * ξ) :
    ∑ i, ni i * tv i - ∑ i, nv i * tv i = ξ * ∑ i, (ν i : ℝ) * tv i ∧ entTok ni hi tv - entTok nv hv tv = ∑ i, ni i * hi i - ∑ i, nv i * hv i + ξ * ∑ i, (ν i : ℝ) * tv i := by
  have a : ∑ i, ni i * tv i - ∑ i, nv i * tv i = ξ * ∑ i, (ν i : ℝ) * tv i := by
    rw [← Finset.sum_sub_distrib, Finset.mul_sum]; exact Finset.sum_congr rfl fun i _ => by rw [← sub_mul, hn i]; ring
  exact ⟨a, by simp only [entTok, mul_add, Finset.sum_add_distrib]; linarith⟩

/-- Zgled: A → 2 B, doseg 40.
pomozno -/
theorem reak_zgled : ∀ i : Fin 2, (![60, 80] : Fin 2 → ℝ) i - (![100, 0] : Fin 2 → ℝ) i = ((![-1, 2] : Fin 2 → ℤ) i : ℝ) * 40 := by intro i; fin_cases i <;> norm_num

/-- Prispevek tvorbenih entalpij k razliki izstop − vstop je doseg krat reakcijska entalpija Σνᵢ Δtv Hᵢ.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#reakcija-izpeljava
besedilo: »Tvorbene entalpije v razliki izstop − vstop zato dajo $\dot\xi\sum_i\nu_i\Delta_\mathrm{tv}H_i = \dot\xi\,\Delta_\mathrm{r}H$« -/
theorem reakcija_izpeljava {ι : Type} [Fintype ι] {nv ni tv : ι → ℝ} {ν : ι → ℤ} {ξ rH : ℝ} (hn : ∀ i, ni i - nv i = ν i * ξ) (hr : rH = ∑ i, (ν i : ℝ) * tv i) :
    ∑ i, ni i * tv i - ∑ i, nv i * tv i = ξ * ∑ i, (ν i : ℝ) * tv i ∧ ξ * ∑ i, (ν i : ℝ) * tv i = ξ * rH :=
  ⟨(reakcija_del (hv := 0) (hi := 0) hn).1, by rw [hr]⟩

example := reakcija_izpeljava (tv := ![-50, -30]) (rH := -10) reak_zgled (by norm_num [Fin.sum_univ_succ])

/-- Stacionarna bilanca z reakcijo: Q + W je razlika entalpijskih tokov s tvorbenimi entalpijami, množine opiše doseg.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#reakcija
besedilo: »$$\dot Q + \dot W_t = \sum_\mathrm{izst}\dot n_i\bar h_i - \sum_\mathrm{vst}\dot n_i\bar h_i + \dot\xi\,\Delta_\mathrm{r}H.$$« -/
theorem reakcija {ι : Type} [Fintype ι] {nv ni hv hi tv : ι → ℝ} {ν : ι → ℤ} {ξ rH Q W : ℝ} (hn : ∀ i, ni i - nv i = ν i * ξ) (hr : rH = ∑ i, (ν i : ℝ) * tv i)
    (h : Q + W = entTok ni hi tv - entTok nv hv tv) : Q + W = ∑ i, ni i * hi i - ∑ i, nv i * hv i + ξ * rH := by rw [h, (reakcija_del hn).2, hr]

example := reakcija (hv := ![0, 0]) (hi := ![1, 2]) (tv := ![-50, -30]) (rH := -10) (Q := -180) (W := 0) reak_zgled (by norm_num [Fin.sum_univ_succ]) (by norm_num [entTok, Fin.sum_univ_succ])

/-- Vstop in izstop pri isti temperaturi (h i je molska entalpija snovi i pri njej), brez dela: Q = ξ · (reakcijska entalpija pri tej temperaturi). Pri 25 °C so h i = 0 in je to ΔrH; pri drugi temperaturi
mora biti negativna reakcijska entalpija pri njej.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#eksotermna
besedilo: »če naj izstopni tok ostane pri isti temperaturi kot vstopni, je $\dot Q$ (brez dela) negativen in reaktor hladimo.« -/
theorem eksotermna {ι : Type} [Fintype ι] {nv ni h tv : ι → ℝ} {ν : ι → ℤ} {ξ Q : ℝ} (hn : ∀ i, ni i - nv i = ν i * ξ) (hξ : 0 < ξ) (hQ : Q + 0 = entTok ni h tv - entTok nv h tv)
    (hr : ∑ i, (ν i : ℝ) * (h i + tv i) < 0) : Q = ξ * ∑ i, (ν i : ℝ) * (h i + tv i) ∧ ((∀ i, h i = 0) → Q = ξ * ∑ i, (ν i : ℝ) * tv i) ∧ Q < 0 := by
  have e : Q = ξ * ∑ i, (ν i : ℝ) * (h i + tv i) := by rw [← (reakcija_del (hv := 0) (hi := 0) hn).1, ← add_zero Q, hQ]; rfl
  exact ⟨e, fun h0 => by rw [e]; simp only [h0, zero_add], by rw [e]; exact mul_neg_of_pos_of_neg hξ hr⟩

example := eksotermna (h := ![0, 0]) (tv := ![-50, -30]) (Q := -400) reak_zgled (by norm_num) (by norm_num [entTok, Fin.sum_univ_succ]) (by norm_num [Fin.sum_univ_succ])

/-- Mešalo 2 kW: s pretokom 1 kg/s je segretje 0,5 K; brez pretoka (sistem brez tokov, E = m c T + konst.) stacionarnega stanja ni in temperatura ves čas narašča.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#mesalo
besedilo: »S pretokom se segreje za $\Delta T = 2/(1 \cdot 4{,}19) \approx 0{,}5\,\mathrm{K}$, ker energijo sproti odnaša tok. Brez pretoka stacionarnega stanja v izolirani posodi ni: akumulacija je $2\,\mathrm{kW}$ in temperatura ves čas narašča. Ista moč, drugačen člen bilance.« -/
theorem mesalo : (∀ d : ℝ, Pretok 9.81 0 2 1 (4.19 * d) ↔ d = 2 / (1 * 4.19)) ∧ |2 / (1 * 4.19) - (0.5 : ℝ)| < 0.05 ∧
    ∀ (E T : ℝ → ℝ) (m e₀ : ℝ), 0 < m → (∀ t, E t = m * 4.19 * T t + e₀) → Bil (α := Empty) (β := Empty) 9.81 E (fun _ => 0) (fun _ => 2) (fun a _ => a.elim) (fun b _ => b.elim) →
      (∀ t, HasDerivAt E 2 t) ∧ StrictMono T := by
  refine ⟨fun d => ?_, by norm_num [abs_lt], fun E T m e₀ hm hE h => ?_⟩
  · rw [pretok, eq_div_iff (by norm_num)]; constructor <;> intro h <;> linarith
  · have k : ∀ s t, E t - E s = 2 * (t - s) := fun s t => by rw [h s t]; norm_num; ring
    refine ⟨fun t => by have := (bil_odvod continuous_const).1 h t; norm_num at this; exact this, fun a b l => ?_⟩
    have := k a b; rw [hE, hE] at this
    have p : 0 < m * 4.19 := by positivity
    refine lt_of_mul_lt_mul_left ?_ p.le
    linarith

example := mesalo.2.2 (fun t => 2 * t) (fun t => 2 / 4.19 * t) 1 0 (by norm_num) (by intro t; norm_num; ring) (by intro s t; norm_num; ring)

/-! ## Primer 1: prenosnik -/

/-- Izoliran prenosnik: topli tok m₁ se ohladi s T₁ na T₂ in odda toplotni tok Φ, hladna voda mh ga prejme in se segreje za d. -/
structure Prenosnik (cp m₁ T₁ T₂ mh d Φ : ℝ) : Prop where
  topli : Pretok 9.81 (-Φ) 0 m₁ (cp * (T₂ - T₁))
  hladni : Pretok 9.81 Φ 0 mh (cp * d)

/-- Obe bilanci toplotnega toka.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#primer-1-obrazec
besedilo: »$\Phi = \dot m_1c_p(T_1 - T_2) = \dot m_hc_p\,\Delta T_h$« -/
theorem primer_1_obrazec {cp m₁ T₁ T₂ mh d Φ : ℝ} (h : Prenosnik cp m₁ T₁ T₂ mh d Φ) : Φ = m₁ * cp * (T₁ - T₂) ∧ m₁ * cp * (T₁ - T₂) = mh * cp * d := by
  have a := pretok.1 h.topli; have b := pretok.1 h.hladni
  constructor <;> linarith

/-- pomozno -/
theorem p1_zgled : Prenosnik 4.19 (1200 / 3600) 80 25 (11000 / 3600) (12 - 6) (1200 / 3600 * 4.19 * 55) := ⟨pretok.2 (by norm_num), pretok.2 (by norm_num)⟩
example := primer_1_obrazec p1_zgled

/-- Preneseni toplotni tok (kW).
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#primer-1-tok
besedilo: »$$\Phi = \frac{1200}{3600} \cdot 4{,}19 \cdot 55\,\mathrm{kW} \approx 76{,}8\,\mathrm{kW}$$« -/
theorem primer_1_tok {mh Φ : ℝ} (h : Prenosnik 4.19 (1200 / 3600) 80 25 mh (12 - 6) Φ) : Φ = 1200 / 3600 * 4.19 * 55 ∧ |Φ - 76.8| < 0.05 := by
  have : Φ = 1200 / 3600 * 4.19 * 55 := by rw [(primer_1_obrazec h).1]; norm_num
  exact ⟨this, by rw [this]; norm_num [abs_lt]⟩

example := primer_1_tok p1_zgled

/-- Hladilna voda v kg/h; pri skupnem c_p > 0 je razmerje tokov obratno razmerju temperaturnih razlik.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#primer-1-voda
besedilo: »$$\dot m_h = 1200 \cdot \frac{55}{6}\,\mathrm{kg/h} = 11\,000\,\mathrm{kg/h}$$« -/
theorem primer_1_voda : (∀ cp m₁ T₁ T₂ mh d Φ : ℝ, 0 < cp → 0 < d → Prenosnik cp m₁ T₁ T₂ mh d Φ → mh = m₁ * ((T₁ - T₂) / d)) ∧
    ∀ mh Φ : ℝ, Prenosnik 4.19 (1200 / 3600) 80 25 mh (12 - 6) Φ → mh * 3600 = 1200 * (55 / 6) ∧ (1200 * (55 / 6) = (11000 : ℝ)) := by
  have k : ∀ cp m₁ T₁ T₂ mh d Φ : ℝ, 0 < cp → 0 < d → Prenosnik cp m₁ T₁ T₂ mh d Φ → mh = m₁ * ((T₁ - T₂) / d) := fun cp m₁ T₁ T₂ mh d Φ hc hd h => by
    rw [← mul_div_assoc, eq_div_iff hd.ne']
    exact mul_left_cancel₀ hc.ne' (by linarith [(primer_1_obrazec h).2])
  exact ⟨k, fun mh Φ h => ⟨by rw [k _ _ _ _ _ _ _ (by norm_num) (by norm_num) h]; norm_num, by norm_num⟩⟩

example := And.intro (primer_1_voda.1 _ _ _ _ _ _ _ (by norm_num) (by norm_num) p1_zgled) (primer_1_voda.2 _ _ p1_zgled)

/-! ## Primer 2: vbrizg pare -/

/-- Vbrizg pare v izoliranem mešalniku: kaša (2000 kg/h) prejme q, para mp ga odda, ko se utekočini in ohladi na 85 °C; suha snov se ohranja. -/
structure Vbrizg (q mp w : ℝ) : Prop where
  kasa : Pretok 9.81 q 0 2000 (4.0 * (85 - 20))
  para : Pretok 9.81 (-q) 0 mp (356.0 - 2724.9)
  suha : w * (2000 + mp) = 2000 * 0.06

/-- pomozno -/
theorem p2 {q mp w : ℝ} (h : Vbrizg q mp w) : q = 520000 ∧ mp = 520000 / 2368.9 ∧ w = 120 / (2000 + 520000 / 2368.9) := by
  have a := pretok.1 h.kasa; have b := pretok.1 h.para; have c := h.suha
  have q0 : q = 520000 := by norm_num at a; linarith
  have m : mp = 520000 / 2368.9 := by rw [q0] at b; norm_num at b ⊢; linarith
  refine ⟨q0, m, ?_⟩
  rw [m] at c; rw [eq_div_iff (by norm_num), c]; norm_num
/-- pomozno -/
theorem p2_zgled : Vbrizg 520000 (520000 / 2368.9) (120 / (2000 + 520000 / 2368.9)) := ⟨pretok.2 (by norm_num), pretok.2 (by norm_num), by norm_num⟩

/-- Splošni enačbi: kar kaša prejme, para odda; suha snov.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#primer-2-obrazec
besedilo: »$\dot m_kc_{p,k}(T_2 - T_1) = \dot m_p(h_p - h_v)$, $w = \dfrac{\dot m_kw_k}{\dot m_k + \dot m_p}$« -/
theorem primer_2_obrazec {q mk ck T₁ T₂ mp hp hv wk w : ℝ} (hk : Pretok 9.81 q 0 mk (ck * (T₂ - T₁))) (h : Pretok 9.81 (-q) 0 mp (hv - hp)) (hs : w * (mk + mp) = mk * wk) (h0 : mk + mp ≠ 0) :
    mk * ck * (T₂ - T₁) = mp * (hp - hv) ∧ w = mk * wk / (mk + mp) := by
  have a := pretok.1 hk; have b := pretok.1 h
  exact ⟨by linarith, by rw [eq_div_iff h0, hs]⟩

example := primer_2_obrazec p2_zgled.kasa p2_zgled.para p2_zgled.suha (by norm_num)

/-- Kilogram pare odda razliko entalpij iz istih tabel.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#primer-2-para-kg
besedilo: »kilogram odda $2724{,}9 - 356{,}0 = 2368{,}9\,\mathrm{kJ}$« -/
theorem primer_2_para_kg {q mp w : ℝ} (h : Vbrizg q mp w) : q / mp = 2724.9 - 356.0 ∧ 2724.9 - 356.0 = (2368.9 : ℝ) := by
  rw [(p2 h).1, (p2 h).2.1]; norm_num

example := primer_2_para_kg p2_zgled

/-- Potreba kaše.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#primer-2-kasa
besedilo: »Kaša potrebuje $2000 \cdot 4{,}0 \cdot 65 = 520\,000\,\mathrm{kJ/h}$.« -/
theorem primer_2_kasa {q mp w : ℝ} (h : Vbrizg q mp w) : q = 2000 * 4.0 * 65 ∧ 2000 * 4.0 * 65 = (520000 : ℝ) := by rw [(p2 h).1]; norm_num

example := primer_2_kasa p2_zgled

/-- Tok pare, na celo zaokrožen: 219,5 ≤ m < 220,5.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#primer-2-para
besedilo: »$$\dot m_p = \frac{520\,000}{2368{,}9}\,\mathrm{kg/h} \approx 220\,\mathrm{kg/h}$$« -/
theorem primer_2_para {q mp w : ℝ} (h : Vbrizg q mp w) : mp = 520000 / 2368.9 ∧ |mp - 220| < 0.5 := by rw [(p2 h).2.1]; norm_num [abs_lt]

example := primer_2_para p2_zgled

/-- Končni delež suhe snovi (natančno in z zaokroženim tokom pare).
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#primer-2-delez
besedilo: »Snovna bilanca suhe snovi: $w = 120/2220 \approx 0{,}054$.« -/
theorem primer_2_delez {q mp w : ℝ} (h : Vbrizg q mp w) : 2000 * 0.06 = (120 : ℝ) ∧ |w - 0.054| < 0.0005 ∧ |120 / 2220 - (0.054 : ℝ)| < 0.0005 := by rw [(p2 h).2.2]; norm_num [abs_lt]

example := primer_2_delez p2_zgled

/-! ## Primer 3: turbina in kondenzator -/

/-- Turbina (J, kg, s): 12 kg/s pare, izstop je zmes 90 % nasičene pare in 10 % vrele vode po masi, ohišje odda 120 kW, višina enaka. -/
structure Turbina (W : ℝ) (a b : Tok) : Prop where
  ma : a.m = 12
  mb : b.m = 12
  ha : a.h = 3214400
  va : a.v = 50
  vb : b.v = 150
  visina : a.z = b.z
  hb : b.h = 0.9 * (191800 + 2392100) + (1 - 0.9) * 191800
  bilanca : Stac 9.81 (-120000) W (fun _ : Unit => a) (fun _ : Unit => b)

/-- pomozno -/
theorem p3 {W : ℝ} {a b : Tok} (h : Turbina W a b) : b.h = 2344690 ∧ W = -10196520 := by
  have e : b.h = 2344690 := by rw [h.hb]; norm_num
  have k := (stac1 (h.ma.trans h.mb.symm)).1 h.bilanca
  rw [h.mb, e, h.ha, h.va, h.vb, h.visina] at k
  exact ⟨e, by norm_num at k; linarith⟩
/-- pomozno -/
theorem p3_zgled : Turbina (-10196520) ⟨12, 3214400, 0, 0, 50, 1⟩ ⟨12, 2344690, 0, 0, 150, 1⟩ := by constructor <;> norm_num [Tok.h, Stac, vnos]

/-- Bilanca turbine in entalpija mokre pare, ki je po masi uteženo povprečje obeh faz.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#primer-3-obrazec
besedilo: »$\dot Q + \dot W_t = \dot m\left[h_2 - h_1 + \dfrac{v_2^2 - v_1^2}{2}\right]$, $h_2 = h' + x\,\Delta h_\mathrm{izp}$« -/
theorem primer_3_obrazec {g Q W x h' d : ℝ} {a b : Tok} (hm : a.m = b.m) (hz : a.z = b.z) (hb : b.h = x * (h' + d) + (1 - x) * h') (h : Stac g Q W (fun _ : Unit => a) (fun _ : Unit => b)) :
    Q + W = b.m * (b.h - a.h + (b.v ^ 2 - a.v ^ 2) / 2) ∧ b.h = h' + x * d := by
  rw [stac1 hm, hz] at h; exact ⟨by linarith, by rw [hb]; ring⟩

example := primer_3_obrazec (p3_zgled.ma.trans p3_zgled.mb.symm) p3_zgled.visina p3_zgled.hb p3_zgled.bilanca

/-- Izstopna entalpija v kJ/kg.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#primer-3-entalpija
besedilo: »$$h_2 = 191{,}8 + 0{,}90 \cdot 2392{,}1 \approx 2344{,}7\,\mathrm{kJ/kg}$$« -/
theorem primer_3_entalpija {W : ℝ} {a b : Tok} (h : Turbina W a b) : b.h / 1000 = 191.8 + 0.9 * 2392.1 ∧ |b.h / 1000 - 2344.7| < 0.05 := by rw [(p3 h).1]; norm_num [abs_lt]

example := primer_3_entalpija p3_zgled

/-- Sprememba entalpije v kJ/kg.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#primer-3-sprememba
besedilo: »Sprememba entalpije: $2344{,}7 - 3214{,}4 = -869{,}7\,\mathrm{kJ/kg}$.« -/
theorem primer_3_sprememba {W : ℝ} {a b : Tok} (h : Turbina W a b) : 2344.7 - 3214.4 = (-869.7 : ℝ) ∧ |(b.h - a.h) / 1000 - -869.7| < 0.05 := by rw [(p3 h).1, h.ha]; norm_num [abs_lt]

example := primer_3_sprememba p3_zgled

/-- Sprememba kinetične energije.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#primer-3-kineticna
besedilo: »Sprememba kinetične energije: $(150^2 - 50^2)/2 = 10\,000\,\mathrm{J/kg}$, torej $+10{,}0\,\mathrm{kJ/kg}$.« -/
theorem primer_3_kineticna {W : ℝ} {a b : Tok} (h : Turbina W a b) : (b.v ^ 2 - a.v ^ 2) / 2 = (150 ^ 2 - 50 ^ 2) / 2 ∧ (150 ^ 2 - 50 ^ 2) / 2 = (10000 : ℝ) ∧ 10000 / 1000 = (10.0 : ℝ) := by
  rw [h.va, h.vb]; norm_num

example := primer_3_kineticna p3_zgled

/-- Desna stran bilance z zaokroženo spremembo entalpije; natančna vrednost je v okviru 1 kW.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#primer-3-desna
besedilo: »$$12{,}0 \cdot (-869{,}7 + 10{,}0)\,\mathrm{kW} \approx -10\,316\,\mathrm{kW}$$« -/
theorem primer_3_desna {W : ℝ} {a b : Tok} (h : Turbina W a b) : |12 * (-869.7 + 10.0) - (-10316 : ℝ)| < 0.5 ∧ |b.m * (b.h - a.h + (b.v ^ 2 - a.v ^ 2) / 2) / 1000 - -10316| < 1 := by
  rw [(p3 h).1, h.mb, h.ha, h.va, h.vb]; norm_num [abs_lt]

example := primer_3_desna p3_zgled

/-- Tehnična moč v kW: lekcijin račun z zaokroženimi vrednostmi in natančna vrednost −10 196,52.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#primer-3-moc
besedilo: »Tehnična moč: $\dot W_t = -10\,316 + 120 = -10\,196\,\mathrm{kW}$. Negativen predznak pomeni, da turbina moč *odda*.« -/
theorem primer_3_moc {W : ℝ} {a b : Tok} (h : Turbina W a b) : -10316 + 120 = (-10196 : ℝ) ∧ W / 1000 = -10196.52 ∧ W < 0 := by rw [(p3 h).2]; norm_num

example := primer_3_moc p3_zgled

/-- Kondenzator (kJ): para 12 kg/s se pri istem tlaku utekočini do vrele vode, hladilna voda mh prejme oddano toploto in se segreje za 10 K. -/
structure Kondenzator (Q mh : ℝ) : Prop where
  para : Pretok 9.81 Q 0 12 (191.8 - (191.8 + 0.9 * 2392.1))
  voda : Pretok 9.81 (-Q) 0 mh (4.19 * 10)

/-- pomozno -/
theorem p3b {Q mh : ℝ} (h : Kondenzator Q mh) : Q = -25834.68 ∧ mh = 25834.68 / 41.9 := by
  have a := pretok.1 h.para; have b := pretok.1 h.voda
  have q : Q = -25834.68 := by norm_num at a ⊢; linarith
  exact ⟨q, by rw [q] at b; norm_num at b ⊢; linarith⟩
/-- pomozno -/
theorem p3b_zgled : Kondenzator (-25834.68) (25834.68 / 41.9) := ⟨pretok.2 (by norm_num), pretok.2 (by norm_num)⟩

/-- Oddana toplota v kondenzatorju.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#primer-3-kondenzator
besedilo: »Kondenzator, meja okoli pare: $\dot Q = 12{,}0 \cdot (191{,}8 - 2344{,}7) \approx -25\,835\,\mathrm{kW}$.« -/
theorem primer_3_kondenzator {Q mh : ℝ} (h : Kondenzator Q mh) : |Q - -25835| < 0.5 ∧ |12 * (191.8 - 2344.7) - (-25835 : ℝ)| < 0.5 := by rw [(p3b h).1]; norm_num [abs_lt]

example := primer_3_kondenzator p3b_zgled

/-- Hladilna voda.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#primer-3-voda
besedilo: »$$\dot m_h = \frac{25\,835}{4{,}19 \cdot 10}\,\mathrm{kg/s} \approx 617\,\mathrm{kg/s}$$« -/
theorem primer_3_voda {Q mh : ℝ} (h : Kondenzator Q mh) : mh = -Q / (4.19 * 10) ∧ |mh - 617| < 0.5 ∧ |25835 / (4.19 * 10) - (617 : ℝ)| < 0.5 := by rw [(p3b h).1, (p3b h).2]; norm_num [abs_lt]

example := primer_3_voda p3b_zgled

/-- Moč v MW, deleža kinetične energije in izgub glede na moč (vsak med 0,9 % in 1,2 %) ter razmerje oddane toplote in moči.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#primer-3-odgovor
besedilo: »gred daje približno $10{,}2\,\mathrm{MW}$; sprememba kinetične energije in toplotne izgube jo zmanjšajo vsaka za približno $1\,\%$. b) Potrebnih je približno $617\,\mathrm{kg/s}$ hladilne vode: v kondenzatorju odteče dvainpolkrat toliko energije, kot je da gred.« -/
theorem primer_3_odgovor {W Q mh : ℝ} {a b : Tok} (h : Turbina W a b) (k : Kondenzator Q mh) :
    |-W / 1000000 - 10.2| < 0.05 ∧ (0.009 < 12 * 10000 / -W ∧ 12 * 10000 / -W < 0.012) ∧ (0.009 < 120000 / -W ∧ 120000 / -W < 0.012) ∧ |mh - 617| < 0.5 ∧ |Q * 1000 / W - 2.5| < 0.05 := by
  rw [(p3 h).2, (p3b k).1, (p3b k).2]; norm_num [abs_lt]

example := primer_3_odgovor p3_zgled p3b_zgled

/-! ## Primer 4: litje aluminija -/

/-- Entalpija aluminija: talina hl in trdnina hs sta linearni s c_p,l in c_p,s, pri tališču Tt se razlikujeta za talilno entalpijo. -/
structure Kovina (cl cs Tt L : ℝ) (hl hs : ℝ → ℝ) : Prop where
  talina : ∀ T, HasDerivAt hl cl T
  trdno : ∀ T, HasDerivAt hs cs T
  taljenje : hl Tt - hs Tt = L

/-- pomozno -/
theorem kov {cl cs Tt L : ℝ} {hl hs : ℝ → ℝ} (k : Kovina cl cs Tt L hl hs) (T₁ T₂ : ℝ) : hl T₁ - hl Tt = cl * (T₁ - Tt) ∧ hs Tt - hs T₂ = cs * (Tt - T₂) := by
  have f : ∀ (h : ℝ → ℝ) (c : ℝ), (∀ T, HasDerivAt h c T) → ∀ a b, h a - h b = c * (a - b) := fun h c hd a b => by
    have := stalna (f := fun T => h T - c * T) (fun s => ((hd s).sub ((hasDerivAt_id' s).const_mul c)).congr_deriv (by ring)) a b
    linarith
  exact ⟨f hl cl k.talina _ _, f hs cs k.trdno _ _⟩

/-- pomozno -/
theorem kov_zgled : Kovina 1.18 1.07 660 397 (fun T => 1.18 * (T - 660) + 397) (fun T => 1.07 * (T - 660)) := by
  refine ⟨fun T => ?_, fun T => ?_, by norm_num⟩
  · exact ((((hasDerivAt_id' T).sub_const 660).const_mul 1.18).add_const 397).congr_deriv (by ring)
  · exact (((hasDerivAt_id' T).sub_const 660).const_mul 1.07).congr_deriv (by ring)

/-- Oddana entalpija po poti skozi tališče in bilanca hladilne vode (q je oddani toplotni tok).
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#primer-4-obrazec
besedilo: »$-\Delta h = c_{p,l}(T_1 - T_t) + \Delta h_\mathrm{tal} + c_{p,s}(T_t - T_2)$, $\dot m_hc_p\,\Delta T_h = -\dot m\,\Delta h$« -/
theorem primer_4_obrazec {cl cs Tt L m mh cp d q T₁ T₂ : ℝ} {hl hs : ℝ → ℝ} (k : Kovina cl cs Tt L hl hs) (h : Pretok 9.81 (-q) 0 m (hs T₂ - hl T₁)) (hv : Pretok 9.81 q 0 mh (cp * d)) :
    -(hs T₂ - hl T₁) = cl * (T₁ - Tt) + L + cs * (Tt - T₂) ∧ mh * cp * d = -m * (hs T₂ - hl T₁) := by
  have a := pretok.1 h; have b := pretok.1 hv
  exact ⟨by linarith [(kov k T₁ T₂).1, (kov k T₁ T₂).2, k.taljenje], by linarith⟩

example := primer_4_obrazec (m := 0.5) (mh := 521.7 / 83.8) (cp := 4.19) (d := 20) (q := 521.7) (T₁ := 700) (T₂ := 100) kov_zgled (pretok.2 (by norm_num)) (pretok.2 (by norm_num))

/-- Hlajenje taline do tališča.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#primer-4-talina
besedilo: »Hlajenje taline: $1{,}18 \cdot 40 = 47{,}2\,\mathrm{kJ/kg}$.« -/
theorem primer_4_talina {hl hs : ℝ → ℝ} (k : Kovina 1.18 1.07 660 397 hl hs) : hl 700 - hl 660 = 1.18 * 40 ∧ 1.18 * 40 = (47.2 : ℝ) := by rw [(kov k 700 0).1]; norm_num

example := primer_4_talina kov_zgled

/-- Hlajenje trdne kovine.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#primer-4-trdno
besedilo: »Hlajenje trdnega: $1{,}07 \cdot 560 = 599{,}2\,\mathrm{kJ/kg}$.« -/
theorem primer_4_trdno {hl hs : ℝ → ℝ} (k : Kovina 1.18 1.07 660 397 hl hs) : hs 660 - hs 100 = 1.07 * 560 ∧ 1.07 * 560 = (599.2 : ℝ) := by rw [(kov k 0 100).2]; norm_num

example := primer_4_trdno kov_zgled

/-- Skupna oddana toplota, toplotni tok, voda in delež strjevanja.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#primer-4-voda
besedilo: »Skupaj $47{,}2 + 397 + 599{,}2 \approx 1043\,\mathrm{kJ/kg}$, toplotni tok $0{,}50 \cdot 1043{,}4 = 521{,}7\,\mathrm{kW}$. Vode je $521{,}7/(4{,}19 \cdot 20) \approx 6{,}2\,\mathrm{kg/s}$. Strjevanje prispeva $397/1043 \approx 38\,\%$; brez njega bi bilo hlajenje močno poddimenzionirano.« -/
theorem primer_4_voda {hl hs : ℝ → ℝ} {q mh : ℝ} (k : Kovina 1.18 1.07 660 397 hl hs) (h : Pretok 9.81 (-q) 0 0.5 (hs 100 - hl 700)) (hv : Pretok 9.81 q 0 mh (4.19 * 20)) :
    (hl 700 - hs 100 = 47.2 + 397 + 599.2 ∧ |47.2 + 397 + 599.2 - (1043 : ℝ)| < 0.5) ∧ (q = 0.5 * 1043.4 ∧ 0.5 * 1043.4 = (521.7 : ℝ)) ∧ (mh = 521.7 / (4.19 * 20) ∧ |mh - 6.2| < 0.05) ∧
      |397 / 1043 - (38 / 100 : ℝ)| < 0.005 ∧ |397 / (hl 700 - hs 100) - 38 / 100| < 0.005 := by
  have a := pretok.1 h; have b := pretok.1 hv
  have e : hl 700 - hs 100 = 1043.4 := by
    have x := (primer_4_talina k); have y := (primer_4_trdno k); have z := k.taljenje
    norm_num at x y ⊢; linarith
  have q0 : q = 521.7 := by norm_num at a e ⊢; linarith
  have m0 : mh = 521.7 / (4.19 * 20) := by rw [q0] at b; norm_num at b ⊢; linarith
  rw [e, q0, m0]; norm_num [abs_lt]

example := primer_4_voda (q := 521.7) (mh := 521.7 / 83.8) kov_zgled (pretok.2 (by norm_num)) (pretok.2 (by norm_num))

/-! ## Pogoste napake in povzetek -/

/-- Brez pretvorbe bi kinetični člen (J/kg) znašal 10 000 namesto 10 in moč turbine bi po predznaku postala prejeta.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#joule
besedilo: »Brez deljenja s $1000$ bi v Primeru 3 kinetični člen znašal $10\,000$ namesto $10$ in bi »požrl« vso moč.« -/
theorem joule : (150 ^ 2 - 50 ^ 2) / 2 = (10000 : ℝ) ∧ (150 ^ 2 - 50 ^ 2) / 2 / 1000 = (10 : ℝ) ∧ 12 * (-869.7 + 10) + 120 < (0 : ℝ) ∧ 0 < 12 * (-869.7 + 10000) + (120 : ℝ) := by norm_num

/-- Mešanje dveh tokov v izoliranem mešalniku: temperatura je povprečje, uteženo z m c_p.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#utezeno
besedilo: »Temperatura zmesi je povprečje, uteženo s produktom $\dot mc_p$« -/
theorem utezeno (m₁ c₁ T₁ m₂ c₂ T₂ T q : ℝ) (h1 : 0 < m₁ * c₁) (h2 : 0 < m₂ * c₂) (a : Pretok 9.81 q 0 m₁ (c₁ * (T - T₁))) (b : Pretok 9.81 (-q) 0 m₂ (c₂ * (T - T₂))) :
    T = (m₁ * c₁ * T₁ + m₂ * c₂ * T₂) / (m₁ * c₁ + m₂ * c₂) := by
  have a := pretok.1 a; have b := pretok.1 b
  rw [eq_div_iff (by linarith)]; linarith

example := utezeno 2 1 80 3 1 20 44 (-72) (by norm_num) (by norm_num) (pretok.2 (by norm_num)) (pretok.2 (by norm_num))

/-- V napravi brez gredi (W = 0) toplotni tok ni m Δu, ampak m Δh; razlika je tlačno delo na izstopu minus na vstopu.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#notranja-namesto
besedilo: »spregleda tlačno delo na vstopu in izstopu. Za stacionaren tok uporabi $\Delta h$« -/
theorem notranja_namesto {g Q : ℝ} {a b : Tok} (hm : a.m = b.m) (hv : a.v = b.v) (hz : a.z = b.z) (h : Stac g Q 0 (fun _ : Unit => a) (fun _ : Unit => b)) :
    Q = b.m * (b.h - a.h) ∧ Q - b.m * (b.u - a.u) = b.m * (b.p * b.V - a.p * a.V) := by
  rw [stac1 hm, hv, hz] at h
  have e : Q = b.m * (b.h - a.h) := by linarith
  exact ⟨e, by rw [e]; simp only [Tok.h]; ring⟩

example := notranja_namesto (g := 10) (Q := 1000) (a := ⟨2, 300, 100, 1, 3, 0⟩) (b := ⟨2, 700, 50, 4, 3, 0⟩) rfl rfl rfl (by norm_num [Stac, vnos])

/-- Stacionarna bilanca pri enakih masnih tokovih; obrat velja tudi.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#bilanca-povzetek
besedilo: »$$\dot Q + \dot W_t = \dot m\left[\Delta h + \frac{\Delta(v^2)}{2} + g\,\Delta z\right]$$« -/
theorem bilanca_povzetek {g Q W m : ℝ} {a b : Tok} (ha : a.m = m) (hb : b.m = m) :
    Stac g Q W (fun _ : Unit => a) (fun _ : Unit => b) ↔ Q + W = m * ((b.h - a.h) + (b.v ^ 2 - a.v ^ 2) / 2 + g * (b.z - a.z)) := by rw [stac1 (ha.trans hb.symm), hb]

example := bilanca_povzetek (g := 10) (Q := 996) (W := 4) (m := 2) (a := ⟨2, 300, 100, 1, 3, 0⟩) (b := ⟨2, 700, 50, 4, 3, 0⟩) rfl rfl

/-- Pri stalnem c_p je razlika entalpij c_p ΔT, neodvisna od referenčne temperature; ob spremenljivem (zveznem) c_p jo da integral.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#entalpija-cp
besedilo: »$$h = c_p(T - T_\mathrm{ref})$$« -/
theorem entalpija_cp : (∀ (h : ℝ → ℝ) (cp Tr : ℝ), (∀ T, h T = cp * (T - Tr)) → ∀ a b, h b - h a = cp * (b - a)) ∧
    ∀ (h cp : ℝ → ℝ) (Tr : ℝ), Continuous cp → (∀ T, HasDerivAt h (cp T) T) → h Tr = 0 → (∀ T, h T = ∫ x in Tr..T, cp x) ∧ ((∀ T, cp T = cp Tr) → ∀ T, h T = cp Tr * (T - Tr)) := by
  refine ⟨fun h cp Tr e a b => by rw [e, e]; ring, fun h cp Tr hc hd h0 => ?_⟩
  have k : ∀ T, h T = ∫ x in Tr..T, cp x := fun T => by rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x _ => hd x) (hc.intervalIntegrable _ _), h0, sub_zero]
  refine ⟨k, fun c T => ?_⟩
  rw [k T, intervalIntegral.integral_congr (g := fun _ => cp Tr) (fun x _ => c x), intervalIntegral.integral_const, smul_eq_mul, mul_comm]

example := And.intro (entalpija_cp.1 (fun T => 4 * (T - 3)) 4 3 (fun _ => rfl) 1 2) ((entalpija_cp.2 (fun T => 4 * (T - 3)) (fun _ => 4) 3 continuous_const
  (fun T => (((hasDerivAt_id' T).sub_const 3).const_mul 4).congr_deriv (by ring)) (by norm_num)).2 (fun _ => rfl))

/-! ## Naloga 1: fermentor -/

/-- Snovi: glukoza, etanol, ogljikov dioksid; stehiometrija C₆H₁₂O₆ → 2 C₂H₅OH + 2 CO₂. -/
def nuF : Fin 3 → ℤ := ![-1, 2, 2]
/-- Atomi C, H, O v glukozi, etanolu in ogljikovem dioksidu. -/
def atF : Fin 3 → Fin 3 → ℤ := ![![6, 12, 6], ![2, 6, 1], ![1, 0, 2]]
/-- Tvorbene entalpije (kJ/mol). -/
noncomputable def tvF : Fin 3 → ℝ := ![-1262.2, -288.3, -393.5]
/-- Reakcijska entalpija iz tvorbenih. -/
noncomputable def rHF : ℝ := ∑ i, (nuF i : ℝ) * tvF i
/-- Doseg v mol/s: 135 kg/h glukoze z molsko maso 180,16 g/mol. -/
noncomputable def xiF : ℝ := 135 / 180.16 * 1000 / 3600

/-- Kontinuirni fermentor v kW: dotok 1000 kg/h se segreje za d (Q₁, W₁), nato pri tej temperaturi reagira z dosegom xiF (Q₂, W₂); skupna toplota Q in moč mešala W. -/
structure Fermentor (d Q W Q₁ W₁ Q₂ W₂ : ℝ) : Prop where
  segrevanje : Pretok 9.81 Q₁ W₁ (1000 / 3600) (3.8 * d)
  reakcija : Q₂ + W₂ = xiF * rHF
  toplota : Q = Q₁ + Q₂
  delo : W = W₁ + W₂

/-- pomozno -/
theorem rHF_v : rHF = -101.4 := by norm_num [rHF, nuF, tvF, Fin.sum_univ_succ]
/-- pomozno -/
theorem ferm {d Q W Q₁ W₁ Q₂ W₂ : ℝ} (h : Fermentor d Q W Q₁ W₁ Q₂ W₂) : Q + W = 1000 / 3600 * (3.8 * d) - 135 / 180.16 * 1000 / 3600 * 101.4 := by
  have a := pretok.1 h.segrevanje; have b := h.reakcija; rw [rHF_v, xiF] at b
  rw [h.toplota, h.delo]; linarith

/-- Reakcijska entalpija; enačba je urejena.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#naloga-1-entalpija
besedilo: »$$\Delta_\mathrm{r}H = 2 \cdot (-288{,}3) + 2 \cdot (-393{,}5) + 1262{,}2 = -101{,}4\,\mathrm{kJ/mol}$$« -/
theorem naloga_1_entalpija : (∀ e, ∑ i, nuF i * atF i e = 0) ∧ rHF = 2 * -288.3 + 2 * -393.5 + 1262.2 ∧ 2 * -288.3 + 2 * -393.5 + 1262.2 = (-101.4 : ℝ) :=
  ⟨by decide, by rw [rHF_v]; norm_num, by norm_num⟩

/-- Doseg in sproščena moč (natančno in z zaokroženim dosegom).
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#naloga-1-doseg
besedilo: »Doseg: $\dot\xi = 135/180{,}16 \approx 0{,}7493\,\mathrm{kmol/h}$. Reakcija sprošča $0{,}7493 \cdot 101\,400/3600 \approx 21{,}11\,\mathrm{kW}$.« -/
theorem naloga_1_doseg : |135 / 180.16 - (0.7493 : ℝ)| < 0.00005 ∧ |0.7493 * 101400 / 3600 - (21.11 : ℝ)| < 0.005 ∧ |-(xiF * rHF) - 21.11| < 0.005 := by
  rw [rHF_v, xiF]; norm_num [abs_lt]

/-- Segrevanje dotoka z 20 na 32 °C.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#naloga-1-segrevanje
besedilo: »Segrevanje porabi $1000 \cdot 3{,}8 \cdot 12/3600 \approx 12{,}67\,\mathrm{kW}$.« -/
theorem naloga_1_segrevanje {Q W Q₁ W₁ Q₂ W₂ : ℝ} (h : Fermentor (32 - 20) Q W Q₁ W₁ Q₂ W₂) : Q₁ + W₁ = 1000 * 3.8 * 12 / 3600 ∧ |1000 * 3.8 * 12 / 3600 - (12.67 : ℝ)| < 0.005 := by
  rw [pretok.1 h.segrevanje]; norm_num [abs_lt]

/-- pomozno -/
theorem n1_zgled : Fermentor (32 - 20) (1000 / 3600 * (3.8 * 12) + xiF * rHF - 2) 2 (1000 / 3600 * (3.8 * 12)) 0 (xiF * rHF - 2) 2 := by
  refine ⟨pretok.2 (by norm_num), by ring, by ring, by norm_num⟩
example := naloga_1_segrevanje n1_zgled

/-- Bilanca: desna stran.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#naloga-1-bilanca
besedilo: »Bilanca $\dot Q + \dot W_t = 12{,}67 - 21{,}11$« -/
theorem naloga_1_bilanca {Q W Q₁ W₁ Q₂ W₂ : ℝ} (h : Fermentor (32 - 20) Q W Q₁ W₁ Q₂ W₂) : |Q + W - (12.67 - 21.11)| < 0.01 := by rw [ferm h]; norm_num [abs_lt]

example := naloga_1_bilanca n1_zgled

/-- Hladilna moč pri mešalu 2 kW.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#naloga-1-hlajenje
besedilo: »$$\dot Q = 12{,}67 - 21{,}11 - 2{,}0 \approx -10{,}4\,\mathrm{kW}$$« -/
theorem naloga_1_hlajenje {Q Q₁ W₁ Q₂ W₂ : ℝ} (h : Fermentor (32 - 20) Q 2 Q₁ W₁ Q₂ W₂) : |Q - -10.4| < 0.05 ∧ |12.67 - 21.11 - 2.0 - (-10.4 : ℝ)| < 0.05 := by
  have : Q = 1000 / 3600 * (3.8 * (32 - 20)) - 135 / 180.16 * 1000 / 3600 * 101.4 - 2 := by linarith [ferm h]
  rw [this]; norm_num [abs_lt]

example := naloga_1_hlajenje n1_zgled

/-- Šaržni fermentor pri stalni temperaturi in tlaku: brez dotoka je (Q + W_mešala) hitrost spremembe entalpije ξΔrH, zato je treba odvajati reakcijsko toploto in moč mešala.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#naloga-1-sarzni
besedilo: »Odvajati je treba reakcijsko toploto in moč mešala: $21{,}11 + 2{,}0 \approx 23{,}1\,\mathrm{kW}$« -/
theorem naloga_1_sarzni (Q : ℝ) (h : Q + 2 = xiF * rHF) : -Q = -(xiF * rHF) + 2 ∧ |-Q - 23.1| < 0.05 ∧ |21.11 + 2.0 - (23.1 : ℝ)| < 0.05 := by
  have : Q = xiF * rHF - 2 := by linarith
  rw [this, rHF_v, xiF]; norm_num [abs_lt]

example := naloga_1_sarzni (xiF * rHF - 2) (by ring)

/-- Brez hlajenja (Q = 0) se dotok segreje za 21,9 K, z 20 na 41,9 °C.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#naloga-1-brez
besedilo: »Brez hlajenja se ves presežek porabi za segrevanje dotoka: $\Delta T = 23{,}11 \cdot 3600/(1000 \cdot 3{,}8) \approx 21{,}9\,\mathrm{K}$, torej približno do $41{,}9\,^\circ\mathrm{C}$« -/
theorem naloga_1_brez {d Q₁ W₁ Q₂ W₂ : ℝ} (h : Fermentor d 0 2 Q₁ W₁ Q₂ W₂) : d = (-(xiF * rHF) + 2) * 3600 / (1000 * 3.8) ∧ |d - 21.9| < 0.05 ∧ |20 + d - 41.9| < 0.05 ∧
    |23.11 * 3600 / (1000 * 3.8) - (21.9 : ℝ)| < 0.05 := by
  have k := ferm h
  have : d = (135 / 180.16 * 1000 / 3600 * 101.4 + 2) * 3600 / (1000 * 3.8) := by rw [eq_div_iff (by norm_num)]; linarith
  refine ⟨by rw [this, rHF_v, xiF]; norm_num, ?_⟩
  rw [this]; norm_num [abs_lt]

/-- pomozno -/
theorem n1b_zgled : Fermentor ((-(xiF * rHF) + 2) * 3600 / (1000 * 3.8)) 0 2 (-(xiF * rHF)) 2 (xiF * rHF) 0 := ⟨pretok.2 (by ring), by ring, by ring, by ring⟩
example := naloga_1_brez n1b_zgled

/-- Povzetek obeh načinov in delež sproščene energije, ki jo prevzame dotok (več kot polovica).
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#naloga-1-odgovor
besedilo: »kontinuirni fermentor potrebuje približno $10\,\mathrm{kW}$ hlajenja, šaržni pri enaki hitrosti reakcije približno $23\,\mathrm{kW}$. Več kot polovico sproščene energije v kontinuirnem prevzame hladen dotok« -/
theorem naloga_1_odgovor {Q Q₁ W₁ Q₂ W₂ Qs : ℝ} (h : Fermentor (32 - 20) Q 2 Q₁ W₁ Q₂ W₂) (hs : Qs + 2 = xiF * rHF) :
    |-Q - 10| < 0.5 ∧ |-Qs - 23| < 0.5 ∧ 1 / 2 < (Q₁ + W₁) / (-(xiF * rHF) + 2) := by
  have a := (abs_lt.1 (naloga_1_hlajenje h).1); have b := abs_lt.1 (naloga_1_sarzni Qs hs).2.1
  refine ⟨by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; constructor <;> linarith, ?_⟩
  rw [(naloga_1_segrevanje h).1, rHF_v, xiF]; norm_num

example := naloga_1_odgovor (Qs := xiF * rHF - 2) n1_zgled (by ring)

/-! ## Naloga 2 -/

/-- Vstopni delček δm z dolžino δl v preseku A pri tlaku p: energija in delo okolice skupaj dasta δm (h + v²/2 + gz).
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#naloga-2-a
besedilo: »Vstopni delček $\delta m$ prinese $\delta m(u + v^2/2 + gz)$. Da vstopi, okolica s silo $pA$ na poti $\delta l$ opravi delo $pA\,\delta l = p\hat V\delta m$. Vsota vsebuje $u + p\hat V = h$« -/
theorem naloga_2_a (g p A l m u V v z : ℝ) (hV : A * l = V * m) :
    p * A * l = p * V * m ∧ m * (u + v ^ 2 / 2 + g * z) + p * A * l = m * ((u + p * V) + v ^ 2 / 2 + g * z) ∧ u + p * V = Tok.h ⟨m, u, p, V, v, z⟩ := by
  have e : p * A * l = p * V * m := by rw [mul_assoc, hV]; ring
  exact ⟨e, by rw [e]; ring, rfl⟩

example := naloga_2_a 9.81 5 2 3 4 7 1.5 1 0 (by norm_num)

/-- Bilanca po deljenju z δt (limita je odvod) za stalne tokove.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#naloga-2-a-bilanca
besedilo: »Po deljenju z $\delta t$ je $\mathrm{d}E/\mathrm{d}t = \dot Q + \dot W_t + \sum_\mathrm{vst}\dot m(h + v^2/2 + gz) - \sum_\mathrm{izst}\dot m(h + v^2/2 + gz)$.« -/
theorem naloga_2_a_bilanca {α β : Type} [Fintype α] [Fintype β] {g Q W : ℝ} {E : ℝ → ℝ} {vst : α → Tok} {izst : β → Tok}
    (h : Bil g E (fun _ => Q) (fun _ => W) (fun a _ => vst a) (fun b _ => izst b)) (t : ℝ) :
    deriv E t = Q + W + ∑ a, (vst a).m * ((vst a).h + (vst a).v ^ 2 / 2 + g * (vst a).z) - ∑ b, (izst b).m * ((izst b).h + (izst b).v ^ 2 / 2 + g * (izst b).z) :=
  by simpa only [vnos_et, Tok.et] using ((bil_odvod (F := E) continuous_const).1 h t).deriv

example := naloga_2_a_bilanca bil_zgled 2

/-- Dušenje z vsemi privzetki lekcije (m ≠ 0).
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#naloga-2-b
besedilo: »Privzetki: stacionarno stanje, en vstop in izstop, $\dot Q = 0$, $\dot W_t = 0$, zanemarljivi spremembi $v^2/2$ in $gz$. Tedaj ostane $0 = \dot m(h_1 - h_2)$ in $h_2 = h_1$.« -/
theorem naloga_2_b {g : ℝ} {E : ℝ → ℝ} {a b : Tok} (h : Bil g E (fun _ => 0) (fun _ => 0) (fun (_ : Unit) _ => a) (fun (_ : Unit) _ => b)) (cE : ∀ t, E t = E 0) (hm : a.m = b.m) (h0 : b.m ≠ 0)
    (hv : a.v ^ 2 / 2 = b.v ^ 2 / 2) (hz : g * a.z = g * b.z) : 0 = b.m * (a.h - b.h) ∧ b.h = a.h := by
  have k := (posledica h hm).1 cE
  have e : 0 = b.m * (a.h - b.h) := by
    have : b.h - a.h + (b.v ^ 2 - a.v ^ 2) / 2 + g * (b.z - a.z) = b.h - a.h := by linarith
    rw [this] at k; linarith
  exact ⟨e, by linarith [(mul_eq_zero.1 e.symm).resolve_left h0]⟩

example := naloga_2_b (g := 9.81) (E := fun _ => 1) (a := ⟨2, 5, 6, 1, 3, 0⟩) (b := ⟨2, 5, 1, 6, 3, 0⟩) (by intro s t; norm_num [vnos]) (fun _ => rfl) rfl (by norm_num) rfl rfl

/-- Pri enaki entalpiji: razlika notranjih energij je razlika produktov pV̂; v splošnem se notranja energija spremeni (protiprimer).
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#naloga-2-c
besedilo: »c) V splošnem ne drži. Iz $h_1 = h_2$ sledi $u_2 - u_1 = p_1\hat V_1 - p_2\hat V_2$; notranja energija ostane enaka le, če je produkt $p\hat V$ pred ventilom in za njim enak.« -/
theorem naloga_2_c : (∀ a b : Tok, a.h = b.h → b.u - a.u = a.p * a.V - b.p * b.V ∧ (b.u = a.u ↔ a.p * a.V = b.p * b.V)) ∧
    ∃ a b : Tok, a.m = b.m ∧ 0 < a.m ∧ a.v = b.v ∧ a.z = b.z ∧ 0 < b.p ∧ b.p < a.p ∧ 0 < a.V ∧ 0 < b.V ∧ Stac 9.81 0 0 (fun _ : Unit => a) (fun _ : Unit => b) ∧ b.u ≠ a.u := by
  refine ⟨fun a b h => ?_, ⟨1, 10, 5, 1, 0, 0⟩, ⟨1, 9, 2, 3, 0, 0⟩, rfl, by norm_num, rfl, rfl, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num [Stac, vnos], by norm_num⟩
  simp only [Tok.h] at h
  exact ⟨by linarith, by constructor <;> intro k <;> linarith⟩

example := naloga_2_c.1 ⟨1, 10, 5, 1, 0, 0⟩ ⟨1, 9, 2, 3, 0, 0⟩ (by norm_num [Tok.h])

/-- Idealni plin: pV̂ = RT/M, entalpija je naraščajoča funkcija H samo temperature. Enakost entalpij pred ventilom in za njim da enako temperaturo, notranjo energijo in produkt pV̂.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#naloga-2-idealni
besedilo: »Za idealni plin je $p\hat V = RT/M$ in $h$ odvisna samo od $T$, zato so $h$, $T$ in $u$ vsi nespremenjeni« -/
theorem naloga_2_idealni {R M : ℝ} {H : ℝ → ℝ} (hH : StrictMono H) {a b : Tok} {Ta Tb : ℝ} (pa : a.p * a.V = R * Ta / M) (pb : b.p * b.V = R * Tb / M) (ha : a.h = H Ta) (hb : b.h = H Tb) (h : b.h = a.h) :
    Tb = Ta ∧ b.u = a.u ∧ b.p * b.V = a.p * a.V := by
  have t : Tb = Ta := hH.injective (by rw [← ha, ← hb, h])
  have e : b.p * b.V = a.p * a.V := by rw [pa, pb, t]
  exact ⟨t, by simp only [Tok.h] at h; linarith, e⟩

example := naloga_2_idealni (R := 8) (M := 4) (H := fun T => 7 * T) (a := ⟨1, 1500, 6, 100, 0, 0⟩) (b := ⟨1, 1500, 1, 600, 0, 0⟩) (Ta := 300) (Tb := 300) (fun _ _ h => by simpa using h)
  (by norm_num) (by norm_num) (by norm_num [Tok.h]) (by norm_num [Tok.h]) (by norm_num [Tok.h])

/-! ## Naloga 3: plinski kotel -/

/-- Molska entalpija plina s povprečno kapaciteto c glede na 25 °C (J/mol). -/
def hb (c T : ℝ) : ℝ := c * (T - 25)
/-- Množine CO₂, H₂O, O₂ in N₂ v dimnih plinih na mol metana. -/
noncomputable def nD : Fin 4 → ℝ := ![1, 2, 0.56, 9.63]
/-- Povprečne molske toplotne kapacitete CO₂, H₂O, O₂ in N₂. -/
def cD : Fin 4 → ℝ := ![40, 34, 30, 29]
/-- Kotel na mol metana (kJ): vstop pri 25 °C z množinami nv in kapacitetami cv, dimni plini pri 180 °C, doseg 1 mol, ΔrH = −802,3. -/
def Kotel {κ : Type} [Fintype κ] (nv cv : κ → ℝ) (Q : ℝ) : Prop := Q = (∑ i, nD i * hb (cD i) 180) / 1000 - (∑ i, nv i * hb (cv i) 25) / 1000 + 1 * -802.3

/-- pomozno -/
theorem kot {κ : Type} [Fintype κ] {nv cv : κ → ℝ} {Q : ℝ} (h : Kotel nv cv Q) : Q = 404.07 * 155 / 1000 - 802.3 := by
  rw [h]; simp only [hb, sub_self, mul_zero, Finset.sum_const_zero]; norm_num [nD, cD, Fin.sum_univ_succ]
/-- pomozno -/
theorem kot_zgled : Kotel (![1, 2.56]) (![36, 30]) (404.07 * 155 / 1000 - 802.3) := by norm_num [Kotel, hb, nD, cD, Fin.sum_univ_succ]

/-- Pri referenci 25 °C je molska entalpija vsakega plina pri vstopni temperaturi 25 °C enaka 0 in prispevek vstopa izgine.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#naloga-3-referenca
besedilo: »Referenca je $25\,^\circ\mathrm{C}$, zato imata plin in zrak na vstopu $\bar h = 0$. Računamo na $1\,\mathrm{mol}$ $\mathrm{CH_4}$.« -/
theorem naloga_3_referenca {κ : Type} [Fintype κ] (nv cv : κ → ℝ) : (∀ c, hb c 25 = 0) ∧ ∑ i, nv i * hb (cv i) 25 = 0 := by simp [hb]

/-- Toplotna kapaciteta dimnih plinov na mol metana.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#naloga-3-kapaciteta
besedilo: »Toplotna kapaciteta dimnih plinov: $1 \cdot 40 + 2 \cdot 34 + 0{,}56 \cdot 30 + 9{,}63 \cdot 29 \approx 404\,\mathrm{J/K}$.« -/
theorem naloga_3_kapaciteta : ∑ i, nD i * cD i = 1 * 40 + 2 * 34 + 0.56 * 30 + 9.63 * 29 ∧ |1 * 40 + 2 * 34 + 0.56 * 30 + 9.63 * 29 - (404 : ℝ)| < 0.5 := by
  norm_num [nD, cD, Fin.sum_univ_succ, abs_lt]

/-- Energija dimnih plinov pri 180 °C.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#naloga-3-plini
besedilo: »Plini odnesejo $0{,}404 \cdot 155 \approx 62{,}6\,\mathrm{kJ}$.« -/
theorem naloga_3_plini : |0.404 * 155 - (62.6 : ℝ)| < 0.05 ∧ |(∑ i, nD i * hb (cD i) 180) / 1000 - 62.6| < 0.05 := by norm_num [nD, cD, hb, Fin.sum_univ_succ, abs_lt]

/-- Oddana toplota na mol metana.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#naloga-3-bilanca
besedilo: »Bilanca (dela ni): $Q = 62{,}6 - 802{,}3 = -739{,}7\,\mathrm{kJ}$ na mol metana; kotel to odda vodi.« -/
theorem naloga_3_bilanca {κ : Type} [Fintype κ] {nv cv : κ → ℝ} {Q : ℝ} (h : Kotel nv cv Q) : 62.6 - 802.3 = (-739.7 : ℝ) ∧ |Q - -739.7| < 0.05 ∧ Q < 0 := by rw [kot h]; norm_num [abs_lt]

example := naloga_3_bilanca kot_zgled

/-- Poraba metana n (mol/s), pri kateri kotel oddaja 30 kW.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#naloga-3-poraba
besedilo: »$$\dot n(\mathrm{CH_4}) = \frac{30{,}0}{739{,}7}\,\mathrm{mol/s} \approx 0{,}0406\,\mathrm{mol/s}$$« -/
theorem naloga_3_poraba {κ : Type} [Fintype κ] {nv cv : κ → ℝ} {Q n : ℝ} (h : Kotel nv cv Q) (hn : n * -Q = 30) : n = 30 / -Q ∧ |n - 0.0406| < 0.00005 ∧ |30 / 739.7 - (0.0406 : ℝ)| < 0.00005 := by
  have q : -Q ≠ 0 := by rw [kot h]; norm_num
  have e : n = 30 / -Q := by rw [eq_div_iff q, hn]
  refine ⟨e, ?_, by norm_num [abs_lt]⟩
  rw [e, kot h]; norm_num [abs_lt]

/-- pomozno -/
theorem por_zgled : 30 / -(404.07 * 155 / 1000 - 802.3) * -(404.07 * 155 / 1000 - 802.3) = (30 : ℝ) := by norm_num
example := naloga_3_poraba kot_zgled por_zgled

/-- Masa metana z M = 16,04 g/mol.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#naloga-3-masa
besedilo: »To je približno $0{,}65\,\mathrm{g/s}$.« -/
theorem naloga_3_masa {κ : Type} [Fintype κ] {nv cv : κ → ℝ} {Q n : ℝ} (h : Kotel nv cv Q) (hn : n * -Q = 30) : |n * 16.04 - 0.65| < 0.005 := by
  rw [(naloga_3_poraba h hn).1, kot h]; norm_num [abs_lt]

example := naloga_3_masa kot_zgled por_zgled

/-- Izkoristek glede na 802,3 kJ/mol.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#naloga-3-izkoristek
besedilo: »Izkoristek: $739{,}7/802{,}3 \approx 0{,}922$.« -/
theorem naloga_3_izkoristek {κ : Type} [Fintype κ] {nv cv : κ → ℝ} {Q : ℝ} (h : Kotel nv cv Q) : |-Q / 802.3 - 0.922| < 0.0005 ∧ |739.7 / 802.3 - (0.922 : ℝ)| < 0.0005 := by rw [kot h]; norm_num [abs_lt]

example := naloga_3_izkoristek kot_zgled

/-- Če se dodatno sprosti izparilna entalpija kondenzirane pare L (na mol metana), izkoristek naraste; 100 % preseže natanko, ko L preseže energijo, ki jo odnesejo plini.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#naloga-3-kondenzacijski
besedilo: »Če se del pare v kotlu utekočini, se sprosti še izparilna entalpija, ki v imenovalcu ni upoštevana. Izkoristek zato lahko preseže $100\,\%$« -/
theorem naloga_3_kondenzacijski (q L : ℝ) (hL : 0 < L) : (802.3 - q) / 802.3 < (802.3 - q + L) / 802.3 ∧ (1 < (802.3 - q + L) / 802.3 ↔ q < L) :=
  ⟨by rw [div_lt_div_iff_of_pos_right (by norm_num)]; linarith, by rw [lt_div_iff₀ (by norm_num)]; constructor <;> intro h <;> linarith⟩

example := naloga_3_kondenzacijski 5 60 (by norm_num)

/-! ## Na sliki in uporaba -/

/-- Vodoravna razdalja od 84 do 2748 kJ/kg krat masni tok; delež uparjanja je med 0,75 in 0,8.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#slika
besedilo: »Vodoravno razdaljo med vstopom in izstopom pomnoži z masnim tokom in dobiš moč: $2664 \cdot 100/3600 \approx 74\,\mathrm{kW}$. Skoraj štiri petine poti so uparjanje« -/
theorem slika (Q : ℝ) (h : Pretok 9.81 Q 0 (100 / 3600) (2748 - 84)) : 2748 - 84 = (2664 : ℝ) ∧ Q = 2664 * 100 / 3600 ∧ Q = 74 ∧ 0.75 < (2748 - 640) / (2664 : ℝ) ∧ (2748 - 640) / (2664 : ℝ) < 4 / 5 := by
  have := pretok.1 h
  refine ⟨by norm_num, ?_, ?_, by norm_num, by norm_num⟩ <;> norm_num at this ⊢ <;> linarith

example := slika 74 (pretok.2 (by norm_num))

/-- Grelnik infuzije: pri dani moči P > 0 je izstopna temperatura T₁ + P/(m c_p) in z večjim pretokom pada.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#infuzija
besedilo: »Ustaljena bilanca $P = \dot mc_p(T_2 - T_1)$ pove, da pri omejeni moči izstopna temperatura z večjim pretokom pada« -/
theorem infuzija {P cp T₁ : ℝ} (hP : 0 < P) (hc : 0 < cp) : (∀ m T₂, 0 < m → Pretok 9.81 P 0 m (cp * (T₂ - T₁)) → P = m * cp * (T₂ - T₁) ∧ T₂ = T₁ + P / (m * cp)) ∧
    ∀ m m' T T', 0 < m → m < m' → Pretok 9.81 P 0 m (cp * (T - T₁)) → Pretok 9.81 P 0 m' (cp * (T' - T₁)) → T' < T := by
  have k : ∀ m T₂, 0 < m → Pretok 9.81 P 0 m (cp * (T₂ - T₁)) → P = m * cp * (T₂ - T₁) ∧ T₂ = T₁ + P / (m * cp) := fun m T₂ hm h => by
    have a := pretok.1 h
    have e : P = m * cp * (T₂ - T₁) := by linarith
    exact ⟨e, by rw [e, mul_div_cancel_left₀ _ (by positivity)]; ring⟩
  refine ⟨k, fun m m' T T' hm l h h' => ?_⟩
  rw [(k m T hm h).2, (k m' T' (hm.trans l) h').2]
  have := div_lt_div_of_pos_left hP (mul_pos hm hc) (mul_lt_mul_of_pos_right l hc)
  linarith

example := (infuzija (P := 12) (cp := 2) (T₁ := 10) (by norm_num) (by norm_num)).2 1 2 16 13 (by norm_num) (by norm_num) (pretok.2 (by norm_num)) (pretok.2 (by norm_num))

/-- Koleno: pretok, pri katerem 150 W ravno zadošča za segretje z 10 na 37 °C (gostota 1 g/mL, 60 s v minuti).
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#koleno
besedilo: »Pri $150\,\mathrm{W}$ se koleno pojavi pri približno $80\,\mathrm{mL/min}$« -/
theorem koleno (x : ℝ) (h : Pretok 9.81 150 0 (x / 60) (4.19 * (37 - 10))) : |x - 80| < 0.5 := by
  have := pretok.1 h
  have e : x = 9000 / 113.13 := by norm_num at this ⊢; linarith
  rw [e]; norm_num [abs_lt]

example := koleno (9000 / 113.13) (pretok.2 (by norm_num))

/-! ## Bolj natančno -/

/-- Polnjenje posode: E = m u, en vstopni tok z entalpijo hv brez kinetične in potencialne energije, brez toplote, dela in iztoka. -/
def Polnjenje (m u : ℝ → ℝ) (dm : ℝ) (k : Tok) : Prop := k.m = dm ∧ k.v = 0 ∧ k.z = 0 ∧ Bil (β := Empty) 9.81 (fun t => m t * u t) (fun _ => 0) (fun _ => 0) (fun (_ : Unit) _ => k) (fun b _ => b.elim)

/-- Bilanca z akumulacijo (stalen masni tok polnjenja).
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#polnjenje
besedilo: »$$\frac{\mathrm{d}(mu)}{\mathrm{d}t} = \dot m\,h_v.$$« -/
theorem polnjenje {m u : ℝ → ℝ} {dm : ℝ} {k : Tok} (h : Polnjenje m u dm k) (t : ℝ) : HasDerivAt (fun t => m t * u t) (dm * k.h) t := by
  obtain ⟨a, b, c, d⟩ := h
  have := energijska_bilanca continuous_const continuous_const (fun _ => continuous_const) (fun b => b.elim) d t
  refine this.congr_deriv ?_
  simp [Tok.et, a, b, c]

/-- pomozno -/
theorem poln_zgled : Polnjenje (fun t => 2 * t) (fun _ => 410) 2 ⟨2, 293, 117, 1, 0, 0⟩ := by
  refine ⟨rfl, rfl, rfl, fun s t => ?_⟩; norm_num [vnos]; ring
example := polnjenje poln_zgled 1

/-- Na začetku prazna posoda (m(0) = 0): po polnjenju je u = h_v; c_V T_k = c_p T_v pri referenci u = 0 pri absolutni ničli.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#polnjenje-integral
besedilo: »Ker je $h_v$ stalna, integracija da $m\,u_k = m\,h_v$, torej $u_k = h_v$. Pri stalnih toplotnih kapacitetah in referenci $u = 0$ pri absolutni ničli je $c_VT_k = c_pT_v$« -/
theorem polnjenje_integral {m u : ℝ → ℝ} {dm cV cp Tk Tv t : ℝ} {k : Tok} (h : Polnjenje m u dm k) (hm : ∀ t, HasDerivAt m dm t) (h0 : m 0 = 0) (ht : m t ≠ 0) :
    m t * u t = m t * k.h ∧ u t = k.h ∧ (u t = cV * Tk → k.h = cp * Tv → cV * Tk = cp * Tv) := by
  have := stalna (f := fun t => m t * u t - k.h * m t) (fun s => ((polnjenje h s).sub ((hm s).const_mul k.h)).congr_deriv (by ring)) t 0
  simp only [h0, zero_mul, mul_zero, sub_zero] at this
  have e : m t * u t = m t * k.h := by linarith
  have f := mul_left_cancel₀ ht e
  exact ⟨e, f, fun a b => by rw [← a, f, b]⟩

example := (polnjenje_integral (cV := 1) (cp := 1.4) (Tk := 410) (Tv := 410 / 1.4) (t := 3) poln_zgled (fun t => by simpa using (hasDerivAt_id' t).const_mul 2) (by norm_num) (by norm_num)).2.2
  (by norm_num) (by norm_num [Tok.h])

/-- Končna temperatura.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#polnjenje-temperatura
besedilo: »$$T_k = \frac{c_p}{c_V}\,T_v.$$« -/
theorem polnjenje_temperatura {m u : ℝ → ℝ} {dm cV cp Tk Tv t : ℝ} {k : Tok} (h : Polnjenje m u dm k) (hm : ∀ t, HasDerivAt m dm t) (h0 : m 0 = 0) (ht : m t ≠ 0) (hV : cV ≠ 0) (hu : u t = cV * Tk)
    (hh : k.h = cp * Tv) : Tk = cp / cV * Tv := by
  have := (polnjenje_integral h hm h0 ht).2.2 hu hh
  field_simp; linarith

example := polnjenje_temperatura (cV := 1) (cp := 1.4) (Tk := 410) (Tv := 410 / 1.4) (t := 3) poln_zgled (fun t => by simpa using (hasDerivAt_id' t).const_mul 2) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num [Tok.h])

/-- Zrak iz cevovoda s 293 K (0 °C je 273 K).
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#polnjenje-zrak
besedilo: »Za zrak ($c_p/c_V \approx 1{,}4$) z $293\,\mathrm{K}$ dobimo približno $410\,\mathrm{K}$, okoli $137\,^\circ\mathrm{C}$« -/
theorem polnjenje_zrak : |1.4 * 293 - (410 : ℝ)| < 0.5 ∧ |1.4 * 293 - 273 - (137 : ℝ)| < 0.5 := by norm_num [abs_lt]

/-- Premešana posoda: bilanca m c T' = m' c (Tv − T) + Q; rešitev se eksponentno približuje Tv + Q/(m' c) s časovno konstanto m/m'.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#premesana-posoda
besedilo: »Posoda s stalno maso $m$ in pretokom $\dot m$ ima bilanco $mc_p\,\mathrm{d}T/\mathrm{d}t = \dot mc_p(T_v - T) + \dot Q$ (tekočina, popolno mešanje). Temperatura se eksponentno približuje vrednosti $T_v + \dot Q/(\dot mc_p)$ s časovno konstanto $m/\dot m$« -/
theorem premesana_posoda {m dm cp Tv Q : ℝ} (hm : 0 < m) (hd : 0 < dm) (hc : 0 < cp) (T : ℝ → ℝ) (h : ∀ t, HasDerivAt (fun s => m * cp * T s) (dm * cp * (Tv - T t) + Q) t) :
    (∀ t, T t = (Tv + Q / (dm * cp)) + (T 0 - (Tv + Q / (dm * cp))) * exp (-t / (m / dm))) ∧ Filter.Tendsto T Filter.atTop (nhds (Tv + Q / (dm * cp))) := by
  have p : m * cp ≠ 0 := (mul_pos hm hc).ne'
  have k : ∀ t, HasDerivAt T ((dm * cp * Tv + Q) / (m * cp) - dm / m * T t) t := fun t => by
    have := (h t).const_mul (m * cp)⁻¹
    simp only [← mul_assoc] at this
    refine (this.congr_deriv (g' := (dm * cp * Tv + Q) / (m * cp) - dm / m * T t) (by field_simp; ring)).congr_of_eventuallyEq (Filter.Eventually.of_forall fun s => ?_)
    field_simp
  have b : (dm * cp * Tv + Q) / (m * cp) / (dm / m) = Tv + Q / (dm * cp) := by field_simp
  have e : ∀ t, T t = (Tv + Q / (dm * cp)) + (T 0 - (Tv + Q / (dm * cp))) * exp (-t / (m / dm)) := fun t => by
    rw [(linearna (by positivity) T).1 k t, b]; congr 3; field_simp
  refine ⟨e, ?_⟩
  rw [show T = _ from funext e]
  have l : Filter.Tendsto (fun t : ℝ => t / (m / dm)) Filter.atTop Filter.atTop := Filter.tendsto_id.atTop_div_const (by positivity)
  have := ((tendsto_exp_neg_atTop_nhds_zero.comp l).const_mul (T 0 - (Tv + Q / (dm * cp)))).const_add (Tv + Q / (dm * cp))
  simpa [neg_div] using this

example := premesana_posoda (m := 2) (dm := 1) (cp := 4) (Tv := 20) (Q := 8) (by norm_num) (by norm_num) (by norm_num) (fun _ => 22) (fun t => by norm_num; exact hasDerivAt_const _ _)

/-- Nestisljiva tekočina z gostoto ρ (V̂ = 1/ρ), brez toplote in tehničnega dela, z nespremenjeno notranjo energijo (brez trenja).
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#bernoulli
besedilo: »Pri stacionarnem toku nestisljive tekočine brez trenja, toplote in tehničnega dela ostane $u$ nespremenjena, zato bilanca preide v $p/\rho + v^2/2 + gz = $ konst« -/
theorem bernoulli {g ρ : ℝ} {a b : Tok} (hm : a.m = b.m) (h0 : b.m ≠ 0) (Va : a.V = 1 / ρ) (Vb : b.V = 1 / ρ) (hu : a.u = b.u) (h : Stac g 0 0 (fun _ : Unit => a) (fun _ : Unit => b)) :
    a.p / ρ + a.v ^ 2 / 2 + g * a.z = b.p / ρ + b.v ^ 2 / 2 + g * b.z := by
  rw [stac1 hm] at h
  have := (mul_eq_zero.1 (by linarith : b.m * (b.h - a.h + (b.v ^ 2 - a.v ^ 2) / 2 + g * (b.z - a.z)) = 0)).resolve_left h0
  simp only [Tok.h, Va, Vb, hu, mul_one_div] at this
  linarith

example := bernoulli (g := 10) (ρ := 2) (a := ⟨1, 3, 16, 1 / 2, 0, 0⟩) (b := ⟨1, 3, 12, 1 / 2, 2, 0⟩) rfl (by norm_num) rfl rfl rfl (by norm_num [Stac, vnos])

/-! ## Preveri se -/

/-- Zrak v izoliranem ventilu: entalpija idealnega plina je funkcija H le temperature, zato se s tlakom ne spremeni.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#kviz-ventil-entalpija
besedilo: »Entalpija idealnega plina je odvisna samo od temperature, iz bilance pa sledi $h_2 = h_1$.« -/
theorem kviz_ventil_entalpija {g : ℝ} {H : ℝ → ℝ} {a b : Tok} {Ta Tb : ℝ} (hm : a.m = b.m) (h0 : b.m ≠ 0) (hv : a.v = b.v) (hz : a.z = b.z) (h : Stac g 0 0 (fun _ : Unit => a) (fun _ : Unit => b))
    (ha : a.h = H Ta) (hb : b.h = H Tb) : b.h = a.h ∧ H Tb = H Ta := by
  have := ventil hm h0 hv hz h
  exact ⟨this, by rw [← ha, ← hb, this]⟩

example := kviz_ventil_entalpija (g := 9.81) (H := fun T => 2 * T + 5) (a := ⟨2, 5, 6, 1, 3, 0⟩) (b := ⟨2, 5, 1, 6, 3, 0⟩) (Ta := 3) (Tb := 3) rfl (by norm_num) rfl rfl
  (by norm_num [Stac, vnos]) (by norm_num [Tok.h]) (by norm_num [Tok.h])

/-- Tlak pade s 6 na 1: temperatura je ista, produkt pV̂ stalen, prostornina šestkrat večja.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#kviz-ventil
besedilo: »Bilanca da $h_2 = h_1$, za idealni plin to pomeni $T_2 = T_1$. Pri stalni temperaturi je $p\hat V$ stalen, zato je prostornina pri šestkrat manjšem tlaku šestkrat večja.« -/
theorem kviz_ventil {g R M : ℝ} {H : ℝ → ℝ} (hH : StrictMono H) {a b : Tok} {Ta Tb : ℝ} (hm : a.m = b.m) (h0 : b.m ≠ 0) (hv : a.v = b.v) (hz : a.z = b.z)
    (h : Stac g 0 0 (fun _ : Unit => a) (fun _ : Unit => b)) (ha : a.h = H Ta) (hb : b.h = H Tb) (pa : a.p * a.V = R * Ta / M) (pb : b.p * b.V = R * Tb / M) (h6 : a.p = 6) (h1 : b.p = 1) :
    b.h = a.h ∧ Tb = Ta ∧ b.p * b.V = a.p * a.V ∧ b.V = 6 * a.V := by
  have e := ventil hm h0 hv hz h
  obtain ⟨t, -, k⟩ := naloga_2_idealni hH pa pb ha hb e
  exact ⟨e, t, k, by rw [h6, h1] at k; linarith⟩

example := kviz_ventil (g := 9.81) (R := 8) (M := 4) (H := fun T => 7 * T) (a := ⟨1, 1500, 6, 100, 0, 0⟩) (b := ⟨1, 1500, 1, 600, 0, 0⟩) (Ta := 300) (Tb := 300) (fun _ _ h => by simpa using h)
  rfl (by norm_num) rfl rfl (by norm_num [Stac, vnos]) (by norm_num [Tok.h]) (by norm_num [Tok.h]) (by norm_num) (by norm_num) rfl rfl

/-- Izoliran mešalnik: tok 2 kg/s z 80 °C in tok 3 kg/s z 20 °C, isti c. -/
structure Mesa (c q T : ℝ) : Prop where
  kapaciteta : 0 < c
  topli : Pretok 9.81 (-q) 0 2 (c * (T - 80))
  hladni : Pretok 9.81 q 0 3 (c * (T - 20))

/-- pomozno -/
theorem mesa {c q T : ℝ} (h : Mesa c q T) : T = 44 := by
  have a := pretok.1 h.topli; have b := pretok.1 h.hladni
  exact mul_left_cancel₀ h.kapaciteta.ne' (by linarith)
/-- pomozno -/
theorem mesa_zgled : Mesa 4.19 (3 * (4.19 * 24)) 44 := ⟨by norm_num, pretok.2 (by norm_num), pretok.2 (by norm_num)⟩

/-- Navadno povprečje 50 ni prava vrednost, prava je bliže 20 °C.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#kviz-mesalnik-50
besedilo: »To je navadno povprečje. Hladnega toka je več, zato je zmes bliže $20\,^\circ\mathrm{C}$.« -/
theorem kviz_mesalnik_50 {c q T : ℝ} (h : Mesa c q T) : (80 + 20) / 2 = (50 : ℝ) ∧ T ≠ 50 ∧ |T - 20| < |T - 80| := by rw [mesa h]; norm_num [abs_of_pos, abs_of_neg]

example := kviz_mesalnik_50 mesa_zgled

/-- Zamenjani uteži dasta 56.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#kviz-mesalnik-56
besedilo: »Uteži si zamenjal: tok $2\,\mathrm{kg/s}$ ima $80\,^\circ\mathrm{C}$, tok $3\,\mathrm{kg/s}$ pa $20\,^\circ\mathrm{C}$.« -/
theorem kviz_mesalnik_56 {c q T : ℝ} (h : Mesa c q T) : (3 * 80 + 2 * 20) / 5 = (56 : ℝ) ∧ T ≠ 56 := by rw [mesa h]; norm_num

example := kviz_mesalnik_56 mesa_zgled

/-- Vsota temperatur 100 ni prava; izstop je med vstopoma.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#kviz-mesalnik-100
besedilo: »Temperatur se ne sešteva. Izstop leži med obema vstopoma.« -/
theorem kviz_mesalnik_100 {c q T : ℝ} (h : Mesa c q T) : 80 + 20 = (100 : ℝ) ∧ T ≠ 100 ∧ 20 < T ∧ T < 80 := by rw [mesa h]; norm_num

example := kviz_mesalnik_100 mesa_zgled

/-- Pravi izid ne glede na c.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#kviz-mesalnik
besedilo: »$T = (2 \cdot 80 + 3 \cdot 20)/5 = 44\,^\circ\mathrm{C}$. $c_p$ se pokrajša.« -/
theorem kviz_mesalnik {c q T : ℝ} (h : Mesa c q T) : T = (2 * 80 + 3 * 20) / 5 ∧ (2 * 80 + 3 * 20) / 5 = (44 : ℝ) := by rw [mesa h]; norm_num

example := kviz_mesalnik mesa_zgled

/-- Zveza za moč gredi iz stacionarne bilance.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#kviz-kompresor-zveza
besedilo: »Zveza $\dot W_t = \dot m\,\Delta h - \dot Q$ je pravilna« -/
theorem kviz_kompresor_zveza {g Q W m d : ℝ} : Pretok g Q W m d ↔ W = m * d - Q := by rw [pretok]; constructor <;> intro h <;> linarith

/-- Pravilni račun s c_p; račun s c_V da 32,3 kW in premajhno moč.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#kviz-kompresor
besedilo: »Za tok potrebujemo $\Delta h = c_p\Delta T$, ne $\Delta u = c_V\Delta T$. Pravilno: $0{,}50 \cdot 1{,}005 \cdot 90 \approx 45{,}2\,\mathrm{kW}$ in $\dot W_t \approx 50{,}2\,\mathrm{kW}$.« -/
theorem kviz_kompresor {W : ℝ} (h : Pretok 9.81 (-5) W 0.5 (1.005 * (110 - 20))) : |0.5 * 1.005 * 90 - (45.2 : ℝ)| < 0.05 ∧ W = 0.5 * 1.005 * 90 + 5 ∧ |W - 50.2| < 0.05 ∧
    |0.5 * 0.718 * 90 - (32.3 : ℝ)| < 0.05 ∧ W ≠ 0.5 * 0.718 * 90 + 5 := by
  have e : W = 0.5 * 1.005 * 90 + 5 := by rw [kviz_kompresor_zveza.1 h]; norm_num
  rw [e]; norm_num [abs_lt]

example := kviz_kompresor (W := 50.225) (pretok.2 (by norm_num))

/-- Energije za 1 kg vode v kJ: dvig za 10 m, pospešitev na 20 m/s, segretje za 1 K (4,19 kJ/(kg K)) in uparjanje (podatek 2256 kJ).
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#kviz-vrstni-red
besedilo: »Po vrsti: približno $0{,}1$; $0{,}2$; $4{,}2$ in $2256\,\mathrm{kJ}$« -/
theorem kviz_vrstni_red : |9.81 * 10 / 1000 - (0.1 : ℝ)| < 0.05 ∧ 20 ^ 2 / 2 / 1000 = (0.2 : ℝ) ∧ |4.19 * 1 - (4.2 : ℝ)| < 0.05 ∧
    (9.81 * 10 / 1000 : ℝ) < 20 ^ 2 / 2 / 1000 ∧ (20 ^ 2 / 2 / 1000 : ℝ) < 4.19 * 1 ∧ (4.19 * 1 : ℝ) < 2256 := by norm_num [abs_lt]

/-- Potrebna moč za 37 °C presega največjih 200 W.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#kviz-infuzija-37
besedilo: »Za $37\,^\circ\mathrm{C}$ bi pri tem pretoku potreboval $2{,}0 \cdot 4{,}19 \cdot 27 \approx 226\,\mathrm{W}$.« -/
theorem kviz_infuzija_37 {P : ℝ} (h : Pretok 9.81 P 0 2 (4.19 * (37 - 10))) : P = 2 * 4.19 * 27 ∧ |P - 226| < 0.5 ∧ 200 < P := by
  have : P = 2 * 4.19 * 27 := by have := pretok.1 h; norm_num at this ⊢; linarith
  rw [this]; norm_num [abs_lt]

example := kviz_infuzija_37 (P := 226.26) (pretok.2 (by norm_num))

/-- pomozno -/
theorem infu {T : ℝ} (h : Pretok 9.81 200 0 2 (4.19 * (T - 10))) : T - 10 = 200 / (2 * 4.19) := by
  have := pretok.1 h; norm_num at this ⊢; linarith
/-- pomozno -/
theorem infu_zgled : Pretok 9.81 200 0 2 (4.19 * ((10 + 200 / 8.38) - 10)) := pretok.2 (by norm_num)

/-- 24 je le segretje, ne izstopna temperatura.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#kviz-infuzija-24
besedilo: »Izračunal si samo segretje $\Delta T \approx 24\,\mathrm{K}$; prišteti je treba začetnih $10\,^\circ\mathrm{C}$.« -/
theorem kviz_infuzija_24 {T : ℝ} (h : Pretok 9.81 200 0 2 (4.19 * (T - 10))) : |(T - 10) - 24| < 0.5 ∧ T = 10 + (T - 10) ∧ ¬ |T - 24| < 0.5 := by
  have e := infu h
  have t : T = 10 + 200 / (2 * 4.19) := by linarith
  rw [t]; norm_num [abs_lt]

example := kviz_infuzija_24 infu_zgled

/-- Izstopna temperatura pri polni moči; pri večjem pretoku je nižja.
trditev: UNI-ULFKKT-OSNINZ/energijske-bilance#kviz-infuzija
besedilo: »$\Delta T = 200/(2{,}0 \cdot 4{,}19) \approx 23{,}9\,\mathrm{K}$, zato $T_2 \approx 33{,}9\,^\circ\mathrm{C}$. Pri večjem pretoku bi bila izstopna temperatura še nižja.« -/
theorem kviz_infuzija {T : ℝ} (h : Pretok 9.81 200 0 2 (4.19 * (T - 10))) : T - 10 = 200 / (2 * 4.19) ∧ |T - 10 - 23.9| < 0.05 ∧ |T - 33.9| < 0.05 ∧
    ∀ m T', 2 < m → Pretok 9.81 200 0 m (4.19 * (T' - 10)) → T' < T := by
  have e := infu h
  have t : T = 10 + 200 / (2 * 4.19) := by linarith
  refine ⟨e, by rw [t]; norm_num [abs_lt], by rw [t]; norm_num [abs_lt], fun m T' hm h' => ?_⟩
  exact (infuzija (by norm_num) (by norm_num)).2 2 m T T' (by norm_num) hm h h'

example := (kviz_infuzija infu_zgled).2.2.2 4 (10 + 200 / 16.76) (by norm_num) (pretok.2 (by norm_num))

end Evklid.Lekcije.UNI_ULFKKT_OSNINZ.EnergijskeBilance
