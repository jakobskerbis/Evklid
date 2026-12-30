/-
vir: content/lessons/UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike.md
sha256: 864a542d79c03a54b41e4cefe3e9089f60857975ed07c8f5aea0cdb0c57d4374
Model: mase v g, prostornine v mL (= cm³), gostote v g/mL, topnosti v g na 100 g topila; enote so izpuščene. Negotovost odčitka Δm pomeni, da je prava vrednost v [odčitek − Δm,
odčitek + Δm]; pri naključnih napakah je »verjetna negotovost« standardni odklon. Topnostno ravnotežje (predpostavka lekcije: brez prenasičenja, soli se ne motita): v mv g vode se pri topnosti S raztopi `topi S mv m` = min(m, S/100·mv) od m g snovi,
ostanek so kristali. Največji izkoristek je največja vrednost po vseh količinah topila, ki pri T₁ raztopijo ves vzorec. Dovoljena napaka, gostota vode, topnosti in tehtnice so podatki
lekcije. »≈« so meje na pol enote zadnjega zapisanega mesta; kjer je zaokroženi vmesni račun točno na polovici, je meja ≤. Pri nekaterih korakih lekcija nadaljuje z zaokroženimi vrednostmi;
takrat sta dokazana zaokroženi račun in odstopanje točne vrednosti.
Ni v Leanu: ravnanje s tehtnico in steklovino, tarirna masa, meniskus in paralaksa, natančnost posod, umerjenost »In« in »Ex«, vzgon zraka, izbira filtracije, koraki in razlogi prekristalizacije,
čistoča in velikost kristalov, stroka, risba, besedila nalog, opisna vprašanja; definiciji topnosti in izkoristka kot sami.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.UNI_ULFKKT_NPRSAK.OsnovneLaboratorijskeTehnike

open MeasureTheory ProbabilityTheory

/-! ## Orodje -/

/-- Raztopljena masa v ravnotežju: v mv g topila pri topnosti S (g na 100 g) od m g snovi. -/
noncomputable def topi (S mv m : ℝ) : ℝ := min m (S / 100 * mv)
/-- Masa kristalov v ravnotežju. -/
noncomputable def krist (S mv m : ℝ) : ℝ := m - topi S mv m
/-- Najmanjša masa topila, ki pri topnosti S raztopi m g snovi. -/
noncomputable def topilo (S m : ℝ) : ℝ := m / S * 100

/-- pomozno -/
theorem krist_nic {S mv m : ℝ} : krist S mv m = 0 ↔ m ≤ S / 100 * mv := by
  unfold krist topi; rw [sub_eq_zero, eq_comm, min_eq_left_iff]

/-- `topilo S m` je res najmanjša masa topila, ki raztopi ves vzorec.
pomozno -/
theorem topilo_min {S m : ℝ} (hS : 0 < S) : IsLeast {mv | krist S mv m = 0} (topilo S m) := by
  constructor
  · show krist S _ m = 0
    rw [krist_nic, topilo]; apply le_of_eq; field_simp
  · intro mv h
    have h : krist S mv m = 0 := h
    rw [krist_nic] at h
    rw [topilo, div_mul_eq_mul_div, div_le_iff₀ hS]; linarith

/-- Ohladitev na manjšo topnost.
pomozno -/
theorem ohladi {S₁ S₂ m : ℝ} (h1 : 0 < S₁) (_h2 : 0 ≤ S₂) (h : S₂ ≤ S₁) (hm : 0 < m) :
    topi S₂ (topilo S₁ m) m = m * (S₂ / S₁) ∧ krist S₂ (topilo S₁ m) m = m * (1 - S₂ / S₁) := by
  have e : S₂ / 100 * topilo S₁ m = m * (S₂ / S₁) := by unfold topilo; field_simp
  have a : topi S₂ (topilo S₁ m) m = m * (S₂ / S₁) := by
    unfold topi; rw [e]; exact min_eq_right (by have := (div_le_one h1).2 h; nlinarith)
  exact ⟨a, by unfold krist; rw [a]; ring⟩

/-- Največji izkoristek po vseh količinah topila, ki pri T₁ raztopijo ves vzorec.
pomozno -/
theorem najvec {S₁ S₂ m : ℝ} (h1 : 0 < S₁) (h2 : 0 ≤ S₂) (h : S₂ ≤ S₁) (hm : 0 < m) :
    IsGreatest {η | ∃ mv, krist S₁ mv m = 0 ∧ η = krist S₂ mv m / m} (1 - S₂ / S₁) := by
  refine ⟨⟨topilo S₁ m, (topilo_min h1).1, ?_⟩, ?_⟩
  · rw [(ohladi h1 h2 h hm).2, mul_div_cancel_left₀ _ hm.ne']
  · rintro η ⟨mv, a, rfl⟩
    have b := (topilo_min h1).2 a
    have c : m * (S₂ / S₁) ≤ topi S₂ mv m := by
      rw [← (ohladi h1 h2 h hm).1]; exact min_le_min_left _ (mul_le_mul_of_nonneg_left b (by positivity))
    rw [div_le_iff₀ hm]; unfold krist; linarith

/-! ## Razlaga: tehtanje in volumen -/

/-- Najmanjša zatehta: pogoj d/m ≤ δ_max je za pozitivne d, m, δ_max enakovreden m ≥ d/δ_max; d/δ_max je najmanjša masa, za katero tehtnica zadošča.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#najmanjsa-zatehta
besedilo: »Potem tehtnica z ločljivostjo $d$ zadošča natanko tedaj, ko je $m \geq \dfrac{d}{\delta_\mathrm{max}}$, saj je $\dfrac{d}{m} \leq \delta_\mathrm{max}$ enakovredno tej neenakosti. Mejo $d/\delta_\mathrm{max}$ imenujemo **najmanjša zatehta**.« -/
theorem najmanjsa_zatehta (d δ : ℝ) (hd : 0 < d) (hδ : 0 < δ) : (∀ m, 0 < m → (d / m ≤ δ ↔ d / δ ≤ m)) ∧ IsLeast {m | 0 < m ∧ d / m ≤ δ} (d / δ) := by
  have k : ∀ m, 0 < m → (d / m ≤ δ ↔ d / δ ≤ m) := fun m hm => by rw [div_le_iff₀ hm, div_le_iff₀ hδ, mul_comm]
  exact ⟨k, ⟨div_pos hd hδ, (k _ (div_pos hd hδ)).2 le_rfl⟩, fun m h => (k m h.1).1 h.2⟩
example := (najmanjsa_zatehta 0.0001 0.001 (by norm_num) (by norm_num)).1 0.2 (by norm_num)
example := najmanjsa_zatehta 0.0001 0.001 (by norm_num) (by norm_num)

/-- Negotovost razlike: med vsemi pravimi vrednostmi v obeh intervalih je največja razlika m + 2Δm, najmanjša m − 2Δm, zato odstopa od m največ za 2Δm.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#negotovost-razlike
besedilo: »Naj bosta $m_1$ in $m_2$ odčitka, vsak z negotovostjo $\Delta m$. Potem je negotovost razlike $m = m_2 - m_1$ največ $2\Delta m$. Dokaz: pravi vrednosti ležita v $[m_2 - \Delta m,\ m_2 + \Delta m]$ in $[m_1 - \Delta m,\ m_1 + \Delta m]$. Največja možna razlika je $(m_2 + \Delta m) - (m_1 - \Delta m) = m + 2\Delta m$, najmanjša $m - 2\Delta m$« -/
theorem negotovost_razlike (m₁ m₂ m D : ℝ) (hD : 0 ≤ D) (hm : m = m₂ - m₁) :
    IsGreatest {r | ∃ x ∈ Set.Icc (m₁ - D) (m₁ + D), ∃ y ∈ Set.Icc (m₂ - D) (m₂ + D), r = y - x} (m + 2 * D) ∧
    IsLeast {r | ∃ x ∈ Set.Icc (m₁ - D) (m₁ + D), ∃ y ∈ Set.Icc (m₂ - D) (m₂ + D), r = y - x} (m - 2 * D) ∧
    (m₂ + D) - (m₁ - D) = m + 2 * D ∧ IsGreatest {e | ∃ x ∈ Set.Icc (m₁ - D) (m₁ + D), ∃ y ∈ Set.Icc (m₂ - D) (m₂ + D), e = |(y - x) - m|} (2 * D) := by
  subst hm
  refine ⟨⟨⟨m₁ - D, ⟨le_rfl, by linarith⟩, m₂ + D, ⟨by linarith, le_rfl⟩, by ring⟩, ?_⟩, ⟨⟨m₁ + D, ⟨by linarith, le_rfl⟩, m₂ - D, ⟨le_rfl, by linarith⟩, by ring⟩, ?_⟩, by ring,
    ⟨⟨m₁ - D, ⟨le_rfl, by linarith⟩, m₂ + D, ⟨by linarith, le_rfl⟩, by rw [show m₂ + D - (m₁ - D) - (m₂ - m₁) = 2 * D by ring, abs_of_nonneg (by linarith)]⟩, ?_⟩⟩
  · rintro r ⟨x, hx, y, hy, rfl⟩; linarith [hx.1, hy.2]
  · rintro r ⟨x, hx, y, hy, rfl⟩; linarith [hx.2, hy.1]
  · rintro r ⟨x, hx, y, hy, rfl⟩; rw [abs_le]; constructor <;> linarith [hx.1, hx.2, hy.1, hy.2]
example := negotovost_razlike 48.1237 58.0989 9.9752 0.0001 (by norm_num) (by norm_num)

/-- Neodvisni standardni normalni spremenljivki na produktnem prostoru.
pomozno -/
theorem neodvisni : MemLp (Prod.fst : ℝ × ℝ → ℝ) 2 ((gaussianReal 0 1).prod (gaussianReal 0 1)) ∧ MemLp (Prod.snd : ℝ × ℝ → ℝ) 2 ((gaussianReal 0 1).prod (gaussianReal 0 1)) ∧
    IndepFun (Prod.fst : ℝ × ℝ → ℝ) Prod.snd ((gaussianReal 0 1).prod (gaussianReal 0 1)) ∧ √(Var[(Prod.fst : ℝ × ℝ → ℝ); (gaussianReal 0 1).prod (gaussianReal 0 1)]) = 1 ∧
    √(Var[(Prod.snd : ℝ × ℝ → ℝ); (gaussianReal 0 1).prod (gaussianReal 0 1)]) = 1 := by
  have a : MemLp (id : ℝ → ℝ) 2 (gaussianReal 0 1) := memLp_id_gaussianReal 2
  have f : MeasurePreserving (Prod.fst : ℝ × ℝ → ℝ) ((gaussianReal 0 1).prod (gaussianReal 0 1)) (gaussianReal 0 1) := measurePreserving_fst
  have g : MeasurePreserving (Prod.snd : ℝ × ℝ → ℝ) ((gaussianReal 0 1).prod (gaussianReal 0 1)) (gaussianReal 0 1) := measurePreserving_snd
  have v1 := variance_map (X := (id : ℝ → ℝ)) (Y := (Prod.fst : ℝ × ℝ → ℝ)) (μ := (gaussianReal 0 1).prod (gaussianReal 0 1)) (by fun_prop) (by fun_prop)
  have v2 := variance_map (X := (id : ℝ → ℝ)) (Y := (Prod.snd : ℝ × ℝ → ℝ)) (μ := (gaussianReal 0 1).prod (gaussianReal 0 1)) (by fun_prop) (by fun_prop)
  rw [f.map_eq, variance_id_gaussianReal] at v1
  rw [g.map_eq, variance_id_gaussianReal] at v2
  refine ⟨a.comp_measurePreserving f, a.comp_measurePreserving g, ?_, ?_, ?_⟩
  · exact indepFun_prod (X := (id : ℝ → ℝ)) (Y := (id : ℝ → ℝ)) measurable_id measurable_id
  · rw [show (Prod.fst : ℝ × ℝ → ℝ) = id ∘ Prod.fst from rfl, ← v1]; simp
  · rw [show (Prod.snd : ℝ × ℝ → ℝ) = id ∘ Prod.snd from rfl, ← v2]; simp

/-- Neodvisni napaki X, Y s standardnim odklonom Δm > 0 (verjetna negotovost odčitka): standardni odklon razlike je √2·Δm, manj kot 2Δm.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#neodvisni-napaki
besedilo: »Če sta napaki naključni in neodvisni, je verjetna negotovost manjša, $\sqrt{2}\,\Delta m$« -/
theorem neodvisni_napaki {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P] (X Y : Ω → ℝ) (hX : MemLp X 2 P) (hY : MemLp Y 2 P) (h : IndepFun X Y P) (D : ℝ)
    (hD : 0 < D) (h1 : √(Var[X; P]) = D) (h2 : √(Var[Y; P]) = D) : √(Var[Y - X; P]) = √2 * D ∧ √2 * D < 2 * D := by
  have a : Var[X; P] = D ^ 2 := by rw [← h1, Real.sq_sqrt (variance_nonneg _ _)]
  have b : Var[Y; P] = D ^ 2 := by rw [← h2, Real.sq_sqrt (variance_nonneg _ _)]
  constructor
  · rw [variance_sub hY hX, h.symm.covariance_eq_zero hY hX, a, b, show D ^ 2 - 2 * 0 + D ^ 2 = 2 * D ^ 2 by ring, Real.sqrt_mul (by norm_num), Real.sqrt_sq hD.le]
  · have : √2 < 2 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
    exact mul_lt_mul_of_pos_right this hD
example := neodvisni_napaki _ _ _ neodvisni.1 neodvisni.2.1 neodvisni.2.2.1 1 one_pos neodvisni.2.2.2.1 neodvisni.2.2.2.2

/-- Umerjanje: V = m/ρ; pri ρ = 0,9982 g/mL je številska vrednost prostornine za okoli 0,2 % večja od mase, dovoljena napaka 0,02 mL pri 10 mL pa je prav tako 0,2 %.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#umerjanje
besedilo: »Potem je izliti volumen $V = \dfrac{m}{\rho(T)}$. Ker je $\rho(20\,^\circ\mathrm{C}) = 0{,}9982\,\mathrm{g/mL}$, je volumen v mililitrih za okoli $0{,}2\,\%$ večji od mase v gramih. To je toliko kot dovoljena napaka polnilne pipete za $10\,\mathrm{mL}$ razreda A ($\pm 0{,}02\,\mathrm{mL}$)« -/
theorem umerjanje (m V ρ : ℝ) (hρ : 0 < ρ) (h : ρ = m / V) (hV : 0 < V) : V = m / ρ ∧ (ρ = 0.9982 → |(V / m - 1) * 100 - 0.2| < 0.05) ∧ (0.02 / 10 * 100 : ℝ) = 0.2 := by
  have hm : m = ρ * V := by rw [h]; field_simp
  refine ⟨by rw [hm]; field_simp, fun e => ?_, by norm_num⟩
  have : V / m = 1 / 0.9982 := by rw [hm, e, div_mul_cancel_right₀ hV.ne', one_div]
  rw [this]; norm_num [abs_lt]
example := (umerjanje 9.982 10 0.9982 (by norm_num) (by norm_num) (by norm_num)).2.1 rfl

/-! ## Razlaga: topnost in izkoristek -/

/-- Topnosti: KNO₃ od 31,6 na 169, NaCl od 35,9 na 39,2 g na 100 g vode; ohlajanje nasičene raztopine izloči velik delež KNO₃ (nad 80 %), NaCl pa manj kot 9 %.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#topnost-primerjava
besedilo: »Topnost kalijevega nitrata naraste od $31{,}6\,\mathrm{g}$ na $100\,\mathrm{g}$ vode pri $20\,^\circ\mathrm{C}$ na $169\,\mathrm{g}$ pri $80\,^\circ\mathrm{C}$. Topnost natrijevega klorida pa je pri $20\,^\circ\mathrm{C}$ $35{,}9\,\mathrm{g}$ in pri $100\,^\circ\mathrm{C}$ le $39{,}2\,\mathrm{g}$« -/
theorem topnost_primerjava (m : ℝ) (hm : 0 < m) : (31.6 : ℝ) < 169 ∧ (35.9 : ℝ) < 39.2 ∧ 0.8 * m < krist 31.6 (topilo 169 m) m ∧ krist 35.9 (topilo 39.2 m) m < 0.09 * m := by
  rw [(ohladi (by norm_num) (by norm_num) (by norm_num) hm).2, (ohladi (by norm_num) (by norm_num) (by norm_num) hm).2]
  refine ⟨by norm_num, by norm_num, ?_, ?_⟩ <;> nlinarith
example := topnost_primerjava 45 (by norm_num)

/-- Izrek o največjem izkoristku: med vsemi količinami topila, ki pri T₁ raztopijo ves vzorec (masa m₀, topnosti S₁ ≥ S₂ ≥ 0, S₁ > 0), je največji izkoristek 1 − S₂/S₁.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#najvecji-izkoristek
besedilo: »$$\eta_\mathrm{max} = 1 - \frac{S(T_2)}{S(T_1)}.$$« -/
theorem najvecji_izkoristek (S₁ S₂ m₀ : ℝ) (h1 : 0 < S₁) (h2 : 0 ≤ S₂) (h : S₂ ≤ S₁) (hm : 0 < m₀) :
    IsGreatest {η | ∃ mv, krist S₁ mv m₀ = 0 ∧ η = krist S₂ mv m₀ / m₀} (1 - S₂ / S₁) := najvec h1 h2 h hm
example := najvecji_izkoristek 169 31.6 45 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Izpeljava: najmanjša masa topila, raztopljeni ostanek pri T₂, kristali, izkoristek (neodvisen od m₀) in obe številski vrednosti.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#izpeljava-izkoristka
besedilo: »najmanjša masa topila je $m_\mathrm{v} = \dfrac{m_0}{S(T_1)} \cdot 100\,\mathrm{g}$. Pri $T_2$ ostane raztopljeno $\dfrac{S(T_2)}{100\,\mathrm{g}} \cdot m_\mathrm{v} = m_0\dfrac{S(T_2)}{S(T_1)}$. Izkristalizira razlika $m_0\left(1 - \dfrac{S(T_2)}{S(T_1)}\right)$; delimo z $m_0$. Izkoristek ni odvisen od mase vzorca, le od razmerja topnosti: za $\mathrm{KNO_3}$ med $80$ in $20\,^\circ\mathrm{C}$ je $1 - \dfrac{31{,}6}{169} \approx 0{,}81$, za $\mathrm{NaCl}$ med $100$ in $20\,^\circ\mathrm{C}$ le $1 - \dfrac{35{,}9}{39{,}2} \approx 0{,}084$« -/
theorem izpeljava_izkoristka (S₁ S₂ m₀ : ℝ) (h1 : 0 < S₁) (h2 : 0 ≤ S₂) (h : S₂ ≤ S₁) (hm : 0 < m₀) :
    IsLeast {mv | krist S₁ mv m₀ = 0} (m₀ / S₁ * 100) ∧ topi S₂ (m₀ / S₁ * 100) m₀ = S₂ / 100 * (m₀ / S₁ * 100) ∧ topi S₂ (m₀ / S₁ * 100) m₀ = m₀ * (S₂ / S₁) ∧
    krist S₂ (m₀ / S₁ * 100) m₀ = m₀ * (1 - S₂ / S₁) ∧ krist S₂ (m₀ / S₁ * 100) m₀ / m₀ = 1 - S₂ / S₁ ∧ |1 - 31.6 / 169 - 0.81| < (0.005 : ℝ) ∧ |1 - 35.9 / 39.2 - 0.084| < (0.0005 : ℝ) := by
  obtain ⟨a, b⟩ := ohladi h1 h2 h hm
  refine ⟨topilo_min h1, ?_, a, b, ?_, by norm_num [abs_lt], by norm_num [abs_lt]⟩
  · refine Eq.trans a ?_; field_simp
  · rw [show krist S₂ (m₀ / S₁ * 100) m₀ = _ from b]; field_simp
example := izpeljava_izkoristka 169 31.6 45 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Nečistoča z maso mn in topnostjo Sn(T₂) ostane raztopljena natanko tedaj, ko je mn ≤ Sn/100·mv.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#necistoca
besedilo: »Nečistoča z maso $m_\mathrm{n}$ in topnostjo $S_\mathrm{n}$ ostane v matičnici, če je $m_\mathrm{n} \leq \dfrac{S_\mathrm{n}(T_2)}{100\,\mathrm{g}} \cdot m_\mathrm{v}$.« -/
theorem necistoca (mn Sn mv : ℝ) : krist Sn mv mn = 0 ↔ mn ≤ Sn / 100 * mv := krist_nic

/-- Preveč topila: več topila nikoli ne da več kristalov; če ga je m₀·100/S₂ ali več, kristalov sploh ni.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#prevec-topila
besedilo: »Ob ohlajanju raztopina sploh ne postane nasičena ali pa le malo. Kristalizira malo snovi, večina ostane v matičnici« -/
theorem prevec_topila (S₂ m₀ : ℝ) (h2 : 0 < S₂) : (∀ a b, a ≤ b → krist S₂ b m₀ ≤ krist S₂ a m₀) ∧ ∀ b, topilo S₂ m₀ ≤ b → krist S₂ b m₀ = 0 := by
  refine ⟨fun a b h => ?_, fun b h => ?_⟩
  · have := min_le_min_left m₀ (mul_le_mul_of_nonneg_left h (by positivity : 0 ≤ S₂ / 100))
    unfold krist topi; linarith
  · rw [krist_nic]
    have := krist_nic.1 (topilo_min (m := m₀) h2).1
    exact this.trans (mul_le_mul_of_nonneg_left h (by positivity))
example := (prevec_topila 31.6 45 (by norm_num)).1 26.6 31.9 (by norm_num)
example := (prevec_topila 31.6 45 (by norm_num)).2 200 (by norm_num [topilo])

/-! ## Rešeni primeri -/

/-- Relativna negotovost v odstotkih; pri ločljivosti Δm je pod mejo p % natanko tedaj, ko je masa vsaj 100·Δm/p.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#primer1-obrazec
besedilo: »Relativna negotovost $= \dfrac{\Delta m}{m} \cdot 100\,\%$, kjer je $\Delta m$ zadnja decimalka tehtnice« -/
theorem primer1_obrazec (D m p : ℝ) (hm : 0 < m) (hp : 0 < p) : D / m * 100 ≤ p ↔ 100 * D / p ≤ m := by
  rw [div_mul_eq_mul_div, div_le_iff₀ hm, div_le_iff₀ hp]; constructor <;> intro h <;> linarith
example := primer1_obrazec 0.01 3 1 (by norm_num) (by norm_num)

/-- Primer 1, korak 1: kuhinjska tehtnica pri 3 g presega dovoljeni 1 %.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#primer1-kuhinjska
besedilo: »Kuhinjska: $\dfrac{1}{3} \cdot 100\,\% \approx 33\,\%$. Veliko preveč.« -/
theorem primer1_kuhinjska : |1 / 3 * 100 - 33| < (0.5 : ℝ) ∧ (1 : ℝ) < 1 / 3 * 100 := by norm_num [abs_lt]
/-- Primer 1, korak 2.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#primer1-groba
besedilo: »$\dfrac{0{,}01}{3} \cdot 100\,\% \approx 0{,}33\,\%$. Manj kot $1\,\%$.« -/
theorem primer1_groba : |0.01 / 3 * 100 - 0.33| < (0.005 : ℝ) ∧ (0.01 / 3 * 100 : ℝ) < 1 := by norm_num [abs_lt]
/-- Primer 1, korak 3.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#primer1-analitska
besedilo: »Analitska: $\dfrac{0{,}0001}{3} \cdot 100\,\% \approx 0{,}0033\,\%$. Natančnejša, kot je treba« -/
theorem primer1_analitska : |0.0001 / 3 * 100 - 0.0033| < (0.00005 : ℝ) ∧ (0.0001 / 3 * 100 : ℝ) < 0.01 / 3 * 100 ∧ (0.0001 / 3 * 100 : ℝ) < 1 := by norm_num [abs_lt]
/-- Primer 1, odgovor: od treh tehtnic sta pod 1 % groba in analitska; groba je med njima tista z večjo ločljivostjo d (najmanj natančna, ki še zadošča).
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#primer1-odgovor
besedilo: »zadošča tehtnica za grobo tehtanje z relativno negotovostjo okoli $0{,}33\,\%$.« -/
theorem primer1_odgovor : IsGreatest {d | d ∈ ({1, 0.01, 0.0001} : Set ℝ) ∧ d / 3 * 100 ≤ 1} 0.01 ∧ |0.01 / 3 * 100 - 0.33| < (0.005 : ℝ) := by
  refine ⟨⟨⟨by simp, by norm_num⟩, ?_⟩, by norm_num [abs_lt]⟩
  rintro d ⟨rfl | rfl | rfl, h⟩
  · exfalso; norm_num at h
  · exact le_rfl
  · norm_num

/-- Primer 2, obrazca: masa izlite vode iz tehtanja in prostornina iz gostote.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#primer2-obrazca
besedilo: »$m = m_2 - m_1$, $\quad V = \dfrac{m}{\rho}$« -/
theorem primer2_obrazca (m₁ m₂ m V ρ : ℝ) (hρ : 0 < ρ) (h1 : m₁ + m = m₂) (h2 : ρ * V = m) : m = m₂ - m₁ ∧ V = m / ρ :=
  ⟨by linarith, by rw [← h2]; field_simp⟩
example := primer2_obrazca 48.1237 58.1057 9.982 10 0.9982 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 2, korak 1.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#primer2-masa
besedilo: »Masa vode je razlika obeh tehtanj: $58{,}0989 - 48{,}1237 = 9{,}9752$, torej $m = 9{,}9752\,\mathrm{g}$.« -/
theorem primer2_masa (m : ℝ) : 48.1237 + m = 58.0989 ↔ m = 58.0989 - 48.1237 ∧ m = 9.9752 := by
  constructor
  · intro h; constructor <;> linarith
  · intro h; linarith [h.2]

/-- pomozno -/
theorem pip (V : ℝ) (h : 0.9982 * V = 58.0989 - 48.1237) : V = 9.9752 / 0.9982 := by linarith

/-- Primer 2, korak 2; račun z gostoto 1 g/mL bi dal 9,9752 mL.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#primer2-volumen
besedilo: »Volumen dobimo iz gostote. Gostota ni točno $1\,\mathrm{g/mL}$, zato delimo: $V = \dfrac{9{,}9752\,\mathrm{g}}{0{,}9982\,\mathrm{g/mL}} \approx 9{,}993\,\mathrm{mL}$.« -/
theorem primer2_volumen (V : ℝ) (h : 0.9982 * V = 58.0989 - 48.1237) : V = 9.9752 / 0.9982 ∧ |V - 9.993| < 0.0005 ∧ V ≠ 9.9752 := by
  rw [pip V h]; exact ⟨rfl, by norm_num [abs_lt], by norm_num⟩
example := primer2_volumen (9.9752 / 0.9982) (by norm_num)

/-- Primer 2, korak 3: odstopanje v mL in v odstotkih nazivnega volumna.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#primer2-odstopanje
besedilo: »Odstopanje od nazivnega volumna je $0{,}007\,\mathrm{mL}$, kar je manj kot $0{,}1\,\%$.« -/
theorem primer2_odstopanje (V : ℝ) (h : 0.9982 * V = 58.0989 - 48.1237) : |(10 - V) - 0.007| < 0.0005 ∧ |10 - V| / 10 * 100 < 0.1 := by
  rw [pip V h]; norm_num [abs_lt]
example := primer2_odstopanje (9.9752 / 0.9982) (by norm_num)

/-- Primer 2, odgovor: odstopanje je znotraj dovoljenih ±0,02 mL (razred A).
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#primer2-odgovor
besedilo: »pipeta izlije $9{,}993\,\mathrm{mL}$ in je ustrezna.« -/
theorem primer2_odgovor (V : ℝ) (h : 0.9982 * V = 58.0989 - 48.1237) : |V - 9.993| < 0.0005 ∧ |V - 10| ≤ 0.02 := by
  rw [pip V h]; norm_num [abs_lt, abs_le]
example := primer2_odgovor (9.9752 / 0.9982) (by norm_num)

/-- Primer 3, obrazci za vsako maso m KNO₃: najmanjša voda pri 80 °C, raztopljeni ostanek pri 20 °C in izkoristek v odstotkih.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#primer3-obrazci
besedilo: »Masa vode: $m_\mathrm{v} = \dfrac{m(\mathrm{KNO_3})}{169} \cdot 100\,\mathrm{g}$; ostane raztopljeno: $\dfrac{31{,}6}{100} \cdot m_\mathrm{v}$; izkoristek $= \dfrac{m_\mathrm{kristalov}}{45\,\mathrm{g}} \cdot 100\,\%$« -/
theorem primer3_obrazci (m : ℝ) (hm : 0 < m) : IsLeast {mv | krist 169 mv m = 0} (m / 169 * 100) ∧ topi 31.6 (m / 169 * 100) m = 31.6 / 100 * (m / 169 * 100) ∧
    krist 31.6 (m / 169 * 100) m / m * 100 = (m - 31.6 / 100 * (m / 169 * 100)) / m * 100 := by
  have k := (izpeljava_izkoristka 169 31.6 m (by norm_num) (by norm_num) (by norm_num) hm).2.1
  exact ⟨topilo_min (by norm_num), k, by unfold krist; rw [k]⟩
example := primer3_obrazci 45 (by norm_num)

/-- pomozno -/
theorem v45 : topilo 169 45 = 45 / 169 * 100 := rfl
/-- pomozno -/
theorem t45 : topi 31.6 (topilo 169 45) 45 = 31.6 / 100 * (45 / 169 * 100) := by rw [v45, topi, min_eq_right (by norm_num)]
/-- pomozno -/
theorem k45 : krist 31.6 (topilo 169 45) 45 = 45 - 31.6 / 100 * (45 / 169 * 100) := by rw [krist, t45]

/-- Primer 3, korak 1.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#primer3-voda
besedilo: »Najmanj vode raztopi ves nitrat pri $80\,^\circ\mathrm{C}$: $m_\mathrm{v} = \dfrac{45}{169} \cdot 100\,\mathrm{g} \approx 26{,}6\,\mathrm{g}$.« -/
theorem primer3_voda : IsLeast {mv | krist 169 mv 45 = 0} (45 / 169 * 100) ∧ |45 / 169 * 100 - 26.6| < (0.05 : ℝ) := ⟨topilo_min (by norm_num), by norm_num [abs_lt]⟩

/-- Primer 3, korak 2: zaokroženi račun in točni ostanek.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#primer3-ostanek
besedilo: »Pri $20\,^\circ\mathrm{C}$ ostane raztopljeno: $0{,}316 \cdot 26{,}6 \approx 8{,}4$, torej $8{,}4\,\mathrm{g}$ $\mathrm{KNO_3}$.« -/
theorem primer3_ostanek : |0.316 * 26.6 - 8.4| < (0.05 : ℝ) ∧ |topi 31.6 (topilo 169 45) 45 - 8.4| < 0.05 := by rw [t45]; norm_num [abs_lt]

/-- Primer 3, korak 3: zaokroženi račun in točna masa kristalov.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#primer3-kristali
besedilo: »Izkristalizira: $45 - 8{,}4 = 36{,}6$, torej $36{,}6\,\mathrm{g}$.« -/
theorem primer3_kristali : (45 - 8.4 : ℝ) = 36.6 ∧ |krist 31.6 (topilo 169 45) 45 - 36.6| < 0.05 := by rw [k45]; norm_num [abs_lt]

/-- Primer 3, korak 4: izkoristek iz mase kristalov in iz izreka o največjem izkoristku.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#primer3-izkoristek
besedilo: »Izkoristek: $\dfrac{36{,}6}{45} \cdot 100\,\% \approx 81\,\%$. Isto da izrek o največjem izkoristku: $1 - \dfrac{31{,}6}{169} \approx 0{,}81$.« -/
theorem primer3_izkoristek : |36.6 / 45 * 100 - 81| < (0.5 : ℝ) ∧ krist 31.6 (topilo 169 45) 45 / 45 = 1 - 31.6 / 169 ∧ |1 - 31.6 / 169 - 0.81| < (0.005 : ℝ) := by
  rw [k45]; norm_num [abs_lt]

/-- Primer 3, korak 5: NaCl v točni najmanjši količini vode; 5 g ostane raztopljenih, meja dopustne mase je približno 9,6 g.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#primer3-nacl
besedilo: »raztopi do $0{,}359 \cdot 26{,}63 \approx 9{,}6\,\mathrm{g}$ $\mathrm{NaCl}$. Imamo ga le $5\,\mathrm{g}$, zato ostane raztopljen v matičnici. To je tudi odgovor na obratno vprašanje: vzorec sme vsebovati največ okoli $9{,}6\,\mathrm{g}$ $\mathrm{NaCl}$.« -/
theorem primer3_nacl : |0.359 * 26.63 - 9.6| < (0.05 : ℝ) ∧ krist 35.9 (topilo 169 45) 5 = 0 ∧ ∃ M, IsGreatest {mn | krist 35.9 (topilo 169 45) mn = 0} M ∧ |M - 9.6| < 0.05 := by
  refine ⟨by norm_num [abs_lt], by rw [krist_nic, v45]; norm_num, 35.9 / 100 * topilo 169 45, ⟨krist_nic.2 le_rfl, fun x h => krist_nic.1 h⟩, by rw [v45]; norm_num [abs_lt]⟩

/-- pomozno -/
theorem k54 : krist 31.6 (1.20 * topilo 169 45) 45 = 45 - 31.6 / 100 * (1.20 * (45 / 169 * 100)) := by
  rw [krist, topi, v45, min_eq_right (by norm_num)]

/-- Primer 3, korak 6: računi z zaokroženimi vrednostmi iz lekcije; točna masa vode je 31,95 g (od 31,9 odstopa za manj kot 0,06), točni masi raztopljenega in kristalov se zaokrožita enako.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#primer3-vec-vode
besedilo: »Vode je $1{,}20 \cdot 26{,}6 \approx 31{,}9\,\mathrm{g}$. Raztopljenega ostane $0{,}316 \cdot 31{,}9 \approx 10{,}1\,\mathrm{g}$ $\mathrm{KNO_3}$, izkristalizira $45 - 10{,}1 = 34{,}9\,\mathrm{g}$.« -/
theorem primer3_vec_vode : |1.20 * 26.6 - 31.9| < (0.05 : ℝ) ∧ |1.20 * topilo 169 45 - 31.9| < 0.06 ∧ |0.316 * 31.9 - 10.1| < (0.05 : ℝ) ∧ (45 - 10.1 : ℝ) = 34.9 ∧
    |topi 31.6 (1.20 * topilo 169 45) 45 - 10.1| < 0.05 ∧ |krist 31.6 (1.20 * topilo 169 45) 45 - 34.9| < 0.05 := by
  rw [k54, topi, v45, min_eq_right (by norm_num)]; norm_num [abs_lt]

/-- Primer 3, korak 7: izkoristek z 20 % več vode; dokler je raztopina nasičena, vsak dodatni gram vode zadrži 0,316 g KNO₃.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#primer3-vec-vode-izkoristek
besedilo: »Izkoristek: $\dfrac{34{,}9}{45} \cdot 100\,\% \approx 78\,\%$. Vsak gram odvečne vode zadrži $0{,}316\,\mathrm{g}$ produkta v matičnici.« -/
theorem primer3_vec_vode_izkoristek : |34.9 / 45 * 100 - 78| < (0.5 : ℝ) ∧ |krist 31.6 (1.20 * topilo 169 45) 45 / 45 * 100 - 78| < 0.5 ∧
    ∀ mv m : ℝ, 31.6 / 100 * (mv + 1) ≤ m → krist 31.6 mv m - krist 31.6 (mv + 1) m = 0.316 := by
  refine ⟨by norm_num [abs_lt], by rw [k54]; norm_num [abs_lt], fun mv m h => ?_⟩
  unfold krist topi; rw [min_eq_right h, min_eq_right (by linarith)]; ring
example := primer3_vec_vode_izkoristek.2.2 26.6 45 (by norm_num)

/-- Primer 3, odgovor.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#primer3-odgovor
besedilo: »dobimo okoli $36{,}6\,\mathrm{g}$ čistega $\mathrm{KNO_3}$ z izkoristkom $81\,\%$; $\mathrm{NaCl}$ ostane v raztopini, dokler ga ni več kot okoli $9{,}6\,\mathrm{g}$; z $20\,\%$ več vode izkoristek pade na okoli $78\,\%$.« -/
theorem primer3_odgovor : |krist 31.6 (topilo 169 45) 45 - 36.6| < 0.05 ∧ |krist 31.6 (topilo 169 45) 45 / 45 * 100 - 81| < 0.5 ∧
    (∀ mn, krist 35.9 (topilo 169 45) mn = 0 ↔ mn ≤ 35.9 / 100 * topilo 169 45) ∧ |35.9 / 100 * topilo 169 45 - 9.6| < 0.05 ∧
    |krist 31.6 (1.20 * topilo 169 45) 45 / 45 * 100 - 78| < 0.5 := by
  refine ⟨primer3_kristali.2, by rw [k45]; norm_num [abs_lt], fun _ => krist_nic, by rw [v45]; norm_num [abs_lt], primer3_vec_vode_izkoristek.2.1⟩

/-- Primer 4, obrazec: voda s prostornino V nad površino A > 0 stoji natanko V/A visoko.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#primer4-obrazec
besedilo: »$h = \dfrac{V}{A}$« -/
theorem primer4_obrazec (A h V : ℝ) (hA : 0 < A) : A * h = V ↔ h = V / A := by rw [eq_div_iff hA.ne', mul_comm]
example := primer4_obrazec 200 0.75 150 (by norm_num)

/-- Primer 4: plast vode višine h nad površino A ima prostornino A·h.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#primer4-voda
besedilo: »$h = \dfrac{150\,\mathrm{cm^3}}{200\,\mathrm{cm^2}} = 0{,}75\,\mathrm{cm} = 7{,}5\,\mathrm{mm}$. To je $7{,}5$ litra vode na kvadratni meter.« -/
theorem primer4_voda (h : ℝ) (e : 200 * h = 150) : h = 150 / 200 ∧ h = 0.75 ∧ h * 10 = 7.5 ∧ h * 10 ^ (-2 : ℤ) * 1 / 10 ^ (-3 : ℤ) = 7.5 := by
  have : h = 0.75 := by linarith
  rw [this]; norm_num
example := primer4_voda 0.75 (by norm_num)

/-- Primer 4, enote: 1 mL = 10⁻³ · 10⁻³ m³ in 1 cm³ = (10⁻² m)³ sta isto.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#primer4-enote
besedilo: »Enote uskladimo: $150\,\mathrm{mL} = 150\,\mathrm{cm^3}$.« -/
theorem primer4_enote : (150 * (10 ^ (-3 : ℤ) * 10 ^ (-3 : ℤ)) : ℝ) = 150 * (10 ^ (-2 : ℤ)) ^ 3 := by norm_num

/-! ## Povzetek in za izpit -/

/-- Izkoristek je pod 100 %, če je pri T₂ snov vsaj malo topna (S₂ > 0) in je topila kaj (mv > 0).
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#povzetek-pod-sto
besedilo: »Izkoristek prekristalizacije je vedno pod $100\,\%$, ker del snovi ostane raztopljen.« -/
theorem povzetek_pod_sto (S₂ mv m₀ : ℝ) (h2 : 0 < S₂) (hv : 0 < mv) (hm : 0 < m₀) : 0 < topi S₂ mv m₀ ∧ krist S₂ mv m₀ / m₀ * 100 < 100 := by
  have a : 0 < topi S₂ mv m₀ := lt_min hm (by positivity)
  refine ⟨a, ?_⟩
  have : krist S₂ mv m₀ / m₀ < 1 := by rw [div_lt_one hm]; unfold krist; linarith
  linarith
example := povzetek_pod_sto 31.6 26.6 45 (by norm_num) (by norm_num) (by norm_num)

/-- Za izpit: pogoj za najmanjšo zatehto; δ = Δm/m z Δm = d.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#izpit-zatehta
besedilo: »najmanjše zatehte ter pogoj $m \geq d/\delta_\mathrm{max}$;« -/
theorem izpit_zatehta (d δ m : ℝ) (hδ : 0 < δ) (hm : 0 < m) : d / m ≤ δ ↔ m ≥ d / δ := by rw [ge_iff_le, div_le_iff₀ hm, div_le_iff₀ hδ, mul_comm]
example := izpit_zatehta 0.0001 0.001 0.2 (by norm_num) (by norm_num)

/-- Za izpit: razlika dveh odčitkov odstopa od razlike pravih vrednosti x, y največ za 2Δm.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#izpit-razlika
besedilo: »negotovost razlike dveh odčitkov največ $2\Delta m$;« -/
theorem izpit_razlika (m₁ m₂ x y D : ℝ) (h1 : |x - m₁| ≤ D) (h2 : |y - m₂| ≤ D) : |(y - x) - (m₂ - m₁)| ≤ 2 * D := by
  rw [abs_le] at h1 h2 ⊢; constructor <;> linarith [h1.1, h1.2, h2.1, h2.2]
example := izpit_razlika 1 2 1.05 1.95 0.1 (by norm_num [abs_le]) (by norm_num [abs_le])

/-- Za izpit: volumen iz mase in gostote.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#izpit-umerjanje
besedilo: »umerjanje pipete s tehtanjem $V = m/\rho(T)$;« -/
theorem izpit_umerjanje (m V ρ : ℝ) (hρ : 0 < ρ) : ρ * V = m ↔ V = m / ρ := by rw [eq_div_iff hρ.ne', mul_comm]
example := izpit_umerjanje 9.982 10 0.9982 (by norm_num)

/-- Za izpit: največji izkoristek (doseže ga najmanjša količina topila) in pogoj za nečistočo.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#izpit-izkoristek
besedilo: »izrek $\eta_\mathrm{max} = 1 - S(T_2)/S(T_1)$ s pogoji in njegovo izpeljavo ter pogoj, da nečistoča ostane v matičnici;« -/
theorem izpit_izkoristek (S₁ S₂ Sn m₀ mn : ℝ) (h1 : 0 < S₁) (h2 : 0 ≤ S₂) (h : S₂ ≤ S₁) (hm : 0 < m₀) :
    krist S₂ (topilo S₁ m₀) m₀ / m₀ = 1 - S₂ / S₁ ∧ IsGreatest {η | ∃ mv, krist S₁ mv m₀ = 0 ∧ η = krist S₂ mv m₀ / m₀} (1 - S₂ / S₁) ∧
    (krist Sn (topilo S₁ m₀) mn = 0 ↔ mn ≤ Sn / 100 * topilo S₁ m₀) := by
  refine ⟨?_, najvec h1 h2 h hm, krist_nic⟩
  rw [(ohladi h1 h2 h hm).2]; field_simp
example := izpit_izkoristek 169 31.6 35.9 45 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Naloga 1 -/

/-- Voda v nalogi 1: 10 % več od najmanjše. -/
noncomputable def mv1 : ℝ := 1.10 * topilo 169 52.0

/-- pomozno -/
theorem mv1e : mv1 = 1.10 * (52.0 / 169 * 100) := rfl
/-- pomozno -/
theorem t52 : topi 31.6 mv1 52.0 = 31.6 / 100 * (1.10 * (52.0 / 169 * 100)) := by rw [mv1e, topi, min_eq_right (by norm_num)]
/-- pomozno -/
theorem k52 : krist 31.6 mv1 52.0 = 52.0 - 31.6 / 100 * (1.10 * (52.0 / 169 * 100)) := by rw [krist, t52]

/-- Naloga 1, korak 1.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#naloga1-voda
besedilo: »Najmanj vode: $\dfrac{52{,}0}{169} \cdot 100\,\mathrm{g} \approx 30{,}8\,\mathrm{g}$; z $10\,\%$ več je $m_\mathrm{v} = 1{,}10 \cdot 30{,}77 \approx 33{,}8\,\mathrm{g}$.« -/
theorem naloga1_voda : IsLeast {mv | krist 169 mv 52.0 = 0} (52.0 / 169 * 100) ∧ |52.0 / 169 * 100 - 30.8| < (0.05 : ℝ) ∧ |1.10 * 30.77 - 33.8| < (0.05 : ℝ) ∧ |mv1 - 33.8| < 0.05 := by
  refine ⟨topilo_min (by norm_num), ?_, ?_, ?_⟩ <;> norm_num [abs_lt, mv1e]

/-- Naloga 1, korak 2.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#naloga1-kristali
besedilo: »Pri $20\,^\circ\mathrm{C}$ ostane raztopljeno $0{,}316 \cdot 33{,}8 \approx 10{,}7\,\mathrm{g}$ $\mathrm{KNO_3}$, zato izkristalizira $52{,}0 - 10{,}7 = 41{,}3\,\mathrm{g}$.« -/
theorem naloga1_kristali : |0.316 * 33.8 - 10.7| < (0.05 : ℝ) ∧ |topi 31.6 mv1 52.0 - 10.7| < 0.05 ∧ (52.0 - 10.7 : ℝ) = 41.3 ∧ |krist 31.6 mv1 52.0 - 41.3| < 0.05 := by
  rw [k52, t52]; norm_num [abs_lt]

/-- Naloga 1, korak 3: meja za NaCl z zaokroženo vodo; točna meja je 12,15 g (od 12,1 odstopa za manj kot 0,06). 8 g ostane raztopljenih.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#naloga1-nacl
besedilo: »v $33{,}8\,\mathrm{g}$ vode se ga raztopi do $0{,}359 \cdot 33{,}8 \approx 12{,}1\,\mathrm{g}$, imamo $8{,}0\,\mathrm{g}$« -/
theorem naloga1_nacl : |0.359 * 33.8 - 12.1| < (0.05 : ℝ) ∧ |35.9 / 100 * mv1 - 12.1| < (0.06 : ℝ) ∧ krist 35.9 mv1 8.0 = 0 := by
  rw [krist_nic, mv1e]; norm_num [abs_lt]

/-- Naloga 1, korak 4: 5 g vode pri 0 °C (topnost 13,3) odnese do 0,665 g; to je točno na polovici med 0,66 in 0,67.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#naloga1-spiranje
besedilo: »Spiranje: nasičena voda pri $0\,^\circ\mathrm{C}$ odnese $0{,}133 \cdot 5{,}0 \approx 0{,}67\,\mathrm{g}$ kristalov. Ostane $41{,}3 - 0{,}67 \approx 40{,}6\,\mathrm{g}$.« -/
theorem naloga1_spiranje : topi 13.3 5.0 (krist 31.6 mv1 52.0) = 0.133 * 5.0 ∧ |0.133 * 5.0 - 0.67| ≤ (0.005 : ℝ) ∧ |41.3 - 0.67 - 40.6| < (0.05 : ℝ) ∧
    |krist 13.3 5.0 (krist 31.6 mv1 52.0) - 40.6| < 0.05 := by
  have a : topi 13.3 5.0 (krist 31.6 mv1 52.0) = 0.133 * 5.0 := by rw [topi, k52, min_eq_right (by norm_num)]; norm_num
  refine ⟨a, by norm_num [abs_le], by norm_num [abs_lt], ?_⟩
  rw [krist, a, k52]; norm_num [abs_lt]

/-- Naloga 1, korak 5: izkoristek po spiranju in največji možni.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#naloga1-izkoristek
besedilo: »Izkoristek: $\dfrac{40{,}6}{52{,}0} \cdot 100\,\% \approx 78\,\%$ (največji možni bi bil $81\,\%$).« -/
theorem naloga1_izkoristek : |40.6 / 52.0 * 100 - 78| < (0.5 : ℝ) ∧ |krist 13.3 5.0 (krist 31.6 mv1 52.0) / 52.0 * 100 - 78| < 0.5 ∧
    ∃ M, IsGreatest {η | ∃ mv, krist 169 mv 52.0 = 0 ∧ η = krist 31.6 mv 52.0 / 52.0} M ∧ |M * 100 - 81| < 0.5 := by
  refine ⟨by norm_num [abs_lt], ?_, _, najvec (by norm_num) (by norm_num) (by norm_num) (by norm_num), by norm_num [abs_lt]⟩
  rw [krist, naloga1_spiranje.1, k52]; norm_num [abs_lt]

/-- Naloga 1, korak 6 (b): v matičnici je vsa neizkristalizirana snov; vode ostane pol.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#naloga1-maticnica
besedilo: »V matičnici je $10{,}7\,\mathrm{g}$ $\mathrm{KNO_3}$ in $8{,}0\,\mathrm{g}$ $\mathrm{NaCl}$ v $\dfrac{33{,}8}{2} \approx 16{,}9\,\mathrm{g}$ vode.« -/
theorem naloga1_maticnica : |topi 31.6 mv1 52.0 - 10.7| < 0.05 ∧ topi 35.9 mv1 8.0 = 8.0 ∧ |33.8 / 2 - 16.9| < (0.05 : ℝ) ∧ |mv1 / 2 - 16.9| < 0.05 := by
  refine ⟨naloga1_kristali.2.1, ?_, by norm_num [abs_lt], by rw [mv1e]; norm_num [abs_lt]⟩
  rw [topi, mv1e, min_eq_left (by norm_num)]

/-- Nasičena raztopina, uparjena na pol vode: pri isti topnosti izkristalizira natanko polovica raztopljene snovi.
pomozno -/
theorem polovica (S v m : ℝ) (hS : 0 ≤ S) (hv : 0 ≤ v) (h : m = S / 100 * v) : topi S (v / 2) m = m / 2 ∧ krist S (v / 2) m = m / 2 := by
  have p : 0 ≤ S / 100 * v := by positivity
  have a : topi S (v / 2) m = m / 2 := by unfold topi; rw [show S / 100 * (v / 2) = m / 2 by rw [h]; ring]; exact min_eq_right (by linarith)
  exact ⟨a, by unfold krist; rw [a]; ring⟩

/-- pomozno -/
theorem drugi : topi 31.6 (mv1 / 2) (topi 31.6 mv1 52.0) = topi 31.6 mv1 52.0 / 2 ∧ krist 31.6 (mv1 / 2) (topi 31.6 mv1 52.0) = topi 31.6 mv1 52.0 / 2 :=
  polovica 31.6 mv1 _ (by norm_num) (by rw [mv1e]; norm_num) (by rw [t52, mv1e])

/-- Naloga 1, korak 7: izkristalizira natanko polovica raztopljenega KNO₃; razlika zaokroženih vrednosti je 5,35, točna vrednost pa 5,348, zato 5,3.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#naloga1-drugi-obrok
besedilo: »Pri $20\,^\circ\mathrm{C}$ ostane raztopljeno $0{,}316 \cdot 16{,}92 \approx 5{,}35\,\mathrm{g}$ $\mathrm{KNO_3}$; izkristalizira $10{,}70 - 5{,}35 \approx 5{,}3\,\mathrm{g}$ (točno polovica, ker je vode pol manj).« -/
theorem naloga1_drugi_obrok : |0.316 * 16.92 - 5.35| < (0.005 : ℝ) ∧ |topi 31.6 (mv1 / 2) (topi 31.6 mv1 52.0) - 5.35| < 0.005 ∧ |10.70 - 5.35 - 5.3| ≤ (0.05 : ℝ) ∧
    krist 31.6 (mv1 / 2) (topi 31.6 mv1 52.0) = topi 31.6 mv1 52.0 / 2 ∧ |krist 31.6 (mv1 / 2) (topi 31.6 mv1 52.0) - 5.3| < 0.05 := by
  rw [drugi.1, drugi.2, t52]; norm_num [abs_lt, abs_le]

/-- pomozno -/
theorem nacl2 : krist 35.9 (mv1 / 2) 8.0 = 8.0 - 35.9 / 100 * (1.10 * (52.0 / 169 * 100) / 2) := by rw [krist, topi, mv1e, min_eq_right (by norm_num)]

/-- Naloga 1, korak 8.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#naloga1-nacl-drugi
besedilo: »$\mathrm{NaCl}$ se raztopi le do $0{,}359 \cdot 16{,}9 \approx 6{,}1\,\mathrm{g}$, zato izkristalizira še $8{,}0 - 6{,}1 \approx 1{,}9\,\mathrm{g}$ $\mathrm{NaCl}$.« -/
theorem naloga1_nacl_drugi : |0.359 * 16.9 - 6.1| < (0.05 : ℝ) ∧ |topi 35.9 (mv1 / 2) 8.0 - 6.1| < 0.05 ∧ (8.0 - 6.1 : ℝ) = 1.9 ∧ |krist 35.9 (mv1 / 2) 8.0 - 1.9| < 0.05 := by
  rw [nacl2, topi, mv1e, min_eq_right (by norm_num)]; norm_num [abs_lt]

/-- Naloga 1, odgovor: prvi obrok brez NaCl, drugi z obema solema.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#naloga1-odgovor
besedilo: »prvi obrok da okoli $40{,}6\,\mathrm{g}$ čistega $\mathrm{KNO_3}$ z izkoristkom $78\,\%$. Drugi obrok ima okoli $5{,}3\,\mathrm{g}$ $\mathrm{KNO_3}$, a z njim izkristalizira okoli $1{,}9\,\mathrm{g}$ $\mathrm{NaCl}$, zato ni čist« -/
theorem naloga1_odgovor : |krist 13.3 5.0 (krist 31.6 mv1 52.0) - 40.6| < 0.05 ∧ krist 35.9 mv1 8.0 = 0 ∧ |krist 13.3 5.0 (krist 31.6 mv1 52.0) / 52.0 * 100 - 78| < 0.5 ∧
    |krist 31.6 (mv1 / 2) (topi 31.6 mv1 52.0) - 5.3| < 0.05 ∧ |krist 35.9 (mv1 / 2) 8.0 - 1.9| < 0.05 ∧ krist 35.9 (mv1 / 2) 8.0 ≠ 0 := by
  refine ⟨naloga1_spiranje.2.2.2, naloga1_nacl.2.2, naloga1_izkoristek.2.1, naloga1_drugi_obrok.2.2.2.2, naloga1_nacl_drugi.2.2.2, ?_⟩
  rw [nacl2]; norm_num

/-! ## Naloga 2 -/

/-- Naloga 2, korak 3: m₀/S₁·100 je najmanjša masa topila, ki pri T₁ raztopi m₀; raztopina je takrat ravno nasičena.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#naloga2-topilo
besedilo: »Masa topila: $m_\mathrm{v} = \dfrac{m_0}{S(T_1)} \cdot 100\,\mathrm{g}$.« -/
theorem naloga2_topilo (S₁ m₀ : ℝ) (h1 : 0 < S₁) : IsLeast {mv | krist S₁ mv m₀ = 0} (m₀ / S₁ * 100) ∧ ∀ mv, m₀ = S₁ / 100 * mv ↔ mv = m₀ / S₁ * 100 := by
  refine ⟨topilo_min h1, fun mv => ⟨fun h => by rw [h]; field_simp, fun h => by rw [h]; field_simp⟩⟩
example := naloga2_topilo 169 45 (by norm_num)

/-- Naloga 2, korak 4.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#naloga2-raztopljeno
besedilo: »Pri $T_2$ ostane raztopljeno $\dfrac{S(T_2)}{100\,\mathrm{g}} \cdot m_\mathrm{v} = m_0\dfrac{S(T_2)}{S(T_1)}$.« -/
theorem naloga2_raztopljeno (S₁ S₂ m₀ : ℝ) (h1 : 0 < S₁) (h2 : 0 ≤ S₂) (h : S₂ ≤ S₁) (hm : 0 < m₀) :
    topi S₂ (topilo S₁ m₀) m₀ = S₂ / 100 * topilo S₁ m₀ ∧ topi S₂ (topilo S₁ m₀) m₀ = m₀ * (S₂ / S₁) :=
  ⟨(izpeljava_izkoristka S₁ S₂ m₀ h1 h2 h hm).2.1, (ohladi h1 h2 h hm).1⟩
example := naloga2_raztopljeno 169 31.6 45 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Naloga 2, korak 5: kristali in iz njih največji izkoristek.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#naloga2-izkoristek
besedilo: »Izkristalizira $m_0 - m_0\dfrac{S(T_2)}{S(T_1)}$, zato $\eta_\mathrm{max} = 1 - \dfrac{S(T_2)}{S(T_1)}$.« -/
theorem naloga2_izkoristek (S₁ S₂ m₀ : ℝ) (h1 : 0 < S₁) (h2 : 0 ≤ S₂) (h : S₂ ≤ S₁) (hm : 0 < m₀) : krist S₂ (topilo S₁ m₀) m₀ = m₀ - m₀ * (S₂ / S₁) ∧
    IsGreatest {η | ∃ mv, krist S₁ mv m₀ = 0 ∧ η = krist S₂ mv m₀ / m₀} (1 - S₂ / S₁) :=
  ⟨by rw [(ohladi h1 h2 h hm).2]; ring, najvec h1 h2 h hm⟩
example := naloga2_izkoristek 169 31.6 45 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Naloga 2, korak 6: NaCl med 100 °C in 20 °C, za poljubno maso m₀.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#naloga2-nacl
besedilo: »Za $\mathrm{NaCl}$: $\eta_\mathrm{max} = 1 - \dfrac{35{,}9}{39{,}2} \approx 0{,}084$.« -/
theorem naloga2_nacl (m₀ : ℝ) (hm : 0 < m₀) : IsGreatest {η | ∃ mv, krist 39.2 mv m₀ = 0 ∧ η = krist 35.9 mv m₀ / m₀} (1 - 35.9 / 39.2) ∧ |1 - 35.9 / 39.2 - 0.084| < (0.0005 : ℝ) :=
  ⟨najvec (by norm_num) (by norm_num) (by norm_num) hm, by norm_num [abs_lt]⟩
example := naloga2_nacl 10 (by norm_num)

/-- Naloga 2, odgovor: v idealnem primeru dobimo okoli 8 % soli.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#naloga2-odgovor
besedilo: »Tudi v idealnem primeru dobimo le okoli $8\,\%$ soli« -/
theorem naloga2_odgovor (m₀ mv : ℝ) (hm : 0 < m₀) (h : krist 39.2 mv m₀ = 0) : krist 35.9 mv m₀ / m₀ * 100 < 8.5 ∧ |(1 - 35.9 / 39.2) * 100 - 8| < (0.5 : ℝ) := by
  have := (naloga2_nacl m₀ hm).1.2 ⟨mv, h, rfl⟩
  refine ⟨?_, by norm_num [abs_lt]⟩
  have k : (1 - 35.9 / 39.2 : ℝ) * 100 < 8.5 := by norm_num
  linarith
example := naloga2_odgovor 39.2 100 (by norm_num) (by rw [krist_nic]; norm_num)

/-! ## Preveri se -/

/-- Preveri se 2: v 100 g vode pri 20 °C ostane raztopljenih 35,9 g, to ni masa kristalov.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#kviz2-raztopljeno
besedilo: »$35{,}9\,\mathrm{g}$ je količina, ki *ostane raztopljena*, ne tista, ki izkristalizira.« -/
theorem kviz2_raztopljeno : topi 35.9 100 39.2 = 35.9 ∧ krist 35.9 100 39.2 ≠ 35.9 := by rw [krist, topi, min_eq_right (by norm_num)]; norm_num
/-- Preveri se 2, izid: 39,2 g se v 100 g vrele vode ravno raztopi, po ohladitvi izpade razlika topnosti (okoli 3 g).
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#kviz2-izid
besedilo: »Izpade le razlika $39{,}2 - 35{,}9 = 3{,}3\,\mathrm{g}$« -/
theorem kviz2_izid : krist 39.2 100 39.2 = 0 ∧ krist 35.9 100 39.2 = 39.2 - 35.9 ∧ krist 35.9 100 39.2 = 3.3 := by
  refine ⟨krist_nic.2 (by norm_num), ?_, ?_⟩ <;> rw [krist, topi, min_eq_right (by norm_num)] <;> norm_num

/-- Preveri se 4: 25,00 g bi bila masa 25 mL vode le pri gostoti natanko 1 g/mL; 0,9982 je manj.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#kviz4-gostota
besedilo: »To velja le, če je gostota vode točno $1\,\mathrm{g/mL}$. Pri $20\,^\circ\mathrm{C}$ je nekoliko manjša.« -/
theorem kviz4_gostota (ρ : ℝ) : (ρ * 25.00 = 25.00 ↔ ρ = 1) ∧ (0.9982 : ℝ) < 1 ∧ (0.9982 * 25.00 : ℝ) < 25.00 := by
  refine ⟨⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num, by norm_num⟩
/-- Preveri se 4: deljenje z gostoto da 25,05 namesto m = ρV.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#kviz4-deljenje
besedilo: »Tu si volumen delil z gostoto. Masa je zmnožek: $m = \rho V$.« -/
theorem kviz4_deljenje (m : ℝ) (h : 0.9982 = m / 25.00) : |25.00 / 0.9982 - 25.05| < (0.005 : ℝ) ∧ m = 0.9982 * 25.00 ∧ m ≠ 25.00 / 0.9982 := by
  have e : m = 0.9982 * 25.00 := by linarith
  exact ⟨by norm_num [abs_lt], e, by rw [e]; norm_num⟩
example := kviz4_deljenje 24.955 (by norm_num)
/-- Preveri se 4, izid: 24,955 je točno na polovici med 24,95 in 24,96.
trditev: UNI-ULFKKT-NPRSAK/osnovne-laboratorijske-tehnike#kviz4-izid
besedilo: »$m = \rho V = 0{,}9982\,\mathrm{g/mL} \cdot 25{,}00\,\mathrm{mL} \approx 24{,}96\,\mathrm{g}$.« -/
theorem kviz4_izid (m : ℝ) (h : 0.9982 = m / 25.00) : m = 0.9982 * 25.00 ∧ m = 24.955 ∧ |m - 24.96| ≤ 0.005 := by
  have e : m = 24.955 := by linarith
  rw [e]; norm_num [abs_le]
example := kviz4_izid 24.955 (by norm_num)

end Evklid.Lekcije.UNI_ULFKKT_NPRSAK.OsnovneLaboratorijskeTehnike
