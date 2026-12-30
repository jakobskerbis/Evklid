/-
vir: content/lessons/UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo.md
sha256: 0872b308df5c683959bb51a65cc531e3cfd1330aef9b78dc49a7ec6250b396a3
Model: količine so realna števila v osnovnih enotah SI; predpone in L/min so faktorji. Newtonov zakon viskoznosti (τ = μ dv/dy) in stacionarno gibanje brez pospeška (sili na plast oziroma na
valj tekočine sta nasprotno enaki) sta predpostavki struktur `Couette` in `Cev`; linearni in parabolični profil, pretok, povprečna hitrost in Hagen-Poiseuillov zakon so iz njiju izpeljani.
Reynoldsovo število je `Re ρ v D μ` = ρvD/μ, brezdimenzijskost pomeni, da se vrednost ne spremeni pri nobeni menjavi enot za maso, dolžino in čas. Meji 2100 in 4000 sta dogovor
lekcije (`Laminaren`, `Turbulenten`). »≈« so meje pol enote zadnjega zapisanega mesta, »okoli« pa meje, ki jih izrek zapiše.
Ni v Leanu: Newtonov zakon in meje režimov kot fizikalna dejstva, definicije napetosti, viskoznosti in newtonske tekočine, tabela snovi, odvisnost viskoznosti od temperature, Reynoldsov
poskus, turbulentni profil, nenewtonske tekočine, reometer, toplotni prenosniki, mikrofluidika, risbe, besedila nalog, navodila.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

namespace Evklid.Lekcije.UNI_ULFKKT_KI1.ViskoznostInReynoldsovoStevilo

open Real Set

/-! ## Orodje -/

/-- pomozno -/
theorem pi_meji : 3.141592 < π ∧ π < 3.141593 := ⟨pi_gt_d6, pi_lt_d6⟩
/-- pomozno -/
theorem pi_kv : 9.86959 < π ^ 2 ∧ π ^ 2 < 9.86961 := by have := pi_meji; constructor <;> nlinarith

/-- Funkciji z istim odvodom v notranjosti intervala se razlikujeta za konstanto.
pomozno -/
theorem ista {f G d : ℝ → ℝ} {a b : ℝ} (hf : ContinuousOn f (Icc a b)) (hG : ContinuousOn G (Icc a b)) (h : ∀ t ∈ Ioo a b, HasDerivAt f (d t) t)
    (k : ∀ t ∈ Ioo a b, HasDerivAt G (d t) t) (s t : ℝ) (hs : s ∈ Icc a b) (ht : t ∈ Icc a b) : f s - G s = f t - G t := by
  have key : ∀ s t, s ∈ Icc a b → t ∈ Icc a b → s < t → f s - G s = f t - G t := fun s t hs ht l => by
    obtain ⟨c, hc, e⟩ := exists_hasDerivAt_eq_slope (fun u => f u - G u) (fun _ => 0) l ((hf.sub hG).mono (Icc_subset_Icc hs.1 ht.2))
      fun u hu => ((h u ⟨hs.1.trans_lt hu.1, hu.2.trans_le ht.2⟩).sub (k u ⟨hs.1.trans_lt hu.1, hu.2.trans_le ht.2⟩)).congr_deriv (sub_self _)
    have := sub_pos.2 l
    rw [eq_comm, div_eq_iff this.ne', zero_mul] at e
    linarith
  rcases lt_trichotomy s t with l | l | l
  · exact key s t hs ht l
  · rw [l]
  · exact (key t s ht hs l).symm

/-- Reynoldsovo število. -/
noncomputable def Re (ρ v D μ : ℝ) : ℝ := ρ * v * D / μ
/-- Meja lekcije za laminarni tok v okrogli cevi. -/
def Laminaren (x : ℝ) : Prop := x < 2100
/-- Meja lekcije za turbulentni tok v okrogli cevi. -/
def Turbulenten (x : ℝ) : Prop := 4000 < x
/-- Presek okrogle cevi s premerom D. -/
noncomputable def presek (D : ℝ) : ℝ := π * D ^ 2 / 4
/-- mPa·s v Pa·s. -/
noncomputable def mPas : ℝ := 10⁻¹ ^ 3
/-- Poise v Pa·s; centipoise je njegova stotina. -/
noncomputable def poise : ℝ := 10⁻¹
/-- cP v Pa·s. -/
noncomputable def cP : ℝ := 10⁻¹ ^ 2 * poise
/-- Liter v m³. -/
noncomputable def liter : ℝ := 10⁻¹ ^ 3
/-- Centimeter v m. -/
noncomputable def cm : ℝ := 10⁻¹ ^ 2

/-- Re iz pretoka.
pomozno -/
theorem Re_pretok (ρ Q D μ : ℝ) (hD : D ≠ 0) : Re ρ (Q / presek D) D μ = 4 * ρ * Q / (π * μ * D) := by
  have := pi_pos.ne'
  rw [Re, presek]
  rcases eq_or_ne μ 0 with rfl | h
  · simp
  · field_simp

/-- Couettov tok: newtonska tekočina med mirujočo ploščo pri y = 0 in ploščo pri y = δ s hitrostjo v₀; vsaka plast se giblje enakomerno, zato sta strižni sili na njeni ploskvi
s ploščino S nasprotno enaki. -/
structure Couette (μ δ v₀ S : ℝ) (v τ : ℝ → ℝ) : Prop where
  viskoznost : 0 < μ
  razdalja : 0 < δ
  ploscina : 0 < S
  zvezna : ContinuousOn v (Icc 0 δ)
  newton : ∀ y ∈ Ioo 0 δ, ∃ d, HasDerivAt v d y ∧ τ y = μ * d
  plast : ∀ a ∈ Icc 0 δ, ∀ b ∈ Icc 0 δ, τ b * S - τ a * S = 0
  spodaj : v 0 = 0
  zgoraj : v δ = v₀

/-- pomozno -/
theorem couette_profil {μ δ v₀ S : ℝ} {v τ : ℝ → ℝ} (c : Couette μ δ v₀ S v τ) :
    ∀ y ∈ Icc 0 δ, v y = v₀ * y / δ ∧ τ y = μ * v₀ / δ := by
  have h0 : (0 : ℝ) ∈ Icc 0 δ := ⟨le_rfl, c.razdalja.le⟩
  have h1 : δ ∈ Icc 0 δ := ⟨c.razdalja.le, le_rfl⟩
  have k : ∀ a ∈ Icc 0 δ, τ a = τ 0 := fun a ha => mul_right_cancel₀ c.ploscina.ne' (by linarith [c.plast 0 h0 a ha])
  have hd : ∀ y ∈ Ioo 0 δ, HasDerivAt v (τ 0 / μ) y := fun y hy => by
    obtain ⟨d, h, e⟩ := c.newton y hy
    rw [← k y (Ioo_subset_Icc_self hy), e, mul_div_cancel_left₀ _ c.viskoznost.ne']; exact h
  have L : ∀ y ∈ Icc 0 δ, v y = τ 0 / μ * y := fun y hy => by
    have := ista (G := fun y => τ 0 / μ * y) c.zvezna (by fun_prop) hd (fun y _ => by simpa using (hasDerivAt_id' y).const_mul (τ 0 / μ)) y 0 hy h0
    rw [c.spodaj] at this; linarith
  have e : τ 0 = μ * v₀ / δ := by
    have := L δ h1
    have h2 := c.razdalja.ne'; have h3 := c.viskoznost.ne'
    rw [c.zgoraj] at this; rw [this]; field_simp
  intro y hy
  have h2 := c.razdalja.ne'; have h3 := c.viskoznost.ne'
  exact ⟨by rw [L y hy, e]; field_simp, by rw [k y hy, e]⟩

/-- pomozno -/
theorem couette_zgled : Couette 2 4 8 3 (fun y => 2 * y) (fun _ => 4) where
  viskoznost := by norm_num
  razdalja := by norm_num
  ploscina := by norm_num
  zvezna := by fun_prop
  newton y _ := ⟨2, by simpa using (hasDerivAt_id' y).const_mul 2, by norm_num⟩
  plast _ _ _ _ := by norm_num
  spodaj := by norm_num
  zgoraj := by norm_num

/-- Stacionaren, polno razvit laminaren tok newtonske tekočine po ravni okrogli cevi s polmerom R in dolžino L pri tlačnem padcu Δp = d: na vsak koaksialni valj s polmerom r delujeta
nasprotno enaki tlačna in strižna sila, ob steni tekočina ne drsi. -/
structure Cev (μ d L R : ℝ) (v τ : ℝ → ℝ) : Prop where
  viskoznost : 0 < μ
  dolzina : 0 < L
  polmer : 0 < R
  zvezna : ContinuousOn v (Icc 0 R)
  ravnovesje : ∀ r ∈ Ioc 0 R, d * (π * r ^ 2) = τ r * (2 * π * r * L)
  newton : ∀ r ∈ Ioo 0 R, ∃ s, HasDerivAt v s r ∧ τ r = -μ * s
  stena : v R = 0

/-- Prostorninski pretok: vsota po tankih kolobarjih 2πr dr. -/
noncomputable def pretok (v : ℝ → ℝ) (R : ℝ) : ℝ := ∫ r in 0..R, v r * (2 * π * r)
/-- Povprečna hitrost je pretok, deljen s presekom. -/
noncomputable def povp (v : ℝ → ℝ) (R : ℝ) : ℝ := pretok v R / (π * R ^ 2)

/-- pomozno -/
theorem strizna {μ d L R : ℝ} {v τ : ℝ → ℝ} (c : Cev μ d L R v τ) (r : ℝ) (hr : r ∈ Ioc 0 R) : τ r = d * r / (2 * L) := by
  have h := c.ravnovesje r hr
  have h1 := c.dolzina.ne'; have h2 := hr.1.ne'; have h3 := pi_pos.ne'
  rw [eq_div_iff (by positivity)]
  exact mul_right_cancel₀ (mul_ne_zero h3 h2) (by linear_combination -h)

/-- pomozno -/
theorem naklon {μ d L R : ℝ} {v τ : ℝ → ℝ} (c : Cev μ d L R v τ) (r : ℝ) (hr : r ∈ Ioo 0 R) : HasDerivAt v (-(d * r / (2 * μ * L))) r := by
  obtain ⟨s, h, e⟩ := c.newton r hr
  rw [strizna c r (Ioo_subset_Ioc_self hr)] at e
  have h1 := c.dolzina.ne'; have h2 := c.viskoznost.ne'
  refine h.congr_deriv ?_
  have : s = -(d * r / (2 * L)) / μ := by rw [e]; field_simp
  rw [this]; field_simp

/-- pomozno -/
theorem profil {μ d L R : ℝ} {v τ : ℝ → ℝ} (c : Cev μ d L R v τ) (r : ℝ) (hr : r ∈ Icc 0 R) : v r = d / (4 * μ * L) * (R ^ 2 - r ^ 2) := by
  have h1 := c.dolzina.ne'; have h2 := c.viskoznost.ne'
  have := ista (G := fun r => d / (4 * μ * L) * (R ^ 2 - r ^ 2)) c.zvezna (by fun_prop) (naklon c)
    (fun r _ => (((hasDerivAt_pow 2 r).const_sub (R ^ 2)).const_mul (d / (4 * μ * L))).congr_deriv (by push_cast; field_simp; ring)) r R hr ⟨c.polmer.le, le_rfl⟩
  rw [c.stena, sub_self, mul_zero, sub_self] at this; linarith

/-- pomozno -/
theorem pretok_v {μ d L R : ℝ} {v τ : ℝ → ℝ} (c : Cev μ d L R v τ) :
    pretok v R = 2 * π * d / (4 * μ * L) * (R ^ 4 / 2 - R ^ 4 / 4) ∧ pretok v R = π * d * R ^ 4 / (8 * μ * L) := by
  have h1 := c.dolzina.ne'; have h2 := c.viskoznost.ne'
  have a : pretok v R = 2 * π * d / (4 * μ * L) * (R ^ 4 / 2 - R ^ 4 / 4) := by
    have e : pretok v R = ∫ r in 0..R, 2 * π * d / (4 * μ * L) * (R ^ 2 * r - r ^ 3) := by
      refine intervalIntegral.integral_congr fun r hr => ?_
      rw [uIcc_of_le c.polmer.le] at hr
      simp only [profil c r hr]; ring
    rw [e, intervalIntegral.integral_const_mul, intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _) (Continuous.intervalIntegrable (by fun_prop) _ _), intervalIntegral.integral_const_mul, integral_id, integral_pow]
    norm_num; left; ring
  exact ⟨a, by rw [a]; field_simp; ring⟩

/-- pomozno -/
theorem povp_v {μ d L R : ℝ} {v τ : ℝ → ℝ} (c : Cev μ d L R v τ) : povp v R = d * R ^ 2 / (8 * μ * L) ∧ povp v R = v 0 / 2 ∧ v 0 = d * R ^ 2 / (4 * μ * L) := by
  have h1 := c.dolzina.ne'; have h2 := c.viskoznost.ne'; have h3 := c.polmer.ne'; have h4 := pi_pos.ne'
  have a : povp v R = d * R ^ 2 / (8 * μ * L) := by rw [povp, (pretok_v c).2]; field_simp
  have b : v 0 = d * R ^ 2 / (4 * μ * L) := by rw [profil c 0 ⟨le_rfl, c.polmer.le⟩]; ring
  exact ⟨a, by rw [a, b]; ring, b⟩

/-- Hagen-Poiseuillov zakon.
pomozno -/
theorem hp {μ d L R : ℝ} {v τ : ℝ → ℝ} (c : Cev μ d L R v τ) : d = 32 * μ * L * povp v R / (2 * R) ^ 2 := by
  have h1 := c.dolzina.ne'; have h2 := c.viskoznost.ne'; have h3 := c.polmer.ne'
  rw [(povp_v c).1]; field_simp; ring

/-- Tok s poljubnim tlačnim padcem obstaja.
pomozno -/
theorem cev_zgled {μ L R : ℝ} (d : ℝ) (hμ : 0 < μ) (hL : 0 < L) (hR : 0 < R) : Cev μ d L R (fun r => d / (4 * μ * L) * (R ^ 2 - r ^ 2)) (fun r => d * r / (2 * L)) where
  viskoznost := hμ
  dolzina := hL
  polmer := hR
  zvezna := by fun_prop
  ravnovesje r _ := by field_simp
  newton r _ := ⟨_, ((hasDerivAt_pow 2 r).const_sub (R ^ 2)).const_mul (d / (4 * μ * L)), by push_cast; field_simp; ring⟩
  stena := by ring

/-- pomozno -/
theorem cev1 : Cev 1 4 1 2 (fun r => 4 / (4 * 1 * 1) * (2 ^ 2 - r ^ 2)) (fun r => 4 * r / (2 * 1)) := cev_zgled 4 (by norm_num) (by norm_num) (by norm_num)

/-! ## Razlaga -/

/-- Centipoise (stotina poisa, 1 P = 0,1 Pa·s) je milipaskalsekunda.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#centipoise
besedilo: »$1\,\mathrm{cP} = 1\,\mathrm{mPa \cdot s} = 10^{-3}\,\mathrm{Pa \cdot s}$« -/
theorem centipoise : 1 * cP = 1 * mPas ∧ 1 * mPas = 10⁻¹ ^ 3 := by constructor <;> norm_num [cP, mPas, poise]

/-- Couettov tok: linearen profil, stalna napetost in sila F = τS na zgornji plošči.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#couettov-tok
besedilo: »Naj bo med vzporednima ploščama na razdalji $\delta$ newtonska tekočina, tok stacionaren in laminaren, brez tlačnega padca v smeri toka. Potem je profil hitrosti linearen in za vlečenje zgornje plošče s ploščino $S$ potrebujemo silo $F = \mu S \dfrac{v_0}{\delta}$. *Izpeljava:* plast med $y$ in $y + \mathrm{d}y$ se giblje enakomerno, zato sta strižni sili na njeni spodnji in zgornji ploskvi nasprotno enaki; $\tau$ je torej na vseh višinah enaka. Iz $\tau = \mu \dfrac{\mathrm{d}v}{\mathrm{d}y}$ sledi $\dfrac{\mathrm{d}v}{\mathrm{d}y} = \dfrac{\tau}{\mu}$ = konst., z robnima pogojema $v(0) = 0$, $v(\delta) = v_0$ pa $v(y) = v_0\dfrac{y}{\delta}$, $\tau = \mu\dfrac{v_0}{\delta}$ in $F = \tau S$« -/
theorem couettov_tok {μ δ v₀ S : ℝ} {v τ : ℝ → ℝ} (c : Couette μ δ v₀ S v τ) :
    (∀ a ∈ Icc 0 δ, ∀ b ∈ Icc 0 δ, τ a = τ b) ∧ (∀ y ∈ Ioo 0 δ, HasDerivAt v (τ y / μ) y ∧ τ y / μ = v₀ / δ) ∧ (∀ y ∈ Icc 0 δ, v y = v₀ * (y / δ) ∧ τ y = μ * (v₀ / δ)) ∧
      ∀ F, F = τ δ * S → F = μ * S * (v₀ / δ) := by
  have k := couette_profil c
  have h3 := c.viskoznost.ne'
  refine ⟨fun a ha b hb => by rw [(k a ha).2, (k b hb).2], fun y hy => ?_, fun y hy => ⟨by rw [(k y hy).1]; ring, by rw [(k y hy).2]; ring⟩, fun F hF => ?_⟩
  · obtain ⟨d, h, e⟩ := c.newton y hy
    refine ⟨by rw [e, mul_div_cancel_left₀ _ h3]; exact h, ?_⟩
    rw [(k y (Ioo_subset_Icc_self hy)).2]; field_simp
  · rw [hF, (k δ ⟨c.razdalja.le, le_rfl⟩).2]; ring

example := (couettov_tok couette_zgled).1 1 (by constructor <;> norm_num) 2 (by constructor <;> norm_num)
example := (couettov_tok couette_zgled).2.1 1 (by constructor <;> norm_num)
example := (couettov_tok couette_zgled).2.2.1 1 (by constructor <;> norm_num)
example := (couettov_tok couette_zgled).2.2.2 12 (by norm_num)

/-- Obe obliki Reynoldsovega števila, kjer je ν = μ/ρ (ρ ≠ 0).
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#re-obliki
besedilo: »$$\mathrm{Re} = \frac{\rho\, v\, D}{\mu} = \frac{v\, D}{\nu}$$« -/
theorem re_obliki (ρ v D μ ν : ℝ) (_hρ : ρ ≠ 0) (h : ν = μ / ρ) : Re ρ v D μ = ρ * v * D / μ ∧ Re ρ v D μ = v * D / ν := by
  refine ⟨rfl, ?_⟩
  rw [h, Re, div_div_eq_mul_div]; ring

example := re_obliki 998 0.8 0.025 0.001 (0.001 / 998) (by norm_num) rfl

/-- Brezdimenzijskost: če enote za maso, dolžino in čas zamenjamo (mersko število mase se pomnoži z M, dolžine z L, časa s T), se gostota pomnoži z M/L³, hitrost z L/T, premer z L in
viskoznost z M/(L·T), Re pa ostane isto. Zapisana enačba enot je račun s temi faktorji.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#brez-dimenzije
besedilo: »Re je **brezdimenzijsko**: $\dfrac{\mathrm{kg\,m^{-3}} \cdot \mathrm{m\,s^{-1}} \cdot \mathrm{m}}{\mathrm{kg\,m^{-1}\,s^{-1}}} = 1$« -/
theorem brez_dimenzije (M L T : ℝ) (hM : 0 < M) (hL : 0 < L) (hT : 0 < T) :
    (M * L⁻¹ ^ 3) * (L * T⁻¹) * L / (M * L⁻¹ * T⁻¹) = 1 ∧
      ∀ ρ v D μ, Re (ρ * (M * L⁻¹ ^ 3)) (v * (L * T⁻¹)) (D * L) (μ * (M * L⁻¹ * T⁻¹)) = Re ρ v D μ := by
  have e : (M * L⁻¹ ^ 3) * (L * T⁻¹) * L / (M * L⁻¹ * T⁻¹) = 1 := by field_simp
  refine ⟨e, fun ρ v D μ => ?_⟩
  rw [Re, Re, show ρ * (M * L⁻¹ ^ 3) * (v * (L * T⁻¹)) * (D * L) = ρ * v * D * ((M * L⁻¹ ^ 3) * (L * T⁻¹) * L) by ring, mul_div_mul_comm, e, mul_one]

example := brez_dimenzije 1000 100 60 (by norm_num) (by norm_num) (by norm_num)

/-- Hagen-Poiseuillov zakon: profil, povprečna hitrost in tlačni padec; v(0) je največja hitrost (pri pozitivnem tlačnem padcu).
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#hagen-poiseuille
besedilo: »Naj nestisljiva newtonska tekočina teče stacionarno, laminarno in polno razvito po ravni okrogli cevi s polmerom $R$, ob steni naj ne drsi. Potem za profil hitrosti, povprečno hitrost $\bar v$ in tlačni padec $\Delta p$ na dolžini $L$ (premer $D = 2R$) velja $$v(r) = v_\mathrm{max}\left(1 - \frac{r^2}{R^2}\right),\quad \bar v = \frac{v_\mathrm{max}}{2},$$ $$\Delta p = \frac{32\, \mu\, L\, \bar v}{D^2}.$$« -/
theorem hagen_poiseuille {μ d L R : ℝ} {v τ : ℝ → ℝ} (c : Cev μ d L R v τ) (hd : 0 < d) :
    IsGreatest (v '' Icc 0 R) (v 0) ∧ (∀ r ∈ Icc 0 R, v r = v 0 * (1 - r ^ 2 / R ^ 2)) ∧ povp v R = v 0 / 2 ∧ d = 32 * μ * L * povp v R / (2 * R) ^ 2 := by
  have h3 := c.polmer.ne'; have h1 := c.dolzina; have h2 := c.viskoznost
  refine ⟨⟨⟨0, ⟨le_rfl, c.polmer.le⟩, rfl⟩, ?_⟩, fun r hr => ?_, (povp_v c).2.1, hp c⟩
  · rintro _ ⟨r, hr, rfl⟩
    rw [profil c r hr, profil c 0 ⟨le_rfl, c.polmer.le⟩]
    have : 0 < d / (4 * μ * L) := by positivity
    nlinarith [sq_nonneg r]
  · rw [profil c r hr, (povp_v c).2.2]; field_simp

example := (hagen_poiseuille cev1 (by norm_num)).2.1 1 (by constructor <;> norm_num)

/-- Parabolični profil in povprečna hitrost.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#parabola
besedilo: »$$v(r) = v_\mathrm{max}\left(1 - \frac{r^2}{R^2}\right),\quad \bar v = \frac{v_\mathrm{max}}{2},$$« -/
theorem parabola {μ d L R : ℝ} {v τ : ℝ → ℝ} (c : Cev μ d L R v τ) : (∀ r ∈ Icc 0 R, v r = v 0 * (1 - r ^ 2 / R ^ 2)) ∧ povp v R = v 0 / 2 := by
  have h3 := c.polmer.ne'
  refine ⟨fun r hr => ?_, (povp_v c).2.1⟩
  rw [profil c r hr, (povp_v c).2.2]; field_simp

example := (parabola cev1).1 1 (by constructor <;> norm_num)

/-- Tlačni padec, izražen s premerom D = 2R.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#tlacni-padec
besedilo: »$$\Delta p = \frac{32\, \mu\, L\, \bar v}{D^2}.$$« -/
theorem tlacni_padec {μ d L R D : ℝ} {v τ : ℝ → ℝ} (c : Cev μ d L R v τ) (hD : D = 2 * R) : d = 32 * μ * L * povp v R / D ^ 2 := by rw [hD]; exact hp c

example := tlacni_padec cev1 (D := 4) (by norm_num)

/-- Izpeljava po korakih: strižna napetost iz ravnovesja, odvod hitrosti, profil, pretok, povprečna hitrost, tlačni padec.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#izpeljava-hp
besedilo: »Valj se ne pospešuje, zato sta enaki: $\tau = \dfrac{\Delta p\, r}{2L}$. S $\tau = -\mu \dfrac{\mathrm{d}v}{\mathrm{d}r}$ (hitrost proti steni pada) dobimo $\dfrac{\mathrm{d}v}{\mathrm{d}r} = -\dfrac{\Delta p\, r}{2\mu L}$, z integracijo in pogojem $v(R) = 0$ pa $v(r) = \dfrac{\Delta p}{4\mu L}(R^2 - r^2)$, torej $v_\mathrm{max} = \dfrac{\Delta p R^2}{4\mu L}$. Pretok je $Q = \int_0^R v\, 2\pi r\, \mathrm{d}r = \dfrac{\pi \Delta p R^4}{8 \mu L}$, zato $\bar v = \dfrac{Q}{\pi R^2} = \dfrac{\Delta p R^2}{8\mu L} = \dfrac{v_\mathrm{max}}{2}$. Z $R = D/2$ izrazimo $\Delta p = \dfrac{8\mu L \bar v}{R^2} = \dfrac{32\mu L \bar v}{D^2}$« -/
theorem izpeljava_hp {μ d L R D : ℝ} {v τ : ℝ → ℝ} (c : Cev μ d L R v τ) (hD : D = 2 * R) :
    (∀ r ∈ Ioc 0 R, d * (π * r ^ 2) = τ r * (2 * π * r * L) ∧ τ r = d * r / (2 * L)) ∧ (∀ r ∈ Ioo 0 R, HasDerivAt v (-(d * r / (2 * μ * L))) r ∧ τ r = -μ * deriv v r) ∧
      (∀ r ∈ Icc 0 R, v r = d / (4 * μ * L) * (R ^ 2 - r ^ 2)) ∧ v 0 = d * R ^ 2 / (4 * μ * L) ∧ (∫ r in 0..R, v r * (2 * π * r)) = π * d * R ^ 4 / (8 * μ * L) ∧
      povp v R = pretok v R / (π * R ^ 2) ∧ povp v R = d * R ^ 2 / (8 * μ * L) ∧ povp v R = v 0 / 2 ∧ d = 8 * μ * L * povp v R / R ^ 2 ∧ d = 32 * μ * L * povp v R / D ^ 2 := by
  have h1 := c.dolzina.ne'; have h2 := c.viskoznost.ne'; have h3 := c.polmer.ne'
  refine ⟨fun r hr => ⟨c.ravnovesje r hr, strizna c r hr⟩, fun r hr => ⟨naklon c r hr, ?_⟩, profil c, (povp_v c).2.2, (pretok_v c).2, rfl, (povp_v c).1, (povp_v c).2.1, ?_, tlacni_padec c hD⟩
  · rw [(naklon c r hr).deriv, strizna c r (Ioo_subset_Ioc_self hr)]; field_simp
  · rw [(povp_v c).1]; field_simp

example := (izpeljava_hp cev1 (D := 4) (by norm_num)).1 1 (by constructor <;> norm_num)
example := (izpeljava_hp cev1 (D := 4) (by norm_num)).2.1 1 (by constructor <;> norm_num)
example := (izpeljava_hp cev1 (D := 4) (by norm_num)).2.2.1 1 (by constructor <;> norm_num)

/-- Isti pretok Q skozi cev z dvakrat večjim premerom.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#dvakratni-premer
besedilo: »Zmanjša se na polovico. Presek je štirikrat večji, zato je hitrost štirikrat manjša. Premer je v števcu dvakrat večji. Skupaj: $\mathrm{Re}$ se spremeni za faktor $\frac{2}{4} = \frac{1}{2}$. Pri stalnem pretoku je $\mathrm{Re} = \dfrac{4 \rho Q}{\pi \mu D}$.« -/
theorem dvakratni_premer (ρ Q D μ : ℝ) (hD : D ≠ 0) : presek (2 * D) = 4 * presek D ∧ Q / presek (2 * D) = Q / presek D / 4 ∧
    Re ρ (Q / presek (2 * D)) (2 * D) μ = 2 / 4 * Re ρ (Q / presek D) D μ ∧ (2 / 4 : ℝ) = 1 / 2 ∧ Re ρ (Q / presek D) D μ = 4 * ρ * Q / (π * μ * D) := by
  have a : presek (2 * D) = 4 * presek D := by unfold presek; ring
  refine ⟨a, by rw [a, mul_comm, div_div], ?_, by norm_num, Re_pretok ρ Q D μ hD⟩
  rw [Re, Re, a]; field_simp

example := dvakratni_premer 998 0.002 0.05 0.001 (by norm_num)

/-! ## Primera 1 in 2 -/

/-- Pretvorba enot.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#voda-enote
besedilo: »Pretvorimo v osnovne enote SI: $D = 0{,}025\,\mathrm{m}$, $\mu = 1{,}0 \cdot 10^{-3}\,\mathrm{Pa \cdot s}$.« -/
theorem voda_enote : 2.5 * cm = 0.025 ∧ 1.0 * mPas = 1.0 * 10⁻¹ ^ 3 := by constructor <;> norm_num [cm, mPas]

/-- Reynoldsovo število vode v cevi iz podatkov v cm in mPa·s.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#voda-re
besedilo: »Vstavimo: $\mathrm{Re} = \dfrac{998 \cdot 0{,}8 \cdot 0{,}025}{0{,}001} = 19960$.« -/
theorem voda_re : Re 998 0.8 (2.5 * cm) (1.0 * mPas) = 998 * 0.8 * 0.025 / 0.001 ∧ Re 998 0.8 (2.5 * cm) (1.0 * mPas) = 19960 := by constructor <;> norm_num [Re, cm, mPas]

/-- Primerjava z mejo.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#voda-tok
besedilo: »Primerjamo z mejo: $19960 > 4000$, torej smo daleč v turbulentnem območju.« -/
theorem voda_tok : (19960 : ℝ) > 4000 ∧ Turbulenten (Re 998 0.8 (2.5 * cm) (1.0 * mPas)) := by rw [voda_re.2, Turbulenten]; constructor <;> norm_num

/-- Re iz pretoka Q: hitrost v = Q/A, presek A = πD²/4.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#olje-obrazec
besedilo: »$v = \dfrac{Q}{A}$, $A = \dfrac{\pi D^2}{4}$, nato $\mathrm{Re} = \dfrac{\rho\, v\, D}{\mu}$« -/
theorem olje_obrazec (ρ Q D μ A v : ℝ) (hD : 0 < D) (hA : A = π * D ^ 2 / 4) (hv : v * A = Q) : v = Q / A ∧ Re ρ v D μ = ρ * (Q / A) * D / μ ∧ Re ρ v D μ = 4 * ρ * Q / (π * μ * D) := by
  have hA0 : A ≠ 0 := by rw [hA]; have := pi_pos; positivity
  have e : v = Q / A := by rw [eq_div_iff hA0, hv]
  refine ⟨e, by rw [e, Re], ?_⟩
  rw [e, hA]; exact Re_pretok ρ Q D μ hD.ne'

example := olje_obrazec 880 (1.02 * (π * 0.05 ^ 2 / 4)) 0.05 0.1 _ 1.02 (by norm_num) rfl rfl

/-- Pretvorba enot.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#olje-enote
besedilo: »Enote: $Q = 0{,}0020\,\mathrm{m^3/s}$, $D = 0{,}050\,\mathrm{m}$.« -/
theorem olje_enote : 2.0 * liter = 0.0020 ∧ 5.0 * cm = 0.050 := by constructor <;> norm_num [liter, cm]

/-- Presek cevi.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#olje-presek
besedilo: »Presek: $A = \dfrac{\pi \cdot (0{,}050\,\mathrm{m})^2}{4} \approx 1{,}96 \cdot 10^{-3}\,\mathrm{m^2}$.« -/
theorem olje_presek : presek (5.0 * cm) = π * 0.050 ^ 2 / 4 ∧ |presek (5.0 * cm) - 1.96 * 10⁻¹ ^ 3| ≤ 0.005 * 10⁻¹ ^ 3 := by
  have := pi_meji
  rw [olje_enote.2, presek]
  refine ⟨rfl, ?_⟩
  rw [abs_le]; constructor <;> norm_num <;> linarith

/-- Povprečna hitrost olja.
pomozno -/
theorem olje_v : 2.0 * liter / presek (5.0 * cm) = 3.2 / π := by
  rw [olje_enote.1, olje_enote.2, presek]; have := pi_pos.ne'; field_simp; norm_num

/-- Hitrost iz pretoka in preseka (tudi z zaokroženim presekom).
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#olje-hitrost
besedilo: »Hitrost iz kontinuitetne enačbe: $v = \dfrac{0{,}0020\,\mathrm{m^3/s}}{1{,}96 \cdot 10^{-3}\,\mathrm{m^2}} \approx 1{,}02\,\mathrm{m/s}$.« -/
theorem olje_hitrost (v : ℝ) (h : v * presek (5.0 * cm) = 2.0 * liter) : v = 0.0020 / presek (5.0 * cm) ∧ |v - 1.02| ≤ 0.005 ∧ |0.0020 / (1.96 * 10⁻¹ ^ 3) - (1.02 : ℝ)| ≤ 0.005 := by
  have p := pi_meji; have p0 := pi_pos
  have hp : presek (5.0 * cm) ≠ 0 := by rw [olje_enote.2, presek]; positivity
  have e : v = 2.0 * liter / presek (5.0 * cm) := by rw [eq_div_iff hp, h]
  refine ⟨by rw [e, olje_enote.1], ?_, by rw [abs_le]; constructor <;> norm_num⟩
  rw [e, olje_v, abs_le, neg_le_sub_iff_le_add, sub_le_iff_le_add, ← sub_le_iff_le_add, le_div_iff₀ p0, div_le_iff₀ p0]
  constructor <;> norm_num <;> linarith

example := olje_hitrost (2.0 * liter / presek (5.0 * cm)) (div_mul_cancel₀ _ (by rw [olje_enote.2, presek]; have := pi_pos; positivity))

/-- Re olja iz nezaokroženih podatkov je 448 na celo število; z zaokroženo hitrostjo 1,02 je račun 448,8.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#olje-re
besedilo: »$\mathrm{Re} = \dfrac{880 \cdot 1{,}02 \cdot 0{,}050}{0{,}10} \approx 448$.« -/
theorem olje_re : |Re 880 (2.0 * liter / presek (5.0 * cm)) (5.0 * cm) 0.10 - 448| ≤ 0.5 ∧ |880 * 1.02 * 0.050 / 0.10 - (448 : ℝ)| ≤ 1 := by
  have p := pi_meji; have p0 := pi_pos
  have e : Re 880 (2.0 * liter / presek (5.0 * cm)) (5.0 * cm) 0.10 = 1408 / π := by rw [olje_v, olje_enote.2, Re]; field_simp; norm_num
  refine ⟨?_, by rw [abs_le]; constructor <;> norm_num⟩
  rw [e, abs_le, neg_le_sub_iff_le_add, sub_le_iff_le_add, ← sub_le_iff_le_add, le_div_iff₀ p0, div_le_iff₀ p0]
  constructor <;> norm_num <;> linarith

/-- Tok olja je pod mejo, čeprav je hitrost večja kot pri vodi (0,8 m/s).
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#olje-tok
besedilo: »$448 < 2100$, zato je tok laminaren, čeprav je hitrost večja kot pri vodi v primeru 1.« -/
theorem olje_tok : (448 : ℝ) < 2100 ∧ Laminaren (Re 880 (2.0 * liter / presek (5.0 * cm)) (5.0 * cm) 0.10) ∧ 0.8 < 2.0 * liter / presek (5.0 * cm) := by
  have h := (abs_le.1 olje_re.1).2
  refine ⟨by norm_num, by rw [Laminaren]; linarith, ?_⟩
  have p := pi_meji
  rw [olje_v, lt_div_iff₀ pi_pos]; norm_num; linarith

/-! ## Primera 3 in 4 -/

/-- Obrnjeni obrazci: hitrost iz Re, pretok iz hitrosti, tlačni padec cevi in višina stolpca vode h, ki ga uravnoteži.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#laminarni-obrazci
besedilo: »$v = \dfrac{\mathrm{Re}\, \mu}{\rho\, D}$, $Q = v \cdot \dfrac{\pi D^2}{4}$, $\Delta p = \dfrac{32\,\mu\,L\,\bar v}{D^2}$, $\Delta p = \rho g h$« -/
theorem laminarni_obrazci {μ d L R ρ g : ℝ} {v τ : ℝ → ℝ} (c : Cev μ d L R v τ) (hρ : 0 < ρ) (hg : 0 < g) :
    povp v R = Re ρ (povp v R) (2 * R) μ * μ / (ρ * (2 * R)) ∧ pretok v R = povp v R * (π * (2 * R) ^ 2 / 4) ∧ d = 32 * μ * L * povp v R / (2 * R) ^ 2 ∧
      ∀ h, d = ρ * g * h ↔ h = d / (ρ * g) := by
  have h2 := c.viskoznost.ne'; have h3 := c.polmer.ne'; have h4 := pi_pos.ne'
  refine ⟨by rw [Re]; field_simp, by rw [povp]; field_simp; ring, hp c, fun h => ?_⟩
  rw [eq_div_iff (by positivity)]; constructor <;> intro e <;> linarith

example := laminarni_obrazci (ρ := 1000) (g := 9.81) cev1 (by norm_num) (by norm_num)

/-- Obrnjena definicija Re.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#obrnjeni-re
besedilo: »Obrnemo definicijo Re, ker zdaj poznamo Re in iščemo hitrost: $v = \dfrac{\mathrm{Re}\,\mu}{\rho\,D}$.« -/
theorem obrnjeni_re (ρ v D μ x : ℝ) (hρ : 0 < ρ) (hD : 0 < D) (hμ : 0 < μ) : Re ρ v D μ = x ↔ v = x * μ / (ρ * D) := by
  rw [Re, div_eq_iff hμ.ne', eq_div_iff (by positivity)]; constructor <;> intro h <;> linarith

example := obrnjeni_re 998 0.8 0.025 0.001 19960 (by norm_num) (by norm_num) (by norm_num)

/-- Mejna hitrost v cevki premera 1 cm.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#cevka-hitrost
besedilo: »$v = \dfrac{2100 \cdot 0{,}001}{998 \cdot 0{,}010} \approx 0{,}210\,\mathrm{m/s}$.« -/
theorem cevka_hitrost (v : ℝ) : (Re 998 v (1.0 * cm) (1.0 * mPas) = 2100 ↔ v = 2100 * 0.001 / (998 * 0.010)) ∧ |2100 * 0.001 / (998 * 0.010) - (0.210 : ℝ)| ≤ 0.0005 := by
  refine ⟨?_, by rw [abs_le]; constructor <;> norm_num⟩
  rw [obrnjeni_re _ _ _ _ _ (by norm_num) (by norm_num [cm]) (by norm_num [mPas])]
  norm_num [cm, mPas]

/-- Presek cevke.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#cevka-presek
besedilo: »Presek: $A = \dfrac{\pi \cdot (0{,}010\,\mathrm{m})^2}{4} \approx 7{,}85 \cdot 10^{-5}\,\mathrm{m^2}$.« -/
theorem cevka_presek : presek (1.0 * cm) = π * 0.010 ^ 2 / 4 ∧ |presek (1.0 * cm) - 7.85 * 10⁻¹ ^ 5| ≤ 0.005 * 10⁻¹ ^ 5 := by
  have := pi_meji
  have e : 1.0 * cm = 0.010 := by norm_num [cm]
  rw [e, presek]
  refine ⟨rfl, ?_⟩
  rw [abs_le]; constructor <;> norm_num <;> linarith

/-- Največji pretok, pri katerem je Re ≤ 2100: natanko mejna hitrost krat presek.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#cevka-pretok
besedilo: »$Q = v A \approx 0{,}210\,\mathrm{m/s} \cdot 7{,}85 \cdot 10^{-5}\,\mathrm{m^2} \approx 1{,}65 \cdot 10^{-5}\,\mathrm{m^3/s}$.« -/
theorem cevka_pretok : IsGreatest {Q : ℝ | 0 ≤ Q ∧ Re 998 (Q / presek (1.0 * cm)) (1.0 * cm) (1.0 * mPas) ≤ 2100} (2100 * 0.001 / (998 * 0.010) * presek (1.0 * cm)) ∧
    |2100 * 0.001 / (998 * 0.010) * presek (1.0 * cm) - 1.65 * 10⁻¹ ^ 5| ≤ 0.005 * 10⁻¹ ^ 5 ∧ |0.210 * (7.85 * 10⁻¹ ^ 5) - (1.65 * 10⁻¹ ^ 5 : ℝ)| ≤ 0.005 * 10⁻¹ ^ 5 := by
  have p := pi_meji; have p0 := pi_pos
  have hA : 0 < presek (1.0 * cm) := by rw [cevka_presek.1]; positivity
  refine ⟨⟨⟨by positivity, ?_⟩, fun Q hQ => ?_⟩, ?_, by rw [abs_le]; constructor <;> norm_num⟩
  · rw [mul_div_cancel_right₀ _ hA.ne', (cevka_hitrost _).1.2 rfl]
  · have h := hQ.2
    rw [Re, div_le_iff₀ (by norm_num [mPas])] at h
    have : Q / presek (1.0 * cm) ≤ 2100 * 0.001 / (998 * 0.010) := by norm_num [cm, mPas] at h ⊢; linarith
    rwa [div_le_iff₀ hA] at this
  · rw [cevka_presek.1, abs_le]; constructor <;> norm_num <;> linarith

/-- Pretvorba največjega pretoka v L/min.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#cevka-pretvorba
besedilo: »Pretvorimo: $1{,}65 \cdot 10^{-5}\,\mathrm{m^3/s} = 0{,}0165\,\mathrm{L/s}$, pomnožimo s $60\,\mathrm{s/min}$ in dobimo $\approx 0{,}99\,\mathrm{L/min}$.« -/
theorem cevka_pretvorba : 1.65 * 10⁻¹ ^ 5 = 0.0165 * liter ∧ 1.65 * 10⁻¹ ^ 5 * 60 = 0.99 * liter ∧ |2100 * 0.001 / (998 * 0.010) * presek (1.0 * cm) * 60 / liter - 0.99| ≤ 0.005 := by
  have p := pi_meji
  refine ⟨by norm_num [liter], by norm_num [liter], ?_⟩
  rw [cevka_presek.1, liter, abs_le]; constructor <;> norm_num <;> linarith

/-- Tlačni padec iz Hagen-Poiseuillovega zakona v cevki pri mejni hitrosti (tudi z zaokroženo hitrostjo 0,2104).
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#cevka-tlak
besedilo: »Tok je laminaren, zato smemo uporabiti Hagen-Poiseuillov zakon: $\Delta p = \dfrac{32 \cdot 0{,}001 \cdot 2{,}0 \cdot 0{,}2104}{0{,}010^2}\,\mathrm{Pa} \approx 135\,\mathrm{Pa}$.« -/
theorem cevka_tlak {d : ℝ} {v τ : ℝ → ℝ} (c : Cev 0.001 d 2.0 0.005 v τ) (h : Re 998 (povp v 0.005) 0.010 0.001 = 2100) :
    d = 32 * 0.001 * 2.0 * povp v 0.005 / 0.010 ^ 2 ∧ |povp v 0.005 - 0.2104| ≤ 0.00005 ∧ |d - 135| ≤ 0.5 ∧ |32 * 0.001 * 2.0 * 0.2104 / 0.010 ^ 2 - (135 : ℝ)| ≤ 0.5 := by
  have e := hp c
  have hv : povp v 0.005 = 2100 * 0.001 / (998 * 0.010) := (obrnjeni_re _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num)).1 h
  refine ⟨by rw [e]; norm_num, ?_, ?_, by rw [abs_le]; constructor <;> norm_num⟩
  · rw [hv, abs_le]; constructor <;> norm_num
  · rw [e, hv, abs_le]; constructor <;> norm_num

/-- Cevka pri mejni hitrosti.
pomozno -/
theorem cevka_zgled : Re 998 (povp (fun r => 134400 / 998 / (4 * 0.001 * 2.0) * (0.005 ^ 2 - r ^ 2)) 0.005) 0.010 0.001 = 2100 := by
  rw [(povp_v (cev_zgled (μ := 0.001) (L := 2.0) (R := 0.005) (134400 / 998) (by norm_num) (by norm_num) (by norm_num))).1, Re]; norm_num

example := cevka_tlak (cev_zgled (134400 / 998) (by norm_num) (by norm_num) (by norm_num)) (cevka_zgled)

/-- Višina gladine, katere hidrostatični tlak premaga tlačni padec v cevki.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#cevka-visina
besedilo: »Ta padec mora dati hidrostatični tlak stolpca vode: $h = \dfrac{\Delta p}{\rho g} = \dfrac{134{,}7}{998 \cdot 9{,}81}\,\mathrm{m} \approx 0{,}0138\,\mathrm{m}$.« -/
theorem cevka_visina {d : ℝ} {v τ : ℝ → ℝ} (c : Cev 0.001 d 2.0 0.005 v τ) (h : Re 998 (povp v 0.005) 0.010 0.001 = 2100) (y : ℝ) (hy : 998 * 9.81 * y = d) :
    y = d / (998 * 9.81) ∧ |y - 0.0138| ≤ 0.00005 ∧ |134.7 / (998 * 9.81) - (0.0138 : ℝ)| ≤ 0.00005 := by
  have hv : povp v 0.005 = 2100 * 0.001 / (998 * 0.010) := (obrnjeni_re _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num)).1 h
  have e := hp c
  rw [hv] at e
  have y' : y = d / (998 * 9.81) := by rw [← hy]; field_simp
  refine ⟨y', ?_, by rw [abs_le]; constructor <;> norm_num⟩
  rw [y', e, abs_le]; constructor <;> norm_num

example := cevka_visina (cev_zgled (134400 / 998) (by norm_num) (by norm_num) (by norm_num)) (cevka_zgled) (134400 / 998 / (998 * 9.81)) (by norm_num)

/-- Hitrost v osi cevke.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#cevka-os
besedilo: »Hitrost v osi je pri laminarnem toku dvakratnik povprečne: $v_\mathrm{max} = 2 \cdot 0{,}2104\,\mathrm{m/s} \approx 0{,}421\,\mathrm{m/s}$.« -/
theorem cevka_os {d : ℝ} {v τ : ℝ → ℝ} (c : Cev 0.001 d 2.0 0.005 v τ) (h : Re 998 (povp v 0.005) 0.010 0.001 = 2100) :
    v 0 = 2 * povp v 0.005 ∧ |v 0 - 0.421| ≤ 0.0005 ∧ |2 * 0.2104 - (0.421 : ℝ)| ≤ 0.0005 := by
  have hv : povp v 0.005 = 2100 * 0.001 / (998 * 0.010) := (obrnjeni_re _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num)).1 h
  have e : v 0 = 2 * povp v 0.005 := by rw [(povp_v c).2.1]; ring
  refine ⟨e, ?_, by rw [abs_le]; constructor <;> norm_num⟩
  rw [e, hv, abs_le]; constructor <;> norm_num

example := cevka_os (cev_zgled (134400 / 998) (by norm_num) (by norm_num) (by norm_num)) (cevka_zgled)

/-- Re iz kinematične viskoznosti: gostota, s katero je ν = μ/ρ, na izid ne vpliva.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#kanal-obrazec
besedilo: »$\mathrm{Re} = \dfrac{v\, D}{\nu}$« -/
theorem kanal_obrazec (v D ν : ℝ) : ∀ ρ μ : ℝ, ρ ≠ 0 → μ / ρ = ν → Re ρ v D μ = v * D / ν := fun ρ μ hρ h => (re_obliki ρ v D μ ν hρ h.symm).2

example := kanal_obrazec 3 0.2 1.5 2 3 (by norm_num) (by norm_num)

/-- Premer v metrih.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#kanal-premer
besedilo: »Premer v metrih: $D = 0{,}20\,\mathrm{m}$.« -/
theorem kanal_premer : 20 * cm = 0.20 := by norm_num [cm]

/-- Zrak v kanalu: za vsako gostoto in viskoznost z ν = 1,5·10⁻⁵ je Re = 40 000, tok je turbulenten.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#kanal-re
besedilo: »$\mathrm{Re} = \dfrac{3{,}0 \cdot 0{,}20}{1{,}5 \cdot 10^{-5}} = 40\,000$. To je več kot $4000$, tok je turbulenten.« -/
theorem kanal_re : (3.0 * 0.20 / (1.5 * 10⁻¹ ^ 5) : ℝ) = 40000 ∧ (40000 : ℝ) > 4000 ∧
    ∀ ρ μ : ℝ, ρ ≠ 0 → μ / ρ = 1.5 * 10⁻¹ ^ 5 → Re ρ 3.0 (20 * cm) μ = 40000 ∧ Turbulenten (Re ρ 3.0 (20 * cm) μ) := by
  have e : (3.0 * 0.20 / (1.5 * 10⁻¹ ^ 5) : ℝ) = 40000 := by norm_num
  refine ⟨e, by norm_num, fun ρ μ hρ h => ?_⟩
  rw [kanal_obrazec _ _ _ ρ μ hρ h, kanal_premer, e, Turbulenten]; exact ⟨rfl, by norm_num⟩

example := kanal_re.2.2 2 (3 * 10⁻¹ ^ 5) (by norm_num) (by norm_num)

/-! ## Pogoste napake in povzetek -/

/-- Kinematična viskoznost na mestu dinamične (ρ ≠ 0): izid je ρ-krat prevelik; pri vodi 1000-krat, torej napačen, če tekočina teče.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#zamenjava-viskoznosti
besedilo: »Kdor v $\mathrm{Re} = \dfrac{\rho v D}{\mu}$ vstavi kinematično viskoznost, dobi rezultat, ki je za faktor $\rho$ prevelik (pri vodi $1000$-krat)« -/
theorem zamenjava_viskoznosti (v D μ : ℝ) : (∀ ρ, ρ ≠ 0 → Re ρ v D (μ / ρ) = ρ * Re ρ v D μ) ∧ Re 1000 v D (μ / 1000) = 1000 * Re 1000 v D μ ∧
    (Re 1000 v D μ ≠ 0 → Re 1000 v D (μ / 1000) ≠ Re 1000 v D μ) := by
  have k : ∀ ρ, ρ ≠ 0 → Re ρ v D (μ / ρ) = ρ * Re ρ v D μ := fun ρ hρ => by rw [Re, Re, div_div_eq_mul_div]; ring
  refine ⟨k, k 1000 (by norm_num), fun h e => h ?_⟩
  rw [k 1000 (by norm_num)] at e; linarith

example := (zamenjava_viskoznosti 0.8 0.025 0.001).1 998 (by norm_num)
example := (zamenjava_viskoznosti 0.8 0.025 0.001).2.2 (by norm_num [Re])

/-- Enote: 1 cP = 1 mPa·s; pri menjavi enot (faktorji M, L, T za maso, dolžino, čas) se μ/ρ pomnoži z L²/T, torej ima enoto m²/s.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#viskoznosti-povzetek
besedilo: »Dinamična viskoznost $\mu$ v $\mathrm{Pa \cdot s}$ ($1\,\mathrm{cP} = 1\,\mathrm{mPa \cdot s}$); kinematična $\nu = \mu/\rho$ v $\mathrm{m^2/s}$.« -/
theorem viskoznosti_povzetek (M L T : ℝ) (hM : 0 < M) (hL : 0 < L) (hT : 0 < T) :
    1 * cP = 1 * mPas ∧ ∀ μ ρ, μ * (M * L⁻¹ * T⁻¹) / (ρ * (M * L⁻¹ ^ 3)) = μ / ρ * (L ^ 2 / T) := by
  refine ⟨centipoise.1, fun μ ρ => ?_⟩
  rw [mul_div_mul_comm]; congr 1; field_simp

example := viskoznosti_povzetek 1000 100 60 (by norm_num) (by norm_num) (by norm_num)

/-- Obe obliki, neodvisnost od enot in razmerje vztrajnostne napetosti ρv² proti viskozni μv/D (gostota, hitrost in premer niso 0).
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#re-povzetek
besedilo: »$\mathrm{Re} = \dfrac{\rho v D}{\mu} = \dfrac{vD}{\nu}$ je brezdimenzijsko razmerje vztrajnostnih in viskoznih sil.« -/
theorem re_povzetek (ρ v D μ : ℝ) (hρ : ρ ≠ 0) (hv : v ≠ 0) (hD : D ≠ 0) :
    Re ρ v D μ = v * D / (μ / ρ) ∧ (∀ M L T : ℝ, 0 < M → 0 < L → 0 < T → Re (ρ * (M * L⁻¹ ^ 3)) (v * (L * T⁻¹)) (D * L) (μ * (M * L⁻¹ * T⁻¹)) = Re ρ v D μ) ∧
      ρ * v ^ 2 / (μ * v / D) = Re ρ v D μ := by
  refine ⟨(re_obliki ρ v D μ _ hρ rfl).2, fun M L T hM hL hT => (brez_dimenzije M L T hM hL hT).2 ρ v D μ, ?_⟩
  rw [Re]; rcases eq_or_ne μ 0 with rfl | h
  · simp
  · field_simp

example := (re_povzetek 998 0.8 0.025 0.001 (by norm_num) (by norm_num) (by norm_num)).2.1 1000 100 60 (by norm_num) (by norm_num) (by norm_num)

/-- Profil je kvadratna funkcija oddaljenosti od osi, največja hitrost je dvakratnik povprečne.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#parabola-povzetek
besedilo: »Laminarni profil je parabola ($v_\mathrm{max} = 2\bar v$)« -/
theorem parabola_povzetek {μ d L R : ℝ} {v τ : ℝ → ℝ} (c : Cev μ d L R v τ) (hd : 0 < d) :
    (∃ a b : ℝ, a < 0 ∧ ∀ r ∈ Icc 0 R, v r = a * r ^ 2 + b) ∧ IsGreatest (v '' Icc 0 R) (v 0) ∧ v 0 = 2 * povp v R := by
  have h1 := c.dolzina; have h2 := c.viskoznost
  refine ⟨⟨-(d / (4 * μ * L)), d / (4 * μ * L) * R ^ 2, neg_neg_of_pos (by positivity), fun r hr => by rw [profil c r hr]; ring⟩, (hagen_poiseuille c hd).1, by rw [(povp_v c).2.1]; ring⟩

example := parabola_povzetek cev1 (by norm_num)

/-- Hagen-Poiseuillov zakon s pogoji strukture `Cev`; pretok je Q = v̄·πR².
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#hp-povzetek
besedilo: »Hagen-Poiseuille (laminarno, polno razvito): $\Delta p = \dfrac{32\mu L \bar v}{D^2}$.« -/
theorem hp_povzetek {μ d L R : ℝ} {v τ : ℝ → ℝ} (c : Cev μ d L R v τ) (vp D : ℝ) (hv : vp * (π * R ^ 2) = pretok v R) (hD : R = D / 2) : d = 32 * μ * L * vp / D ^ 2 := by
  have h3 := c.polmer.ne'; have h4 := pi_pos.ne'
  have e : vp = povp v R := by rw [povp, eq_div_iff (by positivity), hv]
  rw [e, show D = 2 * R by linarith]; exact hp c

example := hp_povzetek cev1 2 4 (by rw [(pretok_v cev1).2]; ring) (by norm_num)

/-- Neodvisnost od enot, razmerje napetosti in oblika s pretokom Q skozi okroglo cev.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#re-pretok
besedilo: »dokaz, da je brezdimenzijsko, razlago kot razmerje sil in obliko $\mathrm{Re} = \dfrac{4\rho Q}{\pi\mu D}$.« -/
theorem re_pretok (ρ v D μ : ℝ) (hv : v ≠ 0) (hD : D ≠ 0) :
    (∀ M L T : ℝ, 0 < M → 0 < L → 0 < T → Re (ρ * (M * L⁻¹ ^ 3)) (v * (L * T⁻¹)) (D * L) (μ * (M * L⁻¹ * T⁻¹)) = Re ρ v D μ) ∧ ρ * v ^ 2 / (μ * v / D) = Re ρ v D μ ∧
      ∀ Q, v = Q / presek D → Re ρ v D μ = 4 * ρ * Q / (π * μ * D) := by
  refine ⟨fun M L T hM hL hT => (brez_dimenzije M L T hM hL hT).2 ρ v D μ, ?_, fun Q h => by rw [h]; exact Re_pretok ρ Q D μ hD⟩
  rw [Re]; rcases eq_or_ne μ 0 with rfl | h
  · simp
  · field_simp

example := (re_pretok 998 0.8 0.025 0.001 (by norm_num) (by norm_num)).1 1000 100 60 (by norm_num) (by norm_num) (by norm_num)
example := (re_pretok 998 0.8 0.025 0.001 (by norm_num) (by norm_num)).2.2 (0.8 * presek 0.025) (by rw [presek]; have := pi_pos; field_simp)

/-- Trije izidi izpeljave.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#hp-za-izpit
besedilo: »parabolični profil, $\bar v = v_\mathrm{max}/2$ in $\Delta p = \dfrac{32\mu L\bar v}{D^2}$« -/
theorem hp_za_izpit {μ d L R D : ℝ} {v τ : ℝ → ℝ} (c : Cev μ d L R v τ) (hD : D = 2 * R) :
    (∀ r ∈ Icc 0 R, v r = d / (4 * μ * L) * (R ^ 2 - r ^ 2)) ∧ povp v R = v 0 / 2 ∧ d = 32 * μ * L * povp v R / D ^ 2 := ⟨profil c, (povp_v c).2.1, tlacni_padec c hD⟩

example := (hp_za_izpit cev1 (D := 4) (by norm_num)).1 1 (by constructor <;> norm_num)

/-! ## Naloga 1: viskoznost olja -/

/-- Pretvorba enot.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#meritev-enote
besedilo: »Enote: $Q = \dfrac{0{,}30 \cdot 10^{-3}}{60}\,\mathrm{m^3/s} = 5{,}0 \cdot 10^{-6}\,\mathrm{m^3/s}$, $D = 0{,}012\,\mathrm{m}$, $\Delta p = 1200\,\mathrm{Pa}$.« -/
theorem meritev_enote : 0.30 * liter / 60 = 0.30 * 10⁻¹ ^ 3 / 60 ∧ 0.30 * liter / 60 = 5.0 * 10⁻¹ ^ 6 ∧ 12 * 10⁻¹ ^ 3 = (0.012 : ℝ) ∧ 1.2 * 10 ^ 3 = (1200 : ℝ) := by
  refine ⟨rfl, ?_, ?_, ?_⟩ <;> norm_num [liter]

/-- Meritev: laminaren tok olja skozi cev s premerom 12 mm in dolžino 3 m pri tlačnem padcu 1200 Pa in pretoku 0,30 L/min. Viskoznost in povprečna hitrost sta s tem določeni.
pomozno -/
theorem meritev {μ : ℝ} {v τ : ℝ → ℝ} (c : Cev μ 1200 3 0.006 v τ) (h : pretok v 0.006 = 0.30 * liter / 60) : μ = 0.01296 * π ∧ povp v 0.006 = 5 / (36 * π) := by
  have h4 := pi_pos.ne'; have h2 := c.viskoznost.ne'
  have e := (pretok_v c).2
  rw [h, liter] at e
  constructor
  · field_simp at e; norm_num at e; linarith
  · rw [povp, h, liter]; field_simp; norm_num

/-- pomozno -/
theorem meritev_zgled : pretok (fun r => 1200 / (4 * (0.01296 * π) * 3) * (0.006 ^ 2 - r ^ 2)) 0.006 = 0.30 * liter / 60 := by
  have := pi_pos
  rw [(pretok_v (cev_zgled (μ := 0.01296 * π) (L := 3) (R := 0.006) 1200 (by positivity) (by norm_num) (by norm_num))).2, liter]; field_simp; norm_num
/-- pomozno -/
theorem meritev_cev : Cev (0.01296 * π) 1200 3 0.006 (fun r => 1200 / (4 * (0.01296 * π) * 3) * (0.006 ^ 2 - r ^ 2)) (fun r => 1200 * r / (2 * 3)) :=
  cev_zgled 1200 (by have := pi_pos; positivity) (by norm_num) (by norm_num)

/-- pomozno -/
theorem ulomek {x y : ℝ} (hy : 0 < y) (a e : ℝ) (h1 : (a - e) * y ≤ x) (h2 : x ≤ (a + e) * y) : |x / y - a| ≤ e := by
  rw [abs_le]
  have := (le_div_iff₀ hy).2 h1; have := (div_le_iff₀ hy).2 h2
  constructor <;> linarith

/-- Presek in povprečna hitrost.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#meritev-hitrost
besedilo: »Presek $A = \dfrac{\pi \cdot 0{,}012^2}{4} \approx 1{,}131 \cdot 10^{-4}\,\mathrm{m^2}$, povprečna hitrost $\bar v = \dfrac{Q}{A} \approx 0{,}0442\,\mathrm{m/s}$.« -/
theorem meritev_hitrost {μ : ℝ} {v τ : ℝ → ℝ} (c : Cev μ 1200 3 0.006 v τ) (h : pretok v 0.006 = 0.30 * liter / 60) :
    presek 0.012 = π * 0.012 ^ 2 / 4 ∧ |presek 0.012 - 1.131 * 10⁻¹ ^ 4| ≤ 0.0005 * 10⁻¹ ^ 4 ∧ povp v 0.006 = 0.30 * liter / 60 / presek 0.012 ∧ |povp v 0.006 - 0.0442| ≤ 0.00005 := by
  have p := pi_meji; have p0 := pi_pos
  refine ⟨rfl, ?_, ?_, ?_⟩
  · rw [presek, abs_le]; constructor <;> norm_num <;> linarith
  · rw [povp, h, presek]; congr 1; ring
  · rw [(meritev c h).2]; refine ulomek (by positivity) _ _ ?_ ?_ <;> norm_num <;> linarith

example := meritev_hitrost (meritev_cev) (meritev_zgled)

/-- Dinamična viskoznost iz obrnjenega Hagen-Poiseuillovega zakona.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#meritev-viskoznost
besedilo: »Hagen-Poiseuillov zakon obrnemo na viskoznost: $\mu = \dfrac{\Delta p\, D^2}{32\, L\, \bar v} = \dfrac{1200 \cdot 0{,}012^2}{32 \cdot 3{,}0 \cdot 0{,}04421}\,\mathrm{Pa\cdot s} \approx 0{,}0407\,\mathrm{Pa \cdot s}$.« -/
theorem meritev_viskoznost {μ : ℝ} {v τ : ℝ → ℝ} (c : Cev μ 1200 3 0.006 v τ) (h : pretok v 0.006 = 0.30 * liter / 60) :
    μ = 1200 * 0.012 ^ 2 / (32 * 3 * povp v 0.006) ∧ |povp v 0.006 - 0.04421| ≤ 0.000005 ∧ |μ - 0.0407| ≤ 0.00005 ∧ |1200 * 0.012 ^ 2 / (32 * 3.0 * 0.04421) - (0.0407 : ℝ)| ≤ 0.00005 := by
  have p := pi_meji; have p0 := pi_pos
  obtain ⟨m, w⟩ := meritev c h
  refine ⟨by rw [m, w]; field_simp; norm_num, ?_, ?_, by rw [abs_le]; constructor <;> norm_num⟩
  · rw [w]; refine ulomek (by positivity) _ _ ?_ ?_ <;> norm_num <;> linarith
  · rw [m, abs_le]; constructor <;> norm_num <;> linarith

example := meritev_viskoznost (meritev_cev) (meritev_zgled)

/-- Kinematična viskoznost.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#meritev-kinematicna
besedilo: »$\nu = \dfrac{\mu}{\rho} = \dfrac{0{,}04072}{880}\,\mathrm{m^2/s} \approx 4{,}63 \cdot 10^{-5}\,\mathrm{m^2/s}$.« -/
theorem meritev_kinematicna {μ : ℝ} {v τ : ℝ → ℝ} (c : Cev μ 1200 3 0.006 v τ) (h : pretok v 0.006 = 0.30 * liter / 60) :
    |μ - 0.04072| ≤ 0.000005 ∧ |μ / 880 - 4.63 * 10⁻¹ ^ 5| ≤ 0.005 * 10⁻¹ ^ 5 ∧ |0.04072 / 880 - (4.63 * 10⁻¹ ^ 5 : ℝ)| ≤ 0.005 * 10⁻¹ ^ 5 := by
  have p := pi_meji
  rw [(meritev c h).1]
  refine ⟨?_, ?_, ?_⟩ <;> rw [abs_le] <;> constructor <;> norm_num <;> linarith

example := meritev_kinematicna (meritev_cev) (meritev_zgled)

/-- Preverba predpostavke o laminarnem toku.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#meritev-preverba
besedilo: »Preverba: $\mathrm{Re} = \dfrac{\bar v D}{\nu} = \dfrac{0{,}04421 \cdot 0{,}012}{4{,}627 \cdot 10^{-5}} \approx 11{,}5 < 2100$, tok je laminaren in uporaba zakona je upravičena.« -/
theorem meritev_preverba {μ : ℝ} {v τ : ℝ → ℝ} (c : Cev μ 1200 3 0.006 v τ) (h : pretok v 0.006 = 0.30 * liter / 60) :
    Re 880 (povp v 0.006) 0.012 μ = povp v 0.006 * 0.012 / (μ / 880) ∧ |Re 880 (povp v 0.006) 0.012 μ - 11.5| ≤ 0.05 ∧ Laminaren (Re 880 (povp v 0.006) 0.012 μ) ∧
      |0.04421 * 0.012 / (4.627 * 10⁻¹ ^ 5) - (11.5 : ℝ)| ≤ 0.05 := by
  have p := pi_kv; have p0 := pi_pos
  obtain ⟨m, w⟩ := meritev c h
  have e : Re 880 (povp v 0.006) 0.012 μ = (52.8 / 0.46656) / π ^ 2 := by rw [m, w, Re]; field_simp; norm_num
  have k : |Re 880 (povp v 0.006) 0.012 μ - 11.5| ≤ 0.05 := by rw [e]; refine ulomek (by positivity) _ _ ?_ ?_ <;> norm_num <;> linarith
  refine ⟨(re_obliki _ _ _ _ _ (by norm_num) rfl).2, k, ?_, by rw [abs_le]; constructor <;> norm_num⟩
  rw [Laminaren]; linarith [(abs_le.1 k).2]

example := meritev_preverba (meritev_cev) (meritev_zgled)

/-- Mejna hitrost pri Re = 2100 za izmerjeno viskoznost.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#meja-hitrost
besedilo: »Mejna hitrost: $\bar v_\mathrm{krit} = \dfrac{2100\, \nu}{D} = \dfrac{2100 \cdot 4{,}627 \cdot 10^{-5}}{0{,}012}\,\mathrm{m/s} \approx 8{,}10\,\mathrm{m/s}$.« -/
theorem meja_hitrost {μ : ℝ} {v τ : ℝ → ℝ} (c : Cev μ 1200 3 0.006 v τ) (h : pretok v 0.006 = 0.30 * liter / 60) (w : ℝ) (hw : Re 880 w 0.012 μ = 2100) :
    w = 2100 * (μ / 880) / 0.012 ∧ |w - 8.10| ≤ 0.005 ∧ |2100 * (4.627 * 10⁻¹ ^ 5) / 0.012 - (8.10 : ℝ)| ≤ 0.005 := by
  have p := pi_meji
  have e : w = 2100 * (μ / 880) / 0.012 := by rw [(obrnjeni_re _ _ _ _ _ (by norm_num) (by norm_num) c.viskoznost).1 hw]; ring
  refine ⟨e, ?_, by rw [abs_le]; constructor <;> norm_num⟩
  rw [e, (meritev c h).1, abs_le]; constructor <;> norm_num <;> linarith

/-- pomozno -/
theorem meja_zgled : Re 880 (2100 * (0.01296 * π) / (880 * 0.012)) 0.012 (0.01296 * π) = 2100 :=
  (obrnjeni_re _ _ _ _ _ (by norm_num) (by norm_num) (by have := pi_pos; positivity)).2 rfl

example := meja_hitrost (meritev_cev) (meritev_zgled) _ (meja_zgled)

/-- Mejni pretok.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#meja-pretok
besedilo: »Pretok: $Q = \bar v_\mathrm{krit} A \approx 8{,}097 \cdot 1{,}131 \cdot 10^{-4}\,\mathrm{m^3/s} \approx 9{,}16 \cdot 10^{-4}\,\mathrm{m^3/s} \approx 55\,\mathrm{L/min}$.« -/
theorem meja_pretok {μ : ℝ} {v τ : ℝ → ℝ} (c : Cev μ 1200 3 0.006 v τ) (h : pretok v 0.006 = 0.30 * liter / 60) (w : ℝ) (hw : Re 880 w 0.012 μ = 2100) :
    |w - 8.097| ≤ 0.0005 ∧ |w * presek 0.012 - 9.16 * 10⁻¹ ^ 4| ≤ 0.005 * 10⁻¹ ^ 4 ∧ |w * presek 0.012 * 60 / liter - 55| ≤ 0.5 ∧
      |8.097 * (1.131 * 10⁻¹ ^ 4) - (9.16 * 10⁻¹ ^ 4 : ℝ)| ≤ 0.005 * 10⁻¹ ^ 4 := by
  have p := pi_meji; have p2 := pi_kv
  have e := (meja_hitrost c h w hw).1
  rw [(meritev c h).1] at e
  have k : w * presek 0.012 = 2100 * 0.01296 * 0.000036 / (880 * 0.012) * π ^ 2 := by rw [e, presek]; ring_nf
  refine ⟨?_, ?_, ?_, by rw [abs_le]; constructor <;> norm_num⟩
  · rw [e, abs_le]; constructor <;> norm_num <;> linarith
  · rw [k, abs_le]; constructor <;> norm_num <;> linarith
  · rw [k, liter, abs_le]; constructor <;> norm_num <;> linarith

example := meja_pretok (meritev_cev) (meritev_zgled) _ (meja_zgled)

/-- V isti cevi z istim oljem sta tlačna padca v razmerju povprečnih hitrosti; pri mejni hitrosti (Re = 2100) je tlačni padec približno 2,2·10⁵ Pa.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#meja-tlak
besedilo: »V laminarnem toku je $\Delta p$ sorazmeren z $\bar v$, zato $\Delta p = 1200\,\mathrm{Pa} \cdot \dfrac{8{,}097}{0{,}04421} \approx 2{,}2 \cdot 10^5\,\mathrm{Pa}$.« -/
theorem meja_tlak {μ d : ℝ} {v τ v' τ' : ℝ → ℝ} (c : Cev μ 1200 3 0.006 v τ) (h : pretok v 0.006 = 0.30 * liter / 60) (c' : Cev μ d 3 0.006 v' τ')
    (hw : Re 880 (povp v' 0.006) 0.012 μ = 2100) : d = 1200 * (povp v' 0.006 / povp v 0.006) ∧ |d - 2.2 * 10 ^ 5| ≤ 0.05 * 10 ^ 5 ∧ |1200 * (8.097 / 0.04421) - (2.2 * 10 ^ 5 : ℝ)| ≤ 0.05 * 10 ^ 5 := by
  have p2 := pi_kv; have p0 := pi_pos
  obtain ⟨m, w⟩ := meritev c h
  have e := (meja_hitrost c h _ hw).1
  have q : d = 1200 * (povp v' 0.006 / povp v 0.006) := by
    rw [(povp_v c').1, (povp_v c).1]; have := c.viskoznost.ne'; field_simp
  refine ⟨q, ?_, by rw [abs_le]; constructor <;> norm_num⟩
  have k : d = 1200 * 2100 * 0.01296 * 7.2 / (880 * 0.012) * π ^ 2 := by rw [q, e, w, m]; field_simp; norm_num
  rw [k, abs_le]; constructor <;> norm_num <;> linarith

/-- pomozno -/
theorem meja_cev : Re 880 (povp (fun r => 32 * (0.01296 * π) * 3 * (2100 * (0.01296 * π) / (880 * 0.012)) / 0.012 ^ 2 / (4 * (0.01296 * π) * 3) * (0.006 ^ 2 - r ^ 2)) 0.006) 0.012 (0.01296 * π) = 2100 := by
  have p := pi_pos
  rw [(povp_v (cev_zgled (μ := 0.01296 * π) (L := 3) (R := 0.006) _ (by positivity) (by norm_num) (by norm_num))).1]
  refine Eq.trans ?_ meja_zgled
  congr 1; field_simp; norm_num

example := meja_tlak (meritev_cev) (meritev_zgled) (cev_zgled _ (by have := pi_pos; positivity) (by norm_num) (by norm_num)) (meja_cev)

/-! ## Naloga 2: izpeljava po korakih -/

/-- Strižna napetost na valju s polmerom r > 0 iz ravnovesja sil.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#valj-sile
besedilo: »Ravnovesje sil na valj s polmerom $r$ in dolžino $L$: $\Delta p\,\pi r^2 = \tau\, 2\pi r L$, torej $\tau = \dfrac{\Delta p\, r}{2L}$.« -/
theorem valj_sile (d r L t : ℝ) (hr : 0 < r) (hL : 0 < L) : d * (π * r ^ 2) = t * (2 * π * r * L) ↔ t = d * r / (2 * L) := by
  have h := pi_pos
  rw [eq_div_iff (by positivity)]
  constructor
  · intro e; exact mul_right_cancel₀ (mul_pos h hr).ne' (by linear_combination -e)
  · intro e; linear_combination -(π * r) * e

example := valj_sile 4 1 1 2 (by norm_num) (by norm_num)

/-- Odvod hitrosti, integrirani profil in hitrost v osi.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#valj-profil
besedilo: »S $\tau = -\mu\dfrac{\mathrm{d}v}{\mathrm{d}r}$: $\dfrac{\mathrm{d}v}{\mathrm{d}r} = -\dfrac{\Delta p\, r}{2\mu L}$; integracija z $v(R) = 0$ da $v(r) = \dfrac{\Delta p}{4\mu L}(R^2 - r^2)$, parabolo z $v_\mathrm{max} = \dfrac{\Delta p R^2}{4\mu L}$ v osi.« -/
theorem valj_profil {μ d L R : ℝ} {v τ : ℝ → ℝ} (c : Cev μ d L R v τ) (hd : 0 < d) :
    (∀ r ∈ Ioo 0 R, deriv v r = -(d * r / (2 * μ * L))) ∧ (∀ r ∈ Icc 0 R, v r = d / (4 * μ * L) * (R ^ 2 - r ^ 2)) ∧ v 0 = d * R ^ 2 / (4 * μ * L) ∧ IsGreatest (v '' Icc 0 R) (v 0) :=
  ⟨fun r hr => (naklon c r hr).deriv, profil c, (povp_v c).2.2, (hagen_poiseuille c hd).1⟩

example := (valj_profil cev1 (by norm_num)).1 1 (by constructor <;> norm_num)
example := (valj_profil cev1 (by norm_num)).2.1 1 (by constructor <;> norm_num)

/-- Pretok kot integral hitrosti po kolobarjih.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#valj-pretok
besedilo: »$Q = \int_0^R v(r)\,2\pi r\,\mathrm{d}r = \dfrac{2\pi \Delta p}{4\mu L}\left(\dfrac{R^4}{2} - \dfrac{R^4}{4}\right) = \dfrac{\pi\Delta p R^4}{8\mu L}$.« -/
theorem valj_pretok {μ d L R : ℝ} {v τ : ℝ → ℝ} (c : Cev μ d L R v τ) :
    (∫ r in 0..R, v r * (2 * π * r)) = 2 * π * d / (4 * μ * L) * (R ^ 4 / 2 - R ^ 4 / 4) ∧ 2 * π * d / (4 * μ * L) * (R ^ 4 / 2 - R ^ 4 / 4) = π * d * R ^ 4 / (8 * μ * L) :=
  ⟨(pretok_v c).1, by rw [← (pretok_v c).1]; exact (pretok_v c).2⟩

example := valj_pretok cev1

/-- Povprečna hitrost.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#valj-povprecna
besedilo: »$\bar v = \dfrac{Q}{\pi R^2} = \dfrac{\Delta p R^2}{8\mu L} = \dfrac{v_\mathrm{max}}{2}$.« -/
theorem valj_povprecna {μ d L R : ℝ} {v τ : ℝ → ℝ} (c : Cev μ d L R v τ) :
    (∫ r in 0..R, v r * (2 * π * r)) / (π * R ^ 2) = d * R ^ 2 / (8 * μ * L) ∧ d * R ^ 2 / (8 * μ * L) = v 0 / 2 := by
  refine ⟨(povp_v c).1, ?_⟩
  rw [← (povp_v c).1]; exact (povp_v c).2.1

example := valj_povprecna cev1

/-- Tlačni padec iz povprečne hitrosti, s polmerom in s premerom.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#valj-tlak
besedilo: »Iz koraka 5: $\Delta p = \dfrac{8\mu L\bar v}{R^2}$, z $R = D/2$ pa $\Delta p = \dfrac{32\mu L\bar v}{D^2}$.« -/
theorem valj_tlak {μ d L R D : ℝ} {v τ : ℝ → ℝ} (c : Cev μ d L R v τ) (hD : R = D / 2) : d = 8 * μ * L * povp v R / R ^ 2 ∧ d = 32 * μ * L * povp v R / D ^ 2 := by
  have h1 := c.dolzina.ne'; have h2 := c.viskoznost.ne'; have h3 := c.polmer.ne'
  exact ⟨by rw [(povp_v c).1]; field_simp, tlacni_padec c (by linarith)⟩

example := valj_tlak cev1 (D := 4) (by norm_num)

/-- Povprečna hitrost in Re vode iz pretoka 10 L/min skozi cev s premerom 2 cm.
pomozno -/
theorem voda_deset : 10 * liter / 60 / presek 0.020 = 5 / (3 * π) ∧ Re 998 (10 * liter / 60 / presek 0.020) 0.020 0.001 = 99800 / (3 * π) := by
  have p := pi_pos.ne'
  have e : 10 * liter / 60 / presek 0.020 = 5 / (3 * π) := by rw [liter, presek]; field_simp; norm_num
  exact ⟨e, by rw [e, Re]; field_simp; norm_num⟩

/-- Preverba za vodo: pretok, povprečna hitrost in Re (tudi z zaokroženo hitrostjo).
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#voda-preverba
besedilo: »Preverba za vodo: $Q = 1{,}667 \cdot 10^{-4}\,\mathrm{m^3/s}$, $\bar v = \dfrac{4Q}{\pi D^2} \approx 0{,}531\,\mathrm{m/s}$, $\mathrm{Re} = \dfrac{998 \cdot 0{,}5305 \cdot 0{,}020}{0{,}001} \approx 1{,}06 \cdot 10^4$.« -/
theorem voda_preverba : |10 * liter / 60 - 1.667 * 10⁻¹ ^ 4| ≤ 0.0005 * 10⁻¹ ^ 4 ∧ 10 * liter / 60 / presek 0.020 = 4 * (10 * liter / 60) / (π * 0.020 ^ 2) ∧
    |10 * liter / 60 / presek 0.020 - 0.531| ≤ 0.0005 ∧ |Re 998 (10 * liter / 60 / presek 0.020) 0.020 0.001 - 1.06 * 10 ^ 4| ≤ 0.005 * 10 ^ 4 ∧
    |998 * 0.5305 * 0.020 / 0.001 - (1.06 * 10 ^ 4 : ℝ)| ≤ 0.005 * 10 ^ 4 := by
  have p := pi_meji; have p0 := pi_pos
  refine ⟨by rw [liter, abs_le]; constructor <;> norm_num, by rw [presek]; field_simp, ?_, ?_, by rw [abs_le]; constructor <;> norm_num⟩
  · rw [voda_deset.1]; refine ulomek (by positivity) _ _ ?_ ?_ <;> norm_num <;> linarith
  · rw [voda_deset.2]; refine ulomek (by positivity) _ _ ?_ ?_ <;> norm_num <;> linarith

/-- Odgovor: profil, povprečna hitrost in tlačni padec; za vodo je Re nad mejo turbulentnega toka, zato pogoj laminarnosti ni izpolnjen.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#voda-odgovor
besedilo: »Odgovor: profil je parabola, $\bar v = v_\mathrm{max}/2$ in $\Delta p = 32\mu L\bar v/D^2$; za to vodo zakona ne smemo uporabiti, ker je $\mathrm{Re} \approx 10\,600 > 4000$ in je tok turbulenten.« -/
theorem voda_odgovor {μ d L R D : ℝ} {v τ : ℝ → ℝ} (c : Cev μ d L R v τ) (hD : D = 2 * R) :
    (∀ r ∈ Icc 0 R, v r = d / (4 * μ * L) * (R ^ 2 - r ^ 2)) ∧ povp v R = v 0 / 2 ∧ d = 32 * μ * L * povp v R / D ^ 2 ∧
      |Re 998 (10 * liter / 60 / presek 0.020) 0.020 0.001 - 10600| ≤ 50 ∧ Turbulenten (Re 998 (10 * liter / 60 / presek 0.020) 0.020 0.001) ∧
      ¬ Laminaren (Re 998 (10 * liter / 60 / presek 0.020) 0.020 0.001) := by
  have k := voda_preverba.2.2.2.1
  norm_num at k
  have k' := (abs_le.1 k).1
  refine ⟨profil c, (povp_v c).2.1, tlacni_padec c hD, by norm_num; exact k, ?_, ?_⟩
  · rw [Turbulenten]; norm_num at k' ⊢; linarith
  · rw [Laminaren]; norm_num at k' ⊢; linarith

example := (voda_odgovor cev1 (D := 4) (by norm_num)).1 1 (by constructor <;> norm_num)

/-! ## Uporaba, natančneje in Preveri se -/

/-- Kapilarni viskozimeter: prostornina V izteče v času t skozi navpično kapilaro, tlačni padec je hidrostatični tlak ρgh; h (srednja višina stolpca) je pri vseh meritvah ista. Konstanta K
je odvisna le od naprave in V, ne od tekočine.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#viskozimeter
besedilo: »Po Hagen-Poiseuillu je čas iztekanja sorazmeren s kinematično viskoznostjo, $\nu = K t$« -/
theorem viskozimeter {L R g h V : ℝ} (hg : 0 < g) (hh : 0 < h) (hV : 0 < V) :
    ∃ K, ∀ (μ ρ t : ℝ) (v τ : ℝ → ℝ), Cev μ (ρ * g * h) L R v τ → 0 < ρ → 0 < t → pretok v R * t = V → 0 < K ∧ μ / ρ = K * t := by
  refine ⟨π * g * h * R ^ 4 / (8 * L * V), fun μ ρ t v τ c hρ ht e => ?_⟩
  have h1 := c.dolzina; have h2 := c.viskoznost; have h3 := c.polmer; have h4 := pi_pos
  refine ⟨by positivity, ?_⟩
  rw [(pretok_v c).2] at e
  rw [← e]; field_simp

example := viskozimeter (L := 1) (R := 2) (g := 4) (h := 1) (V := 8 * π) (by norm_num) (by norm_num) (by have := pi_pos; positivity)
/-- pomozno -/
theorem viskozimeter_podatki : pretok (fun r => 1 * 4 * 1 / (4 * 1 * 1) * (2 ^ 2 - r ^ 2)) 2 * 1 = 8 * π := by
  rw [(pretok_v (cev_zgled (μ := 1) (L := 1) (R := 2) (1 * 4 * 1) (by norm_num) (by norm_num) (by norm_num))).2]; ring

/-- Povprečna hitrost iz pretoka skozi okroglo cev.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#hitrost-iz-pretoka
besedilo: »Če je dan pretok, izračunaj $v = \dfrac{4Q}{\pi D^2}$.« -/
theorem hitrost_iz_pretoka (Q D v : ℝ) (hD : 0 < D) : v * presek D = Q ↔ v = 4 * Q / (π * D ^ 2) := by
  have := pi_pos
  rw [presek, eq_div_iff (by positivity)]; constructor <;> intro h <;> linarith

example := hitrost_iz_pretoka 0.002 0.05 1 (by norm_num)

/-- Voda z ν = 10⁻⁶: Re = 10⁶ v D.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#voda-obcutek
besedilo: »Primer za občutek pri vodi ($\nu \approx 10^{-6}\,\mathrm{m^2/s}$): $\mathrm{Re} \approx 10^6 \cdot v \cdot D$ (z $v$ v m/s in $D$ v m). Za cev $D = 0{,}02\,\mathrm{m}$ in $v = 1\,\mathrm{m/s}$ to da $\mathrm{Re} \approx 20\,000$« -/
theorem voda_obcutek (ρ μ : ℝ) (hρ : ρ ≠ 0) (h : μ / ρ = 10⁻¹ ^ 6) : (∀ v D, Re ρ v D μ = 10 ^ 6 * v * D) ∧ Re ρ 1 0.02 μ = 20000 := by
  have k : ∀ v D, Re ρ v D μ = 10 ^ 6 * v * D := fun v D => by rw [kanal_obrazec v D _ ρ μ hρ h]; norm_num; ring
  exact ⟨k, by rw [k]; norm_num⟩

example := voda_obcutek 1000 0.001 (by norm_num) (by norm_num)

/-- Darcy-Weisbachov koeficient f v laminarnem toku skozi `Cev` (d > 0, zato je povprečna hitrost pozitivna).
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#koeficient-trenja
besedilo: »Tlačne izgube v cevi zapišemo z Darcy-Weisbachovo enačbo $\Delta p = f\,\dfrac{L}{D}\,\dfrac{\rho \bar v^2}{2}$. Primerjava s Hagen-Poiseuillovim zakonom da za laminarni tok $f = \dfrac{64\mu}{\rho \bar v D} = \dfrac{64}{\mathrm{Re}}$« -/
theorem koeficient_trenja {μ d L R ρ : ℝ} {v τ : ℝ → ℝ} (c : Cev μ d L R v τ) (hd : 0 < d) (hρ : 0 < ρ) (f : ℝ) :
    (d = f * (L / (2 * R)) * (ρ * povp v R ^ 2 / 2) ↔ f = 64 * μ / (ρ * povp v R * (2 * R))) ∧ 64 * μ / (ρ * povp v R * (2 * R)) = 64 / Re ρ (povp v R) (2 * R) μ := by
  have h1 := c.dolzina; have h2 := c.viskoznost; have h3 := c.polmer
  have w : 0 < povp v R := by rw [(povp_v c).1]; positivity
  have e := hp c
  constructor
  · have k : f * (L / (2 * R)) * (ρ * povp v R ^ 2 / 2) = f * (ρ * povp v R * (2 * R)) * (L * povp v R / (2 * (2 * R) ^ 2)) := by field_simp
    have k' : d = 64 * μ * (L * povp v R / (2 * (2 * R) ^ 2)) := by nth_rewrite 1 [e]; ring
    have hp' : 0 < L * povp v R / (2 * (2 * R) ^ 2) := by positivity
    rw [eq_div_iff (by positivity), k, k']
    constructor
    · intro q; exact (mul_right_cancel₀ hp'.ne' q).symm
    · intro q; rw [q]
  · rw [Re, div_div_eq_mul_div]

example := koeficient_trenja (ρ := 1) cev1 (by norm_num) (by norm_num) 8

/-- Hidravlični premer kroga: ploščina πD²/4, obseg πD.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#hidravlicni-premer
besedilo: »$D_h = \dfrac{4A}{O}$ ($A$ presek, $O$ omočeni obseg). Za krog da $D_h = D$.« -/
theorem hidravlicni_premer (D : ℝ) (hD : 0 < D) : (MeasureTheory.volume (Metric.ball (0 : EuclideanSpace ℝ (Fin 2)) (D / 2))).toReal = presek D ∧ 4 * presek D / (π * D) = D := by
  have := pi_pos
  refine ⟨?_, by rw [presek]; field_simp⟩
  rw [EuclideanSpace.volume_ball_fin_two, ENNReal.toReal_mul, ENNReal.toReal_pow, ENNReal.toReal_ofReal (by positivity), ENNReal.toReal_ofReal pi_pos.le, presek]
  ring

example := hidravlicni_premer 0.02 (by norm_num)

/-- Razmerje vztrajnostne napetosti ρv² in viskozne μv/D (tekočina teče, v in D nista 0).
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#vztrajnost-in-trenje
besedilo: »$\mathrm{Re} = \dfrac{\rho v D}{\mu}$ primerja vztrajnost ($\rho v^2$) z viskoznim trenjem ($\mu v/D$)« -/
theorem vztrajnost_in_trenje (ρ v D μ : ℝ) (hv : v ≠ 0) (hD : D ≠ 0) (hμ : μ ≠ 0) : Re ρ v D μ = ρ * v * D / μ ∧ ρ * v ^ 2 / (μ * v / D) = Re ρ v D μ := by
  refine ⟨rfl, ?_⟩
  rw [Re]; field_simp

example := vztrajnost_in_trenje 998 0.8 0.025 0.001 (by norm_num) (by norm_num) (by norm_num)

/-- Nepretvorjena viskoznost (2 namesto 0,002) da 10, kar ni pravi izid 10 000.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#napaka-cp
besedilo: »Tako dobiš, če cP vstaviš kot $\mathrm{Pa \cdot s}$. $2\,\mathrm{cP} = 0{,}002\,\mathrm{Pa \cdot s}$.« -/
theorem napaka_cp : Re 1000 0.5 0.04 2 = 10 ∧ 2 * cP = 0.002 ∧ Re 1000 0.5 0.04 (2 * cP) ≠ 10 := by
  refine ⟨?_, ?_, ?_⟩ <;> norm_num [Re, cP, poise]

/-- Pravi izid.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#kapljevina-re
besedilo: »$\mathrm{Re} = \dfrac{1000 \cdot 0{,}5 \cdot 0{,}04}{0{,}002} = 10\,000$. Tok je turbulenten.« -/
theorem kapljevina_re : Re 1000 0.5 (4 * cm) (2 * cP) = 1000 * 0.5 * 0.04 / 0.002 ∧ Re 1000 0.5 (4 * cm) (2 * cP) = 10000 ∧ Turbulenten (Re 1000 0.5 (4 * cm) (2 * cP)) := by
  refine ⟨?_, ?_, ?_⟩ <;> norm_num [Re, cP, poise, cm, Turbulenten]

/-- Gostota, upoštevana dvakrat, da 900 000; pravi izid je vD/ν = 1000.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#napaka-gostota
besedilo: »Gostoto si vstavil še enkrat. V $\nu$ je že vsebovana: $\mathrm{Re} = \dfrac{vD}{\nu}$.« -/
theorem napaka_gostota (μ : ℝ) (h : μ / 900 = 1.0 * 10⁻¹ ^ 4) :
    Re 900 1.0 (10 * cm) (μ / 900) = 900000 ∧ Re 900 1.0 (10 * cm) μ = 1.0 * (10 * cm) / (1.0 * 10⁻¹ ^ 4) ∧ Re 900 1.0 (10 * cm) (μ / 900) ≠ Re 900 1.0 (10 * cm) μ := by
  have e := kanal_obrazec 1.0 (10 * cm) _ 900 μ (by norm_num) h
  rw [e, h]; refine ⟨?_, rfl, ?_⟩ <;> norm_num [Re, cm]

example := napaka_gostota 0.09 (by norm_num)

/-- Olje z ν = 10⁻⁴: Re = 1000, laminarno.
trditev: UNI-ULFKKT-KI1/viskoznost-in-reynoldsovo-stevilo#olje-laminarno
besedilo: »$\mathrm{Re} = \dfrac{1{,}0 \cdot 0{,}10}{1{,}0 \cdot 10^{-4}} = 1000 < 2100$, tok je laminaren.« -/
theorem olje_laminarno (μ : ℝ) (h : μ / 900 = 1.0 * 10⁻¹ ^ 4) : (1.0 * 0.10 / (1.0 * 10⁻¹ ^ 4) : ℝ) = 1000 ∧ Re 900 1.0 (10 * cm) μ = 1000 ∧ Laminaren (Re 900 1.0 (10 * cm) μ) := by
  have e : Re 900 1.0 (10 * cm) μ = 1000 := by rw [kanal_obrazec 1.0 (10 * cm) _ 900 μ (by norm_num) h]; norm_num [cm]
  rw [e, Laminaren]; norm_num

example := olje_laminarno 0.09 (by norm_num)

end Evklid.Lekcije.UNI_ULFKKT_KI1.ViskoznostInReynoldsovoStevilo
