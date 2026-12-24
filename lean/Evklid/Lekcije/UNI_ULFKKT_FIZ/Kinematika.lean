/-
vir: content/lessons/UNI-ULFKKT-FIZ/kinematika.md
sha256: 81616831507062e76e264bd419adfcd657a9557bed0df43c669260e598c42341
Model: količine so realna števila v osnovnih enotah SI (m, s, rad); km/h je faktor `kmh` = 1000/3600, stopinje `st x` = x·π/180.
Lega je funkcija časa v vektorskem prostoru s skalarnim produktom (splošni izreki) oziroma v ravnini `Rav` (komponenti `!₂[x, y]`);
hitrost je odvod lege, pospešek odvod hitrosti, pot je dolžina krivulje ∫|v| dt. Gibanje s stalnim pospeškom `Stalni a x₀ v₀ x v` in
poševni met `Met` sta dana z odvodi in začetnimi vrednostmi, obrazci so izpeljani; čas leta je prvi pozitivni čas z y = 0, največja
višina največja vrednost y(t). Krivinski polmer tira je R = |v|/|de_t/dt| (dolžina loka na enoto zasuka tangente), smer e_n je smer
odvoda de_t/dt; razcep z e_n in R velja, kjer je tir ukrivljen (de_t/dt ≠ 0), pri ravnem tiru je a_r = 0. Čas je v obeh opazovalnih sistemih enak (Galilejeva transformacija). Zaokrožene vrednosti so dokazane z mejami, ki
ustrezajo zapisanim mestom.
Ni v Leanu: definicije pojmov same (povprečna hitrost, kotna hitrost, kotni pospešek), zgodbe in navodila za reševanje, da so vsi
inercialni sistemi enakovredni, met z zračnim uporom (najugodnejši kot pod 45°), sledenje delcem in šum, načrtovanje varnostnih razdalj,
občutek potnika v ovinku, besedila nalog, risbe in simulacije.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.UNI_ULFKKT_FIZ.Kinematika

open Real Filter Topology RealInnerProductSpace

set_option linter.unusedSimpArgs false

/-! ## Osnove -/

/-- Kilometer na uro v m/s. -/
noncomputable def kmh : ℝ := 1000 / 3600
/-- Kot x stopinj v radianih. -/
noncomputable def st (x : ℝ) : ℝ := x * π / 180
/-- Ravnina. -/
abbrev Rav := EuclideanSpace ℝ (Fin 2)

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- pomozno -/
theorem pim : 3.141592 < π ∧ π < 3.141593 := ⟨pi_gt_d6, pi_lt_d6⟩
/-- pomozno -/
theorem koren_je {a b : ℝ} (hb : 0 ≤ b) (h : b ^ 2 = a) : √a = b := by rw [← h, Real.sqrt_sq hb]
/-- pomozno -/
theorem koren_med {u lo hi : ℝ} (hhi : 0 < hi) (h1 : lo ^ 2 < u) (h2 : u < hi ^ 2) : lo < √u ∧ √u < hi :=
  ⟨Real.lt_sqrt_of_sq_lt h1, (Real.sqrt_lt' hhi).2 h2⟩
/-- pomozno -/
theorem med {y c e : ℝ} (h1 : c - e < y) (h2 : y < c + e) : |y - c| < e := abs_lt.2 ⟨by linarith, by linarith⟩
/-- pomozno -/
theorem med_del {p d c e : ℝ} (hd : 0 < d) (h1 : (c - e) * d < p) (h2 : p < (c + e) * d) : |p / d - c| < e :=
  med ((lt_div_iff₀ hd).2 h1) ((div_lt_iff₀ hd).2 h2)
/-- pomozno -/
theorem konst (f : ℝ → ℝ) (h : ∀ t, HasDerivAt f 0 t) (t s : ℝ) : f t = f s :=
  is_const_of_deriv_eq_zero (fun t => (h t).differentiableAt) (fun t => (h t).deriv) t s
/-- Odvod v ravnini po komponentah.
pomozno -/
theorem odv2 {x y : ℝ → ℝ} {x' y' t : ℝ} (hx : HasDerivAt x x' t) (hy : HasDerivAt y y' t) :
    HasDerivAt (fun t => (!₂[x t, y t] : Rav)) !₂[x', y'] t := by
  have h : HasDerivAt (fun t => (![x t, y t] : Fin 2 → ℝ)) ![x', y'] t := hasDerivAt_pi.2 fun i => by
    fin_cases i
    · simpa using hx
    · simpa using hy
  exact (EuclideanSpace.equiv (Fin 2) ℝ).symm.toContinuousLinearMap.hasFDerivAt.comp_hasDerivAt t h
/-- pomozno -/
theorem norma2 (x y : ℝ) : ‖(!₂[x, y] : Rav)‖ = √(x ^ 2 + y ^ 2) := by
  rw [EuclideanSpace.norm_eq]; simp [Fin.sum_univ_two]
/-- pomozno -/
theorem skal2 (x y x' y' : ℝ) : ⟪(!₂[x, y] : Rav), !₂[x', y']⟫ = x * x' + y * y' := by
  simp [PiLp.inner_apply, Fin.sum_univ_two]; ring
/-- pomozno -/
theorem krat2 (c x y : ℝ) : c • (!₂[x, y] : Rav) = !₂[c * x, c * y] := by
  ext i; fin_cases i <;> simp
/-- pomozno -/
theorem vsota2 (x y x' y' : ℝ) : (!₂[x, y] : Rav) + !₂[x', y'] = !₂[x + x', y + y'] := by
  ext i; fin_cases i <;> simp
/-- pomozno -/
theorem enak2 (x y x' y' : ℝ) : (!₂[x, y] : Rav) = !₂[x', y'] ↔ x = x' ∧ y = y' := by
  constructor
  · intro h; exact ⟨by simpa using congrFun (congrArg WithLp.ofLp h) 0, by simpa using congrFun (congrArg WithLp.ofLp h) 1⟩
  · rintro ⟨rfl, rfl⟩; rfl

/-- Premo gibanje s stalnim pospeškom a, začetno lego x₀ in hitrostjo v₀. -/
structure Stalni (a x₀ v₀ : ℝ) (x v : ℝ → ℝ) : Prop where
  hx : ∀ t, HasDerivAt x (v t) t
  hv : ∀ t, HasDerivAt v a t
  x0 : x 0 = x₀
  v0 : v 0 = v₀
/-- pomozno -/
theorem st_odv (a x₀ v₀ t : ℝ) : HasDerivAt (fun t => v₀ + a * t) a t ∧ HasDerivAt (fun t => x₀ + v₀ * t + 1 / 2 * a * t ^ 2) (v₀ + a * t) t :=
  ⟨(((hasDerivAt_id' t).const_mul a).const_add v₀).congr_deriv (by ring),
    ((((hasDerivAt_id' t).const_mul v₀).const_add x₀).add ((hasDerivAt_pow 2 t).const_mul (1 / 2 * a))).congr_deriv (by push_cast; ring)⟩
/-- pomozno -/
theorem st_prica (a x₀ v₀ : ℝ) : Stalni a x₀ v₀ (fun t => x₀ + v₀ * t + 1 / 2 * a * t ^ 2) (fun t => v₀ + a * t) :=
  ⟨fun t => (st_odv a x₀ v₀ t).2, fun t => (st_odv a x₀ v₀ t).1, by simp, by simp⟩
/-- pomozno -/
theorem st_resi {a x₀ v₀ : ℝ} {x v : ℝ → ℝ} (h : Stalni a x₀ v₀ x v) (t : ℝ) :
    v t = v₀ + a * t ∧ x t = x₀ + v₀ * t + 1 / 2 * a * t ^ 2 := by
  have hv : ∀ t, v t = v₀ + a * t := fun t => by
    have := konst (fun t => v t - (v₀ + a * t)) (fun t => ((h.hv t).sub (st_odv a x₀ v₀ t).1).congr_deriv (by ring)) t 0
    simp only [h.v0] at this; linarith
  refine ⟨hv t, ?_⟩
  have := konst (fun t => x t - (x₀ + v₀ * t + 1 / 2 * a * t ^ 2)) (fun t => ((h.hx t).sub (st_odv a x₀ v₀ t).2).congr_deriv (by rw [hv]; ring)) t 0
  simp only [h.x0] at this; linarith

/-- Met iz točke (0, y₀) z začetno hitrostjo v₀ pod kotom α; pospešek je (0, −g). -/
structure Met (v₀ α g y₀ : ℝ) (x y vx vy : ℝ → ℝ) : Prop where
  hx : ∀ t, HasDerivAt x (vx t) t
  hy : ∀ t, HasDerivAt y (vy t) t
  ax : ∀ t, HasDerivAt vx 0 t
  ay : ∀ t, HasDerivAt vy (-g) t
  x0 : x 0 = 0
  y0 : y 0 = y₀
  vx0 : vx 0 = v₀ * cos α
  vy0 : vy 0 = v₀ * sin α
/-- pomozno -/
theorem met {v₀ α g y₀ : ℝ} {x y vx vy : ℝ → ℝ} (h : Met v₀ α g y₀ x y vx vy) (t : ℝ) :
    x t = v₀ * cos α * t ∧ y t = y₀ + v₀ * sin α * t - 1 / 2 * g * t ^ 2 ∧ vx t = v₀ * cos α ∧ vy t = v₀ * sin α - g * t := by
  have h1 := st_resi (⟨h.hx, h.ax, h.x0, h.vx0⟩ : Stalni 0 0 (v₀ * cos α) x vx) t
  have h2 := st_resi (⟨h.hy, h.ay, h.y0, h.vy0⟩ : Stalni (-g) y₀ (v₀ * sin α) y vy) t
  refine ⟨by rw [h1.2]; ring, by rw [h2.2]; ring, by rw [h1.1]; ring, by rw [h2.1]; ring⟩
/-- pomozno -/
theorem met_prica (v₀ α g y₀ : ℝ) : Met v₀ α g y₀ (fun t => 0 + v₀ * cos α * t + 1 / 2 * 0 * t ^ 2) (fun t => y₀ + v₀ * sin α * t + 1 / 2 * -g * t ^ 2)
    (fun t => v₀ * cos α + 0 * t) (fun t => v₀ * sin α + -g * t) :=
  ⟨(st_prica 0 0 _).hx, (st_prica (-g) y₀ _).hx, (st_prica 0 0 _).hv, (st_prica (-g) y₀ _).hv, by simp, by simp, by simp, by simp⟩

/-- Čas leta: prvi pozitivni čas, ko je telo spet na višini 0. -/
def CasLeta (y : ℝ → ℝ) (T : ℝ) : Prop := IsLeast {t | 0 < t ∧ y t = 0} T
/-- Največja višina med gibanjem. -/
def Visina (y : ℝ → ℝ) (H : ℝ) : Prop := IsGreatest (Set.range y) H
/-- Met s tal: čas leta, višina, domet.
pomozno -/
theorem met_tla {v₀ α g : ℝ} {x y vx vy : ℝ → ℝ} (hv : 0 < v₀) (hg : 0 < g) (hs : 0 < sin α) (h : Met v₀ α g 0 x y vx vy) :
    CasLeta y (2 * v₀ * sin α / g) ∧ Visina y (v₀ ^ 2 * sin α ^ 2 / (2 * g)) ∧ x (2 * v₀ * sin α / g) = v₀ ^ 2 * sin (2 * α) / g ∧
      y (2 * v₀ * sin α / g / 2) = v₀ ^ 2 * sin α ^ 2 / (2 * g) ∧ (∀ t, vy t = 0 ↔ t = 2 * v₀ * sin α / g / 2) := by
  have e := fun t => met h t
  have hy : y (2 * v₀ * sin α / g / 2) = v₀ ^ 2 * sin α ^ 2 / (2 * g) := by rw [(e _).2.1]; field_simp; ring
  refine ⟨⟨⟨by positivity, by rw [(e _).2.1]; field_simp; ring⟩, ?_⟩, ⟨⟨_, hy⟩, ?_⟩, by rw [(e _).1, sin_two_mul]; field_simp, hy, fun t => ?_⟩
  · rintro t ⟨ht, h0⟩
    rw [(e t).2.1] at h0
    have : v₀ * sin α - 1 / 2 * g * t = 0 := (mul_eq_zero.1 (by linear_combination h0 : t * (v₀ * sin α - 1 / 2 * g * t) = 0)).resolve_left ht.ne'
    rw [div_le_iff₀ hg]; linarith
  · rintro _ ⟨t, rfl⟩
    rw [(e t).2.1, le_div_iff₀ (by positivity)]
    nlinarith [sq_nonneg (v₀ * sin α - g * t)]
  · rw [(e t).2.2.2, div_div, eq_div_iff (by positivity)]
    constructor <;> intro h <;> linarith

/-- Kroženje s polmerom r in kotom φ(t): odvoda lege.
pomozno -/
theorem krozi (r : ℝ) {φ ω : ℝ → ℝ} {α t : ℝ} (h1 : HasDerivAt φ (ω t) t) (h2 : HasDerivAt ω α t) :
    HasDerivAt (fun t => (!₂[r * cos (φ t), r * sin (φ t)] : Rav)) !₂[r * ω t * -sin (φ t), r * ω t * cos (φ t)] t ∧
      HasDerivAt (fun t => (!₂[r * ω t * -sin (φ t), r * ω t * cos (φ t)] : Rav))
        !₂[r * α * -sin (φ t) - r * ω t ^ 2 * cos (φ t), r * α * cos (φ t) - r * ω t ^ 2 * sin (φ t)] t :=
  ⟨odv2 ((h1.cos.const_mul r).congr_deriv (by ring)) ((h1.sin.const_mul r).congr_deriv (by ring)),
    odv2 (((h2.const_mul r).mul h1.sin.neg).congr_deriv (by simp only [Pi.neg_apply]; ring))
      (((h2.const_mul r).mul h1.cos).congr_deriv (by ring))⟩
/-- pomozno -/
theorem norma_kot (c φ : ℝ) : ‖(!₂[c * -sin φ, c * cos φ] : Rav)‖ = |c| ∧ ‖(!₂[c * cos φ, c * sin φ] : Rav)‖ = |c| := by
  rw [norma2, norma2]
  constructor <;> rw [← Real.sqrt_sq_eq_abs] <;> congr 1
  · linear_combination c ^ 2 * sin_sq_add_cos_sq φ
  · linear_combination c ^ 2 * sin_sq_add_cos_sq φ

/-- Razcep pospeška. e(t) je enotski tangentni vektor v/|v|.
pomozno -/
theorem razcep {v : ℝ → E} {a : E} {t : ℝ} (hv : HasDerivAt v a t) (h0 : v t ≠ 0) :
    ∃ s' : ℝ, ∃ e' : E, HasDerivAt (fun t => ‖v t‖) s' t ∧ HasDerivAt (fun t => ‖v t‖⁻¹ • v t) e' t ∧ s' = ⟪a, v t⟫ / ‖v t‖ ∧
      a = s' • (‖v t‖⁻¹ • v t) + ‖v t‖ • e' ∧ ⟪‖v t‖⁻¹ • v t, e'⟫ = 0 := by
  have n0 : ‖v t‖ ≠ 0 := norm_ne_zero_iff.2 h0
  have hn : HasDerivAt (fun t => ‖v t‖) (⟪a, v t⟫ / ‖v t‖) t := by
    have := (hv.norm_sq).sqrt (by positivity)
    simp only [Real.sqrt_sq (norm_nonneg _)] at this
    refine this.congr_deriv ?_
    rw [real_inner_comm]; field_simp
  have he := (hn.inv n0).smul hv
  refine ⟨_, _, hn, he, rfl, ?_, ?_⟩
  · simp only [Pi.inv_apply, smul_add, smul_smul, mul_inv_cancel₀ n0, one_smul]
    rw [add_left_comm, ← add_smul]
    have : ⟪a, v t⟫ / ‖v t‖ * ‖v t‖⁻¹ + ‖v t‖ * (-(⟪a, v t⟫ / ‖v t‖) / ‖v t‖ ^ 2) = 0 := by field_simp; ring
    rw [this, zero_smul, add_zero]
  · simp only [Pi.inv_apply, inner_add_right, inner_smul_left, inner_smul_right, real_inner_self_eq_norm_sq, RCLike.conj_to_real]
    rw [real_inner_comm]; field_simp; ring

/-! ## Lega, hitrost, pospešek -/

/-- Razlaga 1: velikost premika je največ tolikšna kot pot (dolžina krivulje ∫|v| dt).
trditev: UNI-ULFKKT-FIZ/kinematika#premik-in-pot
besedilo: »**Premik** v časovnem intervalu je $\Delta\vec{r} = \vec{r}(t_2) - \vec{r}(t_1)$, **pot** $s$ pa dolžina krivulje, ki jo telo opiše. Premik je vektor, pot je skalar in je vedno vsaj tolikšna kot $|\Delta\vec{r}|$.« -/
theorem premik_in_pot (r v : ℝ → E) [CompleteSpace E] (t₁ t₂ : ℝ) (ht : t₁ ≤ t₂) (h : ∀ t, HasDerivAt r (v t) t) (hc : Continuous v) :
    ‖r t₂ - r t₁‖ ≤ ∫ t in t₁..t₂, ‖v t‖ := by
  rw [← intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t _ => h t) (hc.intervalIntegrable _ _)]
  exact intervalIntegral.norm_integral_le_integral_norm ht

/-- Zgled kroženja s polmerom 2 in kotno hitrostjo 3.
pomozno -/
theorem krog23 : (∀ t : ℝ, HasDerivAt (fun t : ℝ => (!₂[2 * cos (3 * t), 2 * sin (3 * t)] : Rav)) !₂[2 * 3 * -sin (3 * t), 2 * 3 * cos (3 * t)] t) ∧
    (∀ t : ℝ, HasDerivAt (fun t : ℝ => (!₂[2 * 3 * -sin (3 * t), 2 * 3 * cos (3 * t)] : Rav))
      !₂[2 * 0 * -sin (3 * t) - 2 * 3 ^ 2 * cos (3 * t), 2 * 0 * cos (3 * t) - 2 * 3 ^ 2 * sin (3 * t)] t) ∧
    Continuous (fun t : ℝ => (!₂[2 * 3 * -sin (3 * t), 2 * 3 * cos (3 * t)] : Rav)) := by
  have h : ∀ t : ℝ, HasDerivAt (fun t : ℝ => 3 * t) ((fun _ => (3 : ℝ)) t) t := fun t => ((hasDerivAt_id' t).const_mul 3).congr_deriv (by ring)
  have k := fun t => krozi 2 (h t) (hasDerivAt_const t (3 : ℝ))
  exact ⟨fun t => (k t).1, fun t => (k t).2, continuous_iff_continuousAt.2 fun t => (k t).2.continuousAt⟩
example := premik_in_pot _ _ 0 1 (by norm_num) krog23.1 krog23.2.2

/-- Razlaga 2: v(t) je odvod lege natanko tedaj, ko je limita povprečnih hitrosti (r(t + Δt) − r(t))/Δt pri Δt → 0, Δt ≠ 0.
trditev: UNI-ULFKKT-FIZ/kinematika#trenutna-hitrost
besedilo: »$$\vec{v}(t) = \lim_{\Delta t \to 0}\frac{\vec{r}(t + \Delta t) - \vec{r}(t)}{\Delta t} = \frac{\mathrm{d}\vec{r}}{\mathrm{d}t},$$« -/
theorem trenutna_hitrost (r : ℝ → E) (v : E) (t : ℝ) :
    Tendsto (fun h : ℝ => h⁻¹ • (r (t + h) - r t)) (𝓝[≠] 0) (𝓝 v) ↔ HasDerivAt r v t := hasDerivAt_iff_tendsto_slope_zero.symm

/-- Razlaga 2: hitrost po komponentah pri stalnih vektorjih i, j, k.
trditev: UNI-ULFKKT-FIZ/kinematika#hitrost-komponente
besedilo: »$$\vec{v} = \dot{x}\,\vec{i} + \dot{y}\,\vec{j} + \dot{z}\,\vec{k}.$$« -/
theorem hitrost_komponente (x y z x' y' z' : ℝ → ℝ) (i j k v : E) (t : ℝ) (hx : HasDerivAt x (x' t) t) (hy : HasDerivAt y (y' t) t)
    (hz : HasDerivAt z (z' t) t) (hv : HasDerivAt (fun t => x t • i + y t • j + z t • k) v t) : v = x' t • i + y' t • j + z' t • k :=
  hv.unique (((hx.smul_const i).add (hy.smul_const j)).add (hz.smul_const k))
example := hitrost_komponente (fun t => t) (fun t => t) (fun t => t) (fun _ => 1) (fun _ => 1) (fun _ => 1) (1 : ℝ) 2 3 _ 0
  (hasDerivAt_id' 0) (hasDerivAt_id' 0) (hasDerivAt_id' 0)
  ((((hasDerivAt_id' (0 : ℝ)).smul_const (1 : ℝ)).add ((hasDerivAt_id' (0 : ℝ)).smul_const (2 : ℝ))).add ((hasDerivAt_id' (0 : ℝ)).smul_const (3 : ℝ)))

/-- Smer sekante gre proti smeri hitrosti.
pomozno -/
theorem sekanta {r : ℝ → E} {v : E} {t : ℝ} (h : HasDerivAt r v t) (hv : v ≠ 0) :
    Tendsto (fun d => ‖r (t + d) - r t‖⁻¹ • (r (t + d) - r t)) (𝓝[>] 0) (𝓝 (‖v‖⁻¹ • v)) := by
  have h1 := (hasDerivAt_iff_tendsto_slope_zero.1 h).mono_left (nhdsWithin_mono (0 : ℝ) (fun d hd => (Set.mem_Ioi.1 hd).ne' : Set.Ioi (0 : ℝ) ⊆ {0}ᶜ))
  have h2 := (h1.norm.inv₀ (norm_ne_zero_iff.2 hv)).smul h1
  refine h2.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with d hd
  have hd : 0 < d := hd
  rw [norm_smul, smul_smul, norm_inv, Real.norm_of_nonneg hd.le]
  congr 1; field_simp

/-- Razlaga 2: odvod po komponentah; smer sekante gre pri Δt → 0 v smer hitrosti (tangenta); velikost hitrosti je odvod poti
s(t) = ∫|v| po času.
trditev: UNI-ULFKKT-FIZ/kinematika#hitrost-tangentna
besedilo: »Odvod vektorja je vektor odvodov komponent, ker so $\vec{i}, \vec{j}, \vec{k}$ stalni. Hitrost je vedno **tangentna** na tir: sekanta $\Delta\vec{r}$ med točkama tira pri $\Delta t \to 0$ preide v tangento. Njena velikost $v = |\vec{v}| = \mathrm{d}s/\mathrm{d}t$« -/
theorem hitrost_tangentna (r v : ℝ → E) (h : ∀ t, HasDerivAt r (v t) t) (hc : Continuous v) (t : ℝ) (hv : v t ≠ 0)
    (x y z x' y' z' : ℝ → ℝ) (i j k : E) (hx : HasDerivAt x (x' t) t) (hy : HasDerivAt y (y' t) t) (hz : HasDerivAt z (z' t) t)
    (hr : r = fun t => x t • i + y t • j + z t • k) :
    v t = x' t • i + y' t • j + z' t • k ∧
      Tendsto (fun d => ‖r (t + d) - r t‖⁻¹ • (r (t + d) - r t)) (𝓝[>] 0) (𝓝 (‖v t‖⁻¹ • v t)) ∧
      HasDerivAt (fun t => ∫ u in (0 : ℝ)..t, ‖v u‖) ‖v t‖ t := by
  refine ⟨?_, sekanta (h t) hv, (hc.norm.integral_hasStrictDerivAt 0 t).hasDerivAt⟩
  subst hr
  exact (h t).unique (((hx.smul_const i).add (hy.smul_const j)).add (hz.smul_const k))
example := hitrost_tangentna (fun t : ℝ => t • (1 : ℝ) + t • 2 + t • 3) (fun _ => (1 : ℝ) • 1 + (1 : ℝ) • 2 + (1 : ℝ) • 3)
  (fun t => (((hasDerivAt_id' t).smul_const (1 : ℝ)).add ((hasDerivAt_id' t).smul_const (2 : ℝ))).add ((hasDerivAt_id' t).smul_const (3 : ℝ)))
  continuous_const 0 (by norm_num) _ _ _ (fun _ => 1) (fun _ => 1) (fun _ => 1) 1 2 3 (hasDerivAt_id' 0) (hasDerivAt_id' 0) (hasDerivAt_id' 0) rfl

/-- Razlaga 3: odvod hitrosti v = dr/dt je drugi odvod lege.
trditev: UNI-ULFKKT-FIZ/kinematika#pospesek
besedilo: »$$\vec{a} = \frac{\mathrm{d}\vec{v}}{\mathrm{d}t} = \frac{\mathrm{d}^2\vec{r}}{\mathrm{d}t^2}.$$« -/
theorem pospesek (r v : ℝ → E) (a : E) (t : ℝ) (h : ∀ t, HasDerivAt r (v t) t) (ha : HasDerivAt v a t) :
    deriv v t = a ∧ iteratedDeriv 2 r t = a := by
  have e : deriv r = v := funext fun t => (h t).deriv
  exact ⟨ha.deriv, by rw [iteratedDeriv_succ, iteratedDeriv_one, e, ha.deriv]⟩
example := pospesek _ _ _ 1 krog23.1 (krog23.2.1 1)

/-- Razlaga 3 (premisli): vožnja po krožnici s stalno velikostjo hitrosti ω R = 60 km/h ima dv/dt ≠ 0, pospešek pa je −ω²·(lega glede na
središče), torej kaže proti središču.
trditev: UNI-ULFKKT-FIZ/kinematika#krozni-prikljucek
besedilo: »Da. Velikost hitrosti je stalna, smer pa se ves čas spreminja, zato je $\mathrm{d}\vec{v}/\mathrm{d}t \neq 0$. Pospešek kaže proti središču priključka« -/
theorem krozni_prikljucek (R ω : ℝ) (hR : 0 < R) (hω : 0 < ω) (h60 : ω * R = 60 * kmh) (r v a : ℝ → Rav)
    (hr : ∀ t, r t = !₂[R * cos (ω * t), R * sin (ω * t)]) (h1 : ∀ t, HasDerivAt r (v t) t) (h2 : ∀ t, HasDerivAt v (a t) t) (t : ℝ) :
    ‖v t‖ = 60 * kmh ∧ v 0 ≠ v (π / ω) ∧ deriv v t ≠ 0 ∧ a t = -(ω ^ 2) • r t := by
  have hφ : ∀ t : ℝ, HasDerivAt (fun t : ℝ => ω * t) ((fun _ => ω) t) t := fun t => ((hasDerivAt_id' t).const_mul ω).congr_deriv (by ring)
  obtain rfl : r = fun t => !₂[R * cos (ω * t), R * sin (ω * t)] := funext hr
  obtain rfl : v = fun t => !₂[R * ω * -sin (ω * t), R * ω * cos (ω * t)] :=
    funext fun t => (h1 t).unique (krozi R (hφ t) (hasDerivAt_const t ω)).1
  have ea := (h2 t).unique (krozi R (hφ t) (hasDerivAt_const t ω)).2
  have e : a t = -(ω ^ 2) • (!₂[R * cos (ω * t), R * sin (ω * t)] : Rav) := by
    rw [ea, krat2, enak2]; constructor <;> ring
  refine ⟨by rw [(norma_kot _ _).1, abs_of_pos (by positivity), mul_comm, h60], ?_, ?_, e⟩
  · intro hh
    have := ((enak2 _ _ _ _).1 hh).2
    rw [mul_zero, cos_zero, mul_div_cancel₀ _ hω.ne', cos_pi] at this
    have : 0 < R * ω := by positivity
    linarith
  · rw [(h2 t).deriv, e, smul_ne_zero_iff]
    refine ⟨neg_ne_zero.2 (by positivity), norm_ne_zero_iff.1 ?_⟩
    rw [(norma_kot _ _).2, abs_of_pos hR]; exact hR.ne'
/-- Enakomerno kroženje s polmerom R in kotno hitrostjo ω.
pomozno -/
theorem krogRw (R ω : ℝ) : (∀ t : ℝ, HasDerivAt (fun t : ℝ => (!₂[R * cos (ω * t), R * sin (ω * t)] : Rav)) !₂[R * ω * -sin (ω * t), R * ω * cos (ω * t)] t) ∧
    ∀ t : ℝ, HasDerivAt (fun t : ℝ => (!₂[R * ω * -sin (ω * t), R * ω * cos (ω * t)] : Rav))
      !₂[R * 0 * -sin (ω * t) - R * ω ^ 2 * cos (ω * t), R * 0 * cos (ω * t) - R * ω ^ 2 * sin (ω * t)] t := by
  have h : ∀ t : ℝ, HasDerivAt (fun t : ℝ => ω * t) ((fun _ => ω) t) t := fun t => ((hasDerivAt_id' t).const_mul ω).congr_deriv (by ring)
  have k := fun t => krozi R (h t) (hasDerivAt_const t ω)
  exact ⟨fun t => (k t).1, fun t => (k t).2⟩
example := krozni_prikljucek 100 (60 * kmh / 100) (by norm_num) (by norm_num [kmh]) (by norm_num [kmh]) _ _ _ (fun _ => rfl)
  ((krogRw _ _).1) ((krogRw _ _).2) 0

/-- Razlaga 4: hitrost in lega z integriranjem iz začetnih vrednosti.
trditev: UNI-ULFKKT-FIZ/kinematika#integriranje
besedilo: »$$\vec{v}(t) = \vec{v}_0 + \int_0^t \vec{a}\,\mathrm{d}t', \qquad \vec{r}(t) = \vec{r}_0 + \int_0^t \vec{v}\,\mathrm{d}t'.$$« -/
theorem integriranje (r v a : ℝ → E) [CompleteSpace E] (h1 : ∀ t, HasDerivAt r (v t) t) (h2 : ∀ t, HasDerivAt v (a t) t) (hc : Continuous a) (t : ℝ) :
    v t = v 0 + ∫ u in (0 : ℝ)..t, a u ∧ r t = r 0 + ∫ u in (0 : ℝ)..t, v u := by
  have cv : Continuous v := continuous_iff_continuousAt.2 fun t => (h2 t).continuousAt
  constructor
  · rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t _ => h2 t) (hc.intervalIntegrable _ _)]; abel
  · rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t _ => h1 t) (cv.intervalIntegrable _ _)]; abel
example := integriranje _ _ _ ((st_prica 2 3 1).hx) ((st_prica 2 3 1).hv) continuous_const 5

/-! ## Premo in krivo gibanje -/

/-- Razlaga 5: pri a = 0 in stalni hitrosti v je x = x₀ + v t.
trditev: UNI-ULFKKT-FIZ/kinematika#enakomerno
besedilo: »**Enakomerno gibanje** ($a = 0$): $x = x_0 + vt$.« -/
theorem enakomerno (x₀ v₀ : ℝ) (x v : ℝ → ℝ) (h : Stalni 0 x₀ v₀ x v) (t : ℝ) : v t = v₀ ∧ x t = x₀ + v₀ * t := by
  obtain ⟨h1, h2⟩ := st_resi h t
  exact ⟨by rw [h1]; ring, by rw [h2]; ring⟩
example := enakomerno 3 1 _ _ (st_prica 0 3 1) 2

/-- pomozno -/
theorem st_kv {a x₀ v₀ : ℝ} {x v : ℝ → ℝ} (h : Stalni a x₀ v₀ x v) (t : ℝ) : v t ^ 2 = v₀ ^ 2 + 2 * a * (x t - x₀) := by
  obtain ⟨h1, h2⟩ := st_resi h t
  rw [h1, h2]; ring

/-- Razlaga 5: enačbe za stalni pospešek iz odvodov in začetnih vrednosti.
trditev: UNI-ULFKKT-FIZ/kinematika#stalni-pospesek
besedilo: »$$v = v_0 + at, \qquad x = x_0 + v_0 t + \tfrac{1}{2}at^2, \qquad v^2 = v_0^2 + 2a(x - x_0).$$« -/
theorem stalni_pospesek (a x₀ v₀ : ℝ) (x v : ℝ → ℝ) (h : Stalni a x₀ v₀ x v) (t : ℝ) :
    v t = v₀ + a * t ∧ x t = x₀ + v₀ * t + 1 / 2 * a * t ^ 2 ∧ v t ^ 2 = v₀ ^ 2 + 2 * a * (x t - x₀) :=
  ⟨(st_resi h t).1, (st_resi h t).2, st_kv h t⟩
example := stalni_pospesek 2 3 1 _ _ (st_prica 2 3 1) 5

/-- Izpeljava: integrala stalnega pospeška in hitrosti; izločitev časa t = (v − v₀)/a da tretjo enačbo.
trditev: UNI-ULFKKT-FIZ/kinematika#izpeljava-enacb
besedilo: »Integriramo $\dot{v} = a$: $v(t) = v_0 + \int_0^t a\,\mathrm{d}t' = v_0 + at$. Integriramo $\dot{x} = v$: $x(t) = x_0 + \int_0^t (v_0 + at')\,\mathrm{d}t' = x_0 + v_0t + \tfrac{1}{2}at^2$. Tretjo enačbo dobimo, če iz prvih dveh izločimo čas: $t = (v - v_0)/a$ vstavimo v drugo in uredimo.« -/
theorem izpeljava_enacb (a x₀ v₀ : ℝ) (x v : ℝ → ℝ) (h : Stalni a x₀ v₀ x v) (t : ℝ) :
    v t = v₀ + ∫ _u in (0 : ℝ)..t, a ∧ v₀ + ∫ _u in (0 : ℝ)..t, a = v₀ + a * t ∧ x t = x₀ + ∫ u in (0 : ℝ)..t, (v₀ + a * u) ∧
      x₀ + ∫ u in (0 : ℝ)..t, (v₀ + a * u) = x₀ + v₀ * t + 1 / 2 * a * t ^ 2 ∧
      (a ≠ 0 → t = (v t - v₀) / a ∧ x t = x₀ + v₀ * ((v t - v₀) / a) + 1 / 2 * a * ((v t - v₀) / a) ^ 2 ∧ v t ^ 2 = v₀ ^ 2 + 2 * a * (x t - x₀)) := by
  obtain ⟨h1, h2⟩ := st_resi h t
  have i1 : ∫ _u in (0 : ℝ)..t, a = a * t := by rw [intervalIntegral.integral_const]; simp; ring
  have i2 : ∫ u in (0 : ℝ)..t, (v₀ + a * u) = v₀ * t + 1 / 2 * a * t ^ 2 := by
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun u _ => (st_odv a 0 v₀ u).2) ((by fun_prop : Continuous fun u => v₀ + a * u).intervalIntegrable _ _)]
    ring
  refine ⟨by rw [i1, h1], by rw [i1], by rw [i2, h2]; ring, by rw [i2]; ring, fun ha => ?_⟩
  have e : t = (v t - v₀) / a := by rw [h1]; field_simp; ring
  exact ⟨e, by rw [← e]; exact h2, st_kv h t⟩
example := (izpeljava_enacb 2 3 1 _ _ (st_prica 2 3 1) 5).2.2.2.2 (by norm_num)

/-- Razlaga 5 (premisli): do ustavitve pri istem pojemku; dvakratna začetna hitrost da dvakratni čas, dvakratno povprečno hitrost in
štirikratno pot v₀²/(2|a|); velja tudi za 50 in 100 km/h.
trditev: UNI-ULFKKT-FIZ/kinematika#zavorna-pot
besedilo: »Štirikrat. Iz $v^2 = v_0^2 + 2a(x - x_0)$ pri končni hitrosti nič sledi $\Delta x = v_0^2/(2|a|)$: pot je sorazmerna s kvadratom začetne hitrosti, ker avto pri dvakratni hitrosti zavira dvakrat toliko časa in pri tem vozi v povprečju dvakrat hitreje.« -/
theorem zavorna_pot (a v₀ T T' : ℝ) (x v y w : ℝ → ℝ) (ha : a < 0) (hv : 0 < v₀) (h : Stalni a 0 v₀ x v) (h' : Stalni a 0 (2 * v₀) y w)
    (hT : v T = 0) (hT' : w T' = 0) :
    x T = v₀ ^ 2 / (2 * |a|) ∧ y T' = (2 * v₀) ^ 2 / (2 * |a|) ∧ y T' = 4 * x T ∧ T' = 2 * T ∧ y T' / T' = 2 * (x T / T) ∧
      (100 * kmh = 2 * (50 * kmh)) := by
  have k := st_kv h T; have k' := st_kv h' T'
  have e := (st_resi h T).1; have e' := (st_resi h' T').1
  rw [hT] at k e; rw [hT'] at k' e'
  have t1 : T = v₀ / -a := by rw [eq_div_iff (by linarith)]; linarith
  have t2 : T' = 2 * v₀ / -a := by rw [eq_div_iff (by linarith)]; linarith
  rw [abs_of_neg ha]
  have s1 : x T = v₀ ^ 2 / (2 * -a) := by rw [eq_div_iff (by linarith)]; linarith
  have s2 : y T' = (2 * v₀) ^ 2 / (2 * -a) := by rw [eq_div_iff (by linarith)]; linarith
  have a0 : a ≠ 0 := ha.ne
  exact ⟨s1, s2, by rw [s1, s2]; ring, by rw [t1, t2]; ring, by rw [s1, s2, t1, t2]; field_simp, by ring⟩
example := zavorna_pot (-2) 10 5 10 _ _ _ _ (by norm_num) (by norm_num) (st_prica (-2) 0 10) (st_prica (-2) 0 (2 * 10)) (by norm_num) (by norm_num)

/-- Razlaga 6: pri stalnem vektorju pospeška a je vsaka komponenta gibanje s stalnim pospeškom.
trditev: UNI-ULFKKT-FIZ/kinematika#po-komponentah
besedilo: »Pri stalnem pospešku je vsaka komponenta posebej enakomerno pospešeno gibanje.« -/
theorem po_komponentah {n : ℕ} (r v : ℝ → EuclideanSpace ℝ (Fin n)) (a : EuclideanSpace ℝ (Fin n)) (h1 : ∀ t, HasDerivAt r (v t) t)
    (h2 : ∀ t, HasDerivAt v a t) (i : Fin n) :
    Stalni (a i) (r 0 i) (v 0 i) (fun t => r t i) (fun t => v t i) ∧ ∀ t, r t i = r 0 i + v 0 i * t + 1 / 2 * a i * t ^ 2 := by
  have h : Stalni (a i) (r 0 i) (v 0 i) (fun t => r t i) (fun t => v t i) :=
    ⟨fun t => (EuclideanSpace.proj (𝕜 := ℝ) i).hasFDerivAt.comp_hasDerivAt t (h1 t),
      fun t => (EuclideanSpace.proj (𝕜 := ℝ) i).hasFDerivAt.comp_hasDerivAt t (h2 t), rfl, rfl⟩
  exact ⟨h, fun t => (st_resi h t).2⟩
/-- pomozno -/
theorem met_vek (v₀ α g y₀ : ℝ) {x y vx vy : ℝ → ℝ} (h : Met v₀ α g y₀ x y vx vy) :
    (∀ t, HasDerivAt (fun t => (!₂[x t, y t] : Rav)) !₂[vx t, vy t] t) ∧ ∀ t, HasDerivAt (fun t => (!₂[vx t, vy t] : Rav)) !₂[0, -g] t :=
  ⟨fun t => odv2 (h.hx t) (h.hy t), fun t => odv2 (h.ax t) (h.ay t)⟩
example := po_komponentah _ _ _ ((met_vek _ _ _ _ (met_prica 20 1 9.81 0)).1) ((met_vek _ _ _ _ (met_prica 20 1 9.81 0)).2) 1

/-- Razlaga 6: komponenta pospeška vzdolž hitrosti je odvod velikosti hitrosti.
trditev: UNI-ULFKKT-FIZ/kinematika#tangentni-pospesek
besedilo: »**tangentni pospešek** $a_t = \mathrm{d}v/\mathrm{d}t$ (vzdolž hitrosti, spreminja velikost hitrosti),« -/
theorem tangentni_pospesek (v : ℝ → E) (a : E) (t : ℝ) (hv : HasDerivAt v a t) (h0 : v t ≠ 0) :
    HasDerivAt (fun t => ‖v t‖) ⟪a, ‖v t‖⁻¹ • v t⟫ t := by
  obtain ⟨s', e', h1, -, h3, -⟩ := razcep hv h0
  refine h1.congr_deriv ?_
  rw [h3, inner_smul_right]; ring
/-- pomozno -/
theorem krog23_ne : (!₂[2 * 3 * -sin (3 * (0 : ℝ)), 2 * 3 * cos (3 * (0 : ℝ))] : Rav) ≠ 0 := by
  rw [← norm_ne_zero_iff, (norma_kot _ _).1]; norm_num
example := tangentni_pospesek _ _ 0 (krog23.2.1 0) krog23_ne

/-- Enotski tangentni vektor. -/
noncomputable def et (v : ℝ → E) (t : ℝ) : E := ‖v t‖⁻¹ • v t
/-- Krivinski polmer tira: pot na enoto zasuka tangente, |v|/|de_t/dt|. -/
noncomputable def krivR (v : ℝ → E) (t : ℝ) : ℝ := ‖v t‖ / ‖deriv (et v) t‖
/-- Enotski vektor proti središču ukrivljenosti (smer odvoda tangente). -/
noncomputable def en (v : ℝ → E) (t : ℝ) : E := ‖deriv (et v) t‖⁻¹ • deriv (et v) t
/-- pomozno -/
theorem razcep2 {v : ℝ → E} {a : E} {t : ℝ} (hv : HasDerivAt v a t) (h0 : v t ≠ 0) (he : deriv (et v) t ≠ 0) :
    ‖et v t‖ = 1 ∧ ‖en v t‖ = 1 ∧ ⟪et v t, en v t⟫ = 0 ∧ ‖v t‖ • deriv (et v) t = (‖v t‖ ^ 2 / krivR v t) • en v t ∧
      a = deriv (fun t => ‖v t‖) t • et v t + ‖v t‖ • deriv (et v) t ∧ ⟪et v t, deriv (et v) t⟫ = 0 := by
  have n0 : ‖v t‖ ≠ 0 := norm_ne_zero_iff.2 h0
  have n1 : ‖deriv (et v) t‖ ≠ 0 := norm_ne_zero_iff.2 he
  obtain ⟨s', e', h1, h2, h3, h4, h5⟩ := razcep hv h0
  have e : deriv (et v) t = e' := h2.deriv
  refine ⟨by rw [et, norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ n0], by rw [en, norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ n1], ?_, ?_, ?_, ?_⟩
  · rw [en, inner_smul_right, e]; simp only [et, h5, mul_zero]
  · rw [krivR, en, smul_smul]; congr 1; field_simp
  · rw [h1.deriv, e]; exact h4
  · rw [e]; exact h5
/-- pomozno -/
theorem norma_vsote {e n : E} (h1 : ‖e‖ = 1) (h2 : ‖n‖ = 1) (h : ⟪e, n⟫ = 0) (p q : ℝ) : ‖p • e + q • n‖ = √(p ^ 2 + q ^ 2) := by
  rw [← Real.sqrt_sq (norm_nonneg _), norm_add_sq_real]
  congr 1
  rw [norm_smul, norm_smul, h1, h2, inner_smul_left, inner_smul_right, h]
  simp

/-- Razlaga 6: del pospeška, pravokoten na hitrost, ima, kjer je tir ukrivljen (de_t/dt ≠ 0), velikost v²/R in smer e_n;
ker je pravokoten na v, velikosti hitrosti ne spreminja (njen odvod je a·e_t, glej `tangentni_pospesek`).
trditev: UNI-ULFKKT-FIZ/kinematika#radialni-pospesek
besedilo: »**radialni (normalni) pospešek** $a_r = v^2/R$ (pravokotno na hitrost, proti središču ukrivljenosti s polmerom $R$, spreminja smer).« -/
theorem radialni_pospesek (v : ℝ → E) (a : E) (t : ℝ) (hv : HasDerivAt v a t) (h0 : v t ≠ 0) (he : deriv (et v) t ≠ 0) :
    a - ⟪a, et v t⟫ • et v t = (‖v t‖ ^ 2 / krivR v t) • en v t ∧ ‖a - ⟪a, et v t⟫ • et v t‖ = ‖v t‖ ^ 2 / krivR v t ∧
      ⟪a - ⟪a, et v t⟫ • et v t, v t⟫ = 0 := by
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := razcep2 hv h0 he
  have e : ⟪a, et v t⟫ = deriv (fun t => ‖v t‖) t := (tangentni_pospesek v a t hv h0).deriv.symm
  have k : a - ⟪a, et v t⟫ • et v t = (‖v t‖ ^ 2 / krivR v t) • en v t := by rw [e, ← h4]; nth_rewrite 1 [h5]; abel
  have hR : 0 ≤ krivR v t := by unfold krivR; positivity
  refine ⟨k, by rw [k, norm_smul, h2, mul_one, Real.norm_of_nonneg (by positivity)], ?_⟩
  have vv : ⟪en v t, v t⟫ = ‖v t‖ * ⟪en v t, et v t⟫ := by
    rw [← inner_smul_right, et, smul_smul, mul_inv_cancel₀ (norm_ne_zero_iff.2 h0), one_smul]
  rw [k, inner_smul_left, vv, real_inner_comm, h3]; simp
/-- Tangenta pri kroženju se suče.
pomozno -/
theorem krog23_et : deriv (et fun t : ℝ => (!₂[2 * 3 * -sin (3 * t), 2 * 3 * cos (3 * t)] : Rav)) 0 ≠ 0 := by
  have e : (et fun t : ℝ => (!₂[2 * 3 * -sin (3 * t), 2 * 3 * cos (3 * t)] : Rav)) = fun t : ℝ => (6 : ℝ)⁻¹ • !₂[2 * 3 * -sin (3 * t), 2 * 3 * cos (3 * t)] := by
    funext t; rw [et, (norma_kot _ _).1]; norm_num
  rw [e, show deriv (fun t : ℝ => (6 : ℝ)⁻¹ • (!₂[2 * 3 * -sin (3 * t), 2 * 3 * cos (3 * t)] : Rav)) 0 = _ from
    HasDerivAt.deriv ((krog23.2.1 0).const_smul (6 : ℝ)⁻¹), ← norm_ne_zero_iff, krat2, norma2]
  norm_num
example := radialni_pospesek _ _ 0 (krog23.2.1 0) krog23_ne krog23_et

/-- Izrek o razcepu pospeška: a = (dv/dt) e_t + (v²/R) e_n, velikost √(a_t² + a_r²), kjer je tir ukrivljen (de_t/dt ≠ 0); kjer ni
(de_t/dt = 0), je a = (dv/dt) e_t. Ker je |e_t| = 1, je odvod e_t pravokoten na e_t.
trditev: UNI-ULFKKT-FIZ/kinematika#razcep-pospeska
besedilo: »**Izrek.** Naj bo $\vec{e}_t = \vec{v}/v$ enotski tangentni vektor ($v \neq 0$) in, kjer je tir ukrivljen, $\vec{e}_n$ enotski vektor proti središču ukrivljenosti. Potem je $\vec{a} = \dfrac{\mathrm{d}v}{\mathrm{d}t}\vec{e}_t + \dfrac{v^2}{R}\vec{e}_n$ in velikost celotnega pospeška $a = \sqrt{a_t^2 + a_r^2}$. Kjer tir ni ukrivljen, je $a_r = 0$ in $\vec{a} = \dfrac{\mathrm{d}v}{\mathrm{d}t}\vec{e}_t$. *Skica dokaza:* odvajamo $\vec{v} = v\vec{e}_t$ kot produkt; ker je $|\vec{e}_t| = 1$, je $\mathrm{d}\vec{e}_t/\mathrm{d}t$ pravokoten na $\vec{e}_t$« -/
theorem razcep_pospeska (v : ℝ → E) (a : E) (t : ℝ) (hv : HasDerivAt v a t) (h0 : v t ≠ 0) :
    (deriv (et v) t ≠ 0 → a = deriv (fun t => ‖v t‖) t • et v t + (‖v t‖ ^ 2 / krivR v t) • en v t ∧
      ‖a‖ = √(deriv (fun t => ‖v t‖) t ^ 2 + (‖v t‖ ^ 2 / krivR v t) ^ 2)) ∧
      (deriv (et v) t = 0 → a = deriv (fun t => ‖v t‖) t • et v t) ∧ ‖et v t‖ = 1 ∧ ⟪et v t, deriv (et v) t⟫ = 0 := by
  have n0 := norm_ne_zero_iff.2 h0
  obtain ⟨s', e', k1, k2, -, k4, k5⟩ := razcep hv h0
  have hd : deriv (et v) t = e' := k2.deriv
  refine ⟨fun he => ?_, fun he => ?_, by rw [et, norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ n0], by rw [hd]; exact k5⟩
  swap
  · rw [hd] at he
    rw [he, smul_zero, add_zero] at k4
    rw [k1.deriv]; exact k4
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := razcep2 hv h0 he
  have k : a = deriv (fun t => ‖v t‖) t • et v t + (‖v t‖ ^ 2 / krivR v t) • en v t := by rw [← h4]; exact h5
  refine ⟨k, ?_⟩
  nth_rewrite 1 [k]; exact norma_vsote h1 h2 h3 _ _
example := (razcep_pospeska _ _ 0 (krog23.2.1 0) krog23_ne).1 krog23_et

/-- Razlaga 7: koordinati poševnega meta iz pospeška (0, −g) in začetne hitrosti v₀(cos α, sin α).
trditev: UNI-ULFKKT-FIZ/kinematika#posevni-met-lega
besedilo: »$$x = v_0\cos\alpha\,t, \qquad y = v_0\sin\alpha\,t - \tfrac{1}{2}gt^2,$$« -/
theorem posevni_met_lega (v₀ α g : ℝ) (x y vx vy : ℝ → ℝ) (h : Met v₀ α g 0 x y vx vy) (t : ℝ) :
    x t = v₀ * cos α * t ∧ y t = v₀ * sin α * t - 1 / 2 * g * t ^ 2 := by
  obtain ⟨h1, h2, -⟩ := met h t
  exact ⟨h1, by rw [h2]; ring⟩
example := posevni_met_lega 20 1 9.81 _ _ _ _ (met_prica 20 1 9.81 0) 1

/-- Razlaga 7: komponenti hitrosti poševnega meta.
trditev: UNI-ULFKKT-FIZ/kinematika#posevni-met-hitrost
besedilo: »$$v_x = v_0\cos\alpha, \qquad v_y = v_0\sin\alpha - gt.$$« -/
theorem posevni_met_hitrost (v₀ α g y₀ : ℝ) (x y vx vy : ℝ → ℝ) (h : Met v₀ α g y₀ x y vx vy) (t : ℝ) :
    vx t = v₀ * cos α ∧ vy t = v₀ * sin α - g * t := (met h t).2.2
example := posevni_met_hitrost 20 1 9.81 0 _ _ _ _ (met_prica 20 1 9.81 0) 1

/-- Razlaga 7: vodoravno je pospešek nič, navpično stalen; iz x(t) sledi t = x/(v₀ cos α).
trditev: UNI-ULFKKT-FIZ/kinematika#cas-iz-x
besedilo: »Vodoravno je gibanje enakomerno, navpično enakomerno pospešeno. Če iz $x(t)$ izrazimo $t = x/(v_0\cos\alpha)$« -/
theorem cas_iz_x (v₀ α g : ℝ) (x y vx vy : ℝ → ℝ) (hv : v₀ * cos α ≠ 0) (h : Met v₀ α g 0 x y vx vy) (t : ℝ) :
    vx t = vx 0 ∧ HasDerivAt vy (-g) t ∧ t = x t / (v₀ * cos α) := by
  refine ⟨by rw [(met h t).2.2.1, h.vx0], h.ay t, ?_⟩
  rw [(met h t).1, mul_div_cancel_left₀ _ hv]
/-- pomozno -/
theorem cos1 : 0 < cos (1 : ℝ) ∧ 0 < sin (1 : ℝ) := ⟨cos_one_pos, sin_pos_of_pos_of_lt_pi one_pos (by linarith [pi_gt_three])⟩
example := cas_iz_x 20 1 9.81 _ _ _ _ ((mul_pos (by norm_num) cos1.1).ne') (met_prica 20 1 9.81 0) 1

/-- pomozno -/
theorem tir {v₀ α g : ℝ} {x y vx vy : ℝ → ℝ} (hv : 0 < v₀) (hc : 0 < cos α) (h : Met v₀ α g 0 x y vx vy) (t : ℝ) :
    y t = x t * tan α - g * x t ^ 2 / (2 * v₀ ^ 2 * cos α ^ 2) := by
  obtain ⟨h1, h2, -⟩ := met h t
  rw [h1, h2, tan_eq_sin_div_cos]; field_simp; ring
/-- Razlaga 7: enačba tira.
trditev: UNI-ULFKKT-FIZ/kinematika#enacba-tira
besedilo: »$$y = x\tan\alpha - \frac{g x^2}{2v_0^2\cos^2\alpha}.$$« -/
theorem enacba_tira (v₀ α g : ℝ) (x y vx vy : ℝ → ℝ) (hv : 0 < v₀) (hc : 0 < cos α) (h : Met v₀ α g 0 x y vx vy) (t : ℝ) :
    y t = x t * tan α - g * x t ^ 2 / (2 * v₀ ^ 2 * cos α ^ 2) := tir hv hc h t
example := enacba_tira 20 1 9.81 _ _ _ _ (by norm_num) cos1.1 (met_prica 20 1 9.81 0) 1

/-- Razlaga 7: čas leta (prvi pozitivni čas z y = 0), največja višina in domet x(t_let).
trditev: UNI-ULFKKT-FIZ/kinematika#cas-visina-domet
besedilo: »$$t_{\text{let}} = \frac{2v_0\sin\alpha}{g}, \qquad h_{\max} = \frac{v_0^2\sin^2\alpha}{2g}, \qquad D = \frac{v_0^2\sin 2\alpha}{g}.$$« -/
theorem cas_visina_domet (v₀ α g T H : ℝ) (x y vx vy : ℝ → ℝ) (hv : 0 < v₀) (hg : 0 < g) (hs : 0 < sin α) (h : Met v₀ α g 0 x y vx vy)
    (hT : CasLeta y T) (hH : Visina y H) :
    T = 2 * v₀ * sin α / g ∧ H = v₀ ^ 2 * sin α ^ 2 / (2 * g) ∧ x T = v₀ ^ 2 * sin (2 * α) / g := by
  obtain ⟨h1, h2, h3, -⟩ := met_tla hv hg hs h
  have e := hT.unique h1
  exact ⟨e, hH.unique h2, by rw [e]; exact h3⟩
example := cas_visina_domet 20 1 9.81 _ _ _ _ _ _ (by norm_num) (by norm_num) cos1.2 (met_prica 20 1 9.81 0)
  ((met_tla (by norm_num) (by norm_num) cos1.2 (met_prica 20 1 9.81 0)).1) ((met_tla (by norm_num) (by norm_num) cos1.2 (met_prica 20 1 9.81 0)).2.1)

/-- Domet kot funkcija kota. -/
noncomputable def domet (v₀ g α : ℝ) : ℝ := v₀ ^ 2 * sin (2 * α) / g
/-- Domet je med 0° in 90° največji natanko pri 45°, kota α in 90° − α imata enak domet.
pomozno -/
theorem domet_max {v₀ g : ℝ} (hv : 0 < v₀) (hg : 0 < g) {α : ℝ} (h0 : 0 < α) (h1 : α < π / 2) :
    domet v₀ g α ≤ domet v₀ g (π / 4) ∧ (domet v₀ g α = domet v₀ g (π / 4) ↔ α = π / 4) ∧ domet v₀ g (π / 2 - α) = domet v₀ g α ∧
      domet v₀ g (π / 4) = v₀ ^ 2 / g := by
  have e : domet v₀ g (π / 4) = v₀ ^ 2 / g := by rw [domet, show 2 * (π / 4) = π / 2 by ring, sin_pi_div_two, mul_one]
  refine ⟨?_, ⟨fun h => ?_, fun h => by rw [h]⟩, ?_, e⟩
  · rw [e, domet]; have := sin_le_one (2 * α); gcongr; exact mul_le_of_le_one_right (by positivity) this
  · rw [e, domet, div_left_inj₀ hg.ne'] at h
    have h : sin (2 * α) = 1 := mul_left_cancel₀ (pow_pos hv 2).ne' (by rw [h, mul_one])
    rw [← cos_pi_div_two_sub] at h
    have := (cos_eq_one_iff_of_lt_of_lt (by linarith) (by linarith)).1 h
    linarith
  · rw [domet, domet, show 2 * (π / 2 - α) = π - 2 * α by ring, sin_pi_sub]

/-- Izpeljava: y = t(v₀ sin α − g t/2) je za t ≠ 0 nič natanko v t_let; navpična hitrost je nič natanko v t_let/2 in tam je y = h_max;
domet je največji natanko pri 45°, kota α in 90° − α imata enak domet; v vrhu ostane vodoravna hitrost ≠ 0.
trditev: UNI-ULFKKT-FIZ/kinematika#izpeljava-meta
besedilo: »*Izpeljava.* Pristanek: $y = 0$ da $t(v_0\sin\alpha - \tfrac{1}{2}gt) = 0$, rešitev $t \ne 0$ je $t_{\text{let}}$. Vrh: $v_y = 0$ pri $t = t_{\text{let}}/2$, vstavimo v $y(t)$ in dobimo $h_{\max}$. Domet: $D = v_0\cos\alpha \cdot t_{\text{let}} = 2v_0^2\sin\alpha\cos\alpha/g$. Ker je $\sin 2\alpha \le 1$ z enakostjo pri $2\alpha = 90^\circ$, je domet največji pri $\alpha = 45^\circ$, kota $\alpha$ in $90^\circ - \alpha$ pa dasta enak domet. V najvišji točki je $v_y = 0$, hitrost pa ni nič: ostane $v_x$.« -/
theorem izpeljava_meta (v₀ α g T H : ℝ) (x y vx vy : ℝ → ℝ) (hv : 0 < v₀) (hg : 0 < g) (h0 : 0 < α) (h1 : α < π / 2)
    (h : Met v₀ α g 0 x y vx vy) (hT : CasLeta y T) (hH : Visina y H) :
    (∀ t, y t = t * (v₀ * sin α - 1 / 2 * g * t)) ∧ (∀ t, t ≠ 0 → (y t = 0 ↔ t = T)) ∧ (∀ t, vy t = 0 ↔ t = T / 2) ∧ y (T / 2) = H ∧
      x T = v₀ * cos α * T ∧ x T = 2 * v₀ ^ 2 * sin α * cos α / g ∧
      domet v₀ g α ≤ domet v₀ g (π / 4) ∧ (domet v₀ g α = domet v₀ g (π / 4) ↔ α = π / 4) ∧ domet v₀ g (π / 2 - α) = domet v₀ g α ∧
      x T = domet v₀ g α ∧ vx (T / 2) = v₀ * cos α ∧ vx (T / 2) ≠ 0 := by
  have hs : 0 < sin α := sin_pos_of_pos_of_lt_pi h0 (by linarith)
  have hc : 0 < cos α := cos_pos_of_mem_Ioo ⟨by linarith, h1⟩
  obtain ⟨a1, a2, a3, a4, a5⟩ := met_tla hv hg hs h
  obtain ⟨d1, d2, d3, -⟩ := domet_max hv hg h0 h1
  have eT := hT.unique a1; have eH := hH.unique a2
  have ey : ∀ t, y t = t * (v₀ * sin α - 1 / 2 * g * t) := fun t => by rw [(met h t).2.1]; ring
  refine ⟨ey, fun t ht => ?_, by rw [eT]; exact a5, by rw [eT, a4, eH], (met h T).1, ?_, d1, d2, d3, by rw [eT]; exact a3, (met h _).2.2.1,
    by rw [(met h _).2.2.1]; positivity⟩
  · rw [ey, mul_eq_zero, or_iff_right ht, eT, eq_div_iff hg.ne']
    constructor <;> intro h <;> linarith
  · rw [(met h T).1, eT]; field_simp
example := izpeljava_meta 20 1 9.81 _ _ _ _ _ _ (by norm_num) (by norm_num) one_pos (by linarith [pi_gt_three]) (met_prica 20 1 9.81 0)
  ((met_tla (by norm_num) (by norm_num) cos1.2 (met_prica 20 1 9.81 0)).1) ((met_tla (by norm_num) (by norm_num) cos1.2 (met_prica 20 1 9.81 0)).2.1)

/-! ## Kroženje in relativno gibanje -/

/-- Kroženje s polmerom R > 0 in kotom φ(t): r je lega glede na središče, ω = φ', α = ω'. -/
structure Krozenje (R : ℝ) (φ ω α : ℝ → ℝ) (r v a : ℝ → Rav) : Prop where
  hR : 0 < R
  h1 : ∀ t, HasDerivAt φ (ω t) t
  h2 : ∀ t, HasDerivAt ω (α t) t
  hr : ∀ t, r t = !₂[R * cos (φ t), R * sin (φ t)]
  hv : ∀ t, HasDerivAt r (v t) t
  ha : ∀ t, HasDerivAt v (a t) t
/-- pomozno -/
theorem kro {R : ℝ} {φ ω α : ℝ → ℝ} {r v a : ℝ → Rav} (h : Krozenje R φ ω α r v a) (t : ℝ) :
    v t = !₂[R * ω t * -sin (φ t), R * ω t * cos (φ t)] ∧
      a t = !₂[R * α t * -sin (φ t) - R * ω t ^ 2 * cos (φ t), R * α t * cos (φ t) - R * ω t ^ 2 * sin (φ t)] := by
  obtain rfl : r = fun t => !₂[R * cos (φ t), R * sin (φ t)] := funext h.hr
  obtain rfl : v = fun t => !₂[R * ω t * -sin (φ t), R * ω t * cos (φ t)] :=
    funext fun t => (h.hv t).unique (krozi R (h.h1 t) (h.h2 t)).1
  exact ⟨rfl, (h.ha t).unique (krozi R (h.h1 t) (h.h2 t)).2⟩
/-- Kroženje s stalnim kotnim pospeškom α in φ(0) = 0.
pomozno -/
theorem kro_prica (R α ω₀ : ℝ) (hR : 0 < R) : ∃ φ ω : ℝ → ℝ, ∃ r v a : ℝ → Rav, Stalni α 0 ω₀ φ ω ∧ Krozenje R φ ω (fun _ => α) r v a :=
  ⟨_, _, _, _, _, st_prica α 0 ω₀, hR, (st_prica α 0 ω₀).hx, (st_prica α 0 ω₀).hv, fun _ => rfl,
    fun t => (krozi R ((st_prica α 0 ω₀).hx t) ((st_prica α 0 ω₀).hv t)).1, fun t => (krozi R ((st_prica α 0 ω₀).hx t) ((st_prica α 0 ω₀).hv t)).2⟩
/-- Tangentna komponenta α R, komponenta proti središču ω² R, velikost pospeška.
pomozno -/
theorem kro_komp {R : ℝ} {φ ω α : ℝ → ℝ} {r v a : ℝ → Rav} (h : Krozenje R φ ω α r v a) (t : ℝ) (hω : 0 < ω t) :
    ‖v t‖ = ω t * R ∧ ⟪a t, et v t⟫ = α t * R ∧ ⟪a t, -(R⁻¹ • r t)⟫ = ω t ^ 2 * R ∧ ‖a t‖ = √((α t * R) ^ 2 + (ω t ^ 2 * R) ^ 2) ∧ v t ≠ 0 := by
  obtain ⟨e1, e2⟩ := kro h t
  have hR := h.hR
  have hs := sin_sq_add_cos_sq (φ t)
  have n : ‖v t‖ = ω t * R := by rw [e1, (norma_kot _ _).1, abs_of_pos (by positivity)]; ring
  refine ⟨n, ?_, ?_, ?_, by rw [← norm_ne_zero_iff, n]; positivity⟩
  · rw [et, n, e1, krat2, e2, skal2]; field_simp; linear_combination α t * hs
  · rw [h.hr, krat2, ← neg_one_smul ℝ, krat2, e2, skal2]; field_simp; linear_combination ω t ^ 2 * hs
  · rw [e2, norma2]; congr 1; linear_combination ((R * α t) ^ 2 + (R * ω t ^ 2) ^ 2) * hs

/-- Razlaga 8: pri kroženju je pot (dolžina loka) od kota 0 do φ enaka r φ, |v| = ω r, a_t = α r, komponenta pospeška proti središču
pa v²/r = ω² r.
trditev: UNI-ULFKKT-FIZ/kinematika#obodne-kotne
besedilo: »Zveze med obodnimi in kotnimi količinami so $s = r\varphi$, $v = \omega r$, $a_t = \alpha r$, $a_r = v^2/r = \omega^2 r$ (kot v radianih).« -/
theorem obodne_kotne (R : ℝ) (φ ω α : ℝ → ℝ) (r v a : ℝ → Rav) (h : Krozenje R φ ω α r v a) (h0 : φ 0 = 0) (hω : ∀ t, 0 ≤ ω t) (t : ℝ)
    (ht : 0 < ω t) :
    ∫ u in (0 : ℝ)..t, ‖v u‖ = R * φ t ∧ ‖v t‖ = ω t * R ∧ ⟪a t, et v t⟫ = α t * R ∧ ⟪a t, -(R⁻¹ • r t)⟫ = ‖v t‖ ^ 2 / R ∧
      ‖v t‖ ^ 2 / R = ω t ^ 2 * R := by
  obtain ⟨n, h1, h2, -⟩ := kro_komp h t ht
  have hR := h.hR
  have e : ‖v t‖ ^ 2 / R = ω t ^ 2 * R := by rw [n]; field_simp
  refine ⟨?_, n, h1, by rw [e, h2], e⟩
  have : ∀ u, ‖v u‖ = R * ω u := fun u => by rw [(kro h u).1, (norma_kot _ _).1, abs_of_nonneg (mul_nonneg hR.le (hω u))]
  simp only [this]
  rw [intervalIntegral.integral_const_mul, intervalIntegral.integral_eq_sub_of_hasDerivAt (fun u _ => h.h1 u)
    ((continuous_iff_continuousAt.2 fun u => (h.h2 u).continuousAt).intervalIntegrable _ _), h0, sub_zero]
example : ∃ φ ω : ℝ → ℝ, ∃ r v a : ℝ → Rav, Krozenje 2 φ ω (fun _ => 0) r v a ∧ φ 0 = 0 ∧ (∀ t, 0 ≤ ω t) ∧ ‖v 1‖ = ω 1 * 2 := by
  obtain ⟨φ, ω, r, v, a, h, k⟩ := kro_prica 2 0 3 (by norm_num)
  have w : ∀ t, ω t = 3 := fun t => by rw [(st_resi h t).1]; ring
  exact ⟨φ, ω, r, v, a, k, h.x0, fun t => by rw [w]; norm_num, (obodne_kotne 2 φ ω _ r v a k h.x0 (fun t => by rw [w]; norm_num) 1 (by rw [w]; norm_num)).2.1⟩

/-- Pri stalni kotni hitrosti je a = −ω² r.
pomozno -/
theorem kro_en {R w : ℝ} {φ : ℝ → ℝ} {r v a : ℝ → Rav} (h : Krozenje R φ (fun _ => w) (fun _ => 0) r v a) (t : ℝ) :
    a t = -(w ^ 2) • r t ∧ ‖a t‖ = w ^ 2 * R := by
  have e : a t = -(w ^ 2) • r t := by rw [(kro h t).2, h.hr, krat2, enak2]; constructor <;> ring
  refine ⟨e, ?_⟩
  rw [e, h.hr, norm_smul, (norma_kot _ _).2, abs_of_pos h.hR, norm_neg, Real.norm_of_nonneg (by positivity)]
/-- Enakomerno kroženje.
pomozno -/
theorem en_prica (R w : ℝ) (hR : 0 < R) : ∃ r v a : ℝ → Rav, Krozenje R (fun t => w * t) (fun _ => w) (fun _ => 0) r v a := by
  have h : ∀ t : ℝ, HasDerivAt (fun t : ℝ => w * t) ((fun _ => w) t) t := fun t => ((hasDerivAt_id' t).const_mul w).congr_deriv (by ring)
  exact ⟨_, _, _, hR, h, fun t => hasDerivAt_const t w, fun _ => rfl, (krogRw R w).1, (krogRw R w).2⟩

/-- Dokaz za a_r: iz r = R(cos φ, sin φ) z odvajanjem v in pri stalni ω pospešek −ω² r velikosti ω² R.
trditev: UNI-ULFKKT-FIZ/kinematika#dokaz-radialni
besedilo: »pri $\vec{r} = r(\cos\varphi, \sin\varphi)$ s stalnim $r$ je $\vec{v} = \omega r(-\sin\varphi, \cos\varphi)$, pri stalni $\omega$ pa $\vec{a} = -\omega^2 r(\cos\varphi, \sin\varphi) = -\omega^2\vec{r}$: pospešek kaže proti središču in ima velikost $\omega^2 r$.« -/
theorem dokaz_radialni (R w : ℝ) (φ : ℝ → ℝ) (r v a : ℝ → Rav) (h : Krozenje R φ (fun _ => w) (fun _ => 0) r v a) (t : ℝ) :
    v t = (w * R) • !₂[-sin (φ t), cos (φ t)] ∧ a t = (-(w ^ 2) * R) • !₂[cos (φ t), sin (φ t)] ∧ a t = -(w ^ 2) • r t ∧ ‖a t‖ = w ^ 2 * R := by
  obtain ⟨h1, h2⟩ := kro_en h t
  refine ⟨by rw [(kro h t).1, krat2, enak2]; constructor <;> ring, ?_, h1, h2⟩
  rw [h1, h.hr, krat2, krat2, enak2]; constructor <;> ring
example : ∃ r v a : ℝ → Rav, Krozenje 2 (fun t => 3 * t) (fun _ => 3) (fun _ => 0) r v a ∧ ‖a 1‖ = 3 ^ 2 * 2 := by
  obtain ⟨r, v, a, h⟩ := en_prica 2 3 (by norm_num)
  exact ⟨r, v, a, h, (dokaz_radialni 2 3 _ r v a h 1).2.2.2⟩

/-- Obhodni čas enakomernega kroženja: najmanjši T > 0, po katerem se lega ponovi.
pomozno -/
theorem obhod {R w : ℝ} {r v a : ℝ → Rav} (hw : 0 < w) (h : Krozenje R (fun t => w * t) (fun _ => w) (fun _ => 0) r v a) :
    IsLeast {T | 0 < T ∧ ∀ t, r (t + T) = r t} (2 * π / w) := by
  have hp := pi_pos
  refine ⟨⟨by positivity, fun t => ?_⟩, ?_⟩
  · rw [h.hr, h.hr, show w * (t + 2 * π / w) = w * t + 2 * π by field_simp, cos_add_two_pi, sin_add_two_pi]
  · rintro T ⟨hT, hper⟩
    have h0 := hper 0
    rw [zero_add, h.hr, h.hr, enak2, mul_zero, cos_zero] at h0
    have h1 : cos (w * T) = 1 := mul_left_cancel₀ h.hR.ne' h0.1
    obtain ⟨n, hn⟩ := (cos_eq_one_iff _).1 h1
    have hpos : 0 < (n : ℝ) * (2 * π) := by rw [hn]; positivity
    have hn0 : (0 : ℝ) < n := pos_of_mul_pos_left hpos (by positivity)
    have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast Int.cast_pos.1 hn0
    rw [div_le_iff₀ hw]; nlinarith

/-- Razlaga 8: obhodni čas t₀ = 2π/ω (najmanjša perioda lege), ν = 1/t₀; pri stalnem kotnem pospešku ω = ω₀ + αt, φ = ω₀t + αt²/2.
trditev: UNI-ULFKKT-FIZ/kinematika#enakomerno-krozenje
besedilo: »Pri **enakomernem kroženju** je $\omega$ stalna, obhodni čas je $t_0 = 2\pi/\omega$, frekvenca $\nu = 1/t_0$. Pri **enakomerno pospešenem kroženju** veljajo enačbe, analogne prememu gibanju: $\omega = \omega_0 + \alpha t$, $\varphi = \omega_0 t + \tfrac{1}{2}\alpha t^2$« -/
theorem enakomerno_krozenje (R w t₀ ν α ω₀ : ℝ) (r v a : ℝ → Rav) (φ ω : ℝ → ℝ) (hw : 0 < w)
    (h : Krozenje R (fun t => w * t) (fun _ => w) (fun _ => 0) r v a) (h0 : IsLeast {T | 0 < T ∧ ∀ t, r (t + T) = r t} t₀) (hν : ν * t₀ = 1)
    (hp : Stalni α 0 ω₀ φ ω) : t₀ = 2 * π / w ∧ ν = 1 / t₀ ∧ ∀ t, ω t = ω₀ + α * t ∧ φ t = ω₀ * t + 1 / 2 * α * t ^ 2 := by
  refine ⟨h0.unique (obhod hw h), eq_one_div_of_mul_eq_one_left hν, fun t => ?_⟩
  obtain ⟨h1, h2⟩ := st_resi hp t
  exact ⟨h1, by rw [h2]; ring⟩
example : ∃ r v a : ℝ → Rav, ∃ t₀, Krozenje 2 (fun t => 3 * t) (fun _ => 3) (fun _ => 0) r v a ∧ IsLeast {T | 0 < T ∧ ∀ t, r (t + T) = r t} t₀ ∧
    t₀ = 2 * π / 3 := by
  obtain ⟨r, v, a, h⟩ := en_prica 2 3 (by norm_num)
  have ho := obhod (by norm_num) h
  exact ⟨r, v, a, _, h, ho, (enakomerno_krozenje 2 3 _ (1 / (2 * π / 3)) 1 1 r v a _ _ (by norm_num) h ho (one_div_mul_cancel ho.1.1.ne')
    (st_prica 1 0 1)).1⟩

/-- pomozno -/
theorem gal {r r' : ℝ → E} {u : E} (hr : ∀ t, r t = r' t + t • u) {v v' : ℝ → E} (h1 : ∀ t, HasDerivAt r (v t) t) (h2 : ∀ t, HasDerivAt r' (v' t) t) :
    ∀ t, v t = v' t + u := by
  obtain rfl : r = fun t => r' t + t • u := funext hr
  intro t
  have := (h2 t).add ((hasDerivAt_id' t).smul_const u)
  rw [one_smul] at this
  exact (h1 t).unique this

/-- Razlaga 9: Galilejeva transformacija: če je r = r' + u t s stalnim u, je v = v' + u in a = a'.
trditev: UNI-ULFKKT-FIZ/kinematika#galilejeva
besedilo: »$$\vec{r} = \vec{r}\,' + \vec{u}t, \qquad \vec{v} = \vec{v}\,' + \vec{u}, \qquad \vec{a} = \vec{a}\,' \quad (\text{pri stalnem } \vec{u}).$$« -/
theorem galilejeva (r r' v v' a a' : ℝ → E) (u : E) (hr : ∀ t, r t = r' t + t • u) (h1 : ∀ t, HasDerivAt r (v t) t)
    (h2 : ∀ t, HasDerivAt r' (v' t) t) (h3 : ∀ t, HasDerivAt v (a t) t) (h4 : ∀ t, HasDerivAt v' (a' t) t) (t : ℝ) :
    v t = v' t + u ∧ a t = a' t := by
  have e := gal hr h1 h2
  refine ⟨e t, ?_⟩
  obtain rfl : v = fun t => v' t + u := funext e
  exact (h3 t).unique ((h4 t).add_const u)
example := galilejeva (fun t : ℝ => 1 + 2 * t + 1 / 2 * 3 * t ^ 2 + t • 5) _ _ _ _ _ 5 (fun _ => rfl)
  (fun t => ((st_prica 3 1 2).hx t).add ((hasDerivAt_id' t).smul_const (5 : ℝ))) ((st_prica 3 1 2).hx) (fun t => ((st_prica 3 1 2).hv t).add_const _)
  ((st_prica 3 1 2).hv) 1

/-- Razlaga 9: čoln s 3,0 m/s glede na vodo pravokotno na tok 4,0 m/s ima glede na breg hitrost velikosti 5,0 m/s.
trditev: UNI-ULFKKT-FIZ/kinematika#coln
besedilo: »Čoln, ki pluje s hitrostjo $3{,}0\,\mathrm{m/s}$ glede na vodo pravokotno na tok s hitrostjo $4{,}0\,\mathrm{m/s}$, ima glede na breg hitrost $5{,}0\,\mathrm{m/s}$.« -/
theorem coln (v' u : E) (h1 : ‖v'‖ = 3.0) (h2 : ‖u‖ = 4.0) (h : ⟪v', u⟫ = 0) : ‖v' + u‖ = 5.0 := by
  rw [← Real.sqrt_sq (norm_nonneg _), norm_add_sq_real, h1, h2, h]
  exact koren_je (by norm_num) (by norm_num)
example := coln (!₂[0, 3.0] : Rav) (!₂[4.0, 0]) (by rw [norma2]; exact koren_je (by norm_num) (by norm_num))
  (by rw [norma2]; exact koren_je (by norm_num) (by norm_num)) (by rw [skal2]; norm_num)

/-! ## Rešeni primeri -/

/-- Primer 1, obrazca.
trditev: UNI-ULFKKT-FIZ/kinematika#primer1-obrazca
besedilo: »$v = v_0 + at$, $s = v_0 t + \tfrac{1}{2}at^2$« -/
theorem primer1_obrazca (a v₀ : ℝ) (s v : ℝ → ℝ) (h : Stalni a 0 v₀ s v) (t : ℝ) : v t = v₀ + a * t ∧ s t = v₀ * t + 1 / 2 * a * t ^ 2 := by
  obtain ⟨h1, h2⟩ := st_resi h t
  exact ⟨h1, by rw [h2]; ring⟩
example := primer1_obrazca 2 1 _ _ (st_prica 2 0 1) 5

/-- Primer 1, korak 1: 100 km/h = 100/3,6 m/s ≈ 27,8 m/s.
trditev: UNI-ULFKKT-FIZ/kinematika#primer1-pretvorba
besedilo: »$v = 100\,\mathrm{km/h} = 100/3{,}6\,\mathrm{m/s} \approx 27{,}8\,\mathrm{m/s}$.« -/
theorem primer1_pretvorba : 100 * kmh = 100 / 3.6 ∧ |100 * kmh - 27.8| < 0.05 := by
  unfold kmh; rw [abs_lt]; norm_num
/-- pomozno -/
theorem p1 {a : ℝ} {s v : ℝ → ℝ} (h : Stalni a 0 0 s v) (h8 : v 8.0 = 100 * kmh) : a = 100 / 3.6 / 8.0 ∧ s 8.0 = 1 / 2 * a * 8.0 ^ 2 := by
  obtain ⟨h1, h2⟩ := st_resi h 8.0
  rw [h8, zero_add] at h1
  have e : a = 100 * kmh / 8.0 := by rw [h1, mul_div_cancel_right₀ _ (by norm_num)]
  exact ⟨by rw [e, kmh]; norm_num, by rw [h2, zero_mul, add_zero, zero_add]⟩

/-- Primer 1, korak 2: iz mirovanja v 8,0 s do 100 km/h: a = (v − v₀)/t ≈ 3,47 m/s² (z nezaokroženo hitrostjo).
trditev: UNI-ULFKKT-FIZ/kinematika#primer1-pospesek
besedilo: »Pospešek je stalen, zato iz $v = v_0 + at$ sledi $a = (v - v_0)/t = 27{,}8\,\mathrm{m/s} / 8{,}0\,\mathrm{s} \approx 3{,}47\,\mathrm{m/s^2}$ (računano z nezaokroženo hitrostjo).« -/
theorem primer1_pospesek (a : ℝ) (s v : ℝ → ℝ) (h : Stalni a 0 0 s v) (h8 : v 8.0 = 100 * kmh) :
    a = (v 8.0 - v 0) / 8.0 ∧ |a - 3.47| < 0.005 := by
  obtain ⟨h1, -⟩ := p1 h h8
  refine ⟨by rw [h8, h.v0, h1, kmh]; norm_num, ?_⟩
  rw [h1, abs_lt]; norm_num
example := primer1_pospesek (100 / 3.6 / 8.0) _ _ (st_prica _ 0 0) (by norm_num [kmh])

/-- Primer 1, korak 3: pot a t²/2 ≈ 111 m.
trditev: UNI-ULFKKT-FIZ/kinematika#primer1-pot
besedilo: »Ker je $v_0 = 0$, ostane le člen s pospeškom: $s = \tfrac{1}{2}at^2 = \tfrac{1}{2} \cdot 3{,}47\,\mathrm{m/s^2} \cdot (8{,}0\,\mathrm{s})^2 \approx 111\,\mathrm{m}$.« -/
theorem primer1_pot (a : ℝ) (s v : ℝ → ℝ) (h : Stalni a 0 0 s v) (h8 : v 8.0 = 100 * kmh) :
    s 8.0 = 1 / 2 * a * 8.0 ^ 2 ∧ |s 8.0 - 111| < 0.5 := by
  obtain ⟨h1, h2⟩ := p1 h h8
  refine ⟨h2, ?_⟩
  rw [h2, h1, abs_lt]; norm_num
example := primer1_pot (100 / 3.6 / 8.0) _ _ (st_prica _ 0 0) (by norm_num [kmh])

/-- Primer 1, korak 4: ista pot iz povprečne hitrosti (v₀ + v)/2 ≈ 13,9 m/s.
trditev: UNI-ULFKKT-FIZ/kinematika#primer1-povprecna
besedilo: »Preizkus s povprečno hitrostjo: $s = \tfrac{v_0 + v}{2}\,t = 13{,}9\,\mathrm{m/s} \cdot 8{,}0\,\mathrm{s} \approx 111\,\mathrm{m}$.« -/
theorem primer1_povprecna (a : ℝ) (s v : ℝ → ℝ) (h : Stalni a 0 0 s v) (h8 : v 8.0 = 100 * kmh) :
    s 8.0 = (v 0 + v 8.0) / 2 * 8.0 ∧ |(v 0 + v 8.0) / 2 - 13.9| < 0.05 ∧ |s 8.0 - 111| < 0.5 := by
  obtain ⟨h1, h2⟩ := p1 h h8
  refine ⟨by rw [h2, h1, h.v0, h8, kmh]; norm_num, by rw [h.v0, h8, kmh, abs_lt]; norm_num, (primer1_pot a s v h h8).2⟩
example := primer1_povprecna (100 / 3.6 / 8.0) _ _ (st_prica _ 0 0) (by norm_num [kmh])

/-- Primer 2, obrazci z začetnima komponentama v_x, v_0y.
trditev: UNI-ULFKKT-FIZ/kinematika#primer2-obrazci
besedilo: »$v_x = v_0\cos\alpha$, $v_{0y} = v_0\sin\alpha$; $t_{\text{let}} = \dfrac{2v_{0y}}{g}$, $h_{\max} = \dfrac{v_{0y}^2}{2g}$, $D = v_x\,t_{\text{let}}$« -/
theorem primer2_obrazci (v₀ α g T H v0x v0y : ℝ) (x y vx vy : ℝ → ℝ) (hv : 0 < v₀) (hg : 0 < g) (hs : 0 < sin α) (h : Met v₀ α g 0 x y vx vy)
    (hx : v0x = vx 0) (hy : v0y = vy 0) (hT : CasLeta y T) (hH : Visina y H) :
    v0x = v₀ * cos α ∧ v0y = v₀ * sin α ∧ T = 2 * v0y / g ∧ H = v0y ^ 2 / (2 * g) ∧ x T = v0x * T := by
  obtain ⟨h1, h2, -⟩ := met_tla hv hg hs h
  rw [hx, hy, h.vx0, h.vy0]
  exact ⟨rfl, rfl, by rw [hT.unique h1]; ring, by rw [hH.unique h2]; ring, (met h T).1⟩
example := primer2_obrazci 20 1 9.81 _ _ _ _ _ _ _ _ (by norm_num) (by norm_num) cos1.2 (met_prica 20 1 9.81 0) rfl rfl
  ((met_tla (by norm_num) (by norm_num) cos1.2 (met_prica 20 1 9.81 0)).1) ((met_tla (by norm_num) (by norm_num) cos1.2 (met_prica 20 1 9.81 0)).2.1)

/-- Meje za cos 20° iz cos 60° = 4c³ − 3c, za sin 20° iz sin² + cos² = 1.
pomozno -/
theorem dvajset : 0.93967 < cos (st 20) ∧ cos (st 20) < 0.93971 ∧ 0.34195 < sin (st 20) ∧ sin (st 20) < 0.34207 := by
  have hp := pi_pos
  have h3 : cos (st 20) * (4 * cos (st 20) ^ 2 - 3) = 1 / 2 := by
    have := cos_three_mul (st 20)
    rw [show 3 * st 20 = π / 3 by unfold st; ring, cos_pi_div_three] at this
    linarith
  have hc : 1 / 2 < cos (st 20) := by
    rw [← cos_pi_div_three]
    have e : st 20 = π / 9 := by unfold st; ring
    rw [e]
    refine cos_lt_cos_of_nonneg_of_le_pi_div_two ?_ ?_ ?_ <;> linarith
  have hs : 0 < sin (st 20) := sin_pos_of_pos_of_lt_pi (by unfold st; positivity) (by unfold st; linarith)
  have hq := sin_sq_add_cos_sq (st 20)
  generalize cos (st 20) = c at *
  generalize sin (st 20) = s at *
  have c0 : 0.866 < c := by
    by_contra hh
    have : 4 * c ^ 2 - 3 ≤ 0 := by nlinarith
    nlinarith
  have c1 : 0.93967 < c := by
    by_contra hh
    have a1 : 4 * c ^ 2 - 3 ≤ 4 * 0.93967 ^ 2 - 3 := by nlinarith
    have a2 : 0 < 4 * c ^ 2 - 3 := by by_contra h'; nlinarith
    nlinarith
  have c2 : c < 0.93971 := by
    by_contra hh
    have a1 : 4 * 0.93971 ^ 2 - 3 ≤ 4 * c ^ 2 - 3 := by nlinarith
    nlinarith
  refine ⟨c1, c2, ?_, ?_⟩ <;> nlinarith
/-- Meje za sin 35°, cos 35° iz dvojnega kota 70° = 90° − 20°.
pomozno -/
theorem petintrideset : 0.57352 < sin (st 35) ∧ sin (st 35) < 0.57363 ∧ 0.81908 < cos (st 35) ∧ cos (st 35) < 0.81922 ∧
    0.93967 < sin (2 * st 35) ∧ sin (2 * st 35) < 0.93971 := by
  have hp := pi_pos
  obtain ⟨h1, h2, h3, h4⟩ := dvajset
  have e : 2 * st 35 = π / 2 - st 20 := by unfold st; ring
  have c := cos_sq (st 35)
  have q := sin_sq_add_cos_sq (st 35)
  rw [e, cos_pi_div_two_sub] at c
  have s0 : 0 < sin (st 35) := sin_pos_of_pos_of_lt_pi (by unfold st; positivity) (by unfold st; linarith)
  have c0 : 0 < cos (st 35) := cos_pos_of_mem_Ioo ⟨by unfold st; linarith, by unfold st; linarith⟩
  rw [e, sin_pi_div_two_sub]
  refine ⟨?_, ?_, ?_, ?_, h1, h2⟩ <;> nlinarith
/-- Met z 20 m/s pod kotom 35°.
pomozno -/
theorem p2 {T H : ℝ} {x y vx vy : ℝ → ℝ} (h : Met 20 (st 35) 9.81 0 x y vx vy) (hT : CasLeta y T) (hH : Visina y H) :
    T = 2 * (20 * sin (st 35)) / 9.81 ∧ H = (20 * sin (st 35)) ^ 2 / (2 * 9.81) ∧ x T = 20 * cos (st 35) * T ∧
      x T = 20 ^ 2 * sin (2 * st 35) / 9.81 := by
  obtain ⟨h1, h2, h3, -⟩ := met_tla (by norm_num) (by norm_num) (by linarith [petintrideset.1]) h
  have e := hT.unique h1
  exact ⟨by rw [e]; ring, by rw [hH.unique h2]; ring, (met h T).1, by rw [e]; exact h3⟩
/-- pomozno -/
theorem p2_prica : ∃ T H, ∃ x y vx vy : ℝ → ℝ, Met 20 (st 35) 9.81 0 x y vx vy ∧ CasLeta y T ∧ Visina y H := by
  have := met_tla (by norm_num) (by norm_num) (by linarith [petintrideset.1]) (met_prica 20 (st 35) 9.81 0)
  exact ⟨_, _, _, _, _, _, met_prica 20 (st 35) 9.81 0, this.1, this.2.1⟩

/-- Primer 2, korak 1: komponenti začetne hitrosti ≈ 16,4 in ≈ 11,5 m/s.
trditev: UNI-ULFKKT-FIZ/kinematika#primer2-komponenti
besedilo: »$v_x = 20 \cdot \cos 35^\circ\,\mathrm{m/s} \approx 16{,}4\,\mathrm{m/s}$, $v_{0y} = 20 \cdot \sin 35^\circ\,\mathrm{m/s} \approx 11{,}5\,\mathrm{m/s}$.« -/
theorem primer2_komponenti (x y vx vy : ℝ → ℝ) (h : Met 20 (st 35) 9.81 0 x y vx vy) :
    (∀ t, vx t = 20 * cos (st 35)) ∧ |vx 0 - 16.4| < 0.05 ∧ vy 0 = 20 * sin (st 35) ∧ |vy 0 - 11.5| < 0.05 := by
  obtain ⟨s1, s2, c1, c2, -⟩ := petintrideset
  exact ⟨fun t => (met h t).2.2.1, by rw [h.vx0]; exact med (by linarith) (by linarith), h.vy0, by rw [h.vy0]; exact med (by linarith) (by linarith)⟩
example := primer2_komponenti _ _ _ _ (met_prica 20 (st 35) 9.81 0)

/-- Primer 2, korak 2: čas leta ≈ 2,34 s.
trditev: UNI-ULFKKT-FIZ/kinematika#primer2-cas
besedilo: »Žoga pristane, ko je spet $y = 0$: $v_{0y}t - \tfrac{1}{2}gt^2 = 0$, torej $t_{\text{let}} = 2v_{0y}/g = 2 \cdot 11{,}47 / 9{,}81\,\mathrm{s} \approx 2{,}34\,\mathrm{s}$.« -/
theorem primer2_cas (T : ℝ) (x y vx vy : ℝ → ℝ) (h : Met 20 (st 35) 9.81 0 x y vx vy) (hT : CasLeta y T) :
    vy 0 * T - 1 / 2 * 9.81 * T ^ 2 = 0 ∧ T = 2 * vy 0 / 9.81 ∧ |vy 0 - 11.47| < 0.005 ∧ |T - 2.34| < 0.005 := by
  obtain ⟨s1, s2, -⟩ := petintrideset
  have h1 := (met_tla (by norm_num) (by norm_num) (by linarith) h).1
  have e : T = 2 * vy 0 / 9.81 := by rw [hT.unique h1, h.vy0]; ring
  refine ⟨?_, e, by rw [h.vy0]; exact med (by linarith) (by linarith), by rw [e, h.vy0]; exact med_del (by norm_num) (by linarith) (by linarith)⟩
  rw [h.vy0, ← hT.1.2, (met h T).2.1]; ring
example : ∃ T, ∃ x y vx vy : ℝ → ℝ, Met 20 (st 35) 9.81 0 x y vx vy ∧ CasLeta y T ∧ |T - 2.34| < 0.005 := by
  obtain ⟨T, H, x, y, vx, vy, h, h1, h2⟩ := p2_prica
  exact ⟨T, x, y, vx, vy, h, h1, (primer2_cas T x y vx vy h h1).2.2.2⟩

/-- Primer 2, korak 3: v najvišji točki je v_y = 0, višina ≈ 6,71 m.
trditev: UNI-ULFKKT-FIZ/kinematika#primer2-visina
besedilo: »V najvišji točki je $v_y = 0$: $h_{\max} = v_{0y}^2/(2g) = 11{,}47^2 / (2 \cdot 9{,}81)\,\mathrm{m} \approx 6{,}71\,\mathrm{m}$.« -/
theorem primer2_visina (H : ℝ) (x y vx vy : ℝ → ℝ) (h : Met 20 (st 35) 9.81 0 x y vx vy) (hH : Visina y H) :
    (∀ t, vy t = 0 → y t = H) ∧ H = vy 0 ^ 2 / (2 * 9.81) ∧ |H - 6.71| < 0.005 := by
  obtain ⟨s1, s2, -⟩ := petintrideset
  obtain ⟨-, h2, -, h4, h5⟩ := met_tla (by norm_num) (by norm_num) (by linarith) h
  have e : H = vy 0 ^ 2 / (2 * 9.81) := by rw [hH.unique h2, h.vy0]; ring
  refine ⟨fun t ht => by rw [(h5 t).1 ht, h4, hH.unique h2], e, ?_⟩
  rw [e, h.vy0]; refine med ?_ ?_
  · rw [lt_div_iff₀ (by norm_num)]; nlinarith
  · rw [div_lt_iff₀ (by norm_num)]; nlinarith
example : ∃ H, ∃ x y vx vy : ℝ → ℝ, Met 20 (st 35) 9.81 0 x y vx vy ∧ Visina y H ∧ |H - 6.71| < 0.005 := by
  obtain ⟨T, H, x, y, vx, vy, h, h1, h2⟩ := p2_prica
  exact ⟨H, x, y, vx, vy, h, h2, (primer2_visina H x y vx vy h h2).2.2⟩

/-- pomozno -/
theorem p2_domet {T : ℝ} {x y vx vy : ℝ → ℝ} (h : Met 20 (st 35) 9.81 0 x y vx vy) (hT : CasLeta y T) :
    x T = vx 0 * T ∧ x T = 20 ^ 2 * sin (2 * st 35) / 9.81 ∧ |x T - 38.3| < 0.05 := by
  obtain ⟨s1, s2, c1, c2, d1, d2⟩ := petintrideset
  obtain ⟨h1, -, h3, -⟩ := met_tla (by norm_num) (by norm_num) (by linarith) h
  have e : x T = 20 ^ 2 * sin (2 * st 35) / 9.81 := by rw [hT.unique h1]; exact h3
  exact ⟨by rw [(met h T).1, h.vx0], e, by rw [e]; exact med_del (by norm_num) (by linarith) (by linarith)⟩
/-- Primer 2, korak 4: domet v_x t_let ≈ 38,3 m, t_let ≈ 2,339 s.
trditev: UNI-ULFKKT-FIZ/kinematika#primer2-domet
besedilo: »Vodoravno je gibanje enakomerno: $D = v_x t_{\text{let}} = 16{,}38\,\mathrm{m/s} \cdot 2{,}339\,\mathrm{s} \approx 38{,}3\,\mathrm{m}$.« -/
theorem primer2_domet (T : ℝ) (x y vx vy : ℝ → ℝ) (h : Met 20 (st 35) 9.81 0 x y vx vy) (hT : CasLeta y T) :
    x T = vx 0 * T ∧ |vx 0 - 16.38| < 0.005 ∧ |T - 2.339| < 0.0005 ∧ |x T - 38.3| < 0.05 := by
  obtain ⟨s1, s2, c1, c2, -⟩ := petintrideset
  have h1 := (primer2_cas T x y vx vy h hT).2.1
  rw [h.vy0] at h1
  exact ⟨(p2_domet h hT).1, by rw [h.vx0]; exact med (by linarith) (by linarith), by rw [h1]; exact med_del (by norm_num) (by linarith) (by linarith), (p2_domet h hT).2.2⟩
example : ∃ T, ∃ x y vx vy : ℝ → ℝ, Met 20 (st 35) 9.81 0 x y vx vy ∧ CasLeta y T ∧ |x T - 38.3| < 0.05 := by
  obtain ⟨T, H, x, y, vx, vy, h, h1, h2⟩ := p2_prica
  exact ⟨T, x, y, vx, vy, h, h1, (primer2_domet T x y vx vy h h1).2.2.2⟩

/-- Primer 2, korak 5: isti domet iz v₀² sin 70°/g.
trditev: UNI-ULFKKT-FIZ/kinematika#primer2-preizkus
besedilo: »$D = v_0^2\sin 70^\circ / g = 400 \cdot 0{,}940 / 9{,}81\,\mathrm{m} \approx 38{,}3\,\mathrm{m}$.« -/
theorem primer2_preizkus (T : ℝ) (x y vx vy : ℝ → ℝ) (h : Met 20 (st 35) 9.81 0 x y vx vy) (hT : CasLeta y T) :
    x T = 20 ^ 2 * sin (st 70) / 9.81 ∧ |sin (st 70) - 0.940| < 0.0005 ∧ |x T - 38.3| < 0.05 := by
  obtain ⟨-, -, -, -, d1, d2⟩ := petintrideset
  have e : 2 * st 35 = st 70 := by unfold st; ring
  obtain ⟨-, h2, h3⟩ := p2_domet h hT
  rw [e] at d1 d2 h2
  exact ⟨h2, med (by linarith) (by linarith), h3⟩
example : ∃ T, ∃ x y vx vy : ℝ → ℝ, Met 20 (st 35) 9.81 0 x y vx vy ∧ CasLeta y T ∧ x T = 20 ^ 2 * sin (st 70) / 9.81 := by
  obtain ⟨T, H, x, y, vx, vy, h, h1, h2⟩ := p2_prica
  exact ⟨T, x, y, vx, vy, h, h1, (primer2_preizkus T x y vx vy h h1).1⟩

/-- Rotor centrifuge s polmerom 0,30 m: kotni pospešek A je stalen, začne iz mirovanja, pri t = 4,0 s ima ω = 20 s⁻¹. -/
structure Rotor (A : ℝ) (φ ω : ℝ → ℝ) (r v a : ℝ → Rav) : Prop where
  st : Stalni A 0 0 φ ω
  w4 : ω 4.0 = 20
  kr : Krozenje 0.30 φ ω (fun _ => A) r v a
/-- pomozno -/
theorem rot {A : ℝ} {φ ω : ℝ → ℝ} {r v a : ℝ → Rav} (h : Rotor A φ ω r v a) :
    A = 5 ∧ (∀ t, ω t = 5 * t) ∧ ∀ t, φ t = 1 / 2 * 5 * t ^ 2 := by
  have e : A = 5 := by
    have := (st_resi h.st 4.0).1
    rw [h.w4] at this; norm_num at this; linarith
  subst e
  exact ⟨rfl, fun t => by rw [(st_resi h.st t).1]; ring, fun t => by rw [(st_resi h.st t).2]; ring⟩
/-- pomozno -/
theorem rot_prica : ∃ A, ∃ φ ω : ℝ → ℝ, ∃ r v a : ℝ → Rav, Rotor A φ ω r v a := by
  obtain ⟨φ, ω, r, v, a, h, k⟩ := kro_prica 0.30 5 0 (by norm_num)
  exact ⟨5, φ, ω, r, v, a, h, by rw [(st_resi h 4.0).1]; norm_num, k⟩

/-- Primer 3, obrazci: količine kroženja s stalnim kotnim pospeškom; število obratov je zasuk, deljen z 2π; a_r = a_t natanko, ko je
kot med pospeškom in hitrostjo 45° (glej `primer3_kot`).
trditev: UNI-ULFKKT-FIZ/kinematika#primer3-obrazci
besedilo: »$\alpha = \dfrac{\omega - \omega_0}{t}$, $a_t = \alpha r$, $a_r = \omega^2 r$, $a = \sqrt{a_t^2 + a_r^2}$, $\varphi = \tfrac{1}{2}\alpha t^2$, $N = \dfrac{\varphi}{2\pi}$, $s = r\varphi$« -/
theorem primer3_obrazci (R A : ℝ) (φ ω : ℝ → ℝ) (r v a : ℝ → Rav) (h : Stalni A 0 0 φ ω) (k : Krozenje R φ ω (fun _ => A) r v a) (hA : 0 < A)
    (t : ℝ) (ht : 0 < t) :
    A = (ω t - ω 0) / t ∧ ⟪a t, et v t⟫ = A * R ∧ ⟪a t, -(R⁻¹ • r t)⟫ = ω t ^ 2 * R ∧ ‖a t‖ = √((A * R) ^ 2 + (ω t ^ 2 * R) ^ 2) ∧
      φ t = 1 / 2 * A * t ^ 2 ∧ ∫ u in (0 : ℝ)..t, ‖v u‖ = R * φ t := by
  obtain ⟨h1, h2⟩ := st_resi h t
  have hw : 0 < ω t := by rw [h1]; have := mul_pos hA ht; linarith
  obtain ⟨-, k1, k2, k3, -⟩ := kro_komp k t hw
  refine ⟨by rw [h1, h.v0]; field_simp; ring, k1, k2, k3, by rw [h2]; ring, ?_⟩
  have : ∀ u ∈ Set.uIcc 0 t, ‖v u‖ = R * ω u := fun u hu => by
    rw [Set.uIcc_of_le ht.le] at hu
    have : 0 ≤ ω u := by rw [(st_resi h u).1]; have := mul_nonneg hA.le hu.1; linarith
    rw [(kro k u).1, (norma_kot _ _).1, abs_of_nonneg (mul_nonneg k.hR.le this)]
  rw [intervalIntegral.integral_congr this, intervalIntegral.integral_const_mul, intervalIntegral.integral_eq_sub_of_hasDerivAt (fun u _ => k.h1 u)
    ((continuous_iff_continuousAt.2 fun u => (k.h2 u).continuousAt).intervalIntegrable _ _), h.x0, sub_zero]
example : ∃ φ ω : ℝ → ℝ, ∃ r v a : ℝ → Rav, Stalni 5 0 0 φ ω ∧ Krozenje 2 φ ω (fun _ => 5) r v a ∧ φ 1 = 1 / 2 * 5 * 1 ^ 2 := by
  obtain ⟨φ, ω, r, v, a, h, k⟩ := kro_prica 2 5 0 (by norm_num)
  exact ⟨φ, ω, r, v, a, h, k, (primer3_obrazci 2 5 φ ω r v a h k (by norm_num) 1 one_pos).2.2.2.2.1⟩

/-- Primer 3, korak 1: kotni pospešek 5,0 s⁻².
trditev: UNI-ULFKKT-FIZ/kinematika#primer3-kotni
besedilo: »Kotni pospešek je stalen, zato $\alpha = 20\,\mathrm{s^{-1}} / 4{,}0\,\mathrm{s} = 5{,}0\,\mathrm{s^{-2}}$.« -/
theorem primer3_kotni (A : ℝ) (φ ω : ℝ → ℝ) (r v a : ℝ → Rav) (h : Rotor A φ ω r v a) : A = 20 / 4.0 ∧ A = 5.0 := by
  rw [(rot h).1]; norm_num
example : ∃ A, ∃ φ ω : ℝ → ℝ, ∃ r v a : ℝ → Rav, Rotor A φ ω r v a ∧ A = 5.0 := by
  obtain ⟨A, φ, ω, r, v, a, h⟩ := rot_prica
  exact ⟨A, φ, ω, r, v, a, h, (primer3_kotni A φ ω r v a h).2⟩

/-- Komponenti in velikost pospeška rotorja ob vsakem t > 0.
pomozno -/
theorem rot_komp {A : ℝ} {φ ω : ℝ → ℝ} {r v a : ℝ → Rav} (h : Rotor A φ ω r v a) {t : ℝ} (ht : 0 < t) :
    ⟪a t, et v t⟫ = 5 * 0.30 ∧ ⟪a t, -((0.30 : ℝ)⁻¹ • r t)⟫ = (5 * t) ^ 2 * 0.30 ∧ ‖a t‖ = √((5 * 0.30) ^ 2 + ((5 * t) ^ 2 * 0.30) ^ 2) ∧
      ‖v t‖ = 5 * t * 0.30 ∧ v t ≠ 0 := by
  obtain ⟨e, h1, -⟩ := rot h
  have := kro_komp h.kr t (by rw [h1]; positivity)
  rw [h1, e] at this
  exact ⟨this.2.1, this.2.2.1, this.2.2.2.1, this.1, this.2.2.2.2⟩

/-- Primer 3, korak 2: tangentni pospešek je ves čas 1,5 m/s².
trditev: UNI-ULFKKT-FIZ/kinematika#primer3-tangentni
besedilo: »Tangentni pospešek: $a_t = \alpha r = 5{,}0\,\mathrm{s^{-2}} \cdot 0{,}30\,\mathrm{m} = 1{,}5\,\mathrm{m/s^2}$. Ves čas pospeševanja je enak.« -/
theorem primer3_tangentni (A : ℝ) (φ ω : ℝ → ℝ) (r v a : ℝ → Rav) (h : Rotor A φ ω r v a) (t : ℝ) (ht : 0 < t) :
    ⟪a t, et v t⟫ = A * 0.30 ∧ ⟪a t, et v t⟫ = 1.5 := by
  rw [(rot_komp h ht).1, (rot h).1]; norm_num
example : ∃ A, ∃ φ ω : ℝ → ℝ, ∃ r v a : ℝ → Rav, Rotor A φ ω r v a ∧ ⟪a 4, et v 4⟫ = 1.5 := by
  obtain ⟨A, φ, ω, r, v, a, h⟩ := rot_prica
  exact ⟨A, φ, ω, r, v, a, h, (primer3_tangentni A φ ω r v a h 4 (by norm_num)).2⟩

/-- Primer 3, korak 3: radialni pospešek (komponenta proti središču) na koncu je 120 m/s².
trditev: UNI-ULFKKT-FIZ/kinematika#primer3-radialni
besedilo: »Radialni pospešek na koncu: $a_r = \omega^2 r = (20\,\mathrm{s^{-1}})^2 \cdot 0{,}30\,\mathrm{m} = 120\,\mathrm{m/s^2}$.« -/
theorem primer3_radialni (A : ℝ) (φ ω : ℝ → ℝ) (r v a : ℝ → Rav) (h : Rotor A φ ω r v a) :
    ⟪a 4.0, -((0.30 : ℝ)⁻¹ • r 4.0)⟫ = ω 4.0 ^ 2 * 0.30 ∧ ⟪a 4.0, -((0.30 : ℝ)⁻¹ • r 4.0)⟫ = 120 := by
  rw [(rot_komp h (by norm_num)).2.1, h.w4]; norm_num
example : ∃ A, ∃ φ ω : ℝ → ℝ, ∃ r v a : ℝ → Rav, Rotor A φ ω r v a ∧ ⟪a 4.0, -((0.30 : ℝ)⁻¹ • r 4.0)⟫ = 120 := by
  obtain ⟨A, φ, ω, r, v, a, h⟩ := rot_prica
  exact ⟨A, φ, ω, r, v, a, h, (primer3_radialni A φ ω r v a h).2⟩

/-- Primer 3, korak 4: celotni pospešek √(1,5² + 120²) ≈ 120 m/s²; radialni del je 80-krat tangentni.
trditev: UNI-ULFKKT-FIZ/kinematika#primer3-celotni
besedilo: »Celotni pospešek: $a = \sqrt{1{,}5^2 + 120^2}\,\mathrm{m/s^2} \approx 120\,\mathrm{m/s^2}$; radialni del močno prevlada.« -/
theorem primer3_celotni (A : ℝ) (φ ω : ℝ → ℝ) (r v a : ℝ → Rav) (h : Rotor A φ ω r v a) :
    ‖a 4.0‖ = √(1.5 ^ 2 + 120 ^ 2) ∧ |‖a 4.0‖ - 120| < 0.5 ∧ ⟪a 4.0, -((0.30 : ℝ)⁻¹ • r 4.0)⟫ = 80 * ⟪a 4.0, et v 4.0⟫ := by
  obtain ⟨h1, h2, h3, -⟩ := rot_komp h (t := 4.0) (by norm_num)
  have e : ‖a 4.0‖ = √(1.5 ^ 2 + 120 ^ 2) := by rw [h3]; norm_num
  obtain ⟨r1, r2⟩ := koren_med (u := 1.5 ^ 2 + 120 ^ 2) (lo := 119.9) (hi := 120.1) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨e, by rw [e]; exact med (by linarith) (by linarith), by rw [h1, h2]; norm_num⟩
example : ∃ A, ∃ φ ω : ℝ → ℝ, ∃ r v a : ℝ → Rav, Rotor A φ ω r v a ∧ |‖a 4.0‖ - 120| < 0.5 := by
  obtain ⟨A, φ, ω, r, v, a, h⟩ := rot_prica
  exact ⟨A, φ, ω, r, v, a, h, (primer3_celotni A φ ω r v a h).2.1⟩

/-- Primer 3, korak 5: zasuk v 4,0 s je 40 rad.
trditev: UNI-ULFKKT-FIZ/kinematika#primer3-zasuk
besedilo: »Zasučni kot (enačba kot pri premem gibanju, le s kotnimi količinami): $\varphi = \tfrac{1}{2} \cdot 5{,}0\,\mathrm{s^{-2}} \cdot (4{,}0\,\mathrm{s})^2 = 40\,\mathrm{rad}$.« -/
theorem primer3_zasuk (A : ℝ) (φ ω : ℝ → ℝ) (r v a : ℝ → Rav) (h : Rotor A φ ω r v a) :
    φ 4.0 = 1 / 2 * A * 4.0 ^ 2 ∧ φ 4.0 = 40 := by
  obtain ⟨e, -, h2⟩ := rot h
  rw [h2, e]; norm_num
example : ∃ A, ∃ φ ω : ℝ → ℝ, ∃ r v a : ℝ → Rav, Rotor A φ ω r v a ∧ φ 4.0 = 40 := by
  obtain ⟨A, φ, ω, r, v, a, h⟩ := rot_prica
  exact ⟨A, φ, ω, r, v, a, h, (primer3_zasuk A φ ω r v a h).2⟩

/-- Primer 3, korak 6: N = 40/(2π) ≈ 6,4 obrata, pot točke na obodu (∫|v| dt) je r φ = 12 m.
trditev: UNI-ULFKKT-FIZ/kinematika#primer3-obrati
besedilo: »Število obratov: $N = 40 / (2\pi) \approx 6{,}4$, pot točke na obodu pa $s = r\varphi = 0{,}30\,\mathrm{m} \cdot 40 = 12\,\mathrm{m}$.« -/
theorem primer3_obrati (A N : ℝ) (φ ω : ℝ → ℝ) (r v a : ℝ → Rav) (h : Rotor A φ ω r v a) (hN : N * (2 * π) = φ 4.0) :
    N = 40 / (2 * π) ∧ |N - 6.4| < 0.05 ∧ ∫ u in (0 : ℝ)..4.0, ‖v u‖ = 0.30 * φ 4.0 ∧ ∫ u in (0 : ℝ)..4.0, ‖v u‖ = 12 := by
  have hf := (primer3_zasuk A φ ω r v a h).2
  have p := pim
  have e : N = 40 / (2 * π) := by rw [eq_div_iff (by positivity), hN, hf]
  have s := (primer3_obrazci 0.30 A φ ω r v a h.st h.kr (by rw [(rot h).1]; norm_num) 4.0 (by norm_num)).2.2.2.2.2
  exact ⟨e, by rw [e]; exact med_del (by positivity) (by linarith) (by linarith), s, by rw [s, hf]; norm_num⟩
example : ∃ A N, ∃ φ ω : ℝ → ℝ, ∃ r v a : ℝ → Rav, Rotor A φ ω r v a ∧ N * (2 * π) = φ 4.0 ∧ |N - 6.4| < 0.05 := by
  obtain ⟨A, φ, ω, r, v, a, h⟩ := rot_prica
  have e : φ 4.0 / (2 * π) * (2 * π) = φ 4.0 := div_mul_cancel₀ _ (by positivity)
  exact ⟨A, _, φ, ω, r, v, a, h, e, (primer3_obrati A _ φ ω r v a h e).2.1⟩

/-- Tangens kota med pospeškom in hitrostjo je a_r/a_t = ω²/α.
pomozno -/
theorem rot_tan {A : ℝ} {φ ω : ℝ → ℝ} {r v a : ℝ → Rav} (h : Rotor A φ ω r v a) {t : ℝ} (ht : 0 < t) :
    tan (InnerProductGeometry.angle (a t) (v t)) = (5 * t) ^ 2 * 0.30 / (5 * 0.30) := by
  obtain ⟨h1, -, h3, h4, h5⟩ := rot_komp h ht
  have hv : 0 < ‖v t‖ := norm_pos_iff.2 h5
  have hi : ⟪a t, v t⟫ = 5 * 0.30 * ‖v t‖ := by
    rw [← h1, et, inner_smul_right]; field_simp
  have q : 0 < (5 * 0.30 : ℝ) ^ 2 + ((5 * t) ^ 2 * 0.30) ^ 2 := by positivity
  have ha : 0 < ‖a t‖ := by rw [h3]; exact Real.sqrt_pos.2 q
  have ha2 : ‖a t‖ ^ 2 = (5 * 0.30) ^ 2 + ((5 * t) ^ 2 * 0.30) ^ 2 := by rw [h3, Real.sq_sqrt q.le]
  rw [InnerProductGeometry.angle, hi, mul_div_mul_right _ _ hv.ne', tan_arccos]
  have : √(1 - (5 * 0.30 / ‖a t‖) ^ 2) = (5 * t) ^ 2 * 0.30 / ‖a t‖ := by
    refine koren_je (by positivity) ?_
    rw [div_pow, div_pow, eq_sub_iff_add_eq, ← add_div, div_eq_one_iff_eq (by positivity), ha2]; ring
  rw [this]; field_simp

/-- Primer 3, korak 7: tangens kota med a in v je a_r/a_t; kot je 45° natanko, ko je a_r = a_t, torej ω² = α, ω = √5,0 ≈ 2,24 s⁻¹.
trditev: UNI-ULFKKT-FIZ/kinematika#primer3-kot
besedilo: »tangens kota med $\vec{a}$ in $\vec{v}$ enak $a_r/a_t$. Kot je $45^\circ$, ko je $a_r = a_t$: $\omega^2 r = \alpha r$, torej $\omega = \sqrt{\alpha} = \sqrt{5{,}0}\,\mathrm{s^{-1}} \approx 2{,}24\,\mathrm{s^{-1}}$.« -/
theorem primer3_kot (A : ℝ) (φ ω : ℝ → ℝ) (r v a : ℝ → Rav) (h : Rotor A φ ω r v a) (t : ℝ) (ht : 0 < t) :
    tan (InnerProductGeometry.angle (a t) (v t)) = ⟪a t, -((0.30 : ℝ)⁻¹ • r t)⟫ / ⟪a t, et v t⟫ ∧
      (InnerProductGeometry.angle (a t) (v t) = st 45 ↔ ω t ^ 2 * 0.30 = A * 0.30) ∧
      (InnerProductGeometry.angle (a t) (v t) = st 45 ↔ ω t = √A) ∧ √A = √5.0 ∧ |√(5.0 : ℝ) - 2.24| < 0.005 := by
  obtain ⟨h1, h2, -, -, h5⟩ := rot_komp h ht
  obtain ⟨e, hw, -⟩ := rot h
  have T := rot_tan h ht
  have hp := pi_pos
  have k1 : InnerProductGeometry.angle (a t) (v t) = st 45 ↔ ω t ^ 2 * 0.30 = A * 0.30 := by
    rw [hw, e, show st 45 = π / 4 by unfold st; ring]
    constructor
    · intro hh
      rw [hh, tan_pi_div_four, eq_comm, div_eq_one_iff_eq (by norm_num)] at T
      exact T
    · intro hh
      rw [hh, div_self (by norm_num)] at T
      have u0 := InnerProductGeometry.angle_nonneg (a t) (v t)
      have u1 : InnerProductGeometry.angle (a t) (v t) < π / 2 := by
        have hv : 0 < ‖v t‖ := norm_pos_iff.2 h5
        have hi : ⟪a t, v t⟫ = 5 * 0.30 * ‖v t‖ := by rw [← h1, et, inner_smul_right]; field_simp
        by_contra hh; push Not at hh
        have c0 := cos_nonpos_of_pi_div_two_le_of_le hh (by linarith [InnerProductGeometry.angle_le_pi (a t) (v t)])
        have c1 := InnerProductGeometry.cos_angle_mul_norm_mul_norm (a t) (v t)
        rw [hi] at c1
        have : 0 < 5 * 0.30 * ‖v t‖ := by positivity
        have := mul_nonpos_of_nonpos_of_nonneg c0 (mul_nonneg (norm_nonneg (a t)) hv.le)
        linarith
      rw [← arctan_tan (by linarith) u1, T, arctan_one]
  obtain ⟨r1, r2⟩ := koren_med (u := 5.0) (lo := 2.236) (hi := 2.2361) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨by rw [T, h1, h2], k1, k1.trans ?_, by rw [e]; norm_num, med (by linarith) (by linarith)⟩
  have w0 : 0 ≤ ω t := by rw [hw]; positivity
  rw [mul_left_inj' (by norm_num)]
  constructor
  · intro hh; rw [← hh, Real.sqrt_sq w0]
  · intro hh; rw [hh, Real.sq_sqrt (by rw [e]; norm_num)]
example : ∃ A, ∃ φ ω : ℝ → ℝ, ∃ r v a : ℝ → Rav, Rotor A φ ω r v a ∧ tan (InnerProductGeometry.angle (a 1) (v 1)) = ⟪a 1, -((0.30 : ℝ)⁻¹ • r 1)⟫ / ⟪a 1, et v 1⟫ := by
  obtain ⟨A, φ, ω, r, v, a, h⟩ := rot_prica
  exact ⟨A, φ, ω, r, v, a, h, (primer3_kot A φ ω r v a h 1 one_pos).1⟩

/-- Čas, ko je kot 45°.
pomozno -/
theorem rot_cas {A : ℝ} {φ ω : ℝ → ℝ} {r v a : ℝ → Rav} (h : Rotor A φ ω r v a) {t : ℝ} (ht : 0 < t) :
    InnerProductGeometry.angle (a t) (v t) = st 45 ↔ t = √5.0 / 5.0 := by
  obtain ⟨-, -, k, e, -⟩ := primer3_kot A φ ω r v a h t ht
  rw [k, e, (rot h).2.1, eq_div_iff (by norm_num)]
  constructor <;> intro hh <;> linarith

/-- Primer 3, korak 8: kot 45° je natanko ob t₁ = √5,0/5,0 ≈ 0,45 s; pred tem je večji tangentni, pozneje radialni pospešek.
trditev: UNI-ULFKKT-FIZ/kinematika#primer3-cas-kota
besedilo: »Kotna hitrost raste kot $\omega = \alpha t$, zato $t_1 = \omega/\alpha = 2{,}236/5{,}0\,\mathrm{s} \approx 0{,}45\,\mathrm{s}$. Pred tem prevladuje tangentni, pozneje radialni pospešek.« -/
theorem primer3_cas_kota (A t₁ : ℝ) (φ ω : ℝ → ℝ) (r v a : ℝ → Rav) (h : Rotor A φ ω r v a) (h1 : 0 < t₁)
    (hk : InnerProductGeometry.angle (a t₁) (v t₁) = st 45) :
    (∀ t, ω t = A * t) ∧ t₁ = ω t₁ / A ∧ |t₁ - 0.45| < 0.005 ∧ (∀ t, 0 < t → t < t₁ → ⟪a t, -((0.30 : ℝ)⁻¹ • r t)⟫ < ⟪a t, et v t⟫) ∧
      ∀ t, t₁ < t → ⟪a t, et v t⟫ < ⟪a t, -((0.30 : ℝ)⁻¹ • r t)⟫ := by
  obtain ⟨e, hw, -⟩ := rot h
  have ht := (rot_cas h h1).1 hk
  obtain ⟨r1, r2⟩ := koren_med (u := 5.0) (lo := 2.236) (hi := 2.2361) (by norm_num) (by norm_num) (by norm_num)
  have s : √(5.0 : ℝ) ^ 2 = 5.0 := Real.sq_sqrt (by norm_num)
  have q : t₁ ^ 2 = 0.2 := by rw [ht, div_pow, s]; norm_num
  refine ⟨fun t => by rw [hw, e], by rw [hw, e]; field_simp, by rw [ht]; exact med_del (by norm_num) (by linarith) (by linarith), fun t t0 hh => ?_, fun t hh => ?_⟩
  · rw [(rot_komp h t0).1, (rot_komp h t0).2.1]
    have : t ^ 2 < t₁ ^ 2 := by gcongr
    linarith
  · rw [(rot_komp h (h1.trans hh)).1, (rot_komp h (h1.trans hh)).2.1]
    have : t₁ ^ 2 < t ^ 2 := by gcongr
    linarith
/-- pomozno -/
theorem t1_poz : 0 < √(5.0 : ℝ) / 5.0 := div_pos (Real.sqrt_pos.2 (by norm_num)) (by norm_num)
example : ∃ A t₁, ∃ φ ω : ℝ → ℝ, ∃ r v a : ℝ → Rav, Rotor A φ ω r v a ∧ 0 < t₁ ∧ InnerProductGeometry.angle (a t₁) (v t₁) = st 45 ∧ |t₁ - 0.45| < 0.005 := by
  obtain ⟨A, φ, ω, r, v, a, h⟩ := rot_prica
  have k := (rot_cas h t1_poz).2 rfl
  exact ⟨A, _, φ, ω, r, v, a, h, t1_poz, k, (primer3_cas_kota A _ φ ω r v a h t1_poz k).2.2.1⟩

/-- Primer 3, odgovor: vse skupaj; celotni pospešek je ≈ 12 g (g = 9,81 m/s²).
trditev: UNI-ULFKKT-FIZ/kinematika#primer3-odgovor
besedilo: »Odgovor: ob koncu je $a_t = 1{,}5\,\mathrm{m/s^2}$, $a_r = 120\,\mathrm{m/s^2}$ in $a \approx 120\,\mathrm{m/s^2}$ (približno $12\,g$); rotor pri pospeševanju naredi približno $6{,}4$ obrata, točka na obodu prepotuje $12\,\mathrm{m}$. Kot $45^\circ$ med pospeškom in hitrostjo je ob $t_1 \approx 0{,}45\,\mathrm{s}$.« -/
theorem primer3_odgovor (A N t₁ : ℝ) (φ ω : ℝ → ℝ) (r v a : ℝ → Rav) (h : Rotor A φ ω r v a) (hN : N * (2 * π) = φ 4.0) (h1 : 0 < t₁)
    (hk : InnerProductGeometry.angle (a t₁) (v t₁) = st 45) :
    ⟪a 4.0, et v 4.0⟫ = 1.5 ∧ ⟪a 4.0, -((0.30 : ℝ)⁻¹ • r 4.0)⟫ = 120 ∧ |‖a 4.0‖ - 120| < 0.5 ∧ |‖a 4.0‖ / 9.81 - 12| < 0.5 ∧ |N - 6.4| < 0.05 ∧
      ∫ u in (0 : ℝ)..4.0, ‖v u‖ = 12 ∧ |t₁ - 0.45| < 0.005 := by
  have b := (primer3_celotni A φ ω r v a h).2.1
  have b' := abs_lt.1 b
  exact ⟨(primer3_tangentni A φ ω r v a h 4.0 (by norm_num)).2, (primer3_radialni A φ ω r v a h).2, b, med_del (by norm_num) (by linarith) (by linarith),
    (primer3_obrati A N φ ω r v a h hN).2.1, (primer3_obrati A N φ ω r v a h hN).2.2.2, (primer3_cas_kota A t₁ φ ω r v a h h1 hk).2.2.1⟩
example : ∃ A N t₁, ∃ φ ω : ℝ → ℝ, ∃ r v a : ℝ → Rav, Rotor A φ ω r v a ∧ N * (2 * π) = φ 4.0 ∧ 0 < t₁ ∧
    InnerProductGeometry.angle (a t₁) (v t₁) = st 45 ∧ |‖a 4.0‖ / 9.81 - 12| < 0.5 := by
  obtain ⟨A, φ, ω, r, v, a, h⟩ := rot_prica
  have k := (rot_cas h t1_poz).2 rfl
  have e : φ 4.0 / (2 * π) * (2 * π) = φ 4.0 := div_mul_cancel₀ _ (by positivity)
  exact ⟨A, _, _, φ, ω, r, v, a, h, e, t1_poz, k, (primer3_odgovor A _ _ φ ω r v a h e t1_poz k).2.2.2.1⟩

/-- Vodoravni met z višine h: čas leta √(2h/g).
pomozno -/
theorem vod {v₀ g h : ℝ} {x y vx vy : ℝ → ℝ} (hg : 0 < g) (hh : 0 < h) (m : Met v₀ 0 g h x y vx vy) :
    CasLeta y (√(2 * h / g)) ∧ ∀ t, x t = v₀ * t ∧ y t = h - 1 / 2 * g * t ^ 2 ∧ vx t = v₀ ∧ vy t = -(g * t) := by
  have e : ∀ t, x t = v₀ * t ∧ y t = h - 1 / 2 * g * t ^ 2 ∧ vx t = v₀ ∧ vy t = -(g * t) := fun t => by
    obtain ⟨h1, h2, h3, h4⟩ := met m t
    rw [cos_zero] at h1 h3; rw [sin_zero] at h2 h4
    exact ⟨by rw [h1]; ring, by rw [h2]; ring, by rw [h3]; ring, by rw [h4]; ring⟩
  have s : √(2 * h / g) ^ 2 = 2 * h / g := Real.sq_sqrt (by positivity)
  refine ⟨⟨⟨Real.sqrt_pos.2 (by positivity), by rw [(e _).2.1, s]; field_simp; ring⟩, ?_⟩, e⟩
  rintro t ⟨ht, h0⟩
  rw [(e t).2.1] at h0
  rw [show 2 * h / g = t ^ 2 by field_simp; linarith, Real.sqrt_sq ht.le]

/-- Primer 4, obrazci za spust s hitrostjo v_x vodoravno (ob času leta t je y = 0).
trditev: UNI-ULFKKT-FIZ/kinematika#primer4-obrazci
besedilo: »$h = \tfrac{1}{2}gt^2$, $D = v_x t$, $v_y = gt$, $v = \sqrt{v_x^2 + v_y^2}$« -/
theorem primer4_obrazci (v₀ g h t : ℝ) (x y vx vy : ℝ → ℝ) (hg : 0 < g) (hh : 0 < h) (m : Met v₀ 0 g h x y vx vy) (ht : CasLeta y t) :
    h = 1 / 2 * g * t ^ 2 ∧ x t = v₀ * t ∧ |vy t| = g * t ∧ ‖(!₂[vx t, vy t] : Rav)‖ = √(v₀ ^ 2 + (g * t) ^ 2) := by
  obtain ⟨-, e⟩ := vod hg hh m
  have h0 := ht.1.2
  have t0 := ht.1.1
  rw [(e t).2.1] at h0
  refine ⟨by linarith, (e t).1, ?_, ?_⟩
  · rw [(e t).2.2.2, abs_neg, abs_of_pos (by positivity)]
  · rw [norma2, (e t).2.2.1, (e t).2.2.2, neg_sq]
example := primer4_obrazci 10 9.81 20 _ _ _ _ _ (by norm_num) (by norm_num) (met_prica 10 0 9.81 20) ((vod (by norm_num) (by norm_num) (met_prica 10 0 9.81 20)).1)

/-- Primer 4, korak 1: paket ima ob spustu v_x = 10 m/s in v_y = 0; vodoravna hitrost ostane 10 m/s, navpično je pospešek ves čas −g.
trditev: UNI-ULFKKT-FIZ/kinematika#primer4-zacetek
besedilo: »Paket ima ob spustu hitrost drona, zato je $v_x = 10\,\mathrm{m/s}$ in $v_{0y} = 0$; vodoravno se giblje enakomerno, navpično prosto pada.« -/
theorem primer4_zacetek (x y vx vy : ℝ → ℝ) (m : Met 10 0 9.81 20 x y vx vy) :
    vx 0 = 10 ∧ vy 0 = 0 ∧ ∀ t, vx t = 10 ∧ x t = 10 * t ∧ HasDerivAt vy (-9.81) t ∧ y t = 20 - 1 / 2 * 9.81 * t ^ 2 := by
  obtain ⟨-, e⟩ := vod (by norm_num) (by norm_num) m
  exact ⟨(e 0).2.2.1, by rw [m.vy0, sin_zero, mul_zero], fun t => ⟨(e t).2.2.1, (e t).1, m.ay t, (e t).2.1⟩⟩
example := primer4_zacetek _ _ _ _ (met_prica 10 0 9.81 20)

/-- pomozno -/
theorem p4 {T : ℝ} {x y vx vy : ℝ → ℝ} (m : Met 10 0 9.81 20 x y vx vy) (hT : CasLeta y T) :
    T = √(2 * 20 / 9.81) ∧ 2.0192 < T ∧ T < 2.0193 := by
  have e := hT.unique (vod (by norm_num) (by norm_num) m).1
  obtain ⟨r1, r2⟩ := koren_med (u := 2 * 20 / 9.81) (lo := 2.0192) (hi := 2.0193) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨e, by rw [e]; exact r1, by rw [e]; exact r2⟩

/-- Primer 4, korak 2: čas padca √(2h/g) ≈ 2,02 s.
trditev: UNI-ULFKKT-FIZ/kinematika#primer4-cas
besedilo: »$t = \sqrt{2h/g} = \sqrt{2 \cdot 20/9{,}81}\,\mathrm{s} \approx 2{,}02\,\mathrm{s}$.« -/
theorem primer4_cas (T : ℝ) (x y vx vy : ℝ → ℝ) (m : Met 10 0 9.81 20 x y vx vy) (hT : CasLeta y T) :
    T = √(2 * 20 / 9.81) ∧ |T - 2.02| < 0.005 := by
  obtain ⟨h1, h2, h3⟩ := p4 m hT
  exact ⟨h1, med (by linarith) (by linarith)⟩
example := primer4_cas _ _ _ _ _ (met_prica 10 0 9.81 20) ((vod (by norm_num) (by norm_num) (met_prica 10 0 9.81 20)).1)

/-- Primer 4, korak 3: vodoravna razdalja ≈ 20,2 m, navpična hitrost ≈ 19,8 m/s, hitrost ob pristanku ≈ 22,2 m/s.
trditev: UNI-ULFKKT-FIZ/kinematika#primer4-pristanek
besedilo: »$D = 10\,\mathrm{m/s} \cdot 2{,}02\,\mathrm{s} \approx 20{,}2\,\mathrm{m}$. Navpična hitrost je $v_y = 9{,}81 \cdot 2{,}02\,\mathrm{m/s} \approx 19{,}8\,\mathrm{m/s}$, zato $v = \sqrt{10^2 + 19{,}8^2}\,\mathrm{m/s} \approx 22{,}2\,\mathrm{m/s}$.« -/
theorem primer4_pristanek (T : ℝ) (x y vx vy : ℝ → ℝ) (m : Met 10 0 9.81 20 x y vx vy) (hT : CasLeta y T) :
    x T = 10 * T ∧ |x T - 20.2| < 0.05 ∧ |vy T| = 9.81 * T ∧ |(|vy T|) - 19.8| < 0.05 ∧ ‖(!₂[vx T, vy T] : Rav)‖ = √(10 ^ 2 + (9.81 * T) ^ 2) ∧
      |‖(!₂[vx T, vy T] : Rav)‖ - 22.2| < 0.05 := by
  obtain ⟨h1, h2, h3⟩ := p4 m hT
  obtain ⟨-, k1, k2, k3⟩ := primer4_obrazci 10 9.81 20 T x y vx vy (by norm_num) (by norm_num) m hT
  obtain ⟨r1, r2⟩ := koren_med (u := 10 ^ 2 + (9.81 * T) ^ 2) (lo := 22.18) (hi := 22.2) (by norm_num) (by nlinarith) (by nlinarith)
  exact ⟨k1, by rw [k1]; exact med (by linarith) (by linarith), k2, by rw [k2]; exact med (by linarith) (by linarith), k3,
    by rw [k3]; exact med (by linarith) (by linarith)⟩
example := primer4_pristanek _ _ _ _ _ (met_prica 10 0 9.81 20) ((vod (by norm_num) (by norm_num) (met_prica 10 0 9.81 20)).1)

/-! ## Pogoste napake, povzetek, za izpit -/

/-- Pogoste napake: pri enakomernem kroženju je velikost hitrosti stalna, a_r = v²/r pa ni nič in smer se spreminja (a ≠ 0).
trditev: UNI-ULFKKT-FIZ/kinematika#napaka-krozenje
besedilo: »Velikost hitrosti je stalna, smer pa se spreminja, zato je $a_r = v^2/r \neq 0$.« -/
theorem napaka_krozenje (R w : ℝ) (r v a : ℝ → Rav) (hw : 0 < w) (h : Krozenje R (fun t => w * t) (fun _ => w) (fun _ => 0) r v a) (t : ℝ) :
    ‖v t‖ = ‖v 0‖ ∧ ‖a t‖ = ‖v t‖ ^ 2 / R ∧ ‖v t‖ ^ 2 / R ≠ 0 ∧ v (t + π / w) = -v t := by
  have n := fun t => (kro_komp h t hw).1
  have hR := h.hR
  refine ⟨by rw [n, n], by rw [n, (kro_en h t).2]; field_simp, by rw [n]; positivity, ?_⟩
  rw [(kro h _).1, (kro h t).1, ← neg_one_smul ℝ (!₂[R * w * -sin (w * t), R * w * cos (w * t)] : Rav), krat2, enak2, show w * (t + π / w) = w * t + π by field_simp, sin_add_pi, cos_add_pi]
  constructor <;> ring
example : ∃ r v a : ℝ → Rav, Krozenje 2 (fun t => 3 * t) (fun _ => 3) (fun _ => 0) r v a ∧ ‖v 1‖ ^ 2 / 2 ≠ 0 := by
  obtain ⟨r, v, a, h⟩ := en_prica 2 3 (by norm_num)
  exact ⟨r, v, a, h, (napaka_krozenje 2 3 r v a (by norm_num) h 1).2.2.1⟩

/-- Pogoste napake: obrazec x₀ + v₀t + c t²/2 velja ob vseh časih natanko tedaj, ko je pospešek ves čas enak c.
trditev: UNI-ULFKKT-FIZ/kinematika#napaka-stalni
besedilo: »$x = x_0 + v_0 t + \tfrac{1}{2}at^2$ velja le pri stalnem $a$« -/
theorem napaka_stalni (x v a : ℝ → ℝ) (c : ℝ) (h1 : ∀ t, HasDerivAt x (v t) t) (h2 : ∀ t, HasDerivAt v (a t) t) :
    (∀ t, x t = x 0 + v 0 * t + 1 / 2 * c * t ^ 2) ↔ ∀ t, a t = c := by
  constructor
  · intro h
    have ev : v = fun t => v 0 + c * t := funext fun t =>
      (h1 t).unique ((funext h : x = fun t => x 0 + v 0 * t + 1 / 2 * c * t ^ 2) ▸ (st_odv c (x 0) (v 0) t).2)
    intro t
    have k := h2 t
    rw [ev] at k
    exact k.unique (st_odv c (x 0) (v 0) t).1
  · intro h t
    exact (st_resi (⟨h1, fun t => h t ▸ h2 t, rfl, rfl⟩ : Stalni c (x 0) (v 0) x v) t).2
example := (napaka_stalni _ _ _ 2 ((st_prica 2 3 1).hx) ((st_prica 2 3 1).hv)).2 (fun _ => rfl) 1

/-- Pogoste napake: n obratov na minuto je ω = 2πν z ν = n/60 s⁻¹ (zasuk 2πn v 60 s); s = rφ velja s kotom v radianih, s številom
stopinj x (φ = x·π/180, x ≠ 0) pa ne.
trditev: UNI-ULFKKT-FIZ/kinematika#napaka-radiani
besedilo: »V $s = r\varphi$ in $v = \omega r$ mora biti kot v radianih. Obrate na minuto pretvoriš v kotno hitrost z $\omega = 2\pi \nu$, kjer je $\nu$ v obratih na sekundo (deli s $60$).« -/
theorem napaka_radiani (n w R x s : ℝ) (h : w * 60 = 2 * π * n) (hR : 0 < R) (hx : x ≠ 0) (hs : s = R * st x) :
    w = 2 * π * (n / 60) ∧ s ≠ R * x := by
  refine ⟨by linarith, fun hh => ?_⟩
  have p := pi_lt_four
  rw [hs, st, mul_right_inj' hR.ne', mul_div_assoc] at hh
  have := mul_left_cancel₀ hx (hh.trans (mul_one x).symm)
  linarith
example := napaka_radiani 60 (2 * π) 1 90 _ (by ring) (by norm_num) (by norm_num) rfl

/-- Povzetek: smer sekante gre v smer hitrosti; lego in hitrost dobimo nazaj z integriranjem ob znanih začetnih vrednostih.
trditev: UNI-ULFKKT-FIZ/kinematika#povzetek-integriranje
besedilo: »$\vec{v} = \mathrm{d}\vec{r}/\mathrm{d}t$ je tangentna na tir, $\vec{a} = \mathrm{d}\vec{v}/\mathrm{d}t$; obratno lego in hitrost dobimo z integriranjem ob znanih začetnih pogojih.« -/
theorem povzetek_integriranje (r v a : ℝ → E) [CompleteSpace E] (h1 : ∀ t, HasDerivAt r (v t) t) (h2 : ∀ t, HasDerivAt v (a t) t)
    (hc : Continuous a) (t : ℝ) :
    (v t ≠ 0 → Tendsto (fun d => ‖r (t + d) - r t‖⁻¹ • (r (t + d) - r t)) (𝓝[>] 0) (𝓝 (‖v t‖⁻¹ • v t))) ∧
      v t = v 0 + ∫ u in (0 : ℝ)..t, a u ∧ r t = r 0 + ∫ u in (0 : ℝ)..t, v u :=
  ⟨sekanta (h1 t), (integriranje r v a h1 h2 hc t).1, (integriranje r v a h1 h2 hc t).2⟩
example := (povzetek_integriranje _ _ _ ((st_prica 2 3 1).hx) ((st_prica 2 3 1).hv) continuous_const 5).1 (by norm_num)

/-- Povzetek: enačbe za stalni pospešek.
trditev: UNI-ULFKKT-FIZ/kinematika#povzetek-stalni
besedilo: »Stalni pospešek: $v = v_0 + at$, $x = x_0 + v_0t + \tfrac{1}{2}at^2$, $v^2 = v_0^2 + 2a\Delta x$.« -/
theorem povzetek_stalni (a x₀ v₀ : ℝ) (x v : ℝ → ℝ) (h : Stalni a x₀ v₀ x v) (t : ℝ) :
    v t = v₀ + a * t ∧ x t = x₀ + v₀ * t + 1 / 2 * a * t ^ 2 ∧ v t ^ 2 = v₀ ^ 2 + 2 * a * (x t - x 0) := by
  rw [h.x0]; exact stalni_pospesek a x₀ v₀ x v h t
example := povzetek_stalni 2 3 1 _ _ (st_prica 2 3 1) 5

/-- Povzetek: tangentni del pospeška je odvod velikosti hitrosti, radialni pa, kjer je tir ukrivljen (de_t/dt ≠ 0), v²/R.
trditev: UNI-ULFKKT-FIZ/kinematika#povzetek-razcep
besedilo: »$a_t = \mathrm{d}v/\mathrm{d}t$, $a_r = v^2/R$.« -/
theorem povzetek_razcep (v : ℝ → E) (a : E) (t : ℝ) (hv : HasDerivAt v a t) (h0 : v t ≠ 0) (he : deriv (et v) t ≠ 0) :
    HasDerivAt (fun t => ‖v t‖) ⟪a, et v t⟫ t ∧ ‖a - ⟪a, et v t⟫ • et v t‖ = ‖v t‖ ^ 2 / krivR v t :=
  ⟨tangentni_pospesek v a t hv h0, (radialni_pospesek v a t hv h0 he).2.1⟩
example := povzetek_razcep _ _ 0 (krog23.2.1 0) krog23_ne krog23_et

/-- Povzetek: vodoravna hitrost je stalna, navpični pospešek −g, domet v₀² sin 2α/g je največji natanko pri 45°.
trditev: UNI-ULFKKT-FIZ/kinematika#povzetek-met
besedilo: »Poševni met: vodoravno enakomerno, navpično pospešeno z $-g$; $D = v_0^2\sin 2\alpha/g$, največji pri $45^\circ$.« -/
theorem povzetek_met (v₀ α g T : ℝ) (x y vx vy : ℝ → ℝ) (hv : 0 < v₀) (hg : 0 < g) (h0 : 0 < α) (h1 : α < π / 2) (h : Met v₀ α g 0 x y vx vy)
    (hT : CasLeta y T) :
    (∀ t, vx t = vx 0 ∧ HasDerivAt vy (-g) t) ∧ x T = v₀ ^ 2 * sin (2 * α) / g ∧ x T ≤ domet v₀ g (st 45) ∧ (x T = domet v₀ g (st 45) ↔ α = st 45) := by
  have e : st 45 = π / 4 := by unfold st; ring
  obtain ⟨a1, -, a3, -⟩ := met_tla hv hg (sin_pos_of_pos_of_lt_pi h0 (by linarith)) h
  obtain ⟨d1, d2, -⟩ := domet_max hv hg h0 h1
  have k : x T = domet v₀ g α := by rw [hT.unique a1]; exact a3
  rw [e, k]
  exact ⟨fun t => ⟨by rw [(met h t).2.2.1, h.vx0], h.ay t⟩, rfl, d1, d2⟩
example := povzetek_met 20 1 9.81 _ _ _ _ _ (by norm_num) (by norm_num) one_pos (by linarith [pi_gt_three]) (met_prica 20 1 9.81 0)
  ((met_tla (by norm_num) (by norm_num) cos1.2 (met_prica 20 1 9.81 0)).1)

/-- Povzetek kroženja; obhodni čas pri stalni kotni hitrosti je 2π/ω.
trditev: UNI-ULFKKT-FIZ/kinematika#povzetek-krozenje
besedilo: »Kroženje: $\omega = \mathrm{d}\varphi/\mathrm{d}t$, $v = \omega r$, $a_t = \alpha r$, $a_r = \omega^2 r$, $t_0 = 2\pi/\omega$.« -/
theorem povzetek_krozenje (R : ℝ) (φ ω α : ℝ → ℝ) (r v a : ℝ → Rav) (h : Krozenje R φ ω α r v a) (t : ℝ) (ht : 0 < ω t) :
    HasDerivAt φ (ω t) t ∧ ‖v t‖ = ω t * R ∧ ⟪a t, et v t⟫ = α t * R ∧ ⟪a t, -(R⁻¹ • r t)⟫ = ω t ^ 2 * R ∧
      ∀ w, 0 < w → φ = (fun t => w * t) → IsLeast {T | 0 < T ∧ ∀ t, r (t + T) = r t} (2 * π / w) := by
  obtain ⟨h1, h2, h3, -⟩ := kro_komp h t ht
  refine ⟨h.h1 t, h1, h2, h3, fun w hw e => obhod (R := R) (v := v) (a := a) hw ?_⟩
  subst e
  have ew : ω = fun _ => w := funext fun t => (h.h1 t).unique (((hasDerivAt_id' t).const_mul w).congr_deriv (by ring))
  subst ew
  have ea : α = fun _ => 0 := funext fun t => (h.h2 t).unique (hasDerivAt_const t w)
  subst ea; exact h
example : ∃ r v a : ℝ → Rav, Krozenje 2 (fun t => 3 * t) (fun _ => 3) (fun _ => 0) r v a ∧ IsLeast {T | 0 < T ∧ ∀ t, r (t + T) = r t} (2 * π / 3) := by
  obtain ⟨r, v, a, h⟩ := en_prica 2 3 (by norm_num)
  exact ⟨r, v, a, h, (povzetek_krozenje 2 _ _ _ r v a h 1 (by norm_num)).2.2.2.2 3 (by norm_num) rfl⟩

/-- Za izpit: tretja enačba za stalni pospešek; pri nestalnem pospešku enačb ne smeš uporabiti (iz x = x₀ + v₀t + ct²/2 sledi a = c).
trditev: UNI-ULFKKT-FIZ/kinematika#izpit-stalni
besedilo: »enačb za stalni pospešek z integriranjem, vključno z $v^2 = v_0^2 + 2a(x - x_0)$, in kdaj jih ne smeš uporabiti« -/
theorem izpit_stalni (x v a : ℝ → ℝ) (h1 : ∀ t, HasDerivAt x (v t) t) (h2 : ∀ t, HasDerivAt v (a t) t) (hc : Continuous a) :
    (∀ t, v t = v 0 + ∫ u in (0 : ℝ)..t, a u) ∧ (∀ c, (∀ t, a t = c) → ∀ t, v t ^ 2 = v 0 ^ 2 + 2 * c * (x t - x 0)) ∧
      ∀ c, (¬ ∀ t, a t = c) → ¬ ∀ t, x t = x 0 + v 0 * t + 1 / 2 * c * t ^ 2 :=
  ⟨fun t => (integriranje x v a h1 h2 hc t).1, fun c h t => st_kv (⟨h1, fun t => h t ▸ h2 t, rfl, rfl⟩ : Stalni c (x 0) (v 0) x v) t,
    fun c h hh => h ((napaka_stalni x v a c h1 h2).1 hh)⟩
example := (izpit_stalni _ _ _ ((st_prica 2 3 1).hx) ((st_prica 2 3 1).hv) continuous_const).2.1 2 (fun _ => rfl) 1

/-- Za izpit: pri enakomernem kroženju je a = −ω² r.
trditev: UNI-ULFKKT-FIZ/kinematika#izpit-krozenje
besedilo: »dokaz $\vec{a} = -\omega^2\vec{r}$ za enakomerno kroženje;« -/
theorem izpit_krozenje (R w : ℝ) (φ : ℝ → ℝ) (r v a : ℝ → Rav) (h : Krozenje R φ (fun _ => w) (fun _ => 0) r v a) (t : ℝ) : a t = -(w ^ 2) • r t :=
  (kro_en h t).1
example : ∃ r v a : ℝ → Rav, Krozenje 2 (fun t => 3 * t) (fun _ => 3) (fun _ => 0) r v a ∧ a 1 = -(3 ^ 2 : ℝ) • r 1 := by
  obtain ⟨r, v, a, h⟩ := en_prica 2 3 (by norm_num)
  exact ⟨r, v, a, h, izpit_krozenje 2 3 _ r v a h 1⟩

/-- Kot v prvem kvadrantu iz sinusa in kosinusa (sin > cos).
pomozno -/
theorem kot_med {δ c s : ℝ} (d0 : 0 < δ) (d1 : δ < π / 2) (hc : cos δ = c) (hs : sin δ = s) (h : c < s) :
    π / 4 + 0.70710 * (s - c) < δ ∧ ∀ y, 0 < y → 0.70711 * (s - c) ≤ y - y ^ 3 / 6 → δ < π / 4 + y := by
  have hp := pi_pos
  have e : sin (δ - π / 4) = √2 / 2 * (s - c) := by
    rw [sin_sub, cos_pi_div_four, sin_pi_div_four, hc, hs]; ring
  obtain ⟨r1, r2⟩ := koren_med (u := 2) (lo := 1.41420) (hi := 1.41422) (by norm_num) (by norm_num) (by norm_num)
  have u0 : 0 < δ - π / 4 := by
    by_contra hh; push Not at hh
    have := sin_nonpos_of_nonpos_of_neg_pi_le hh (by linarith)
    rw [e] at this
    have : 0 < √2 / 2 * (s - c) := mul_pos (by linarith) (by linarith)
    linarith
  constructor
  · have := sin_lt u0
    rw [e] at this; nlinarith
  · intro y hy hyy
    by_contra hh; push Not at hh
    have m1 : sin y ≤ sin (δ - π / 4) := sin_le_sin_of_le_of_le_pi_div_two (by linarith) (by linarith) (by linarith)
    have m2 := sin_gt_sub_cube hy
    rw [e] at m1; nlinarith

/-! ### Naloga 1: met s strehe -/

/-- pomozno -/
theorem st30 : cos (st 30) = √3 / 2 ∧ sin (st 30) = 1 / 2 := by
  have e : st 30 = π / 6 := by unfold st; ring
  rw [e]; exact ⟨cos_pi_div_six, sin_pi_div_six⟩
/-- pomozno -/
theorem koren3 : 1.73205 < √(3 : ℝ) ∧ √(3 : ℝ) < 1.73206 ∧ √(3 : ℝ) ^ 2 = 3 :=
  ⟨(koren_med (hi := 1.73206) (by norm_num) (by norm_num) (by norm_num)).1, (koren_med (lo := 1.73205) (by norm_num) (by norm_num) (by norm_num)).2,
    Real.sq_sqrt (by norm_num)⟩
/-- pomozno -/
theorem k291 : 17.0789 < √(7.5 ^ 2 + 4 * 4.905 * 12 : ℝ) ∧ √(7.5 ^ 2 + 4 * 4.905 * 12 : ℝ) < 17.079 ∧ √(7.5 ^ 2 + 4 * 4.905 * 12 : ℝ) ^ 2 = 291.69 :=
  ⟨(koren_med (hi := 17.079) (by norm_num) (by norm_num) (by norm_num)).1, (koren_med (lo := 17.0789) (by norm_num) (by norm_num) (by norm_num)).2,
    by rw [Real.sq_sqrt (by norm_num)]; norm_num⟩
/-- Met s 15 m/s pod kotom 30° z višine 12 m.
pomozno -/
theorem n1 {x y vx vy : ℝ → ℝ} (h : Met 15 (st 30) 9.81 12 x y vx vy) :
    (∀ t, x t = 7.5 * √3 * t ∧ y t = 12 + 7.5 * t - 4.905 * t ^ 2 ∧ vx t = 7.5 * √3 ∧ vy t = 7.5 - 9.81 * t) ∧
      CasLeta y ((7.5 + √(7.5 ^ 2 + 4 * 4.905 * 12)) / 9.81) := by
  have e : ∀ t, x t = 7.5 * √3 * t ∧ y t = 12 + 7.5 * t - 4.905 * t ^ 2 ∧ vx t = 7.5 * √3 ∧ vy t = 7.5 - 9.81 * t := fun t => by
    obtain ⟨h1, h2, h3, h4⟩ := met h t
    rw [st30.1] at h1 h3; rw [st30.2] at h2 h4
    have k : (7.5 : ℝ) = 15 * (1 / 2) := by norm_num
    refine ⟨by rw [h1, k]; ring, by rw [h2]; norm_num, by rw [h3, k]; ring, by rw [h4]; norm_num⟩
  obtain ⟨r1, r2, r3⟩ := k291
  generalize √(7.5 ^ 2 + 4 * 4.905 * 12 : ℝ) = s at *
  refine ⟨e, ⟨div_pos (by linarith) (by norm_num), ?_⟩, ?_⟩
  · rw [(e _).2.1, div_pow, show (7.5 + s) ^ 2 = 56.25 + 15 * s + s ^ 2 by norm_num; ring, r3]; norm_num; ring
  · rintro t ⟨ht, h0⟩
    rw [(e t).2.1] at h0
    rw [div_le_iff₀ (by norm_num)]
    have h0' : (9.81 * t - 7.5) ^ 2 = s ^ 2 := by rw [r3]; norm_num at h0 ⊢; linarith
    rcases sq_eq_sq_iff_eq_or_eq_neg.1 h0' with hh | hh
    · linarith
    · exfalso; linarith
/-- pomozno -/
theorem n1T {T : ℝ} {x y vx vy : ℝ → ℝ} (h : Met 15 (st 30) 9.81 12 x y vx vy) (hT : CasLeta y T) :
    T = (7.5 + √(7.5 ^ 2 + 4 * 4.905 * 12)) / 9.81 ∧ 2.50549 < T ∧ T < 2.50551 ∧ vy T = -√(7.5 ^ 2 + 4 * 4.905 * 12) := by
  obtain ⟨e, h1⟩ := n1 h
  obtain ⟨r1, r2, -⟩ := k291
  have eT := hT.unique h1
  refine ⟨eT, by rw [eT, lt_div_iff₀ (by norm_num)]; linarith, by rw [eT, div_lt_iff₀ (by norm_num)]; linarith, ?_⟩
  rw [(e T).2.2.2, eT, mul_div_cancel₀ _ (by norm_num)]; ring

/-- Naloga 1, korak 1: v_x = 15 cos 30° ≈ 12,99 m/s, v_0y = 15 sin 30° = 7,5 m/s.
trditev: UNI-ULFKKT-FIZ/kinematika#naloga1-komponenti
besedilo: »Izhodišče postavimo ob vznožje stavbe pod točko meta, os $y$ navzgor: $y_0 = 12\,\mathrm{m}$, $v_x = 15\cos 30^\circ\,\mathrm{m/s} \approx 12{,}99\,\mathrm{m/s}$, $v_{0y} = 15\sin 30^\circ\,\mathrm{m/s} = 7{,}5\,\mathrm{m/s}$.« -/
theorem naloga1_komponenti (x y vx vy : ℝ → ℝ) (h : Met 15 (st 30) 9.81 12 x y vx vy) :
    y 0 = 12 ∧ vx 0 = 15 * cos (st 30) ∧ |vx 0 - 12.99| < 0.005 ∧ vy 0 = 15 * sin (st 30) ∧ vy 0 = 7.5 := by
  obtain ⟨r1, r2, -⟩ := koren3
  refine ⟨h.y0, h.vx0, ?_, h.vy0, by rw [h.vy0, st30.2]; norm_num⟩
  rw [((n1 h).1 0).2.2.1]; exact med (by linarith) (by linarith)
example := naloga1_komponenti _ _ _ _ (met_prica 15 (st 30) 9.81 12)

/-- Naloga 1, korak 2: pristanek je edina pozitivna rešitev kvadratne enačbe, t ≈ 2,51 s.
trditev: UNI-ULFKKT-FIZ/kinematika#naloga1-pristanek
besedilo: »Pristanek je pri $y = 0$: $12 + 7{,}5t - 4{,}905t^2 = 0$. Pozitivna rešitev kvadratne enačbe: $t = \dfrac{7{,}5 + \sqrt{7{,}5^2 + 4 \cdot 4{,}905 \cdot 12}}{2 \cdot 4{,}905}\,\mathrm{s} = \dfrac{7{,}5 + 17{,}08}{9{,}81}\,\mathrm{s} \approx 2{,}51\,\mathrm{s}$.« -/
theorem naloga1_pristanek (T : ℝ) (x y vx vy : ℝ → ℝ) (h : Met 15 (st 30) 9.81 12 x y vx vy) (hT : CasLeta y T) :
    (∀ t, 0 < t → (12 + 7.5 * t - 4.905 * t ^ 2 = 0 ↔ t = T)) ∧ T = (7.5 + √(7.5 ^ 2 + 4 * 4.905 * 12)) / (2 * 4.905) ∧
      |√(7.5 ^ 2 + 4 * 4.905 * 12 : ℝ) - 17.08| < 0.005 ∧ |T - 2.51| < 0.005 := by
  obtain ⟨h1, h2, h3, -⟩ := n1T h hT
  obtain ⟨r1, r2, r3⟩ := k291
  obtain ⟨e, -⟩ := n1 h
  refine ⟨fun t ht => ⟨fun h0 => ?_, ?_⟩, by rw [h1]; norm_num, med (by linarith) (by linarith), med (by linarith) (by linarith)⟩
  · have h0' : (9.81 * t - 7.5) ^ 2 = √(7.5 ^ 2 + 4 * 4.905 * 12 : ℝ) ^ 2 := by rw [r3]; norm_num at h0 ⊢; linarith
    rcases sq_eq_sq_iff_eq_or_eq_neg.1 h0' with hh | hh
    · rw [h1, eq_div_iff (by norm_num)]; linarith
    · exfalso; linarith
  · rintro rfl; rw [← (e t).2.1]; exact hT.1.2
example := naloga1_pristanek _ _ _ _ _ (met_prica 15 (st 30) 9.81 12) ((n1 (met_prica 15 (st 30) 9.81 12)).2)

/-- Naloga 1, korak 3: razdalja od stavbe v_x t ≈ 32,5 m.
trditev: UNI-ULFKKT-FIZ/kinematika#naloga1-razdalja
besedilo: »Vodoravno je gibanje enakomerno: $D = v_xt = 12{,}99 \cdot 2{,}505\,\mathrm{m} \approx 32{,}5\,\mathrm{m}$.« -/
theorem naloga1_razdalja (T : ℝ) (x y vx vy : ℝ → ℝ) (h : Met 15 (st 30) 9.81 12 x y vx vy) (hT : CasLeta y T) :
    x T = vx 0 * T ∧ |x T - 32.5| < 0.05 := by
  obtain ⟨-, h2, h3, -⟩ := n1T h hT
  obtain ⟨r1, r2, -⟩ := koren3
  have e := (n1 h).1
  refine ⟨by rw [(e T).1, (e 0).2.2.1], ?_⟩
  rw [(e T).1]; exact med (by nlinarith) (by nlinarith)
example := naloga1_razdalja _ _ _ _ _ (met_prica 15 (st 30) 9.81 12) ((n1 (met_prica 15 (st 30) 9.81 12)).2)

/-- Naloga 1, korak 4: navpična hitrost ≈ −17,08 m/s, velikost ≈ 21,5 m/s; T ≈ 2,5055 s; ista vrednost iz v² = v₀² + 2gh.
trditev: UNI-ULFKKT-FIZ/kinematika#naloga1-hitrost
besedilo: »Navpična hitrost ob pristanku: $v_y = 7{,}5 - 9{,}81 \cdot 2{,}5055\,\mathrm{m/s} \approx -17{,}08\,\mathrm{m/s}$, zato $v = \sqrt{12{,}99^2 + 17{,}08^2}\,\mathrm{m/s} \approx 21{,}5\,\mathrm{m/s}$. Preizkus z $v^2 = v_0^2 + 2gh$: $\sqrt{225 + 2 \cdot 9{,}81 \cdot 12}\,\mathrm{m/s} \approx 21{,}5\,\mathrm{m/s}$. ✓« -/
theorem naloga1_hitrost (T : ℝ) (x y vx vy : ℝ → ℝ) (h : Met 15 (st 30) 9.81 12 x y vx vy) (hT : CasLeta y T) :
    vy T = 7.5 - 9.81 * T ∧ |T - 2.5055| < 0.00005 ∧ |vy T + 17.08| < 0.005 ∧ ‖(!₂[vx T, vy T] : Rav)‖ = √(225 + 2 * 9.81 * 12) ∧ |‖(!₂[vx T, vy T] : Rav)‖ - 21.5| < 0.05 := by
  obtain ⟨-, h2, h3, h4⟩ := n1T h hT
  obtain ⟨r1, r2, r3⟩ := k291
  obtain ⟨-, -, q3⟩ := koren3
  have e := (n1 h).1
  have n : ‖(!₂[vx T, vy T] : Rav)‖ = √(225 + 2 * 9.81 * 12) := by
    rw [norma2, h4, (e T).2.2.1, neg_sq, r3, mul_pow, q3]; norm_num
  obtain ⟨s1, s2⟩ := koren_med (u := 225 + 2 * 9.81 * 12) (lo := 21.457) (hi := 21.459) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨(e T).2.2.2, med (by linarith) (by linarith), by rw [h4]; exact abs_lt.2 ⟨by linarith, by linarith⟩, n, by rw [n]; exact med (by linarith) (by linarith)⟩
example := naloga1_hitrost _ _ _ _ _ (met_prica 15 (st 30) 9.81 12) ((n1 (met_prica 15 (st 30) 9.81 12)).2)

/-- Naloga 1, korak 5: kot β pod vodoravnico ima tan β = |v_y|/v_x ≈ 1,315, torej β ≈ 52,7°.
trditev: UNI-ULFKKT-FIZ/kinematika#naloga1-kot
besedilo: »Kot pod vodoravnico: $\tan\beta = 17{,}08/12{,}99 \approx 1{,}315$, $\beta \approx 52{,}7^\circ$.« -/
theorem naloga1_kot (T β : ℝ) (x y vx vy : ℝ → ℝ) (h : Met 15 (st 30) 9.81 12 x y vx vy) (hT : CasLeta y T) (b0 : 0 < β) (b1 : β < π / 2)
    (hβ : tan β = -vy T / vx T) : |tan β - 1.315| < 0.0005 ∧ st 52.65 < β ∧ β < st 52.75 := by
  obtain ⟨-, -, -, h4⟩ := n1T h hT
  obtain ⟨r1, r2, r3⟩ := k291
  obtain ⟨q1, q2, -⟩ := koren3
  have e := (n1 h).1
  have t1 : 1.31472 < tan β := by rw [hβ, h4, (e T).2.2.1, neg_neg, lt_div_iff₀ (by linarith)]; linarith
  have t2 : tan β < 1.31476 := by rw [hβ, h4, (e T).2.2.1, neg_neg, div_lt_iff₀ (by linarith)]; linarith
  have hc : 0 < cos β := cos_pos_of_mem_Ioo ⟨by linarith, b1⟩
  have hs : sin β = tan β * cos β := (tan_mul_cos hc.ne').symm
  have k := sin_sq_add_cos_sq β
  have c1 : 0.60538 < cos β := by
    by_contra hh; push Not at hh
    have : sin β ^ 2 < 0.79593 ^ 2 := by
      rw [hs]; refine pow_lt_pow_left₀ ?_ (by rw [← hs]; exact (sin_pos_of_pos_of_lt_pi b0 (by linarith)).le) two_ne_zero
      nlinarith
    nlinarith
  have c2 : cos β < 0.60542 := by
    by_contra hh; push Not at hh
    have : 0.79594 < sin β := by rw [hs]; nlinarith
    nlinarith
  have d : sin β - cos β = (tan β - 1) * cos β := by rw [hs]; ring
  have d1 : 0.19052 < sin β - cos β := by rw [d]; nlinarith
  have d2 : sin β - cos β < 0.19057 := by rw [d]; nlinarith
  obtain ⟨g1, g2⟩ := kot_med b0 b1 rfl rfl (by linarith : cos β < sin β)
  have g3 := g2 0.1352 (by norm_num) (by norm_num at d2 ⊢; linarith)
  have p := pim
  exact ⟨med (by linarith) (by linarith), by unfold st; linarith, by unfold st; linarith⟩
/-- pomozno -/
theorem beta_prica {T : ℝ} {x y vx vy : ℝ → ℝ} (h : Met 15 (st 30) 9.81 12 x y vx vy) (hT : CasLeta y T) : 0 < -vy T / vx T := by
  rw [(n1T h hT).2.2.2, ((n1 h).1 T).2.2.1, neg_neg]
  exact div_pos (by linarith [k291.1]) (by linarith [koren3.1])
example := naloga1_kot _ _ _ _ _ _ (met_prica 15 (st 30) 9.81 12) ((n1 (met_prica 15 (st 30) 9.81 12)).2)
  (arctan_pos.2 (beta_prica (met_prica 15 (st 30) 9.81 12) (n1 (met_prica 15 (st 30) 9.81 12)).2)) (arctan_lt_pi_div_two _) (tan_arctan _)

/-- Pospešek, pravokoten na hitrost: ves pospešek je radialen, a = v²/R.
pomozno -/
theorem pravokoten {v : ℝ → E} {a : E} {t : ℝ} (hv : HasDerivAt v a t) (h0 : v t ≠ 0) (ha : a ≠ 0) (h : ⟪a, v t⟫ = 0) :
    ⟪a, et v t⟫ = 0 ∧ deriv (fun t => ‖v t‖) t = 0 ∧ ‖v t‖ ^ 2 / krivR v t = ‖a‖ ∧ krivR v t = ‖v t‖ ^ 2 / ‖a‖ := by
  have e0 : ⟪a, et v t⟫ = 0 := by rw [et, inner_smul_right, h, mul_zero]
  obtain ⟨s', e', h1, h2, h3, h4, -⟩ := razcep hv h0
  have s0 : s' = 0 := by rw [h3, h, zero_div]
  have he : deriv (et v) t = e' := h2.deriv
  rw [s0, zero_smul, zero_add] at h4
  have hne : deriv (et v) t ≠ 0 := by
    rw [he]; rintro rfl; rw [smul_zero] at h4; exact ha h4
  have k := (radialni_pospesek v a t hv h0 hne).2.1
  rw [e0, zero_smul, sub_zero] at k
  have n1 : 0 < ‖v t‖ := norm_pos_iff.2 h0
  have n2 : 0 < ‖a‖ := norm_pos_iff.2 ha
  have hR : 0 < krivR v t := div_pos n1 (norm_pos_iff.2 hne)
  exact ⟨e0, by rw [h1.deriv, s0], k.symm, by rw [k]; field_simp⟩
/-- pomozno -/
theorem vrh_vek {x y vx vy : ℝ → ℝ} (h : Met 15 (st 30) 9.81 12 x y vx vy) {t : ℝ} (ht : vy t = 0) :
    (!₂[vx t, vy t] : Rav) ≠ 0 ∧ (!₂[0, -9.81] : Rav) ≠ 0 ∧ ⟪(!₂[0, -9.81] : Rav), !₂[vx t, vy t]⟫ = 0 ∧ ‖(!₂[0, -9.81] : Rav)‖ = 9.81 ∧
      ‖(!₂[vx t, vy t] : Rav)‖ = 7.5 * √3 := by
  have n1 : ‖(!₂[vx t, vy t] : Rav)‖ = 7.5 * √3 := by
    rw [norma2, ht, ((n1 h).1 t).2.2.1]; exact koren_je (by positivity) (by ring)
  have n2 : ‖(!₂[0, -9.81] : Rav)‖ = 9.81 := by rw [norma2]; exact koren_je (by norm_num) (by norm_num)
  refine ⟨norm_ne_zero_iff.1 (by rw [n1]; positivity), norm_ne_zero_iff.1 (by rw [n2]; norm_num), by rw [skal2, ht]; ring, n2, n1⟩

/-- Naloga 1, korak 6: v najvišji točki (v_y = 0) je tangentni pospešek nič, radialni pa ves g = 9,81 m/s².
trditev: UNI-ULFKKT-FIZ/kinematika#naloga1-vrh
besedilo: »V najvišji točki je $\vec{v}$ vodoraven, $\vec{g}$ pa pravokoten nanj: $a_t = 0$, $a_r = g = 9{,}81\,\mathrm{m/s^2}$.« -/
theorem naloga1_vrh (x y vx vy : ℝ → ℝ) (h : Met 15 (st 30) 9.81 12 x y vx vy) (t : ℝ) (ht : vy t = 0) :
    ⟪(!₂[0, -9.81] : Rav), !₂[vx t, vy t]⟫ = 0 ∧ deriv (fun t => ‖(!₂[vx t, vy t] : Rav)‖) t = 0 ∧
      ‖(!₂[vx t, vy t] : Rav)‖ ^ 2 / krivR (fun t => (!₂[vx t, vy t] : Rav)) t = 9.81 := by
  obtain ⟨h1, h2, h3, h4, -⟩ := vrh_vek h ht
  obtain ⟨-, k1, k2, -⟩ := pravokoten ((met_vek _ _ _ _ h).2 t) h1 h2 h3
  exact ⟨h3, k1, by rw [← h4]; exact k2⟩
/-- pomozno -/
theorem vrh_cas : (15 * sin (st 30) + -9.81 * (7.5 / 9.81) : ℝ) = 0 := by rw [st30.2]; norm_num
example := naloga1_vrh _ _ _ _ (met_prica 15 (st 30) 9.81 12) (7.5 / 9.81) vrh_cas

/-- Naloga 1, korak 7: krivinski polmer tira v vrhu je v_x²/g ≈ 17,2 m.
trditev: UNI-ULFKKT-FIZ/kinematika#naloga1-polmer
besedilo: »Iz $a_r = v^2/R$ sledi $R = v_x^2/g = 12{,}99^2/9{,}81\,\mathrm{m} \approx 17{,}2\,\mathrm{m}$.« -/
theorem naloga1_polmer (x y vx vy : ℝ → ℝ) (h : Met 15 (st 30) 9.81 12 x y vx vy) (t : ℝ) (ht : vy t = 0) :
    krivR (fun t => (!₂[vx t, vy t] : Rav)) t = vx t ^ 2 / 9.81 ∧ |krivR (fun t => (!₂[vx t, vy t] : Rav)) t - 17.2| < 0.05 := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := vrh_vek h ht
  obtain ⟨-, -, -, k⟩ := pravokoten ((met_vek _ _ _ _ h).2 t) h1 h2 h3
  simp only [h4, h5] at k
  rw [k, ((n1 h).1 t).2.2.1, mul_pow, koren3.2.2]
  exact ⟨rfl, by rw [abs_lt]; norm_num⟩
example := naloga1_polmer _ _ _ _ (met_prica 15 (st 30) 9.81 12) (7.5 / 9.81) vrh_cas

/-! ### Naloga 2: kroženje -/

/-- Naloga 2, točka 1: hitrost kot limita, pospešek kot drugi odvod; oba po komponentah v ravnini.
trditev: UNI-ULFKKT-FIZ/kinematika#naloga2-definiciji
besedilo: »Trenutna hitrost je $\vec{v}(t) = \lim_{\Delta t \to 0}[\vec{r}(t + \Delta t) - \vec{r}(t)]/\Delta t = \mathrm{d}\vec{r}/\mathrm{d}t$, pospešek pa $\vec{a} = \mathrm{d}\vec{v}/\mathrm{d}t = \mathrm{d}^2\vec{r}/\mathrm{d}t^2$; oba odvajamo po komponentah.« -/
theorem naloga2_definiciji (r v : ℝ → Rav) (a : Rav) (t : ℝ) (h1 : ∀ t, HasDerivAt r (v t) t) (h2 : HasDerivAt v a t) :
    Tendsto (fun h : ℝ => h⁻¹ • (r (t + h) - r t)) (𝓝[≠] 0) (𝓝 (v t)) ∧ deriv v t = a ∧ iteratedDeriv 2 r t = a ∧
      ∀ i, HasDerivAt (fun t => r t i) (v t i) t ∧ HasDerivAt (fun t => v t i) (a i) t :=
  ⟨(trenutna_hitrost r (v t) t).2 (h1 t), (pospesek r v a t h1 h2).1, (pospesek r v a t h1 h2).2, fun i =>
    ⟨(EuclideanSpace.proj (𝕜 := ℝ) i).hasFDerivAt.comp_hasDerivAt t (h1 t), (EuclideanSpace.proj (𝕜 := ℝ) i).hasFDerivAt.comp_hasDerivAt t h2⟩⟩
example := naloga2_definiciji _ _ _ 1 krog23.1 (krog23.2.1 1)

/-- Naloga 2, točka 3: odvod lege, pravokoten na lego, z velikostjo ω r.
trditev: UNI-ULFKKT-FIZ/kinematika#naloga2-hitrost
besedilo: »Odvajamo: $\vec{v} = \omega r(-\sin\varphi, \cos\varphi)$; $\vec{v}\cdot\vec{r} = 0$, zato je hitrost tangentna, njena velikost pa $\omega r$.« -/
theorem naloga2_hitrost (R w : ℝ) (r v a : ℝ → Rav) (hw : 0 < w) (h : Krozenje R (fun t => w * t) (fun _ => w) (fun _ => 0) r v a) (t : ℝ) :
    v t = (w * R) • !₂[-sin (w * t), cos (w * t)] ∧ ⟪v t, r t⟫ = 0 ∧ ‖v t‖ = w * R := by
  refine ⟨by rw [(kro h t).1, krat2, enak2]; constructor <;> ring, ?_, (kro_komp h t hw).1⟩
  rw [(kro h t).1, h.hr, skal2]; ring
example : ∃ r v a : ℝ → Rav, Krozenje 2 (fun t => 3 * t) (fun _ => 3) (fun _ => 0) r v a ∧ ⟪v 1, r 1⟫ = 0 := by
  obtain ⟨r, v, a, h⟩ := en_prica 2 3 (by norm_num)
  exact ⟨r, v, a, h, (naloga2_hitrost 2 3 r v a (by norm_num) h 1).2.1⟩

/-- Naloga 2, točka 4: pospešek −ω² r, nasproten krajevnemu vektorju (proti središču), velikosti ω² r = v²/r.
trditev: UNI-ULFKKT-FIZ/kinematika#naloga2-pospesek
besedilo: »Še enkrat odvajamo: $\vec{a} = -\omega^2 r(\cos\varphi, \sin\varphi) = -\omega^2\vec{r}$. Pospešek je nasprotno usmerjen kot krajevni vektor, torej proti središču, z velikostjo $\omega^2 r = v^2/r$.« -/
theorem naloga2_pospesek (R w : ℝ) (r v a : ℝ → Rav) (hw : 0 < w) (h : Krozenje R (fun t => w * t) (fun _ => w) (fun _ => 0) r v a) (t : ℝ) :
    a t = (-(w ^ 2) * R) • !₂[cos (w * t), sin (w * t)] ∧ a t = -(w ^ 2) • r t ∧ -(w ^ 2) < 0 ∧ ‖a t‖ = w ^ 2 * R ∧ w ^ 2 * R = ‖v t‖ ^ 2 / R := by
  have hR := h.hR
  obtain ⟨-, h1, h2, h3⟩ := dokaz_radialni R w _ r v a h t
  exact ⟨h1, h2, by have := pow_pos hw 2; linarith, h3, by rw [(kro_komp h t hw).1]; field_simp⟩
example : ∃ r v a : ℝ → Rav, Krozenje 2 (fun t => 3 * t) (fun _ => 3) (fun _ => 0) r v a ∧ a 1 = -(3 ^ 2 : ℝ) • r 1 := by
  obtain ⟨r, v, a, h⟩ := en_prica 2 3 (by norm_num)
  exact ⟨r, v, a, h, (naloga2_pospesek 2 3 r v a (by norm_num) h 1).2.1⟩

/-- Velikost hitrosti je stalna natanko tedaj, ko je pospešek ves čas pravokoten na hitrost.
pomozno -/
theorem stalna_velikost {v a : ℝ → E} (h : ∀ t, HasDerivAt v (a t) t) :
    (∀ t, HasDerivAt (fun t => ‖v t‖ ^ 2) (2 * ⟪v t, a t⟫) t) ∧ ((∀ t, ‖v t‖ = ‖v 0‖) ↔ ∀ t, ⟪v t, a t⟫ = 0) := by
  have d := fun t => (h t).norm_sq
  refine ⟨d, fun hh t => ?_, fun hh t => ?_⟩
  · have e : (fun t => ‖v t‖ ^ 2) = fun _ => ‖v 0‖ ^ 2 := funext fun t => by rw [hh]
    have k := d t
    rw [e] at k
    linarith [k.unique (hasDerivAt_const t (‖v 0‖ ^ 2))]
  · have := konst (fun t => ‖v t‖ ^ 2) (fun t => (d t).congr_deriv (by rw [hh, mul_zero])) t 0
    exact (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).1 this

/-- Naloga 2 (a): pri enakomernem kroženju je |v| = ω r stalna, a ≠ 0; splošno je d(v²)/dt = 2 v·a, zato je velikost hitrosti stalna
natanko tedaj, ko je a ves čas pravokoten na v.
trditev: UNI-ULFKKT-FIZ/kinematika#naloga2-a
besedilo: »(a) Da: pri enakomernem kroženju je $|\vec{v}| = \omega r$ stalna, $\vec{a} \ne 0$, ker se spreminja smer hitrosti. Splošno je $\mathrm{d}(v^2)/\mathrm{d}t = 2\vec{v}\cdot\vec{a}$, zato je $v$ stalna natanko takrat, ko je $\vec{a}$ ves čas pravokoten na $\vec{v}$.« -/
theorem naloga2_a (R w : ℝ) (r v a : ℝ → Rav) (hw : 0 < w) (h : Krozenje R (fun t => w * t) (fun _ => w) (fun _ => 0) r v a) (t : ℝ)
    (u b : ℝ → E) (hu : ∀ t, HasDerivAt u (b t) t) :
    ‖v t‖ = w * R ∧ a t ≠ 0 ∧ (∀ t, HasDerivAt (fun t => ‖u t‖ ^ 2) (2 * ⟪u t, b t⟫) t) ∧ ((∀ t, ‖u t‖ = ‖u 0‖) ↔ ∀ t, ⟪u t, b t⟫ = 0) := by
  have hR := h.hR
  exact ⟨(kro_komp h t hw).1, norm_ne_zero_iff.1 (by rw [(kro_en h t).2]; positivity), (stalna_velikost hu).1, (stalna_velikost hu).2⟩
example : ∃ r v a : ℝ → Rav, Krozenje 2 (fun t => 3 * t) (fun _ => 3) (fun _ => 0) r v a ∧ a 1 ≠ 0 := by
  obtain ⟨r, v, a, h⟩ := en_prica 2 3 (by norm_num)
  exact ⟨r, v, a, h, (naloga2_a 2 3 r v a (by norm_num) h 1 v a h.ha).2.1⟩

/-- Naloga 2 (b): pri navpičnem metu navzgor s hitrostjo v₀ > 0 je v najvišji točki hitrost nič, njen odvod pa −g ≠ 0.
trditev: UNI-ULFKKT-FIZ/kinematika#naloga2-b
besedilo: »(b) Da: pri navpičnem metu je v najvišji točki $v = 0$, pospešek pa $g$ navzdol; hitrost je trenutno nič, njen odvod pa ne.« -/
theorem naloga2_b (v₀ g : ℝ) (y v : ℝ → ℝ) (hv : 0 < v₀) (hg : 0 < g) (h : Stalni (-g) 0 v₀ y v) :
    ∃ t, 0 < t ∧ (∀ s, y s ≤ y t) ∧ v t = 0 ∧ HasDerivAt v (-g) t ∧ -g ≠ 0 := by
  refine ⟨v₀ / g, by positivity, fun s => ?_, by rw [(st_resi h _).1]; field_simp; ring, h.hv _, by linarith⟩
  have k := st_kv h (v₀ / g); have k' := st_kv h s
  have e : v (v₀ / g) = 0 := by rw [(st_resi h _).1]; field_simp; ring
  rw [e] at k
  have := sq_nonneg (v s)
  have : g * y s ≤ g * y (v₀ / g) := by linarith
  exact le_of_mul_le_mul_left this hg
example := naloga2_b 10 9.81 _ _ (by norm_num) (by norm_num) (st_prica (-9.81) 0 10)

/-- Naloga 2, odgovor: pri enakomernem kroženju je a = −ω² r; (a) in (b) sta mogoči.
trditev: UNI-ULFKKT-FIZ/kinematika#naloga2-odgovor
besedilo: »Odgovor: pri enakomernem kroženju je $\vec{a} = -\omega^2\vec{r}$; obe situaciji (a) in (b) sta mogoči.« -/
theorem naloga2_odgovor (R w : ℝ) (r v a : ℝ → Rav) (hw : 0 < w) (h : Krozenje R (fun t => w * t) (fun _ => w) (fun _ => 0) r v a) :
    (∀ t, a t = -(w ^ 2) • r t) ∧ (∀ t, ‖v t‖ = ‖v 0‖ ∧ a t ≠ 0) ∧
      ∃ y u : ℝ → ℝ, ∃ b t : ℝ, Stalni b 0 10 y u ∧ u t = 0 ∧ HasDerivAt u b t ∧ b ≠ 0 := by
  refine ⟨fun t => (kro_en h t).1, fun t => ⟨by rw [(kro_komp h t hw).1, (kro_komp h 0 hw).1], ?_⟩, ?_⟩
  · have hR := h.hR
    exact norm_ne_zero_iff.1 (by rw [(kro_en h t).2]; positivity)
  · obtain ⟨t, -, -, h1, h2, h3⟩ := naloga2_b 10 9.81 _ _ (by norm_num) (by norm_num) (st_prica (-9.81) 0 10)
    exact ⟨_, _, _, t, st_prica (-9.81) 0 10, h1, h2, h3⟩
example : ∃ r v a : ℝ → Rav, Krozenje 2 (fun t => 3 * t) (fun _ => 3) (fun _ => 0) r v a ∧ a 1 = -(3 ^ 2 : ℝ) • r 1 := by
  obtain ⟨r, v, a, h⟩ := en_prica 2 3 (by norm_num)
  exact ⟨r, v, a, h, (naloga2_odgovor 2 3 r v a (by norm_num) h).1 1⟩

/-! ## Uporaba v stroki -/

/-- Centrifuga: 3000 obratov na minuto pri r = 10 cm je ω = 2π·50 ≈ 314 s⁻¹ in ω² r ≈ 9,9·10³ m/s² ≈ 1000 g; ω² r je sorazmeren z r in s
kvadratom obratov n, zato isto silo na polmeru r₂ da n₂ = n₁√(r₁/r₂), kar je pri r₂ < r₁ več.
trditev: UNI-ULFKKT-FIZ/kinematika#centrifuga
besedilo: »Pri $3000$ obratih na minuto in $r = 10\,\mathrm{cm}$ je $\omega = 2\pi \cdot 50\,\mathrm{s^{-1}} \approx 314\,\mathrm{s^{-1}}$ in $\omega^2 r \approx 9{,}9 \cdot 10^3\,\mathrm{m/s^2}$, približno $1000\,g$. Ker je RCF sorazmerna z $r$ in s kvadratom obratov, moraš pri prenosu protokola z rotorja s polmerom $r_1$ na rotor z manjšim polmerom $r_2$ obrate povečati za faktor $\sqrt{r_1/r_2}$.« -/
theorem centrifuga (w n₁ n₂ r₁ r₂ : ℝ) (hw : w * 60 = 2 * π * 3000) (h1 : 0 < r₁) (h2 : 0 < r₂) (hn1 : 0 < n₁) (hn2 : 0 ≤ n₂) (hr : r₂ < r₁) :
    w = 2 * π * 50 ∧ |w - 314| < 0.5 ∧ |w ^ 2 * 0.10 - 9.9e3| < 0.05e3 ∧ |w ^ 2 * 0.10 / 9.81 - 1000| < 10 ∧
      ((2 * π * n₂) ^ 2 * r₂ / 9.81 = (2 * π * n₁) ^ 2 * r₁ / 9.81 ↔ n₂ = n₁ * √(r₁ / r₂)) ∧ 1 < √(r₁ / r₂) := by
  have p := pim
  have hp := pi_pos
  have e : w = 2 * π * 50 := by linarith
  have w1 : 314.1592 < w := by rw [e]; linarith
  have w2 : w < 314.1594 := by rw [e]; linarith
  refine ⟨e, med (by linarith) (by linarith), med (by nlinarith) (by nlinarith), med_del (by norm_num) (by nlinarith) (by nlinarith), ?_, ?_⟩
  · have s : (n₁ * √(r₁ / r₂)) ^ 2 = n₁ ^ 2 * (r₁ / r₂) := by rw [mul_pow, Real.sq_sqrt (by positivity)]
    rw [div_left_inj₀ (by norm_num), ← sq_eq_sq₀ hn2 (by positivity), s]
    constructor
    · intro hh
      field_simp at hh ⊢; linarith
    · intro hh; rw [mul_pow, mul_pow (2 * π) n₁, hh]; field_simp
  · rw [Real.lt_sqrt (by norm_num), one_pow, one_lt_div h2]; exact hr
example := centrifuga (2 * π * 50) 3000 (3000 * √(4 / 1)) 4 1 (by ring) (by norm_num) (by norm_num) (by norm_num) (by positivity) (by norm_num)

/-- Varnostne razdalje: do ustavitve s pojemkom |a| je pot v₀²/(2|a|); pri 100 km/h je (100/70)² ≈ 2,04-krat daljša kot pri 70 km/h.
trditev: UNI-ULFKKT-FIZ/kinematika#varnostne-razdalje
besedilo: »**Varnostne razdalje v industriji.** Iz $\Delta x = v_0^2/(2|a|)$ načrtujejo zaustavitev transportnih trakov, dvigal in robotskih rok ter varnostne razdalje vozil. Pot je sorazmerna s **kvadratom** hitrosti: zavorna pot vozila je pri $100\,\mathrm{km/h}$ približno dvakrat daljša kot pri $70\,\mathrm{km/h}$ ($(100/70)^2 \approx 2{,}04$).« -/
theorem varnostne_razdalje (a T T' : ℝ) (x v y w : ℝ → ℝ) (ha : a < 0) (h : Stalni a 0 (100 * kmh) x v) (h' : Stalni a 0 (70 * kmh) y w)
    (hT : v T = 0) (hT' : w T' = 0) :
    x T = (100 * kmh) ^ 2 / (2 * |a|) ∧ y T' = (70 * kmh) ^ 2 / (2 * |a|) ∧ x T / y T' = (100 / 70) ^ 2 ∧ |((100 / 70) ^ 2 : ℝ) - 2.04| < 0.005 := by
  have k := st_kv h T; have k' := st_kv h' T'
  rw [hT] at k; rw [hT'] at k'
  rw [abs_of_neg ha]
  have hk : kmh ≠ 0 := by norm_num [kmh]
  have a0 : a ≠ 0 := ha.ne
  have s1 : x T = (100 * kmh) ^ 2 / (2 * -a) := by rw [eq_div_iff (by linarith)]; linarith
  have s2 : y T' = (70 * kmh) ^ 2 / (2 * -a) := by rw [eq_div_iff (by linarith)]; linarith
  refine ⟨s1, s2, ?_, by rw [abs_lt]; norm_num⟩
  rw [s1, s2, div_div_div_cancel_right₀ (by simpa using a0)]; field_simp
example := varnostne_razdalje (-5) (100 * kmh / 5) (70 * kmh / 5) _ _ _ _ (by norm_num) (st_prica (-5) 0 _) (st_prica (-5) 0 _) (by ring) (by ring)

/-! ## Korak za korakom s številkami -/

/-- Gibanje r(t) = (3t, 4t − t²): hitrost je limita diferenčnih količnikov, pospešek odvod hitrosti.
pomozno -/
theorem gib {r v a : ℝ → Rav} (hr : ∀ t, r t = !₂[3.0 * t, 4.0 * t - 1.0 * t ^ 2]) (h1 : ∀ t, HasDerivAt r (v t) t) (h2 : ∀ t, HasDerivAt v (a t) t) (t : ℝ) :
    v t = !₂[3, 4 - 2 * t] ∧ a t = !₂[0, -2] := by
  have d1 : ∀ t, HasDerivAt r (!₂[3, 4 - 2 * t] : Rav) t := fun t => by
    rw [funext hr]
    refine odv2 (((hasDerivAt_id' t).const_mul 3.0).congr_deriv (by norm_num)) ?_
    exact (((hasDerivAt_id' t).const_mul 4.0).sub (((hasDerivAt_id' t).pow 2).const_mul 1.0)).congr_deriv (by norm_num)
  have ev : v = fun t => (!₂[3, 4 - 2 * t] : Rav) := funext fun t => (h1 t).unique (d1 t)
  refine ⟨congrFun ev t, (h2 t).unique ?_⟩
  rw [ev]
  exact odv2 (hasDerivAt_const t 3) (((hasDerivAt_id' t).const_mul 2).const_sub 4 |>.congr_deriv (by norm_num))
/-- pomozno -/
theorem gib_prica : ∃ r v a : ℝ → Rav, (∀ t, r t = !₂[3.0 * t, 4.0 * t - 1.0 * t ^ 2]) ∧ (∀ t, HasDerivAt r (v t) t) ∧ ∀ t, HasDerivAt v (a t) t := by
  refine ⟨_, fun t => !₂[3, 4 - 2 * t], fun _ => !₂[0, -2], fun _ => rfl, fun t => ?_, fun t => ?_⟩
  · refine odv2 (((hasDerivAt_id' t).const_mul 3.0).congr_deriv (by norm_num)) ?_
    exact (((hasDerivAt_id' t).const_mul 4.0).sub (((hasDerivAt_id' t).pow 2).const_mul 1.0)).congr_deriv (by norm_num)
  · exact odv2 (hasDerivAt_const t 3) (((hasDerivAt_id' t).const_mul 2).const_sub 4 |>.congr_deriv (by norm_num))

/-- Korak 1: lega ob t = 1,0 s je (3,0; 3,0) m.
trditev: UNI-ULFKKT-FIZ/kinematika#koraki-lega
besedilo: »**Lega:** $x = 3{,}0\,\mathrm{m}$, $y = 4{,}0 - 1{,}0 = 3{,}0\,\mathrm{m}$.« -/
theorem koraki_lega (r : ℝ → Rav) (hr : ∀ t, r t = !₂[3.0 * t, 4.0 * t - 1.0 * t ^ 2]) : r 1.0 = !₂[3.0, 3.0] := by
  rw [hr, enak2]; norm_num
example := koraki_lega _ (fun _ => rfl)

/-- Korak 2: hitrost ob t = 1,0 s je (3,0; 2,0) m/s.
trditev: UNI-ULFKKT-FIZ/kinematika#koraki-hitrost
besedilo: »**Hitrost po komponentah** (odvajamo): $v_x = 3{,}0\,\mathrm{m/s}$, $v_y = 4{,}0\,\mathrm{m/s} - 2{,}0\,\mathrm{m/s^2} \cdot t = 2{,}0\,\mathrm{m/s}$.« -/
theorem koraki_hitrost (r v a : ℝ → Rav) (hr : ∀ t, r t = !₂[3.0 * t, 4.0 * t - 1.0 * t ^ 2]) (h1 : ∀ t, HasDerivAt r (v t) t)
    (h2 : ∀ t, HasDerivAt v (a t) t) : (∀ t, v t = !₂[3.0, 4.0 - 2.0 * t]) ∧ v 1.0 = !₂[3.0, 2.0] := by
  refine ⟨fun t => ?_, ?_⟩
  · rw [(gib hr h1 h2 t).1, enak2]; norm_num
  · rw [(gib hr h1 h2 _).1, enak2]; norm_num
example : ∃ r v a : ℝ → Rav, (∀ t, r t = !₂[3.0 * t, 4.0 * t - 1.0 * t ^ 2]) ∧ (∀ t, HasDerivAt r (v t) t) ∧ (∀ t, HasDerivAt v (a t) t) ∧ v 1.0 = !₂[3.0, 2.0] := by
  obtain ⟨r, v, a, h, h1, h2⟩ := gib_prica
  exact ⟨r, v, a, h, h1, h2, (koraki_hitrost r v a h h1 h2).2⟩

/-- Korak 3: velikost hitrosti √13 ≈ 3,61 m/s.
trditev: UNI-ULFKKT-FIZ/kinematika#koraki-velikost
besedilo: »**Velikost hitrosti:** $v = \sqrt{3{,}0^2 + 2{,}0^2}\,\mathrm{m/s} \approx 3{,}61\,\mathrm{m/s}$.« -/
theorem koraki_velikost (r v a : ℝ → Rav) (hr : ∀ t, r t = !₂[3.0 * t, 4.0 * t - 1.0 * t ^ 2]) (h1 : ∀ t, HasDerivAt r (v t) t)
    (h2 : ∀ t, HasDerivAt v (a t) t) : ‖v 1.0‖ = √(3.0 ^ 2 + 2.0 ^ 2) ∧ |‖v 1.0‖ - 3.61| < 0.005 := by
  have n : ‖v 1.0‖ = √(3.0 ^ 2 + 2.0 ^ 2) := by rw [(koraki_hitrost r v a hr h1 h2).2, norma2]
  obtain ⟨s1, s2⟩ := koren_med (u := 3.0 ^ 2 + 2.0 ^ 2) (lo := 3.605) (hi := 3.606) (by norm_num) (by norm_num) (by norm_num)
  exact ⟨n, by rw [n]; exact med (by linarith) (by linarith)⟩
example : ∃ r v a : ℝ → Rav, (∀ t, r t = !₂[3.0 * t, 4.0 * t - 1.0 * t ^ 2]) ∧ (∀ t, HasDerivAt r (v t) t) ∧ (∀ t, HasDerivAt v (a t) t) ∧
    |‖v 1.0‖ - 3.61| < 0.005 := by
  obtain ⟨r, v, a, h, h1, h2⟩ := gib_prica
  exact ⟨r, v, a, h, h1, h2, (koraki_velikost r v a h h1 h2).2⟩

/-- Korak 4: pospešek je stalen, (0; −2,0) m/s²; tir je zato parabola.
trditev: UNI-ULFKKT-FIZ/kinematika#koraki-pospesek
besedilo: »**Pospešek** (še enkrat odvajamo): $a_x = 0$, $a_y = -2{,}0\,\mathrm{m/s^2}$. Pospešek je stalen, zato je tir parabola, tako kot pri poševnem metu.« -/
theorem koraki_pospesek (r v a : ℝ → Rav) (hr : ∀ t, r t = !₂[3.0 * t, 4.0 * t - 1.0 * t ^ 2]) (h1 : ∀ t, HasDerivAt r (v t) t)
    (h2 : ∀ t, HasDerivAt v (a t) t) (t : ℝ) : a t = !₂[0, -2.0] ∧ r t 1 = 4 / 3 * r t 0 - 1 / 9 * r t 0 ^ 2 := by
  refine ⟨by rw [(gib hr h1 h2 t).2, enak2]; norm_num, ?_⟩
  rw [hr]; simp only [PiLp.toLp_apply, Matrix.cons_val_zero, Matrix.cons_val_one]
  norm_num; ring
example : ∃ r v a : ℝ → Rav, (∀ t, r t = !₂[3.0 * t, 4.0 * t - 1.0 * t ^ 2]) ∧ (∀ t, HasDerivAt r (v t) t) ∧ (∀ t, HasDerivAt v (a t) t) ∧ a 5 = !₂[0, -2.0] := by
  obtain ⟨r, v, a, h, h1, h2⟩ := gib_prica
  exact ⟨r, v, a, h, h1, h2, (koraki_pospesek r v a h h1 h2 5).1⟩

/-- Korak 5: navpična hitrost je nič natanko pri t = 2,0 s, takrat je y = 4,0 m največja višina.
trditev: UNI-ULFKKT-FIZ/kinematika#koraki-vrh
besedilo: »**Najvišja točka:** $v_y = 0$ pri $t = 2{,}0\,\mathrm{s}$, takrat je $y = 8{,}0 - 4{,}0 = 4{,}0\,\mathrm{m}$.« -/
theorem koraki_vrh (r v a : ℝ → Rav) (hr : ∀ t, r t = !₂[3.0 * t, 4.0 * t - 1.0 * t ^ 2]) (h1 : ∀ t, HasDerivAt r (v t) t)
    (h2 : ∀ t, HasDerivAt v (a t) t) : (∀ t, v t 1 = 0 ↔ t = 2.0) ∧ r 2.0 1 = 4.0 ∧ ∀ t, r t 1 ≤ r 2.0 1 := by
  have e : ∀ t, r t 1 = 4 * t - t ^ 2 := fun t => by
    rw [hr]; simp only [PiLp.toLp_apply, Matrix.cons_val_one, Matrix.cons_val_zero]; norm_num
  refine ⟨fun t => ?_, by rw [e]; norm_num, fun t => ?_⟩
  · rw [(gib hr h1 h2 t).1]; simp only [PiLp.toLp_apply, Matrix.cons_val_one, Matrix.cons_val_zero]
    constructor <;> intro hh
    · norm_num; linarith
    · norm_num at hh; linarith
  · rw [e, e]; norm_num; nlinarith [sq_nonneg (t - 2)]
example : ∃ r v a : ℝ → Rav, (∀ t, r t = !₂[3.0 * t, 4.0 * t - 1.0 * t ^ 2]) ∧ (∀ t, HasDerivAt r (v t) t) ∧ (∀ t, HasDerivAt v (a t) t) ∧ r 2.0 1 = 4.0 := by
  obtain ⟨r, v, a, h, h1, h2⟩ := gib_prica
  exact ⟨r, v, a, h, h1, h2, (koraki_vrh r v a h h1 h2).2.1⟩

/-- Korak 6: tangentni pospešek ob t = 1,0 s je a·v/v ≈ −1,11 m/s², velikost hitrosti se zmanjšuje.
trditev: UNI-ULFKKT-FIZ/kinematika#koraki-tangentni
besedilo: »**Tangentni pospešek ob $t = 1{,}0\,\mathrm{s}$:** projekcija $\vec{a}$ na smer $\vec{v}$: $a_t = \vec{a}\cdot\vec{v}/v = (-2{,}0 \cdot 2{,}0)/3{,}61\,\mathrm{m/s^2} \approx -1{,}11\,\mathrm{m/s^2}$; delec se upočasnjuje.« -/
theorem koraki_tangentni (r v a : ℝ → Rav) (hr : ∀ t, r t = !₂[3.0 * t, 4.0 * t - 1.0 * t ^ 2]) (h1 : ∀ t, HasDerivAt r (v t) t)
    (h2 : ∀ t, HasDerivAt v (a t) t) : ⟪a 1.0, v 1.0⟫ = -2.0 * 2.0 ∧ HasDerivAt (fun t => ‖v t‖) (⟪a 1.0, v 1.0⟫ / ‖v 1.0‖) 1.0 ∧
      |⟪a 1.0, v 1.0⟫ / ‖v 1.0‖ + 1.11| < 0.005 := by
  have n := (koraki_velikost r v a hr h1 h2).1
  obtain ⟨s1, s2⟩ := koren_med (u := 3.0 ^ 2 + 2.0 ^ 2) (lo := 3.605) (hi := 3.606) (by norm_num) (by norm_num) (by norm_num)
  rw [← n] at s1 s2
  have p : ⟪a 1.0, v 1.0⟫ = -2.0 * 2.0 := by
    rw [(koraki_hitrost r v a hr h1 h2).2, (koraki_pospesek r v a hr h1 h2 _).1, skal2]; norm_num
  have n0 : v 1.0 ≠ 0 := norm_pos_iff.1 (by linarith)
  obtain ⟨s', e', k1, -, k3, -⟩ := razcep (h2 1.0) n0
  refine ⟨p, k3 ▸ k1, ?_⟩
  rw [p, ← sub_neg_eq_add]
  exact med_del (by linarith) (by linarith) (by linarith)
example : ∃ r v a : ℝ → Rav, (∀ t, r t = !₂[3.0 * t, 4.0 * t - 1.0 * t ^ 2]) ∧ (∀ t, HasDerivAt r (v t) t) ∧ (∀ t, HasDerivAt v (a t) t) ∧
    |⟪a 1.0, v 1.0⟫ / ‖v 1.0‖ + 1.11| < 0.005 := by
  obtain ⟨r, v, a, h, h1, h2⟩ := gib_prica
  exact ⟨r, v, a, h, h1, h2, (koraki_tangentni r v a h h1 h2).2.2⟩

/-! ## Bolj natančno -/

/-- Izpeljava enačb za stalni pospešek; če je v okolici časa t hitrost funkcija lege, w(x(s)) = v(s), in je w odvedljiva v x(t), je a = v·dw/dx; za ves čas
velja ½(v² − v₀²) = a(x − x₀).
trditev: UNI-ULFKKT-FIZ/kinematika#natancno-enacbe
besedilo: »**Izpeljava enačb za stalni pospešek.** Iz $\dot{v} = a$ z integriranjem dobimo $v(t) = v_0 + at$, iz $\dot{x} = v$ pa $x(t) = x_0 + v_0 t + \tfrac{1}{2}at^2$. Če zapišemo $a = \frac{\mathrm{d}v}{\mathrm{d}t} = \frac{\mathrm{d}v}{\mathrm{d}x}\frac{\mathrm{d}x}{\mathrm{d}t} = v\frac{\mathrm{d}v}{\mathrm{d}x}$ in integriramo po $x$, dobimo $\tfrac{1}{2}(v^2 - v_0^2) = a(x - x_0)$.« -/
theorem natancno_enacbe (a x₀ v₀ : ℝ) (x v w : ℝ → ℝ) (h : Stalni a x₀ v₀ x v) (t : ℝ) (hw : DifferentiableAt ℝ w (x t))
    (hwx : ∀ᶠ s in 𝓝 t, w (x s) = v s) :
    v t = v₀ + a * t ∧ x t = x₀ + v₀ * t + 1 / 2 * a * t ^ 2 ∧ a = v t * deriv w (x t) ∧ 1 / 2 * (v t ^ 2 - v₀ ^ 2) = a * (x t - x₀) := by
  refine ⟨(st_resi h t).1, (st_resi h t).2, ?_, by have := st_kv h t; linarith⟩
  have k := hw.hasDerivAt.comp t (h.hx t)
  rw [mul_comm]; exact (h.hv t).unique (k.congr_of_eventuallyEq (hwx.mono fun s hs => hs.symm))
example := natancno_enacbe 2 0 1 _ _ (fun y => √(1 + 4 * y)) (st_prica 2 0 1) 2
  (DifferentiableAt.sqrt (by fun_prop) (by norm_num)) (by
    filter_upwards [eventually_gt_nhds (show (0 : ℝ) < 2 by norm_num)] with s hs
    exact koren_je (by linarith) (by ring))

/-- Razcep pospeška: iz v = v e_t je a = (dv/dt) e_t + v (de_t/dt).
trditev: UNI-ULFKKT-FIZ/kinematika#natancno-razcep
besedilo: »**Razcep pospeška.** Naj bo $\vec{e}_t = \vec{v}/v$ enotski tangentni vektor. Odvajamo $\vec{v} = v\,\vec{e}_t$:« -/
theorem natancno_razcep (v : ℝ → E) (a : E) (t : ℝ) (hv : HasDerivAt v a t) (h0 : v t ≠ 0) :
    ‖et v t‖ = 1 ∧ v t = ‖v t‖ • et v t ∧ DifferentiableAt ℝ (fun t => ‖v t‖) t ∧ DifferentiableAt ℝ (et v) t ∧
      a = deriv (fun t => ‖v t‖) t • et v t + ‖v t‖ • deriv (et v) t := by
  have n0 := norm_ne_zero_iff.2 h0
  obtain ⟨s', e', h1, h2, h3, h4, -⟩ := razcep hv h0
  have he : deriv (et v) t = e' := h2.deriv
  exact ⟨by rw [et, norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ n0], by rw [et, smul_smul, mul_inv_cancel₀ n0, one_smul], h1.differentiableAt,
    h2.differentiableAt, by rw [h1.deriv, he]; exact h4⟩
example := natancno_razcep _ _ 0 (krog23.2.1 0) krog23_ne

/-- Izpeljana enačba a = (dv/dt) e_t + v de_t/dt velja ob vsakem času, ko hitrost ni nič.
trditev: UNI-ULFKKT-FIZ/kinematika#natancno-razcep-enacba
besedilo: »$$\vec{a} = \frac{\mathrm{d}v}{\mathrm{d}t}\,\vec{e}_t + v\,\frac{\mathrm{d}\vec{e}_t}{\mathrm{d}t}.$$« -/
theorem natancno_razcep_enacba (v a : ℝ → E) (hv : ∀ t, HasDerivAt v (a t) t) (h0 : ∀ t, v t ≠ 0) :
    ∀ t, a t = deriv (fun t => ‖v t‖) t • et v t + ‖v t‖ • deriv (et v) t := fun t => (natancno_razcep v (a t) t (hv t) (h0 t)).2.2.2.2
/-- pomozno -/
theorem krog23_vsi (t : ℝ) : (!₂[2 * 3 * -sin (3 * t), 2 * 3 * cos (3 * t)] : Rav) ≠ 0 := by
  rw [← krat2, ← norm_ne_zero_iff, norm_smul]
  have := (norma_kot 1 (3 * t)).1
  simp only [one_mul] at this
  rw [this]; norm_num
example := natancno_razcep_enacba _ _ krog23.2.1 krog23_vsi

/-- Kjer je tir ukrivljen (de_t/dt ≠ 0): odvod enotskega tangentnega vektorja je pravokoten nanj in ima velikost v/R; zato je a = a_t e_t + (v²/R) e_n.
trditev: UNI-ULFKKT-FIZ/kinematika#natancno-pravokotnost
besedilo: »Ker je $|\vec{e}_t| = 1$, je $\mathrm{d}\vec{e}_t/\mathrm{d}t$ pravokoten na $\vec{e}_t$; njegova velikost je $v/R$, kjer je $R$ krivinski polmer tira. Kjer je tir ukrivljen, tako dobimo $\vec{a} = a_t\vec{e}_t + \frac{v^2}{R}\vec{e}_n$.« -/
theorem natancno_pravokotnost (v : ℝ → E) (a : E) (t : ℝ) (hv : HasDerivAt v a t) (h0 : v t ≠ 0) (he : deriv (et v) t ≠ 0) :
    ⟪et v t, deriv (et v) t⟫ = 0 ∧ 0 < krivR v t ∧ ‖deriv (et v) t‖ = ‖v t‖ / krivR v t ∧
      a = deriv (fun t => ‖v t‖) t • et v t + (‖v t‖ ^ 2 / krivR v t) • en v t := by
  obtain ⟨s', e', h1, h2, h3, h4, h5⟩ := razcep hv h0
  have hd : deriv (et v) t = e' := h2.deriv
  have n1 := norm_pos_iff.2 h0
  have n2 := norm_pos_iff.2 he
  refine ⟨by rw [hd]; exact h5, div_pos n1 n2, by rw [krivR]; field_simp, ?_⟩
  rw [krivR, en, smul_smul, h1.deriv]
  have e : ‖v t‖ ^ 2 / (‖v t‖ / ‖deriv (et v) t‖) * ‖deriv (et v) t‖⁻¹ = ‖v t‖ := by field_simp
  rw [e, hd]; exact h4
example := natancno_pravokotnost _ _ 0 (krog23.2.1 0) krog23_ne krog23_et

/-- Kroženje v polarnih koordinatah: splošni obrazec za hitrost in pospešek; prvi člen je α r, drugi −ω² r.
trditev: UNI-ULFKKT-FIZ/kinematika#natancno-polarno
besedilo: »**Kroženje v polarnih koordinatah.** Za $\vec{r} = r(\cos\varphi, \sin\varphi)$ s stalnim $r$ in $\varphi(t)$ odvajamo: $\vec{v} = r\dot{\varphi}(-\sin\varphi, \cos\varphi)$ in $\vec{a} = r\ddot{\varphi}(-\sin\varphi, \cos\varphi) - r\dot{\varphi}^2(\cos\varphi, \sin\varphi)$. Prvi člen je tangentni pospešek $\alpha r$, drugi radialni $-\omega^2\vec{r}$.« -/
theorem natancno_polarno (R : ℝ) (φ ω α : ℝ → ℝ) (r v a : ℝ → Rav) (h : Krozenje R φ ω α r v a) (t : ℝ) :
    v t = (R * ω t) • !₂[-sin (φ t), cos (φ t)] ∧
      a t = (R * α t) • !₂[-sin (φ t), cos (φ t)] - (R * ω t ^ 2) • !₂[cos (φ t), sin (φ t)] ∧ (R * ω t ^ 2) • !₂[cos (φ t), sin (φ t)] = ω t ^ 2 • r t ∧
      ‖(R * α t) • (!₂[-sin (φ t), cos (φ t)] : Rav)‖ = |α t * R| := by
  obtain ⟨h1, h2⟩ := kro h t
  have e : (R * ω t ^ 2) • (!₂[cos (φ t), sin (φ t)] : Rav) = ω t ^ 2 • r t := by rw [h.hr, krat2, krat2, enak2]; constructor <;> ring
  refine ⟨by rw [h1, krat2, enak2]; constructor <;> ring, ?_, e, by rw [krat2, (norma_kot _ _).1, mul_comm]⟩
  rw [h2, e, h.hr, sub_eq_add_neg ((R * α t) • _), ← neg_smul, krat2, krat2, vsota2, enak2]; constructor <;> ring
example : ∃ φ ω : ℝ → ℝ, ∃ r v a : ℝ → Rav, Krozenje 2 φ ω (fun _ => 3) r v a ∧ v 5 = (2 * ω 5) • !₂[-sin (φ 5), cos (φ 5)] := by
  obtain ⟨φ, ω, r, v, a, -, h⟩ := kro_prica 2 3 1 (by norm_num)
  exact ⟨φ, ω, r, v, a, h, (natancno_polarno 2 φ ω _ r v a h 5).1⟩

/-- Domet iz enačbe tira: y = 0 pri x > 0 natanko za x = v₀² sin 2α/g; odvod po α je 2v₀² cos 2α/g, na (0°, 90°) nič natanko pri 45°, kjer je domet največji.
trditev: UNI-ULFKKT-FIZ/kinematika#natancno-domet
besedilo: »**Domet poševnega meta.** Iz $y = x\tan\alpha - \frac{g x^2}{2v_0^2\cos^2\alpha}$ in $y = 0$ sledi $D = \frac{2v_0^2\sin\alpha\cos\alpha}{g} = \frac{v_0^2\sin 2\alpha}{g}$. Odvod po $\alpha$ je $\frac{2v_0^2\cos 2\alpha}{g}$, ki je nič pri $\alpha = 45^\circ$; tam je domet največji. Z zračnim uporom, sorazmernim z $v$ ali $v^2$, tir ni več parabola in najugodnejši« -/
theorem natancno_domet (v₀ g α x : ℝ) (hv : 0 < v₀) (hg : 0 < g) (h0 : 0 < α) (h1 : α < π / 2) (hx : 0 < x) :
    (x * tan α - g * x ^ 2 / (2 * v₀ ^ 2 * cos α ^ 2) = 0 ↔ x = 2 * v₀ ^ 2 * sin α * cos α / g) ∧
      2 * v₀ ^ 2 * sin α * cos α / g = v₀ ^ 2 * sin (2 * α) / g ∧ HasDerivAt (fun α => v₀ ^ 2 * sin (2 * α) / g) (2 * v₀ ^ 2 * cos (2 * α) / g) α ∧
      (2 * v₀ ^ 2 * cos (2 * α) / g = 0 ↔ α = st 45) ∧ (α ≠ st 45 → v₀ ^ 2 * sin (2 * α) / g < v₀ ^ 2 * sin (2 * st 45) / g) := by
  have hc : 0 < cos α := cos_pos_of_mem_Ioo ⟨by linarith, h1⟩
  have e45 : st 45 = π / 4 := by unfold st; ring
  have hp := pi_pos
  refine ⟨?_, by rw [sin_two_mul]; ring, ?_, ?_, fun hh => ?_⟩
  · rw [tan_eq_sin_div_cos]
    constructor
    · intro hh; field_simp at hh ⊢
      nlinarith
    · intro hh; rw [hh]; field_simp; ring
  · have k := ((((hasDerivAt_id' α).const_mul 2).sin).const_mul (v₀ ^ 2)).div_const g
    exact k.congr_deriv (by ring)
  · rw [e45]
    constructor
    · intro hh
      have c0 : cos (2 * α) = 0 := by
        rcases div_eq_zero_iff.1 hh with hh | hh
        · exact (mul_eq_zero.1 hh).resolve_left (by positivity)
        · exact absurd hh hg.ne'
      have := injOn_cos ⟨by linarith, by linarith⟩ ⟨by linarith, by linarith⟩ (c0.trans cos_pi_div_two.symm)
      linarith
    · rintro rfl; rw [show 2 * (π / 4) = π / 2 by ring, cos_pi_div_two]; simp
  · rw [e45] at hh ⊢
    rw [show 2 * (π / 4) = π / 2 by ring, sin_pi_div_two]
    have : sin (2 * α) < 1 := lt_of_le_of_ne (sin_le_one _) fun h => hh (by
      have c0 : cos (2 * α) = 0 := by have := sin_sq_add_cos_sq (2 * α); rw [h] at this; exact pow_eq_zero_iff two_ne_zero |>.1 (by linarith)
      have := injOn_cos ⟨by linarith, by linarith⟩ ⟨by linarith, by linarith⟩ (c0.trans cos_pi_div_two.symm)
      linarith)
    gcongr
example := natancno_domet 20 9.81 1 3 (by norm_num) (by norm_num) (by norm_num) (by linarith [pi_gt_three]) (by norm_num)

/-! ## Preveri se -/

/-- pomozno -/
theorem kub {x v a : ℝ → ℝ} (hx : ∀ t, x t = 2.0 * t ^ 3) (h1 : ∀ t, HasDerivAt x (v t) t) (h2 : ∀ t, HasDerivAt v (a t) t) (t : ℝ) :
    v t = 6.0 * t ^ 2 ∧ a t = 12 * t := by
  have ev : v = fun t => 6.0 * t ^ 2 := funext fun t => (h1 t).unique (by
    rw [funext hx]; exact (((hasDerivAt_id' t).pow 3).const_mul 2.0).congr_deriv (by norm_num; ring))
  refine ⟨congrFun ev t, (h2 t).unique ?_⟩
  rw [ev]; exact (((hasDerivAt_id' t).pow 2).const_mul 6.0).congr_deriv (by norm_num; ring)
/-- pomozno -/
theorem kub_prica : (∀ t : ℝ, HasDerivAt (fun t : ℝ => 2.0 * t ^ 3) (6.0 * t ^ 2) t) ∧ ∀ t : ℝ, HasDerivAt (fun t : ℝ => 6.0 * t ^ 2) (12 * t) t :=
  ⟨fun t => (((hasDerivAt_id' t).pow 3).const_mul 2.0).congr_deriv (by norm_num; ring),
    fun t => (((hasDerivAt_id' t).pow 2).const_mul 6.0).congr_deriv (by norm_num; ring)⟩

/-- Napačen odgovor 6,0: to je vrednost prvega odvoda (hitrosti) ob t = 1,0 s, drugi odvod je drugačen.
trditev: UNI-ULFKKT-FIZ/kinematika#kviz-hitrost
besedilo: »To je vrednost hitrosti $\dot{x}$ ob $t = 1{,}0\,\mathrm{s}$; za pospešek moraš odvajati še enkrat.« -/
theorem kviz_hitrost (x v a : ℝ → ℝ) (hx : ∀ t, x t = 2.0 * t ^ 3) (h1 : ∀ t, HasDerivAt x (v t) t) (h2 : ∀ t, HasDerivAt v (a t) t) :
    v 1.0 = 6.0 ∧ a 1.0 ≠ 6.0 := by
  rw [(kub hx h1 h2 _).1, (kub hx h1 h2 _).2]; norm_num
example := kviz_hitrost _ _ _ (fun _ => rfl) kub_prica.1 kub_prica.2

/-- Koeficient 2,0 pred t³ ni pospešek ob t = 1,0 s; ta je 12.
trditev: UNI-ULFKKT-FIZ/kinematika#kviz-koeficient
besedilo: »To je le koeficient pred $t^3$; pospešek dobiš šele z dvakratnim odvajanjem lege.« -/
theorem kviz_koeficient (x v a : ℝ → ℝ) (hx : ∀ t, x t = 2.0 * t ^ 3) (h1 : ∀ t, HasDerivAt x (v t) t) (h2 : ∀ t, HasDerivAt v (a t) t) :
    a 1.0 ≠ 2.0 ∧ a 1.0 = iteratedDeriv 2 x 1.0 := by
  refine ⟨by rw [(kub hx h1 h2 _).2]; norm_num, ?_⟩
  rw [iteratedDeriv_succ, iteratedDeriv_one, show deriv x = v from funext fun t => (h1 t).deriv, (h2 _).deriv]
example := kviz_koeficient _ _ _ (fun _ => rfl) kub_prica.1 kub_prica.2

/-- Rešitev: v = 6,0 t², a = 12 t, ob t = 1,0 s je a = 12 m/s² (in ne 6,0, kar je hitrost).
trditev: UNI-ULFKKT-FIZ/kinematika#kviz-pospesek
besedilo: »$v = \dot{x} = 6{,}0\,\mathrm{m/s^3} \cdot t^2$, $a = \dot{v} = 12\,\mathrm{m/s^3} \cdot t$, kar je ob $t = 1{,}0\,\mathrm{s}$ enako $12\,\mathrm{m/s^2}$. $6{,}0\,\mathrm{m/s^2}$ je vrednost hitrosti (v $\mathrm{m/s}$), ne pospeška.« -/
theorem kviz_pospesek (x v a : ℝ → ℝ) (hx : ∀ t, x t = 2.0 * t ^ 3) (h1 : ∀ t, HasDerivAt x (v t) t) (h2 : ∀ t, HasDerivAt v (a t) t) :
    (∀ t, v t = 6.0 * t ^ 2 ∧ a t = 12 * t) ∧ a 1.0 = 12 ∧ v 1.0 = 6.0 ∧ (6.0 : ℝ) ≠ 12 :=
  ⟨kub hx h1 h2, by rw [(kub hx h1 h2 _).2]; norm_num, (kviz_hitrost x v a hx h1 h2).1, by norm_num⟩
example := kviz_pospesek _ _ _ (fun _ => rfl) kub_prica.1 kub_prica.2

/-- pomozno -/
theorem dom_st (x : ℝ) : 2 * st x = st (2 * x) := by unfold st; ring
/-- pomozno -/
theorem st_sin : sin (st 60) = √3 / 2 ∧ sin (st 90) = 1 ∧ sin (st 120) = √3 / 2 := by
  refine ⟨by rw [show st 60 = π / 3 by unfold st; ring, sin_pi_div_three], by rw [show st 90 = π / 2 by unfold st; ring, sin_pi_div_two], ?_⟩
  rw [show st 120 = π - π / 3 by unfold st; ring, sin_pi_sub, sin_pi_div_three]

/-- Kota 30° in 45° nimata enakega dometa: pri 45° je domet največji in ga noben drug kot med 0° in 90° ne doseže; sin 60° ≠ sin 90°.
trditev: UNI-ULFKKT-FIZ/kinematika#kviz-domet-45
besedilo: »Pri $45^\circ$ je domet največji in ga noben drug kot ne doseže; $\sin 60^\circ \neq \sin 90^\circ$.« -/
theorem kviz_domet_45 (v₀ g : ℝ) (hv : 0 < v₀) (hg : 0 < g) :
    sin (st 60) ≠ sin (st 90) ∧ domet v₀ g (st 30) ≠ domet v₀ g (st 45) ∧ ∀ α, 0 < α → α < π / 2 → α ≠ st 45 → domet v₀ g α < domet v₀ g (st 45) := by
  have s := st_sin
  have k := koren3
  have hm : ∀ α, 0 < α → α < π / 2 → α ≠ st 45 → domet v₀ g α < domet v₀ g (st 45) := fun α h0 h1 h2 =>
    (natancno_domet v₀ g α 1 hv hg h0 h1 one_pos).2.2.2.2 h2
  have hp := pi_pos
  exact ⟨by rw [s.1, s.2.1]; intro h; linarith, (hm _ (by unfold st; linarith) (by unfold st; linarith) (by unfold st; intro h; linarith)).ne, hm⟩
example := kviz_domet_45 20 9.81 (by norm_num) (by norm_num)

/-- Kota 20° in 40° nimata enakega dometa: sin 40° ≠ sin 80°; 40° je dvakratnik 20°, dopolnilo do 90° je 70° in da enak domet.
trditev: UNI-ULFKKT-FIZ/kinematika#kviz-domet-dopolnilo
besedilo: »Drugi kot ni dvakratnik prvega, ampak dopolnilo do $90^\circ$; $\sin 40^\circ \neq \sin 80^\circ$.« -/
theorem kviz_domet_dopolnilo (v₀ g : ℝ) (hv : 0 < v₀) (hg : 0 < g) :
    sin (st 40) ≠ sin (st 80) ∧ domet v₀ g (st 20) ≠ domet v₀ g (st 40) ∧ domet v₀ g (st (90 - 20)) = domet v₀ g (st 20) := by
  have hp := pi_pos
  have hs : sin (st 40) < sin (st 80) := sin_lt_sin_of_lt_of_le_pi_div_two (by unfold st; linarith) (by unfold st; linarith) (by unfold st; linarith)
  refine ⟨hs.ne, ?_, ?_⟩
  · rw [domet, domet, dom_st, dom_st, show (2 : ℝ) * 20 = 40 by norm_num, show (2 : ℝ) * 40 = 80 by norm_num]
    exact (div_lt_div_of_pos_right (mul_lt_mul_of_pos_left hs (by positivity)) hg).ne
  · rw [domet, domet, show 2 * st (90 - 20) = π - 2 * st 20 by unfold st; ring, sin_pi_sub]
example := kviz_domet_dopolnilo 20 9.81 (by norm_num) (by norm_num)

/-- Rešitev: sin 60° = sin 120°, kota α in β med 0° in 90° dasta pri α ≠ β enak domet natanko tedaj, ko je α + β = 90°.
trditev: UNI-ULFKKT-FIZ/kinematika#kviz-domet
besedilo: »$D \propto \sin 2\alpha$ in $\sin 60^\circ = \sin 120^\circ$. Kota, ki se seštejeta v $90^\circ$, dasta enak domet.« -/
theorem kviz_domet (v₀ g α β : ℝ) (hv : 0 < v₀) (hg : 0 < g) (h0 : 0 < α) (h1 : α < π / 2) (h2 : 0 < β) (h3 : β < π / 2) (hab : α ≠ β) :
    sin (st 60) = sin (st 120) ∧ domet v₀ g (st 30) = domet v₀ g (st 60) ∧ (domet v₀ g α = domet v₀ g β ↔ α + β = st 90) := by
  have s := st_sin
  have e : st 90 = π / 2 := by unfold st; ring
  refine ⟨by rw [s.1, s.2.2], by rw [domet, domet, dom_st, dom_st, show (2 : ℝ) * 30 = 60 by norm_num, show (2 : ℝ) * 60 = 120 by norm_num, s.1, s.2.2], ?_⟩
  rw [domet, domet, div_left_inj₀ hg.ne', mul_right_inj' (by positivity), e]
  constructor
  · intro hh
    have d : sin (2 * α) - sin (2 * β) = 0 := by linarith
    rw [sin_sub_sin, show (2 * α - 2 * β) / 2 = α - β by ring, show (2 * α + 2 * β) / 2 = α + β by ring] at d
    rcases mul_eq_zero.1 d with d | d
    · have d' := (mul_eq_zero.1 d).resolve_left two_ne_zero
      exact absurd ((sin_eq_zero_iff_of_lt_of_lt (by linarith) (by linarith)).1 d') (sub_ne_zero.2 hab)
    · exact injOn_cos ⟨by linarith, by linarith⟩ ⟨by linarith, by linarith⟩ (d.trans cos_pi_div_two.symm)
  · intro hh; rw [show 2 * α = π - 2 * β by linarith, sin_pi_sub]
example := kviz_domet 20 9.81 (1 / 2) (1 / 3) (by norm_num) (by norm_num) (by norm_num) (by linarith [pi_gt_three]) (by norm_num) (by linarith [pi_gt_three]) (by norm_num)

/-- pomozno -/
theorem kolo {w : ℝ} {r v a : ℝ → Rav} (hw : w = 2 * π * 2.0) (h : Krozenje 0.50 (fun t => w * t) (fun _ => w) (fun _ => 0) r v a) (t : ℝ) :
    ‖v t‖ = w * 0.50 ∧ ‖a t‖ = w ^ 2 * 0.50 ∧ 12.5663 < w ∧ w < 12.5664 := by
  have hp := pim
  exact ⟨(kro_komp h t (by rw [hw]; linarith)).1, (kro_en h t).2, by rw [hw]; linarith, by rw [hw]; linarith⟩
/-- pomozno -/
theorem kolo_prica : ∃ r v a : ℝ → Rav, Krozenje 0.50 (fun t => 2 * π * 2.0 * t) (fun _ => 2 * π * 2.0) (fun _ => 0) r v a :=
  en_prica 0.50 (2 * π * 2.0) (by norm_num)

/-- Napačen odgovor 6,3: to je obodna hitrost ω r v m/s, radialni pospešek ω² r je drugačen.
trditev: UNI-ULFKKT-FIZ/kinematika#kviz-obodna
besedilo: »To je obodna hitrost $v = \omega r$ v $\mathrm{m/s}$; radialni pospešek je $\omega^2 r$.« -/
theorem kviz_obodna (w : ℝ) (r v a : ℝ → Rav) (hw : w = 2 * π * 2.0) (h : Krozenje 0.50 (fun t => w * t) (fun _ => w) (fun _ => 0) r v a) (t : ℝ) :
    ‖v t‖ = w * 0.50 ∧ |‖v t‖ - 6.3| < 0.05 ∧ ‖a t‖ = w ^ 2 * 0.50 ∧ 70 < ‖a t‖ := by
  obtain ⟨h1, h2, h3, h4⟩ := kolo hw h t
  exact ⟨h1, by rw [h1]; exact med (by linarith) (by linarith), h2, by rw [h2]; nlinarith⟩
example : ∃ r v a : ℝ → Rav, Krozenje 0.50 (fun t => 2 * π * 2.0 * t) (fun _ => 2 * π * 2.0) (fun _ => 0) r v a ∧ |‖v 1‖ - 6.3| < 0.05 := by
  obtain ⟨r, v, a, h⟩ := kolo_prica
  exact ⟨r, v, a, h, (kviz_obodna _ r v a rfl h 1).2.1⟩

/-- Napačen odgovor 2,0: to je frekvenca; 2,0 obrata na sekundo da kotno hitrost ω = 2πν ≠ 2,0 in pospešek ≠ 2,0.
trditev: UNI-ULFKKT-FIZ/kinematika#kviz-frekvenca
besedilo: »To je frekvenca v obratih na sekundo; najprej izračunaj $\omega = 2\pi\nu$.« -/
theorem kviz_frekvenca (w : ℝ) (r v a : ℝ → Rav) (hw : w * 1 = 2 * π * 2.0) (h : Krozenje 0.50 (fun t => w * t) (fun _ => w) (fun _ => 0) r v a) (t : ℝ) :
    w = 2 * π * 2.0 ∧ w ≠ 2.0 ∧ ‖a t‖ ≠ 2.0 := by
  rw [mul_one] at hw
  obtain ⟨h1, h2, h3, h4⟩ := kolo hw h t
  exact ⟨hw, by linarith, by rw [h2]; intro hh; nlinarith⟩
example : ∃ r v a : ℝ → Rav, Krozenje 0.50 (fun t => 2 * π * 2.0 * t) (fun _ => 2 * π * 2.0) (fun _ => 0) r v a ∧ ‖a 1‖ ≠ 2.0 := by
  obtain ⟨r, v, a, h⟩ := kolo_prica
  exact ⟨r, v, a, h, (kviz_frekvenca _ r v a (mul_one _) h 1).2.2⟩

/-- Rešitev: ω ≈ 12,6 s⁻¹, ω² ≈ 158 s⁻², a_r = ω² r ≈ 79 m/s²; 6,3 je obodna hitrost.
trditev: UNI-ULFKKT-FIZ/kinematika#kviz-radialni
besedilo: »$\omega = 2\pi \cdot 2{,}0\,\mathrm{s^{-1}} \approx 12{,}6\,\mathrm{s^{-1}}$, $a_r = \omega^2 r \approx 158 \cdot 0{,}50\,\mathrm{m/s^2} \approx 79\,\mathrm{m/s^2}$. $6{,}3\,\mathrm{m/s^2}$ je napačno, ker je to obodna hitrost $v = \omega r$ v $\mathrm{m/s}$.« -/
theorem kviz_radialni (w : ℝ) (r v a : ℝ → Rav) (hw : w = 2 * π * 2.0) (h : Krozenje 0.50 (fun t => w * t) (fun _ => w) (fun _ => 0) r v a) (t : ℝ) :
    |w - 12.6| < 0.05 ∧ |w ^ 2 - 158| < 0.5 ∧ a t = -(w ^ 2) • r t ∧ ‖a t‖ = w ^ 2 * 0.50 ∧ |‖a t‖ - 79| < 0.5 ∧ |‖v t‖ - 6.3| < 0.05 := by
  obtain ⟨h1, h2, h3, h4⟩ := kolo hw h t
  exact ⟨med (by linarith) (by linarith), med (by nlinarith) (by nlinarith), (kro_en h t).1, h2, by rw [h2]; exact med (by nlinarith) (by nlinarith),
    (kviz_obodna w r v a hw h t).2.1⟩
example : ∃ r v a : ℝ → Rav, Krozenje 0.50 (fun t => 2 * π * 2.0 * t) (fun _ => 2 * π * 2.0) (fun _ => 0) r v a ∧ |‖a 1‖ - 79| < 0.5 := by
  obtain ⟨r, v, a, h⟩ := kolo_prica
  exact ⟨r, v, a, h, (kviz_radialni _ r v a rfl h 1).2.2.2.2.1⟩

end Evklid.Lekcije.UNI_ULFKKT_FIZ.Kinematika
